Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110337;
	b=S5vyqNb78KkyVo5uIu3N9UAXhyCskNopORgkkIbIo/jB8BJhWRRM2vcNIwkk2+OUeYbU
	 wkLxxyv0/KKp2ccy8V4KhqcxT1G7mvW0eIJNiGuA6IqjmiTp8c91yv1zI7N/rMOB31Nub
	 yFG4fVDw6WWtqvhHxga+gCS1U+ZYePC0WI44NFQEHqdYqNmeu+COJda4mbGUJxSudAQUf
	 RtbR6fLd1rcRNTaajMloRzFM5CL6vjAPSNCR5C6Uoqts0CGH1tUN2QLib7+nScz0LNaX1
	 /lckhFzyR8q18cqyE2PF9f6VliOPZ680SrmvrjMqGlMwIdjUy9m3k//lJ0zcjvPFxyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110337;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XGU8pPyENasBWaP7fAZVZq8qpRISccyZCSLcZVVN8s8=;
	b=TFZEP22qj5w+Mg6t1nKoYqDv0MyFpfJ46b7k40WjRiEmCoMJ2AoAL+JqAxxxeRbd8O7h
	 Xq9Z1eOZLe0K8hb/4A/SMuSGU2ZRYG7ttesE87ZhOuTMIq6HDkPW0L3k+NFGqSeX9syJR
	 wNSl1IX2HhTKdP5+xrKQ3yCT5P/LtnvGBD0YJz90avrdt6SC+nQR9/txG7hvy5gKPl45T
	 naoVjjWoUxK4LRvvqTFHujAATYI1S+0CPclNfYwjljiuCtVup1peaez05QVkxUDpr/GJ4
	 UBMryCC9UsuNrognz57EI4Ep+WL8myUxWXXHn5gq8nsGFeC4ye8rEzqapqHcetBIV6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzKwDBqM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81259606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 11:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzKwDBqM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C6951F000DA;
	Thu, 24 Dec 2026 11:05:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798110337;
	bh=XGU8pPyENasBWaP7fAZVZq8qpRISccyZCSLcZVVN8s8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mzKwDBqMJxr2ccy/6tdsNFber5Fs/vf8i24ZcE4dUgFt/qvanwAa6e9xc3tha4w3s
	 zRgU11oqIuhoyYubWSw9xLCFljrNO4g33kOeXBT31OAGa1s6Ut10tvVZgxopXOWiLG
	 PlVgSe9YLTdWlDpO5RJsjlLWzoot62QwCCzX9Xu1/SA1ipO841Fr6Pj+BnFAo8Uua4
	 BecWWA3mJ5RXcvEGVPFcXPxRtCaXzpu3XksyQ+pAjNsYnTraJsQHhliRzKotmJcAZu
	 eMFcVrgvTjTrsbB/VrC6Z6i810+gVEPjaYKNf28K9mOSo8/WFtxVEiVMdBBlWYwgf2
	 pvTlm0S/yyLdQ==
Message-ID: <sashiko-outbox-287220@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: display: panel: add optional
 wled-supply
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arpit Saini" <arpit.saini@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-wled-supply-series-v3-1-4ba7851bb5b0@oss.qualcomm.com>
References: <20261224-wled-supply-series-v3-0-4ba7851bb5b0@oss.qualcomm.com>
 <20261224-wled-supply-series-v3-1-4ba7851bb5b0@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 11:05:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: ili7807s: inverted wled-supply description and
  ABI name
- [Medium] dt-bindings: ili7807s: wled-supply models WLED enable GPIO
  despite v1 NAK
--

commit badb0ca239241ac83b28daf389932e81fa506241
Author: Arpit Saini <arpit.saini@oss.qualcomm.com>

dt-bindings: display: panel: add optional wled-supply

This commit documents an optional wled-supply regulator property in the
Ilitek ILI7807S DSI panel binding to gate an external WLED backlight
driver when brightness is controlled over MIPI DCS.

> diff --git a/Documentation/devicetree/bindings/display/panel/ilitek,ili78=
07s.yaml b/Documentation/devicetree/bindings/display/panel/ilitek,ili7807s.=
yaml
> index ba8c5bbf8ffc4..eeb15da4895d5 100644
> --- a/Documentation/devicetree/bindings/display/panel/ilitek,ili7807s.yaml
> +++ b/Documentation/devicetree/bindings/display/panel/ilitek,ili7807s.yaml
> @@ -34,6 +34,10 @@ properties:
>      description: Negative LCD bias supply (AVEE), typically -5.5V
>        (range -6.3V to -4.5V)
> =20
> +  wled-supply:
> +    description: Supply for the external WLED driver that powers the pan=
el
> +      backlight, in case brightness is managed over DCS
> +
>  required:
>    - compatible
>    - reg

[Severity: Medium]
As reported by Krzysztof Kozlowski on v1 [1], should the external WLED
driver's enable GPIO (LCD_BKLT_EN) be modeled as a regulator supply on the
ILI7807S panel binding at all?

This enable pin belongs to a separate external backlight IC rather than a
supply pin on the panel controller, so encoding it as wled-supply bakes a
board-level workaround into permanent DT ABI.

The external backlight IC can instead be modeled as a backlight device
referenced via the backlight phandle inherited from panel-common.yaml, with
driver or framework changes to pair it with DCS brightness.

[Severity: Medium]
Does the description of wled-supply invert the supply topology?

Panel *-supply properties describe power rails entering the panel itself,
whereas "Supply for the external WLED driver" describes the input rail
feeding the external IC rather than the backlight power rail delivered to
the panel.

In addition, the name wled-supply bakes a board-specific external component
name into permanent DT ABI instead of a panel-centric name such as
bl-supply (as used in himax,hx83121a.yaml).

The schema also allows wled-supply alongside the backlight phandle
inherited from panel-common.yaml without stating their relationship, even
though ili7807s_probe() only uses the DCS backlight path when backlight is
absent.

[1] https://lore.kernel.org/r/20261001-private-wooden-chachalaca-51aa57@quo=
ll

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-wled-suppl=
y-series-v3-0-4ba7851bb5b0@oss.qualcomm.com?part=3D1
