Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931859;
	b=eUg/+k801iE+3ORQ3xlqf1y64C68kjmcDFZBs3jta51H8EmToYyh+C/41fc7JGrQqhNN
	 SXaQ8+63/wF5oOh32ifJuL21HDWEw/fNEIyZqsIoraJIl5ttk96u46JEMPoIn/3Tp5n5u
	 O3gKXjpATAsDvOz9qwbGDip0wZuoOq5Wzw9BFM5e6T4uulAC4vaku4LlY9VOYJOPskg5k
	 LfVuOZ0gazFBu/dqcVzplIEk1+lUa3HKKewuVB1YV8kJ6RDONXqY/s6T3lFjcTCWd0srO
	 yHn/zyIOIVs2sxT3owqufn+dVFi/Ju5s/EjSdxIchypANqQG01UPzKbQ3tMrpoo779Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=j6YgRjE8LW52mGV3LNDFb2owsAPwRmOTxhe9jTm1mUE=;
	b=WOzAwybzcNrHL7R0qtixr+tzlTpl2fW4RhQSbN8O+6VF9FCHhfRb9Ghnnuss6XsJNp1q
	 V5btPH4oalTwsFlNS9OWwgi385iQMLswEV01ZeB32M5qBSiehgjVUpLEtUrbVmQHW3aMm
	 7yQSCCbSZpw1M76uA4FD83ITyS1ufHzghSr8q/CKXGTynhXy3qXMxg593UWLodmERoyN8
	 QuaiXH5ic/MwWmruDLSEwGGopeN+Rrdg6qZ5r7cORuhALvtAM+R9KTLDyM7I7K/NyDvIq
	 gTz6hKNzDNoSV0cidbPRxGZIcM0hpkyXCUn7jOwIklgBnzoZL51Pf2CST+KYTn22ECQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VfBjd8Zo;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC17606A32D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 19:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEC17606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VfBjd8Zo
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a32576da88so70528f8f.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:44:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796931857; x=1797536657; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j6YgRjE8LW52mGV3LNDFb2owsAPwRmOTxhe9jTm1mUE=;
        b=VfBjd8Zo2e5t24LHL3KRHlw5A4TtSBygC928f8/0gY5Zo4B+IAyvfa3m1ItNsg8Oqk
         eMBhAhakd/DnOkYfbNQU64Y3wUmYqasu6OdY4jodk320jT6Z3sPPSxhSEi/Dx55wJ1iX
         EscaU+x7m/5Ar6OlX2GLL911Bi0c2GBxfF4Q2OMEn1I4Yn5N+0PE3uo70LtfJIU/S3HX
         4QKCQgEe6+T5OEXLbOee2d/mz/NhsBgq7HezZ4xHuLhSJ0lQi8Pkh7dlAxIiinH59nOX
         CbKxR9uuiU1G0R2GEkhHCYzMJjuAoZHq+aPDCKLdAiKHGV0VglQQlk3B65gly/McSgJd
         8qbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931857; x=1797536657;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j6YgRjE8LW52mGV3LNDFb2owsAPwRmOTxhe9jTm1mUE=;
        b=UYDyIqg4BXhmBpapTEtyJGKB01dma0ab+mramseCzPpd8E0hTJC1a1QrgEJyWgDMyU
         XZor63c4e9ixqJzwfu85v0e/i1qcKL8qr5Vm5GKufkHk1D5XTGsqGv7TaFZuUlGXt1bI
         2OAeWojyQZLAo2V4SEd2dOvEqrkS8mdbEabL3FQ+Lb0Ma05vCUkZcJbPhRXb4pKYSX3S
         wqxS9rpkAOV8YSp9/K3cK3c4VPUcfAbkiQyEWKycaXZBElhcEUiN+uOfOIPaJ2fZwly+
         F4dtskQ/ZEz4CZJceTJpgyaskTcY7yoUwxkJ333PB7hCmvRJ4O2cTvJECUZow8y0FYLn
         iDew==
X-Forwarded-Encrypted: i=1; AL+hErGMosnKbCWPtcnV6rj0rCA84/S/n+1og6PawbTKYb0isSfCPteEmQcQ5uQpQx12huCik8EYZSPMM5/T@vger.kernel.org
X-Gm-Message-State: AB4q+uHt7yyUcAIVkGgdV5dZ4kZAECU7ZFQXattvEkE7Os+J6mOAAnCz
	8qziLC/p95KKAKCJn5Tsv1cmQOJgypUlWYVUU77kV+W4tKGEO+7rlpLH
X-Gm-Gg: AZFdTZfXQ1ULrV76B7m6ILZzdNnGSdZk8VwqE3w0awnV3Q+ZqJzCMYidy4C4ZPcARc6
	5k0QdWc85gg6tEoX0A+acj2vBsqs33z00BE5iv+QpZRDyOyY77yzDwuejIOiPazIZwoxoY0mMNi
	M9vWremegi49SPXwiqRlimHLUG/aTIcnRzzdcwbnlxD8SaXefg12RL5xYvzeqWaBrw4qeOSskx5
	P0GIKCXD/wx6HjKd3GtV5xuVs6O0WNEGH39RlHxdPKhQN8ozGKZ1Yi9FVS6Px2J4YYadwTqO0ZG
	IKvwDzn7PMKRH5PyNgvxj8CRrMU9kYJCsgzzV1QYr2BVBDY/t5DVepC1zyKvpjemiE90Fktx4jX
	W9kjboArVf6UIC0IwmE1p+J/r/lxsDW8p9vbMWirhz9ccU+2OL38CvAaW60/yfVgwP/0egkItU1
	er30B77opOmLKoIdnexV6PM/PHEmIFLYeFqEij/7Nl2nnHiIzs/ZZ3tz6x6PgY4OB3h/RCXRw8z
	4fHSvpyfWawCPWqyqbK06mkiYP0KMVJp65k8CJlGKXDmL5xrBGaIAWHMl5Ht3sY92dJmN+VFWoR
	R6SwxKCeE5psPAXH+jk0XgGKn/os0jUyOehL6qyDY1bZimROExLHApjwYGjumdyu9hj/bhsAeJp
	P0XTH/fR+plqtuMPh4oCIAVBghXupmpQ9ozIWi7DTZPToiYZZ+1Q7a6VtL6IkNdpRPISo6fSa2r
	GBGyMkZycu0cCKoPZR9x1fSJn0xDTBP2KMvBoaOLmQn2aPlBsMCzm9/VpJfa5uOhu8wkr/bu8v9
	EqOoEZZtru1VRpKJtLR/PZYC+dtY4wzLgqQsvhh5/yy3qnv/4PA/6qAHqh0lJuLSw==
X-Received: by 2002:a05:6000:22c2:b0:48e:5e20:1371 with SMTP id ffacd0b85a97d-4e33abe66f7mr498079f8f.4.1796931856990;
        Thu, 10 Dec 2026 11:44:16 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b8aa4sm457227f8f.55.2026.12.10.11.44.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:44:16 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Guo Ren <guoren@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
 Samuel Holland <samuel.holland@sifive.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Inochi Amaoto <inochiama@outlook.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Chen-Yu Tsai <wens@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Han Gao <gaohan@iscas.ac.cn>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Maxime Ripard <mripard@kernel.org>, gaohan@iscas.ac.cn
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
 Paul Walmsley <paul.walmsley@sifive.com>, Palmer Dabbelt <palmer@sifive.com>,
 Conor Dooley <conor@kernel.org>, devicetree@vger.kernel.org,
 linux-csky@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-rtc@vger.kernel.org, Icenowy Zheng <uwu@icenowy.me>,
 Han Gao <rabenda.cn@gmail.com>
Subject:
 Re: [PATCH v2 10/17] clk: sunxi-ng: add support for the Allwinner V861 PRCM
 CCU
Date: Thu, 10 Dec 2026 20:44:14 +0100
Message-ID: <LDlagQycS_uzTCwPiIXOYw@gmail.com>
In-Reply-To: <20261208-v861-v2-10-5f227d05c20a@iscas.ac.cn>
References:
 <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
 <20261208-v861-v2-10-5f227d05c20a@iscas.ac.cn>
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

Dne ponedeljek, 7. december 2026 ob 17:09:49 Srednjeevropski standardni =C4=
=8Das je Han Gao via B4 Relay napisal(a):
> From: Han Gao <gaohan@iscas.ac.cn>
>=20
> Add the PRCM CCU driver for the V861. It provides the R-AHB and R-APB0
> bus clocks and the PPU and RTC gates and resets.
>=20
> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> ---
>  drivers/clk/sunxi-ng/Kconfig              |  10 +++
>  drivers/clk/sunxi-ng/Makefile             |   2 +
>  drivers/clk/sunxi-ng/ccu-sun252i-v861-r.c | 110 ++++++++++++++++++++++++=
++++++
>  3 files changed, 122 insertions(+)
>=20
> diff --git a/drivers/clk/sunxi-ng/Kconfig b/drivers/clk/sunxi-ng/Kconfig
> index 890a0cbb45b6..0c591b24f085 100644
> --- a/drivers/clk/sunxi-ng/Kconfig
> +++ b/drivers/clk/sunxi-ng/Kconfig
> @@ -32,6 +32,16 @@ config SUN252I_V861_CCU
>  	  reset lines of most peripherals, so it is required on boards
>  	  based on this SoC.
> =20
> +config SUN252I_V861_R_CCU
> +	tristate "Support for the Allwinner V861 PRCM CCU"
> +	default ARCH_SUNXI
> +	depends on RISCV || COMPILE_TEST
> +	help
> +	  Support for the PRCM clock control unit of the Allwinner V861
> +	  SoC. It provides the bus clocks and reset lines of the always-on
> +	  blocks, such as the RTC and the power management unit, so it is
> +	  required on boards based on this SoC.
> +
>  config SUN50I_A64_CCU
>  	tristate "Support for the Allwinner A64 CCU"
>  	default ARCH_SUNXI
> diff --git a/drivers/clk/sunxi-ng/Makefile b/drivers/clk/sunxi-ng/Makefile
> index 01869330dc4e..851c5ae6dc21 100644
> --- a/drivers/clk/sunxi-ng/Makefile
> +++ b/drivers/clk/sunxi-ng/Makefile
> @@ -28,6 +28,7 @@ obj-$(CONFIG_SUNIV_F1C100S_CCU)	+=3D suniv-f1c100s-ccu.o
>  obj-$(CONFIG_SUN20I_D1_CCU)	+=3D sun20i-d1-ccu.o
>  obj-$(CONFIG_SUN20I_D1_R_CCU)	+=3D sun20i-d1-r-ccu.o
>  obj-$(CONFIG_SUN252I_V861_CCU)	+=3D sun252i-v861-ccu.o
> +obj-$(CONFIG_SUN252I_V861_R_CCU)	+=3D sun252i-v861-r-ccu.o
>  obj-$(CONFIG_SUN50I_A64_CCU)	+=3D sun50i-a64-ccu.o
>  obj-$(CONFIG_SUN50I_A100_CCU)	+=3D sun50i-a100-ccu.o
>  obj-$(CONFIG_SUN50I_A100_R_CCU)	+=3D sun50i-a100-r-ccu.o
> @@ -57,6 +58,7 @@ suniv-f1c100s-ccu-y		+=3D ccu-suniv-f1c100s.o
>  sun20i-d1-ccu-y			+=3D ccu-sun20i-d1.o
>  sun20i-d1-r-ccu-y		+=3D ccu-sun20i-d1-r.o
>  sun252i-v861-ccu-y		+=3D ccu-sun252i-v861.o
> +sun252i-v861-r-ccu-y		+=3D ccu-sun252i-v861-r.o
>  sun50i-a64-ccu-y		+=3D ccu-sun50i-a64.o
>  sun50i-a100-ccu-y		+=3D ccu-sun50i-a100.o
>  sun50i-a100-r-ccu-y		+=3D ccu-sun50i-a100-r.o
> diff --git a/drivers/clk/sunxi-ng/ccu-sun252i-v861-r.c b/drivers/clk/sunx=
i-ng/ccu-sun252i-v861-r.c
> new file mode 100644
> index 000000000000..9c8de9643722
> --- /dev/null
> +++ b/drivers/clk/sunxi-ng/ccu-sun252i-v861-r.c
> @@ -0,0 +1,110 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) 2026 Han Gao <gaohan@iscas.ac.cn>
> + *
> + * Based on the A523 PRCM CCU driver:
> + *   Copyright (C) 2024 Arm Ltd.

That's not really needed, as all these drivers are similar. But anyway:

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> + */
> +
> +#include <linux/clk-provider.h>
> +#include <linux/module.h>
> +#include <linux/platform_device.h>
> +
> +#include <dt-bindings/clock/sun252i-v861-r-ccu.h>
> +#include <dt-bindings/reset/sun252i-v861-r-ccu.h>
> +
> +#include "ccu_common.h"
> +#include "ccu_reset.h"
> +
> +#include "ccu_gate.h"
> +#include "ccu_mp.h"
> +
> +static const struct clk_parent_data r_ahb_apb_parents[] =3D {
> +	{ .fw_name =3D "hosc" },
> +	{ .fw_name =3D "losc" },
> +	{ .fw_name =3D "iosc" },
> +	{ .fw_name =3D "pll-periph" },
> +};
> +
> +static SUNXI_CCU_MP_DATA_WITH_MUX(r_ahb_clk, "r-ahb", r_ahb_apb_parents,=
 0x000,
> +				  0, 5,		/* M */
> +				  8, 2,		/* P */
> +				  24, 3,	/* mux */
> +				  0);
> +static const struct clk_hw *r_ahb_hws[] =3D { &r_ahb_clk.common.hw };
> +
> +static SUNXI_CCU_MP_DATA_WITH_MUX(r_apb0_clk, "r-apb0", r_ahb_apb_parent=
s,
> +				  0x00c,
> +				  0, 5,		/* M */
> +				  8, 2,		/* P */
> +				  24, 3,	/* mux */
> +				  0);
> +static const struct clk_hw *r_apb0_hws[] =3D { &r_apb0_clk.common.hw };
> +
> +static SUNXI_CCU_GATE_HWS(bus_r_ppu_clk, "bus-r-ppu", r_apb0_hws, 0x1ac,
> +			  BIT(0), 0);
> +static SUNXI_CCU_GATE_HWS(bus_r_rtc_clk, "bus-r-rtc", r_ahb_hws, 0x20c,
> +			  BIT(0), 0);
> +
> +static struct ccu_common *sun252i_v861_r_ccu_clks[] =3D {
> +	&r_ahb_clk.common,
> +	&r_apb0_clk.common,
> +	&bus_r_ppu_clk.common,
> +	&bus_r_rtc_clk.common,
> +};
> +
> +static struct clk_hw_onecell_data sun252i_v861_r_hw_clks =3D {
> +	.num	=3D CLK_BUS_R_RTC + 1,
> +	.hws	=3D {
> +		[CLK_R_AHB]		=3D &r_ahb_clk.common.hw,
> +		[CLK_R_APB0]		=3D &r_apb0_clk.common.hw,
> +		[CLK_BUS_R_PPU]		=3D &bus_r_ppu_clk.common.hw,
> +		[CLK_BUS_R_RTC]		=3D &bus_r_rtc_clk.common.hw,
> +	},
> +};
> +
> +static const struct ccu_reset_map sun252i_v861_r_ccu_resets[] =3D {
> +	[RST_BUS_R_PPU]		=3D { 0x1ac, BIT(16) },
> +	[RST_BUS_R_RTC]		=3D { 0x20c, BIT(16) },
> +};
> +
> +static const struct sunxi_ccu_desc sun252i_v861_r_ccu_desc =3D {
> +	.ccu_clks	=3D sun252i_v861_r_ccu_clks,
> +	.num_ccu_clks	=3D ARRAY_SIZE(sun252i_v861_r_ccu_clks),
> +
> +	.hw_clks	=3D &sun252i_v861_r_hw_clks,
> +
> +	.resets		=3D sun252i_v861_r_ccu_resets,
> +	.num_resets	=3D ARRAY_SIZE(sun252i_v861_r_ccu_resets),
> +};
> +
> +static int sun252i_v861_r_ccu_probe(struct platform_device *pdev)
> +{
> +	void __iomem *reg;
> +
> +	reg =3D devm_platform_ioremap_resource(pdev, 0);
> +	if (IS_ERR(reg))
> +		return PTR_ERR(reg);
> +
> +	return devm_sunxi_ccu_probe(&pdev->dev, reg, &sun252i_v861_r_ccu_desc);
> +}
> +
> +static const struct of_device_id sun252i_v861_r_ccu_ids[] =3D {
> +	{ .compatible =3D "allwinner,sun252i-v861-r-ccu" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, sun252i_v861_r_ccu_ids);
> +
> +static struct platform_driver sun252i_v861_r_ccu_driver =3D {
> +	.probe	=3D sun252i_v861_r_ccu_probe,
> +	.driver	=3D {
> +		.name			=3D "sun252i-v861-r-ccu",
> +		.suppress_bind_attrs	=3D true,
> +		.of_match_table		=3D sun252i_v861_r_ccu_ids,
> +	},
> +};
> +module_platform_driver(sun252i_v861_r_ccu_driver);
> +
> +MODULE_IMPORT_NS("SUNXI_CCU");
> +MODULE_DESCRIPTION("Support for the Allwinner V861 PRCM CCU");
> +MODULE_LICENSE("GPL");
>=20
>=20




