Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074028;
	b=MsZ0lxJu4fF4E71ZVGnPwEwRAUAhiAcU+AgVp8IaXKnDc7R/yw1GhzHt5eDjptshjJ+P
	 JVo+dg0JK7nxBFECjAdZEoWJYoHTJY5B3S3ZOnhYghYJTZGwP1RajQWIib62iVZAGWm65
	 3xAddlgToF6lk4IfYQTu7rBs1+hTEZJymMjPNM4zE+BMB6GEdcKUbLVZ8ezVpC1kjbTdb
	 KinFY9zqR1K2x8kes6OQOPsj4mWktNi1FbRfBMYVEN4Zvw6DNvW4LdDcgR1VtzUJc7jX1
	 aYpfPCtwHDnZz59PWQzZ7qgi/ciio+CVIxyyDEdtXqgFW/dingovLhJ9RcH69f9jtGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074028;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e8J2Lp6WsuzTpfbUd+ErZyzfCsRsisb4xC+m0VWidXg=;
	b=3l36SreBYKnS4FIJoXb0pddVKj4/rZLDJm7r4JaHRcayy0+4Ey0UE3iHnII3FHpQ2LY9
	 lk2qxO91b7yg/aBbhhtADijPhb/tXxUUNxqaGSIG8W6OVDJx3otNduWTi2+W1v8qVGCXu
	 eQ7lpv0scD1uvt5BtrvNBSbwuXZ+BZhwSlUZz7VEK0JqUnBgavIrrXMirqXfGuEfZk2CW
	 upX1mEhaP7jClEv4r9R5NalN0wlf3byjNddBx4s0zyV/maFEHANA9clp2BTH1859hfXvC
	 85j6tB2qYGtW6mLeqeurdT+he0HZp0rLmhQMVHfi0zhCjTaOeEFAuv18r3lu+vtxQFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mbDergAR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 945B8606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 11:13:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mbDergAR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0A841F01562;
	Sat, 12 Dec 2026 11:13:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797074028;
	bh=e8J2Lp6WsuzTpfbUd+ErZyzfCsRsisb4xC+m0VWidXg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mbDergARqCN180xRhsILOrq+nTPbqty0FtXvrZSv52QlxlemcwoTtV5evLS+kJ2Ov
	 95m57QPJR0P3Z9xDas5CZalyANxpEfqhhKIqpDBTBvU4K35IvfU4y3jj5vowp/5kuz
	 k+0BofbDRRaS7gfSvh4SJNNmavJ31fbkg350IREIYvGSR1hiy4SFcNMMTBikwypbzH
	 7ePCjOu8QlxC+Dsoqo2r8bGQm20wXjOev5K7/+ol5A2NNzGD7jS3luSb0OXHI1tMSG
	 L1SzYOEHBcgFgVnEkwhAIyvTpHMzOxzblgmzsqBYiKAhE6ie/TFn1hcYn3iX4rV7LC
	 JZiZx9tkwDOmg==
Message-ID: <sashiko-outbox-265470@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 9/9] arm64: dts: apple: t8142: Add the CS42L84 headphone
 codec on M5 laptops
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ryan Murray" <ryan@aurorasilicon.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-9-54315d7a72ec@aurorasilicon.org>
References: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-0-54315d7a72ec@aurorasilicon.org>
 <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-9-54315d7a72ec@aurorasilicon.org>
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
Date: Sat, 12 Dec 2026 11:13:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: apple: cs42l84 reset-gpios polarity conflicts
  with DT binding
--

commit f0a082a44d235c7da8a4466b71d12a2df862fdd8
Author: Ryan Murray <ryan@aurorasilicon.org>

arm64: dts: apple: t8142: Add the CS42L84 headphone codec on M5 laptops

This commit enables I2C1 at 375 kHz and adds the CS42L84 headphone codec
node to the shared M5 laptop devicetree include.

> diff --git a/arch/arm64/boot/dts/apple/t8142-jxxx.dtsi b/arch/arm64/boot/=
dts/apple/t8142-jxxx.dtsi
> index a5a01ec233209..54a901b425100 100644
> --- a/arch/arm64/boot/dts/apple/t8142-jxxx.dtsi
> +++ b/arch/arm64/boot/dts/apple/t8142-jxxx.dtsi

[ ... ]

> @@ -45,6 +47,20 @@ reserved-memory {
>  	};
>  };
> =20
> +&i2c1 {
> +	clock-frequency =3D <375000>;
> +
> +	status =3D "okay";
> +
> +	jack_codec: codec@4b {
> +		compatible =3D "cirrus,cs42l84";
> +		reg =3D <0x4b>;
> +		interrupts-extended =3D <&pinctrl_ap 100 IRQ_TYPE_LEVEL_LOW>;
> +		reset-gpios =3D <&pinctrl_nub 18 GPIO_ACTIVE_HIGH>;

[Severity: Medium]
Should reset-gpios use GPIO_ACTIVE_HIGH here when the cirrus,cs42l84
binding specifies GPIO_ACTIVE_LOW?

Documentation/devicetree/bindings/sound/cirrus,cs42l84.yaml specifies
GPIO_ACTIVE_LOW, whereas cs42l84_i2c_probe() requests the reset GPIO with
GPIOD_OUT_LOW and drives logical 1 to release reset (and logical 0 in
cs42l84_i2c_remove() to assert it).

Because gpiolib inverts logical values for GPIO_ACTIVE_LOW, changing this
node alone would hold the codec in reset.  At the same time, merging
GPIO_ACTIVE_HIGH as the first in-tree cirrus,cs42l84 user locks an inverted
polarity into the DT ABI that contradicts the binding.

Either cs42l84.c should be fixed to assert reset with logical 1 so this
node can use GPIO_ACTIVE_LOW, or cirrus,cs42l84.yaml should be updated to
document GPIO_ACTIVE_HIGH if existing DTBs rely on the inverted polarity.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-patchdrop-=
arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-0-54315d7a72ec@aurorasili=
con.org?part=3D9
