Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663321;
	b=lCeWAp7QqFuVC/xA6zmGw5ZgffP2m09A0Jqud1SNfdC6HGVJ0Tc7AaH/mgiAxeZZgCF4
	 BCb6BLqejsfHGEnQryerB0FIgWw3PgST91oH6GAxD7t09hahgaOIUfyeEAjMm4dOK4sYQ
	 9E96xpn93dixziOxWZBMAWug1Sl1d1LRVS3Iy3I9Y7FRsnPx2moxeZWzq5yJ+BooSr08/
	 thL70Q5P/lBii6f1pFW2N1Me28DUj/ZE6bgKAyKvP4I18abcdr/ceyFwY+AUnjBf8FnC2
	 /8FMttnanjw10QGl578AQiTk2b6QvN+P+LR4NVh8MhLNrJrzodYlj9IfBDRks8KydDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663321;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=/jt4cEkg6j648isq7tAA8NJjF6qrhj4BEFx0lHhXj5A=;
	b=vMak3O54IWHncWGX023c5+Awmx65FxCxLDsL6pc2IpKdlcJ0Ga2TrsmgwwBKN2c8Ms1X
	 /N8lIgASsQQVuQqXFuIvIsvX8+98uHHNdvrsQNN0vy50IHZosvS4lEWvKaNOJ8+cMGhc5
	 8rh1CEoaIpv+5K+lpZWeczFhUQYVj3CCfd9x40FzDP3mQqghDWcSLM55GEdYGQ5MEapdn
	 z5mS31ThivyRw9g5QMBpptd4WNseZyq5j2eou2O2kylruGEVZyiCV5SxHdBDNZ9PDuVyj
	 2/iH7D7Lk35RALo7UvNhx2y97h7GOmvpCysG3VZ0cOQrgbwsIsyKy3f0RoCf/l6FSuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fta8IyPI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B8A1606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 17:08:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fta8IyPI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C647B1F00936;
	Mon,  7 Dec 2026 17:08:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663321;
	bh=/jt4cEkg6j648isq7tAA8NJjF6qrhj4BEFx0lHhXj5A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fta8IyPItuyOeq3cCP/jjW+KaMnn7mk9f//R3amJzbOjCASii8IY0rrspLujS2QQa
	 eidF1IuEHI8fN/SyPr1vTabbyBP5JN5Y+dh8mGnqgZz41cnFdpi4BFoHSec6RbLg1D
	 F/ruQz6+5tHxAdI2hXOQiIC9E31bFMVlDQKy3Go5es/ycXqYoJEwuG6NMnJM8iPXo3
	 yPwDucFRvuGjFrMcv3HtjT0IIZTSvHyGwtXbUPSGn4U8pvJ7I/6UwbTQ0deR05PdXs
	 EF+fn9La/CJNZihXHXPeKVhLAK7TImogFT26awmyaPGHa+M97YytikCgCzTKKUMoah
	 wbdnZf+gY+SqA==
Message-ID: <sashiko-outbox-254549@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/5] irqchip: irq-eyeq5-msi: add EyeQ5 PCIe MSI
 controller driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gregory CLEMENT" <gregory.clement@bootlin.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-eyeq5_msi-v7-2-aee08bc49c87@bootlin.com>
References: <20261207-eyeq5_msi-v7-0-aee08bc49c87@bootlin.com>
 <20261207-eyeq5_msi-v7-2-aee08bc49c87@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:08:40 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] irqchip/eyeq5-msi: lost MSI on SMP disable_irq() race without
  resend
- [High] irqchip/eyeq5-msi: SMP parent IRQ storm after free_irq() clears
  unlazy
- [Medium] irqchip: eyeq_msi_pre_redirect() leaves status unacked when
  disabled
--

commit f2be7f36445110b7c719e5dcc503c2202a4ad0be
Author: Gregory CLEMENT <gregory.clement@bootlin.com>

irqchip: irq-eyeq5-msi: add EyeQ5 PCIe MSI controller driver

This commit adds an MSI interrupt controller driver for Mobileye EyeQ5
PCIe ports, supporting up to 4 MSI vectors in both root complex and
endpoint modes chained to a parent GIC interrupt.

> diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
> index 90daedb7554ae..5d5a2e31d5eab 100644
> --- a/drivers/irqchip/Kconfig
> +++ b/drivers/irqchip/Kconfig
> @@ -827,6 +827,11 @@ config APPLE_AIC
>  	  Support for the Apple Interrupt Controller found on Apple Silicon SoC=
s,
>  	  such as the M1.
> =20
> +config EYEQ5_MSI
> +	bool
> +	select IRQ_DOMAIN
> +	select IRQ_MSI_LIB
> +

[Severity: High]
As reported by Thomas Gleixner on v4 [1], can this permanently lose
edge-triggered MSIs on SMP when disable_irq() races with interrupt
dispatch?

On SMP, eyeq_msi_pre_redirect() clears the write-one-to-clear status bit
in GCSR_IRQSTATUS while desc->lock is held inside
demux_redirect_remote().  desc->lock is then released before
handle_edge_irq() acquires it on the target CPU:

CPU0 (parent IRQ)                     CPU1
eyeq_msi_isr()
  generic_handle_demux_domain_irq()
    demux_redirect_remote()
      lock(&desc->lock)
      eyeq_msi_pre_redirect()
        __eyeq_msi_ack_irq()          /* clears GCSR_IRQSTATUS */
      irq_work_queue_on(..., CPU1)
      unlock(&desc->lock)
                                      disable_irq_nosync()
                                        sets IRQD_IRQ_DISABLED
                                        masks GCSR_IRQMASK
                                      irq_redirect_work()
                                        handle_edge_irq()
                                          sets IRQS_PENDING, returns
                                      enable_irq()
                                        unmasks GCSR_IRQMASK
                                        check_irq_resend()  <-- MSI lost

Because eyeq_msi_irq_chip provides no irq_retrigger callback and neither
EYEQ5_MSI nor EYEQ selects HARDIRQS_SW_RESEND, irq_sw_resend() is
compiled out and check_irq_resend() drops IRQS_PENDING without replaying
the interrupt.  Selecting HARDIRQS_SW_RESEND (or implementing
irq_retrigger) would prevent stalled PCIe DMA completions and endpoint
doorbells.

> diff --git a/drivers/irqchip/irq-eyeq5-msi.c b/drivers/irqchip/irq-eyeq5-=
msi.c
> new file mode 100644
> index 0000000000000..6d9c824524402
> --- /dev/null
> +++ b/drivers/irqchip/irq-eyeq5-msi.c

[ ... ]

> +#ifdef CONFIG_SMP
> +/*
> + * The status is acked in eyeq_msi_pre_redirect() before a deferred flow
> + * handler runs, so the flow-handler ack is a no-op.
> + */
> +static void eyeq_msi_ack_irq(struct irq_data *data) { }
> +
> +/*
> + * Runs with desc->lock held on every dispatch, before the flow handler =
may
> + * be deferred to another CPU. Ack the status so the level parent deasse=
rts.
> + * A disabled vector is already masked by IRQ_DISABLE_UNLAZY; keep its s=
tatus
> + * latched so unmask retriggers it.
> + */
> +static void eyeq_msi_pre_redirect(struct irq_data *data)
> +{
> +	struct eyeq_msi *msi =3D irq_data_get_irq_chip_data(data);
> +
> +	if (irqd_irq_disabled(data))
> +		return;
> +
> +	__eyeq_msi_ack_irq(msi, data->hwirq);
> +}

[Severity: Medium]
Can skipping __eyeq_msi_ack_irq() in eyeq_msi_pre_redirect() when
irqd_irq_disabled(data) is true deliver a single MSI twice on SMP?

demux_redirect_remote() does not check irqd_irq_disabled(), so it still
queues desc->redirect.work onto the target CPU even when
eyeq_msi_pre_redirect() leaves GCSR_IRQSTATUS latched.  Because
eyeq_msi_ack_irq() is a no-op under CONFIG_SMP, a concurrent enable_irq()
before the redirected work runs causes both the queued work and the
re-asserted level parent interrupt to deliver the same MSI:

CPU0 (parent IRQ)                     CPU1
eyeq_msi_isr()
  reads GCSR_IRQSTATUS & mask_cache
                                      disable_irq_nosync()
                                        sets IRQD_IRQ_DISABLED
                                        masks GCSR_IRQMASK
  demux_redirect_remote()
    lock(&desc->lock)
    eyeq_msi_pre_redirect()
      irqd_irq_disabled() -> returns  /* GCSR_IRQSTATUS stays set */
    irq_work_queue_on(..., CPU1)
    unlock(&desc->lock)
                                      enable_irq()
                                        clears IRQD_IRQ_DISABLED
                                        unmasks GCSR_IRQMASK
                                      irq_redirect_work()
                                        handle_edge_irq()
                                          eyeq_msi_ack_irq() /* no-op */
                                          handle_irq_event() /* 1st */
eyeq_msi_isr()  /* re-asserted */
  demux_redirect_remote()
    eyeq_msi_pre_redirect()           /* acks GCSR_IRQSTATUS */
    irq_work_queue_on(..., CPU1)
                                      irq_redirect_work()
                                        handle_irq_event()  <-- 2nd delivery

Separately, the comment in eyeq_msi_domain_alloc() ("Mask on the first
disabled edge; the state-aware ack keeps it latched.") describes lazy
masking rather than IRQ_DISABLE_UNLAZY and contradicts the comment above
eyeq_msi_pre_redirect().

[ ... ]

> +	/* Mask on the first disabled edge; the state-aware ack keeps it latche=
d. */
> +	irq_set_status_flags(virq, IRQ_DISABLE_UNLAZY);

[Severity: High]
Can a free_irq() and request_irq() cycle on an allocated MSI vector
cause a level-triggered parent IRQ storm or deadlock on SMP?

__free_irq() unconditionally calls irq_settings_clr_disable_unlazy(desc)
when the last action is removed, and a later request_irq() on the same
virq does not re-run eyeq_msi_domain_alloc().  Since neither
eyeq_msi_irq_chip nor eyeq_msi_init_dev_msi_info() provides an
irq_disable callback, subsequent disable_irq() or disable_irq_nosync()
falls back to lazy disable, leaving GCSR_IRQMASK and msi->mask_cache
unmasked.

If an MSI then arrives for that disabled vector while steered to a
remote CPU, eyeq_msi_pre_redirect() returns early on
irqd_irq_disabled(data) without masking or acking it.  eyeq_msi_isr()
then spins for EYEQ_MSI_MAX_DRAIN iterations and immediately re-enters
the level-triggered parent GIC interrupt until the target CPU runs
irq_redirect_work(), which deadlocks if the target CPU is waiting with
IRQs disabled on a lock held by the context preempted on the parent IRQ
CPU.

Setting eyeq_msi_irq_chip.irq_disable =3D eyeq_msi_mask_irq and wiring
info->chip->irq_disable =3D irq_chip_disable_parent in
eyeq_msi_init_dev_msi_info() would keep eager masking active across
free_irq()/request_irq() cycles.

[1] https://lore.kernel.org/r/87y0a9ox94.ffs@fw13

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-eyeq5_msi-=
v7-0-aee08bc49c87@bootlin.com?part=3D2
