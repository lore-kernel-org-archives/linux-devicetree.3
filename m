Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797167494;
	b=Y7DMIsu6Nx++RW+dZWf3hvz9QMWDACXO1s9zgAWyc+U+8qWKtMgdGGT3rTRGSyVmLKeE
	 d1JDCaUkkXNGKVJ1Il1n0pam0NSGbuNLG7qBFil4fR5IFdSXbARxGG3tT6KNwZ5wZaKqW
	 D35dBicJTV/+hSgm8jxFIa9tTrwzDA5p0TLQKiR8XMmvFKRVAWs9JHN5zWybEU8MU4wRA
	 9IFZB8xP3UbgA/kGzEoZxSkmnOd+GuKfAbeRj6ZvVa4SQvOkMFmIcSQrlqUkUjLCpTaop
	 7DJ+zZw3tV2USbCBTRtC2yvQO+6/zs12SmKd8sdzW3zrd422lbmoW+EfH7wveMsiepg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797167494;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:MIME-Version:Date:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding;
	bh=UX6ZqefuH6K3Jpxqam8swyhwgtuTunWvTpMLVS2OWkU=;
	b=Gq0oW4oKocfqqfG3qoy+KkkXRH73Y/rO78XT2bqNlfrKHMHGedsJJtjBpcIgcONX5AAM
	 hU7iHKjce3PWAfqj4hqGCwNYNWKy8G+25q0irdJh1rtWGIHzLePJIEYUCEPM+3CYQqdOe
	 XjEqLfRLDA61I5x7NM49o8uU5YjIAGZ0iohFDX4duVJOEN8G/k0L5EZKurZF7qZSsE0Lc
	 V/9JhVQdxyuwBHvZ/Bo5cZEEKvBr/v/BSoBMZn/5dGcWFDeHNuQYeanG6CDIAae7scN9+
	 /+PIXrn7ANaQo89CYRsAZR0imHtpH6Ppqr/HpnAONsqe3w7lxmDTvbsLMLXOlNbot/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=zQ1ESk30;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=chZlrbwz;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C78D1606A32C;
	Sun, 13 Dec 2026 13:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C78D1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=zQ1ESk30;
	dkim=pass (2048-bit key, unprotected) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=chZlrbwz
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=Message-ID:Subject:To:From:Date; t=1797167466; bh=UX6ZqefuH6K3Jpxqam8swyh
	wgtuTunWvTpMLVS2OWkU=; b=zQ1ESk30lnacR6xZcW1b7gx+s3tSB7L7gup+0pHp7zcREbdlYL
	SwYaLXtAjcTXHiyx5vTQHqHrB3Cvc3gcvZBg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=Message-ID:Subject:To:From:Date; t=1797167466; bh=UX6ZqefuH6K3Jpxqam8swyh
	wgtuTunWvTpMLVS2OWkU=; b=chZlrbwz44u74Oe+UmFNaYS3HxoNBdBGeVUNwSwzn4X2u1UURJ
	R5qtpgapSz+dQzbYqoK7hJhOw8Vs6LOQOpf23Y6aADcbNWD4HCuaZLWeCz0RCQjX12hryfrTYPe
	4Awwqaj2ptGc2cAgf0gOY72XrbgCIJoS1QnjtitHd2QPUb0c8D6ey0FCInceNTSbOeocRmdUzcs
	URSb1KVPBnA7x5YtLKFkUQmJhJYwgBY7u5rJvwoiYu/t2mFw5ovxekzn1wwib+c16zo1u2uU1+W
	pN9tpfUrgpMy9hrJh72hNIPX9JihmLfZDxki/73XrjykEyy2BhMM6/Jxls1FcMt9REQ==;
Message-Instance: m=1; h=sha256:vgfr8u5wfjoeIBYzF+9h0HKPdTKW0ayvuflXS85y
	idY=:DdqkbVi9QyqKV8h13IJv2pyF8f9YCwOZKFtf08O7ZpQ=;
DKIM2-Signature: i=1; m=1; t=1797167466; d=mainlining.org; mf=PGJhcm5hYmFz
	LmN6ZW1hbkBtYWlubGluaW5nLm9yZz4=; rt=PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFuZGVy
	c3NvbkBrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lvQGtl
	cm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PGRldm9w
	ZW5tQHByb3Rvbi5tZT4=,PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWFy
	bS1tc21Admdlci5rZXJuZWwub3JnPg==; s=v2-ed25519-20261206:ed25519-sha256:mb2j
	dCZvDs05HucBTjONSxHBWojtWMKLZbhlgISvo+O+xwscmG+/uhYeJjVExdJPSZLgqPBLgl4s
	hqQwjJWSCg==|v2-mldsa44-20261206:mldsa44:uXl3gxa6xaLNs9RQxJwUzh8iVna7IaR5
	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
	AAAAAAAAAAAAAAAAAAAAAA8kLDs=|v2-rsa-20261206:rsa-sha256:DsqGZ1nrBK0WtrpW
	knCaHmgAGgudZccSR24/wboYgdk0ErMCOzAzWISByddxzcnGYsnt1+CqLwEIonjFNAdT6N1C
	nljjskiFB6Vgt5cZ1yGCzFW4nf2syGnytstTR2YtSzMJKO0qXOmEBWXwcLpn6RD1g+zOiG+7
	uc5WzlxmLEtoSjXDQlU1+CiLqVM19bGfPI0omF0N7Ap03fIrGuRgHr5xIvQGtd3BwdNRiBN6
	33Mu11KtpfGeZGrQKDiD65ovsF+XKiLrL6FMJsAeueU8UDx1VHpy/mPLKeIvXr2qr41rxPy1
	WpibQrp1TVRXuz6NPUdh66DH1LN4zS7UOlkm+A==;
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 14:11:06 +0100
From: =?UTF-8?Q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?=
 <barnabas.czeman@mainlining.org>
To: Devon Openheim <devopenm@proton.me>
Cc: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio
 <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Abel Vesa
 <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: Add Motorola Moto G5S (montana)
In-Reply-To: <20261212-b4-montana-dts-v2-2-df7648bf1c51@proton.me>
References: <20261212-b4-montana-dts-v2-0-df7648bf1c51@proton.me>
 <20261212-b4-montana-dts-v2-2-df7648bf1c51@proton.me>
Message-ID: <f05fb2b4cfa79492b21f20646d368e4a@mainlining.org>
X-Sender: barnabas.czeman@mainlining.org
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit

On 2026-12-12 12:34, Devon Openheim wrote:
> Add a minimal devicetree for the Moto G5S (montana), based on
> MSM8937. Enable the PM8937 regulators, eMMC and microSD, the
> USB peripheral controller, WLAN (WCNSS), NFC, the touch screen,
> the proximity/light sensor and volume keys.
> 
> Panel, audio and modem support depend on drivers that are not
> mainline yet and are intentionally omitted.
> 
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---
>  arch/arm64/boot/dts/qcom/Makefile                  |   1 +
>  .../boot/dts/qcom/msm8937-motorola-montana.dts     | 421 
> +++++++++++++++++++++
>  2 files changed, 422 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/Makefile 
> b/arch/arm64/boot/dts/qcom/Makefile
> index 88230c4e0..4876a0c04 100644
> --- a/arch/arm64/boot/dts/qcom/Makefile
> +++ b/arch/arm64/boot/dts/qcom/Makefile
> @@ -122,6 +122,7 @@ dtb-$(CONFIG_ARCH_QCOM)	+= msm8917-xiaomi-riva.dtb
>  dtb-$(CONFIG_ARCH_QCOM)	+= msm8917-xiaomi-rolex.dtb
>  dtb-$(CONFIG_ARCH_QCOM)	+= msm8917-xiaomi-tiare.dtb
>  dtb-$(CONFIG_ARCH_QCOM)	+= msm8929-wingtech-wt82918hd.dtb
> +dtb-$(CONFIG_ARCH_QCOM)	+= msm8937-motorola-montana.dtb
>  dtb-$(CONFIG_ARCH_QCOM)	+= msm8937-xiaomi-land.dtb
>  dtb-$(CONFIG_ARCH_QCOM)	+= msm8939-asus-z00t.dtb
>  dtb-$(CONFIG_ARCH_QCOM)	+= msm8939-huawei-kiwi.dtb
> diff --git a/arch/arm64/boot/dts/qcom/msm8937-motorola-montana.dts 
> b/arch/arm64/boot/dts/qcom/msm8937-motorola-montana.dts
> new file mode 100644
> index 000000000..654fa1714
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/msm8937-motorola-montana.dts
> @@ -0,0 +1,421 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) 2026 Devon Openheim <devopenm@proton.me>
> + */
> +
> +/dts-v1/;
> +
> +#include <dt-bindings/gpio/gpio.h>
> +#include <dt-bindings/input/input.h>
> +#include <dt-bindings/interrupt-controller/irq.h>
> +
> +#include "msm8937.dtsi"
> +#include "pm8937.dtsi"
> +#include "pmi8950.dtsi"
> +
> +/delete-node/ &qseecom_mem;
> +
> +/ {
> +	model = "Motorola Moto G5S (montana)";
Is this booting without lk2nd, should not be at least qcom,msm-id 
necessary?
> +	compatible = "motorola,montana", "qcom,msm8937";
> +	chassis-type = "handset";
> +
> +	aliases {
> +		mmc0 = &sdhc_1;
> +		mmc1 = &sdhc_2;
> +	};
> +
> +	chosen {
> +		#address-cells = <2>;
> +		#size-cells = <2>;
> +		ranges;
> +
> +		framebuffer {
> +			compatible = "simple-framebuffer";
> +			memory-region = <&framebuffer_mem>;
> +			width = <1080>;
> +			height = <1920>;
> +			stride = <(1080 * 3)>;
> +			format = "r8g8b8";
> +
> +			clocks = <&gcc GCC_MDSS_AHB_CLK>,
> +				 <&gcc GCC_MDSS_AXI_CLK>,
> +				 <&gcc GCC_MDSS_VSYNC_CLK>,
> +				 <&gcc GCC_MDSS_MDP_CLK>,
> +				 <&gcc GCC_MDSS_BYTE0_CLK>,
> +				 <&gcc GCC_MDSS_PCLK0_CLK>,
> +				 <&gcc GCC_MDSS_ESC0_CLK>;
> +			power-domains = <&gcc MDSS_GDSC>;
> +		};
> +	};
> +
> +	connector {
> +		compatible = "gpio-usb-b-connector", "usb-b-connector";
> +		label = "micro-USB";
> +		type = "micro";
> +		id-gpios = <&tlmm 97 GPIO_ACTIVE_HIGH>;
> +		pinctrl-0 = <&usb_id_default>;
> +		pinctrl-names = "default";
> +
> +		port {
> +			usb_con_hs: endpoint {
> +				remote-endpoint = <&usb_hs_drd_sw>;
> +			};
> +		};
> +	};
> +
> +	gpio-keys {
> +		compatible = "gpio-keys";
> +
> +		pinctrl-0 = <&gpio_keys_default>;
> +		pinctrl-names = "default";
> +
> +		key-volup {
> +			label = "Volume Up";
> +			linux,code = <KEY_VOLUMEUP>;
> +			gpios = <&tlmm 91 GPIO_ACTIVE_LOW>;
> +			debounce-interval = <15>;
> +		};
> +	};
> +
> +	vdda_touch_vreg: regulator-vdda-touch {
> +		compatible = "regulator-fixed";
> +		regulator-name = "vdda_touch";
> +		gpio = <&tlmm 59 GPIO_ACTIVE_HIGH>;
> +		startup-delay-us = <300>;
> +		enable-active-high;
> +	};
> +
> +	vph_pwr: regulator-vph-pwr {
> +		compatible = "regulator-fixed";
> +		regulator-name = "vph_pwr";
> +		regulator-min-microvolt = <3700000>;
> +		regulator-max-microvolt = <3700000>;
> +		regulator-always-on;
> +		regulator-boot-on;
> +	};
> +
> +	reserved-memory {
> +		qseecom_mem: qseecom@84300000 {
> +			reg = <0x0 0x84300000 0x0 0x2000000>;
> +			no-map;
> +		};
> +
> +		framebuffer_mem: memory@90001000 {
> +			reg = <0x0 0x90001000 0x0 (1080 * 1920 * 3)>;
> +			no-map;
> +		};
> +	};
> +
> +};
> +
> +&blsp1_i2c2 {
> +	status = "okay";
> +
> +	light-sensor@23 {
> +		compatible = "liteon,ltr559";
> +		reg = <0x23>;
> +
> +		interrupt-parent = <&tlmm>;
> +		interrupts = <46 IRQ_TYPE_EDGE_FALLING>;
> +
> +		pinctrl-0 = <&ltr559_int_default>;
> +		pinctrl-names = "default";
> +
> +		vdd-supply = <&pm8937_l10>;
> +		vddio-supply = <&pm8937_l6>;
> +
> +		proximity-near-level = <800>;
> +	};
> +};
> +
> +&blsp1_i2c3 {
> +	status = "okay";
> +
> +	touchscreen@20 {
> +		compatible = "syna,rmi4-i2c";
> +		reg = <0x20>;
> +
> +		interrupt-parent = <&tlmm>;
> +		interrupts = <65 IRQ_TYPE_EDGE_FALLING>;
> +
> +		pinctrl-0 = <&tsp_int_rst_default>;
> +		pinctrl-names = "default";
> +
> +		vdd-supply = <&vdda_touch_vreg>;
> +		vio-supply = <&pm8937_l6>;
> +
> +		syna,reset-delay-ms = <200>;
> +		syna,startup-delay-ms = <500>;
> +	};
> +};
> +
> +&blsp2_i2c1 {
> +	status = "okay";
> +
> +	nfc@28 {
> +		compatible = "nxp,pn547", "nxp,nxp-nci-i2c";
> +		reg = <0x28>;
> +
> +		interrupt-parent = <&tlmm>;
> +		interrupts = <9 IRQ_TYPE_LEVEL_HIGH>;
> +
> +		enable-gpios = <&tlmm 93 GPIO_ACTIVE_HIGH>;
> +		firmware-gpios = <&tlmm 130 GPIO_ACTIVE_HIGH>;
> +
> +		pinctrl-0 = <&nfc_default>;
> +		pinctrl-names = "default";
> +	};
> +};
> +
> +&pm8937_resin {
> +	linux,code = <KEY_VOLUMEDOWN>;
> +
> +	status = "okay";
> +};
> +
> +&pm8937_spmi_regulators {
> +	/* APC */
> +	pm8937_s5: s5 {
> +		regulator-min-microvolt = <1050000>;
> +		regulator-max-microvolt = <1350000>;
> +		regulator-always-on;
> +		regulator-boot-on;
> +	};
> +};
> +
> +&rpm_requests {
> +	regulators-0 {
> +		compatible = "qcom,rpm-pm8937-regulators";
> +
> +		vdd_s1-supply = <&vph_pwr>;
> +		vdd_s2-supply = <&vph_pwr>;
> +		vdd_s3-supply = <&vph_pwr>;
> +		vdd_s4-supply = <&vph_pwr>;
> +
> +		vdd_l1_l19-supply = <&pm8937_s3>;
> +		vdd_l2_l23-supply = <&pm8937_s3>;
> +		vdd_l3-supply = <&pm8937_s3>;
> +		vdd_l4_l5_l6_l7_l16-supply = <&pm8937_s4>;
> +		vdd_l8_l11_l12_l17_l22-supply = <&vph_pwr>;
> +		vdd_l9_l10_l13_l14_l15_l18-supply = <&vph_pwr>;
> +
> +		pm8937_s1: s1 {
> +			regulator-min-microvolt = <1000000>;
> +			regulator-max-microvolt = <1225000>;
> +		};
> +
> +		pm8937_s3: s3 {
> +			regulator-min-microvolt = <1300000>;
> +			regulator-max-microvolt = <1300000>;
> +		};
> +
> +		pm8937_s4: s4 {
> +			regulator-min-microvolt = <2050000>;
> +			regulator-max-microvolt = <2050000>;
> +		};
> +
> +		pm8937_l2: l2 {
> +			regulator-min-microvolt = <1200000>;
> +			regulator-max-microvolt = <1200000>;
> +		};
> +
> +		pm8937_l5: l5 {
> +			regulator-min-microvolt = <1800000>;
> +			regulator-max-microvolt = <1800000>;
> +		};
> +
> +		pm8937_l6: l6 {
> +			regulator-min-microvolt = <1800000>;
> +			regulator-max-microvolt = <1800000>;
> +		};
> +
> +		pm8937_l7: l7 {
> +			regulator-min-microvolt = <1800000>;
> +			regulator-max-microvolt = <1800000>;
> +		};
> +
> +		pm8937_l8: l8 {
> +			regulator-min-microvolt = <2850000>;
> +			regulator-max-microvolt = <2900000>;
> +		};
> +
> +		pm8937_l9: l9 {
> +			regulator-min-microvolt = <3000000>;
> +			regulator-max-microvolt = <3300000>;
> +		};
> +
> +		pm8937_l10: l10 {
> +			regulator-min-microvolt = <2800000>;
> +			regulator-max-microvolt = <3000000>;
> +		};
> +
> +		pm8937_l11: l11 {
> +			regulator-min-microvolt = <2950000>;
> +			regulator-max-microvolt = <2950000>;
> +			regulator-allow-set-load;
> +			regulator-system-load = <200000>;
> +		};
> +
> +		pm8937_l12: l12 {
> +			regulator-min-microvolt = <1800000>;
> +			regulator-max-microvolt = <2950000>;
> +		};
> +
> +		pm8937_l13: l13 {
> +			regulator-min-microvolt = <3075000>;
> +			regulator-max-microvolt = <3075000>;
> +		};
> +
> +		pm8937_l14: l14 {
> +			regulator-min-microvolt = <1800000>;
> +			regulator-max-microvolt = <3300000>;
> +		};
> +
> +		pm8937_l15: l15 {
> +			regulator-min-microvolt = <1800000>;
> +			regulator-max-microvolt = <3300000>;
> +		};
> +
> +		pm8937_l16: l16 {
> +			regulator-min-microvolt = <1800000>;
> +			regulator-max-microvolt = <1800000>;
> +		};
> +
> +		pm8937_l17: l17 {
> +			regulator-min-microvolt = <2800000>;
> +			regulator-max-microvolt = <2900000>;
> +		};
> +
> +		pm8937_l19: l19 {
> +			regulator-min-microvolt = <1225000>;
> +			regulator-max-microvolt = <1350000>;
> +		};
> +
> +		pm8937_l22: l22 {
> +			regulator-min-microvolt = <3300000>;
> +			regulator-max-microvolt = <3300000>;
> +		};
> +
> +		pm8937_l23: l23 {
> +			regulator-min-microvolt = <1200000>;
> +			regulator-max-microvolt = <1200000>;
> +		};
> +	};
> +};
> +
> +&sdhc_1 {
> +	vmmc-supply = <&pm8937_l8>;
> +	vqmmc-supply = <&pm8937_l5>;
> +
> +	status = "okay";
> +};
> +
> +&sdhc_2 {
> +	cd-gpios = <&tlmm 67 GPIO_ACTIVE_HIGH>;
> +	vmmc-supply = <&pm8937_l11>;
> +	vqmmc-supply = <&pm8937_l12>;
> +
> +	pinctrl-0 = <&sdc2_default &sdc2_cd_default>;
> +	pinctrl-1 = <&sdc2_sleep &sdc2_cd_default>;
> +	pinctrl-names = "default", "sleep";
> +
> +	status = "okay";
> +};
> +
> +&sleep_clk {
> +	clock-frequency = <32768>;
> +};
> +
> +&tlmm {
> +	/* Fingerprint sensor (FPC1020) SPI on BLSP1 */
> +	gpio-reserved-ranges = <0 4>;
> +
> +	nfc_default: nfc-default-state {
> +		pins = "gpio9", "gpio93", "gpio130";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-pull-down;
> +	};
> +
> +	ltr559_int_default: ltr559-int-default-state {
> +		pins = "gpio46";
> +		function = "gpio";
> +		drive-strength = <6>;
> +		bias-pull-up;
> +	};
> +
> +	tsp_int_rst_default: tsp-int-reset-default-state {
> +		pins = "gpio64", "gpio65";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-pull-up;
> +	};
> +
> +	sdc2_cd_default: sdc2-cd-default-state {
> +		pins = "gpio67";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-disable;
> +	};
> +
> +	gpio_keys_default: gpio-keys-default-state {
> +		pins = "gpio91";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-pull-up;
> +	};
> +
> +	usb_id_default: usb-id-default-state {
> +		pins = "gpio97";
> +		function = "gpio";
> +		drive-strength = <8>;
> +		bias-pull-up;
> +	};
> +};
> +
> +&usb {
> +	dr_mode = "peripheral";
> +	usb-role-switch;
nitpick: one empty line here
> +	status = "okay";
> +
> +	port {
> +		usb_hs_drd_sw: endpoint {
> +			remote-endpoint = <&usb_con_hs>;
> +		};
> +	};
> +};
[]
