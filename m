Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798272093;
	b=Vb1oYRomrD8orPNuDhtDmDtuzp/v8ecUTYyJ4/dnJ6nC6ojeq7wX4SihXgjrZRJuvm5N
	 VdELL5bsV/tk9qQnq9HCjUUZ0c+4RXxqkHwTy8HmrC76QcZRVb1t7J15uCglQB+0XWC9W
	 GeeMx3nW9uwF+uDoyZGKodJ7dE7pOpzVQSM/JBMZhcyfs/PJsjj1y6vqZzKo/HQqKPQiP
	 /44xXnFkeRklTS8I01/RT0yaE2bMC7sVtaEGRM+ao5QdMqxJGKOYd2HwUW5j4AE2tpPXJ
	 ycKMcgP9McCGNpmOGxsepiFOHtBktz2l93aq1YzG3HzF4hI9B79GaBE8WMzpQloy6lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=sBx00cz++gV/Pyvgzy4Vy4wiW+rdtgyqmEnY7atd/w8=;
	b=ryT/IaGJ3cwVgFs7vmktj/sxBLc/j4RWsIeOVlXVQqcZDd5+8CmQdY6pQhgkx0am+ClA
	 S27WNdsHDEIeVFLXCzvLWmG2oURoVehkmTewlTBIFZc8BTfMSZr6i8XXX21WG5Y/mg73r
	 jjRVA37TGZbwXs6o526k5dIe2OPJ+5MFvGliQ5lOkP9LnEVh/o7VS0dENEFbaACUxR4Or
	 LnIwrruDpB/ZbBZUfeEMAYNwoj+SIkkc2ySU/3LY+1RLe7gHQvPNvA4a3ADFtMP/14fa1
	 AQdYCLqARB01yioqzXwAtoS0IvNCNIklrNCWY5n47v6/miIKJ6/ptxL+ZWraSVaijjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bVLNVa8O;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 630CB606A322
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 08:01:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 630CB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bVLNVa8O
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so2550178f8f.2
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 00:01:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798272092; x=1798876892; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=sBx00cz++gV/Pyvgzy4Vy4wiW+rdtgyqmEnY7atd/w8=;
        b=bVLNVa8O92HLma+Ng0TnL2m+EgwNidT9UaZ8VjRQqKyXsRD6qD/++1Zwk3JXAKf1Np
         BrS7EsHDuxqgz+D1n+sLyhQOZQZA/rFfxv8ID34MDzSGA1pUtqDLRSLg5c3FvefWnAK+
         3E059NpLOCC1VbJEaeG60DPnfheZhM9T02urjCMCl1oslThwg6TyWgOo3EUqlbUi0r/1
         3L//Ju49jOvjCU9cXJM5L2aXro6K76pG8L1Fq28XCQZ7RtwYJhToj+esqcwFex259mPJ
         WAn9D7WY4yfota6xCpsrDloV72AWrZUS60rJUGliVBNRHvlZuEjyMLCtIsQ+rngTSTIX
         esQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798272092; x=1798876892;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sBx00cz++gV/Pyvgzy4Vy4wiW+rdtgyqmEnY7atd/w8=;
        b=i7gnWoY7zeAdrU/rAsdA5mwS7ApTSkSk6CkAC24uNCwRCQpY+X+DTwS6wDVlguBiwi
         H0kuj0lRtBCga2Utveb4mK2GFolIqEE0vwbNyLwZREresTbhyZ3WJpF8WO1EEX1k/SoM
         wQ8KrTx7qK6F5tU3XO78+NofFbhXs2bMpBFGeSxIDyD+F/IkuZz8D+MBi8W8RWZcZY9b
         YiwQ6GVhNFgWs4jJuutEfn/QpCtKQH9WJ1Mk+2KiFnwEnkNgXR1/MGZCjUXYPejCzo+3
         kEVnPTppKTT+YAD39H+P+Nfse0VcMgl9tdI7JPiAFrckOR6UaR3SPYe6Sijus9T1nGvP
         81GA==
X-Forwarded-Encrypted: i=1; AL+hErE9Q4+KfnCTaT36dZB+y2GUip8cercK+2XYzX+DnEjI58rrgW1IPMxy+rdRFrVQ3Opug+Tp/CnTJA6/@vger.kernel.org
X-Gm-Message-State: AB4q+uEwmdbBpvFs0KSEhPD2kl7S3E82bAu11+C/smSCuIcu8ETV0hPf
	e6kKxtVtGMCb/IZK8+IAcWImHF357cWU/YbfXZiCrM2o/mv6Kgku+LxUAO2Zpxe6B3w=
X-Gm-Gg: AZFdTZf7vTvD45ymaYS1YxmLMdP1pX5qD0ShPEIpcu30zQrbbiLhIRw7U05KSNCsRMd
	yiFb5WXG587u+37u36wE8iRQqr7ZJhZCq3ttNn1Mc/eTsv/UW7V/ACOUCKdkfG+EnsManmXOc4k
	5CsTpF+I6Ksb3fC4oI2NjNfgNmxw7tUgTKLV+3C1SMCYWNbFWqRYwTEXWeVZ63iD7isoD0TCR72
	vodkTCMsLT2MnPYvLbuyk4UcgoiXJQy/PferjRTbYORDVi+UYUx4ZcZAvQ6x0Ta4/1btkHwaYQj
	7aLQ6TjA35WpZCfCrZhyTD9D6FB98Z/PtgCdlBtSZ3qQ0mZoZHAEAcYT8aCLag/Fc3Q/L4H5+Qf
	Rm+/0Up8TC7CN5QL7N3phrlzwUEO0P71KuIYcSZ2UFGxri8mL3kSRKEdnfAWioUj/jCXTqGVHs/
	E73M2QFDTKI1Y86/JqkHT5TVS60s0RxIEh4yjZwzG78G4Cp6qG5MlirbE7gNZP9tA08TaGHQggg
	703MaJEtv7SlAnlNyQLlp9GKGSvfbp473UDHpqiT3Vcz9AivBhDB5vIdY+h1Rs3kX7XCDKVCY0J
	F35/zV1/4skefuZyALEaJiVfNGtlVOs8XZfScS8kleXDvZOIwsuGC8QuDl+usbiMNeDS5KUiTDa
	qxA==
X-Received: by 2002:a05:6000:4503:b0:4f1:4c52:2738 with SMTP id ffacd0b85a97d-4f14c52296bmr9047687f8f.48.1798272091612;
        Sat, 26 Dec 2026 00:01:31 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef8425c812sm40667064f8f.24.2026.12.26.00.01.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:01:30 -0800 (PST)
Message-ID: <0ad0867212bc0ce100370cf609603c18a21a10de.camel@linaro.org>
Subject: Re: [PATCH v4 4/4] regulator: Add support for Samsung S2MPB02
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: jiangtianyou189@gmail.com, lee@kernel.org, broonie@kernel.org, 
	krzk+dt@kernel.org, robh@kernel.org, conor+dt@kernel.org,
 lgirdwood@gmail.com
Cc: linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-leds@vger.kernel.org,
 mfd@lists.linux.dev, 	dsankouski@gmail.com
Date: Sat, 26 Dec 2026 08:02:20 +0000
In-Reply-To: <20261221-regulator-s2mpb02-v4-4-23b95da1b2c9@gmail.com>
References: <20261221-regulator-s2mpb02-v4-0-23b95da1b2c9@gmail.com>
	 <20261221-regulator-s2mpb02-v4-4-23b95da1b2c9@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-12-21 at 13:27 +0000, Jiang Tianyou via B4 Relay wrote:
> diff --git a/drivers/regulator/Kconfig b/drivers/regulator/Kconfig
> index 83a76b7..b671ef8 100644
> --- a/drivers/regulator/Kconfig
> +++ b/drivers/regulator/Kconfig
> @@ -1480,6 +1480,17 @@ config REGULATOR_S2MPA01
> =C2=A0=09 This driver controls Samsung S2MPA01 voltage output regulator
> =C2=A0=09 via I2C bus. S2MPA01 has 10 Bucks and 26 LDO outputs.
> =C2=A0
> +config REGULATOR_S2MPB02
> +=09tristate "Samsung S2MPB02 voltage regulator"
> +=09depends on MFD_SEC_I2C

Use depends on MFD_SEC_I2C || COMPILE_TEST (all sibling drivers
REGULATOR_S2DOS05, S2MPA01, S2MPS11, S5M8767 allow || COMPILE_TEST, and
regmap.h has !CONFIG_REGMAP stubs

> +=09help
> +=09=C2=A0 Support the two buck converters, one buck-boost converter and
> +=09=C2=A0 eighteen low-dropout regulators of the Samsung S2MPB02 PMIC.
> +=09=C2=A0 The Samsung I2C PMIC driver creates this regulator device and
> +=09=C2=A0 provides access to the shared register map.
> +
> +=09=C2=A0 If built as a module, it will be called s2mpb02-regulator.
> +
> =C2=A0config REGULATOR_S2MPS11
> =C2=A0=09tristate "Samsung S2MPS11/13/14/15/S2MPU02/05 voltage regulator"
> =C2=A0=09depends on MFD_SEC_CORE || COMPILE_TEST
> diff --git a/drivers/regulator/Makefile b/drivers/regulator/Makefile
> index 6aabcc5..25063cf 100644
> --- a/drivers/regulator/Makefile
> +++ b/drivers/regulator/Makefile
> @@ -170,6 +170,7 @@ obj-$(CONFIG_REGULATOR_RTQ6752)=09+=3D rtq6752-regula=
tor.o
> =C2=A0obj-$(CONFIG_REGULATOR_RTQ2208) +=3D rtq2208-regulator.o
> =C2=A0obj-$(CONFIG_REGULATOR_S2DOS05) +=3D s2dos05-regulator.o
> =C2=A0obj-$(CONFIG_REGULATOR_S2MPA01) +=3D s2mpa01.o
> +obj-$(CONFIG_REGULATOR_S2MPB02) +=3D s2mpb02-regulator.o
> =C2=A0obj-$(CONFIG_REGULATOR_S2MPS11) +=3D s2mps11.o
> =C2=A0obj-$(CONFIG_REGULATOR_S5M8767) +=3D s5m8767.o
> =C2=A0obj-$(CONFIG_REGULATOR_SC2730) +=3D sc2730-regulator.o
> diff --git a/drivers/regulator/s2mpb02-regulator.c b/drivers/regulator/s2=
mpb02-regulator.c
> new file mode 100644
> index 0000000..e151112
> --- /dev/null
> +++ b/drivers/regulator/s2mpb02-regulator.c
> @@ -0,0 +1,214 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Regulator driver for the Samsung S2MPB02 companion PMIC.
> + */
> +
> +#include <linux/bits.h>
> +#include <linux/module.h>
> +#include <linux/platform_device.h>
> +#include <linux/regmap.h>
> +#include <linux/regulator/driver.h>

linux/array_size.h linux/err.h linux/dev_printk.h are pulled in only transi=
tively
and should probably be added explictly.

> +
> +#define S2MPB02_REG_B1CTRL1=09=090x0b
> +#define S2MPB02_REG_B1CTRL2=09=090x0c
> +#define S2MPB02_REG_B2CTRL1=09=090x0d
> +#define S2MPB02_REG_B2CTRL2=09=090x0e
> +#define S2MPB02_REG_BB1CTRL1=09=090x0f
> +#define S2MPB02_REG_BB1CTRL2=09=090x10
> +#define S2MPB02_REG_LDO1=09=090x1e
> +#define S2MPB02_REG_LDO2=09=090x1f
> +#define S2MPB02_REG_LDO3=09=090x20
> +#define S2MPB02_REG_LDO4=09=090x21
> +#define S2MPB02_REG_LDO5=09=090x22
> +#define S2MPB02_REG_LDO6=09=090x23
> +#define S2MPB02_REG_LDO7=09=090x24
> +#define S2MPB02_REG_LDO8=09=090x25
> +#define S2MPB02_REG_LDO9=09=090x26
> +#define S2MPB02_REG_LDO10=09=090x27
> +#define S2MPB02_REG_LDO11=09=090x28
> +#define S2MPB02_REG_LDO12=09=090x29
> +#define S2MPB02_REG_LDO13=09=090x2a
> +#define S2MPB02_REG_LDO14=09=090x2b
> +#define S2MPB02_REG_LDO15=09=090x2c
> +#define S2MPB02_REG_LDO16=09=090x2d
> +#define S2MPB02_REG_LDO17=09=090x2e
> +#define S2MPB02_REG_LDO18=09=090x2f
> +
> +#define S2MPB02_BUCK_ENABLE_MASK=09GENMASK(7, 6)
> +#define S2MPB02_LDO_VSEL_MASK=09=09GENMASK(6, 0)
> +#define S2MPB02_LDO_ENABLE_MASK=09=09BIT(7)

sec-i2c.c and sec-irq.c will need S2MPB02 register and IRQ constants,
based on the discussion in v3, so they should live in
include/linux/mfd/samsung/s2mpb02.h (and S2MPB02_IRQ_* in
include/linux/mfd/samsung/irq.h) like every other sec-* PMIC driver,
rather than defining regulator registers privately inside here and
MFD registers separately.

Pull S2MPB02_REG_* (and masks) from include/linux/mfd/samsung/s2mpb02.h
once Patch 3 adds it, instead of keeping private #defines in the
regulator driver.

> +
> +static const struct regulator_ops s2mpb02_ldo_ops =3D {
> +=09.list_voltage =3D regulator_list_voltage_linear,
> +=09.map_voltage =3D regulator_map_voltage_linear,
> +=09.get_voltage_sel =3D regulator_get_voltage_sel_regmap,
> +=09.set_voltage_sel =3D regulator_set_voltage_sel_regmap,
> +=09.is_enabled =3D regulator_is_enabled_regmap,
> +=09.enable =3D regulator_enable_regmap,
> +=09.disable =3D regulator_disable_regmap,
> +};
> +
> +static int s2mpb02_buck_enable(struct regulator_dev *rdev)
> +{
> +=09const unsigned int *mode =3D rdev_get_drvdata(rdev);
> +
> +=09return regmap_update_bits(rdev->regmap, rdev->desc->enable_reg,
> +=09=09=09=09=C2=A0 S2MPB02_BUCK_ENABLE_MASK, *mode);
> +}

This hardcodes S2MPB02_BUCK_ENABLE_MASK, while s2mpb02_probe() uses
desc->enable_mask - using rdev->desc->enable_mask would be more
consistent.

> +
> +static const struct regulator_ops s2mpb02_buck_ops =3D {
> +=09.list_voltage =3D regulator_list_voltage_linear,
> +=09.map_voltage =3D regulator_map_voltage_linear,
> +=09.get_voltage_sel =3D regulator_get_voltage_sel_regmap,
> +=09.set_voltage_sel =3D regulator_set_voltage_sel_regmap,
> +=09.is_enabled =3D regulator_is_enabled_regmap,
> +=09.enable =3D s2mpb02_buck_enable,
> +=09.disable =3D regulator_disable_regmap,
> +};
> +
> +#define S2MPB02_LDO(n, step) {=09=09=09=09=09=09\
> +=09.name =3D "LDO" #n,=09=09=09=09=09=09\
> +=09.of_match =3D "ldo" #n,=09=09=09=09=09=09\
> +=09.regulators_node =3D "regulators",=09=09=09=09\
> +=09.id =3D (n),=09=09=09=09=09=09=09\

An enum for regulator IDs is clearer than magic 18 + (n) and 21.

> +=09.ops =3D &s2mpb02_ldo_ops,=09=09=09=09=09\
> +=09.type =3D REGULATOR_VOLTAGE,=09=09=09=09=09\
> +=09.owner =3D THIS_MODULE,=09=09=09=09=09=09\
> +=09.min_uV =3D 600000,=09=09=09=09=09=09\
> +=09.uV_step =3D (step),=09=09=09=09=09=09\
> +=09.n_voltages =3D 128,=09=09=09=09=09=09\
> +=09.vsel_reg =3D S2MPB02_REG_LDO##n,=09=09=09=09=09\
> +=09.vsel_mask =3D S2MPB02_LDO_VSEL_MASK,=09=09=09=09\
> +=09.enable_reg =3D S2MPB02_REG_LDO##n,=09=09=09=09\
> +=09.enable_mask =3D S2MPB02_LDO_ENABLE_MASK,=09=09=09=09\
> +=09.ramp_delay =3D 12000,=09=09=09=09=09=09\
> +=09.enable_time =3D 180,=09=09=09=09=09=09\
> +}
> +
> +#define S2MPB02_BUCK(n) {=09=09=09=09=09=09\
> +=09.name =3D "BUCK" #n,=09=09=09=09=09=09\
> +=09.of_match =3D "buck" #n,=09=09=09=09=09=09\
> +=09.regulators_node =3D "regulators",=09=09=09=09\
> +=09.id =3D 18 + (n),=09=09=09=09=09=09=09\

An enum for regulator IDs is clearer than magic 18 + (n) and 21.

> +=09.ops =3D &s2mpb02_buck_ops,=09=09=09=09=09\
> +=09.type =3D REGULATOR_VOLTAGE,=09=09=09=09=09\
> +=09.owner =3D THIS_MODULE,=09=09=09=09=09=09\
> +=09.min_uV =3D 400000,=09=09=09=09=09=09\
> +=09.uV_step =3D 6250,=09=09=09=09=09=09\
> +=09.n_voltages =3D 256,=09=09=09=09=09=09\
> +=09.vsel_reg =3D S2MPB02_REG_B##n##CTRL2,=09=09=09=09\
> +=09.vsel_mask =3D 0xff,=09=09=09=09=09=09\

Use GENMASK(7, 0) (or a S2MPB02_BUCK_VSEL_MASK macro) for .vsel_mask instea=
d
of the raw value.

> +=09.enable_reg =3D S2MPB02_REG_B##n##CTRL1,=09=09=09=09\
> +=09.enable_mask =3D S2MPB02_BUCK_ENABLE_MASK,=09=09=09\
> +=09.ramp_delay =3D 12000,=09=09=09=09=09=09\
> +=09.enable_time =3D 100,=09=09=09=09=09=09\
> +}
> +
> +static const struct regulator_desc s2mpb02_regulators[] =3D {
> +=09S2MPB02_BUCK(1),
> +=09S2MPB02_BUCK(2),
> +=09{
> +=09=09.name =3D "BB1",
> +=09=09.of_match =3D "bb1",
> +=09=09.regulators_node =3D "regulators",
> +=09=09.id =3D 21,

An enum for regulator IDs is clearer than magic 18 + (n) and 21.

All the other Samsung regulator drivers (s2dos05, s2mpa01, s2mps11,
s5m8767) use an enum (e.g. S2MPB02_LDO1..18, S2MPB02_BUCK1..2,
S2MPB02_BB1) instead of hardcoded 18 + (n) and 21.


Cheers,
A.
