Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798040252;
	b=TqwhHdZv1vRT1AZWtiWV+MSLqJC7uS6x0kbcN7M2gxZOdv0/qLEniM5KCZtAgG7xUMCg
	 um0YaB+iblqp4/EHhDttehMsZdZxff3JXPCS42lgBfgA3sJuJ3Sm6h+bkLLaOYmbLEmWx
	 fyiqjzf2sNIOT3frTjWY9IlV7oVIjoyHUwWcCbuXqJAi2EPTAKOcrLTgtAbDt10lx13Li
	 18490wePe5xTHSkAR0+GSKcLnAeveiSYeB1D0dLrrDXGbIXtzgKPFklFWE9TlTnVmf/Wl
	 bFOJhK0viGoSFoJKB+7ToRoujlky9DkMWOHDgYOWaQKV1ryYhs7ucg9gxsHYT364tgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798040252;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DDcCs+jR1F7iRtV8r7aUgEfdyAZ7Z4wrHZ0RSkZrPcg=;
	b=mbe24952l7Vm9FnYfn6592Toyt9crMNN+tvA2lajRp5vv0qC6cyrm1SRl3R8iSgtBwoJ
	 tMkvYo3oBNn+d4LCzPWAlrrVSXyBdqlgx59NA2SNhTr/vT17m7QGK2DLL7CuuT7bFMixt
	 BDhjVivqdC550MLYQ5dtNS0DHvvSMQXMY1KnnAref61pYw1w8JGomTzxlAqIYIs6VP5t/
	 wwbZ0f82MG+Vj/YDDEf/DeJkl5McFNGvBWISIVjp4tAG3MheiYYX1DLmr/6s9xbbWSBn4
	 DQlZCv88XVlSyv06KgRowNvphVjOJuAScvaKyr9qI1mEq4K8Ni1EmSYzdZoy7StE54Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJbMqRJc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0702606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 15:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJbMqRJc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12BFF1F000D9;
	Wed, 23 Dec 2026 15:37:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798040252;
	bh=DDcCs+jR1F7iRtV8r7aUgEfdyAZ7Z4wrHZ0RSkZrPcg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eJbMqRJcjFZXS8UyF0NTfNa/TVE84Qf4y7EujfaCb+7O/7l3F9GrDSvVrEWdw9vrX
	 I1OeFTAKtOzNYqrYLRWHzgzVFzMCEck8Sa07ImAiVBrXjpYrozAP4A5qOHRVv9xpDJ
	 vzvtrKx4uVXrBY5Hk4/BSr2OHQiEGr4Hp95pHjbRMMUlf4U5mrkc8kAwYROHgPiOgy
	 MV1IvI77d1BzjuyVS/k/JHao4nHhdCXwtce2hbBm1XpERaq1f422MLcdshpBGRutRR
	 FzaFf4vNgYRMSvr++XSkg8t0A48HojUBFDV6l/kQNy/0xwWYJc/r/RGY/WbLGHiEWQ
	 ed5tpZxcaLKmA==
Message-ID: <sashiko-outbox-286349@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 1/2] dt-bindings: net: airoha: npu: add
 clock and OPP property
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Marangi" <ansuelsmth@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222153711.369425-2-ansuelsmth@gmail.com>
References: <20261222153711.369425-1-ansuelsmth@gmail.com>
 <20261222153711.369425-2-ansuelsmth@gmail.com>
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
Date: Wed, 23 Dec 2026 15:37:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: net: airoha: dependentRequired couples clocks to
  OPP table
--

commit d6e77a8305ed8fd588781f8a82968eeacb5d82a8
Author: Christian Marangi <ansuelsmth@gmail.com>

dt-bindings: net: airoha: npu: add clock and OPP property

This commit adds optional clocks and operating-points-v2 properties to the
Airoha NPU binding along with a dependentRequired rule and an updated examp=
le.

> diff --git a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml=
 b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
> index aefa19c5b4246..105ef76efacd3 100644
> --- a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
> +++ b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml

[ ... ]

> @@ -64,18 +67,43 @@ properties:
>        - description: Firmware name of RiscV core
>        - description: Firmware name of Data section
> =20
> +  operating-points-v2:
> +    maxItems: 1
> +
>  required:
>    - compatible
>    - reg
>    - interrupts
>    - memory-region
> =20
> +dependentRequired:
> +  clocks: [operating-points-v2]
> +  operating-points-v2: [clocks]

[Severity: Low]
Should dependentRequired require operating-points-v2 whenever clocks is
present?

Requiring clocks when operating-points-v2 is specified makes sense because
OPP scaling needs a clock handle.  Coupling them the other way rejects valid
DTS nodes that describe the NPU hardware clock without attaching an optional
OPP table, causing dtbs_check failures.

Dropping clocks: [operating-points-v2] and keeping only the one-way
operating-points-v2: [clocks] dependency would allow describing the clock on
its own.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222153711.3694=
25-1-ansuelsmth@gmail.com?part=3D1
