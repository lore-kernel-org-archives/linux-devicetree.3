Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997544;
	b=ReclmkKoUPbvr29bLdbMM1DCpoKeYL1Z+zxBcuS/fQoArdtjHEN1IHxgNyO2e6wJLNoA
	 IhJ7I+QLo3LzPSDoRQgyrjNQzRj2ymMhXfcAnL9QFfglpVs+43YqOwp/+klJFz2b0nSBm
	 eVLKR3+LWdjMQVfgdSLpheJRMymIFs2FohIpAFV/zqA5iOwkl7n83x5h+6rbAYe/aGNbe
	 63FULkkCk+JIgbUm4ls9o/NaaKYvn/XhTVFzaIg97qAKKQLteLPunL0NwMucoBeDJTzvK
	 joY+U+kSQCDKv/LE2wkV6w496ipBtQdzNhBjpChgcFR+JZIljtLuYfaZY7dRO/yK82A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997544;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PeklcHvRFqSltq+gsXgLQxAix+ObqCizJMgb7rRTLcQ=;
	b=yj1azakoe8xWkjDbxXARjxz+AzAfczdc/rSuzFVty53ZwikH+foCnuz3s/mR9cnY8J5d
	 bsW7uDgDII4G1XFc+JponJumU8lxy+yHdSP+FODQMnrlhMwiqghb1TYRk6ZSBV++e4dw0
	 xOoYFrRthiaOxi6DFng1F+l/igKvtzAaTktAkIaqDtdZepX2k6pwx84BqOlsiHgEsRhHs
	 j6I5gkh2oAhxugCsOohYFcYxsoKcqKJvbQdiu/khjMXVPPsT9j61qH4VBIYpQJhXfOwn5
	 Xys+D7GxmbvDptBKd1LGNYOwHj0DdaxROFN2guDzBtYz3YedcYFhXSn1NuK4A8RJCwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Psi3q03c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E829606A330
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:59:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Psi3q03c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E62EC1F0092B;
	Fri, 11 Dec 2026 13:59:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796997544;
	bh=PeklcHvRFqSltq+gsXgLQxAix+ObqCizJMgb7rRTLcQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Psi3q03cUC2Bwxnp3Ka/Pi6B7B4EAJDQp23kPjp5INtiOV+DecXyrImyNNEQkr/ti
	 r33Srl4kUaOZ0amJ5PtW0xgs6pcl894KzGZ7rxvjsIQqg6nqlEhQbaAaGK6uk9BgpL
	 EtlUlWg3/9S6HNBFnDm/kdfGPtOu+Uhfsk6jyEYnQiZ92mQNg9ax7AQ97eD09HcjXr
	 iBoAcj+VSbSzJUkMofsiy7hRiJK9zQApXhZBv7lKs3JTFUrpHs3PFN9HT+D7T7SVxV
	 N2MzBnyDRyA1jjvatOekRqrHBa1+v9riAC4OeSDt0FZSG27oQWILZpEpv6ht3SMI/e
	 4dTwxHQmNjb8Q==
Message-ID: <sashiko-outbox-263578@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] arm64: dts: mediatek: Add MT8189 Skywalker
 platform based Tarkin
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aryan Sinha" <sinha.aryan03@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211133756.18950-3-sinha.aryan03@gmail.com>
References: <20261211133756.18950-1-sinha.aryan03@gmail.com>
 <20261211133756.18950-3-sinha.aryan03@gmail.com>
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
Date: Fri, 11 Dec 2026 13:59:03 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] arm64: dts: mediatek: missing mt8189.dtsi and mt8189-pinfunc.h
  breaks build
- [High] arm64: dts: mediatek: mismatched MT6359 and MT6359P regulator
  nodes
- [Medium] arm64: dts: mediatek: MSDC0_RSTB bias-pull-up uses
  MTK_PUPD_SET_R1R0_00
- [Medium] arm64: dts: mediatek: mt8189-skywalker: wrong IRQ polarity
  for I2C cr50 TPM
- [Low] arm64: dts: mediatek: redundant regulator-always-on overrides in
  skywalker
--

commit 9ba39c2e3df222398549e4fc0a9d10a11f453cfe
Author: Aryan Sinha <sinha.aryan03@gmail.com>

arm64: dts: mediatek: Add MT8189 Skywalker platform based Tarkin

This commit adds the base MT8189 Skywalker devicetree include file and the
board devicetree for the Tarkin Chromebook, and wires the new DTB into the
MediaTek Makefile.

> diff --git a/arch/arm64/boot/dts/mediatek/mt8189-skywalker.dtsi b/arch/ar=
m64/boot/dts/mediatek/mt8189-skywalker.dtsi
> new file mode 100644
> index 0000000000000..f0c5a0da7f1e7
> --- /dev/null
> +++ b/arch/arm64/boot/dts/mediatek/mt8189-skywalker.dtsi
> @@ -0,0 +1,453 @@
> +// SPDX-License-Identifier: (GPL-2.0 OR MIT)
> +/*
> + * Copyright (C) 2025 Google Inc.
> + */
> +
> +#include "mt8189.dtsi"
> +#include "mt6359.dtsi"
> +#include "mt8189-pinfunc.h"

[Severity: High]
Do mt8189.dtsi and mt8189-pinfunc.h exist in the tree yet?  Neither file
is present in this series, so adding mt8189-skywalker-tarkin.dtb to
arch/arm64/boot/dts/mediatek/Makefile breaks make dtbs during
preprocessing.

[ ... ]

> +&i2c3 {
> +	clock-frequency =3D <400000>;
> +	pinctrl-names =3D "default";
> +	pinctrl-0 =3D <&i2c3_pins>;
> +
> +	status =3D "okay";
> +
> +	tpm@50 {
> +		compatible =3D "google,cr50";
> +		reg =3D <0x50>;
> +		interrupts-extended =3D <&pio 138 IRQ_TYPE_EDGE_RISING>;
> +		pinctrl-names =3D "default";
> +		pinctrl-0 =3D <&gsc_int_pin>;
> +	};
> +};

[Severity: Medium]
Should tpm@50 use IRQ_TYPE_EDGE_FALLING instead of IRQ_TYPE_EDGE_RISING?

tpm_cr50_i2c_probe() requests the interrupt with IRQF_TRIGGER_FALLING,
matching the I2C example in google,cr50.yaml, which overwrites the
irq_data trigger type on the first probe.  On a subsequent probe (such as
driver unbind/rebind or module reload), irq_create_fwspec_mapping() sees a
mismatch between DT IRQ_TYPE_EDGE_RISING and the stored falling type, logs
a warning, and returns 0, causing the TPM driver to lose its interrupt and
fall back to polling.

[ ... ]

> +/*
> + * Rails the bootloader turns on that no driver here claims. Keep them on
> + * so they survive the regulator core disabling unused supplies.
> + */
> +&mt6359_va09_ldo_reg {
> +	regulator-always-on;
> +};
> +
> +&mt6359_vaux18_ldo_reg {
> +	regulator-always-on;
> +};

[Severity: Low]
Are the regulator-always-on overrides for mt6359_vaux18_ldo_reg and
mt6359_vsram_proc2_ldo_reg below needed?  mt6359.dtsi already sets
regulator-always-on on both rails, so these two blocks are no-ops and
misleading under the comment above.

[ ... ]

> +&mt6359_vrfck_ldo_reg {
> +	regulator-always-on;
> +};

[Severity: High]
Should this reference mt6359_vrfck_1_ldo_reg instead of
mt6359_vrfck_ldo_reg?

mt6359_regulator_probe() selects either mt6359p_regulators[] (which
matches ldo_vrfck_1 and ldo_vemc_1) or mt6359_regulators[] (which matches
ldo_vrfck and ldo_vemc) exclusively.  mt8189-skywalker-tarkin.dts uses
mt6359_vemc_1_ldo_reg for mmc0 vmmc-supply, so on MT6359P hardware this
regulator-always-on property on mt6359_vrfck_ldo_reg is ignored and
regulator_late_cleanup() powers down the VRFCK rail during late init.  On
non-P MT6359 hardware, mt6359_vemc_1_ldo_reg is never registered and mmc0
fails to probe.

[ ... ]

> +		pins-rst {
> +			pinmux =3D <PINMUX_GPIO160__FUNC_MSDC0_RSTB>;
> +			bias-pull-up =3D <MTK_PUPD_SET_R1R0_00>;
> +			drive-strength =3D <6>;
> +		};
> +	};
> +
> +	mmc0_pins_uhs: mmc0-uhs-pins {

[ ... ]

> +		pins-rst {
> +			pinmux =3D <PINMUX_GPIO160__FUNC_MSDC0_RSTB>;
> +			bias-pull-up =3D <MTK_PUPD_SET_R1R0_00>;
> +		};
> +	};

[Severity: Medium]
Does bias-pull-up =3D <MTK_PUPD_SET_R1R0_00> disable the pull resistor on
MSDC0_RSTB instead of enabling a pull-up?

GPIO160 uses MTK_PULL_PUPD_R1R0_TYPE, and mtk_pinconf_bias_set_pupd_r1_r0()
treats MTK_PUPD_SET_R1R0_00 identically to MTK_DISABLE, clearing both pull
resistors.  If the board relies on the internal pull-up, the active-low
eMMC reset line is left floating; otherwise bias-disable should be used
instead of bias-pull-up.  Also, mmc0_pins_uhs/pins-rst omits
drive-strength compared to mmc0_pins_default/pins-rst.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211133756.1895=
0-1-sinha.aryan03@gmail.com?part=3D2
