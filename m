Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898432;
	b=1hMXaJIpcDw/g0OeDOTkNSQPX1a+Oa0qzc7u9NIfyzEQEX2WKIbJ0HhHcTxSgiaeFw5y
	 M7MIaDbL1zUkY2UbPGHzuaCTj1Znh2GNBLXLj5wT2J4tTE02rVk23X9BAb6z9atWPQsgh
	 ZVIkhFs6qL5q22q3zWk0M3IF00SbIfs/6jm/BAxbvkzscz2/xf3qlTRWjzxgpfHZcd53I
	 kZmrVTZH+50x6Ud+RRXl7Ldobjj5PbnPS8thJgK9NLsIHG7FeIRBW4/NctDZexmzDb4hB
	 GvuaGEfxCKG0ubHFc3z2uT68lM6b9aDRrDpr/UJ4HXQvUcIfnbtwFlRVrEO0rMozCcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898432;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2/ggWro5BTdjHuu21e/LE8m1l8y+yIu9k6YppvsmWVM=;
	b=jz9LWaHdVOC52RYbMOGYnuJPv7XHYfvr5Od3DY5AyhJ6b8SoOIg2VDfI0YS6q3hvHVvS
	 XajKFqApfrnJQD7765VeuLKsvoEaE+Da3obstsF/2srLR5S/qmHoczVzzfYLGNwR85/Q6
	 adEyXxwRKhLZ9qQZ0RarQNpoY7WMhhdbJ48iPGrsLI1tGhAws4CHdj+nQrVOJ6GU/xujS
	 x3mFIEoKxUpOMZvYKasm+stoLo1gZWxOIDuEsCyNWzJoqivPSfWGVjaZ3tWBBM4anzhor
	 6dlMVTv3xuQy+ADyv3rTgzEh/3QF5nvUlYD16FwxOCHGt4bey1TEoBL/KGCI00j6uZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chO2wXnN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E62606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:27:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chO2wXnN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F0D61F00A04;
	Thu, 10 Dec 2026 10:27:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796898432;
	bh=2/ggWro5BTdjHuu21e/LE8m1l8y+yIu9k6YppvsmWVM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=chO2wXnNCgkUpzJTT39J302Xxad//TJOu1qxGc94lHsyoXcsFNuItfJudC7p9uIix
	 h+0Gi8jrdDbL6eOJa8WZmvtJxdCFtBUG8P2xsga8WL3CuPvv/iw6ba37A/lyaVITAG
	 zWazIzW4I77koUTMpaAKhGSV/iP9RpSxg+R3rUr26NRyWfkuwe2b59dbPCN18jw45W
	 FYx9puKDWEgW5mM+kxnVUJtU8dIazuuB0uXYmBg2XoZ0L8bSAZlUmTkiUPLjcE8LT5
	 5bUgyMq6291dA3dxeQTON0wKKWzeATthu6JoKVwzENtDzfe4+5U4tvuM1TYatXq2bY
	 VG59mzLxF2CUg==
Message-ID: <sashiko-outbox-260807@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 2/2] regulator: Add support for MediaTek MT6373 SPMI
 PMIC Regulators
Reply-To: sashiko-reviews@lists.linux.dev
To: "AngeloGioacchino Del Regno" <angelogioacchino.delregno@collabora.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210101219.9931-3-angelogioacchino.delregno@collabora.com>
References: <20261210101219.9931-1-angelogioacchino.delregno@collabora.com>
 <20261210101219.9931-3-angelogioacchino.delregno@collabora.com>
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
Date: Thu, 10 Dec 2026 10:27:08 +0000

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] regulator: mt6373: wrong 16-bit regmap val_bits and 9-bit buck
  VOSEL mask
- [High] regulator: mt6373: stack OOB read and endian bug in
  mt6373_buck_unlock()
- [High] regulator: mt6373: NULL dereference from IS_ERR() on
  irq_find_host()
- [High] regulator: mt6373: premature enable_irq() in mt6373_set_ocp()
  before request
- [High] regulator: mt6373: set_mode() corrupts same-mode calls and
  ignores errors
- [High] regulator: mt6373: vmch_eint ops write VMCH_ADDR twice instead
  of EINT
- [High] regulator: mt6373: overly wide BUCK VOSEL and LDO VOCAL/VOSEL
  bitmasks
- [Medium] regulator: mt6373: unused local variable key in
  mt6373_buck_write_secure()
- [Medium] regulator: mt6373: missing MODULE_DEVICE_TABLE for OF match
  table
- [Medium] regulator: mt6373: probe() mutates global static
  mt6373_regulators[]
- [Low] regulator: mt6373: missing select IRQ_DOMAIN in Kconfig
- [Low] regulator: mt6373: map_mode() maps STANDBY mode unsupported by
  set_mode()
--

commit f4639dcbbe5eb34cde9c2e7147f53c0b0e6943ea
Author: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

regulator: Add support for MediaTek MT6373 SPMI PMIC Regulators

This commit adds a regulator driver for the MediaTek MT6373 SPMI PMIC,
supporting 10 buck converters and 21 LDOs with mode control and
over-current protection interrupts.

> diff --git a/drivers/regulator/Kconfig b/drivers/regulator/Kconfig
> index 390d109ad932d..b5eef6aab6ef6 100644
> --- a/drivers/regulator/Kconfig
> +++ b/drivers/regulator/Kconfig
> @@ -1014,6 +1014,16 @@ config REGULATOR_MT6370
>  	  This driver supports the control for DisplayBias voltages and one
>  	  general purpose LDO which is commonly used to drive the vibrator.
> =20
> +config REGULATOR_MT6373
> +	tristate "MT6373 SPMI PMIC regulator driver"
> +	depends on SPMI
> +	select REGMAP_SPMI

[Severity: Low]
Should REGULATOR_MT6373 also select IRQ_DOMAIN?

mt6373-regulator.c unconditionally calls irq_find_host() and
irq_create_fwspec_mapping() and dereferences domain->fwnode, none of which
have stubs when CONFIG_IRQ_DOMAIN is disabled.  Since CONFIG_SPMI does not
select IRQ_DOMAIN, randconfig builds with CONFIG_IRQ_DOMAIN=3Dn will fail to
compile.

> diff --git a/drivers/regulator/mt6373-regulator.c b/drivers/regulator/mt6=
373-regulator.c
> new file mode 100644
> index 0000000000000..89b4c432e6c77
> --- /dev/null
> +++ b/drivers/regulator/mt6373-regulator.c

[ ... ]

> +static inline unsigned int mt6373_map_mode(unsigned int mode)
> +{
> +	switch (mode) {
> +	case MT6373_REGULATOR_MODE_NORMAL:
> +		return REGULATOR_MODE_NORMAL;
> +	case MT6373_REGULATOR_MODE_FCCM:
> +		return REGULATOR_MODE_FAST;
> +	case MT6373_REGULATOR_MODE_LP:
> +		return REGULATOR_MODE_IDLE;
> +	case MT6373_REGULATOR_MODE_ULP:
> +		return REGULATOR_MODE_STANDBY;
> +	default:
> +		return REGULATOR_MODE_INVALID;
> +	}
> +}

[Severity: Low]
Why does mt6373_map_mode() map MT6373_REGULATOR_MODE_ULP to
REGULATOR_MODE_STANDBY when mt6373_regulator_set_mode() rejects it with
-EINVAL?

If a Device Tree specifies regulator-initial-mode =3D <3>, OF parsing accep=
ts
REGULATOR_MODE_STANDBY and then regulator registration fails in
mt6373_regulator_set_mode().  mt6373_regulator_get_mode() also never reports
REGULATOR_MODE_STANDBY.

> +static int mt6373_vmch_eint_enable(struct regulator_dev *rdev)
> +{
> +	const struct regulator_desc *rdesc =3D rdev->desc;
> +	int ret;
> +
> +	/* Handle pulldown/pullup here as this needs to be set before power ena=
ble */
> +	ret =3D regmap_update_bits(rdev->regmap,
> +				 MT6373_PMIC_RG_LDO_VMCH_EINT_ADDR,
> +				 MT6373_PMIC_RG_LDO_VMCH_EINT_POL_BIT,
> +				 rdev->constraints->pull_down ?
> +				 MT6373_PMIC_RG_LDO_VMCH_EINT_POL_BIT : 0);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_set_bits(rdev->regmap,
> +			      MT6373_PMIC_RG_LDO_VMCH_ADDR,
> +			      rdesc->enable_mask);
> +	if (ret)
> +		return ret;
> +
> +	return regmap_set_bits(rdev->regmap, rdesc->enable_reg, rdesc->enable_m=
ask);
> +}
> +
> +static int mt6373_vmch_eint_disable(struct regulator_dev *rdev)
> +{
> +	const struct regulator_desc *rdesc =3D rdev->desc;
> +	int ret;
> +
> +	ret =3D regmap_clear_bits(rdev->regmap,
> +				MT6373_PMIC_RG_LDO_VMCH_ADDR,
> +				rdesc->enable_mask);
> +	if (ret)
> +		return ret;
> +
> +	/* Wait for VMCH discharging */
> +	usleep_range(1500, 1600);
> +
> +	return regmap_clear_bits(rdev->regmap, rdesc->enable_reg, rdesc->enable=
_mask);
> +}

[Severity: High]
Are these final regmap calls supposed to target
MT6373_PMIC_RG_LDO_VMCH_EINT_ADDR instead of rdesc->enable_reg?

MT6373_LDO_EI("vmch", VMCH, ...) sets rdesc->enable_reg to
MT6373_PMIC_RG_LDO_VMCH_ADDR, so both enable and disable write BIT(0) of
MT6373_PMIC_RG_LDO_VMCH_ADDR twice and never toggle the enable bit in
MT6373_PMIC_RG_LDO_VMCH_EINT_ADDR.  Also note that the DT binding defines
separate vmch and vmch-eint-low/vmch-eint-high regulators, while this driver
only registers vmch with mt6373_vmch_eint_ops.

[ ... ]

> +static int mt6373_buck_unlock(struct regmap *map, bool unlock)
> +{
> +	u16 buf =3D unlock ? MT6373_BUCK_TOP_UNLOCK_KEY : 0;
> +
> +	return regmap_bulk_write(map, MT6373_BUCK_TOP_KEY_PROT_LO, &buf, 2);
> +}

[Severity: High]
Does this regmap_bulk_write() read 2 bytes past the end of buf on the stack?

regmap_bulk_write() copies val_count * val_bytes bytes from val.  With
val_bits =3D 16 in mt6373_regmap_config, val_count =3D 2 reads 4 bytes from=
 the
2-byte stack variable buf and writes 4 bytes to 0x13fa..0x13fd, clobbering
adjacent PMIC registers.

Even after val_bits is changed to 8, buf is host-endian u16 rather than
__le16 converted with cpu_to_le16(), which reverses the unlock key bytes on
big-endian CPUs.

> +static int mt6373_buck_write_secure(struct regmap *map, u16 reg, u16 mas=
k, u16 val)
> +{
> +	u16 key;
> +	int ret;

[Severity: Medium]
Can the unused variable key be removed?  It triggers a -Wunused-variable
warning and fails the build under CONFIG_WERROR=3Dy.

[ ... ]

> +static int mt6373_regulator_set_mode(struct regulator_dev *rdev,
> +				     unsigned int mode)
> +{
> +	struct mt6373_regulator_info *info =3D rdev_get_drvdata(rdev);
> +	struct regmap *regmap =3D rdev->regmap;
> +	int prev_mode, ret;
> +
> +	if (!info->modeset_reg && mode =3D=3D REGULATOR_MODE_FAST)
> +		return -EOPNOTSUPP;
> +
> +	prev_mode =3D mt6373_regulator_get_mode(rdev);
> +	if (prev_mode < 0)
> +		return prev_mode;
> +
> +	switch (mode) {
> +	case REGULATOR_MODE_FAST:
> +		ret =3D mt6373_buck_write_secure(regmap, info->modeset_reg,
> +					       info->modeset_mask, info->modeset_mask);
> +		break;
> +	case REGULATOR_MODE_NORMAL:
> +		/*
> +		 * Switching to normal means clearing FAST and/or IDLE, which is
> +		 * always done at the end of this function.
> +		 */
> +		ret =3D 0;
> +		break;
> +	case REGULATOR_MODE_IDLE:
> +		ret =3D regmap_set_bits(regmap, info->lp_mode_reg, info->lp_mode_mask);
> +		break;
> +	default:
> +		ret =3D -EINVAL;
> +	}
> +
> +	if (ret) {
> +		dev_err(&rdev->dev, "Failed to set mode %u: %d\n", mode, ret);
> +		return ret;
> +	}
> +
> +	switch (prev_mode) {
> +	case REGULATOR_MODE_IDLE:
> +		/* This can happen for IDLE->FAST and IDLE->NORMAL */
> +		ret =3D regmap_clear_bits(regmap, info->lp_mode_reg, info->lp_mode_mas=
k);
> +		if (ret =3D=3D 0)
> +			usleep_range(100, 200);
> +		break;
> +	case REGULATOR_MODE_FAST:
> +		/* ...and this can happen for FAST->IDLE and FAST->NORMAL */
> +		ret =3D mt6373_buck_write_secure(regmap, info->modeset_reg, info->mode=
set_mask, 0);
> +		break;
> +	default:
> +		break;
> +	}
> +
> +	return 0;
> +}

[Severity: High]
Should mt6373_regulator_set_mode() return early when prev_mode =3D=3D mode,=
 and
propagate ret at the end?

When set_machine_constraints() applies regulator-initial-mode matching the
hardware's current IDLE or FAST mode, the first switch sets the mode bit and
the second switch immediately clears that same bit, leaving the regulator in
REGULATOR_MODE_NORMAL.  Returning 0 unconditionally at the end also discards
SPMI write errors from clearing the previous mode.

[ ... ]

> +static int mt6373_regulator_probe(struct platform_device *pdev)
> +{
> +	struct regmap_config mt6373_regmap_config =3D {
> +		.reg_bits =3D 16,
> +		.val_bits =3D 16,
> +		.max_register =3D 0x1f90,
> +		.fast_io =3D true,
> +	};

[Severity: High]
Should val_bits be 8 instead of 16 here?

All MT6373 SPMI registers in mt6373-regulator.h are 8-bit registers spaced 1
byte apart (matching mt6363-regulator.c, which uses .val_bits =3D 8).  With
val_bits =3D 16 and default reg_stride =3D 1, every regmap_write() writes 2
consecutive registers and zeroes reg + 1 on little-endian CPUs; for example,
mt6373_vreg_disable_setclr() on VBUCK0..7 writes 0x212..0x213, zeroing
MT6373_PMIC_RG_BUCK1_EN_ADDR (0x213) and turning off VBUCK8 and VBUCK9.  On
big-endian CPUs, the register value lands in reg + 1 while reg gets 0x00,
breaking all single-register accesses.

[ ... ]

> +	domain =3D irq_find_host(interrupt_parent);
> +	of_node_put(interrupt_parent);
> +	if (IS_ERR(domain))
> +		return PTR_ERR(domain);
> +
> +	fwspec.fwnode =3D domain->fwnode;

[Severity: High]
Can domain->fwnode cause a NULL pointer dereference when irq_find_host()
returns NULL?

irq_find_host() returns NULL rather than an ERR_PTR() when the parent
interrupt controller has not yet registered its irq_domain, which is easy to
hit because this driver sets PROBE_PREFER_ASYNCHRONOUS.  IS_ERR(NULL) is
false, so this should check !domain and return -EPROBE_DEFER.

[ ... ]

> +		info =3D &mt6373_regulators[i];
> +
> +		/* MT6373CW VBUCK4 constraints are different */
> +		if (info->desc.id =3D=3D MT6373_ID_VBUCK4) {
> +			unsigned int vbuck4_max_uV;
> +
> +			/* VBUCK4 vreg software control not allowed in hw_ctrl mode */
> +			if (is_vbuck4_hw_ctrl)
> +				continue;
> +
> +			if (is_cw_variant) {
> +				info->desc.uV_step =3D 6250;
> +				vbuck4_max_uV =3D 1193750;
> +			} else {
> +				info->desc.uV_step =3D 13875;
> +				vbuck4_max_uV =3D 2650125;
> +			}
> +			info->desc.n_voltages =3D vbuck4_max_uV / info->desc.uV_step + 1;
> +		}
> +
> +		fwspec.param[1] =3D info->hwirq;
> +		info->virq =3D irq_create_fwspec_mapping(&fwspec);
> +		if (!info->virq)
> +			return dev_err_probe(dev, -EINVAL,
> +					     "Failed to map IRQ%d\n", info->hwirq);
> +
> +		ret =3D devm_add_action_or_reset(dev, mt6373_irq_remove, &info->virq);
> +		if (ret)
> +			return ret;

[Severity: Medium]
Can concurrent or multi-instance probes race on the global static
mt6373_regulators[] array?

Because the driver sets PROBE_PREFER_ASYNCHRONOUS, multiple MT6373 instances
mutating info->desc, info->virq, and info->irq_desc.data in place will
corrupt each other's state, and mt6373_irq_remove() on one instance will
dispose another instance's IRQ mapping through the shared &info->virq
pointer.  Making mt6373_regulators[] const and duplicating it per device
with devm_kmemdup() avoids this.

> +		config.driver_data =3D info;
> +
> +		rdev =3D devm_regulator_register(dev, &info->desc, &config);
> +		if (IS_ERR(rdev))
> +			return dev_err_probe(dev, PTR_ERR(rdev),
> +					     "failed to register %s\n", info->desc.name);
> +
> +		info->irq_desc.data =3D info;
> +		rdev_arr[0] =3D rdev;
> +		hrc =3D devm_regulator_irq_helper(&pdev->dev, &info->irq_desc,
> +						info->virq, IRQF_NO_AUTOEN,
> +						REGULATOR_ERROR_OVER_CURRENT,
> +						NULL, rdev_arr, 1);

[Severity: High]
Does devm_regulator_register() call mt6373_set_ocp() -> enable_irq() before
devm_regulator_irq_helper() has even requested info->virq?

When a DT node enables over-current protection, set_machine_constraints()
calls mt6373_set_ocp() during devm_regulator_register(), unmasking the IRQ
with no handler installed.  devm_regulator_irq_helper() then requests the
IRQ with IRQF_NO_AUTOEN, which resets desc->depth to 1 in __setup_irq()
without masking the hardware line; when an over-current event later fires,
regulator_notifier_isr() -> disable_irq_nosync() increments desc->depth from
1 to 2 without calling irq_disable(), leaving the level-high interrupt
storming.

Separately, mt6373_set_ocp() does not track whether the IRQ is already
enabled (causing unbalanced enable_irq() warnings on repeated calls), and
returns -EINVAL instead of -EOPNOTSUPP for unsupported limits or severities,
which makes set_machine_constraints() abort probe instead of warning.

[ ... ]

> +static const struct of_device_id mt6373_regulator_match[] =3D {
> +	{ .compatible =3D "mediatek,mt6373-regulator" },
> +	{ /* sentinel */ }
> +};

[Severity: Medium]
Should MODULE_DEVICE_TABLE(of, mt6373_regulator_match); be added here so
module auto-loading works when CONFIG_REGULATOR_MT6373=3Dm?

> diff --git a/include/linux/regulator/mt6373-regulator.h b/include/linux/r=
egulator/mt6373-regulator.h
> new file mode 100644
> index 0000000000000..e9f69acf17d49
> --- /dev/null
> +++ b/include/linux/regulator/mt6373-regulator.h

[ ... ]

> +#define MT6373_PMIC_RG_BUCK_VBUCK8_VOSEL_ADDR	0x224
> +#define MT6373_PMIC_RG_BUCK_VBUCK9_VOSEL_ADDR	0x225
> +#define MT6373_PMIC_RG_BUCK_VOSEL_MASK		GENMASK(8, 0)

[ ... ]

> +#define MT6373_PMIC_RG_VRF09_AIF_VOCAL_ADDR	0x1f58
> +#define MT6373_PMIC_RG_VRF09_AIF_VOSEL_ADDR	0x1f59
> +#define MT6373_PMIC_RG_LDO_VT_VOCALSEL_MASK	GENMASK(7, 0)

[Severity: High]
Are these two voltage selector masks wider than the hardware fields?

MT6373_PMIC_RG_BUCK_VOSEL_MASK is 9 bits on 1-byte-spaced 8-bit VOSEL
registers (0x21c..0x225) where all bucks have 192 voltages (0..191).  With
val_bits =3D 16, bit 8 overlaps bit 0 of the next buck's VOSEL register,
corrupting the neighbor's voltage on set and returning out-of-range
selectors on get; even with val_bits =3D 8, it should be GENMASK(7, 0).

Similarly, MT6373_PMIC_RG_LDO_VT_VOCALSEL_MASK is GENMASK(7, 0) even though
ldos_cal_selectors[] only encodes 4-bit values (0..15) and sibling MT6363
uses GENMASK(3, 0), risking clobbering bits [7:4] or failing selector lookup
if those upper bits are non-zero.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210101219.9931=
-1-angelogioacchino.delregno@collabora.com?part=3D2
