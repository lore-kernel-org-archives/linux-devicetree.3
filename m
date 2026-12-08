Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756708;
	b=SV8luA0RFPLsIJKA/+8NYhfHRq0B+huvy9VT4qdFLbddQt0weZJa74YsWbZUlpLKpif/
	 v/MFI7A7FAcl23Pi84lBqZ7pJJKIhIsg3w525RVeq8Oujs1s9jnYron5CmOysyNSkb1h+
	 xcXmOZ+YWgNvzI47X+pKiWIvQUUSfyvmPNpqY4+DOVEq075kDydD1sP/q//YTUtmaFVj7
	 l/NgiLz7t2C4PlgWptxSappbcMYL/DeyZZwkWBrPSSmN3DofgNOe0OMWcCCIGOn90BzSS
	 9tBE1qPg3uoRr/mStTjFuCnxTTYinqOGyEDaMYAPr3yOGl29ilzF9J+nZ5CmUcmWWfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756708;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CA7dV+uwWeNa451f4hQKcm9GX+SPpkMjjJvqoeBIfe0=;
	b=Sn+9v+Hkxq9duRV5gbDwPnodEJxtjp5tct1MVpLr1hGB5v2fmlyhFVNW4VAM1UB2unUG
	 rf4chIf+rS4KABuJ6XtTRqcOMTjBuZPyUi/fAZ/ZHJOY5Vb/rMR6KP1pt6hkPiXA75Pw2
	 ExhGEh853VU9niESz9tl44hHBbO4aG+Kxkuu3ZuPR212jKUlYls3vsXmJgji8FzexIIKl
	 fmqHxLf1h7drJBhRF4/zOOo7hiEXwMYfuWF5rJGbxQf5qp3rRFjTH8M4IlLvaeQW63ydR
	 EmvyDlW6KO5gjKtcXjAAdbQstpJiNfw9Icbh6vw2GLyCOl9rZcXeSrUVjp+GoZq3y3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IDiLoidm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D58F8606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 19:05:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IDiLoidm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BFAB1F00936;
	Tue,  8 Dec 2026 19:05:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756708;
	bh=CA7dV+uwWeNa451f4hQKcm9GX+SPpkMjjJvqoeBIfe0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IDiLoidmMYIjr2LB2SeHfeIm9bvgHyXlrMipyVsAz12HWZsw1nKJGHmQ1DaW8fhel
	 Y+uGslt7O2zP2QvksNYFl6MiLxTgsHXqDiIXRO3mCvhNTLcz7/aOC8oCLPCc/svJz7
	 A4RDih/GlfXLGs9J+sfoDdpKkKLPd86IuQnmpDmFOkwXtmKTlv5ItY+tnP+5SmWZNN
	 d6sAn/DEuom6IguG0m8p57GMfu8Fzxzm4RkNd5UOOcLq/bEX3XjPXd6PDNqNcsLrR9
	 c5l94HwH7t5Po4nJV8Y6DENj13VksHXn5+Sw7dP9RSS3DmDwR8ZC1jXPblkIuk4Nc8
	 +3c91rMniNB5A==
Message-ID: <sashiko-outbox-257300@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v11 2/3] net: cortina: Add CS7542 CPU network
 datapath
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-b4-cs7542-ethernet-v11-2-caef8eda49a3@gmail.com>
References: <20261207-b4-cs7542-ethernet-v11-0-caef8eda49a3@gmail.com>
 <20261207-b4-cs7542-ethernet-v11-2-caef8eda49a3@gmail.com>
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
Date: Tue, 08 Dec 2026 19:05:08 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] net: cortina: per-packet rx_lock contention and MMIO loop in
  cs_ne_rx_poll()
- [Medium] net: cortina: shared rx_pending FIFO and 1-jiffy retry in
  cs_ne_rx_kick()
- [Low] net: cortina: Kconfig selects user-visible RESET_CONTROLLER
- [Low] net: cortina: use of deprecated system_wq in cs_ne_rx_kick() and
  cs_ne_rx_rearm()
- [Low] net: cortina: duplicated TX DMA unmapping logic in
  cs_ne_hw_cleanup()
- [Low] net: cortina: mixing scoped_guard() with goto error handling in
  cs_ne_open()
--

commit a85ae5eb92ff668f61238c888f0f0c56a89d5013
Author: Fil Dunsky <filipp.dunsky@gmail.com>

net: cortina: Add CS7542 CPU network datapath

This commit adds the Cortina CS7542 network engine driver supporting three
GMAC ports with phylink, per-port NAPI RX, and a shared coherent TX ring.

Link: https://lore.kernel.org/all/sashiko-outbox-251080@kernel.org/

> diff --git a/drivers/net/ethernet/cortina/Kconfig b/drivers/net/ethernet/=
cortina/Kconfig
> index aaf9e294b70b9..119e7a5e2618d 100644
> --- a/drivers/net/ethernet/cortina/Kconfig
> +++ b/drivers/net/ethernet/cortina/Kconfig
> @@ -20,4 +20,18 @@ config GEMINI_ETHERNET
>  	help
>  	  This driver supports StorLink SL351x (Gemini) dual Gigabit Ethernet.
> =20
> +config CS7542_ETHERNET
> +	tristate "Cortina CS7542 network engine"
> +	depends on OF && OF_RESERVED_MEM && HAS_IOMEM && HAS_DMA
> +	select PHYLINK
> +	select MFD_SYSCON
> +	select RESET_CONTROLLER

[Severity: Low]
As reported by Philipp Zabel on v2 [1], should select RESET_CONTROLLER be
replaced with depends on RESET_CONTROLLER (or RESET_CONTROLLER ||
COMPILE_TEST)?

RESET_CONTROLLER is a user-visible menuconfig symbol, and this driver only
consumes resets via devm_reset_control_bulk_get_exclusive() rather than
registering a reset controller.

[ ... ]

> diff --git a/drivers/net/ethernet/cortina/cs752x_ne.c b/drivers/net/ether=
net/cortina/cs752x_ne.c
> new file mode 100644
> index 0000000000000..69c42bfb2ceae
> --- /dev/null
> +++ b/drivers/net/ethernet/cortina/cs752x_ne.c

[ ... ]

> +/* Called with rx_lock: all CPU free-list producers share one FIFO. */
> +static bool cs_ne_qm_push_buffer(struct cs_ne *ne, struct cs_ne_rx_buf *=
buf)
> +{
> +	u32 value =3D qm_rd(ne, QM_CPU_PATH_STATUS_0);
> +
> +	/* Never write a full FIFO or spin until room becomes available. */
> +	if (FIELD_GET(QM_SDRAM_ADDR_FIFO_WR_CNT, value) >=3D 28)
> +		return false;
> +	list_del_init(&buf->pending);
> +	buf->state =3D CS_NE_RX_HW;
> +	qm_wr(ne, QM_CPU_PATH_LINUX_SDRAM_ADDR(buf->pool), lower_32_bits(buf->d=
ma));
> +	return true;
> +}
> +
> +static void cs_ne_rx_kick(struct cs_ne *ne)
> +{
> +	struct cs_ne_rx_buf *buf;
> +
> +	spin_lock_bh(&ne->rx_lock);
> +	if (ne->rx_stopping)
> +		goto unlock;
> +	while (!list_empty(&ne->rx_pending)) {
> +		buf =3D list_first_entry(&ne->rx_pending, struct cs_ne_rx_buf, pending=
);
> +		if (!cs_ne_qm_push_buffer(ne, buf))
> +			break;
> +	}
> +	/* Serialized with the stop flag so cancellation cannot miss a requeue.=
 */
> +	if (!list_empty(&ne->rx_pending))
> +		queue_delayed_work(system_wq, &ne->rx_retry, msecs_to_jiffies(1));
> +unlock:
> +	spin_unlock_bh(&ne->rx_lock);
> +}

[Severity: Medium]
Can the single rx_pending list and 1-jiffy rx_retry backoff starve ports 1
and 2 of RX buffers under QM FIFO backpressure?

During cs_ne_probe(), cs_ne_rx_refill() queues all 1024 buffers for port 0,
then 1024 for port 1, then 256 for port 2 onto ne->rx_pending while
ne->rx_stopping is true.  cs_ne_probe() then registers all netdevs, calls
cs_ne_rx_kick() once, and releases RTNL without waiting for per-port buffers
to reach hardware.

If QM_SDRAM_ADDR_FIFO_WR_CNT reaches 28, cs_ne_rx_kick() defers the rest
for msecs_to_jiffies(1) (10-20 ms at HZ=3D100).  Draining 2304 buffers at
roughly 28 per tick can leave ports 1 and 2 with zero hardware RX buffers
for hundreds of milliseconds after open, and at runtime throttles autonomous
refill recovery to around 28 buffers per jiffy across all three ports.

Using per-port pending lists drained round-robin and a shorter retry
interval (or waiting for initial per-port publication) would avoid starving
later ports.

[ ... ]

> +static void cs_ne_rx_rearm(struct cs_ne_port *port, u32 seq, u32 rd,
> +			   bool defer)
> +{
> +	struct cs_ne *ne =3D port->ne;
> +	u32 irq =3D NI_CPUXRAM_RXPKT_INTERRUPT(port->id);
> +	u32 status;
> +
> +	guard(spinlock_irqsave)(&port->rx_irq_lock);
> +	/* A new poll may have acquired NAPI after completion. Let it rearm. */
> +	if (seq !=3D port->rx_poll_seq || !READ_ONCE(port->opened) ||
> +	    READ_ONCE(port->rx_fault))
> +		return;
> +	if (defer) {
> +		/* Retry a descriptor that the device still owns without an edge. */
> +		mod_delayed_work(system_wq, &port->rx_owned_retry,
> +				 msecs_to_jiffies(1));
> +		return;
> +	}

[Severity: Low]
Should mod_delayed_work() here and queue_delayed_work() in cs_ne_rx_kick()
use system_percpu_wq (or system_dfl_wq) instead of system_wq?

system_wq is marked deprecated in include/linux/workqueue.h and scheduled
for removal.

[ ... ]

> +		if (!cs_ne_rx_packet(port, desc, w1, units * 8)) {
> +			fault =3D true;
> +			break;
> +		}
> +		rd =3D next;
> +		done++;
> +
> +		/* Return consumed slots before a busy poll fills XRAM. */
> +		if (done % CS_NE_RX_PUBLISH_BATCH =3D=3D 0 && done < budget && rd !=3D=
 wr) {
> +			cs_ne_rx_kick(ne);
> +			ni_wr(ne, NI_CPUXRAM_CPU_CFG_RX(port->id), rd);
> +		}
> +	}

[Severity: Medium]
Can the per-packet ne->rx_lock acquisitions and MMIO loop degrade
multi-port RX throughput?

On a 64-packet NAPI poll, ne->rx_lock is acquired 136 times across
cs_ne_rx_claim(), cs_ne_rx_recycle(), and the batched cs_ne_rx_kick()
calls.  cs_ne_rx_recycle() takes the lock on every packet even though
hardware refill is already batched in cs_ne_rx_kick(), and cs_ne_rx_claim()
holds the device-wide lock across XArray lookups even though rx_buffers is
read-only after probe and each buffer belongs to one port pool.

In addition, cs_ne_rx_kick() holds ne->rx_lock across an unbounded loop
that reads QM_CPU_PATH_STATUS_0 on every buffer instead of using the
available FIFO count (28 - wr_cnt) per status read, stalling concurrent
NAPI polls on the other ports.

Accumulating recycled buffers on a NAPI-local list until cs_ne_rx_kick(),
doing rx_buffers lookups outside ne->rx_lock, and batching the QM status
read would cut most of the contention.

[ ... ]

> +	port->rx_owned_polls =3D 0;
> +	/* Invalidate an old completion after a failed open. */
> +	scoped_guard(spinlock_irqsave, &port->rx_irq_lock)
> +		port->rx_poll_seq++;
> +	napi_enable(&port->napi);
> +	ret =3D request_irq(port->irq, cs_ne_rx_irq, 0, ndev->name, port);
> +	if (ret)
> +		goto err_disable_napi;

[Severity: Low]
This isn't a bug, but cs_ne_open() mixes scoped_guard() with goto-based
error unwinding (and explicit spin_lock_bh()/spin_unlock_bh()).  Using
explicit spin_lock_irqsave()/spin_unlock_irqrestore() here would keep the
locking and error-handling style consistent within the function.

[ ... ]

> +	for (i =3D 0; i < CS_NE_TX_DESC_NUM; i++) {
> +		buf =3D &txq->bufs[i];
> +		if (buf->len) {
> +			if (buf->page)
> +				dma_unmap_page(ne->dev, buf->dma, buf->len, DMA_TO_DEVICE);
> +			else
> +				dma_unmap_single(ne->dev, buf->dma, buf->len, DMA_TO_DEVICE);
> +			buf->len =3D 0;
> +		}

[Severity: Low]
Can cs_ne_hw_cleanup() call the existing cs_ne_tx_unmap(ne, buf) helper
instead of open-coding the dma_unmap_page()/dma_unmap_single() check?

[1] https://lore.kernel.org/r/ef5dea6e69e0947489f4825540d0f77903960f78.came=
l@pengutronix.de

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-b4-cs7542-=
ethernet-v11-0-caef8eda49a3@gmail.com?part=3D2
