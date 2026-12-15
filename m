Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337834;
	b=XI+/yKnp5WZ3IQD/HS0gtoy4q3DbnsJkCrN6mQ+575hZU0rvYe0WxjbZV4XWZFy97rSM
	 PfOINhAp6lOb3IIj9ero6ldQlHN2+/bDt4X3cVo/Z9yqujDkc5faBxaebTMyyi5i0e4Bj
	 ukpKVM8Gui2T4YWp6+HjAXR+GmYoqzcwqY0pp03rd2o1tNJ+6y4sM01K8Yw0eFg9drSoq
	 GCDnJN05T2UjMK7fIDcKhP7k8ba28u2LvErzhf/IEeNbz2vJb4NluIeKR7prY5JbEGMO4
	 cHRxi7qhvoq+g1m186tIXT6Zm+KQSa5/0rbz8KyXQ6+C53ypgIwr6JdmzROofPBQ/fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337834;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rryHJeKUrPbpaenS6ADuhdzf5ToD7le7wg6hfns9VzU=;
	b=tjHHC11mm2sejY+tzowmWWbYG0NHUychSgR3qjr3mO1CSj/Z4V4uGBibp5xMQ06ZKOEh
	 QLx6sn0EyRfpEzJOBftLT43MQQTSBCZX5rWbCY13Nh++wHpdGA2shA6OopqO6FBT+sw0H
	 teZfDa8aCGZervjBKQd707lU65JB0+MEV7LV3AAjdOuKJEtja+qAcIyezk9WxOCbnubtQ
	 x5tcdOxkeprG3Z532UAmpzQRd9w1fzXpsG1FejVIBwBwTBgxtajLpZw2p5OXXWCzP82gM
	 jVu28PjRDLV+LNMlxbDBkdlt1gVp4IinJN8ZdTGJVq+SpyxN+lCMlIAnt6AnmahZWyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGdW9sp8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE87606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGdW9sp8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 981781F01564;
	Tue, 15 Dec 2026 12:30:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797337834;
	bh=rryHJeKUrPbpaenS6ADuhdzf5ToD7le7wg6hfns9VzU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iGdW9sp8SdzEtpr3V7EEKlpLGR1D5BnUEuTDDixNfrNLb4VKLiShJ+J6OR6UMg/cu
	 cgzluyqa6IGTw3bOOx+dBDoOEw6FHh7x9X+EQKDd4Xk/PXIDc83mR6gt+kaTY/An8W
	 xxtfEW7OCbLylnvy+UZRpAkxChJ/l1Pwm5W6Q62SdE8XKWc1dSEAaCPNAN2sCswZEf
	 YUDgKIiTNhFUhqBTZt19lBafYZQjtTDVgzC874rq0wFBP3tFHKackBOz+9VvmWVVLF
	 n6MB6htTaLhwjguN4uiOjzMsQOFOjlWIqdihXzy3u2+/XiZizBUlaHhP5EQqm29Yxb
	 nzlZQEU1z26vQ==
Message-ID: <sashiko-outbox-270592@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 2/2] mailbox: marvell-mhu: add Marvell MHU driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Cercueil" <paul.cercueil@bootlin.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215121521.63446-2-paul.cercueil@bootlin.com>
References: <20261215121521.63446-1-paul.cercueil@bootlin.com>
 <20261215121521.63446-2-paul.cercueil@bootlin.com>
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
Date: Tue, 15 Dec 2026 12:30:32 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mailbox: marvell-mhu: mrvl_mhu_send_data() writes raw kernel
  pointer to MMIO
- [Low] mailbox: marvell-mhu: disable_irq() before HW disable in
  mrvl_mhu_shutdown()
- [Low] mailbox: marvell-mhu: unquiesced HW IRQ before MSI-X in
  mrvl_mhu_probe()
--

commit 5620a46d3034021796077d2433f08ecee2e4de89
Author: George Cherian <gcherian@marvell.com>

mailbox: marvell-mhu: add Marvell MHU driver

This commit adds a PCI mailbox controller driver for the Marvell Message
Handling Unit on OcteonTx and OcteonTx2 platforms, providing a single
shared-memory channel between the AP and SCP.

> diff --git a/drivers/mailbox/marvell_mhu.c b/drivers/mailbox/marvell_mhu.c
> new file mode 100644
> index 0000000000000..5a4f47d594bf3
> --- /dev/null
> +++ b/drivers/mailbox/marvell_mhu.c
> @@ -0,0 +1,208 @@

[ ... ]

> +static int mrvl_mhu_send_data(struct mbox_chan *chan, void *data)
> +{
> +	struct mrvl_mhu *mhu =3D chan->con_priv;
> +
> +	/* signal SCP */
> +	writeq((uintptr_t)data, mhu->base + scp_ap0(DEV_TO_XCP_MBOX));
> +
> +	return 0;
> +}

[Severity: Medium]
Should mrvl_mhu_send_data() write the raw (uintptr_t)data pointer into
DEV_TO_XCP_MBOX?

SCMI's mailbox_send_message() passes a heap-allocated struct scmi_xfer *
pointer, so every SCMI transmit leaks a kernel heap address to SCP
firmware.  In addition, mailbox_clear_channel() passes NULL, which writes
0 instead of a non-zero doorbell signal.

This also contradicts mrvl_mhu_rx_interrupt(), which passes a pointer to
the 64-bit register value (&val) to mbox_chan_received_data(), breaking
clients that pass a pointer to a payload rather than a pointer value.

[ ... ]

> +static void mrvl_mhu_shutdown(struct mbox_chan *chan)
> +{
> +	struct mrvl_mhu *mhu =3D chan->con_priv;
> +
> +	disable_irq(mhu->irq);
> +	writeq(1ul, mhu->base + scp_ap0(XCP_TO_DEV_MBOX_INT_EN_W1C));
> +}

[Severity: Low]
Can an interrupt arrive between disable_irq() and the write to
XCP_TO_DEV_MBOX_INT_EN_W1C, leaving a stale pending interrupt?

pci_msix_template has no .irq_disable callback, so disable_irq() uses
lazy disabling and leaves the MSI-X vector unmasked.  An SCP interrupt
arriving in that window sets IRQS_PENDING and replays a spurious IRQ_NONE
when mrvl_mhu_startup() later calls enable_irq().

The posted PCIe write to XCP_TO_DEV_MBOX_INT_EN_W1C is also unflushed on
return before devres tears down the IRQ and BAR0 on detach.  Disabling
and flushing with readq() before disable_irq() avoids both issues.

[ ... ]

> +	mhu->base =3D pcim_iomap_region(pdev, 0, DRIVER_NAME);
> +	if (IS_ERR(mhu->base))
> +		return PTR_ERR(mhu->base);
> +
> +	/* Configure IRQ from SCP to AP */
> +	ret =3D mrvl_mhu_setup_irq(mhu, pdev);

[Severity: Low]
Does mrvl_mhu_probe() need to disable and clear the MHU interrupt before
calling mrvl_mhu_setup_irq()?

If firmware or a prior kexec kernel (mrvl_mhu_driver has no .shutdown
callback) left XCP_TO_DEV_MBOX_INT_EN enabled, an interrupt while MSI-X
is masked latches the read-only PBA bit.  Clearing XCP_TO_DEV_MBOX_INT
in mrvl_mhu_startup() does not clear PBA, so enable_irq() fires IRQ_NONE.

Quiescing XCP_TO_DEV_MBOX_INT_EN_W1C and XCP_TO_DEV_MBOX_INT and flushing
with readq() before mrvl_mhu_setup_irq() prevents this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215121521.6344=
6-1-paul.cercueil@bootlin.com?part=3D2
