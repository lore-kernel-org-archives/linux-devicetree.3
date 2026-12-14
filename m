Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270747;
	b=FEFio0PIbmH0CyOyY2e8MpA7Py5a06DSk0djsT04RuRs/V4jrOYqadWOB3Ge/kPW0T4Y
	 B1Zkt7/hsdC1AerzhH6gHGLkaQq+7zDD4mBrw19ObyAd8L6whgT8X0ZLw7K1+elp87G1y
	 o+yrFYsHnFeXo74HzEVWIIespF+adabmAEerVuodr/YVir15KCm8/bAQ310YBh6htoLuf
	 g1M7OYvjcJXuaJYqMDVi4zL6ah8Ouiv5ZoXEhdms7ooqT56PeGEajH+qcmbAp0xUQyJS0
	 vS0fBeRkqb/sFJlcq8FsAOvpUm5xtHXvbCm5In/liOA6r/eTIX14ls5N8GIctJcxoIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270747;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+/sl2qOepaxSdf/a5jYLL8KJjWPUJo2u+aEpsNr/gBQ=;
	b=Trea7A+zNz1Q/pvrxc1J+Wq0NA6SxnOVHWpbVeuaOVSycJqosFl3WaOfUo6i67aU110V
	 +cIY479uCECRRSO3EPjENgVGT9RX12hTeMklUQFnkpjvde5X3tbG+aYvtbBnOiu5f1mXd
	 e0M7Y9NzfnYCbuRaN8xPaqh5bW/6AitcnlVJ2LVfUrAmT3UOuaKtElu5RXq/9vyylD3e9
	 zyMv4h1mkteIHnhrtxVjXtPCGdNZGT3E4V70XtbrJM+nuve6mL0MqtfpOgY08I2VIXqM4
	 CH+N/yjdySJFOyNXmutztjfGWHy012TVK0ZaZteT07UHGhMevaEvt8NoVFMt9ugBAjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fdWnwlBX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0507F606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 17:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fdWnwlBX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 970061F00936;
	Mon, 14 Dec 2026 17:52:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797270746;
	bh=+/sl2qOepaxSdf/a5jYLL8KJjWPUJo2u+aEpsNr/gBQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fdWnwlBXPq1HDySIkdm7r3Qg6rlArjb2y3THVBWEqP5185I+22oSD6tS/1ai9Tk/v
	 DM2SGeUnFzHelfk3drS9+RnsN3KYRSL/oS2qFDIUNyM5iYjWOGbqPQGfC/fhH/HPFY
	 g0vFb2+pa32Uz3Ybyqb6WA17IVqVc6H+/6jF8nq0aPJay+ZVedsx78Uo1rz0INvXUz
	 e5szVAHS1nsfTsXON5VLsE3NGhCPFyirHAGDvP5UmewAg45pVLEGqG9gD3Dc0u7RLo
	 Cn5wtmN5gSImHZgVM72P3VUXVghz8PhQmh9UddAxrvvRTdIvoogzu0zYePPatQHDhp
	 FgfkhWvgG5Uig==
Message-ID: <sashiko-outbox-269207@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v16 2/3] net: cortina: Add CS7542 CPU network
 datapath
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-b4-cs7542-ethernet-v16-2-0cf059deb94b@gmail.com>
References: <20261213-b4-cs7542-ethernet-v16-0-0cf059deb94b@gmail.com>
 <20261213-b4-cs7542-ethernet-v16-2-0cf059deb94b@gmail.com>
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
Date: Mon, 14 Dec 2026 17:52:21 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] net: cortina: DMA_FROM_DEVICE discards __GFP_ZERO in
  cs_ne_rx_refill()
- [Medium] net: cortina: cs_ne_drain() disables CPUXRAM TX before
  DMA_LSO_TXQ drain
- [Medium] net: cortina: napi_complete_done() on 16 us RX settle breaks
  GRO and timers
- [Medium] net: cortina: redundant per-packet and double ktime_get() in
  cs_ne_rx_poll()
- [Low] net: cortina: false sharing between txq tail and RX refill
  fields in cs_ne
- [Low] net: cortina: per-buffer rx_pool lock churn in
  cs_ne_rx_kick_locked()
- [Low] net: cortina: clearing rx_batch_due on XR_OWNERSHIP adds extra
  16 us wait
- [Low] net: cortina: CS7542_ETHERNET depends on undefined
  ARCH_CORTINA_ACCESS
--

commit 9fea0ddfe191a76b6522e122f84943aab7e724da
Author: Fil Dunsky <filipp.dunsky@gmail.com>

net: cortina: Add CS7542 CPU network datapath

This commit adds the Cortina CS7542 network engine driver with phylink,
per-port RX NAPI, and a shared coherent TX ring.

> diff --git a/drivers/net/ethernet/cortina/Kconfig b/drivers/net/ethernet/=
cortina/Kconfig
> index aaf9e294b70b9..b933adf608ad2 100644
> --- a/drivers/net/ethernet/cortina/Kconfig
> +++ b/drivers/net/ethernet/cortina/Kconfig
> @@ -20,4 +20,18 @@ config GEMINI_ETHERNET
>  	help
>  	  This driver supports StorLink SL351x (Gemini) dual Gigabit Ethernet.
> =20
> +config CS7542_ETHERNET
> +	tristate "Cortina CS7542 network engine"
> +	depends on ARCH_CORTINA_ACCESS || COMPILE_TEST

[Severity: Low]
Is ARCH_CORTINA_ACCESS defined anywhere in the tree?  Because it is
undefined, this dependency collapses to COMPILE_TEST and prevents
CS7542_ETHERNET from being selected in normal ARM builds, unlike
PINCTRL_CS7542 and RESET_CS7542.

> diff --git a/drivers/net/ethernet/cortina/cs752x_ne.c b/drivers/net/ether=
net/cortina/cs752x_ne.c
> new file mode 100644
> index 0000000000000..9f2331ee21eb9
> --- /dev/null
> +++ b/drivers/net/ethernet/cortina/cs752x_ne.c

[ ... ]

> +	struct cs_ne_txq txq;
> +	struct list_head rx_pending[CS_NE_PORTS];
> +	unsigned long rx_pending_pools;
> +	unsigned int rx_next_pool;
> +	/* Nested inside rx_lock only when handing a buffer to the QM. */
> +	struct cs_ne_rx_pool rx_pool[CS_NE_PORTS];
> +	/* Serializes pending lists, FIFO writes and refill work. */
> +	spinlock_t rx_lock;

[Severity: Low]
Can placing rx_pending[], rx_pending_pools, and rx_next_pool right after
txq cause cacheline false sharing with txq's tail fields?  On SMP
bidirectional traffic, updating these RX refill fields every
CS_NE_RX_PUBLISH_BATCH packets bounces the cacheline shared with
txq.timer and its status flags, and separating them from rx_lock by the
cacheline-aligned rx_pool[] array adds an extra cacheline touch per
refill batch.  Moving them next to rx_lock after rx_pool[] avoids both.

[ ... ]

> +static void cs_ne_qm_push_buffer(struct cs_ne *ne, struct cs_ne_rx_buf *=
buf)
> +{
> +	lockdep_assert_held(&ne->rx_lock);
> +	guard(spinlock)(&ne->rx_pool[buf->pool].lock);
> +	list_del_init(&buf->pending);
> +	buf->state =3D CS_NE_RX_HW;
> +	qm_wr(ne, QM_CPU_PATH_LINUX_SDRAM_ADDR(buf->pool), lower_32_bits(buf->d=
ma));
> +}

[ ... ]

> +		pool =3D find_next_bit(&ne->rx_pending_pools, CS_NE_PORTS,
> +				     ne->rx_next_pool);
> +		if (pool =3D=3D CS_NE_PORTS)
> +			pool =3D __ffs(ne->rx_pending_pools);
> +
> +		buf =3D list_first_entry(&ne->rx_pending[pool], struct cs_ne_rx_buf,
> +				       pending);
> +		cs_ne_qm_push_buffer(ne, buf);
> +		slots--;
> +		budget--;
> +		if (list_empty(&ne->rx_pending[pool]))
> +			ne->rx_pending_pools &=3D ~BIT(pool);
> +		ne->rx_next_pool =3D (pool + 1) % CS_NE_PORTS;

[Severity: Low]
Does calling cs_ne_qm_push_buffer() and rotating rx_next_pool on every
single buffer cause unnecessary rx_pool[].lock churn?  Even when only
one port has pending buffers, refilling a batch acquires and releases
the same pool lock once per buffer, and with concurrent multi-port RX on
different CPUs, 1-buffer alternation repeatedly bounces the remote
port's rx_pool[].lock away from cs_ne_rx_claim().  Batching multiple
pushes per pool under a single lock acquisition would reduce this
contention.

[ ... ]

> +		buf->page =3D alloc_page(GFP_KERNEL | __GFP_ZERO);
> +		if (!buf->page)
> +			goto free_buf;
> +		buf->cpu =3D page_address(buf->page);
> +		if (!buf->cpu)
> +			goto free_page;
> +		buf->dma =3D dma_map_page(ne->dev, buf->page, 0, CS_NE_RX_BUF_SIZE,
> +					DMA_FROM_DEVICE);

[Severity: Medium]
Does dma_map_page() with DMA_FROM_DEVICE discard the zeroes written by
__GFP_ZERO on non-coherent ARMv7?  On ARM, arch_sync_dma_for_device()
maps DMA_FROM_DEVICE to v7_dma_inv_range() and outer_inv_range(), which
invalidate cache-line-aligned pages without cleaning dirty lines to
DRAM.  If hardware writes fewer bytes than reported or DMA lags behind
descriptor visibility, cs_ne_rx_copy() can read stale prior page
contents from DRAM instead of zeroes.  To push the zeroes to memory
first, the page needs a DMA_TO_DEVICE or DMA_BIDIRECTIONAL sync before
DMA_FROM_DEVICE use.

[ ... ]

> +		if (!port->rx_batch_due) {
> +			port->rx_batch_end =3D wr;
> +			port->rx_batch_due =3D ktime_add_us(ktime_get(), CS_NE_RX_SETTLE_US);
> +		}
> +		if (ktime_before(ktime_get(), port->rx_batch_due)) {
> +			retry_at =3D port->rx_batch_due;
> +			break;
> +		}

[Severity: Medium]
Can cs_ne_rx_poll() avoid calling ktime_get() on every packet in an
already-settled batch, as well as twice back-to-back when arming a new
rx_batch_due?  Once ktime_get() passes rx_batch_due for the current
rx_batch_end snapshot, CLOCK_MONOTONIC cannot move backwards, yet every
remaining packet in the batch repeats the clocksource read.  Tracking
whether the current batch has settled and breaking immediately in the
!port->rx_batch_due branch eliminates both redundant reads.

> +		desc =3D ne->xram + rd * 8;
> +		w1 =3D readl(desc + 4);
> +		if (w1 & XR_OWNERSHIP) {
> +			port->rx_batch_due =3D 0;
> +			if (port->rx_owned_polls < CS_NE_RX_OWN_POLLS) {
> +				port->rx_owned_polls++;
> +				retry_at =3D ktime_add_us(ktime_get(), CS_NE_RX_SETTLE_US);
> +			} else {
> +				if (port->rx_owned_polls =3D=3D CS_NE_RX_OWN_POLLS) {
> +					DEV_STATS_INC(port->ndev, rx_fifo_errors);
> +					port->rx_owned_polls++;
> +				}
> +				retry_at =3D ktime_add_ms(ktime_get(), 1);
> +			}
> +			break;
> +		}

[Severity: Low]
Does clearing port->rx_batch_due here force every XR_OWNERSHIP retry to
wait an extra 16 us before re-checking w1?  When the rx_retry hrtimer
fires, cs_ne_rx_poll() sees !port->rx_batch_due, arms a fresh 16 us
deadline, and breaks without reading desc + 4, adding a second hrtimer
and NAPI cycle to every ownership stall.  Setting port->rx_batch_due =3D
retry_at while keeping port->rx_batch_end unchanged avoids the extra
wait.

[ ... ]

> +		if (rd =3D=3D wr) {
> +			port->rx_batch_due =3D 0;
> +			if (done < budget) {
> +				wr =3D cs_ne_rx_wr(port);
> +				fault =3D !cs_ne_rx_in_ring(port, wr);
> +			}
> +		}

[ ... ]

> +	if (done < budget) {
> +		/* ndo_stop waits for the IRQ rearm after releasing NAPI ownership. */
> +		rcu_read_lock();
> +		if (napi_complete_done(napi, done))
> +			cs_ne_rx_rearm(port, seq, rd, retry_at);
> +		rcu_read_unlock();
> +	}

[Severity: Medium]
Does calling napi_complete_done() on every 16 us settling break defeat
GRO and create an hrtimer storm at 1 Gbps?  At line rate, only 1-2
1500-byte frames arrive per 16 us window; when rd =3D=3D wr re-reads wr, the
next iteration arms a new 16 us deadline and exits with done < budget.
With the default gro_flush_timeout of 0, napi_complete_done() flushes
GRO immediately after 1-2 packets and schedules port->rx_retry, driving
40k-60k hrtimer/NAPI/rx_irq_lock cycles per second per port.  In
addition, cs_ne_rx_poll() calls cs_ne_tx_reap() even on 0-packet
settling polls, adding contention on the global txq.lock.

[ ... ]

> +	if (!ni) {
> +		for (i =3D 0; i < CS_NE_PORTS; i++)
> +			ni_rmw(ne, NI_ETH_MAC_CONFIG0(i), NI_MAC_RX_EN, 0);
> +		ni_rmw(ne, NI_CPUXRAM_CFG, NI_CPUXRAM_PKT_DIS_MASK,
> +		       NI_CPUXRAM_PKT_DIS_MASK);
> +		ni_rd(ne, NI_CPUXRAM_CFG);
> +	}
> +
> +	if (!dma && (readl(ne->dma + DMA_LSO_TXDMA_CONTROL) & DMA_ENABLE)) {
> +		for (i =3D 0; i < CS_NE_LSO_TX_QUEUES; i++) {
> +			if (!(readl(ne->dma + DMA_LSO_TXQ_CONTROL(i)) & DMA_ENABLE))
> +				continue;
> +			head =3D readl(ne->dma + DMA_LSO_TXQ_WPTR(i)) & DMA_PTR_MASK;
> +			ret =3D cs_ne_wait_tx(ne, i, head);
> +			if (ret)
> +				return ret;
> +			writel(0, ne->dma + DMA_LSO_TXQ_CONTROL(i));
> +		}
> +	}

[Severity: Medium]
Can setting NI_CPUXRAM_PKT_DIS_MASK here block the subsequent
DMA_LSO_TXQ drain?  NI_CPUXRAM_PKT_DIS_MASK asserts TX0/TX1 disable bits
(bits 9:10) alongside NI_CPUXRAM_RX_PKT_DIS, even though MAC TX is left
enabled and cs_ne_xram_init() enables CPUXRAM TX0 for the DMA-LSO
datapath.  If pending TX descriptors rely on CPUXRAM TX0 to retire,
cs_ne_wait_tx() will time out, failing probe or leaving ne->dma_pinned
set on teardown.  Setting only NI_CPUXRAM_RX_PKT_DIS before draining
DMA_LSO_TXQ and disabling TX0/TX1 afterward avoids this ordering hazard.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-b4-cs7542-=
ethernet-v16-0-0cf059deb94b@gmail.com?part=3D2
