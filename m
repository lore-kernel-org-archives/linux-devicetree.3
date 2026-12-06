Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597549;
	b=Y9rNsOqpYfu1qTLbNejj/DGLm80N4NsaDzrBz50UuXXlH2IUBdWrzh7jwe1rmTpZbhh0
	 wgwuJLvGn1262l6pRTHYLZ3HQzWopmEkB2eStZepvg2CK6maRoWiO8080xY2C14MhLhp6
	 Siun0lGBUTAElwl1O26Ji0gzEYscU460vYLxJ+13txxLW0oT8UPPLr3QMFVPoviFGdxwK
	 LiWLSlubXbwo1FqIHPLmKqspEn8/3W8RYKvUPfQqhn2yC2yrW46NF6O/agC3W6ESgXipq
	 qlXglA9uvdQfzxtW8r33hH/FtaIQyRYnxfBkvtS9Vcbb41CGJBieBFOEE8FnCaVHGVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597549;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=q24kyBtjCMQ06wcFXQ0ju07DQr6QJKmXqE9+a/MeGoI=;
	b=GJY5pxmUESXgljGMUmedih884CG1AYk8GjjuSJZoqAllAHhQc5GVosC+4B55FyNRTIWq
	 JaWMb+b/y4gyS/FjmrXVLx/dCWA8ZV+Sh+2BTQiA9pLxPAmkRRrRYoW/A9xecxwPP6j3u
	 o8T6xaMeekaJSne5vADPkjEP99cx3XE90ELujE1dypQvhuusSU7T558QmJn+aTNf6rPMH
	 a42FtlsNBj+TcxVQ0DlOi1c9+B0FQ4edsPxF1/srqmJ7BKBIXb+up1vghfqQeiULNQ2Y7
	 u4+Z8TAPl3LjmwbXcjy6njJJZAFaNFbfHkzbSWMveFdNsRLbH81g871SqoTa1LvQEbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a5AHF6DB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18B85606A31F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 22:52:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a5AHF6DB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9146E1F0092B;
	Sun,  6 Dec 2026 22:52:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597548;
	bh=q24kyBtjCMQ06wcFXQ0ju07DQr6QJKmXqE9+a/MeGoI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a5AHF6DBpAbRcHYGsrGP3F1Xv4MGkhF5f9ZZ3ZrWXSKMC87ah7vNez8LAb+gPIZOU
	 3bEc6UNpTsaQFFZMn+Tm/VcVGweAkkNfAop7yBuV54WL++1OOpmQEqoWzVpU6vrPJL
	 bRVapQsyBrAYF1MN8F7GtXl383N+sCXjG6wCkNze6EprXHSz+nGI9lkI/A63tazedB
	 ZwSpgD6Ope5V3b7jcBJxVFL8378DXp9YLh/2deVx4RLBH76ZAgHLlrMTWuF5qHTZ9l
	 Ir0w6NjS+N8jFippKhkUvJLSmvuwdZzEdlcYJJcwbaLYs3HAJQltYX+GLeFd+ctyeH
	 gRHGaqaJEmCxQ==
Message-ID: <sashiko-outbox-252979@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 4/5] net: ethernet: add HPE GXP UMAC driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michal Gorlas" <michal.gorlas@9elements.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261205-umac-v1-4-0796aa6e51c7@9elements.com>
References: <20261205-umac-v1-0-0796aa6e51c7@9elements.com>
 <20261205-umac-v1-4-0796aa6e51c7@9elements.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 22:52:28 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] net: gxp_umac: missing memory barriers on lockless TX ring
  indices
- [Medium] net: gxp_umac: missing TX doorbell write on drop paths in
  umac_start_xmit()
- [Medium] net: gxp_umac: missing netif_device_present() check in
  umac_tx_timeout_task()
- [Medium] net: gxp_umac: missing synchronize_irq() before MAC reset in
  timeout task
- [Medium] net: hpe: umac_rx() pulls only ETH_HLEN, defeating ARM32 GRO
  frag0 fast path
- [Low] net: gxp_umac: NC-SI netdev registered with carrier initially on
- [Low] net: gxp_umac: redundant umac_free_rings() devm action causes
  extra MAC resets
--

commit 9d6097822911d232ca3eeaf3f2bbdcb52689a9ad
Author: Michal Gorlas <michal.gorlas@9elements.com>

net: ethernet: add HPE GXP UMAC driver

This commit adds the HPE GXP UMAC Ethernet driver for ProLiant Gen10/Gen11
BMCs, supporting SGMII via a phylink PCS, NC-SI sideband management, and
NAPI with a page_pool-based RX ring.

> diff --git a/drivers/net/ethernet/hpe/gxp_umac.c b/drivers/net/ethernet/h=
pe/gxp_umac.c
> new file mode 100644
> index 0000000000000..4e417cb75720a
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
> +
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
> +
> +	idx =3D cur % UMAC_MAX_TX_DESC_ENTRIES;
> +	umac->tx_skb[idx] =3D skb;
> +	umac->tx_dma[idx] =3D dma;
> +
> +	ptxdesc =3D &umac->tx_descs->entrylist[idx];
> +	ptxdesc->dmaaddress =3D cpu_to_le32(dma);
> +	ptxdesc->count =3D cpu_to_le16(skb->len);
> +	ptxdesc->cksumoffset =3D cpu_to_le32(0);
> +
> +	skb_tx_timestamp(skb);
> +	netdev_tx_sent_queue(txq, skb->len);
> +
> +	dma_wmb();
> +	WRITE_ONCE(ptxdesc->status, cpu_to_le16(UMAC_RING_ENTRY_HW_OWN));
> +
> +	WRITE_ONCE(umac->tx_cur, cur + 1);
> +	netif_txq_maybe_stop(txq, umac_tx_avail(umac), 1,
> +			     UMAC_MAX_TX_DESC_ENTRIES / 4);
> +
> +	if (!netdev_xmit_more() || netif_xmit_stopped(txq))
> +		writel(0, umac->base + UMAC_RING_PROMPT);
> +
> +	return NETDEV_TX_OK;
> +}

[Severity: Medium]
Can the early drop paths in umac_start_xmit() leave previously queued TX
descriptors unprompted when ending a netdev_xmit_more() batch?

When earlier skbs in a dev_hard_start_xmit() batch skip the UMAC_RING_PROMPT
write because netdev_xmit_more() is true, if the final skb hits
skb_put_padto(), the UMAC_MAX_FRAME_SIZE check, dma_mapping_error(), or the
NETDEV_TX_BUSY path, it returns without writing UMAC_RING_PROMPT.

Those queued packets then stall in the TX ring until another packet is sent
or a TX timeout fires.  Writing UMAC_RING_PROMPT on those exit paths when
!netdev_xmit_more() || netif_xmit_stopped(txq) avoids stranding the batch.

[ ... ]

> +		skb =3D napi_alloc_skb(&umac->napi, ETH_HLEN);
> +		if (unlikely(!skb))
> +			goto drop;
> +
> +		if (unlikely(umac_rx_refill(umac, umac->rx_cur))) {
> +			napi_consume_skb(skb, budget);
> +			goto drop;
> +		}
> +
> +		page_pool_dma_sync_for_cpu(umac->page_pool, page, offset, len);
> +		skb_add_rx_frag(skb, 0, page, offset, len, UMAC_RX_BUF_SIZE);
> +		skb_mark_for_recycle(skb);
> +		__pskb_pull_tail(skb, ETH_HLEN);
> +
> +		skb->protocol =3D eth_type_trans(skb, ndev);

[Severity: Medium]
Does pulling only ETH_HLEN here defeat the GRO frag0 fast path on ARM32?

ARCH_HPE is ARM32 where NET_IP_ALIGN is 2, and page_pool_dev_alloc_frag()
returns a 4-byte-aligned offset.  After __pskb_pull_tail(skb, ETH_HLEN) and
eth_type_trans(), skb_headlen(skb) is 0 and skb_frag_off(frag0) is 2 mod 4,
which always fails the check in skb_gro_reset_offset():

net/core/gro.c:skb_gro_reset_offset() {
	...
	if (pinfo->nr_frags && skb_frag_page(frag0) &&
	    !PageHighMem(skb_frag_page(frag0)) &&
	    (!NET_IP_ALIGN || !((skb_frag_off(frag0) + nhoff) & 3))) {
		NAPI_GRO_CB(skb)->frag0 =3D skb_frag_address(frag0);
	...
}

With frag0_len left at 0, every received IP/TCP packet falls back to
skb_gro_header_slow() and triggers repeated __pskb_pull_tail() calls.
Copying headers directly into the linear head (e.g., via eth_get_headlen())
before attaching the remaining payload keeps them aligned for GRO.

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

[Severity: High]
Are paired memory barriers missing on the lockless TX ring indices tx_cur a=
nd
tx_done?

In umac_start_xmit(), dma_wmb() precedes setting UMAC_RING_ENTRY_HW_OWN in
ptxdesc->status, but nothing orders that store before WRITE_ONCE(umac->tx_c=
ur,
cur + 1).  In umac_tx_done(), READ_ONCE(umac->tx_cur) is followed by
READ_ONCE(ptxdesc->status) without an acquire barrier:

CPU0 (umac_start_xmit)            CPU1 (umac_tx_done)
ptxdesc->status =3D HW_OWN
umac->tx_cur =3D cur + 1
                                  cur =3D READ_ONCE(umac->tx_cur)
                                  status =3D READ_ONCE(ptxdesc->status)
                                    (sees stale HW_OWN =3D=3D 0)
                                  dma_unmap_single(...)  <-- DMA UAF
                                  napi_consume_skb(skb, ...)

On weakly-ordered SMP systems, umac_tx_done() can observe the new tx_cur wi=
th
stale HW_OWN =3D=3D 0 and unmap and free an in-flight skb while the MAC is =
about
to DMA from it.

The reverse direction on tx_done has the same gap: umac_tx_done() publishes
tx_done with WRITE_ONCE() after reading tx_dma[idx] and clearing tx_skb[idx=
],
while umac_start_xmit() reads tx_done with READ_ONCE() before reusing the
slot.  This allows slot corruption or a NULL pointer dereference on skb->le=
n.

Using paired smp_store_release() and smp_load_acquire() on tx_cur and tx_do=
ne
(with ordering for the DMA-coherent status store) closes both races.

[ ... ]

> +static void umac_tx_timeout_task(struct work_struct *work)
> +{
> +	struct net_device *ndev;
> +	struct umac_priv *umac;
> +
> +	umac =3D container_of(work, struct umac_priv, tx_timeout_task);
> +	ndev =3D umac->ndev;
> +
> +	rtnl_lock();
> +
> +	if (!netif_running(ndev))
> +		goto unlock;

[Severity: Medium]
Should umac_tx_timeout_task() also check !netif_device_present(ndev) here?

When recovery fails and jumps to fail:, netif_device_detach(ndev) clears
__LINK_STATE_PRESENT while netif_running(ndev) stays true.  If a second
tx_timeout_task was re-queued while the first was waiting on cfg_lock (for
example from umac_mac_link_up() after umac_set_link() fails), it will
re-enable NAPI, IRQs, and the TX queue without re-attaching the device.

That leaves the interface actively running while detached, so later
umac_mac_link_up() calls and RX mode updates are silently skipped until the
interface is manually brought down and back up.

> +	mutex_lock(&umac->cfg_lock);
> +
> +	netdev_err(ndev, "restarting after TX timeout\n");
> +	napi_disable(&umac->napi);
> +	netif_tx_disable(ndev);
> +	umac_irq_disable(umac);
> +	umac_channel_disable(umac);
> +	umac_drop_tx(umac);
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
Is synchronize_irq(ndev->irq) missing between umac_irq_disable() and
umac_drop_tx()?

umac_drop_tx() asserts umac->rst for 10-20 ms without synchronizing against
an already-running umac_interrupt():

CPU0 (umac_tx_timeout_task)       CPU1 (umac_interrupt)
                                  readl(UMAC_INTERRUPT)
umac_irq_disable(umac)
umac_drop_tx(umac)
  reset_control_assert(umac->rst)
  usleep_range(10000, 20000)
                                  umac_irq_disable(umac)  <-- MMIO in reset
                                  napi_schedule(&umac->napi)

An in-flight handler can touch UMAC_INTERRUPT while the MAC is held in rese=
t,
risking a bus hang or external abort on ARM.  On the fail: path, that delay=
ed
napi_schedule() can also run umac_poll() after napi_enable() and re-enable
IRQs on the detached device.

Calling synchronize_irq(ndev->irq) right after umac_irq_disable() closes bo=
th
races.

[ ... ]

> +	if (umac->use_ncsi) {
> +		umac->speed =3D SPEED_100;
> +		umac->duplex =3D DUPLEX_FULL;
> +		umac->link =3D true;
> +		return 0;
> +	}

[Severity: Low]
Is netif_carrier_off(ndev) missing before devm_register_netdev() on the NC-=
SI
path?

For PHY-mode instances, phylink_create() calls netif_carrier_off(), whereas
NC-SI returns early here and registers ndev with carrier initially on.  The
interface then reports link up while administratively down before its first
open, and the initial netif_carrier_on() in umac_open() becomes a no-op.

[ ... ]

> +	ret =3D umac_alloc_rings(ndev);
> +	if (ret)
> +		return dev_err_probe(&pdev->dev, ret,
> +				     "failed to allocate rings\n");
> +
> +	ret =3D devm_add_action_or_reset(&pdev->dev, umac_free_rings, umac);
> +	if (ret)
> +		return ret;

[Severity: Low]
Is the umac_free_rings() devm action redundant here?

umac_alloc_rings() only allocates devm-managed descriptors, while page_pool
and the TX/RX buffers are managed strictly by umac_open() and umac_stop().
Keeping umac_free_rings() triggers an unnecessary 10-20 ms MAC reset in
umac_drop_tx() on every deferred probe and a duplicate reset on unbind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-umac-v1-0-=
0796aa6e51c7@9elements.com?part=3D4
