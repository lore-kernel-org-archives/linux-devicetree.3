Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000928;
	b=EdPLr5GL/e8qbNI0er3Sxn5Im+4NCVT3szVGrhZqgeuuPIHfnNgknQB+xe+JRD/1vqUe
	 fn1sXIsIrGPrTTNmKe5RGf5H1Lo+5VuJkcGkBVIUmgKSUipXWOeUzUIK/Cl4zEsypBdqW
	 ry/pRZeZyRWEhn6kzNMhrXDs1gtvZNEL/JvyEOxRpij0EmCXb2gh6/Mtqgd7/loMCbp7W
	 OXwuKvh6OOnvYP5KMqljCmcvoaZvhxWKrjrjotiENx0UgdpA9oMVSywUOZswYCa5bhV2R
	 fI5YbGR0Eg+brIiupghOE8vkNHmAzzIjM6zY/8pKv4GQUsLXCkNZedQOlPPCH/3N4PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000928;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=wFIRS+/OB9Keb8ARLCAPa2BdeurMZ4jV4TboQ2Kh4dA=;
	b=owdNm8IY2Vgxr7mUpmASl99nY/Hl/BfE0PLpt1I0j+/PxBsVpEsnw8CB3qOs3F/ZPIyf
	 225tIHOqHmbN/WCIr9Tm1UzKSA8CiI7Yj46aU3L272rS9hzWjWh7DbnrpupmHYap3Ru2S
	 gQpqxhd+lnF3wSxNWV87eYFsDAsZm4rgkVBMshON4NFatvQ3t8sAZsYJRXFIUcEIMP+b+
	 yv31k0eZQqCYYcJCf4VuiHVrpEzmSj70ekliw9n+u4V3flMnCPa/P60hBHhY+F8GRStlv
	 JHusYPGNMw7sRqyf4FHwjviNSE5lFFMUzY92O/kpxvdcHp0xEDLnzOsqdUXhkKWN+CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=G8FKO7S2;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A157B606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A157B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=G8FKO7S2
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id BE031C000A4;
	Fri, 11 Dec 2026 14:55:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BC3E460223;
	Fri, 11 Dec 2026 14:55:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B63C711ED0B67;
	Fri, 11 Dec 2026 15:55:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797000921; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=wFIRS+/OB9Keb8ARLCAPa2BdeurMZ4jV4TboQ2Kh4dA=;
	b=G8FKO7S2P46UECsWHKngNMF9sBxUc45Q2DXYHXhOZodd+ZhckJ7etUjvUGl3b5ih2J2+El
	1b/3XBMsIMgT6YWLv8EY5gjMacHg2ranjvMpqyK/2o/DWdClo+fPl0CUEcHkRgbbkJe1kD
	ER4tqQk3QkUb5s99eTLWP7GS1w3tMOReSxW942qJOutX6VG8OBg7jn65t6Q2JLEwBKhT+x
	iQvlmFzr7eJJ24E0x5/8r4HwCzL+761o1bIB023isCfHPw+1bNqcEWZSmx61B6iW8MxLle
	GDAMKOFsosOON855g2B1uq7WuYcXS03IWv1fcgNAZGivgj4eBfiU5tTjlQSKFg==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
To: Rosen Penev <rosenp@gmail.com>, linux-arm-kernel@lists.infradead.org
Cc: Andrew Lunn <andrew@lunn.ch>, Sebastian Hesselbarth
 <sebastian.hesselbarth@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, "open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE
 BINDINGS" <devicetree@vger.kernel.org>
Subject: Re: [PATCH v2] ARM: dts: helios5: sort pins alphabetically
In-Reply-To: <20261128064938.9951-1-rosenp@gmail.com>
References: <20261128064938.9951-1-rosenp@gmail.com>
Date: Fri, 11 Dec 2026 15:55:19 +0100
Message-ID: <877bhf3m08.fsf@BLaptop.bootlin.com>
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

Rosen Penev <rosenp@gmail.com> writes:

> Rename some pins to have helios prefixes for consistency.
>
> Also use hyphens in fan pinctrl node names.
>
> dtc W=3D1 warns about the underscores in the fan pinctrl group node
> names:
>
>   Warning (node_name_chars_strict): .../helios_fan1_pins: Character '_' n=
ot recommended in node name
>
> Use hyphens like every other pin group in this file. The labels are
> unchanged, so no references need updating.
>
> Signed-off-by: Rosen Penev <rosenp@gmail.com>


Applied on mvebu/dt

Thanks,

Gregory

> ---
>  v2: sort pins alphabetically instead of just fixing fan1 pins
>  .../boot/dts/marvell/armada-388-helios4.dts   | 38 +++++++++----------
>  1 file changed, 19 insertions(+), 19 deletions(-)
>
> diff --git a/arch/arm/boot/dts/marvell/armada-388-helios4.dts b/arch/arm/=
boot/dts/marvell/armada-388-helios4.dts
> index d4ed47ae73c5..50a80ae659c4 100644
> --- a/arch/arm/boot/dts/marvell/armada-388-helios4.dts
> +++ b/arch/arm/boot/dts/marvell/armada-388-helios4.dts
> @@ -164,7 +164,7 @@ expander0: gpio-expander@20 {
>  					reg =3D <0x20>;
>  					vcc-supply =3D <&reg_3p3v>;
>  					pinctrl-names =3D "default";
> -					pinctrl-0 =3D <&pca0_pins>;
> +					pinctrl-0 =3D <&helios_pca0_pins>;
>  					interrupt-parent =3D <&gpio0>;
>  					interrupts =3D <23 IRQ_TYPE_LEVEL_LOW>;
>  					interrupt-controller;
> @@ -268,18 +268,32 @@ usb3@f8000 {
>  			};
>=20=20
>  			pinctrl@18000 {
> -				pca0_pins: pca0-pins {
> -					marvell,pins =3D "mpp23";
> +				helios_fan1_pins: helios-fan1-pins {
> +					marvell,pins =3D "mpp41", "mpp43";
>  					marvell,function =3D "gpio";
>  				};
> -				microsom_phy0_int_pins: microsom-phy0-int-pins {
> -					marvell,pins =3D "mpp18";
> +				helios_fan2_pins: helios-fan2-pins {
> +					marvell,pins =3D "mpp48", "mpp55";
>  					marvell,function =3D "gpio";
>  				};
>  				helios_i2c1_pins: i2c1-pins {
>  					marvell,pins =3D "mpp26", "mpp27";
>  					marvell,function =3D "i2c1";
>  				};
> +				helios_io_led_pins: helios-io-led-pins {
> +					marvell,pins =3D "mpp49", "mpp50",
> +						       "mpp52", "mpp53",
> +						       "mpp54";
> +					marvell,function =3D "gpio";
> +				};
> +				helios_pca0_pins: pca0-pins {
> +					marvell,pins =3D "mpp23";
> +					marvell,function =3D "gpio";
> +				};
> +				helios_phy0_int_pins: microsom-phy0-int-pins {
> +					marvell,pins =3D "mpp18";
> +					marvell,function =3D "gpio";
> +				};
>  				helios_sdhci_cd_pins: helios-sdhci-cd-pins {
>  					marvell,pins =3D "mpp20";
>  					marvell,function =3D "gpio";
> @@ -294,20 +308,6 @@ helios_system_led_pins: helios-system-led-pins {
>  					marvell,pins =3D "mpp24", "mpp25";
>  					marvell,function =3D "gpio";
>  				};
> -				helios_io_led_pins: helios-io-led-pins {
> -					marvell,pins =3D "mpp49", "mpp50",
> -						       "mpp52", "mpp53",
> -						       "mpp54";
> -					marvell,function =3D "gpio";
> -				};
> -				helios_fan1_pins: helios_fan1_pins {
> -					marvell,pins =3D "mpp41", "mpp43";
> -					marvell,function =3D "gpio";
> -				};
> -				helios_fan2_pins: helios_fan2_pins {
> -					marvell,pins =3D "mpp48", "mpp55";
> -					marvell,function =3D "gpio";
> -				};
>  			};
>  		};
>  	};
> --=20
> 2.56.1
>

--=20
Gr=C3=A9gory CLEMENT, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
