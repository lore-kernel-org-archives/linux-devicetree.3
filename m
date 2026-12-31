Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687470;
	b=fD7BQcDtULAei+0WilhG3sk68491rph9N0LrZEEfd9LLq/EtApa8e+W+w9Zss9LrYCSI
	 J2FLNLYNS/JerPDUIWxxRGg7Ch2y9AOX9VVO0XWRi7034VpRA32Y73AlHolHweHTkxawj
	 51gQEQ7pbykDdAfMZeuu2IN5ucN/e1FpSh/Jhu0pQc3zpATFuXVy/0OcDDYl72WfS0cs3
	 rdQ61v88w44cUi2URQ48WNUiuJE8wwJzcq5Bjmlb8XmwPD1sA+mB31dgF/97HITaHONQl
	 GkthO75nNI5Rfk5pymoY99oSTJdvyvgs9XdKWRBk2CV0sJYKVPhfkQ9cmq2IKVFAUEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687470;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/Frm4JG9XXU4LQQD87ABGUy6umBK5j4WCCjoDkPwZIE=;
	b=PsVa15E3dy0cG1PA9v7ykc5mwUyspVzCfse7jA80BNzeuyl+Swc6qZ8z6OTpS0nNRpRm
	 kGaVRECvHxirmmC55MEGXPhVBF3Z2QT/nw9Eb2JjFwSiA7ERIXpUfnc6fkTkJY8A9rxfr
	 bu37Tl0ZOPaEuK69GCCKqiOwuMFhc0fDGjXuJ/QqzaBnA65A1EqpppqqyX9bok8aiL7sT
	 omjwym+kjYaNK8HMZB6t+VD6p/wzMwdMEt9P12GNxJMWnwjltX1sgzwHYF77iX4C6umfq
	 SzG9t9T+/8yTTtXdZ9X2veyWQPMR9bxNVJk/lNuerfpOGkiWGE2DKVED5k+37AZQOtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZkaOgdg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6158E606A31F
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 03:24:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZkaOgdg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 122511F000DA;
	Thu, 31 Dec 2026 03:24:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798687470;
	bh=/Frm4JG9XXU4LQQD87ABGUy6umBK5j4WCCjoDkPwZIE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kZkaOgdgS22hV2p943SHjiQG4MRKAR8c57djc9B4TmuKZCtfIM3LyRsovIgo1VLZl
	 6CKyEyLK9Wu5vKb7fC7t6ydCJT5+F5TrMyTNeOtExjk718W4lh2qws6EbPIH0D9HJ8
	 YYfrQCMAjJpta8X8a9Xw6eYI2xUQAa3cfvaXWRLmKuZESjce/WvQ4VVd8NmEFaZNH7
	 r1ja3CRjKyM4Yh+8z5tmXQ62i8CoLtm+UlLk2BNIICS4+S5otTjL5mpimA2j/eH/75
	 l514RozjiAFAlNMNfOC6r8pTDJMle2TPP/Kc8FV7w5bXCKyu2cR4insOxics/Xsyfk
	 s7lnL2gofMmtw==
Message-ID: <sashiko-outbox-293530@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 3/3] ARM: dts: ti: omap: espresso-common: Use
 voltage for ALSOUT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Carson White" <carsonwhite060@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231031457.56-4-carsonwhite060@gmail.com>
References: <20261231031457.56-1-carsonwhite060@gmail.com>
 <20261231031457.56-4-carsonwhite060@gmail.com>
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
Date: Thu, 31 Dec 2026 03:24:29 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ARM: dts: omap: espresso gp2a_shunt encodes synthetic IIO
  array index 15
- [Low] ARM: dts: omap: Fixes tag depends on un-tagged IIO commit
  509ae60f7f44
--

commit 62fa80be9e107a9ddbbb3c42bdcbeac794106f55
Author: Carson White <carsonwhite060@gmail.com>

> ARM: dts: ti: omap: espresso-common: Use voltage for ALSOUT
>
> The GP2AP002 light sensor needs a current reading from the 24 ohm
> shunt. The current ADC selector supplies only raw temperature
> codes, so the shunt fails channel configuration with -EINVAL.
>
> Select the calibrated voltage view of TWL6032 input 4 instead.
> The physical connection and resistor value stay the same.
>
> Fixes: f768d54723d1 ("ARM: dts: ti: omap: espresso-common: Add common dev=
ice tree for Samsung Galaxy Tab 2 series")
> Signed-off-by: Carson White <carsonwhite060@gmail.com>

[Severity: Low]
Should this Fixes: tag be dropped or matched on commit "iio: adc:
twl6030-gpadc: Expose TWL6032 input 4 voltage"?

Because only this DTS patch carries a Fixes: tag, an ARM DTS fixes branch
or stable backport can pick it without that IIO driver change.  Without it,
indio_dev->num_channels stays 15 and __fwnode_iio_simple_xlate() rejects
<&gpadc 15> with -EINVAL during gp2a_shunt probe.

> diff --git a/arch/arm/boot/dts/ti/omap/omap4-samsung-espresso-common.dtsi=
 b/arch/arm/boot/dts/ti/omap/omap4-samsung-espresso-common.dtsi
> index 07c76a80cfff3..d39cde85cf58c 100644
> --- a/arch/arm/boot/dts/ti/omap/omap4-samsung-espresso-common.dtsi
> +++ b/arch/arm/boot/dts/ti/omap/omap4-samsung-espresso-common.dtsi
> @@ -205,7 +205,7 @@ vibrator {
> =20
>  	gp2a_shunt: current-sense-shunt {
>  		compatible =3D "current-sense-shunt";
> -		io-channels =3D <&gpadc 4>;
> +		io-channels =3D <&gpadc 15>;
>  		shunt-resistor-micro-ohms =3D <24000000>; /* 24 ohms */
>  		#io-channel-cells =3D <0>;
>  	};

[Severity: Medium]
Does changing gp2a_shunt to <&gpadc 15> lock a Linux-specific IIO array
index into the Devicetree ABI?

The shunt is wired to physical TWL6032 input 4, while hardware channel 15
is a distinct input (the internal test network in twl6032_ideal).  Selector
15 is only the appended slot in twl6032_gpadc_iio_channels[], exposed
directly because twl6030-gpadc relies on __fwnode_iio_simple_xlate().

This collides with hardware channel numbering, leaves existing DTBs with
<&gpadc 4> broken on new kernels, and fails gp2a_shunt probe with -EINVAL
on kernels without commit "iio: adc: twl6030-gpadc: Expose TWL6032 input 4
voltage".

Keeping physical input 4 in DT and handling the voltage mode in the driver
(or via a proper channel binding and fwnode_xlate) would avoid encoding the
Linux array layout in the DTS.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231031457.56-1=
-carsonwhite060@gmail.com?part=3D3
