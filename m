Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437405;
	b=AqAIgtytwwFp6oL86zcvVpz3inEIQEHaaDQuQLkO+XQNwTTRi+DNEe5xX7rtygUfFtlV
	 j1AO2eXoQUqm5HrZ55vJW+DJF+Zxhg4MVOs4AihMZlb+FPOXZ4/GpSiQ08hVMutiP4Qhj
	 51sJsiCOBspVTxGdvfSZZ2+g30ohX8EiOGHaWeVJTW4UmT1PnFopkZ3ModHJrpFdLEI89
	 wSwJnooMaX5/KAi+V4x9++XlmZyoEM9BYb9jzRmkzwLr7VFxtV7ZryEDzsE/oDHkpfUZc
	 v3AEQHZ0bPJsyYd/ie3PVyw0W2PDLUtrCJeSvQk1vpsuBC1rvaYUvxZ34dz+eAkE0aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437405;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8qJjVRybGewAhS0ykDVy84ifZtRDM9UwrDqIAJa1bGY=;
	b=TTa4GKvZxzYR4yVAtZW/s0y2hVyl0OwA7C7ZE5e0YCK3vQbJIIeIKEcdZFkuMhIUtAwT
	 v0CFEioAlbW8+i4H48rZVmVyyFUcy7CkNGkT/DOKlONy7RpNNQQQFsDOJ9Y6k0+pqDXWg
	 HP7694V/KCmMsjPqhAbx3e6KA+ClN8/D3rHbzGj0iwfQ6WYwumgcRqzRMjnfeffUjxnmT
	 AtdfHqcAhO0mGEObg0mjvYTdhnFkK4f8QSSvUBrKHw4CUpdM28lVCx7kre7c87PY5cZJc
	 qZphWx8wcwbSXtR8wc/2dXuunUsrWjJ0xul4apNmRfMu8ohyXfrLdKHatSW4EzXvdrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLH92NE5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A6C2606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLH92NE5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DABB1F00936;
	Wed, 16 Dec 2026 16:10:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437405;
	bh=8qJjVRybGewAhS0ykDVy84ifZtRDM9UwrDqIAJa1bGY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CLH92NE5nhs+VyuniHfANZ/ws/bPZEtDxCq9WIvXEK2KN5oX1rOez1S4i4Z+hswyN
	 1ulDfccQRtmGvIEtPk6oCjU0+BTDAisnxBMCOiKf3oSs+MJPZsDp0QDscCkDPBIhdB
	 78x8xmgkRX2Wm4aZ78jS09UPr6qbv8fYNTEHJpCv6EIjIZ4KFBD0CBkVRA/2zjWYoI
	 QeO2zEKipWQatiBQrzgv4c03hP1Ju1EM4FGeMLBt9By3y1v38AJm3478FeIyLY23XN
	 mfugvw71Cg9j4WU0Psxk0VicP90GWSQEeKh6dLv2iJPhVdTELchFNm8yxUh7B04BXi
	 GPa4du8OBmo1Q==
Message-ID: <sashiko-outbox-273424@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 2/5] irqchip: irq-eyeq5-msi: add EyeQ5 PCIe MSI
 controller driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gregory CLEMENT" <gregory.clement@bootlin.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-eyeq5_msi-v8-2-16d09bfd72e9@bootlin.com>
References: <20261216-eyeq5_msi-v8-0-16d09bfd72e9@bootlin.com>
 <20261216-eyeq5_msi-v8-2-16d09bfd72e9@bootlin.com>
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
Date: Wed, 16 Dec 2026 16:10:03 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] irqchip/eyeq5-msi: eyeq_msi_isr() sets IRQ_HANDLED before
  masking pending
- [Medium] irqchip/eyeq5-msi: eyeq_msi_domain_free() races with parent
  eyeq_msi_isr()
- [Low] irqchip/eyeq5-msi: commit message falsely claims ack path holds
  msi->lock
- [Low] irqchip/eyeq5-msi: eyeq_msi_probe() leaves MSI_CTRL enabled on
  error
--

commit 221295c3b7f7e70548f0c1a9c7b8f97396add040
Author: Gregory CLEMENT <gregory.clement@bootlin.com>

irqchip: irq-eyeq5-msi: add EyeQ5 PCIe MSI controller driver

This commit adds the Mobileye EyeQ5 PCIe MSI interrupt controller driver,
supporting four edge-triggered vectors in either root-complex (PCI MSI)
or endpoint (platform MSI) mode behind a shared parent GIC interrupt.

> Vectors are edge triggered: the status is acknowledged before a redirect,
> IRQ disable is handled through the parent chip, and HARDIRQS_SW_RESEND
> replays a pending edge. The vector bitmap and acknowledge path are
> protected by the controller lock, which is also taken in the alloc and fr=
ee
> callbacks.

[Severity: Low]
Is the commit message accurate about what msi->lock protects?

__eyeq_msi_ack_irq() writes GCSR_IRQSTATUS without holding or asserting
msi->lock, and neither eyeq_msi_pre_redirect() nor eyeq_msi_ack_irq()
acquires it.  Instead, msi->lock protects the vector bitmap and the
mask/unmask path (mask_cache and GCSR_IRQMASK).

> diff --git a/drivers/irqchip/irq-eyeq5-msi.c b/drivers/irqchip/irq-eyeq5-=
msi.c
> new file mode 100644
> index 0000000000000..2728c517300ca
> --- /dev/null
> +++ b/drivers/irqchip/irq-eyeq5-msi.c

[ ... ]

> +static irqreturn_t eyeq_msi_isr(int irq, void *data)
> +{
> +	struct eyeq_msi *msi =3D data;
> +	void __iomem *status_reg =3D msi->gcsr_base + GCSR_IRQSTATUS;
> +	irqreturn_t ret =3D IRQ_NONE;
> +
> +	for (int i =3D 0; i < EYEQ_MSI_MAX_DRAIN; i++) {
> +		unsigned long mask, pending;
> +		unsigned int bit;
> +
> +		pending =3D FIELD_GET(GCSR_IRQSTATUS_MASK, readw(status_reg));
> +		if (!pending)
> +			break;
> +
> +		ret =3D IRQ_HANDLED;
> +
> +		/* Masked vectors stay latched; unmask re-asserts the parent IRQ. */
> +		mask =3D FIELD_GET(GCSR_IRQMASK_MASK, READ_ONCE(msi->mask_cache));
> +		pending &=3D mask;
> +		if (!pending)
> +			break;

[Severity: Medium]
Should ret =3D IRQ_HANDLED be moved below the mask_cache check?

Because masked vectors remain latched in GCSR_IRQSTATUS, a spurious or
non-MSI parent interrupt while any masked vector is latched will clear
pending on pending &=3D mask and break out without servicing anything, yet
still return IRQ_HANDLED.  That defeats genirq's spurious interrupt
detection if the level parent interrupt starts screaming.

[ ... ]

> +static void eyeq_msi_domain_free(struct irq_domain *domain, unsigned int=
 virq,
> +				 unsigned int nr_irqs)
> +{

[ ... ]

> +	{
> +		guard(raw_spinlock_irqsave)(&msi->lock);
> +
> +		found =3D test_and_clear_bit(hwirq, msi->used);
> +		if (found) {
> +			__eyeq_msi_mask_irq(msi, hwirq);
> +			__eyeq_msi_ack_irq(msi, hwirq);
> +		}
> +	}
> +
> +	if (!found)
> +		pr_warn("attempt to free unused hwirq %lu\n", (unsigned long)hwirq);
> +}

[Severity: Medium]
Can eyeq_msi_domain_free() race with an in-flight eyeq_msi_isr() on the
parent IRQ?

Tearing down a child virq only calls synchronize_irq() on the child, not
on msi->irq.  Once eyeq_msi_domain_free() returns, irq_domain_free_irqs()
immediately frees the parent struct irq_data via
__irq_domain_free_hierarchy() without an RCU grace period:

CPU0 (parent hardirq)             CPU1 (MSI teardown)
eyeq_msi_isr()
  readw(GCSR_IRQSTATUS)
  generic_handle_demux_domain_irq()
    __irq_resolve_mapping()
      data =3D rcu_dereference(
               revmap[hwirq])
                                  irq_domain_free_irqs()
                                    irq_domain_remove_irq()
                                    eyeq_msi_domain_free()
                                      /* masks hwirq, no sync */
                                    irq_domain_free_irq_data()
                                      kfree(data)
      irq_data_to_desc(data)  <-- use-after-free

In addition, if another device immediately reallocates the freed hwirq
bit, the stale pending snapshot in eyeq_msi_isr() can dispatch or ack the
new owner's vector.  Calling synchronize_irq(msi->irq) in
eyeq_msi_domain_free() after releasing msi->lock would drain any in-flight
parent handler before reuse or freeing.

[ ... ]

> +	eyeq_msi_program_hardware(msi, is_rc);
> +
> +	ret =3D eyeq_msi_create_domain(msi, node, is_rc);
> +	if (ret) {
> +		pr_err("failed to create IRQ domain: %d\n", ret);
> +		irq_dispose_mapping(msi->irq);
> +		return ret;
> +	}

[Severity: Low]
Does this error path leave MSI TLP snooping enabled in MSI_CTRL?

eyeq_msi_program_hardware() writes MSI_CTRL_EN_OVERRIDE before
eyeq_msi_create_domain() runs, so if domain creation fails the hardware
stays armed after probe unwinds.  Clearing MSI_CTRL on failure, or
programming MSI_BASE and MSI_CTRL only after eyeq_msi_create_domain()
succeeds, would leave the hardware disabled on error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-eyeq5_msi-=
v8-0-16d09bfd72e9@bootlin.com?part=3D2
