Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797888526;
	b=y++KlU61IMn673dqNP4/LGonGF5YrEca/ARS+ntguaBgv2+xAyArEbQMV61K4H9KJ9JU
	 nW5DHlTOg0p5CCP3/Hwxg2QDlk9ZNTzv7qUnPaLcuEWSayXx50pKbLwhjc/0NqzXx5N2C
	 pRVN0UX+sPvJWHHvUefggioKqAa/D5Eid7Zz70HaBUohN5svxKBUEUkMeCOMUtM+Q3KT1
	 kAQLlYojijyQVfRwi/fI6X/4/gOorVEnSQ2k7MJ4ucF3zHDpEPwFEyO2U0miCP2/aRUsE
	 1gBoa0IQmYCatygWQbM2yPcENcV/SN68okcNXicWnrNU1cSf5JTVpmWR7j3u5rrbaTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888526;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9dziPGDk9ign0yiAyQizz0ORvc/m+8SNqe9ynZ9tll4=;
	b=rtFesUMR9mEWwZvJKVsYyLV1qUoayXRgDZJRycHoWnygGpfQ0dtTFaUFEITyNLFNXHVN
	 X8pQoB2eMzq0zwj1PlIagIo5FXxdm8LSl4FMwJBB7D4WXpIAR0YcoSpO8fVk06u2ORUhQ
	 0GOJgYwcqutDN3k4IKERwY64nJcDym8NJ5KRQvmjTVNbmV/Iwwxhw4nyS91YHgJAEATxX
	 e3gFfsBWuHwMRQ5pfbqrm0oRuSP2SGJtJM/Rw29ywHxrfykuGEwLyv3pR36l5CY7W+Va8
	 T+D84TMTGZWk/+wpHldGynTBFU0sQVgbXgEX+ieKy9b+XzIM1z/3B61U7CRTYekceaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzDkMeYX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C151F606A692
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 21:28:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzDkMeYX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F7571F000DD;
	Mon, 21 Dec 2026 21:28:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797888526;
	bh=9dziPGDk9ign0yiAyQizz0ORvc/m+8SNqe9ynZ9tll4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AzDkMeYXJACcKhE37j+VbGHuinKxY3aA5E2MITQkh3m5yR9WWW/4qBBHlVKLkIrk4
	 9jCp8Z7XDTWRosHmRAoQWWrv2cHwl3njxnRoL34wQnd86YUD/Kqs3Rfk65d6uRRvHo
	 QzuofBbnTnxVxqAmAwi2NXs0cIHr5gxk4s23rAjoAJC4bAgQPZHOnZ1K72a9HDvjeS
	 4Plb2iSja/T9v2HITYlV/LBDBRzK6DeLclYo1tK74lIZOy/bP6Sc6wi7JaNAvpxjnJ
	 xOd18uVroFmvr4VypGvDxVIp+yK/xZor8qj8WYhQQCKcPKstN/7bYxh+nngyRtwLME
	 c7sOLVqZmlPnA==
Message-ID: <sashiko-outbox-283342@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] ARM: dts: aspeed: jncrp: Add host BIOS SPI flash
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dawid Glazik" <dawid.glazik@linux.intel.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <ecd44fd4b62a07bb0d34b5c580cb1820fd4f50b8.1797890769.git.dawid.glazik@linux.intel.com>
References: <cover.1797890769.git.dawid.glazik@linux.intel.com>
 <ecd44fd4b62a07bb0d34b5c580cb1820fd4f50b8.1797890769.git.dawid.glazik@linux.intel.com>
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
Date: Mon, 21 Dec 2026 21:28:45 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ARM: dts: aspeed: overlapping SPI1 and QSPI1 pinctrl groups
  in spi1
- [Low] ARM: dts: aspeed: unused pinctrl_spi1cs1_default claimed in spi1
--

commit c7a88cce81419fb86df9af9e59a472d6f9a5061b
Author: Dawid Glazik <dawid.glazik@linux.intel.com>

ARM: dts: aspeed: jncrp: Add host BIOS SPI flash

This commit enables the SPI1 controller on the Intel JNCRP BMC and
describes the attached host BIOS SPI-NOR flash device.

> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts b/arch/a=
rm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
> index 8eae2b91feacd..3cdb90ff999ae 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
> @@ -300,6 +300,25 @@ &sgpiom0 {
>  	status =3D "okay";
>  };
> =20
> +&spi1 {
> +	pinctrl-0 =3D <&pinctrl_spi1_default>, <&pinctrl_spi1cs1_default>,
> +		    <&pinctrl_qspi1_default>;

[Severity: Medium]
Should pinctrl-0 list both pinctrl_spi1_default and pinctrl_qspi1_default?

In drivers/pinctrl/aspeed/pinctrl-aspeed-g6.c, group QSPI1 is a superset of
group SPI1, claiming pins AB11, AC11, and AA11 twice.  pin_request() raises
desc->mux_usecount to 2 and pinmux_enable_setting() overwrites
desc->mux_setting with the QSPI1 setting.

On probe deferral or unbind, pinctrl_free() disables SPI1 first, where
pinmux_disable_setting() skips pin_free() due to the mismatch.  Disabling
QSPI1 then only decrements mux_usecount to 1, leaving pin ownership leaked
and desc->mux_setting pointing at freed memory.

Reading debugfs pinmux-pins in pinmux_pins_show() then triggers a
use-after-free.  Because flash@0 uses dual-I/O bus widths (<2>),
pinctrl_qspi1_default also unnecessarily muxes pins AD11 and AF10 and can
likely be dropped (or pinctrl_spi1_default dropped if quad-SPI is intended).

> +	pinctrl-names =3D "default";
> +
> +	status =3D "okay";
> +
> +	flash@0 {
> +		compatible =3D "jedec,spi-nor";
> +		reg =3D <0>;

[Severity: Low]
Is pinctrl_spi1cs1_default needed when only flash@0 is defined?

Only chip select 0 is present, so aspeed_spi_probe() leaves CS1 unused, yet
pinctrl_spi1cs1_default muxes ball AC10 (GPIOZ0) to SPI1CS1 under strict
pinmuxing and blocks GPIO use.  Unless a CS1 child node is missing, this
pinctrl entry can be removed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797890769.gi=
t.dawid.glazik@linux.intel.com?part=3D3
