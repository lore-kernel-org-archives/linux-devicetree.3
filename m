Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797058952;
	b=jYNcFBHhMDWhm211YJaV87Q6XIyHLknjFn7rWGlVZVXHGvXPy5LDp1sDT2NiVzrS3cX/
	 zGe5rV23WfxprfeNFgyPdehAKzVPec9p6bcFyw9kdXptvD7LSw8woZPnx06FV1/rJNGkf
	 afLCAgzUskXr1v+m6AEBcHUMcRZFypKrqWzixK/5zv46x7hpwGR7umwEQ0yj+AVe/ksoy
	 MGVhH4v503O4V41lEZ2tED8YLFHiR91OL/U1n3ksSC6CkEI2VdEhZxQRmoHF15u9hDUNM
	 yFv5aPFkgbz3imIhsOSLmzsPyBEwX/7d99zuE3y96tRBDvZMuBYUjSOU6LeJ8ilP58A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797058952;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ULoZs7+hDECj90GJ8agnlC5W8ZxcKLWamfh8olU+D+w=;
	b=3ioti3UiCk50knJfoWG+4gPfMs+35tcaLSHj3EWhxmhhtx5z60cTD9Th0L8ZOP3zZ852
	 pCz49MJavTkebMX3rRP0OrUYXtFgqRbtZ/TkS8kIcETMO0k8md7qeKLIh6lO4Nd8R2n2F
	 vF8AbhMsSO8zM7dZ40/J+DDOtxkFgqP8ocTfcCThOgpJ7WLZpXNlJySgr4eAEHTIn2iNu
	 W7fZbrLxlu+zd/e0WZ6Oyn53zwXG5OcGX9qaI7bPFpkFuljd3rrlIsXq5afZecoXi3DWQ
	 uRxQSmKCumXCcrWCa20b2UquI/J5jEjcuu4nRf4LvC3hCOHUsk1QCsShPh0VZoQxHmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nB67NSsK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 316F7606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 07:02:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nB67NSsK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A71F11F01567;
	Sat, 12 Dec 2026 07:02:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797058951;
	bh=ULoZs7+hDECj90GJ8agnlC5W8ZxcKLWamfh8olU+D+w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nB67NSsKK+Rh6BKNZHDshbtMiGtYKMUIhuSY3Hv6IG3jG1zGZjs8gDfL7oI0gvu1l
	 K5WeZrLvHLhyglfi2cpL/MCw6ORC8LBoOkPz2f9y0tOoJRfvVCKF+P5tAAml4UDI7K
	 mCdsOb0UYgfQtRssACFcHpU8KOnTi8nwmY8mkRyN5zjMzFMloEOrSLVteNyMnMoQiM
	 Y+D0F7jJaT+BkfDbhTf6LOH7cNqsgdijAyb9/mTyW6rn0Ujiy38ihRzi6L4PPONBKp
	 lAmIcpPfHxJMMcZTyLGVxSzrhTRPSIN6Tr4ffRzj8RZJWqxY7f8hQBSn6P3mF0ZpY5
	 dtCSd2dlaCssQ==
Message-ID: <sashiko-outbox-265148@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] dt-bindings: interrupt-controller: Fix apple,aic1
 schema and compatible
Reply-To: sashiko-reviews@lists.linux.dev
To: Shashwath <shashwath.manjunath@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-b4-n94ap-dts-v1-5-01c7eb3459b1@gmail.com>
References: <20261211-b4-n94ap-dts-v1-0-01c7eb3459b1@gmail.com>
 <20261211-b4-n94ap-dts-v1-5-01c7eb3459b1@gmail.com>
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
Date: Sat, 12 Dec 2026 07:02:31 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] dt-bindings: apple,aic1: example still uses removed
  compatible aic,1
- [Low] irqchip/apple-aic1: duplicate IRQCHIP_DECLARE entry for
  apple,aic1
- [Low] dt-bindings: apple,aic1: missing SoC-specific compatible string
- [Low] dt-bindings: apple,aic1: mixes binding, DTS, and driver changes
  in one patch
--

commit 585f276acb2e5abed34f7b9c5656ca7a61501459
Author: Shashwath <shashwath.manjunath@gmail.com>

> dt-bindings: interrupt-controller: Fix apple,aic1 schema and compatible
>
> Signed-off-by: Shashwath <shashwath.manjunath@gmail.com>

[Severity: Low]
Should the DT binding, ARM board DTS, and irqchip driver changes be split
into separate patches?

Documentation/devicetree/bindings/submitting-patches.rst requires binding
changes to be submitted separately from DTS and driver changes so each
subsystem tree can apply them independently.  With an empty body and a
dt-bindings: prefix, the DTS and driver changes are also undisclosed.

These changes could be split into separate patches or folded into the
earlier commits in this series that introduced each file.

> diff --git a/Documentation/devicetree/bindings/interrupt-controller/apple=
,aic1.yaml b/Documentation/devicetree/bindings/interrupt-controller/apple,a=
ic1.yaml
> index 12bd136f93b53..17aa2c616c6a4 100644
> --- a/Documentation/devicetree/bindings/interrupt-controller/apple,aic1.y=
aml
> +++ b/Documentation/devicetree/bindings/interrupt-controller/apple,aic1.y=
aml

[ ... ]

>  properties:
>    compatible:
> -    oneOf:
> -      - const: aic,1
> -      - items:
> -          - const: apple,aic1
> -          - const: aic,1
> +    const: apple,aic1

[Severity: Medium]
Does narrowing compatible to const: apple,aic1 break validation of the
binding's own example?

The examples section in apple,aic1.yaml still declares compatible =3D "aic,=
1",
which is no longer permitted by properties.compatible and causes make
dt_binding_check to fail.  The example node should be updated to match the
schema.

[ ... ]

> diff --git a/arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts b/arch/arm/boo=
t/dts/apple/s5l8940x-iphone4s.dts
> index fb0d8561012e9..d8e577ece7941 100644
> --- a/arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts
> +++ b/arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts
> @@ -251,7 +251,7 @@ soc: soc@30000000 {
>  		ranges =3D <0x0 0x30000000 0x10000000>;
> =20
>  		aic: interrupt-controller@f200000 {
> -			compatible =3D "aic,1";
> +			compatible =3D "apple,aic1";
>  			reg =3D <0xf200000 0x10000>;
>  			interrupt-controller;
>  			#interrupt-cells =3D <1>;

[Severity: Low]
Should the AIC1 binding and this node include a SoC-specific compatible
(such as apple,s5l8940x-aic1) ahead of the generic apple,aic1 fallback?

Because AIC1 spans multiple S5L SoC generations (A4 through A6X), using
only a generic compatible prevents future kernels from handling
SoC-specific quirks without breaking DT ABI.  Both apple,aic.yaml and
apple,aic2.yaml pair a SoC-specific compatible with a generic fallback.

> diff --git a/drivers/irqchip/irq-apple-aic1.c b/drivers/irqchip/irq-apple=
-aic1.c
> index c2eba37f83394..b5e6dded77be4 100644
> --- a/drivers/irqchip/irq-apple-aic1.c
> +++ b/drivers/irqchip/irq-apple-aic1.c
> @@ -1074,5 +1074,5 @@ static int __init aic1_timer_init(void)
>  }
>  early_initcall(aic1_timer_init);
> =20
> -IRQCHIP_DECLARE(apple_aic1, "aic,1", aic1_of_init);
> +IRQCHIP_DECLARE(apple_aic1, "apple,aic1", aic1_of_init);
>  IRQCHIP_DECLARE(apple_aic1_vendor, "apple,aic1", aic1_of_init);

[Severity: Low]
Does this leave a duplicate IRQCHIP_DECLARE() entry for apple,aic1?

Both apple_aic1 and apple_aic1_vendor now emit identical of_device_id
entries for "apple,aic1" in __irqchip_of_table, making the second
declaration unreachable dead code.  The redundant apple_aic1_vendor line
can be removed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-n94ap-d=
ts-v1-0-01c7eb3459b1@gmail.com?part=3D5
