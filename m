Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831952;
	b=WhFBqQ4BdK0RKiW5HkYIsL6OudacMF6iDXVo78fCSIOlTk8zHLiQeYLcbBaP81vMRkMN
	 B13G4KFnyNjdy3Yu1/U1stZytMusxCaWdAxMO3ORF7J43xPtbomSqF5CXKQpANoZPkaM7
	 y9Rxn5Ffo3tI0MIM4iA7sJekI0baz7RydI0f50fAkjsqjzY4HtJvuUe05PuZA+HW47tZl
	 s/ulBJ6idYyIUkKFW2u8o3Gd5abKSksaMJGHyiTJl0NvSnNWWrl9wRzVQZoY4//zDnWnQ
	 jfo9t7dqAjmOAtg1iph7mAcCi9KzRuHP1nMbtHIS5pFVUjwVDOhE5jVPHhFTvQYEnJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831952;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vxQNZGJ7wBoF70SIo/o6oGPq6RgV75X0mOj93sOVjcc=;
	b=Me4Haws7jhiGm40WBFFSej2RObrcoL/o4F1sf7fq4H5wjTTckSge/4ZyILCi/vgeC8/W
	 IuvVDZge5pcsk4UxxWFUj/FTSVgSfZECdGbDWvdDcGMcm5kPzrJw7fFgfBmMNmhRCztVm
	 16RhKyc0BjAzUq58SDjmyVNkpHdUcoYlBBHjhAvk0ZkxObV3+V/Tu73PxCyZ8wQdj4dfV
	 GzoCySPZ5tfRkmqIl4Z7ca04bbWU/otPCKDPfU30Y08KW4kx/moli0+8yS6nwl8hRK/Cl
	 qVzqEUbbfEE7lbLu4vHMbDH3Q2vOwqT+eLfQKNewTOf9RowZ1Ko3e5cG1dq1+M3pI2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FeJSWT/q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F2BB606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 15:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FeJSWT/q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CD2D1F00936;
	Wed,  9 Dec 2026 15:59:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831951;
	bh=vxQNZGJ7wBoF70SIo/o6oGPq6RgV75X0mOj93sOVjcc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FeJSWT/qmp0Kqq6WC1Hi8rZN7Im19y7Uounuw5km3fqcRbBOHU9385Q4jYMmIZRzC
	 S1JXtLFNNMYVPCBB+iciU3ZarR++A1+1fCbqLBwntV3Y0IWrDIETzrY4F9h2FlS+lb
	 5HyTKiEr5esviDSl0/U4kIia/9vaxJdH3O+1NdgGuUjps9mtKYrUUmffgqPNAXF18B
	 OWOxingtO5YSmjt50n7IlC2kUGk/BSvbaDV9jaXNCnxdusxJq/yqOMWJyqy4W7R7tE
	 OITcKgUa0WWjoZw+fADHjG4QmS0+jqC7WcoBwZnUNovISB8Xj/GSh1HafPk3YbpwDe
	 isAVsE2dk58Vg==
Message-ID: <sashiko-outbox-259116@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] ARM: dts: ti/omap: am335x: add kamstrup emperor
 platforms
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bruno Thomsen" <bruno.thomsen@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209154559.19743-2-bruno.thomsen@gmail.com>
References: <20261209154559.19743-1-bruno.thomsen@gmail.com>
 <20261209154559.19743-2-bruno.thomsen@gmail.com>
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
Date: Wed, 09 Dec 2026 15:59:11 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dts: am335x: spi0 pin direction contradicts gpio0 MOSI/MISO
  line names
- [Low] dts: am335x: dead and conflicting gpio2 gpio-line-names in
  emperor dtsi
--

commit 3c3f2da24237c6af2d4c53b07d07d8a33d87195c
Author: Bruno Thomsen <bruno.thomsen@gmail.com>

ARM: dts: ti/omap: am335x: add kamstrup emperor platforms

This commit adds device tree sources for the Kamstrup READy Concentrator
1M/2M/2C and connectIQ IoT Gateway 500 platforms, along with a shared
am335x-emperor-common.dtsi include file.

> diff --git a/arch/arm/boot/dts/ti/omap/am335x-emperor-common.dtsi b/arch/=
arm/boot/dts/ti/omap/am335x-emperor-common.dtsi
> new file mode 100644
> index 0000000000000..123dacfd284f1
> --- /dev/null
> +++ b/arch/arm/boot/dts/ti/omap/am335x-emperor-common.dtsi

[ ... ]

> +&gpio2 {
> +	gpio-line-names =3D

[ ... ]

> +		"LED2",
> +		"LED3",
> +		"LED1",
> +		"LED4",
> +		"MMC0_DAT3",
> +		"MMC0_DAT2",
> +		"MMC0_DAT1",
> +		"MMC0_DAT0",
> +		"MMC0_CLK0",
> +		"MMC0_CMD";
> +};

[Severity: Low]
Should &gpio2 gpio-line-names be defined once in
am335x-emperor-common.dtsi instead of being overridden by both board files?

Both am335x-emperor.dts and am335x-emperor-mini.dts redefine &gpio2
gpio-line-names identically, using "LED_1".."LED_4" and "MMC0_CLK"
instead of "LED1".."LED4" and "MMC0_CLK0".  That makes this definition
dead code in both compiled DTBs and duplicates the array across boards.

[ ... ]

> +&spi0 {
> +	status =3D "okay";
> +	pinctrl-names =3D "default";
> +	pinctrl-0 =3D <&spi0_pins_default>;
> +	ti,spi-num-cs =3D <1>;

[Severity: Medium]
Does &spi0 need ti,pindir-d0-out-d1-in, or are the SPI0 line names swapped
in &gpio0?

Without ti,pindir-d0-out-d1-in, omap2_mcspi_setup_transfer() defaults to
MCSPI_PINDIR_D0_IN_D1_OUT, configuring SPI0_D0 (gpio0[3]) as MISO and
SPI0_D1 (gpio0[4]) as MOSI.  Both am335x-emperor.dts and
am335x-emperor-mini.dts name gpio0[3] "SPI0_MOSI" and gpio0[4] "SPI0_MISO".

If the board wires D0 to flash MOSI and D1 to flash MISO, omitting
ti,pindir-d0-out-d1-in breaks communication with flash@0 and drives D1
against the flash MISO output.  Otherwise, the "SPI0_MOSI" and
"SPI0_MISO" entries in &gpio0 are reversed on both boards.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209154559.1974=
3-1-bruno.thomsen@gmail.com?part=3D2
