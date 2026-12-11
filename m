Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010318;
	b=UUxSY1hoGYD5rnCUaV4vEyyyN/31ACCi4RZ06OsfPEXofKEHIBFqAX9io4kYwu4WqIXD
	 XS+yFZ+OHKOkhcsWhdjbIcehNYlGGgcS/uRHwKrP296EE9vDgGJQD3Y82OG5MWGE8k09B
	 Dgeoi71xoPYcPhx7UG/gAdIsP4cXt6skdR3t6L8a8VJqe80kN3PfqZVcZUAiOUq8BuruN
	 nxIma4KMzbs7GjY7MfjBCMGply3MMjyjs+5WF3sayKBziNtxOfdw1bzy8xHg6GwGdANs3
	 mD+7nf+wuuJz5Z6frXKbbQdNtTeuzkCdeF4RMimCW7hcIw+ttUIj7gd6feZOIqb/Wwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=/9mr/RJw+L1kFb+OUt3vN4wMuXNB3YAaOtEx8/KIRag=;
	b=OFgo1naSgMUo78MXGPb4UFVFwt1EyJgnrMjgwB/JEXXTnI6LYjEgx1O67TRW2bKxtyXf
	 K6QakVN0LIQ+BV52sLMajBU31nmDeDac1XJif4N+yBpauXPaTGb3Pkf+fvdDZGxbWW3fq
	 mOTVyn3LI6j9zS/jdbuCVvgkSnR3CGyoFsNNrYjGSjrPHrv7KbzII52/u2/jbP67WNnHP
	 6dpoX1BX8KyEicweAGQSLUD6JcYzGuFALNFA1GOVTuM/wIOhsAUgXebOrPmaKj55bTRdF
	 MCI4XH4YayarjUUbCXBkIfP9sXvGBk1oyudXhkjxGwZDKRh748uS6NMXNOKifrDb/Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PJ2keosl;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F31B606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 17:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F31B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PJ2keosl
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so11107125e9.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:31:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797010316; x=1797615116; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/9mr/RJw+L1kFb+OUt3vN4wMuXNB3YAaOtEx8/KIRag=;
        b=PJ2keoslLlvlCRGruZIImyeX0TzHL+GbcGrFnbk0NaBWTRiXmVI2nYb9Benys96K58
         WEi0Jdi8/2pjYYVvc7WmwLr/moWdghPxXdsZLq65LuMGvU0/njOPsdY1FhFaKZCsJuSa
         tlhac3+50jbqn7F2QH8aNb8xhQIU3MLIqIXpSU+VvuQarCUYeNRYtdgT371O20cSF7rb
         Rv0XqSESUmaYl3M+to1wln0lTwS52hkjTOM6UVq8ZMQcrAfPmU0FNbJxFjWvDGKPDoQz
         YmaOz1Eool/X58NlPE7SVFhjOkvi7bHmLbfUxFPbPfClQZZDo1K30OHpd5msZjFn3bkJ
         fMXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797010316; x=1797615116;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/9mr/RJw+L1kFb+OUt3vN4wMuXNB3YAaOtEx8/KIRag=;
        b=FKgNAI91LWi6FHmtAkQTXOb38xn9yl2mdBamifEdL+L5KD3hwgzpO/QavITGzH7YkZ
         wRHaCjGD/m3P3p6tpG9lz0rMTDXy14AaHBHQqGIUGvo8ZTIKUUG3Z9Ctwoli30BCUDtf
         YOH8aG8wRAzgLAIZYC0KS0VkUzdcCciUVFTQzI0yB1+cFyVm3TYT6q/WQ4KZf8qg+KbN
         rqwvMCtp5JQP4kJ4QJe7lhTtvWW7h3r2e6GhcH2pClzhLI3+533MjQUaKFdmjBzpUzUJ
         0o9i1jQhK/E7jLemEtFD56Fg6M1OXjtTKHQskzK9mUXkP77GVYR3fKwEj6lykDrfHkBF
         oQcA==
X-Gm-Message-State: APuU4Z/zNN/u7yG+nbTXfNQoFQ5JAAEyT7lGEojDl4ZFviq2HxR50OlZ
	5R05F2Kk7D771xKVKigj736JhbOJw2aP6Sw0yrOrmjxMm45ZQlq9CI13
X-Gm-Gg: AZFdTZcB8GO6r9EgMK7YRdsA/EbNDbVDqX8gjYfo8M8KfxqxTfYG2kWSMS1IHtfHlEK
	soiXWJHFzkY1AAF5xe5a0tDXdemnCGEVq4d0Ls+h4BtUkXH7uUiBYdf/Hqyw77MeuUKB2oFxkd7
	U/SyI82tGo2UBzLV4AEolfy2u0/jdOe0jVgT7ioXxaNsx2uO/ppbB2q1+INkH9bqtqN9Xu1RNb7
	reeCSEE3h7De9UKNZIPclBNGJJ9fDlKEhYGFLIvg4KXhIdg1RbaClkEAU/egRhXDOZmNs2IkM1Z
	WIF5sJ+jAEOfZbk3ebUEsGIB9FFzRtqosDlyc7RjSHiGbevfQAnsKjXaT9F/ACItrMO3QCRC9dB
	I+mf8F8E2BBmitipHOjq/bMLTiT95WxAGE8gwioPE25gnzpCFZKEVkZI/ZxfSqjHYBwSwxAyXOh
	szlUEEVJt6cP+tSfvT+/h3hag8FU24IhYmmftiYq23QTIFLbKTGV9E2xCapQiVGE0IL7OCJ0VEe
	YcYtAwAHNqknZkMHAgzCkDN1RW8NpZ9q9zaJOOyjz1Ota0IaX3U2+y2cMwZFT1MrWH5hpm1z0n+
	xBHXBbWkqsneVYROmKADRDF6oSmkmyhFQRAOOa2gSLPm97cPnU5kju1yv2t+3XGOAzKGOXXWjvO
	NwHHGwPWSejDsi4EViNZRJQW9RiUdNtLLEe7T6q+QRNGMAF8LlOeFl2VXm3+BBGTPLhRekeg8iV
	kUataLmyuFko5ompVc0tb3Lo+12ySkNZ2FWN7bVmjB2KMf+j4PUgvks0vIYM8LLdtMW7vDZx62L
	M5J12b0Vf9/7UrRpgKdu1fw0xQUQnvqyXajC5u+fTH7S1OcNwvTgJARPOQTE4dA/Q==
X-Received: by 2002:a05:600c:8b6f:b0:4bc:1355:47d9 with SMTP id 5b1f17b1804b1-4bc27a3df65mr62355725e9.26.1797010315612;
        Fri, 11 Dec 2026 09:31:55 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm67876235e9.15.2026.12.11.09.31.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:31:55 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>,
 rajanyadav0307@gmail.com
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 Andre Przywara <andre.przywara@arm.com>,
 Paul Kocialkowski <paulk@sys-base.io>, Rajan Yadav <rajanyadav0307@gmail.com>
Subject: Re: [PATCH v3 4/4] arm64: dts: allwinner: a133: Add KickPi K5C
Date: Fri, 11 Dec 2026 18:31:53 +0100
Message-ID: <LvYxWYr2RQGcc4T2_oG6ig@gmail.com>
In-Reply-To: <20261207-k5c-dt-v1-v3-4-e133fc771748@gmail.com>
References:
 <20261207-k5c-dt-v1-v3-0-e133fc771748@gmail.com>
 <20261207-k5c-dt-v1-v3-4-e133fc771748@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne torek, 8. december 2026 ob 03:19:39 Srednjeevropski standardni =C4=8Das=
 je Rajan Yadav via B4 Relay napisal(a):
> From: Rajan Yadav <rajanyadav0307@gmail.com>
>=20
> The KickPi K5C is a Single Board Computer (SBC).
> It uses an Allwinner A133.
> Add a device tree for PCB V1.3.
>=20
> Features:
> - 2 GB DDR3, 8-bit eMMC (HS200), microSD (card detect on PF6)
> - the AXP707 PMIC, DCDC2 + DCDC3 in dual phase for CPU
> - HYM8563 RTC on I2C3 (PH12/PH13)
> - power input: 12V jack or USB-C (5V)
> - 2 USB-A ports are behind a USB hub, power switch on PL8
> - blue status LED on PL10
> - debug UART on PB9/PB10
>=20
> The values come from board schematic V1.3.
> Checked them on the running board; register reads and the tests
> (eMMC, SD, USB, RTC, LED).
>=20
> Not described yet:
> - Ethernet: V1.3 schematic shows a Realtek RTL8211F PHY;
>   this board has a Maxio MAE0621A-Q2C (PHY ID 0x7b744411);
>   so left out for now.
> - Wi-Fi/BT module on MMC1
> - USB data on the USB-C port (not yet tested)
> - RTC alarm interrupt
> - display, camera, audio, IR, fan, battery
>=20
> Suggested-by: Andre Przywara <andre.przywara@arm.com>
> Link: https://lore.kernel.org/all/d4d89cf9-884d-424b-927d-5b6692f50327@ar=
m.com/
> Reviewed-by: Andre Przywara <andre.przywara@arm.com>
> Signed-off-by: Rajan Yadav <rajanyadav0307@gmail.com>
> ---
> Changes in v3:
> - empty lines before the status were removed in
>   &i2c3, &mmc0, &mmc2, &uart0 and &usbphy as asked
>   by Andre
> - long comment on ALDO3 dropped;
>   PL supply shown as comment in &r_pio (Andre)
> - Andre's Reviewed-by was added
>=20
> Anthropic's Claude Code (Opus 5.5) removed the empty lines,
> moved ALDO3 comment into &r_pio, added Andre's Reviewed-by,
> re-ran dtbs_check, a W=3D1 build and checkpatch.
> I reviewed the code line by line, ensuring
> correctness and purpose of change.
> I tested it on my K5C board.
>=20
> Changes in v2:
> - rebased on next-20261127; DTS unchanged
> - dropped the AXP707/AXP803 explanation (Andre)
> - corrected Ethernet note: v1 only discussed Maxio PHY,
>   now it also says schematic's RTL8211F (Andre).
> - moved AI note below "---" line
>=20
> Anthropic's Claude Code (Opus 5.5) drafted board file and Makefile in v1
> from board schematic (V1.3), KickPi's documentation,
> vendor's device tree (only for reference values), board measurements.
> For v2 it rebased the patch onto next-20261127;
> ran dtbs_check, a W=3D1 build and checkpatch.
> I reviewed the code line by line, ensuring correctness and purpose
> of change. I tested it on my K5C board.
> ---
>  arch/arm64/boot/dts/allwinner/Makefile             |   1 +
>  .../boot/dts/allwinner/sun50i-a133-kickpi-k5c.dts  | 226 +++++++++++++++=
++++++
>  2 files changed, 227 insertions(+)
>=20
> diff --git a/arch/arm64/boot/dts/allwinner/Makefile b/arch/arm64/boot/dts=
/allwinner/Makefile
> index d1f768dd6461..43c347ce1300 100644
> --- a/arch/arm64/boot/dts/allwinner/Makefile
> +++ b/arch/arm64/boot/dts/allwinner/Makefile
> @@ -25,6 +25,7 @@ dtb-$(CONFIG_ARCH_SUNXI) +=3D sun50i-a64-teres-i.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun50i-h64-remix-mini-pc.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun50i-a100-allwinner-perf1.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun50i-a133-helperboard.dtb
> +dtb-$(CONFIG_ARCH_SUNXI) +=3D sun50i-a133-kickpi-k5c.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun50i-a133-liontron-h-a133l.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun50i-a133-teclast-p80.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun50i-h5-bananapi-m2-plus.dtb
> diff --git a/arch/arm64/boot/dts/allwinner/sun50i-a133-kickpi-k5c.dts b/a=
rch/arm64/boot/dts/allwinner/sun50i-a133-kickpi-k5c.dts
> new file mode 100644
> index 000000000000..75ea2a107481
> --- /dev/null
> +++ b/arch/arm64/boot/dts/allwinner/sun50i-a133-kickpi-k5c.dts
> @@ -0,0 +1,226 @@
> +// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
> +/*
> + * Copyright (c) 2026 Rajan Yadav <rajanyadav0307@gmail.com>
> + */
> +
> +/dts-v1/;
> +
> +#include "sun50i-a100.dtsi"
> +#include "sun50i-a100-cpu-opp.dtsi"
> +
> +#include <dt-bindings/gpio/gpio.h>
> +#include <dt-bindings/interrupt-controller/irq.h>
> +#include <dt-bindings/leds/common.h>
> +
> +/{
> +	model =3D "KickPi K5C";
> +	compatible =3D "kickpi,k5c", "allwinner,sun50i-a133";
> +
> +	aliases {
> +		serial0 =3D &uart0;
> +	};
> +
> +	chosen {
> +		stdout-path =3D "serial0:115200n8";
> +	};
> +
> +	leds {
> +		compatible =3D "gpio-leds";
> +
> +		led {
> +			function =3D LED_FUNCTION_STATUS;
> +			color =3D <LED_COLOR_ID_BLUE>;
> +			gpios =3D <&r_pio 0 10 GPIO_ACTIVE_HIGH>; /* PL10 */
> +		};
> +	};
> +
> +	reg_usb1_vbus: regulator-usb1-vbus {
> +		/* USB-A port power switch, also powers the on-board USB hub */
> +		compatible =3D "regulator-fixed";
> +		enable-active-high;
> +		gpio =3D <&r_pio 0 8 GPIO_ACTIVE_HIGH>; /* PL8 */
> +		regulator-min-microvolt =3D <5000000>;
> +		regulator-max-microvolt =3D <5000000>;
> +		regulator-name =3D "usb1-vbus";
> +		vin-supply =3D <&reg_vcc5v>;
> +	};
> +
> +	reg_vcc5v: regulator-vcc5v {
> +		/* 5V rail, powered from the USB-C port or the 12V DC jack */
> +		compatible =3D "regulator-fixed";
> +		regulator-always-on;
> +		regulator-min-microvolt =3D <5000000>;
> +		regulator-max-microvolt =3D <5000000>;
> +		regulator-name =3D "vcc-5v";
> +	};
> +};
> +
> +&cpu0 {
> +	cpu-supply =3D <&reg_dcdc2>;
> +};
> +
> +&ehci1 {
> +	status =3D "okay";
> +};
> +
> +&i2c3 {
> +	pinctrl-0 =3D <&i2c3_ph_pins>;
> +	pinctrl-names =3D "default";
> +	status =3D "okay";
> +
> +	rtc@51 {
> +		compatible =3D "haoyu,hym8563";
> +		reg =3D <0x51>;
> +		#clock-cells =3D <0>;
> +	};
> +};
> +
> +&mmc0 {
> +	bus-width =3D <4>;
> +	cd-gpios =3D <&pio 5 6 GPIO_ACTIVE_LOW>; /* PF6 */
> +	disable-wp;
> +	vmmc-supply =3D <&reg_dcdc1>;
> +	status =3D "okay";
> +};
> +
> +&mmc2 {
> +	bus-width =3D <8>;
> +	cap-mmc-hw-reset;
> +	mmc-ddr-1_8v;
> +	mmc-hs200-1_8v;
> +	non-removable;
> +	vmmc-supply =3D <&reg_dcdc1>;
> +	vqmmc-supply =3D <&reg_eldo1>;
> +	status =3D "okay";
> +};
> +
> +&ohci1 {
> +	status =3D "okay";
> +};
> +
> +&pio {
> +	vcc-pb-supply =3D <&reg_dcdc1>;
> +	vcc-pc-supply =3D <&reg_eldo1>;
> +	vcc-pd-supply =3D <&reg_dcdc1>;
> +	vcc-pe-supply =3D <&reg_dldo2>;
> +	vcc-pf-supply =3D <&reg_dcdc1>;
> +	vcc-pg-supply =3D <&reg_dldo1>;
> +	vcc-ph-supply =3D <&reg_dcdc1>;
> +};
> +
> +&r_i2c0 {
> +	status =3D "okay";
> +
> +	axp803: pmic@34 {
> +		compatible =3D "x-powers,axp803";
> +		reg =3D <0x34>;
> +		interrupt-parent =3D <&r_intc>;
> +		interrupts =3D <0 IRQ_TYPE_LEVEL_LOW>;
> +	};
> +};
> +
> +&r_pio {
> +	/*
> +	 * PL0/PL1 are the I2C connection to the PMIC, so this would
> +	 * create a circular dependency:
> +	 * vcc-pl-supply =3D <&reg_aldo3>;
> +	 */
> +};
> +
> +#include "axp803.dtsi"
> +
> +&reg_aldo1 {
> +	/* AVCC, PLL and DRAM 1.8V */
> +	regulator-always-on;
> +	regulator-min-microvolt =3D <1800000>;
> +	regulator-max-microvolt =3D <1800000>;
> +	regulator-name =3D "vcc-pll-avcc";
> +};
> +
> +/* ALDO2 is for LPDDR and not used with the DDR3 on this board */
> +
> +&reg_aldo3 {
> +	regulator-always-on;
> +	regulator-min-microvolt =3D <3300000>;
> +	regulator-max-microvolt =3D <3300000>;
> +	regulator-name =3D "vcc-pl";
> +};
> +
> +&reg_dcdc1 {
> +	/* SoC I/O, USB analog, eMMC and SD card */
> +	regulator-always-on;
> +	regulator-min-microvolt =3D <3300000>;
> +	regulator-max-microvolt =3D <3300000>;
> +	regulator-name =3D "vcc-3v3";
> +};
> +
> +&reg_dcdc2 {
> +	regulator-always-on;
> +	regulator-min-microvolt =3D <810000>;
> +	regulator-max-microvolt =3D <1200000>;
> +	regulator-name =3D "vdd-cpux";
> +};
> +
> +/* DCDC3 runs in dual phase with DCDC2 for VDD-CPUX and has no node */
> +
> +&reg_dcdc4 {
> +	/* VDD-SYS, also used as VDD-USB */
> +	regulator-always-on;
> +	regulator-min-microvolt =3D <950000>;
> +	regulator-max-microvolt =3D <950000>;
> +	regulator-name =3D "vdd-sys";
> +};
> +
> +&reg_dcdc5 {
> +	/* DDR3 */
> +	regulator-always-on;
> +	regulator-min-microvolt =3D <1500000>;
> +	regulator-max-microvolt =3D <1500000>;
> +	regulator-name =3D "vcc-dram";
> +};
> +
> +/* DCDC6 is not connected */
> +&reg_dcdc6 {
> +	status =3D "disabled";
> +};

This node is redundant.

Best regards,
Jernej

> +
> +&reg_dldo1 {
> +	regulator-min-microvolt =3D <1800000>;
> +	regulator-max-microvolt =3D <1800000>;
> +	regulator-name =3D "vcc-pg";
> +};
> +
> +&reg_dldo2 {
> +	regulator-min-microvolt =3D <1800000>;
> +	regulator-max-microvolt =3D <1800000>;
> +	regulator-name =3D "vcc-pe";
> +};
> +
> +&reg_eldo1 {
> +	regulator-min-microvolt =3D <1800000>;
> +	regulator-max-microvolt =3D <1800000>;
> +	regulator-name =3D "vcc-pc";
> +};
> +
> +&reg_fldo1 {
> +	/* VDD-CPUS */
> +	regulator-always-on;
> +	regulator-min-microvolt =3D <900000>;
> +	regulator-max-microvolt =3D <900000>;
> +	regulator-name =3D "vdd-cpus";
> +};
> +
> +&uart0 {
> +	pinctrl-0 =3D <&uart0_pb_pins>;
> +	pinctrl-names =3D "default";
> +	status =3D "okay";
> +};
> +
> +&usb_power_supply {
> +	status =3D "okay";
> +};
> +
> +&usbphy {
> +	usb1_vbus-supply =3D <&reg_usb1_vbus>;
> +	status =3D "okay";
> +};
>=20
>=20




