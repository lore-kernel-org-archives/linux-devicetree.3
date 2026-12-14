Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256438;
	b=ee8V1v/dDMv8l6W4ItjmGepJmrdSJr8qTiFkwO/DK6Md5pVbTn8Td2iVHILJpfo6Vg8+
	 KdfJM8d/OqNq6cEIHZ13sP3En1Q5UyhH1UN5zyaKf1+zicjLgZxy8x5H8HaR0rmCcfyMj
	 juUzmuz9j5qL1S6D5jZQpX5r0N1kkXqFINK8k9oXtHsS35oMiDlXgUrIEgjQx7mS4tBEI
	 g45BkSQJwroujmdvwYo6PrccZtLDPtKgiD43+y2/O0tPGOL6y0Tivz2ByTePbuInXJ0j5
	 WEIkxg0H1Fl0erbZ6NJZq/xIDyMAZ/TWKnvd6e68dPVWL3tN17KYmyMizSZHK7lwgBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256438;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=alA4ngZWsjy2G2YE4KdKOf4orxW15PhRrA66ubYXGks=;
	b=r1ck03pcQtsNghexGdJOcJuYC8pCdMVVBm4xhnIsU+FqUoGr+OjvI/6POMH23NbswUf8
	 GksglqS2yJh4rgB72lwL6/yWLTg1+0l4PZfEvzugbwMSVrDkgvFYz3jfCeYBzgXSS45bL
	 8XB9cR21m18VoLofZqmaPA3DsQUILJQszkF3P1a7svFKJHXjddPBgo2uAAfbY+KUXhgG5
	 9or9mL1PEvx/7C7Fh0QxMh8syjVlAJvp2z2CfqE7NdoD9AsqFfeZp47K00RSR5vema0vx
	 MEaOZjEm3zZ/HqwKBLI8/dVqZE5hCb9cuBV8o+gMRMrN4JE6bY6OqBHzxbmw7Oyrbpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iV7fmlz/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B21E5606A330
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:53:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iV7fmlz/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6F781F01565;
	Mon, 14 Dec 2026 13:53:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797256437;
	bh=alA4ngZWsjy2G2YE4KdKOf4orxW15PhRrA66ubYXGks=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iV7fmlz/H2oJblzI78X4nCfh+b71pS3ZfN4fya7Rk+RYRTRusHulFVUacrL0v0ghH
	 3SMPt4cdxVx9nTcALWllwmOAhiJHzQLWJBN4WfNMZNnYp7V/IXPwgpOC41fvWCefcS
	 oN+/OvID98wwtoUTrzxUOaus2HIXZpnFUdUg5nqCyJXsrBvGbf5wO60MEaiwxgamWP
	 94vRxIdeIcJ2AS6U38c7Q0lrHB52EWQB525m5Meql2nQ4+e4WsMTxpbA+DAumNOozF
	 ueDuXZUXwGTuBGSQAZX/EAOgYIaSnM1iywo0lvx515wiKUt0cj2wy4rg24TYgyk1YQ
	 cUPrufKfO0C4g==
Message-ID: <sashiko-outbox-268653@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 2/2] regulator: Add support for MediaTek MT6373 SPMI
 PMIC Regulators
Reply-To: sashiko-reviews@lists.linux.dev
To: "AngeloGioacchino Del Regno" <angelogioacchino.delregno@collabora.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214133710.2161662-3-angelogioacchino.delregno@collabora.com>
References: <20261214133710.2161662-1-angelogioacchino.delregno@collabora.com>
 <20261214133710.2161662-3-angelogioacchino.delregno@collabora.com>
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
Date: Mon, 14 Dec 2026 13:53:57 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] regulator: mt6373: OCP IRQ mapping fails probe with -EBUSY on
  mt8196-spmi
- [High] regulator: mt6373: wrong 16-bit regmap val_bits and 9-bit buck
  VOSEL mask
- [High] regulator: mt6373: stack OOB read and endian bug in
  mt6373_buck_unlock()
- [High] regulator: mt6373: mt6373_regulator_set_mode() breaks same-mode
  and errors
- [High] regulator: mt6373: NULL dereference from IS_ERR() on
  irq_find_host()
- [High] regulator: mt6373: premature enable_irq() in mt6373_set_ocp()
  before request
- [High] regulator: mt6373: overly wide BUCK VOSEL and LDO VOCAL/VOSEL
  bitmasks
- [Medium] regulator: mt6373: probe fails when optional OCP interrupt
  parent is absent
- [Medium] regulator: mt6373: vmch_eint ops write VMCH_ADDR twice
  instead of EINT
- [Medium] regulator: mt6373: unconditional OCP IRQ helper spawns 31
  dormant threads
- [Medium] regulator: mt6373: probe() mutates global static
  mt6373_regulators[]
--

commit f6faf7bdc04788755e960d6ef9c1543140bfbd6c
Author: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

regulator: Add support for MediaTek MT6373 SPMI PMIC Regulators

This commit adds a regulator driver and register definitions for the
MediaTek MT6373 SPMI PMIC, supporting 10 buck converters and 21 LDOs.

> diff --git a/drivers/regulator/mt6373-regulator.c b/drivers/regulator/mt6=
373-regulator.c
> new file mode 100644
> index 0000000000000..780c51f2f4f86
> --- /dev/null
> +++ b/drivers/regulator/mt6373-regulator.c

[ ... ]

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

[Severity: Medium]
Do mt6373_vmch_eint_enable() and mt6373_vmch_eint_disable() write
MT6373_PMIC_RG_LDO_VMCH_ADDR twice instead of toggling the EINT register?

MT6373_LDO_VT_OPS sets rdesc->enable_reg to MT6373_PMIC_RG_LDO_VMCH_ADDR,
so both calls target BIT(0) of 0x1c81 while never enabling or disabling
EINT in MT6373_PMIC_RG_LDO_VMCH_EINT_ADDR.

[ ... ]

> +static int mt6373_buck_unlock(struct regmap *map, bool unlock)
> +{
> +	u16 buf =3D unlock ? MT6373_BUCK_TOP_UNLOCK_KEY : 0;
> +
> +	return regmap_bulk_write(map, MT6373_BUCK_TOP_KEY_PROT_LO, &buf, 2);
> +}

[Severity: High]
Does regmap_bulk_write() read 2 bytes past the end of buf on the stack?

regmap_bulk_write() takes val_count in units of map->format.val_bytes.
With mt6373_regmap_config.val_bits set to 16, passing val_count =3D 2 reads
4 bytes from the 2-byte stack variable buf, leaking 2 stack bytes onto the
SPMI bus and overwriting registers 0x13fc..0x13fd.

Even after val_bits is fixed to 8, buf is a host-endian u16 rather than
__le16 initialized with cpu_to_le16(), which swaps the unlock key bytes on
big-endian hosts.

[ ... ]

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

[Severity: High]
What happens when mt6373_regulator_set_mode() is called with the mode the
regulator is already in?

There is no early return when prev_mode =3D=3D mode.  During boot,
set_machine_constraints() invokes ops->set_mode() without checking
ops->get_mode(); if regulator-initial-mode matches the current hardware
IDLE or FAST mode, the second switch clears the mode bit just set and
reverts the regulator to REGULATOR_MODE_NORMAL.

The trailing return 0 also discards any SPMI write error stored in ret
from clearing the previous mode bit.

> +static int mt6373_set_ocp(struct regulator_dev *rdev, int lim, int sever=
ity, bool enable)
> +{
> +	struct mt6373_regulator_info *info =3D rdev_get_drvdata(rdev);
> +
> +	/* MT6373 supports only enabling protection and does not support limits=
 */
> +	if (lim || severity !=3D REGULATOR_SEVERITY_PROT || !enable)
> +		return -EOPNOTSUPP;
> +
> +	/* If there is no OCP interrupt, there's nothing to set */
> +	if (info->virq <=3D 0)
> +		return -EINVAL;
> +
> +	/* Enable IRQ so that the OCP event can be propagated */
> +	enable_irq(info->virq);
> +
> +	return 0;
> +}

[Severity: High]
Is enable_irq(info->virq) called here before devm_regulator_irq_helper()
has requested the interrupt?

In mt6373_regulator_probe(), devm_regulator_register() runs before
devm_regulator_irq_helper(), and synchronously calls
set_machine_constraints() -> mt6373_set_ocp() when DT enables over-current
protection.  Calling enable_irq() on an unactivated IRQ triggers
WARN_ON_ONCE(!irqd_is_activated(d)) in __irq_startup() and unmasks the
line; the subsequent request_threaded_irq() with IRQF_NO_AUTOEN then
resets desc->depth to 1 without masking it, so disable_irq_nosync() in
regulator_notifier_isr() skips irq_disable() and can cause a level-high
IRQ storm.

Because mt6373_set_ocp() does not track whether the IRQ was already
enabled, repeated set_machine_constraints() calls can also trigger an
unbalanced enable_irq() warning.  Recording a requested flag here and
registering the IRQ helper after devm_regulator_register() only when
requested avoids both issues.

[ ... ]

> +/* The array is indexed by id(MT6373_ID_XXX) */
> +static struct mt6373_regulator_info mt6373_regulators[] =3D {

[Severity: Medium]
Can probing more than one MT6373 instance race on and corrupt the global
mt6373_regulators[] array?

mt6373_regulator_driver sets PROBE_PREFER_ASYNCHRONOUS, and
mt6373_regulator_probe() mutates VBUCK4's uV_step and n_voltages,
info->virq, and info->irq_desc.data directly in this static array without
locking.  Because mt6373_irq_remove() is registered with &info->virq,
tearing down one instance can call irq_dispose_mapping() on another active
instance's virq.  Making the table const and duplicating it per device
with devm_kmemdup() would avoid sharing mutable state.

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
Should val_bits be 8 instead of 16 for this byte-addressed SPMI register
map?

The registers in mt6373-regulator.h are 8-bit registers at consecutive
1-byte offsets, matching drivers/regulator/mt6363-regulator.c which sets
val_bits =3D 8.  With val_bits =3D 16, every single-register transfer spans
reg and reg + 1: for example, disabling VBUCK0..VBUCK7 writes 2 bytes at
0x212..0x213, overwriting MT6373_PMIC_RG_BUCK1_EN_ADDR with 0x00 and
turning off VBUCK8 and VBUCK9.

[ ... ]

> +	interrupt_parent =3D of_irq_find_parent(dev->of_node);
> +	if (!interrupt_parent)
> +		return -EINVAL;

[Severity: Medium]
Should missing OCP interrupts fail probe here instead of leaving OCP
disabled?

Documentation/devicetree/bindings/regulator/mediatek,mt6373-regulator.yaml
documents OCP interrupts as optional and does not require
interrupt-parent, and mt6373_set_ocp() already checks for info->virq <=3D 0.
Aborting probe with -EINVAL here (and when irq_create_fwspec_mapping()
returns 0) breaks valid Device Trees that omit optional OCP interrupts.

> +	domain =3D irq_find_host(interrupt_parent);
> +	of_node_put(interrupt_parent);
> +	if (IS_ERR(domain))
> +		return PTR_ERR(domain);
> +
> +	fwspec.fwnode =3D domain->fwnode;

[Severity: High]
Can domain->fwnode cause a NULL pointer dereference when irq_find_host()
fails?

irq_find_host() returns NULL rather than ERR_PTR() when no matching domain
is registered yet, so IS_ERR(domain) is false.  Because the driver sets
PROBE_PREFER_ASYNCHRONOUS, this can crash during boot before the parent
SPMI interrupt controller registers its domain instead of returning
-EPROBE_DEFER.

[ ... ]

> +		fwspec.param[1] =3D info->hwirq;
> +		info->virq =3D irq_create_fwspec_mapping(&fwspec);
> +		if (!info->virq)
> +			return dev_err_probe(dev, -EINVAL,
> +					     "Failed to map IRQ%d\n", info->hwirq);
> +
> +		ret =3D devm_add_action_or_reset(dev, mt6373_irq_remove, &info->virq);
> +		if (ret)
> +			return ret;

[Severity: High]
Does mapping per-regulator OCP interrupts directly against the SPMI
controller domain fail probe with -EBUSY on MT8196/MT6991?

On mediatek,mt8196-spmi, mtk_spmi_rcs_irq_translate() ignores intspec[1]
and maps all interrupts for a USID to a single hwirq:

drivers/spmi/spmi-mtk-pmif.c:mtk_spmi_rcs_irq_translate() {
    ...
	*out_hwirq =3D intspec[0];
	*out_type =3D intspec[2] & IRQ_TYPE_SENSE_MASK;
    ...
}

Every iteration therefore resolves to the same virq, and
devm_regulator_irq_helper() requests it without IRQF_SHARED, failing on
vbuck1 with -EBUSY.  During the resulting LIFO devres unwind, vbuck1's
mt6373_irq_remove() calls irq_dispose_mapping() on that shared virq before
vbuck0's devm_regulator_irq_helper() frees its threaded IRQ handler.  Even
with IRQF_SHARED, regulator_irq_map_event_simple cannot tell which of the
31 regulators hit overcurrent without a dedicated PMIC IRQ chip/domain.

[ ... ]

> +		hrc =3D devm_regulator_irq_helper(&pdev->dev, &info->irq_desc,
> +						info->virq, IRQF_NO_AUTOEN,
> +						REGULATOR_ERROR_OVER_CURRENT,
> +						NULL, rdev_arr, 1);

[Severity: Medium]
Does calling devm_regulator_irq_helper() unconditionally in the probe loop
spawn up to 31 permanently dormant IRQ kthreads?

regulator_irq_helper() calls request_threaded_irq(), which creates a
dedicated kthread even with IRQF_NO_AUTOEN, while
ops->set_over_current_protection is only ever invoked from
set_machine_constraints() during registration.  Any rail without DT OCP
constraints keeps its IRQ mapping and kthread idle for the lifetime of the
system; requesting the helper only when OCP is enabled by constraints
avoids this overhead.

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

> +#define MT6373_PMIC_RG_VRF09_AIF_VOSEL_ADDR	0x1f59
> +#define MT6373_PMIC_RG_LDO_VT_VOCALSEL_MASK	GENMASK(7, 0)

[Severity: High]
Are MT6373_PMIC_RG_BUCK_VOSEL_MASK and MT6373_PMIC_RG_LDO_VT_VOCALSEL_MASK
wider than their hardware fields?

The buck VOSEL registers (0x21c..0x225) are 8-bit registers with 192
voltages (selectors 0..191), so GENMASK(8, 0) exceeds the register width;
combined with val_bits =3D 16, bit 8 spills into bit 0 of the adjacent
buck's VOSEL register, corrupting its voltage on writes and returning
-EINVAL on reads when the next buck has an odd selector.

Similarly, the pickable-range LDO VOCAL and VOSEL fields only use 4-bit
selectors (0..10 and 0..15, matching MT6363's GENMASK(3, 0)); using
GENMASK(7, 0) causes regulator_get_voltage_sel_pickable_regmap() to fail
with -EINVAL if bits [7:4] are non-zero and clears those upper bits on
writes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214133710.2161=
662-1-angelogioacchino.delregno@collabora.com?part=3D2
