Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009654;
	b=a7DUYkkeYHo1DUdufjjibYaimxdmNtJm3ITOWuNLSXIng9T+byoDxm+ceqti4ZTRtYFD
	 KzV4MTvNjqXNn3IW1IWPYdiXQ4fydESb9w0NTleGA6SUi+igEm7pHCkXDsBAh5O5TrReN
	 Su5eHRCmsOgWG5hQT2id+igPC7gGIS3pz2vrKBqoW3ZaD1oJ9fiU+ncp8B8IgYu0AGADe
	 5MNrhwpK7r4v7zASOpjaL880yHw4++Q6Gj3XQtAFeGIWi3FvE7lN9AvK7xYqjk17w80pi
	 B7BAcR6KNGSl3mEMEGXk0+o2Bq0+e/imRJILIePC+SpPhvBDLmGKBuAFsz74z5a6nnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009654;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0OHK3ul7EukLeA2YAVYXDyNXS4GN8Ai0zSUVXuGUJWA=;
	b=HRabj4GNu2wsxnaZ5qEQeHSiYS+ZniWgg1sqDid0+7A0V1SYlmhU18nal2rtC1C4M7GZ
	 LoeLzJM0DuCIfdiolrGlFh8FQFq9+S/fFCyYfz5mnoEc6neHWLDRzLo3QmdGqIgGRFD43
	 RhSONKuUTjun+VJjkL+bNNw6nEC2kpqumVjwIH6xj6dlCs1VLVLM6KPiWKuuAxDb+oCmG
	 keLgTXyQuWmfpGe2SCgxoYL4yUkbCVQBvKRuYtdY7VNCZ/ekODDoS1oMxHkEVr26NGZQP
	 9TDx2cHrytQsfTQr26V7/rD4VRlTdO7tOutkb/GQEpvrYhKTzVqResDPiFcuvOyA1MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fnfcQlg4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1248606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 17:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fnfcQlg4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6211C1F01562;
	Fri, 11 Dec 2026 17:20:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009653;
	bh=0OHK3ul7EukLeA2YAVYXDyNXS4GN8Ai0zSUVXuGUJWA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fnfcQlg4VskFfpFGOH4jHlWdF/SkSCEcMdibvCPivjABUsdCgkj80AxiBSVCXeNJt
	 2wwqMd9xCRae/g6LCri1ugw0+EyMaSHU4J+1xnRGv8RmXmI8UHIZ/jvS8W4DRP0y4J
	 d5fDPEpzpg5xSALhYLcQhhNAurFel2+z3+VzSeHtPYWZE0ILjQn1iiZf3M1mPa+n26
	 sYRcPhYYslmbJZidfuf3hkoOS40JnU5OAzqZ7YMtpYH3tcBgAs6LpZSejnvQgY3DjJ
	 xclO4tdFk05A95icXqW/9yFyAeuG1UcSXKyxF148DGetPzTdqrYt/NzxfafHioRDZJ
	 43K+KVlTRtDbA==
Message-ID: <sashiko-outbox-264100@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] irqchip: introduce TC9564 SoC MSIGEN support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Elder" <elder@riscstar.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211165256.3050979-3-elder@riscstar.com>
References: <20261211165256.3050979-1-elder@riscstar.com>
 <20261211165256.3050979-3-elder@riscstar.com>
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
Date: Fri, 11 Dec 2026 17:20:53 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] irqchip: tc9564-msigen: missing irq_set_affinity for SMP demux
  redirection
- [High] irqchip: tc9564-msigen: dev_is_pf() check rejects normal PCI
  functions
- [Medium] irqchip: tc9564-msigen: Kconfig depends on promptless
  GENERIC_IRQ_CHIP
- [Medium] irqchip: tc9564-msigen: devm_kasprintf() uses wrong device,
  leaking name
- [Medium] irqchip: tc9564-msigen: missing IRQ_LEVEL flag for
  level-triggered IRQs
- [Medium] irqchip: tc9564: MSI mask latch not cleared in
  tc9564_msigen_irq_chip_init()
- [Low] irqchip: tc9564_msigen_irq_handler() ignores demux result and
  status width
- [Low] irqchip: missing PCI_POSSIBLE_ERROR() check in
  tc9564_msigen_irq_handler()
--

commit cf0dbbbbc28990977443a3c6511de4c66db014ac
Author: Daniel Thompson <daniel@riscstar.com>

irqchip: introduce TC9564 SoC MSIGEN support

This commit adds an irqchip platform driver for the MSIGEN interrupt
aggregator in the Toshiba TC9564 SoC, which aggregates internal wired
interrupts and signals them to the host as PCI MSIs.

> diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
> index 2ac43c21170e1..6f639ff37d680 100644
> --- a/drivers/irqchip/Kconfig
> +++ b/drivers/irqchip/Kconfig
> @@ -880,4 +880,15 @@ config IRQCHIP_XILINX_SMMU_CSR
>  	  ZynqMP-class platforms where a vendor CSR block mediates SMMU
>  	  interrupts.
> =20
> +# Selecting GENERIC_IRQ_CHIP for irq_generic_chip_ops leads to a recursi=
ve
> +# dependency, so we depend on it here instead.
> +config TC9564_MSIGEN
> +	tristate "Toshiba TC9564 MSI distributor"
> +	depends on GENERIC_IRQ_CHIP
> +	depends on PCI_MSI

[Severity: Medium]
Does depending on GENERIC_IRQ_CHIP make TC9564_MSIGEN unselectable when no
unrelated driver enables it?

GENERIC_IRQ_CHIP is a promptless internal symbol in kernel/irq/Kconfig meant
to be selected by irqchip drivers.  On configs where nothing else selects i=
t,
TC9564_MSIGEN stays hidden and TC9564_PCI's imply TC9564_MSIGEN becomes a
no-op.

Dropping imply TC9564_MSIGEN from TC9564_PCI and using select GENERIC_IRQ_C=
HIP
with default TC9564_PCI here breaks the Kconfig cycle while still enabling =
the
driver whenever TC9564_PCI is enabled.

[ ... ]

> diff --git a/drivers/irqchip/irq-tc9564-msigen.c b/drivers/irqchip/irq-tc=
9564-msigen.c
> new file mode 100644
> index 0000000000000..07ef7eccb4d4b
> --- /dev/null
> +++ b/drivers/irqchip/irq-tc9564-msigen.c

[ ... ]

> +static int tc9564_msigen_irq_chip_init(struct irq_chip_generic *gc)
> +{
> +	struct tc9564_msigen *msigen =3D gc->domain->host_data;
> +
> +	gc->reg_base =3D msigen->ioaddr;
> +	gc->chip_types[0].regs.mask =3D MSIGEN_MSI_OUT_EN_OFFSET;
> +	gc->chip_types[0].chip.irq_mask =3D irq_gc_mask_clr_bit;
> +	gc->chip_types[0].chip.irq_unmask =3D irq_gc_mask_set_bit;
> +#ifdef CONFIG_SMP
> +	gc->chip_types[0].chip.irq_pre_redirect =3D tc9564_irq_pre_redirect;
> +#endif

[Severity: High]
Should tc9564_msigen_irq_chip_init() also set
gc->chip_types[0].chip.irq_set_affinity =3D irq_chip_redirect_set_affinity
under CONFIG_SMP?

Without irq_set_affinity, __irq_can_set_affinity() returns false, leaving
effective_affinity empty and desc->redirect.target_cpu at 0.  On kernels wi=
th
CONFIG_GENERIC_IRQ_EFFECTIVE_AFF_MASK, demux_redirect_remote() then fails
cpumask_test_cpu() on every interrupt and bounces all child IRQs to CPU 0 v=
ia
irq_work_queue_on().

If CPU 0 is taken offline via CPU hotplug, migrate_one_irq() skips these IR=
Qs
because irq_set_affinity is NULL; the next interrupt masks the line in
tc9564_irq_pre_redirect(), triggers WARN_ON_ONCE(cpu_is_offline(cpu)) in
irq_work_queue_on(), and leaves the child IRQ permanently masked.

> +	/* Disable all interrupts */
> +	irq_reg_writel(gc, 0, MSIGEN_MSI_OUT_EN_OFFSET);
> +
> +	return 0;
> +}

[Severity: Medium]
Should tc9564_msigen_irq_chip_init() also clear any pre-existing latched MSI
mask via MSIGEN_MSI_MASK_CLR_OFFSET after disabling MSIGEN_MSI_OUT_EN_OFFSE=
T?

Because probe uses devm_reset_control_get_shared_deasserted(), MSIGEN is not
guaranteed to start from a hardware reset across kexec, kdump, or unbind and
rebind while another consumer holds the shared reset deasserted.  During
removal, irq_domain_remove() also calls domain->exit (freeing the MSI) befo=
re
irq_chip_exit clears MSIGEN_MSI_OUT_EN_OFFSET, allowing a late MSI to latch
the hardware mask.

If the mask latch is already set at probe time, MSIGEN will never emit an M=
SI
to invoke tc9564_msigen_irq_handler(), stalling all child interrupts.

[ ... ]

> +static irqreturn_t tc9564_msigen_irq_handler(int irq, void *dev_id)
> +{
> +	struct tc9564_msigen *msigen =3D dev_id;
> +	void __iomem *ioaddr =3D msigen->ioaddr;
> +	struct irq_domain *irq_domain;
> +	unsigned long status;
> +	unsigned long hwirq;
> +
> +	irq_domain =3D msigen->irq_domain;
> +
> +	status =3D readl(ioaddr + MSIGEN_INT_STS_OFFSET);

[Severity: Low]
Should this readl() check for a PCIe error response using
PCI_POSSIBLE_ERROR()?

If a PCIe link-down or surprise removal happens while an MSI is in flight,
readl() returns 0xffffffff.  Without checking a u32 readback with
PCI_POSSIBLE_ERROR() (rather than unsigned long status, which widens the
comparison on 64-bit), the handler spuriously dispatches all 25 child hwirqs
against an unreachable BAR and returns IRQ_HANDLED instead of IRQ_NONE.

> +	for_each_set_bit(hwirq, &status, MSIGEN_HWIRQ_COUNT)
> +		generic_handle_demux_domain_irq(irq_domain, hwirq);
> +
> +	/*
> +	 * Signal EOI to MSIGEN.  If any interrupts are still asserted
> +	 * then this will cause the MSI to be regenerated.  This needs
> +	 * to be done even if no bits were set in the INT_STS register.
> +	 */
> +	writel(MSI_MASK_VALUE, ioaddr + MSIGEN_MSI_MASK_CLR_OFFSET);
> +
> +	return status ? IRQ_HANDLED : IRQ_NONE;
> +}

[Severity: Low]
Can tc9564_msigen_irq_handler() return IRQ_HANDLED when no child interrupt
was actually dispatched?

status holds all 32 bits of MSIGEN_INT_STS_OFFSET while the loop only inspe=
cts
bits 0..MSIGEN_HWIRQ_COUNT-1 and discards the boolean return value of
generic_handle_demux_domain_irq().  If only an unmapped, reserved, or upper
status bit is set, returning IRQ_HANDLED bypasses note_interrupt() spurious
interrupt accounting so a stuck unhandled MSI line will not be disabled.

Tracking whether any generic_handle_demux_domain_irq() call returned true a=
nd
returning IRQ_HANDLED only then would fix this.

> +static int tc9564_msigen_irq_domain_init(struct irq_domain *irq_domain)
> +{
> +	struct tc9564_msigen *msigen =3D irq_domain->host_data;
> +	struct pci_dev *pdev =3D msigen->pdev;
> +	char *name;
> +	int ret;
> +
> +	name =3D devm_kasprintf(&pdev->dev, GFP_KERNEL, "msigen-%s", pci_name(p=
dev));

[Severity: Medium]
Does devm_kasprintf(&pdev->dev, ...) attach the name allocation to the
ancestor PCI device instead of the MSIGEN platform device?

msigen->pdev is bound to tc9564-pci and outlives the platform driver across
failed pci_alloc_irq_vectors()/request_irq() calls or platform driver unbind
and rebind, leaking the formatted string on &msigen->pdev->dev until the PCI
function itself is unbound.  Allocating on the platform device before
devm_irq_domain_instantiate() (so free_irq() runs before the buffer is free=
d)
avoids the leak.

[ ... ]

> +static struct pci_dev *tc9564_msigen_find_pci_dev(struct device *dev)
> +{
> +	struct device *ancestor;
> +
> +	for (ancestor =3D dev->parent; ancestor; ancestor =3D ancestor->parent)=
 {
> +		if (dev_is_pci(ancestor)) {
> +			/* We currently only support physical functions */
> +			if (!dev_is_pf(ancestor))
> +				return ERR_PTR(-EINVAL);
> +
> +			return to_pci_dev(ancestor);
> +		}
> +	}

[Severity: High]
Does !dev_is_pf(ancestor) reject normal physical PCI functions when SR-IOV =
is
not enabled?

dev_is_pf() tests to_pci_dev(d)->is_physfn, which is only set by sriov_init=
()
when CONFIG_PCI_IOV is enabled and SR-IOV initialization succeeds.  When
CONFIG_PCI_IOV is disabled or the function does not expose SR-IOV, both
is_physfn and is_virtfn are 0, so tc9564_msigen_probe() fails with -EINVAL.

Checking to_pci_dev(ancestor)->is_virtfn rejects virtual functions without
breaking physical functions.

> +static int tc9564_msigen_probe(struct platform_device *pdev)
> +{
> +	struct irq_domain_chip_generic_info dgc_info =3D {
> +		.name		=3D "tc9564-msigen",
> +		.handler	=3D handle_level_irq,
> +		.irqs_per_chip	=3D MSIGEN_HWIRQ_COUNT,
> +		.num_ct		=3D 1,
> +		.init		=3D tc9564_msigen_irq_chip_init,
> +		.exit		=3D tc9564_msigen_irq_chip_exit,
> +	};

[Severity: Medium]
Should dgc_info set .irq_flags_to_set =3D IRQ_LEVEL | IRQ_NOPROBE for these
level-triggered interrupts?

Because the DT binding specifies #interrupt-cells =3D <1>,
irq_domain_xlate_onetwocell() produces IRQ_TYPE_NONE, and this chip has no
irq_set_type callback.  Without IRQ_LEVEL in irq_flags_to_set,
irq_settings_is_level(desc) stays false, so check_irq_resend() software-res=
ends
re-enabled interrupts as if they were edge-triggered and /proc/interrupts
misreports them as Edge.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211165256.3050=
979-1-elder@riscstar.com?part=3D2
