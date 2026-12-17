Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551379;
	b=vF6cwEDzDlbjNw/x8uslwetk2rw3W6xNCqNseIER3PJ8Kfpw68EzZUqtqHvZyt7dV7uw
	 En2n/MA+kvwehWviVOB7ylbyGcBitKnWAy31Fwrh07194o84j9z29xJGCCx5GgMgZwluG
	 WsOXa5DTrFaHytVSFF+Yv2CT3tDEo9Jd18Xdx7mQrfeYIjMNvU3KHzviaAsyd8oYfjZ4w
	 0a+XmUM0A4r0Es1oUAx7x2XqOikiQxOLV18As/lkk+W9QeQVup9BsKaX92kFin+z90oK0
	 3kh6L50ww4rKmtKNzSA7fH2XDy4ZjQc/lVAHynBWnrdrR//JEPY/l/Ihi0I/kj1a45w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551379;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=knTxbOp+Jf7R7nAtoF0ulk0rA8eJqSBadtWWtVQYUi4=;
	b=wkoaDGws111mXMPsfEyXNoiv+Xin+I5T2gzYjwJ5S0J43dRpX8fVjPkhVQq5gfYYFCFS
	 zOxd/meHP61OWfignmKA6WBOiylJg8z5XFhaaS6PeBCIPqea33jEUbHaG1WHhP0pQV+XS
	 0v9UZz7hjio2JUrqp5YYKIAxd8ZoNXb6Jv+7cym/ooWMKCUve2tPvc3OkIACAAMi4bL84
	 HisEuCkX2xwCr6Zqr48DOgKosF/364NJYVD9B0JzH1gbnQidssJ5GAQczhRfD9Mlic8RX
	 55HuVIlO9ewi228cIsOuD/fB++pBsaIpeHc7Sg1Zt2Knp+QnQGRCCbEBtVWfx/XxGnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KG+nXEKD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C3F1606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 23:49:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KG+nXEKD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 539611F000DA;
	Thu, 17 Dec 2026 23:49:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551379;
	bh=knTxbOp+Jf7R7nAtoF0ulk0rA8eJqSBadtWWtVQYUi4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KG+nXEKDGVewdWfwdzoz0rHtCw2t69ogj/l84/h11bpdt6d6rpWyCzxpSIrYdV/H7
	 +ontwN49zkU/DGjrs8DYI/4UoUxmwUfR69riw0c0Q3ohhKXtZc1xkBa7LVEFV3hlXj
	 wjN8ivrJota7v9ua3+eJF8I9oSE29qiSCcTDhgjTrnaAOVosJrxuVrujKNiawSf/oO
	 mnF8bPZYClLXdSUZKT/QEz32n1ilhn7QyYvJZf4EzJRAC5fbILzHsA6BFoIsGS8H5T
	 wu272wCFbk2HnuIkr1sFKODVyG+DkunRPsW8+0sRDbM2jnqm/cDtCC/N+Exp/4p4fo
	 TytdxaK8G/gwg==
Message-ID: <sashiko-outbox-276411@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] irqchip: Add MediaTek SMMU wrapper driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Mergnat" <amergnat@baylibre.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-mt8196-smmu-wrapper-v2-2-d96223b83c43@baylibre.com>
References: <20261217-mt8196-smmu-wrapper-v2-0-d96223b83c43@baylibre.com>
 <20261217-mt8196-smmu-wrapper-v2-2-d96223b83c43@baylibre.com>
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
Date: Thu, 17 Dec 2026 23:49:38 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] irqchip: mtk-smmu-wp: missing PM handling for MM_INFRA1 power
  domain
- [Medium] irqchip: mtk-smmu-wp: unmapped sources acked without masking
  in handler
- [Medium] irqchip: missing posted-write flush in
  mtk_smmu_wp_irq_unmask()
--

commit 4c3e8162b84fa2cb7792d06a635fc76fd2067633
Author: Alexandre Mergnat <amergnat@baylibre.com>

irqchip: Add MediaTek SMMU wrapper driver

This commit adds a chained interrupt controller driver for the MediaTek
MT8196 multimedia SMMUv3 interrupt wrapper.

> diff --git a/drivers/irqchip/irq-mtk-smmu-wp.c b/drivers/irqchip/irq-mtk-=
smmu-wp.c
> new file mode 100644
> index 0000000000000..3de2ba428c63b
> --- /dev/null
> +++ b/drivers/irqchip/irq-mtk-smmu-wp.c
> @@ -0,0 +1,175 @@

[ ... ]

> +static void mtk_smmu_wp_irq_mask(struct irq_data *d)
> +{
> +	struct mtk_smmu_wp *wp =3D irq_data_get_irq_chip_data(d);
> +	u32 val;
> +
> +	guard(raw_spinlock)(&wp->lock);
> +	val =3D readl_relaxed(wp->base + MTK_SMMU_WP_IRQ_DIS);
> +	writel_relaxed(val | BIT(d->hwirq), wp->base + MTK_SMMU_WP_IRQ_DIS);
> +}
> +
> +static void mtk_smmu_wp_irq_unmask(struct irq_data *d)
> +{
> +	struct mtk_smmu_wp *wp =3D irq_data_get_irq_chip_data(d);
> +	u32 val;
> +
> +	guard(raw_spinlock)(&wp->lock);
> +	val =3D readl_relaxed(wp->base + MTK_SMMU_WP_IRQ_DIS);
> +	writel_relaxed(val & ~BIT(d->hwirq), wp->base + MTK_SMMU_WP_IRQ_DIS);
> +}

[Severity: Medium]
Can the posted writel_relaxed() to MTK_SMMU_WP_IRQ_DIS in
mtk_smmu_wp_irq_unmask() drop an early SMMU interrupt?

wp->base is Device-nGnRE on arm64, so writes are posted relative to
smmu->base.  arm_smmu_setup_irqs() unmasks the wrapper IRQ and immediately
enables SMMU interrupts via arm_smmu_write_reg_sync(); if an interrupt
arrives before the posted unmask lands, IRQ_DIS drops it before latching.

mtk_smmu_wp_irq_mask() likewise leaves the mask write posted on mask-only
paths such as irq_shutdown().  Reading back MTK_SMMU_WP_IRQ_DIS with
readl() before unlocking wp->lock, matching mtk_smmu_wp_ack_source(),
would flush both writes.

[ ... ]

> +	pending =3D readl_relaxed(wp->base + MTK_SMMU_WP_IRQ_STA);
> +	for_each_set_bit(src, &pending, MTK_SMMU_WP_NR_IRQS) {
> +		if (generic_handle_domain_irq(wp->domain, src)) {
> +			/* Release an unused source, which would hold the line */
> +			mtk_smmu_wp_ack_source(wp, src);
> +			dev_warn_ratelimited(wp->dev, "unexpected source %u\n", src);
> +		}
> +	}

[Severity: Medium]
Should this fallback path also mask BIT(src) in MTK_SMMU_WP_IRQ_DIS before
acknowledging the unmapped source?

mtk_smmu_wp_ack_source() only clears currently latched occurrences.  If an
unmapped source is left unmasked in hardware (for instance after a power
domain reset, since sources default to unmasked), a recurring unused source
will keep re-latching and firing the parent GIC interrupt.

[ ... ]

> +IRQCHIP_PLATFORM_DRIVER_BEGIN(mtk_smmu_wp)
> +IRQCHIP_MATCH("mediatek,mt8196-mm-smmu-wp", mtk_smmu_wp_probe)
> +IRQCHIP_PLATFORM_DRIVER_END(mtk_smmu_wp)

[Severity: High]
Will wrapper state be lost across system suspend when the required
MT8196_POWER_DOMAIN_MM_INFRA1 power domain powers off?

MT8196_POWER_DOMAIN_MM_INFRA1 is a switchable genpd powered off during
suspend_noirq, and IRQCHIP_PLATFORM_DRIVER_END() registers no .pm ops to
restore the registers configured in mtk_smmu_wp_setup().

On resume, IRQ_DIS resets to 0 (unmasking all sources), reset-latched
sources remain uncleared, and IRQ_ACK_CNT loses
MTK_SMMU_WP_IRQ_ACK_CNT_MASK, so a single IRQ_ACK write no longer clears
all pending occurrences and can leave the parent GIC line stuck asserted.

In addition, because mtk_smmu_wp_probe() never enables runtime PM on the
device, pm_runtime_suspended() stays false and permanently prevents
MT8196_POWER_DOMAIN_MM_INFRA1 from powering down at runtime.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-mt8196-smm=
u-wrapper-v2-0-d96223b83c43@baylibre.com?part=3D2
