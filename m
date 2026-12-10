Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905051;
	b=MH450t/0i7UE23FkvnDa8JS3T9/UmEE/ja2HDf+mayLEnjC5bhYztIJpLTwkYBD4xe7f
	 bHNxDTht0KXnyo+GQZiakX5c3PrKaBlTTihM28le1ixQkDtdsefRRkna/2plaSNoY6e76
	 wT0+KT/UZ/ETKsRmAnw0k1Y3Pg/HkhTTiYEoCQPotb1+IMe/pRYl2zMriDHwWTDoVimKk
	 WGns4tFmgU8qeTxktRvjeoju7DGQMDrU2cE+mlGyMLCopJowvokj/4zcEW1VlzDUxIZ/t
	 YoqUztOYowriez5hKKk86jEQ2dpYMMbnhTzTwwR60FwL357oN9VqwF1sS3OSGp25A1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905051;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=D10r0EEV2GZ+9ZN4Wy1ApJmh+x2ruHdOPKjtAtNwJIQ=;
	b=o7EIsyIQCm/f7TPTs2M+ZzTiY+RtqTvMzJ7TqbC0dDFOlySwQy3oyfyTX2XRwf2mPgXB
	 x/190mk4GNkj/s8nMufbeVxeNUfNYvkmoK7ypEXYtTHMlsXAPwp4cq5aP9Px3Ga2AGijD
	 jHUmFaqky9+7J2zZ3m26+0mQmtw45mWeeSLVWMQBRmiBFyj/RPCPXtwwlFN/YnowdFVLa
	 WsqCjcq1M3isDuhuAvZfHvLBplT4ZjHfesiz9RoiwIHOhvneezduMHCwjZP2CL2/z0gX0
	 rOg+vD5QNxaUYGRwb7h2i4zcKYocGRXYOuoJb+k9cqyZOWz9CYn1Rn3iwlIQEevEJLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIV5eiIg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6996D606A32D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 12:17:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIV5eiIg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0EF41F00936;
	Thu, 10 Dec 2026 12:17:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905051;
	bh=D10r0EEV2GZ+9ZN4Wy1ApJmh+x2ruHdOPKjtAtNwJIQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cIV5eiIgMi+ziBDFVQFzhE4G96iE0o9k0K05rqAounyRL+H2+2aNAH+R7H5LnOUju
	 IL5aco1/2nFfZU2ex2IZhqz+xUU+TZ7VhbJPXOtublklMEl31WAqcbHfLcd+9uAP5l
	 vR79iuXz8qIgCJknWvqCYRz/bKVLmjS/prsqkOGSlvtMV8N0WBNP2J0dkKRVqasVo2
	 OOlEs7OFmSMHs0bqdO/BmXW/lcCvUbjC8V+zVXG7gnstKT9wb1Fn657WsGNZL/hc9l
	 dmo1O+e9LPr9+oXpmeJDSItkKoJ/WZoE0LnNpuUqfdj2CSA/QGGZ35MYxEcvw8qRRM
	 pB8ZWeAc4ZPAg==
Message-ID: <sashiko-outbox-261011@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] irqchip: Add support for the MediaTek VDisp
 Interrupt Crossbar
Reply-To: sashiko-reviews@lists.linux.dev
To: "AngeloGioacchino Del Regno" <angelogioacchino.delregno@collabora.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210115750.120555-3-angelogioacchino.delregno@collabora.com>
References: <20261210115750.120555-1-angelogioacchino.delregno@collabora.com>
 <20261210115750.120555-3-angelogioacchino.delregno@collabora.com>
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
Date: Thu, 10 Dec 2026 12:17:30 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] irqchip/mtk-vdisp: missing parent GICv3 flags on
  mtk_vdisp_irqchip
- [High] irqchip/mtk-vdisp: runtime PM enabled with zero usage count in
  probe
- [High] irqchip/mtk-vdisp: syscore callbacks access MMIO while PM
  domain is off
- [High] irqchip/mtk-vdisp: syscore suspend/resume runs while VDISP
  power domain is off
- [Medium] irqchip/mtk-vdisp: global mtk_vdisp and static syscore cause
  UAF and list corruption
- [Medium] irqchip: irq_mtk_vdisp_probe_common() publishes domain too
  early
- [Low] irqchip/mtk-vdisp: irq_mtk_vdisp_remove() leaves hardware
  crossbar enabled
- [Low] irqchip/mtk-vdisp: irq_mtk_vdisp_domain_alloc() mixes
  scoped_guard() and goto
- [Low] irqchip/mtk-vdisp: register offset multiplies index by
  SLOTS_PER_REG
- [Low] irqchip/mtk-vdisp: irq_mtk_vdisp_resume() skips clearing unused
  registers
--

commit 56cda85de1013fda7770dd0e02eed04187bb5218
Author: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

irqchip: Add support for the MediaTek VDisp Interrupt Crossbar

This commit adds a new irqchip driver for the MediaTek VDisp interrupt
crossbar on MT8196, routing multimedia subsystem interrupts to GIC SPI
lines.

> diff --git a/drivers/irqchip/irq-mtk-vdisp.c b/drivers/irqchip/irq-mtk-vd=
isp.c
> new file mode 100644
> index 0000000000000..7d885a1e3ce17
> --- /dev/null
> +++ b/drivers/irqchip/irq-mtk-vdisp.c
> @@ -0,0 +1,402 @@

[ ... ]

> +static struct irq_mtk_vdisp {
> +	struct device *dev;
> +	void __iomem *base;
> +	struct irq_domain *domain;
> +	raw_spinlock_t lock;
> +	const struct irq_mtk_vdisp_pdata *hwdata;
> +
> +	size_t num_slots;
> +	struct irq_mtk_vdisp_slot slots[] __counted_by(num_slots);
> +} *mtk_vdisp;

[Severity: Medium]
Can storing per-device state in the global mtk_vdisp pointer and a single
static irq_mtk_vdisp_syscore corrupt syscore_list or cause a use-after-free
if more than one instance probes?

In irq_mtk_vdisp_probe_common(), mtk_vdisp is overwritten before fallible
steps such as devm_platform_ioremap_resource().  If a second probe fails
after devm_kzalloc(), devres frees the new allocation while mtk_vdisp still
points to it, causing a use-after-free in the first instance's syscore ops.

If a second probe succeeds, register_syscore() adds the already-linked
irq_mtk_vdisp_syscore node to syscore_list again and corrupts the list.
Embedding struct syscore in struct irq_mtk_vdisp and passing vdisp via
syscore.data avoids both globals.

[ ... ]

> +static void irq_mtk_vdisp_program_hw_slot(struct irq_mtk_vdisp *vdisp,
> +					  int irq_slot, u32 src_id)
> +{
> +	unsigned int bit =3D (irq_slot % SLOTS_PER_REG) * BITS_PER_SLOT;
> +	unsigned int reg =3D irq_slot / SLOTS_PER_REG;
> +	unsigned int offset =3D reg * SLOTS_PER_REG;

[Severity: Low]
Should this multiply reg by sizeof(u32) instead of SLOTS_PER_REG?

SLOTS_PER_REG is the slot count per register and only happens to match the
4-byte MMIO stride on MT8196.  The same stride calculation appears in
irq_mtk_vdisp_resume() and irq_mtk_vdisp_probe_common(), and would break on
a variant with a different slot width.

[ ... ]

> +static struct irq_chip mtk_vdisp_irqchip =3D {
> +	.name		=3D "mediatek-vdisp",
> +	.irq_startup	=3D irq_chip_startup_parent,
> +	.irq_mask	=3D irq_chip_mask_parent,
> +	.irq_unmask	=3D irq_chip_unmask_parent,
> +	.irq_eoi	=3D irq_chip_eoi_parent,
> +	.irq_retrigger	=3D irq_chip_retrigger_hierarchy,
> +	.irq_set_type	=3D irq_chip_set_type_parent,
> +	.irq_set_affinity =3D IS_ENABLED(CONFIG_SMP) ? irq_chip_set_affinity_pa=
rent : NULL,
> +};

[Severity: High]
Does mtk_vdisp_irqchip need IRQCHIP_SET_TYPE_MASKED, IRQCHIP_MASK_ON_SUSPEN=
D,
and IRQCHIP_SKIP_SET_WAKE in .flags?

Genirq checks irq_chip flags only on the top-level chip and does not inherit
them from the parent GICv3 chip.  Without IRQCHIP_SET_TYPE_MASKED,
__irq_set_trigger() calls gic_configure_irq() to reprogram GICD_ICFGR while
the SPI is still enabled.

Without IRQCHIP_MASK_ON_SUSPEND, suspend_device_irq() skips masking the SPI
in hardware during suspend, so interrupts can fire prematurely once
irq_mtk_vdisp_resume() re-enables REG_VDISP_AO_INT_EN.  Without
IRQCHIP_SKIP_SET_WAKE, set_irq_wake_real() fails with -ENXIO.

[ ... ]

> +	scoped_guard(raw_spinlock, &vdisp->lock) {
> +		/* Find a free slot in the crossbar... */
> +		slot_idx =3D irq_mtk_vdisp_find_free_slot(vdisp);
> +		if (slot_idx < 0) {
> +			dev_err(dev, "All IRQ slots are full!\n");
> +			return slot_idx;
> +		}
> +
> +		/* ...set the crossbar registers to route the HW interrupt to GIC... */
> +		irq_mtk_vdisp_program_hw_slot(vdisp, slot_idx, (u32)hw_src_id);
> +
> +		/* ...and finally keep track of what gets allocated. */
> +		vdisp->slots[slot_idx].in_use =3D true;
> +		vdisp->slots[slot_idx].hw_src_id =3D hw_src_id;
> +	}

[ ... ]

> +	ret =3D irq_domain_set_hwirq_and_chip(domain, virq, hw_src_id,
> +					    &mtk_vdisp_irqchip, vdisp);
> +	if (ret)
> +		goto error;
> +
> +	ret =3D irq_domain_alloc_irqs_parent(domain, virq, nr_irqs, &parent_fws=
pec);
> +	if (ret)
> +		goto error;
> +
> +	return 0;
> +error:
> +	scoped_guard(raw_spinlock, &vdisp->lock) {
> +		vdisp->slots[slot_idx].in_use =3D false;
> +		irq_mtk_vdisp_program_hw_slot(vdisp, slot_idx, 0);
> +	}

[Severity: Low]
This isn't a runtime bug, but irq_mtk_vdisp_domain_alloc() mixes
scoped_guard() with goto-based error handling in the same function.  Using
raw_spin_lock()/raw_spin_unlock() consistently or avoiding the goto label
follows the cleanup.h guidelines.

[ ... ]

> +static int irq_mtk_vdisp_suspend(void *data)
> +{
> +	/* Disable the crossbar to allow power saving */
> +	writel(0, mtk_vdisp->base + REG_VDISP_AO_INT_EN);
> +
> +	return 0;
> +}

[Severity: High]
Can irq_mtk_vdisp_suspend() write REG_VDISP_AO_INT_EN after the VDISP power
domain has already been powered off?

In suspend_enter(), dpm_suspend_noirq() runs before syscore_suspend() and
calls genpd_suspend_noirq() -> genpd_sync_power_off() to power off attached
power domains.  Accessing the crossbar registers afterwards risks a bus
abort or SError.

[ ... ]

> +		if (anything_in_use)
> +			writel(val, mtk_vdisp->base +
> +			       REG_VDISP_AO_INT_SEL_G0 + (i * SLOTS_PER_REG));
> +	}

[Severity: Low]
Can skipping the writel() when anything_in_use is false leave stale
interrupt routing in unused selection registers?

During hibernation restore, create_image() invokes syscore_resume() after a
cold boot through the bootloader, which irq_mtk_vdisp_probe_common() notes
may program different interrupts.  Unconditionally writing val (which is 0
when no slot is in use) clears all selection registers, matching probe.

> +	/* Enable dispatching interrupts to the CPU */
> +	writel(VDISP_AO_CPU_INT_EN, mtk_vdisp->base + REG_VDISP_AO_INT_EN);
> +}

[Severity: High]
Does irq_mtk_vdisp_resume() run before the VDISP power domain is powered
back on, and get skipped altogether during suspend-to-idle?

In suspend_enter(), syscore_resume() runs before dpm_resume_noirq() powers
the genpd back on, so these writes can abort or be dropped.  On s2idle,
syscore callbacks are skipped while noirq suspend/resume still power-cycles
the genpd, leaving the crossbar unconfigured and disabled after resume.

Using NOIRQ_SYSTEM_SLEEP_PM_OPS in dev_pm_ops runs suspend before
genpd_sync_power_off(), runs resume after genpd_sync_power_on(), and covers
both suspend-to-RAM and s2idle.

[ ... ]

> +static void irq_mtk_vdisp_remove(void *data)
> +{
> +	struct irq_mtk_vdisp *vdisp =3D data;
> +
> +	unregister_syscore(&irq_mtk_vdisp_syscore);
> +	irq_domain_remove(vdisp->domain);
> +}

[Severity: Low]
Should irq_mtk_vdisp_remove() clear REG_VDISP_AO_INT_EN?

irq_mtk_vdisp_probe_common() enables VDISP_AO_CPU_INT_EN, so removing the
device leaves hardware interrupt dispatching active after the IRQ domain is
removed and the registers are unmapped.

[ ... ]

> +	/* Make sure the crossbar registers are accessible */
> +	ret =3D devm_pm_runtime_set_active_enabled(dev);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Cannot enable Runtime PM\n");

[Severity: High]
Does calling devm_pm_runtime_set_active_enabled() without acquiring a
runtime PM reference allow the VDISP power domain to power off right after
probe?

devm_pm_runtime_set_active_enabled() only marks the software status active
without resuming a suspended parent or incrementing usage_count.  Once probe
returns, __driver_probe_device() calls pm_request_idle(), which transitions
to genpd_runtime_suspend() -> genpd_power_off().

Because the driver defines no runtime PM callbacks and never acquires a
runtime PM reference, crossbar state is lost and later MMIO accesses in
irq_mtk_vdisp_program_hw_slot() run against an unpowered block, risking a
bus abort.

Using devm_pm_runtime_enable() with pm_runtime_resume_and_get() (and a
matching put on remove), or wrapping MMIO access with runtime PM callbacks,
keeps the crossbar powered while in use.

[ ... ]

> +	vdisp->domain =3D irq_domain_create_hierarchy(domain, 0, 0, dev_fwnode(=
dev),
> +						    &irq_mtk_vdisp_domain_ops, vdisp);
> +	if (!vdisp->domain)
> +		return dev_err_probe(dev, -ENOMEM, "Could not create domain hierarchy\=
n");
> +
> +	register_syscore(&irq_mtk_vdisp_syscore);
> +
> +	ret =3D devm_add_action_or_reset(dev, irq_mtk_vdisp_remove, vdisp);
> +	if (ret)
> +		return ret;
> +
> +	/* All done - start the crossbar now! */
> +	writel(VDISP_AO_CPU_INT_EN, vdisp->base + REG_VDISP_AO_INT_EN);

[Severity: Medium]
Can publishing vdisp->domain before devm_add_action_or_reset() and before
enabling REG_VDISP_AO_INT_EN lead to dropped interrupts or a use-after-free?

irq_domain_create_hierarchy() publishes the domain on irq_domain_list before
register_syscore() and the fallible devm_add_action_or_reset().  A consumer
mapping an IRQ in that window (e.g. with fw_devlink=3Doff) sees dropped
interrupts while REG_VDISP_AO_INT_EN is 0, and a failure frees the domain:

CPU0                              CPU1
irq_mtk_vdisp_probe_common()
  irq_domain_create_hierarchy()
    __irq_domain_publish()
                                  of_irq_get()
                                    irq_create_of_mapping()
                                      irq_mtk_vdisp_domain_alloc()
  devm_add_action_or_reset() -> -ENOMEM
    irq_mtk_vdisp_remove()
      irq_domain_remove()  <-- WARN_ON(!radix_tree_empty) & kfree(domain)
  devres_release_all()  <-- frees vdisp
                                  irq_dispose_mapping()
                                    <-- use-after-free of domain and vdisp

Enabling VDISP_AO_CPU_INT_EN and registering syscore before creating the
domain with devm_irq_domain_instantiate() as the final step closes this
window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210115750.1205=
55-1-angelogioacchino.delregno@collabora.com?part=3D2
