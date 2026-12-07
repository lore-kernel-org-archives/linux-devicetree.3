Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658016;
	b=ABSJoNqz6VX22xI1rjUPCCpupug8gsgWuC1a66toIdI5h2hg9hV8hUQNZtL1QSgKt3lC
	 QibejA/RLghLXdNGbkTFThvTXLyUQJjR2rXqUcFuwwK7A1ZooY5y2cofXtrV/IPQUXDfG
	 TSOvILzX3SOIp/6qCM3Duj3Y8cGvDIBw1XrE5o+7doRoCHhxjdmWb/SXeVKaWikI0+XiJ
	 i4PmBrUMuU6WJQI+iZ/W5Zf6uhdEE8EXe2uGEm8bUH4w1ZPQjididO9TZIlk5GglwUsiM
	 7wzoj0vmm4iGlFTm8uyOnuJyH3e1A+NYlz+bJIAXkgJo7Ilnf96bGZqj56FkV5q4piQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658016;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=7Bc10A8KsafkiUPTzQ0Rp879ZaKAMbK4keO7yyPAt18=;
	b=bkg2IulsGpvkAs7zptpa9ot6/fUyg7E3tH4PBzIdDUpr/kbOBp22hkpjjZYIGUmNuzDR
	 q8dZ45tiiM4b+rT62kVv4Y8Y2up/z9J4u0LDl7uEQu6AKMAkSM+TBJbu+SPvfN2mBj/Sp
	 RYMkUloWj2zm/O+b1WTOI0eZ8njzxvwnr/rUkkLFelQozrPFpyeOFZZ8Dq7UXIg0M8HsI
	 XRbDGPLFXgxHHlbGuN84iiimCu6WCE53V84yRUySBpl9LSpTw4PDxZv8B41SYCsegSnkt
	 Pgk4ukNK3G6HEW+TOZFIfuVsIopdy/sRUE9bTlnEwDqFJLGZd/8S3g3cbUV2kaX309g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ssf/dgGM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1FF8606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 15:40:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ssf/dgGM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 385EC1F00936;
	Mon,  7 Dec 2026 15:40:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658016;
	bh=7Bc10A8KsafkiUPTzQ0Rp879ZaKAMbK4keO7yyPAt18=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ssf/dgGM3l1zRpujZGUU1tXq0hlw2BZz8y1YMd/YeBR8/+FR08lCTvXqL6wMhbk96
	 Lq7huQfNU5Tj63U5DWzS3Hb7bWAajWLQU5VWKhU5f8+xAR4EJQUYv/q+inrgatvgTx
	 hZiDOnpFaVlRm6t/2jCsW5CqqQxTP6bkHLQkJOfDO8UpGn3cFbo3/PSS6VEXH2fq+C
	 rQfjAaASps10xoYXdd1SpZLA9SZxEgXAX34hqiSepzOHLH9Va0cOKZx8jC0l9CW2JU
	 35wsDlWPUmrl9U/k41SIi8mf3+WfESbNoZGP5QpMS9DpFQwDShVuxlBUdQ1uVl28HB
	 Vq8MlFZdaULmA==
Message-ID: <sashiko-outbox-254374@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v10 2/3] net: cortina: Add CS7542 CPU network
 datapath
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261206-b4-cs7542-ethernet-v10-2-d78a9c49c6e9@gmail.com>
References: <20261206-b4-cs7542-ethernet-v10-0-d78a9c49c6e9@gmail.com>
 <20261206-b4-cs7542-ethernet-v10-2-d78a9c49c6e9@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 15:40:15 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] net: cortina: cs_ne_rx_rearm() races with concurrent RX poll
  and IRQ
- [Medium] net: cortina: per-packet rx_lock contention and MMIO loop in
  cs_ne_rx_poll()
- [Low] net: cortina: misplaced Link trailer inside commit message body
- [Low] net: cortina: missing HAS_DMA and RESET_CONTROLLER Kconfig
  dependencies
- [Low] net: cs_ne_mac_link_up() enables RX pause outside phylink state
  tracking
--

commit 8ff95ac9981630c80f8e41d2366b525e523ce788
Author: Fil Dunsky <filipp.dunsky@gmail.com>

net: cortina: Add CS7542 CPU network datapath

This commit adds the Cortina CS7542 three-GMAC network engine driver with
phylink, per-port NAPI RX, and a shared coherent TX ring.

> Link: https://lore.kernel.org/all/sashiko-outbox-251080@kernel.org/
> The RX path bounds XRAM descriptors to their configured slices, keeps
> the DMA buffers in their assigned pools and uses ordinary pages for
> jumbo payload. The transmit path maps buffers before taking the shared
> lock and frees completed SKBs after dropping it.
>
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>

[Severity: Low]
Is this Link trailer misplaced inside the commit message body?  It sits
above the final prose paragraph rather than in the trailer block, which
breaks git interpret-trailers and checkpatch parsing.

> diff --git a/drivers/net/ethernet/cortina/Kconfig b/drivers/net/ethernet/=
cortina/Kconfig
> index aaf9e294b70b9..6a93e28bd42b2 100644
> --- a/drivers/net/ethernet/cortina/Kconfig
> +++ b/drivers/net/ethernet/cortina/Kconfig
> @@ -20,4 +20,17 @@ config GEMINI_ETHERNET
>  	help
>  	  This driver supports StorLink SL351x (Gemini) dual Gigabit Ethernet.
> =20
> +config CS7542_ETHERNET
> +	tristate "Cortina CS7542 network engine"
> +	depends on OF && OF_RESERVED_MEM && HAS_IOMEM
> +	select PHYLINK
> +	select MFD_SYSCON

[Severity: Low]
Should CS7542_ETHERNET depend on HAS_DMA and select (or depend on)
RESET_CONTROLLER?

cs_ne_probe() unconditionally requires both: without RESET_CONTROLLER,
devm_reset_control_bulk_get_exclusive() returns -EOPNOTSUPP, and without
HAS_DMA, dma_set_mask_and_coherent() returns -EIO.  Since no platform
symbol selects ARCH_HAS_RESET_CONTROLLER for CS7542, RESET_CONTROLLER
defaults to n and Kconfig currently permits building a driver that can
never bind.

> diff --git a/drivers/net/ethernet/cortina/cs752x_ne.c b/drivers/net/ether=
net/cortina/cs752x_ne.c
> new file mode 100644
> index 0000000000000..581a0b82f228e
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

[ ... ]

> +static bool cs_ne_rx_claim(struct cs_ne_port *port, const dma_addr_t *dm=
a,
> +			   struct cs_ne_rx_buf **bufs, unsigned int count)
> +{
> +	struct cs_ne *ne =3D port->ne;
> +	struct cs_ne_rx_buf *buf;
> +	unsigned int i;
> +	bool valid =3D true;
> +
> +	if (!count || count > CS_NE_RX_MAX_BUFS)
> +		return false;
> +	spin_lock_bh(&ne->rx_lock);
> +	for (i =3D 0; i < count; i++) {
> +		bufs[i] =3D NULL;
> +		buf =3D xa_load(&ne->rx_buffers, dma[i] >> CS_NE_RX_DMA_SHIFT);
> +		if (!buf || buf->dma !=3D dma[i] || buf->pool !=3D port->id ||
> +		    buf->state !=3D CS_NE_RX_HW) {
> +			valid =3D false;
> +			continue;
> +		}
> +		buf->state =3D CS_NE_RX_CPU;
> +		buf->sync_off =3D 0;
> +		buf->sync_len =3D 0;
> +		bufs[i] =3D buf;
> +	}
> +	spin_unlock_bh(&ne->rx_lock);
> +	return valid;
> +}

[ ... ]

> +static void cs_ne_rx_recycle(struct cs_ne *ne, struct cs_ne_rx_buf **buf=
s,
> +			     unsigned int count)
> +{
> +	struct cs_ne_rx_buf *buf;
> +	LIST_HEAD(recycled);
> +	unsigned int i;

[ ... ]

> +	spin_lock_bh(&ne->rx_lock);
> +	list_for_each_entry(buf, &recycled, pending) {
> +		buf->sync_len =3D 0;
> +		buf->state =3D CS_NE_RX_PENDING;
> +	}
> +	list_splice_tail(&recycled, &ne->rx_pending);
> +	spin_unlock_bh(&ne->rx_lock);
> +}

[Severity: Medium]
Can the RX path avoid taking the device-wide ne->rx_lock twice per packet
and holding it across per-buffer MMIO reads?

During a full 64-packet NAPI poll in cs_ne_rx_poll(), ne->rx_lock is
acquired 64 times in cs_ne_rx_claim(), 64 times in cs_ne_rx_recycle(),
and again on every 8-packet batch and poll exit in cs_ne_rx_kick().  In
cs_ne_rx_kick(), the lock is held across the entire ne->rx_pending drain
loop while cs_ne_qm_push_buffer() issues an uncached QM_CPU_PATH_STATUS_0
read and a QM_CPU_PATH_LINUX_SDRAM_ADDR write for each buffer, stalling
concurrent NAPI polls on the other GMACs.

Collecting recycled buffers on a NAPI-local list to splice once per
cs_ne_rx_kick() batch, tracking available FIFO room instead of re-reading
QM_CPU_PATH_STATUS_0 on every buffer, and using atomic state transitions
on buf->state (since ne->rx_buffers is immutable after probe and each pool
belongs to one port) would remove the per-packet global lock contention.

[ ... ]

> +static void cs_ne_rx_rearm(struct cs_ne_port *port, struct napi_struct *=
napi)
> +{
> +	struct cs_ne *ne =3D port->ne;
> +	u32 irq =3D NI_CPUXRAM_RXPKT_INTERRUPT(port->id);
> +	u32 status;
> +
> +	/* Drain the latched event while masked, then check for queued work.
> +	 * A new event after the clear can still raise the interrupt on unmask.
> +	 */
> +	status =3D ni_rd(ne, irq);
> +	if (status)
> +		ni_wr(ne, irq, status);
> +	if (cs_ne_rx_wr(port) !=3D port->rd)
> +		napi_schedule(napi);
> +	else
> +		ni_wr(ne, NI_CPUXRAM_RXPKT_INTENABLE(port->id), 1);
> +}

[ ... ]

> +	if (done) {
> +		ni_wr(ne, NI_CPUXRAM_CPU_CFG_RX(port->id), rd);
> +		port->rd =3D rd;
> +	}
> +	if (retry)
> +		return budget;
> +	if (done < budget) {
> +		/* ndo_stop waits for the IRQ rearm after releasing NAPI ownership. */
> +		rcu_read_lock();
> +		if (napi_complete_done(napi, done)) {
> +			spin_lock_bh(&ne->rx_lock);
> +			if (READ_ONCE(port->opened) && !ne->rx_stopping &&
> +			    !READ_ONCE(port->rx_fault)) {
> +				/* A delayed poll also handles completion without an edge. */
> +				if (defer)
> +					mod_delayed_work(system_wq, &port->rx_owned_retry,
> +							 msecs_to_jiffies(1));
> +				else
> +					cs_ne_rx_rearm(port, napi);
> +			}
> +			spin_unlock_bh(&ne->rx_lock);
> +		}
> +		rcu_read_unlock();
> +	}

[Severity: Medium]
Can cs_ne_rx_rearm() race with a concurrent cs_ne_rx_poll() after
napi_complete_done() releases NAPI ownership?

On SMP with CONFIG_NET_RX_BUSY_POLL active (or gro_flush_timeout
scheduling napi_watchdog()), another CPU can claim NAPI immediately after
napi_complete_done() clears NAPIF_STATE_SCHED and before CPU0 acquires
ne->rx_lock:

CPU0 (cs_ne_rx_poll)                 CPU1 (__napi_busy_loop)
port->rd =3D rd;
napi_complete_done(napi, done)
  /* clears NAPIF_STATE_SCHED */
                                     cs_ne_rx_poll()
                                       ...
                                       port->rd =3D rd;  <-- data race
spin_lock_bh(&ne->rx_lock)
cs_ne_rx_rearm(port, napi)
  read port->rd  <-- data race
  ni_wr(..., RXPKT_INTENABLE, 1)  <-- unmasks IRQ mid-poll
spin_unlock_bh(&ne->rx_lock)

Because port->rd is written outside ne->rx_lock, this produces a data race
on port->rd and lets CPU0 unmask NI_CPUXRAM_RXPKT_INTENABLE while CPU1 is
actively polling.  In the same window, a delayed cs_ne_rx_rearm() can also
bypass a defer backoff or port->rx_fault set by CPU1, or clear
NI_CPUXRAM_RXPKT_INTERRUPT concurrently with hardirq cs_ne_rx_irq() after
a later poll unmasked the IRQ, causing cs_ne_rx_irq() to read status 0 and
return IRQ_NONE.

[ ... ]

> +	/* Honor PAUSE from a fixed-link partner without generating it.
> +	 * All MACs share the source address prefix used for TX PAUSE.
> +	 */
> +	if (mode !=3D MLO_AN_FIXED || duplex !=3D DUPLEX_FULL || !port->fixed_r=
x_pause)
> +		val |=3D NI_MAC_RX_FLOW_DISABLE;

[ ... ]

> +	/* An asym-pause-only partner can send PAUSE on a fixed link. */
> +	fixed_link =3D of_get_child_by_name(np, "fixed-link");
> +	port->fixed_rx_pause =3D of_property_read_bool(fixed_link, "asym-pause"=
) &&
> +			       !of_property_read_bool(fixed_link, "pause");
> +	of_node_put(fixed_link);

[ ... ]

> +	port->phylink_config.mac_capabilities =3D MAC_10 | MAC_100 | MAC_1000FD;

[Severity: Low]
Can cs_ne_mac_link_up() enable RX PAUSE through phylink instead of
ignoring rx_pause?

Because port->phylink_config.mac_capabilities omits MAC_SYM_PAUSE and
MAC_ASYM_PAUSE even for an asym-pause-only fixed link,
phylink_get_fixed_state() resolves MLO_PAUSE_NONE, logs "flow control off"
on link-up, and reports no pause support via ethtool while hardware
actually honors RX PAUSE.  Setting MAC_SYM_PAUSE | MAC_ASYM_PAUSE for that
fixed-link case lets phylink resolve tx_pause=3Dfalse, rx_pause=3Dtrue (and
phylink already rejects runtime pause changes on MLO_AN_FIXED) so
cs_ne_mac_link_up(), link-up logs, and ethtool stay consistent.

Manually reading the fixed-link child node also misses the legacy 5-cell
fixed-link array binding handled by phylink_parse_fixedlink().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-b4-cs7542-=
ethernet-v10-0-d78a9c49c6e9@gmail.com?part=3D2
