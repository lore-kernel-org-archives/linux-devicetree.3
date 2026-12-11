Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028682;
	b=KjH7uVif3eQs15BnT8dkAlSndta/sE+52FcFIJsaMpTTutG6mXjTlrV8Paw44IdZO/eY
	 oICkGnQqcDY8jb069k3jz+EhT6glp1XnpW4uTbmZoZ5andMFgtRhtlNVJNIwUb81rG3Ks
	 OVct8IgL9E+PK26IRuceTbGcJ1czSFAjvshNB2idvkUmbc/xTPgJWVxTzRhXtCWC3Hx96
	 HAU8RZF4+qj7G1roPOf4q6TbktknEXKg+iHl0i3r7Ch8fr1Z2w7MmSYIT8QTf9OTzX9VM
	 Pz3zguQEo+ZNI5ZRI74zx+uKnWlwyewjwFqJNIBjP+kd9nGKgpvAkxBlE1xOZAx1uRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028682;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DBJ/QLjQ+McfHiyTKBvP9Ly4jb6q4zBiKXVqa2pQpjM=;
	b=jM0j8zsiL9KlQWHTGRB2uBLflA36BAUAkPbEoQjPGDiJuznr90bF4bBabHtA2IGjwH8w
	 LqicQdBCwXV3qvwJy9df3rczLnkSOPatUJvVUtfaxsK8P+pYIZieQzG1YyHwLt4BnrWLZ
	 birop18VK0nkIwS6FwN/agilmx4YsKJFTko7O4WuHhLOtn6b52Rbrij3/vnM78tEVgQ0S
	 QmUacBfaGBzEUZnJe7B+5f/psNSHFFQa6SRZ0i84dqB5tKYPT2BG+nNemGqZNf1i4iMDg
	 57zqMJXFQ8TUlratKcxxGOLbNqIyX2z4kYMI048TD2RTFArbKnbD9FDsx3vSDSgHLMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZ30xfud;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7FFD606A329
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 22:38:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZ30xfud
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ACF41F01564;
	Fri, 11 Dec 2026 22:38:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797028682;
	bh=DBJ/QLjQ+McfHiyTKBvP9Ly4jb6q4zBiKXVqa2pQpjM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NZ30xfudinHWpJKyamtzApc+/NBM43BU/tZ9S4nRKN/TNoxbzgzrH/ktSWMjS8aZK
	 SwNRFjqt9fiIkIz6k9uZywmp7V6Rew/qFlF+8gnj0Xzoo+yXDVh5Yl8LwHjEiT26AY
	 dMXgW7k5kypvsywJBG9shDqtzN9qAhMbh5QGbI4sl/JlOp6tZzvkLTSDFuCb4LKTxy
	 CufN/10hegp7IU+7aVmGd5GALzsbFLu19h54gW9fC+vDL92hUbbmLFy4xoOp/nRrH9
	 57QczkGcCwSpL+zS+naiEuP/BFAUz6eA2lKflz0wcpopQ0Vh6IZXVUXMkLog/0+gYi
	 1SOyip2eLCsMw==
Message-ID: <sashiko-outbox-264689@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 4/5] net: ethernet: add HPE GXP UMAC driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michal Gorlas" <michal.gorlas@9elements.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-umac-v2-4-a046cb62323c@9elements.com>
References: <20261210-umac-v2-0-a046cb62323c@9elements.com>
 <20261210-umac-v2-4-a046cb62323c@9elements.com>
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
Date: Fri, 11 Dec 2026 22:38:01 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] net: hpe: missing memory barriers on lockless TX ring indices
- [Medium] net: hpe: missing TX doorbell write on drop paths in
  umac_start_xmit()
- [Medium] net: hpe: missing synchronize_irq() before MAC reset in
  umac_tx_timeout_task()
- [Medium] net: hpe: raw netif_stop_queue() on full TX ring in
  umac_start_xmit()
- [Low] net: hpe: NC-SI net_device registered with carrier initially on
--

commit 27980dae22d74985533b0d9bcc7fcf2a771eb9a8
Author: Michal Gorlas <michal.gorlas@9elements.com>

net: ethernet: add HPE GXP UMAC driver

This commit adds the Ethernet MAC driver for the HPE GXP BMC SoC, supporting
SGMII via an internal phylink PCS, NC-SI sideband management, and
page_pool-based NAPI RX.

> diff --git a/drivers/net/ethernet/hpe/gxp_umac.c b/drivers/net/ethernet/h=
pe/gxp_umac.c
> new file mode 100644
> index 0000000000000..d5354f80aab4d
> --- /dev/null
> +++ b/drivers/net/ethernet/hpe/gxp_umac.c

[ ... ]

> +static netdev_tx_t umac_start_xmit(struct sk_buff *skb, struct net_devic=
e *ndev)
> +{
> +	struct netdev_queue *txq =3D netdev_get_tx_queue(ndev, 0);
> +	struct umac_priv *umac =3D netdev_priv(ndev);
> +	struct device *dev =3D &umac->pdev->dev;
> +	struct umac_tx_desc_entry *ptxdesc;
> +	unsigned int cur =3D umac->tx_cur;
> +	unsigned int idx;
> +	dma_addr_t dma;
> +
> +	if (unlikely(cur - READ_ONCE(umac->tx_done) >=3D
> +		     UMAC_MAX_TX_DESC_ENTRIES)) {
> +		netif_stop_queue(ndev);
> +		netdev_warn_once(ndev, "Tx Ring full when queue awake!\n");
> +		return NETDEV_TX_BUSY;
> +	}

[Severity: Medium]
Can calling netif_stop_queue() here lose a wakeup from umac_tx_done()?

umac_start_xmit() and umac_tx_done() use netif_txq_maybe_stop() and
netif_txq_completed_wake(), which do not prevent a false wakeup when the
ring is full.  If umac_tx_done() drains the remaining descriptors before
netif_stop_queue() runs, no completions remain in flight to wake the queue:

CPU0 (umac_start_xmit)            CPU1 (umac_tx_done)
cur - tx_done >=3D MAX_TX_DESC
                                  reaps all remaining TX descriptors
                                  netif_txq_completed_wake()
                                    netif_tx_queue_stopped() =3D=3D false
netif_stop_queue(ndev)  <-- lost wakeup

Outbound traffic then stalls until the TX watchdog resets the MAC.  Using
netif_txq_try_stop(txq, umac_tx_avail(umac), UMAC_MAX_TX_DESC_ENTRIES / 4)
and proceeding if it returns -1 avoids the race.

> +	if (skb_put_padto(skb, ETH_ZLEN)) {
> +		DEV_STATS_INC(ndev, tx_dropped);
> +		return NETDEV_TX_OK;
> +	}
> +
> +	if (unlikely(skb->len > UMAC_MAX_FRAME_SIZE)) {
> +		dev_err_ratelimited(dev, "send data %u bytes > %u\n", skb->len,
> +				    UMAC_MAX_FRAME_SIZE);
> +		DEV_STATS_INC(ndev, tx_dropped);
> +		dev_kfree_skb_any(skb);
> +		return NETDEV_TX_OK;
> +	}
> +
> +	dma =3D dma_map_single(dev, skb->data, skb->len, DMA_TO_DEVICE);
> +	if (unlikely(dma_mapping_error(dev, dma))) {
> +		DEV_STATS_INC(ndev, tx_dropped);
> +		dev_kfree_skb_any(skb);
> +		return NETDEV_TX_OK;
> +	}

[Severity: Medium]
Will these early drop paths strand earlier TX descriptors in the ring when
ending a netdev_xmit_more() batch?

Later in umac_start_xmit(), UMAC_RING_PROMPT is skipped while
netdev_xmit_more() is true, relying on the last skb in the batch to ring the
doorbell.  If that final skb fails skb_put_padto(), exceeds
UMAC_MAX_FRAME_SIZE, or fails dma_map_single(), the earlier armed descripto=
rs
sit untransmitted until another TX or RX writes UMAC_RING_PROMPT.

Routing these drop paths through a shared exit that writes UMAC_RING_PROMPT
when !netdev_xmit_more() || netif_xmit_stopped(txq) prevents stranding the
batch.

[ ... ]

> +	dma_wmb();
> +	WRITE_ONCE(ptxdesc->status, cpu_to_le16(UMAC_RING_ENTRY_HW_OWN));
> +
> +	WRITE_ONCE(umac->tx_cur, cur + 1);

[ ... ]

> +static void umac_tx_done(struct net_device *ndev, int budget)
> +{
> +	struct netdev_queue *txq =3D netdev_get_tx_queue(ndev, 0);
> +	struct umac_priv *umac =3D netdev_priv(ndev);
> +	unsigned int cur =3D READ_ONCE(umac->tx_cur);
> +	struct umac_tx_desc_entry *ptxdesc;
> +	unsigned int done =3D umac->tx_done;
> +	unsigned int pkts =3D 0, bytes =3D 0;
> +	struct sk_buff *skb;
> +	unsigned int idx;
> +
> +	while (done !=3D cur) {
> +		idx =3D done % UMAC_MAX_TX_DESC_ENTRIES;
> +		ptxdesc =3D &umac->tx_descs->entrylist[idx];
> +
> +		if (le16_to_cpu(READ_ONCE(ptxdesc->status)) &
> +		    UMAC_RING_ENTRY_HW_OWN)
> +			break;
> +
> +		dma_rmb();
> +		skb =3D umac->tx_skb[idx];
> +		dma_unmap_single(&umac->pdev->dev, umac->tx_dma[idx], skb->len,
> +				 DMA_TO_DEVICE);
> +		pkts++;
> +		bytes +=3D skb->len;
> +		napi_consume_skb(skb, budget);
> +		umac->tx_skb[idx] =3D NULL;
> +		done++;
> +	}
> +
> +	if (!pkts)
> +		return;
> +
> +	WRITE_ONCE(umac->tx_done, done);

[Severity: Medium]
Are umac->tx_cur and umac->tx_done missing paired acquire/release barriers
between umac_start_xmit() and umac_tx_done()?

In umac_start_xmit(), nothing orders setting UMAC_RING_ENTRY_HW_OWN in
ptxdesc->status before WRITE_ONCE(umac->tx_cur, cur + 1), and umac_tx_done()
reads umac->tx_cur with plain READ_ONCE() before checking ptxdesc->status.
On weakly ordered SMP CPUs, umac_tx_done() can see the new tx_cur with stale
HW_OWN =3D=3D 0 and unmap and free the skb while the MAC is about to DMA-re=
ad it.

In the reverse direction, umac_tx_done() publishes umac->tx_done with plain
WRITE_ONCE() after reading tx_dma[idx] and clearing umac->tx_skb[idx] =3D N=
ULL,
while umac_start_xmit() reads umac->tx_done with plain READ_ONCE() before
reusing the slot.  Reordering that NULL store past the tx_done update
(including by the compiler under PREEMPT_RT) can clobber a new skb pointer
and cause a NULL pointer dereference on skb->len in a later completion.

Pairing smp_store_release() and smp_load_acquire() on both umac->tx_cur and
umac->tx_done (with appropriate ordering for DMA-coherent ptxdesc->status)
fixes both directions.

[ ... ]

> +	netdev_err(ndev, "restarting after TX timeout\n");
> +	napi_disable(&umac->napi);
> +	netif_tx_disable(ndev);
> +	umac_irq_disable(umac);
> +	umac_channel_disable(umac);
> +	if (umac_drop_tx(umac))
> +		goto fail;
> +
> +	umac_init_ring_descriptors(ndev);
> +	if (umac_init_hw(ndev))
> +		goto fail;
> +
> +	if (umac->link && umac_set_link(umac))
> +		goto fail;
> +
> +	napi_enable(&umac->napi);
> +	umac_irq_enable(umac);
> +	napi_schedule(&umac->napi);
> +
> +	netif_trans_update(ndev);
> +	netif_wake_queue(ndev);
> +
> +	mutex_unlock(&umac->cfg_lock);
> +	rtnl_unlock();
> +	return;
> +
> +fail:
> +	netif_device_detach(ndev);
> +	napi_enable(&umac->napi);

[Severity: Medium]
Should umac_tx_timeout_task() call synchronize_irq(ndev->irq) after
umac_irq_disable(umac)?

Without it, an in-flight umac_interrupt() can access UMAC_INTERRUPT while
umac_drop_tx() holds the controller in reset for 10-20 ms, risking a bus
hang or external abort on ARM:

CPU0 (umac_tx_timeout_task)       CPU1 (umac_interrupt)
                                  readl(UMAC_INTERRUPT) -> pending
umac_irq_disable(umac)
umac_drop_tx(umac)
  reset_control_assert(umac->rst)
  usleep_range(10000, 20000)
                                  umac_irq_disable(umac)
                                    readl/writel(UMAC_INTERRUPT)
                                      <-- MMIO while in reset

This can also happen on single-core GXP with threaded IRQs (threadirqs or
PREEMPT_RT), since request_irq() is called without IRQF_NO_THREAD.  On the
fail path, a delayed umac_interrupt() can also schedule NAPI after
napi_enable(), causing umac_poll() to re-enable IRQs on the detached device.

umac_mac_link_up() has a similar gap when it calls umac_irq_disable() before
umac_set_link() without synchronize_irq(ndev->irq).

[ ... ]

> +	if (umac->use_ncsi) {
> +		umac->speed =3D SPEED_100;
> +		umac->duplex =3D DUPLEX_FULL;
> +		umac->link =3D true;
> +		return 0;
> +	}

[Severity: Low]
Does the NC-SI path leave the net_device registered with carrier initially
on?

devm_alloc_etherdev() clears __LINK_STATE_NOCARRIER, and unlike the PHY path
(where phylink_create() calls netif_carrier_off()), neither umac_setup_phy()
nor ncsi_register_dev() clears carrier before devm_register_netdev().

As a result, the NC-SI interface reports link up while administratively down
until its first umac_stop(), and the initial netif_carrier_on() in
umac_open() becomes a no-op.  Calling netif_carrier_off(ndev) here makes
initial carrier state consistent with umac_stop().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-umac-v2-0-=
a046cb62323c@9elements.com?part=3D4
