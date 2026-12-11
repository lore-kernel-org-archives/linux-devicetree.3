Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003879;
	b=uk1AXkz5Ulwdn14jdhI/edFknTyAGaWbOSAeoTSuPGVMXAFXpH4y4QnALJU3YMFSaemg
	 bHoos29uNu4rBi0vseN8ySQHlxZ0tU6qb4X3GrqhvL7byfyemOlqYErwO/iyCY25znhmU
	 gFPUOHh/iiz4xaH4XqQNOPHB6op3/PpiRToW1nJMxQrTVLeKV1+z0plmOXepaKaeQX4Jo
	 FXlh9FNN7aZqmu7wjnxxYPc+imY4yTS+hYnANiGyPkGY3A8qXlDb+OrRWAJWgWrG2R3dH
	 vlKDhV36Ijw/9mnI2DYc+vB1O54GRjKz4fD5PHuqpQ9oWhcfa7nfAFaG0hByGmPZSiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003879;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=YhOjr16tppq2w4cvAPydhdQAb6PLlWVvsGYshihffv8=;
	b=P86283hSBebZ6O17IWw7bR9C1Qwhvj+TOKf1MEcR00t+YHKdRHIxF78JAYw9gB3BciB2
	 b7JOhJETRCM+mDRv0AwzAnnXX7CaX98aNtqgj+ylis2OYQuAKvzrEJsfi4OrojA7b/xOS
	 ri8lyV4cZLtKTt8LDrf6VTO1/cQpHLdxDnB1a2vz+gJ5xgASYDFmre31dcZpeh3Q5nc0T
	 t+8B4F5Ut6mkgdqB+i4OEBfWVFLAHaFsJNpDMtSa6noZ0mi7cz1aIl9UKlho7RulWN9fa
	 xjLfjx8rlguxWzVH0833VSt8IGhvue/2/B6nP+7Rpri3q6Aylfu991u3KsAtZRkW4cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Whc1BkdR;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1395D606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:44:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1395D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Whc1BkdR
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 931174E41970;
	Fri, 11 Dec 2026 15:44:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5599C60223;
	Fri, 11 Dec 2026 15:44:37 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 849FF11ED0BBD;
	Fri, 11 Dec 2026 16:44:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797003872; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=YhOjr16tppq2w4cvAPydhdQAb6PLlWVvsGYshihffv8=;
	b=Whc1BkdR69nqJP8nuymzBqIIUNgr7B5ntPJFJT9S48+ARsKaIrtRIHXG7+K4yRniGozoVm
	i63LO8WumkO5P6Js3RZmBlTPZFqIglt4GN5RuYbaA+Uq2TvPJt42XMm6NAJpwaAqj6rX4+
	EdpYozR2fwiqAgeNiUom4naSpWzsWasAGvjjonfV7CgTe9Hibl0/03C6bZ8ZyYgXn9l444
	ka5vJ3MTgFgxWxVqrhC3RUh3CWmQ5ER8bZLkGjL6nowcwfKo7SHla0237RbuaJzetCaoPC
	Rk28pTD9eVi3pcjJaGhgOTSABP8kEA52o2DCeI7GjK/CBc0RiLYr6ik2qhfk4w==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
To: Michele Salerno <mikysal78@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, Michele Salerno
 <mikysal78@gmail.com>
Subject: Re: [PATCH] ARM: dts: marvell: armada-385-linksys-rango: fix wifi
 card resets described as LEDs
In-Reply-To: <20261023175302.2102555-1-mikysal78@gmail.com>
References: <20261023175302.2102555-1-mikysal78@gmail.com>
Date: Fri, 11 Dec 2026 16:44:29 +0100
Message-ID: <874icj3jqa.fsf@BLaptop.bootlin.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

Michele Salerno <mikysal78@gmail.com> writes:

> On the WRT3200ACM, mpp45 (gpio1 13) and mpp46 (gpio1 14) are described as
> the "wlan_2g" and "wlan_5g" LEDs, but they are the PERST# lines of the
> 2.4GHz and 5GHz 88W8964 cards: driving them low holds the card in reset.
> With a LED trigger on them (e.g. netdev on the wifi interface, or
> phyXradio) the card disappears from the bus, its config space reads
> 0xffffffff, and mwlwifi logs "adapter does not exist", "buffer is NULL for
> tx done ring" and "can't get hw specs" until the next reboot.
>
> Drop the two LEDs and describe the lines as the reset GPIOs of the PCIe
> ports they belong to (pcie1: 5GHz card, pcie2: 2.4GHz card).
>
> Link: https://github.com/openwrt/openwrt/issues/9517
> Fixes: 41c865209626 ("ARM: dts: mvebu: add support for Linksys WRT3200ACM=
 (Rango)")
> Signed-off-by: Michele Salerno <mikysal78@gmail.com>

Applied on mvebu/dt

Thanks,

Gregory
> ---
>  .../dts/marvell/armada-385-linksys-rango.dts  | 31 +++++++++++++------
>  1 file changed, 22 insertions(+), 9 deletions(-)
>
> diff --git a/arch/arm/boot/dts/marvell/armada-385-linksys-rango.dts b/arc=
h/arm/boot/dts/marvell/armada-385-linksys-rango.dts
> index 4ab45f2..5209e06 100644
> --- a/arch/arm/boot/dts/marvell/armada-385-linksys-rango.dts
> +++ b/arch/arm/boot/dts/marvell/armada-385-linksys-rango.dts
> @@ -63,20 +63,33 @@
>  		gpios =3D <&gpio0 21 GPIO_ACTIVE_LOW>;
>  		label =3D "rango:white:sata";
>  	};
> +};
>=20=20
> -	led-wlan_2g {
> -		gpios =3D <&gpio1 13 GPIO_ACTIVE_LOW>;
> -		label =3D "rango:white:wlan_2g";
> -	};
> +&gpio_leds_pins {
> +	marvell,pins =3D "mpp21", "mpp56";
> +};
>=20=20
> -	led-wlan_5g {
> -		gpios =3D <&gpio1 14 GPIO_ACTIVE_LOW>;
> -		label =3D "rango:white:wlan_5g";
> +&pinctrl {
> +	pcie_reset_pins: pcie-reset-pins {
> +		/* mpp45: 2.4GHz card reset, mpp46: 5GHz card reset */
> +		marvell,pins =3D "mpp45", "mpp46";
> +		marvell,function =3D "gpio";
>  	};
>  };
>=20=20
> -&gpio_leds_pins {
> -	marvell,pins =3D "mpp21", "mpp45", "mpp46", "mpp56";
> +&pciec {
> +	pinctrl-names =3D "default";
> +	pinctrl-0 =3D <&pcie_reset_pins>;
> +};
> +
> +&pcie1 {
> +	/* 5GHz card */
> +	reset-gpios =3D <&gpio1 14 GPIO_ACTIVE_LOW>;
> +};
> +
> +&pcie2 {
> +	/* 2.4GHz card */
> +	reset-gpios =3D <&gpio1 13 GPIO_ACTIVE_LOW>;
>  };
>=20=20
>  &nand {
> --=20
> 2.47.3
>

--=20
Gr=C3=A9gory CLEMENT, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
