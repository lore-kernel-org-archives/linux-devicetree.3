Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653420;
	b=cJ4ITpDrLYxYMVjS4rYIp8jubMegLWMBJgEoiTdFa5fzq8QTwIU0eYoJbSu/uA4W45ip
	 9Ig2xu3oSCw0KDw7A/I/iAlOsEtnH+wWpgO7DuICd9KObJgxERXne0dOl9QUeZ15rE1rA
	 iyrsW91Sg6hKejYFhnxKX/DgtyJ0NGVShOgORB+68DkkK141GZuKhNFcUPVmeJPaWNxuV
	 3ZW+Np7ZnjHphFApdy8VlNtJD5MzOAQ3izjDiRydPKIT0oqEsXL7XkrFIMF6V18TIQgW+
	 CxJjFfzKA9C/riqXf8mrTUuEXMs5hR2v4/KVmywVGhutfHHGRQfKfvhhiGyc5T9XVZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653420;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=BYPOHz3cIdWrCtUc4YGhQuVXliOwzNghSsrU74y5Xrg=;
	b=Ha+naviDtcdauJLGJVmCRySfKbl7ho9WKbgtdwKkHeDDV5+bTpMwgZqH1iNKWtTO6D3C
	 M5OiYTUMewRzA1ZwvmKjbVbWyvGusAILG1RcnWtLCZInCK5IKMJmSiITb+Ka8EXGA4/TL
	 sTA1Ltc5/l5gL+JmM76o2QWAh7ZJgMuatCc0f2wHVKziYETqaHLTy05Bumx/vHmRycspu
	 d/EciGStMmJEjuxs134MQ9vwL5XWPnZ26gK7B/cK0EeDoZLdmwjNgBk2pjKQn0iTYBjdG
	 AGYdQqRHP2x2GyhUjOBSinQCmA8m0sQK6/YDk/GydcSBC5uhTYO9yf4WGQiaEYm/Gow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OpwAQiyW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E0A0606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 14:23:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OpwAQiyW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE6661F00936;
	Mon,  7 Dec 2026 14:23:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796653420;
	bh=BYPOHz3cIdWrCtUc4YGhQuVXliOwzNghSsrU74y5Xrg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OpwAQiyWIzrCXFcOKfkQc8r1l4Ig5XEJrAco9SowdXEJ/7UvuQTKiBnnXCClp08g2
	 sEXmZDc9I4Zo5M/5OFAbv9JJP3Q+/EknWqJ57gp/pRd8znQGGJNPYAcmhliNqQZFnV
	 l3aREyjWEy4A4Wlx5Pt7n8JhNhtmdmab6UTk2aHcXe/KqsstD9W3ozEhJicrpNAs5C
	 JEwD/+N5mhxy6T4UbZ4P/zD7IZEfkEFCr32sSXiSYDOnERpt1eRW2RO23t3WiM3XIL
	 XVpQpcTSCr0l6fz2Scwom7G+TOlPqHn1F6FD+NwlgD845l0Aj5eT0+Ony3rs4iHmAW
	 zZJy1PXlvKFIg==
Message-ID: <sashiko-outbox-254230@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 1/5] arm: dts: st: add bootph properties for
 STM32MP13 boards
Reply-To: sashiko-reviews@lists.linux.dev
To: "Patrice Chotard" <patrice.chotard@foss.st.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-upstream_uboot_properties-v9-1-f5fc541a9629@foss.st.com>
References: <20261207-upstream_uboot_properties-v9-0-f5fc541a9629@foss.st.com>
 <20261207-upstream_uboot_properties-v9-1-f5fc541a9629@foss.st.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:23:39 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ARM: dts: stm32: missing bootph-all on i2c3/pmic ancestors in
  dhcor-dhsbc
- [Low] arm: dts: st: duplicate SoC and SoM bootph properties in
  STM32MP13 board DTS
--

commit 4963d1afbc5558c3e6512610a182d8c0b47171f2
Author: Patrice Chotard <patrice.chotard@foss.st.com>

arm: dts: st: add bootph properties for STM32MP13 boards

This commit adds bootph-all and bootph-some-ram properties to
stm32mp135f-dhcor-dhsbc.dts and stm32mp135f-dk.dts to mark nodes needed
by early boot stages.

> diff --git a/arch/arm/boot/dts/st/stm32mp135f-dhcor-dhsbc.dts b/arch/arm/=
boot/dts/st/stm32mp135f-dhcor-dhsbc.dts
> index 9b8baed6a022a..bb60e8ef673d6 100644
> --- a/arch/arm/boot/dts/st/stm32mp135f-dhcor-dhsbc.dts
> +++ b/arch/arm/boot/dts/st/stm32mp135f-dhcor-dhsbc.dts
> @@ -31,6 +31,20 @@ aliases {
>  	chosen {
>  		stdout-path =3D "serial0:115200n8";
>  	};
> +
> +	firmware {
> +		optee {
> +			bootph-all;
> +		};
> +	};
> +
> +	psci {
> +		bootph-some-ram;
> +	};
> +
> +	soc {
> +		bootph-all;
> +	};
>  };

[Severity: Low]
Should the shared SoC and SoM bootph properties live in the common .dtsi
files instead of being duplicated in board DTS files?

Both stm32mp135f-dhcor-dhsbc.dts and stm32mp135f-dk.dts repeat identical
bootph tags for 20 core nodes from stm32mp131.dtsi (optee, psci, soc, bsec,
etzpc, gpioa..gpioi, pinctrl, rcc, scmi, scmi_clk, scmi_reset, syscfg).
Moving them into stm32mp131.dtsi also covers stm32mp133c-prihmb.dts.

Likewise, iwdg2, qspi, flash0, qspi_*_pins_a, uart4, uart4_pins_b, and the
core STPMIC1 rails (vdd, vdd_ddr, vddcore, vddcpu, vref_ddr) are defined
and enabled in stm32mp13xx-dhcor-som.dtsi, so moving their bootph-all tags
there leaves only carrier-specific overrides in stm32mp135f-dhcor-dhsbc.dts.

[ ... ]

> @@ -434,12 +538,21 @@ connector {
>  	};
>  };
> =20
> +&vdd {
> +	bootph-all;
> +};
> +
> +&vdd_ddr {
> +	bootph-all;
> +};
> +
>  /* LDO2 is expansion connector 3V3 supply on STM32MP13xx DHCOR DHSBC rev=
.200 */
>  &vdd_ldo2 {
>  	regulator-always-on;
>  	regulator-boot-on;
>  	regulator-min-microvolt =3D <3300000>;
>  	regulator-max-microvolt =3D <3300000>;
> +	bootph-all;
>  };
> =20
>  /* LDO5 is carrier board 3V3 supply on STM32MP13xx DHCOR DHSBC rev.200 */
> @@ -448,4 +561,17 @@ &vdd_sd {
>  	regulator-boot-on;
>  	regulator-min-microvolt =3D <3300000>;
>  	regulator-max-microvolt =3D <3300000>;
> +	bootph-all;
> +};
> +
> +&vddcore {
> +	bootph-all;
> +};
> +
> +&vddcpu {
> +	bootph-all;
> +};
> +
> +&vref_ddr {
> +	bootph-all;
>  };

[Severity: Medium]
Do the ancestor i2c3, pmic, and regulators nodes also need bootph-all here?

In stm32mp13xx-dhcor-som.dtsi, these seven regulators sit under i2c3 ->
pmic -> regulators, none of which carry a bootph-* property.  Without it,
U-Boot's fdtgrep strips their properties and skips pre-relocation binding,
leaving these regulator tags ineffective once the U-Boot overlay is dropped.

Adding bootph-all to &i2c3, &pmic, and its regulators child node would
match the other hierarchies here (such as etzpc -> qspi -> flash0).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-upstream_u=
boot_properties-v9-0-f5fc541a9629@foss.st.com?part=3D1
