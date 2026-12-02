Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209400;
	b=YxkJreX0vXtDcRvoEengqK/Mhw47SbhlNl5NSTN2QPmhJELRlHODatVfZz9vAXbJnlZv
	 ArdU+4aHjkKBaavwU/ldIYJWFFc31VSdb5cMF387dUjT5OMfet0lzaQ068Tw9/E32P4kJ
	 u82gsrdkUmvzGS99dy3wC8rT3krMNPd/enxH4a0OB23p6OlUCFmC1x6VHrLge772enbP/
	 QuM9WMTUdnfVRIuMrjMSfStMnqmNcBfDQjPIpr2t/N629EZZxsCcJEY7nz/MSjE8j8+KE
	 iN3J0EkM3GPKGce5SNmn3WvGSgKdj3IzYAzXVosXjHQSZ6E1U6dq3wofzy7pUIV1PfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209400;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=2/TcPHTyU0wJ3LS/mLt48ZoiLWsQWVp+S+C674L5EqY=;
	b=CL9OI1inZ4+h4vLI1M/7xSXJTw8ZEP4z9118BLml9V7RcYtxYq/MRxEEmSsYWHCDCHb1
	 XKNCEQ5C1VcWx8dCoMOaSbk2+DYugo9OB2oGzEeoJErzc2UMS3slQYDVoEIl2mIgvReGH
	 D961Wi3N0KYA9iwQyd97pOvnrvF6qPI7IjsAzHYbZ65O8BsuR5on2TmI2ZAKsbtVhlfZq
	 iC59dsA040X3pkVV3NnxypdV+rW1UJsHP7dHDg4tRjv6qTlvfIMIm3022+JxeHSVtZmIh
	 XzdRBvJ0XTeBN3sqTv3JMJVXqqZXnCt7cm+GvyX5iWYyfo6bfBgdVX/PDxOdMdZuLGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5XqumwA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E174C606A33D
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 11:03:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5XqumwA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 006CF1F0089F;
	Wed,  2 Dec 2026 11:03:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796209399;
	bh=2/TcPHTyU0wJ3LS/mLt48ZoiLWsQWVp+S+C674L5EqY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j5XqumwANpkeZtdbPNZxOIUEmXr9DyRPnRsv/WpDEtBVLdPcSgKGsUdnFjVNcu/fp
	 6A4xv3Q/7xh1UuvX/OesP6hqOTrQJznES2OotFXuRNT77DzRVThercAJzUM8zguzqM
	 I0yI/YwNm87Kz1RYJoE1KsUI9YYwDYBahfwCTfCRX6GEjgwdZbNTQaG6LXaUr95bZE
	 6gDbzitfCk4oGJH/49jPQXgZSq1ppX/9U3RUatv0MzRSGzRKaK+uU49ctu869Bkdu8
	 Ziu2i0tl2CncwaVZ+01A47vvtFXSNekUbFY4CoRT9iADBQRca0QLOUlRmLP463jjX4
	 ERG5CooI1KroA==
Message-ID: <sashiko-outbox-245554@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH wireless-next v3 07/12] dt-bindings: net: wireless: add
 XRadio XR819
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arthur Heymans" <arthur@aheymans.xyz>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261202103431.3727508-8-arthur@aheymans.xyz>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
 <20261202103431.3727508-8-arthur@aheymans.xyz>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 11:03:18 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: net: wireless: xradio,xr819: interrupts listed
  before clocks
--

commit 0390a03d73e67e1f87fca30767609f78fae1145f
Author: Arthur Heymans <arthur@aheymans.xyz>

dt-bindings: net: wireless: add XRadio XR819

This commit adds the Device Tree binding schema for the XRadio XR819 SDIO
wireless controller and updates MAINTAINERS.

> diff --git a/Documentation/devicetree/bindings/net/wireless/xradio,xr819.=
yaml b/Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml
> new file mode 100644
> index 0000000000000..afb640ebad6fe
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml

[ ... ]

> +properties:
> +  compatible:
> +    const: xradio,xr819
> +
> +  reg:
> +    const: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    minItems: 1
> +    items:
> +      - description: 13-52 MHz reference clock (XTAL2)
> +      - description: 32.768 kHz low-power sleep clock (LPCLK)
> +
> +  clock-names:
> +    minItems: 1
> +    items:
> +      - const: xtal
> +      - const: lpclk

[Severity: Low]
Could interrupts be moved after clock-names to follow the standard DT
binding property order (compatible, reg, clocks, clock-names, interrupts)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202103431.3727=
508-1-arthur@aheymans.xyz?part=3D7
