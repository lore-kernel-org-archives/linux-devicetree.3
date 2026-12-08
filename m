Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745720;
	b=2lpqEMCs7Y0XhvZgLp566W4r+IAJD3jlLDKm21WaOMjIxGFmSRp9guxw5S4KqKQyFMJg
	 yMj+hKVIPJZ4QiatDDipaZiul377rOlBcIfW1mzFLgEmOpxDIOO480XvbX8dEOHK7nX0g
	 tkkkN/22bUA098rh2ZoQVbHcYQE0xxqNyoXfxtQW5IAc9fVod2/rmlzeTRw6l+VhlzNre
	 qNjlMG52tKCwgw4ddvF6Z4PGEVzQikZ9ldyXwbf4NaNYch8+TJpn8AseB5u7HV6DNdVRD
	 3KY+7UBiD+HedzVT9wm3+Odxv0QU3cFkkIUjKUQOyfnO+TpKmnkq0DnIQ2Fn/9tqZHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To;
	bh=43IoarIb05toxgNGmrdYtLuay66GEAdCmVvKC+yxbEY=;
	b=zhPx3HzXV63SubdjIwT7sODdcBS2b0nLRZjqteGZtqRQ0I0NVerAWJf78xbFqHzLx/pN
	 7P1H61XY16etB5PTETFkoKtSnyze5uASztiio3LsbXVxV9mLbp4y/MRC3sjRDV9xI3K3z
	 p1mPZDK8KgRxnVjmniCS6SnKictLIJbRtjKo8Wo+SzhbpMKjOBridZuB6bWP2ITm864zI
	 Sj9CIwf5gsXJoI1tzxFH0o9tmX5aKDgMBPRqJnr3VLUD8QP1LJwn6Urwyv79ldNxmIKDF
	 ykKkh2EEuPxTcAtzDkN+DQ36VqNyb6DaZG85BE4TysTa7M+u6Xnh5CLjoI/ONLmx6Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=GmdkkfbI;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0396C606A682
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 16:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0396C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=GmdkkfbI
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso5090745e87.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 08:01:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1796745717; x=1797350517; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=43IoarIb05toxgNGmrdYtLuay66GEAdCmVvKC+yxbEY=;
        b=GmdkkfbICjup2iXQM2U6Qtc3qTx3+ba/HTVhq6cpISdsP3UHxS2S+rcR5UrLSTWfbK
         NRibj8n5IL7NHeW1jMlL7VOyUdbJVQlQnpHIAjgiTQxpBHdB08YkSC4XWSsuWcb5pNUt
         sIgXD788LvJsYoUUdiAnQIdxkG+LDhh9qkbbgLzf8JH5jKG3NJT7Jn/KBlJ7OgUqYpK3
         5kj56gUfkWyyAr/YmTlJ5weKe69K9zMONtVga/j7YZUToF+/5pBfvdK9q067TcUa5P5b
         Ncg24JUBWaZ5++tJyzq0lcmKeo0mM5YqOfwREVmZfnvNDDLFNUh0LBidECfmx38PPxxO
         EJYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745717; x=1797350517;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=43IoarIb05toxgNGmrdYtLuay66GEAdCmVvKC+yxbEY=;
        b=vwI3iYWjtUXtFUMYPi/QiSdWhe9LIwtFa+84dGzhjZpXfTviPlJ+pc0pwoI2DNVq26
         R74yjAAIS7QVkkM94p5T+fMQhxlscWW8/1RzmlQBv7x9EPuuhKDrvsCxnB9l0TZU3lfp
         hHmO0C358kx75FBX9z+XoH0y1iQFFHg98c3WyuI8FWdb0ulHt0E6OMkkIPjQSrs6F2jL
         9pJqi0xDFjphFEk4HfD2m+6L9b4ujCCQQGnpIwLBfAVTqNkXMo+Psx46qNHG3Nw0d3Bm
         XVkwG2SqY9wa5EKiC32DnTLO8RNN3kfxfkZWL+nu+0l7Q699NqJUBoo/cv4xR67VPEIo
         D4zQ==
X-Gm-Message-State: AB4q+uFwgbwJNI0lrSXE075jYg+dCQv2fc9lNzub/1HjwqechDCAyvXh
	peoF36U9RtFMbc0gQN9isGNmjiYyPiK7AzNPhe79tX2FUErtCRJ5MQepjWaIDmI6QQ==
X-Gm-Gg: AZFdTZeJ5IaJwr2TEpkAJ+NxzVSVbNTqqhCIt6SBaRBspLcdhNPkw16M2hcObR5MJ82
	2xN7n3Fm5co34J7a65PGpg1uS7frJ0SEPGNEy3l03HXhRUN28D9y8t9HMnlhKiCUl3JKykDntM5
	BJuJm7JOdEWiJCVseMIrbNWTbmSr5xDkCeLmJ7wBG0X1o0eGsi5SXJSqp8LZuH13MdLXVNiDGkO
	uHM4wkiMnnXzWWOMiQCb2AOpnXvYQZQnGOTPnoftSgsXyLdR08cw78XmW/9gFUSeWWkr1Fvy0l5
	e+YC+dBldclYQaSgRPrkcGadxCX4IAqvQD4d53/xVVz40TooR9mubz9+ZMUGnfwt9alAAEKxnIl
	8JZbTCDOa/Od9NcgfT1aRwiixO07JaWI8BdDpl4fVPLWqmhUHqzBsT3pag0K15BX6cBSZO1E5sj
	ayJIPlLwVR5LKnqPRI5N18ys4ljt/YBNbn/9e7CvGDOvfwg1XbjbVeKc2TdaBebcYx04cLUS9eR
	wDBagONr9kQhinsey3pdAcknSEJsOhtbIB59dfDj0TMu6rfH3JE4nWbmxua1IaL53Qne43TE14G
	zo7RrikZD0Lm9k7HnLCDM65MKYy4jzIh5Dc=
X-Received: by 2002:a05:6512:3d93:b0:5c3:3a8b:9df with SMTP id 2adb3069b0e04-5c38616e9eemr3508058e87.32.1796745716778;
        Tue, 08 Dec 2026 08:01:56 -0800 (PST)
Received: from localhost ([151.241.171.99])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm8983261f8f.42.2026.12.08.08.01.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:01:56 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 17:01:54 +0100
Message-Id: <DNFH769M8WP6.1EM1J2EOVNSP5@9elements.com>
Cc: <devicetree@vger.kernel.org>, <robh@kernel.org>, <conor+dt@kernel.org>
Subject: Re: [PATCH net-next 4/5] net: ethernet: add HPE GXP UMAC driver
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: <sashiko-reviews@lists.linux.dev>
X-Mailer: aerc 0.22.0
References: <20261205-umac-v1-0-0796aa6e51c7@9elements.com>
 <20261205-umac-v1-4-0796aa6e51c7@9elements.com>
 <sashiko-outbox-252979@kernel.org>
In-Reply-To: <sashiko-outbox-252979@kernel.org>

On Sun Dec 6, 2026 at 11:52 PM CET, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 7 potential
> issues to consider:
> - [High] net: gxp_umac: missing memory barriers on lockless TX ring
>   indices
> - [Medium] net: gxp_umac: missing TX doorbell write on drop paths in
>   umac_start_xmit()
> - [Medium] net: gxp_umac: missing netif_device_present() check in
>   umac_tx_timeout_task()
> - [Medium] net: gxp_umac: missing synchronize_irq() before MAC reset in
>   timeout task
> - [Medium] net: hpe: umac_rx() pulls only ETH_HLEN, defeating ARM32 GRO
>   frag0 fast path
> - [Low] net: gxp_umac: NC-SI netdev registered with carrier initially on
> - [Low] net: gxp_umac: redundant umac_free_rings() devm action causes
>   extra MAC resets
> --
>
> commit 9d6097822911d232ca3eeaf3f2bbdcb52689a9ad
> Author: Michal Gorlas <michal.gorlas@9elements.com>
>
> net: ethernet: add HPE GXP UMAC driver
>
> This commit adds the HPE GXP UMAC Ethernet driver for ProLiant Gen10/Gen1=
1
> BMCs, supporting SGMII via a phylink PCS, NC-SI sideband management, and
> NAPI with a page_pool-based RX ring.
>
>> diff --git a/drivers/net/ethernet/hpe/gxp_umac.c b/drivers/net/ethernet/=
hpe/gxp_umac.c
>> new file mode 100644
>> index 0000000000000..4e417cb75720a
>> --- /dev/null
>> +++ b/drivers/net/ethernet/hpe/gxp_umac.c
>
> [ ... ]
>
>> +static netdev_tx_t umac_start_xmit(struct sk_buff *skb, struct net_devi=
ce *ndev)
>> +{
>> +	struct netdev_queue *txq =3D netdev_get_tx_queue(ndev, 0);
>> +	struct umac_priv *umac =3D netdev_priv(ndev);
>> +	struct device *dev =3D &umac->pdev->dev;
>> +	struct umac_tx_desc_entry *ptxdesc;
>> +	unsigned int cur =3D umac->tx_cur;
>> +	unsigned int idx;
>> +	dma_addr_t dma;
>> +
>> +	if (unlikely(cur - READ_ONCE(umac->tx_done) >=3D
>> +		     UMAC_MAX_TX_DESC_ENTRIES)) {
>> +		netif_stop_queue(ndev);
>> +		netdev_warn_once(ndev, "Tx Ring full when queue awake!\n");
>> +		return NETDEV_TX_BUSY;
>> +	}
>> +
>> +	if (skb_put_padto(skb, ETH_ZLEN)) {
>> +		DEV_STATS_INC(ndev, tx_dropped);
>> +		return NETDEV_TX_OK;
>> +	}
>> +
>> +	if (unlikely(skb->len > UMAC_MAX_FRAME_SIZE)) {
>> +		dev_err_ratelimited(dev, "send data %u bytes > %u\n", skb->len,
>> +				    UMAC_MAX_FRAME_SIZE);
>> +		DEV_STATS_INC(ndev, tx_dropped);
>> +		dev_kfree_skb_any(skb);
>> +		return NETDEV_TX_OK;
>> +	}
>> +
>> +	dma =3D dma_map_single(dev, skb->data, skb->len, DMA_TO_DEVICE);
>> +	if (unlikely(dma_mapping_error(dev, dma))) {
>> +		DEV_STATS_INC(ndev, tx_dropped);
>> +		dev_kfree_skb_any(skb);
>> +		return NETDEV_TX_OK;
>> +	}
>> +
>> +	idx =3D cur % UMAC_MAX_TX_DESC_ENTRIES;
>> +	umac->tx_skb[idx] =3D skb;
>> +	umac->tx_dma[idx] =3D dma;
>> +
>> +	ptxdesc =3D &umac->tx_descs->entrylist[idx];
>> +	ptxdesc->dmaaddress =3D cpu_to_le32(dma);
>> +	ptxdesc->count =3D cpu_to_le16(skb->len);
>> +	ptxdesc->cksumoffset =3D cpu_to_le32(0);
>> +
>> +	skb_tx_timestamp(skb);
>> +	netdev_tx_sent_queue(txq, skb->len);
>> +
>> +	dma_wmb();
>> +	WRITE_ONCE(ptxdesc->status, cpu_to_le16(UMAC_RING_ENTRY_HW_OWN));
>> +
>> +	WRITE_ONCE(umac->tx_cur, cur + 1);
>> +	netif_txq_maybe_stop(txq, umac_tx_avail(umac), 1,
>> +			     UMAC_MAX_TX_DESC_ENTRIES / 4);
>> +
>> +	if (!netdev_xmit_more() || netif_xmit_stopped(txq))
>> +		writel(0, umac->base + UMAC_RING_PROMPT);
>> +
>> +	return NETDEV_TX_OK;
>> +}
>
> [Severity: Medium]
> Can the early drop paths in umac_start_xmit() leave previously queued TX
> descriptors unprompted when ending a netdev_xmit_more() batch?
>
> When earlier skbs in a dev_hard_start_xmit() batch skip the UMAC_RING_PRO=
MPT
> write because netdev_xmit_more() is true, if the final skb hits
> skb_put_padto(), the UMAC_MAX_FRAME_SIZE check, dma_mapping_error(), or t=
he
> NETDEV_TX_BUSY path, it returns without writing UMAC_RING_PROMPT.

The NETDEV_TX_BUSY path is not affected. The ring can only be full if
the previous umac_start_xmit() call stopped the queue in
netif_txq_maybe_stop(). Then netif_xmit_stopped() must have been true
and UMAC_RING_PROMPT has already been written. The other three need=20
an alloc/DMA mapping failure or an oversized VLAN frame from a raw=20
socket on the last skb of the batch. Queued frames then go out on the
next TX/RX.
>
> Those queued packets then stall in the TX ring until another packet is se=
nt
> or a TX timeout fires.  Writing UMAC_RING_PROMPT on those exit paths when
> !netdev_xmit_more() || netif_xmit_stopped(txq) avoids stranding the batch=
.
>
> [ ... ]
>
>> +		skb =3D napi_alloc_skb(&umac->napi, ETH_HLEN);
>> +		if (unlikely(!skb))
>> +			goto drop;
>> +
>> +		if (unlikely(umac_rx_refill(umac, umac->rx_cur))) {
>> +			napi_consume_skb(skb, budget);
>> +			goto drop;
>> +		}
>> +
>> +		page_pool_dma_sync_for_cpu(umac->page_pool, page, offset, len);
>> +		skb_add_rx_frag(skb, 0, page, offset, len, UMAC_RX_BUF_SIZE);
>> +		skb_mark_for_recycle(skb);
>> +		__pskb_pull_tail(skb, ETH_HLEN);
>> +
>> +		skb->protocol =3D eth_type_trans(skb, ndev);
>
> [Severity: Medium]
> Does pulling only ETH_HLEN here defeat the GRO frag0 fast path on ARM32?
>
> ARCH_HPE is ARM32 where NET_IP_ALIGN is 2, and page_pool_dev_alloc_frag()
> returns a 4-byte-aligned offset.  After __pskb_pull_tail(skb, ETH_HLEN) a=
nd
> eth_type_trans(), skb_headlen(skb) is 0 and skb_frag_off(frag0) is 2 mod =
4,
> which always fails the check in skb_gro_reset_offset():
>
> net/core/gro.c:skb_gro_reset_offset() {
> 	...
> 	if (pinfo->nr_frags && skb_frag_page(frag0) &&
> 	    !PageHighMem(skb_frag_page(frag0)) &&
> 	    (!NET_IP_ALIGN || !((skb_frag_off(frag0) + nhoff) & 3))) {
> 		NAPI_GRO_CB(skb)->frag0 =3D skb_frag_address(frag0);
> 	...
> }
>
> With frag0_len left at 0, every received IP/TCP packet falls back to
> skb_gro_header_slow() and triggers repeated __pskb_pull_tail() calls.
> Copying headers directly into the linear head (e.g., via eth_get_headlen(=
))
> before attaching the remaining payload keeps them aligned for GRO.
>
Hm right. This can be done even simpler:

umac->rx_offset[i] =3D offset + NET_IP_ALIGN;

> [ ... ]
>
>> +static void umac_tx_done(struct net_device *ndev, int budget)
>> +{
>> +	struct netdev_queue *txq =3D netdev_get_tx_queue(ndev, 0);
>> +	struct umac_priv *umac =3D netdev_priv(ndev);
>> +	unsigned int cur =3D READ_ONCE(umac->tx_cur);
>> +	struct umac_tx_desc_entry *ptxdesc;
>> +	unsigned int done =3D umac->tx_done;
>> +	unsigned int pkts =3D 0, bytes =3D 0;
>> +	struct sk_buff *skb;
>> +	unsigned int idx;
>> +
>> +	while (done !=3D cur) {
>> +		idx =3D done % UMAC_MAX_TX_DESC_ENTRIES;
>> +		ptxdesc =3D &umac->tx_descs->entrylist[idx];
>> +
>> +		if (le16_to_cpu(READ_ONCE(ptxdesc->status)) &
>> +		    UMAC_RING_ENTRY_HW_OWN)
>> +			break;
>> +
>> +		dma_rmb();
>> +		skb =3D umac->tx_skb[idx];
>> +		dma_unmap_single(&umac->pdev->dev, umac->tx_dma[idx], skb->len,
>> +				 DMA_TO_DEVICE);
>> +		pkts++;
>> +		bytes +=3D skb->len;
>> +		napi_consume_skb(skb, budget);
>> +		umac->tx_skb[idx] =3D NULL;
>> +		done++;
>> +	}
>> +
>> +	if (!pkts)
>> +		return;
>> +
>> +	WRITE_ONCE(umac->tx_done, done);
>
> [Severity: High]
> Are paired memory barriers missing on the lockless TX ring indices tx_cur=
 and
> tx_done?
>
> In umac_start_xmit(), dma_wmb() precedes setting UMAC_RING_ENTRY_HW_OWN i=
n
> ptxdesc->status, but nothing orders that store before WRITE_ONCE(umac->tx=
_cur,
> cur + 1).  In umac_tx_done(), READ_ONCE(umac->tx_cur) is followed by
> READ_ONCE(ptxdesc->status) without an acquire barrier:
>
> CPU0 (umac_start_xmit)            CPU1 (umac_tx_done)

GXP is a single core SoC. So this race can't happen in practice.=20

> ptxdesc->status =3D HW_OWN
> umac->tx_cur =3D cur + 1
>                                   cur =3D READ_ONCE(umac->tx_cur)
>                                   status =3D READ_ONCE(ptxdesc->status)
>                                     (sees stale HW_OWN =3D=3D 0)
>                                   dma_unmap_single(...)  <-- DMA UAF
>                                   napi_consume_skb(skb, ...)
>
> On weakly-ordered SMP systems, umac_tx_done() can observe the new tx_cur =
with
> stale HW_OWN =3D=3D 0 and unmap and free an in-flight skb while the MAC i=
s about
> to DMA from it.
>
> The reverse direction on tx_done has the same gap: umac_tx_done() publish=
es
> tx_done with WRITE_ONCE() after reading tx_dma[idx] and clearing tx_skb[i=
dx],
> while umac_start_xmit() reads tx_done with READ_ONCE() before reusing the
> slot.  This allows slot corruption or a NULL pointer dereference on skb->=
len.
>
> Using paired smp_store_release() and smp_load_acquire() on tx_cur and tx_=
done
> (with ordering for the DMA-coherent status store) closes both races.
>
> [ ... ]
>
>> +static void umac_tx_timeout_task(struct work_struct *work)
>> +{
>> +	struct net_device *ndev;
>> +	struct umac_priv *umac;
>> +
>> +	umac =3D container_of(work, struct umac_priv, tx_timeout_task);
>> +	ndev =3D umac->ndev;
>> +
>> +	rtnl_lock();
>> +
>> +	if (!netif_running(ndev))
>> +		goto unlock;
>
> [Severity: Medium]
> Should umac_tx_timeout_task() also check !netif_device_present(ndev) here=
?
>
> When recovery fails and jumps to fail:, netif_device_detach(ndev) clears
> __LINK_STATE_PRESENT while netif_running(ndev) stays true.  If a second
> tx_timeout_task was re-queued while the first was waiting on cfg_lock (fo=
r
> example from umac_mac_link_up() after umac_set_link() fails), it will
> re-enable NAPI, IRQs, and the TX queue without re-attaching the device.
>
> That leaves the interface actively running while detached, so later
> umac_mac_link_up() calls and RX mode updates are silently skipped until t=
he
> interface is manually brought down and back up.
>

It would need failed recovery right after the reset, and then success
on re-queued run. So quite an edge case (which I never saw on the hw).
Its oneliner though, so will add it.

>> +	mutex_lock(&umac->cfg_lock);
>> +
>> +	netdev_err(ndev, "restarting after TX timeout\n");
>> +	napi_disable(&umac->napi);
>> +	netif_tx_disable(ndev);
>> +	umac_irq_disable(umac);
>> +	umac_channel_disable(umac);
>> +	umac_drop_tx(umac);
>> +
>> +	umac_init_ring_descriptors(ndev);
>> +	if (umac_init_hw(ndev))
>> +		goto fail;
>> +
>> +	if (umac->link && umac_set_link(umac))
>> +		goto fail;
>> +
>> +	napi_enable(&umac->napi);
>> +	umac_irq_enable(umac);
>> +	napi_schedule(&umac->napi);
>> +
>> +	netif_trans_update(ndev);
>> +	netif_wake_queue(ndev);
>> +
>> +	mutex_unlock(&umac->cfg_lock);
>> +	rtnl_unlock();
>> +	return;
>> +
>> +fail:
>> +	netif_device_detach(ndev);
>> +	napi_enable(&umac->napi);
>
> [Severity: Medium]
> Is synchronize_irq(ndev->irq) missing between umac_irq_disable() and
> umac_drop_tx()?
>
> umac_drop_tx() asserts umac->rst for 10-20 ms without synchronizing again=
st
> an already-running umac_interrupt():
>
> CPU0 (umac_tx_timeout_task)       CPU1 (umac_interrupt)
>                                   readl(UMAC_INTERRUPT)

Same as above. GXP is single core. umac_interrupt() can not be in flight
while the worker runs.

> umac_irq_disable(umac)
> umac_drop_tx(umac)
>   reset_control_assert(umac->rst)
>   usleep_range(10000, 20000)
>                                   umac_irq_disable(umac)  <-- MMIO in res=
et
>                                   napi_schedule(&umac->napi)
>
> An in-flight handler can touch UMAC_INTERRUPT while the MAC is held in re=
set,
> risking a bus hang or external abort on ARM.  On the fail: path, that del=
ayed
> napi_schedule() can also run umac_poll() after napi_enable() and re-enabl=
e
> IRQs on the detached device.
>
> Calling synchronize_irq(ndev->irq) right after umac_irq_disable() closes =
both
> races.
>
> [ ... ]
>
>> +	if (umac->use_ncsi) {
>> +		umac->speed =3D SPEED_100;
>> +		umac->duplex =3D DUPLEX_FULL;
>> +		umac->link =3D true;
>> +		return 0;
>> +	}
>
> [Severity: Low]
> Is netif_carrier_off(ndev) missing before devm_register_netdev() on the N=
C-SI
> path?
>
> For PHY-mode instances, phylink_create() calls netif_carrier_off(), where=
as
> NC-SI returns early here and registers ndev with carrier initially on.  T=
he
> interface then reports link up while administratively down before its fir=
st
> open, and the initial netif_carrier_on() in umac_open() becomes a no-op.

the only other in tree NC-SI driver (ftgmac100) does exactly the same.

>
> [ ... ]
>
>> +	ret =3D umac_alloc_rings(ndev);
>> +	if (ret)
>> +		return dev_err_probe(&pdev->dev, ret,
>> +				     "failed to allocate rings\n");
>> +
>> +	ret =3D devm_add_action_or_reset(&pdev->dev, umac_free_rings, umac);
>> +	if (ret)
>> +		return ret;
>
> [Severity: Low]
> Is the umac_free_rings() devm action redundant here?
>
> umac_alloc_rings() only allocates devm-managed descriptors, while page_po=
ol
> and the TX/RX buffers are managed strictly by umac_open() and umac_stop()=
.
> Keeping umac_free_rings() triggers an unnecessary 10-20 ms MAC reset in
> umac_drop_tx() on every deferred probe and a duplicate reset on unbind.

Yep, it is redundant.=20
