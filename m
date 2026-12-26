Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798319240;
	b=TcZom5/alxBdFh9BIrApfPApQR77h03iFbNXxCmXBhgtY6XqEPitie+nmeOjXGY1WaIZ
	 FSFqee0x3g60xK0hpSohinINCZhboUHMMXpUsjSISmK/Q/7rt9fiO5oVrBlgTkuGln8XG
	 WIuvyCoTBVlzyJOvLaD7wPPyNEESyHGyjsOZQwwHLtoYP/IaXarLPcg/CHFkBPCXDWipG
	 olQV2o7Pr+8fOtqTqN1ALoVQO4cTCOaQV1uMhGKUyruNniIsIrcDySDl6+ZUYc2xRZlhT
	 xcqDtJkT02l1Uo70v84AX7gXGgITWeccQvFki4Jt7QS83k9gZfgLmA9t0tocDLt6vwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798319240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=PigpHAishVSYNusd+ZiRJ/56IGB+raJBFOwaz2xAIoI=;
	b=PymjuJnkJrwTqIN8lIUeA0gfPna2JuhDzG+KtG2HaUxb9BPGn38M035kY0Koj/rfF13c
	 gAxoFv1gt9D2MIDLKsobBYyFpAZvkfT9n0CCtu62OScfyumP6knif59JJoPeNBo/i2csW
	 JlNSFaE344Gm5XjXRR/EplSIZVbaFPaMWauKo4ZpPCQUQsJeaU7HhHn/vtVaE39nn9qBE
	 iF7I54gKs/5R0o1z+U48iw7FEZA6TkWof9wG8+Au/OYvGEgpgPtA461JzrZzZENu8aIQf
	 bOhNSE2RmRy2NoE5GN1g7BqVNU0v+tAllqZRDNT31schV3ktP273HSmbISOOA9QPaDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AitpDUmZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE9D606A320
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 21:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBE9D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AitpDUmZ
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-57297329b3eso1996554b6e.0
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 13:07:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798319238; cv=none;
        d=google.com; s=arc-20260327;
        b=KpbgCmT0JWu5LbdwzAA08cfxn8s59q3McnNxvX3pQTjESM6YJ+MUlKgGEcXTVi3j7j
         wE48LWC1RBZO3H6aiIKbmvc6dkBQU3Pvb1fncGwiwjbMwROS9YnJbRXuoVW+BxvjHr8/
         bqmWOaaiUR+6dLqpONe2cUei/OgMAbejJUcdfX8/UGrs7vv1GipWVXXJT5yjKVrRJdei
         KmGf2XxMz2U0kwOmvhPxldgWOz+YTx6da6G2o0D+aaX0i0gCYhsxk1mtIqG9dsngnN0n
         WOcWgd5nV4b5j/mAoDbJpUqicaceKJ+t6UZkDaKLMarsPnQVSKVYHZRyHmsG3LyX2A3x
         tf/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PigpHAishVSYNusd+ZiRJ/56IGB+raJBFOwaz2xAIoI=;
        fh=AIhKpDPGtNM1hzCDsKwxKgamLfy9O1+jotdpkx9jxl8=;
        b=pL7I/BzHiHBKlXWHqRqYvmRqVX1vOOlafcwan7roaEYU/6DYNu+vcxIZHfZUIAgKKi
         lFq0RdISnNzD9bTLqk1V03wcVs2TFLKrY/vVJrA24BWBz78UhbKsZ/Hecet0qRpJE75b
         HvCXWMDMTqO5at0CSAUUHqVHdCT5moT9Nu7I5QIr0Ot+OA7CxStgN3AyNN1SENgd+/0C
         sC0shnWiB8oma0qWPakUcvU4dICpfrupc9A+dbczZhxFP6ofEmzoC7GhgtjGFaNNWtCO
         niQCYKGW9l8i7wSMO/EQJGvmCBocfY/jNRRr6qRIRiEyScFkzJcEU7kjnJRuewhZ7Hpn
         nFjw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798319238; x=1798924038; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PigpHAishVSYNusd+ZiRJ/56IGB+raJBFOwaz2xAIoI=;
        b=AitpDUmZmM33Ky8VVtwqAADCPbspLMD8vuwgHhue41xpGrYVZPltsO+DZsJsVyb17i
         klWs5obpHPzzL4VNBEnXaTZuPAeVht97zd7wycFbxCTQ73ONvIQtOZZO5eOmaQ+1V4D6
         gKBq+Wqvfu1Hd6egBh/AqLUw/H0t8uzAgjvvnwLeABEf15bI5iKHIeSz1ucTX0tZgae5
         i5NYadFGNGnWYF1SLy4i7gHNsuGkffjI/da4HA+8DqZG+PcTNyL4VCIu1LXohUl1rii5
         fsv0hWUBAIEzugUCdRy757snkVqWFywd4722QX9EKMN3B6TUGT3pmrINTo9d/pkCpbTf
         FVXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798319238; x=1798924038;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PigpHAishVSYNusd+ZiRJ/56IGB+raJBFOwaz2xAIoI=;
        b=vBJB6v7g3Fc+BDkaTE1QwCm8V7BZC1BgItU5LFkJeyYVHzXCdsrDRS2SVlPS/1uYFU
         x8MQVAW23Bs+Tp271UzybXp4MchqrtNfgHiz+ydppIY1WXvA5yYQReAgtom6JvM+IcJn
         KHV629XK+2vKzePXb1kPirrXnaHwBz0DuOvV0GABOpGFUmBU/Lf3ZC2C/L61Fhp/S3fm
         iP5PuIE2dy24eA/VlJ0/ezmG4V70OSSGMUm65kb1IXuvexML8fKoTOefdEgzVTasOa5f
         iwpwrpvbbfelyGLjPoqbhW/9dHbJivfvKE7pQcc6A32PwH1kPeTIm0U5FRH3vD8vsZJg
         ozmQ==
X-Forwarded-Encrypted: i=1; AL+hErHEEgijVXMu3AAjHTLU4bA/ANvD3PZ1OLEW11uElVdsfKKQNt056kXAZAHmbHkcYvaO5w2uYrtXH/jE@vger.kernel.org
X-Gm-Message-State: AB4q+uEK10NuQmnG70jOGV+kF9ANUF07WLaqVdYuSsRH/H5vyFqR/DCa
	QzNZamb/qj8+Lu+xtvsQodVvzA6IKxRTB09MC1cONaHrgz35l4Zvvb3cBUMAGgrQ2vpqNjtB7/n
	5dmJW+rB0FtNgNDMjuTegdYWhb8x9rJ8=
X-Gm-Gg: AZFdTZcQLxaEzneuaUcPooLDcASjCgt8W80pHQITKlC1p8qB4nkdnlj8zMUwrqNm+mY
	7SFVbbO54u78sGGxtYSYreWdvi+rIwyooo8A/H8Y5Xmce8KtnvExRoLefDdSru+VmB2/lIIC7+r
	fjMuYptqIzxivf4tX7Zhzt/5TSmzSSI6wD5faBY14ZMQ+Ep4QqPzxQaLn2n1k7NPrMu4OyFo6Jo
	kSmzMlpG/nh1Dwy+jcoK4Y8dkJgg+iTb0NEGK08hcVW7fTKN149pfi1J3arc2hnS3Jihirf22Vk
	yF6Bics26MVr7ahWauFW3cLwkD2HjIXz/rAg5Q/5AImx2uFoQWcB093YayBGIJrBXv/olfZt3/v
	tONXj/ODvpYrPjQDeOkEn+/EQXOo0AC9xr6Kfz5KYdI8xc4d4X6e5zwMwOGsesIWb2JRYYHp5Gi
	UDG+8YzEaUPMfjwtyJ
X-Received: by 2002:a05:6808:10d2:b0:589:6b54:fa9c with SMTP id
 5614622812f47-589a3974c2amr13884023b6e.58.1798319238539; Sat, 26 Dec 2026
 13:07:18 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-sp11-5g-dt-v2-0-88a5dc3ecf74@gmail.com> <20261221-sp11-5g-dt-v2-2-88a5dc3ecf74@gmail.com>
In-Reply-To: <20261221-sp11-5g-dt-v2-2-88a5dc3ecf74@gmail.com>
From: Dale Whinham <daleyo@gmail.com>
Date: Sat, 26 Dec 2026 21:06:41 +0000
X-Gm-Features: Aa3M54qDVbk5Q9z-BqJM4ZF_z-CeaKksT_fVJyCaOaXyUOVYkzyRMnywnuRwfCM
Message-ID: <CAFcmK8iynhF3qQFq=Zf_du446G9S4eaR0YVPFH4_HxT-wr_oaA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: Add Surface Pro 11 5G (LCD and OLED)
To: jimmie.lin@gmail.com
Cc: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 at 02:55, Haipeng Lin via B4 Relay
<devnull+jimmie.lin.gmail.com@kernel.org> wrote:
>
> From: Haipeng Lin <jimmie.lin@gmail.com>
>
> Add devicetrees for the 5G variants of Surface Pro 11 (Snapdragon):
> LCD, X1P-64-100 and OLED, X1E-80-100.
>
> The 5G variants have a Snapdragon X65 Modem (SDX65 17cb:0308) on pcie5.
> UEFI powers up the modem and leaves it running (gpio221 VPH load switch
> and PM8550VE gpio4 power-on high, PERST# released).
> Windows does not power it on from ACPI, only off or power cycles it.
>
> Describe the pcie5 supplies and pins in the common
> x1-microsoft-denali.dtsi and model the VPH switch there as a boot-on
> fixed regulator, to keep modem power and the power-on line as left from
> UEFI (same behavior as X1 CRD, X13s, and SP9 5G). pcie5, its PHY and the
> regulator stay disabled in the common file. The LCD and OLED 5G board
> files include the corresponding non-5G board file and enables these
> nodes, to keep pcie5 or modem rail enablement out of non-5G units.
>
> Also add EL2 variants similar to other X1 boards.
>
> The pins match the Qualcomm reference design and verified against
> Windows ACPI and UEFI state:
>
> - CLKREQ# on gpio150 (pcie5_clk), pull-up, 2 mA, from the PCIe5 D0
>   power-engine entry in the DSDT.
> - PERST# on gpio149, no pull, from the PCIe port helper's per-port
>   reset list.
> - WAKE# on gpio151: ACPI exposes only a virtual interrupt for this port,
>   so this is the reference-design pin.
> - The modem's VPH load switch enable on gpio221, 4 mA, no pull, as
>   left from the UEFI.
>
> Tested on a Surface_Pro_with_5G_11th_Edition_2077 (LCD): the link
> trains at Gen3 x2 as under Windows, the modem boots its own firmware
> into mission mode, and with the matching MHI MBIM channel config it
> registers and passes data over 5G NR.
>
> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/Makefile                  |  4 ++
>  arch/arm64/boot/dts/qcom/x1-microsoft-denali.dtsi  | 71 ++++++++++++++++++++++
>  .../dts/qcom/x1e80100-microsoft-denali-oled-5g.dts | 24 ++++++++
>  .../boot/dts/qcom/x1p64100-microsoft-denali-5g.dts | 24 ++++++++
>  4 files changed, 123 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
> index 9072da5c3848..e5ba2478587a 100644
> --- a/arch/arm64/boot/dts/qcom/Makefile
> +++ b/arch/arm64/boot/dts/qcom/Makefile
> @@ -570,6 +570,8 @@ x1e80100-medion-sprchrgd-14-s1-el2-dtbs     := x1e80100-medion-sprchrgd-14-s1.dtb x1
>  dtb-$(CONFIG_ARCH_QCOM)        += x1e80100-medion-sprchrgd-14-s1.dtb x1e80100-medion-sprchrgd-14-s1-el2.dtb
>  x1e80100-microsoft-denali-oled-el2-dtbs        := x1e80100-microsoft-denali-oled.dtb x1-el2.dtbo
>  dtb-$(CONFIG_ARCH_QCOM)        += x1e80100-microsoft-denali-oled.dtb x1e80100-microsoft-denali-oled-el2.dtb
> +x1e80100-microsoft-denali-oled-5g-el2-dtbs     := x1e80100-microsoft-denali-oled-5g.dtb x1-el2.dtbo
> +dtb-$(CONFIG_ARCH_QCOM)        += x1e80100-microsoft-denali-oled-5g.dtb x1e80100-microsoft-denali-oled-5g-el2.dtb
>  x1e80100-microsoft-romulus13-el2-dtbs  := x1e80100-microsoft-romulus13.dtb x1-el2.dtbo
>  dtb-$(CONFIG_ARCH_QCOM)        += x1e80100-microsoft-romulus13.dtb x1e80100-microsoft-romulus13-el2.dtb
>  x1e80100-microsoft-romulus15-el2-dtbs  := x1e80100-microsoft-romulus15.dtb x1-el2.dtbo
> @@ -596,5 +598,7 @@ x1p42100-lenovo-thinkbook-16-el2-dtbs       := x1p42100-lenovo-thinkbook-16.dtb x1-el2
>  dtb-$(CONFIG_ARCH_QCOM)        += x1p42100-lenovo-thinkbook-16.dtb x1p42100-lenovo-thinkbook-16-el2.dtb
>  x1p64100-microsoft-denali-el2-dtbs     := x1p64100-microsoft-denali.dtb x1-el2.dtbo
>  dtb-$(CONFIG_ARCH_QCOM)        += x1p64100-microsoft-denali.dtb x1p64100-microsoft-denali-el2.dtb
> +x1p64100-microsoft-denali-5g-el2-dtbs  := x1p64100-microsoft-denali-5g.dtb x1-el2.dtbo
> +dtb-$(CONFIG_ARCH_QCOM)        += x1p64100-microsoft-denali-5g.dtb x1p64100-microsoft-denali-5g-el2.dtb
>  x1p42100-microsoft-sp12in-el2-dtbs     := x1p42100-microsoft-sp12in.dtb x1-el2.dtbo
>  dtb-$(CONFIG_ARCH_QCOM)        += x1p42100-microsoft-sp12in.dtb x1p42100-microsoft-sp12in-el2.dtb
> diff --git a/arch/arm64/boot/dts/qcom/x1-microsoft-denali.dtsi b/arch/arm64/boot/dts/qcom/x1-microsoft-denali.dtsi
> index cc7cbd46c0d7..a545ee86234d 100644
> --- a/arch/arm64/boot/dts/qcom/x1-microsoft-denali.dtsi
> +++ b/arch/arm64/boot/dts/qcom/x1-microsoft-denali.dtsi
> @@ -324,6 +324,29 @@ vreg_wcn_1p9: regulator-wcn-1p9 {
>                 vin-supply = <&vreg_wcn_3p3>;
>         };
>
> +       /*
> +        * Switched VPH rail for the SDX65 modem, only populated on 5G SKUs.
> +        * UEFI powers the modem up and leaves it on.
> +        * Leave its power-on line (PM8550VE GPIO 4) untouched.
> +        */
> +       vreg_wwan: regulator-wwan {
> +               compatible = "regulator-fixed";
> +
> +               regulator-name = "SDX_VPH_PWR";
> +               regulator-min-microvolt = <3300000>;
> +               regulator-max-microvolt = <3300000>;
> +
> +               gpio = <&tlmm 221 GPIO_ACTIVE_HIGH>;
> +               enable-active-high;
> +
> +               pinctrl-0 = <&wwan_sw_en>;
> +               pinctrl-names = "default";
> +
> +               regulator-boot-on;
> +
> +               status = "disabled";
> +       };
> +
>         sound {
>                 compatible = "qcom,x1e80100-sndcard";
>                 model = "X1E80100-Microsoft-Surface-Pro-11";
> @@ -1016,6 +1039,24 @@ wifi@0 {
>         };
>  };
>
> +/* SDX65 modem, only populated on 5G SKUs which enable pcie5 and its PHY */
> +&pcie5 {
> +       vddpe-3v3-supply = <&vreg_wwan>;
> +
> +       pinctrl-0 = <&pcie5_default>;
> +       pinctrl-names = "default";
> +};
> +
> +&pcie5_phy {
> +       vdda-phy-supply = <&vreg_l3i_0p8>;
> +       vdda-pll-supply = <&vreg_l3e_1p2>;
> +};
> +
> +&pcie5_port0 {
> +       reset-gpios = <&tlmm 149 GPIO_ACTIVE_LOW>;
> +       wake-gpios = <&tlmm 151 GPIO_ACTIVE_LOW>;
> +};
> +
>  &pcie6a {
>         vddpe-3v3-supply = <&vreg_nvme>;
>
> @@ -1258,6 +1299,29 @@ wake-n-pins {
>                 };
>         };
>
> +       pcie5_default: pcie5-default-state {
> +               perst-n-pins {
> +                       pins = "gpio149";
> +                       function = "gpio";
> +                       drive-strength = <2>;
> +                       bias-disable;
> +               };
> +
> +               clkreq-n-pins {
> +                       pins = "gpio150";
> +                       function = "pcie5_clk";
> +                       drive-strength = <2>;
> +                       bias-pull-up;
> +               };
> +
> +               wake-n-pins {
> +                       pins = "gpio151";
> +                       function = "gpio";
> +                       drive-strength = <2>;
> +                       bias-pull-up;
> +               };
> +       };
> +
>         pcie6a_default: pcie6a-default-state {
>                 perst-n-pins {
>                         pins = "gpio152";
> @@ -1309,6 +1373,13 @@ wcn_sw_en: wcn-sw-en-state {
>                 bias-disable;
>         };
>
> +       wwan_sw_en: wwan-sw-en-state {
> +               pins = "gpio221";
> +               function = "gpio";
> +               drive-strength = <4>;
> +               bias-disable;
> +       };
> +
>         cam_indicator_en: cam-indicator-en-state {
>                 pins = "gpio225";
>                 function = "gpio";
> diff --git a/arch/arm64/boot/dts/qcom/x1e80100-microsoft-denali-oled-5g.dts b/arch/arm64/boot/dts/qcom/x1e80100-microsoft-denali-oled-5g.dts
> new file mode 100644
> index 000000000000..93d6a346e063
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/x1e80100-microsoft-denali-oled-5g.dts
> @@ -0,0 +1,24 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) 2026 Haipeng Lin <jimmie.lin@gmail.com>
> + */
> +
> +#include "x1e80100-microsoft-denali-oled.dts"
> +
> +/ {
> +       model = "Microsoft Surface Pro 11th Edition (OLED, 5G)";
> +       compatible = "microsoft,denali-oled-5g", "microsoft,denali-oled",
> +                    "microsoft,denali", "qcom,x1e80100";
> +};
> +
> +&pcie5 {
> +       status = "okay";
> +};
> +
> +&pcie5_phy {
> +       status = "okay";
> +};
> +
> +&vreg_wwan {
> +       status = "okay";
> +};
> diff --git a/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali-5g.dts b/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali-5g.dts
> new file mode 100644
> index 000000000000..d62c329f9c10
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali-5g.dts
> @@ -0,0 +1,24 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) 2026 Haipeng Lin <jimmie.lin@gmail.com>
> + */
> +
> +#include "x1p64100-microsoft-denali.dts"
> +
> +/ {
> +       model = "Microsoft Surface Pro 11th Edition (LCD, 5G)";
> +       compatible = "microsoft,denali-lcd-5g", "microsoft,denali-lcd",
> +                    "microsoft,denali", "qcom,x1p64100", "qcom,x1e80100";
> +};
> +
> +&pcie5 {
> +       status = "okay";
> +};
> +
> +&pcie5_phy {
> +       status = "okay";
> +};
> +
> +&vreg_wwan {
> +       status = "okay";
> +};
>
> --
> 2.56.1
>
>

Tested on a non-5G Surface Pro 11 (X1E80100, OLED) to check that moving the
modem bits into x1-microsoft-denali.dtsi doesn't affect Wi-Fi-only units:
vreg_wwan, pcie5 and pcie5_phy stay disabled, GPIOs 149-151 and 221 are left
unclaimed, and Wi-Fi (pcie4) and NVMe (pcie6a) come up as before, with no new
warnings in the boot log.

Tested-by: Dale Whinham <daleyo@gmail.com> # Surface Pro 11 OLED (non-5G)

Best regards,
Dale
