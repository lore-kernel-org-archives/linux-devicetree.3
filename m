Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392363;
	b=3EPHJ0IEyVgOvixCYQVFEF849i7Ynn359ZVDoAwoWeAz39WxvozJ4e/88QY9q0uWxXyU
	 UqyPil/0xfwQSjEAsSz9o4xv1qd8DQZXUmX0yOAFCskCvERyRGiNeP2ZrQn7fnGtGhMQd
	 GSVjU7UZKcB9CMPVXNiesB3DZt3bfY/o6BesO/tpn3Ce/J0HSASgpI98oOtu8k/94OmHH
	 F9+4t/dQByWOtQZYHRqeUpA/qxxez4EdtK1AFsQVoUM9NIORROx+Ri5MW9HWphLiesS+7
	 b8ngB4ZIdF7Oh/Ou0BG7lrFuj1HNa3NF2cM2w3hzFv3lP+lLxP0DSwmEewgt9oIV3Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392363;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LpS+bWJ4sR3jmD7tnLVIMvrkfzahVCfUJxdD3DC6e1E=;
	b=gR6lWocCWdqKNwlYLBb9KDsyyo7FzaLOXW9fEo7MM8k/sxPm00OWWC1v4WVeP0Z0guKZ
	 vrnHeDESFk4PDrBt6dczt7RohO+ySBi6/IaqRczmf7BdxWcFmkiY1CiMXjGmu9Ipwhzc6
	 5WnKaftgakE8xmx5H10MGJGpjYw0M5pHOBMym6gE+qpPcQHJcbnYfNI41p7RMLMvC4ZPp
	 LgHN02bZRyxuNkTTkUWbn3jEumuDdU2HS4t5uukwc4vn/VUJfDVCNLkD6Xie0WDjdhMPl
	 wjUObhsOu2VR9N3YGXWXQ828RY2xAEiDOvvujyr+h/b3h8kysAZ9jlpErsYcOVKUe1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vj6V2Z+4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A4D6606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vj6V2Z+4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCC9F1F00936;
	Wed, 16 Dec 2026 03:39:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797392363;
	bh=LpS+bWJ4sR3jmD7tnLVIMvrkfzahVCfUJxdD3DC6e1E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vj6V2Z+4eV+oFK3sfdmrWPDixDuDWR4Ve6Jeq9JMGoAbvS/pDUGLZDfCMywmgnqHD
	 VUxzfx4ReU4LHBglMmLIvExwU8/4L4Va07ke3QcO5VxZQzqk1YIwncqmmUwNmgiQ61
	 af15mHtVbVKto3oeTlLIEE74QRzYEyuou4viBefhKJiScbvkweK+/pccT1plgHguIc
	 3HGLO3IiPA3L0bI3dfiLCn4NEnHCa7wEpWTnkCuyspafUSd+ACv3g2WEqd9M0C6Bmq
	 junUxTo7YwrTIgb3VdOJlo1dxHp/a6V+fenZfJY0mjGpTj/F745NZw8DvqZVErmopj
	 YAKIPJmQ4h4RA==
Message-ID: <sashiko-outbox-272000@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 2/2] mailbox: Add ASPEED AST2600 SWVIC driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prasanth Kumar Padarthi" <prasanth.padarthi10@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216032818.40643-3-prasanth.padarthi10@gmail.com>
References: <20261216032818.40643-1-prasanth.padarthi10@gmail.com>
 <20261216032818.40643-3-prasanth.padarthi10@gmail.com>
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
Date: Wed, 16 Dec 2026 03:39:22 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] mailbox: aspeed_swvic_rx() clears RX latch before
  mbox_chan_received_data()
- [Medium] mailbox: aspeed_swvic_send_data() missing busy check and
  -EBUSY return
- [Medium] mailbox: aspeed_swvic_shutdown() clears TX latch while
  poll_hrt is active
- [Medium] mailbox: aspeed_swvic_send_data() missing readback after
  SWVIC_CM3_PENDING
--

commit e60e6429c08a07f9bdfecfbfaf56dbe974768303
Author: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>

mailbox: Add ASPEED AST2600 SWVIC driver

This commit adds a mailbox controller driver for the ASPEED AST2600
software interrupt controller (SWVIC) to exchange doorbells between the
Cortex-A7 and Cortex-M3 processors.

> diff --git a/drivers/mailbox/aspeed-swvic.c b/drivers/mailbox/aspeed-swvi=
c.c
> new file mode 100644
> index 0000000000000..376e3eb3839a8
> --- /dev/null
> +++ b/drivers/mailbox/aspeed-swvic.c
> @@ -0,0 +1,168 @@

[ ... ]

> +static void aspeed_swvic_clear(struct aspeed_swvic_chan *line)
> +{
> +	writel(line->mask, line->base + SWVIC_CA7_CLEAR);
> +	writel(line->mask, line->base + SWVIC_CM3_CLEAR);
> +	/* Complete the clears before changing channel ownership. */
> +	readl(line->base + SWVIC_CA7_PENDING);
> +}
> +
> +static irqreturn_t aspeed_swvic_rx(int irq, void *data)
> +{
> +	struct mbox_chan *chan =3D data;
> +	struct aspeed_swvic_chan *line =3D chan->con_priv;
> +
> +	if (!(readl(line->base + SWVIC_CA7_PENDING) & line->mask))
> +		return IRQ_NONE;
> +
> +	/* Clear first so a new doorbell during the callback can retrigger. */
> +	writel(line->mask, line->base + SWVIC_CA7_CLEAR);
> +	readl(line->base + SWVIC_CA7_PENDING);
> +	dev_dbg(chan->mbox->dev, "CA7 doorbell mask=3D%#x received on IRQ %d\n",
> +		line->mask, irq);
> +	mbox_chan_received_data(chan, NULL);
> +
> +	return IRQ_HANDLED;
> +}

[Severity: High]
Should SWVIC_CA7_CLEAR be written after mbox_chan_received_data() returns
rather than before it?

Because SWVIC carries no in-band payload, clients read message data from
shared memory inside rx_callback.  Clearing and flushing SWVIC_CA7_CLEAR
first signals completion to the Cortex-M3 immediately, letting it overwrite
shared memory before the client reads it.

mbox_chan_received_data() requires controllers to ACK RX only after it
returns.  Moving the SWVIC_CA7_CLEAR write and readback after that call
honors the contract while still deasserting the IRQ before returning.

[ ... ]

> +static void aspeed_swvic_shutdown(struct mbox_chan *chan)
> +{
> +	struct aspeed_swvic_chan *line =3D chan->con_priv;
> +
> +	free_irq(line->irq, chan);
> +	aspeed_swvic_clear(line);
> +}

[Severity: Medium]
Can clearing SWVIC_CM3_CLEAR in aspeed_swvic_shutdown() race with
txdone_hrtimer() while a transmission is still in flight?

mbox_free_channel() calls ops->shutdown() before mbox_clean_and_put_channel=
()
clears chan->active_req and chan->cl.  If poll_hrt fires after
SWVIC_CM3_CLEAR is written, aspeed_swvic_last_tx_done() returns true and
txdone_hrtimer() completes the aborted message:

CPU0                              CPU1 (<hardirq>)
mbox_free_channel()
  aspeed_swvic_shutdown()
    free_irq(...)
    aspeed_swvic_clear()
      writel(mask, CM3_CLEAR)
                                  txdone_hrtimer()
                                    aspeed_swvic_last_tx_done() -> true
                                    tx_tick(chan, 0)
                                      msg_submit()  <-- re-latches TX
  mbox_clean_and_put_channel()
    chan->cl =3D NULL
                                      chan->cl->tx_done()  <-- NULL deref

This reports false TX completion, can re-latch queued doorbells into
SWVIC_CM3_PENDING after shutdown, and can NULL pointer dereference chan->cl.
Since aspeed_swvic_startup() already clears both latches, shutdown only
needs to clear SWVIC_CA7_CLEAR.

> +
> +static int aspeed_swvic_send_data(struct mbox_chan *chan, void *data)
> +{
> +	struct aspeed_swvic_chan *line =3D chan->con_priv;
> +
> +	writel(line->mask, line->base + SWVIC_CM3_PENDING);
> +
> +	return 0;
> +}

[Severity: Medium]
Should aspeed_swvic_send_data() check aspeed_swvic_last_tx_done() and return
-EBUSY if the previous doorbell is still pending?

When a blocking mbox_send_message() times out, tx_tick() clears
chan->active_req and calls msg_submit() even though the Cortex-M3 has not
cleared SWVIC_CM3_PENDING.  Unconditionally writing SWVIC_CM3_PENDING
coalesces the new doorbell into the already-latched bit.

When the Cortex-M3 later clears the timed-out doorbell, last_tx_done()
immediately reports the second message as complete even though it was never
delivered separately.

[Severity: Medium]
Does aspeed_swvic_send_data() need a readl() readback after writing
SWVIC_CM3_PENDING to prevent premature TX completion on SMP?

On ARMv7, writel() has no trailing barrier to flush a posted Device write
before subsequent Normal memory stores.  msg_submit() immediately stores
chan->active_req =3D data, while txdone_hrtimer() polls all channels without
chan->lock:

CPU0                              CPU1 (<hardirq>)
msg_submit()
  aspeed_swvic_send_data()
    writel(mask, CM3_PENDING)
      [posted write buffered]
  chan->active_req =3D data
                                  txdone_hrtimer()
                                    sees chan->active_req !=3D MBOX_NO_MSG
                                    aspeed_swvic_last_tx_done()
                                      readl(CM3_PENDING) -> 0
                                    tx_tick(chan, 0)  <-- premature TX done

If CPU1 polls SWVIC_CM3_PENDING before the posted write reaches the
peripheral, it reads 0 and completes the transmission before the doorbell is
latched.  Reading SWVIC_CM3_PENDING before returning flushes the write, as
aspeed_swvic_clear() and aspeed_swvic_rx() already do.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216032818.4064=
3-1-prasanth.padarthi10@gmail.com?part=3D2
