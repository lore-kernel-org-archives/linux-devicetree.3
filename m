Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796403939;
	b=oKOBM/tLBWycK1m2R9kRHjVyEVsj/vP9toJtMtIjGoz30XVWEW+fUrQcaWLssc1Xc7cV
	 RTjeMFqhKRAvSaA+sC9ZIHElLPdiT7S7kY77FOd9yCffvyzMNH+x/JWFm+5Fev7jR9Y6j
	 Hde2UEkTRLFUHK6mRjBzcsq9fNV5yvI4gdwhkJSPTpZJ+fmF49GutAl/VCZMUSrC0h+DC
	 vIISzdOMhATHd1uFdzMBtZmMe4fanRpGciMkdHYl4S2ypymJNNjENbp7sDe18nHms+e0e
	 OJptok622WHpLMqG8o8zNaMgVEB6M3cDOI6Y7rVbARpGAyXFKgHmL0wbk6C5AW+ABzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403939;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=YQ6abRpA7zny+PB50ol371jNanrAvI2u3WolVpzjZK4=;
	b=uZDvvVo1XbG7PM+RoY56GkHz26YnnCdZLWpANUu7LAymhFAevbK2QpLjoCF3VRos9Vih
	 XLWfFaTcl7Agyn3HrpMMH/cmOyZMBjkCAEb+0liN8M06ftYKcmBX6xjliZfPZ0ydxUBt3
	 zZ94qIt+iv7JeJJx44P8RAplJk0UWk5E8jZx7DA9CmwUK2MhPh3ocOoIh17cTnN5o4xFQ
	 iOP/m42lnKUFzvookJd9pV5K6e29IlvJ/x9J6alaI7NTRrv+yfOiRDcgcTVO259aduhJG
	 yI76509NGhHHlXJRVj2BQuugDfsjhW5sP65x72FnC3zt0cqpLtCO4K4dZSr2byqqE8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PSTAJI3x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70589606A32C
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 17:05:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PSTAJI3x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2BDB1F000CE;
	Fri,  4 Dec 2026 17:05:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796403939;
	bh=YQ6abRpA7zny+PB50ol371jNanrAvI2u3WolVpzjZK4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PSTAJI3x0nNLxVHvASC7BLNqqnL4lq1LFFsPK45VzJOqXo1pXZq2f6H4fgn59u62R
	 Fxi9ufAAu8MVmx6Zn670laKN2AAWWXJcmYH7ZMLLnpz+lvzAJMRbpwIQG93fyTAnR8
	 Hp3TigtCptZbJXbJuHH/2U03W7vaLc4lvT5V19ZwGVw2U9VcNrY4oDB1khgJsHlMhs
	 MNO37ENBN2s38NMFh+t+XLtRt0lYKllgh6x/7lH8lqWJ5TwqgKQ0EBipF7rg7Kuro+
	 LuG57kAplK1HEsUgYYWnWeW+RuIdpQzVHVxMmwUYnYAntkD7oCapMtI3Kt3VaGMOOU
	 piFLd5Buub7OQ==
Message-ID: <sashiko-outbox-250259@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 1/5] arm: dts: st: add bootph properties for
 STM32MP13 boards
Reply-To: sashiko-reviews@lists.linux.dev
To: "Patrice Chotard" <patrice.chotard@foss.st.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204-upstream_uboot_properties-v8-1-d6d1e68661cc@foss.st.com>
References: <20261204-upstream_uboot_properties-v8-0-d6d1e68661cc@foss.st.com>
 <20261204-upstream_uboot_properties-v8-1-d6d1e68661cc@foss.st.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 17:05:38 +0000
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
- [Medium] ARM: dts: stm32: missing bootph-all on PMIC ancestor nodes in
  dhcor-dhsbc
- [Low] arm: dts: st: duplicate SoC and SoM bootph properties in board
  DTS files
--

commit f55e23a90bdae51a53a485e10f5ebbd1d35eeafb
Author: Patrice Chotard <patrice.chotard@foss.st.com>

arm: dts: st: add bootph properties for STM32MP13 boards

This commit adds bootph-* properties to the STM32MP135F DHCOR DHSBC and
STM32MP135F DK device trees to describe nodes needed in early boot phases.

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
This isn't a bug, but stm32mp135f-dhcor-dhsbc.dts and stm32mp135f-dk.dts
duplicate identical bootph-* properties for 20 always-enabled SoC nodes
from stm32mp131.dtsi (/firmware/optee, /psci, /soc, bsec, etzpc,
gpioa-gpioi, pinctrl, rcc, scmi, scmi_clk, scmi_reset, and syscfg).

Similarly, stm32mp135f-dhcor-dhsbc.dts tags SoM nodes defined in
stm32mp13xx-dhcor-som.dtsi (iwdg2, qspi, flash0, uart4, and the core
PMIC rails).  Moving these into stm32mp131.dtsi and
stm32mp13xx-dhcor-som.dtsi would avoid duplicating them across boards.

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
Are bootph-all properties missing on the parent nodes of these STPMIC1
regulators (i2c3, pmic, and regulators) and on the vin supply?

In stm32mp131.dtsi and stm32mp13xx-dhcor-som.dtsi, these seven
regulators sit under i2c3 -> pmic -> regulators, and vdd_ldo2 and vdd_sd
take vin as their supply, none of which carry a bootph-* property.

Because bootph-* flags do not propagate upward, early-boot DT filtering
strips the untagged ancestors and pre-relocation driver binding cannot
probe i2c3 or the STPMIC1 MFD, leaving these regulators unreachable.
Adding bootph-all to i2c3, pmic, regulators, and vin would fix this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-upstream_u=
boot_properties-v8-0-d6d1e68661cc@foss.st.com?part=3D1
