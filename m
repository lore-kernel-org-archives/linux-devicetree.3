Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249542;
	b=E8uuD38jMwDaaJbPfs9WMzb/thGosngIuvFAesE8FNr9+v153WtutHaZxkssGaglvQKN
	 GZc2C+lR9i9UBsrW10xaXQuafsAuIpkPP08w8eaZ811HXksXcLCCaqYJREZTIvw7PRovA
	 lIm9qyNBE7mkiq3YD5LlFfYXnbhaPHXN6WRnPWMPoniW7sjT0KbN/DfkXteDDw3ZxKO9t
	 +a4UP0Xu/9XWY90UH4FqsABUIGNYOg7dZyFzXvn4fXNqRJK4cLD7LEm6qN1GO9fyHrvzy
	 NDJAA1VrKnwxmbsyvpxyH+C7SCmfZqqwOWJux98MTnoNxAPjZKswvtc9tAaooIXAKkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249542;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tJSbk1bM8sOc1BHB2PSeIG/2p5qbD1/8WxGx1Wn4wTQ=;
	b=FJ8hahQiUd7rcTf9oH2t/5mv6gv/JlGTWM9URviYPMbgRijaZSF76y4lgUd1ct1WfbTj
	 6q/fHd8ahR4ssoapEN+fzugD89gv7UOHzDeDOBc2E7l2QSMMdepl17T7xvVscyhhQm/Di
	 OIsGmJYEZ1QBDcBzQjVASANqbHP28SUKHPGUD0/SgsYY9+pPcHNGYC4HraICQAaDObxbw
	 Q8x4y0YYaflv51yu6crb9zhRNbJQ+/pRZR1OHa5471oEsbTbmzT0LgZJTcDv3HHeNopEg
	 Bybsm9pLsNh7CyaqyMIIt5EmyrbtRBdh3YNMc0DFE7YqgW0D2K/hdYbSBo6+Sbxz+Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NL++Qx1B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 874F2606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:59:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NL++Qx1B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CB2D1F01563;
	Mon, 14 Dec 2026 11:59:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797249542;
	bh=tJSbk1bM8sOc1BHB2PSeIG/2p5qbD1/8WxGx1Wn4wTQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NL++Qx1BTHtzRkBLp2ux3/5sT/OpChuLYI8RIe1xWDuD0SQIRtZ1ovekPb/vp+pDb
	 SPSmMuRRrEhLMOsZo8mJkXdoueWVEpyowicVOXWEjsZkVnULktYs+3n7n1lhWzl9zb
	 kAyW5Y2J8JkzPNUtfMNxu3Zs9Kr7o6D7Raqu4geYG/zvfWVRmmz2l8Ko0ZcmbQ7i0m
	 C3t/6fPbjagyx8NKEbQ3Ne+tnjJsT0pPLmEazlRM7O7pu96dkYE5Z5bf3MTQWxWpdf
	 +R4ryFK+wr18B3fROrm0KhofKBEy9/Fw/LtKzY8D6arIzbtZsUAXxOJaYqNkuQof3Z
	 HS32Zu/AzdpMQ==
Message-ID: <sashiko-outbox-268494@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 2/2] mailbox: marvell-mhu: add Marvell MHU driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Cercueil" <paul.cercueil@bootlin.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214114339.83862-2-paul.cercueil@bootlin.com>
References: <20261214114339.83862-1-paul.cercueil@bootlin.com>
 <20261214114339.83862-2-paul.cercueil@bootlin.com>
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
Date: Mon, 14 Dec 2026 11:59:01 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] mailbox: marvell-mhu: RX IRQ left enabled in
  mrvl_mhu_shutdown()
- [Medium] mailbox: marvell-mhu: missing MMIO barriers in
  mrvl_mhu_rx_interrupt()
- [Medium] mailbox: marvell-mhu: pass NULL to mbox_chan_received_data()
  instead of &val
- [Low] mailbox: marvell-mhu: unflushed MMIO clear before enable_irq()
--

commit 2a424d42f07ddeffdebfc9e343a2945772226818
Author: George Cherian <gcherian@marvell.com>

mailbox: marvell-mhu: add Marvell MHU driver

This commit adds the Marvell Message Handling Unit (MHU) PCI mailbox
driver for OcteonTX and OcteonTX2 platforms, providing a single channel
between the SCP and AP for SCMI communication.

> diff --git a/drivers/mailbox/marvell_mhu.c b/drivers/mailbox/marvell_mhu.c
> new file mode 100644
> index 0000000000000..9c061642b237b
> --- /dev/null
> +++ b/drivers/mailbox/marvell_mhu.c

[ ... ]

> +static irqreturn_t mrvl_mhu_rx_interrupt(int irq, void *p)
> +{
> +	struct mrvl_mhu *mhu =3D p;
> +	u64 val;
> +
> +	/* Read interrupt status register */
> +	val =3D readq_relaxed(mhu->base + SCP_TO_AP0_MBOX_RINT);
> +	if (!val)
> +		return IRQ_NONE;
> +
> +	/* Poke mbox */
> +	mbox_chan_received_data(&mhu->chan, (void *)&val);

[Severity: Medium]
Should this pass NULL instead of &val for a doorbell-only controller?

SCP_TO_AP0_MBOX_RINT is only an interrupt status register, not a message
payload.  When bound to mailbox-test without an rx_mmio region,
mbox_test_receive_message() copies MBOX_MAX_MSG_LEN (128) bytes from a
non-NULL message pointer, causing a 120-byte stack out-of-bounds read.

> +
> +	/* Clear the interrupt */
> +	writeq_relaxed(1ul, mhu->base + SCP_TO_AP0_MBOX_RINT);
> +
> +	return IRQ_HANDLED;
> +}

[Severity: Medium]
Are readq_relaxed() and writeq_relaxed() safe here without MMIO barriers
around mbox_chan_received_data()?

On ARM64, the relaxed accessors omit dma_rmb() after the status read and
dma_wmb() before clearing it.  Client shared-memory reads can reorder
before the status check, and writes like shmem_clear_channel() can
reorder after the interrupt clear.

Using readq() and writeq(), as in the rest of this driver, restores the
ordering.

[ ... ]

> +static int mrvl_mhu_startup(struct mbox_chan *chan)
> +{
> +	struct mrvl_mhu *mhu =3D chan->con_priv;
> +
> +	/* Clear any pending interrupt */
> +	writeq(1ul, mhu->base + SCP_TO_AP0_MBOX_RINT);
> +
> +	/* Enable interrupts only if there is client for data */
> +	writeq(1ul, mhu->base + SCP_TO_AP0_MBOX_RINT_ENA_W1S);
> +
> +	enable_irq(mhu->irq);
> +
> +	return 0;
> +}

[Severity: Low]
Can enable_irq() race with the posted PCIe clear write above?

On ARM64, writeq() does not flush posted PCIe writes to BAR0.  Without a
readback such as readq(mhu->base + SCP_TO_AP0_MBOX_RINT) before
enable_irq(), a previously latched MSI-X interrupt can fire before the
clear reaches the hardware, producing a stale RX callback or IRQ_NONE.

> +
> +static void mrvl_mhu_shutdown(struct mbox_chan *chan)
> +{
> +	struct mrvl_mhu *mhu =3D chan->con_priv;
> +
> +	/* Could be using SCP_TO_AP0_MBOX_RINT_DIS_W1S if we knew where it was =
*/
> +	disable_irq(mhu->irq);
> +}

[Severity: Medium]
Does leaving the hardware RX interrupt enabled in mrvl_mhu_shutdown()
allow stale interrupts across reopen, driver reload, or kexec?

mrvl_mhu_startup() sets SCP_TO_AP0_MBOX_RINT_ENA_W1S, but shutdown only
calls disable_irq().  SCP doorbells arriving while the channel is closed
or after unbind still latch pending interrupt state in hardware and
MSI-X, which can surface as stale or spurious interrupts later.

OcteonTX2 CSR interrupt blocks pair RINT_ENA_W1S with a write-1-to-clear
RINT_ENA_W1C register to disable the hardware source.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214114339.8386=
2-1-paul.cercueil@bootlin.com?part=3D2
