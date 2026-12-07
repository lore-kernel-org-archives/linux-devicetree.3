Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672520;
	b=UZT5VZwlkpQV1l3KAdR7u7rsSMQRnzUgGSeROwvDdqjJ7e18mAShywGzFqIVQvyxtLEt
	 SabeIxvAo1TBoi9YG44xPjFoGJ4FOJuvcYrukhQdlXx9Zn11ygIOgffktgwF5JOpPr2a2
	 Vht1Y+dLIzMZolEioqXEVTSu9QBMM/HWyJv83gVG+fo3ExptM7/dBeZHtU9Bjnveaqauj
	 9Q6LmKfz78GkOecHE8hKf9OJbjVsdS9Yb7Xehl+yijUXQcYMn+bdBeE3l8HST2QEwQPiU
	 QGDJBVC8xSAkXT8e2BAcUmoA/BzNq6iHF9hKTvrEA7Wr+Rnj3K9K3kZD+S3mxEZEAdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672520;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Oy6ngPNBFpSGBtNcWSyHVWR6oTOcsBQEEeNCHPdpLmA=;
	b=T/zWK1EN3mH6ddi3UNDE5EbP0EiDNCRdtljm5Ss0S1s6K5oD8JPEALISX/u5DgsB7tVN
	 BNg/kUoTebu2WPwqb+S1O7LQDD1ZCTSGfa41QWBJFibcfDLCGqAqkLZ+6bHzlC+MGWEgD
	 KLynvYVTCSRpA8+dDkWWNRS3GNS+xkB/UOycezr/X7LWhSLezTv5l72Xts4HxNGiRmPfe
	 sAEcYqwqw6popDsA+9RD+oRkvPsz+Ny4ot89dRNViFG+qmqBCkUcXHYJzEwYxRd6vBIso
	 iMe/iWSwkmOmmyiLTPDNKYRfeGUcDrQJNAYtxQ9giLdmdJwaB6Lya+Kl77ccL/Fbyaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cRcNnCam;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89A73606A31C
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 19:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cRcNnCam
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 022531F00A04;
	Mon,  7 Dec 2026 19:41:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672520;
	bh=Oy6ngPNBFpSGBtNcWSyHVWR6oTOcsBQEEeNCHPdpLmA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cRcNnCam++3wuEVUUF+6Qhvnp7QtG8faAKgogpSM5gs3fjtxFBhGdqjbk5mhTZBiz
	 SLTUjEzlTqTI2j0kYrPZEZpPUIEYCOAeJnpDr4B2zwbAAyBow5CSutaWFEVgYxwd/t
	 icifH+N3r4MeGxVSv0uMKFdwzaQFx08ndJ8dKWP1NuViTHkd70UH8KN7630m4Fwzxj
	 ofp5/vjEkXbhumoVHA8VGDUJlA5Y++utbKCYC1uoS95veu2VWenCQWjSpyGEDbvRRw
	 b4yBITPL+hvGXExCbFicvkRA4qJL+RAWoyqH4Eixm9IZTzXkB+MrVdYy+CAOKts2CK
	 qG/feQOWHO/qQ==
Message-ID: <sashiko-outbox-254924@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 2/2] net: ethernet: broadcom: Add BCMBCA
 SYSTEMPORT driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261206193516.136771-3-wafgo01@gmail.com>
References: <20261206193516.136771-1-wafgo01@gmail.com>
 <20261206193516.136771-3-wafgo01@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:41:59 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] net: bcmbca_sysport: post-napi_complete_done() csb UAF and bad
  IRQ unmask
- [High] net: bcmbca_sysport: missing tx_cons/tx_prod ordering in TX
  ring
- [High] net: bcmbca_sysport: bare netif_tx_stop_queue() in
  sysport_xmit() stalls TX
- [High] net: bcmbca_sysport: unlocked UMAC_CMD RMW race across rx_mode
  and phylink
- [High] net: bcmbca_sysport: missing barrier after intrl2_ack() loses
  TX interrupts
- [Medium] net: bcmbca_sysport: unchecked skb->len truncation in
  sysport_xmit()
- [Low] net: bcmbca_sysport: per-packet u64_stats_update_begin() in
  sysport_rx_poll()
- [Low] net: bcmbca_sysport: cacheline false sharing in struct
  bcmbca_sysport
--

commit 1e3c58b57333d2caeac2b8ce381e96c0b316a2d5
Author: Wadim Mueller <wafgo01@gmail.com>

net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver

This commit adds a new Ethernet driver for the Broadcom BCMBCA SYSTEMPORT
controller in BCM47622 family SoCs, using a single RX queue and a single TX
ring with phylink integration.

> diff --git a/drivers/net/ethernet/broadcom/bcmbca_sysport.c b/drivers/net=
/ethernet/broadcom/bcmbca_sysport.c
> new file mode 100644
> index 0000000000000..aaea7af84e686
> --- /dev/null
> +++ b/drivers/net/ethernet/broadcom/bcmbca_sysport.c

[ ... ]

> +struct bcmbca_sysport {
> +	struct net_device *ndev;
> +	struct device *dev;
> +	void __iomem *base;
> +	int irq_rx;
> +	int irq_tx;
> +
> +	struct napi_struct rx_napi;
> +	struct napi_struct tx_napi;
> +
> +	struct sysport_rx_desc *rx_ring;
> +	dma_addr_t rx_ring_dma;
> +	struct sysport_rx_slot rx_slots[RX_RING_SIZE];
> +	u16 rx_cons;
> +
> +	struct sysport_tx_desc *tx_ring;
> +	dma_addr_t tx_ring_dma;
> +	struct sysport_tx_slot tx_slots[TX_RING_SIZE];
> +	u16 tx_prod;
> +	u16 tx_cons;
> +
> +	__le16 *csb;
> +	dma_addr_t csb_dma;
> +
> +	u16 rx_missed;
> +	struct u64_stats_sync rx_stats_sync;
> +	struct u64_stats_sync tx_stats_sync;
> +	struct u64_stats_sync tx_drop_stats_sync;
> +	u64 rx_packets;
> +	u64 rx_bytes;

[Severity: Low]
Does packing read-mostly pointers, rx_napi, rx_cons, tx_ring, tx_prod,
tx_cons, and the RX/TX stats together cause cacheline false sharing?

On 4-core ARMv7 BCM47622 with 64-byte L1 cachelines, rx_napi shares a
cacheline with ndev, dev, and base; rx_cons shares one with tx_ring; and
tx_prod, tx_cons, csb, rx_stats_sync, tx_stats_sync, rx_packets, and
rx_bytes all fall into the same 64-byte line.  Under bidirectional traffic
across cores, RX NAPI, TX NAPI, and sysport_xmit() bounce those lines
between L1 caches.

Grouping read-mostly, RX, TX submit, and TX completion fields onto separate
cachelines with ____cacheline_aligned_in_smp avoids this.

[ ... ]

> +		u64_stats_update_begin(&priv->rx_stats_sync);
> +		priv->rx_packets++;
> +		priv->rx_bytes +=3D len;
> +		u64_stats_update_end(&priv->rx_stats_sync);
> +		napi_gro_receive(napi, skb);

[Severity: Low]
Can the rx_stats_sync updates in sysport_rx_poll() be batched once per poll
instead of per packet?

On 32-bit ARM targets like BCM47622, each u64_stats_update_begin()/end()
pair executes write_seqcount_begin()/end() with two smp_wmb() barriers.
Accumulating rx_packets, rx_bytes, and the error/drop counters in local
variables and committing them once after the loop matches sysport_tx_poll().

[ ... ]

> +	while (priv->tx_cons !=3D hw_cons) {
> +		struct sysport_tx_slot *slot;
> +
> +		slot =3D &priv->tx_slots[priv->tx_cons & (TX_RING_SIZE - 1)];
> +		dma_unmap_single(priv->dev, slot->dma, slot->len, DMA_TO_DEVICE);
> +		bytes +=3D slot->len;
> +		pkts++;
> +		napi_consume_skb(slot->skb, budget);
> +		slot->skb =3D NULL;
> +		priv->tx_cons++;
> +	}

[Severity: High]
Can missing release/acquire ordering on priv->tx_cons corrupt TX slots on
weakly-ordered ARM/ARM64 SMP?

sysport_tx_poll() publishes priv->tx_cons with a plain increment after
dma_unmap_single(), napi_consume_skb(), and slot->skb =3D NULL, while
sysport_xmit() reads priv->tx_cons with READ_ONCE() and immediately reuses
the slot:

CPU0 (sysport_tx_poll)            CPU1 (sysport_xmit)
priv->tx_cons++ (reordered early)
                                  READ_ONCE(priv->tx_cons)
                                  slot->skb =3D new_skb
                                  slot->dma =3D new_dma
slot->skb =3D NULL  <-- clobbers new_skb

This leaks the new skb and DMA mapping, or races with dma_unmap_single()
and napi_consume_skb() on the in-flight packet.  Plain priv->tx_prod++ in
sysport_xmit() also has a data race with READ_ONCE(priv->tx_prod) in
sysport_tx_poll().

Advancing a local consumer index in sysport_tx_poll() and publishing it
once with smp_store_release(&priv->tx_cons, cons), paired with
smp_load_acquire(&priv->tx_cons) and WRITE_ONCE() on priv->tx_prod in
sysport_xmit(), orders slot reuse properly.

[ ... ]

> +	/* netpoll calls with budget 0 and must not complete NAPI */
> +	if (budget && napi_complete_done(napi, 0)) {
> +		intrl2_ack(priv, 1);
> +		/* a completion may have arrived while the interrupt was masked */
> +		if (le16_to_cpu(READ_ONCE(priv->csb[0])) !=3D priv->tx_cons &&
> +		    napi_schedule_prep(napi))
> +			__napi_schedule(napi);
> +		else
> +			intrl2_unmask(priv, 1);
> +	}

[Severity: High]
Can dereferencing priv->csb[0] after napi_complete_done() cause a
use-after-free or NULL pointer dereference during sysport_stop()?

napi_disable() returns as soon as napi_complete_done() clears
NAPIF_STATE_SCHED, without waiting for sysport_tx_poll() to return:

CPU0 (sysport_tx_poll)            CPU1 (sysport_stop)
napi_complete_done(napi, 0)
                                  napi_disable(&priv->tx_napi)
                                  intrl2_mask(priv, 1)
                                  free_irq(priv->irq_tx, priv)
                                  sysport_free_rings(priv)
                                    dma_free_coherent(..., priv->csb, ...)
                                    priv->csb =3D NULL
READ_ONCE(priv->csb[0])  <-- use-after-free / NULL dereference

In both sysport_tx_poll() and sysport_rx_poll(), combining the pending-work
check with && napi_schedule_prep(napi) also falls into the else branch and
calls intrl2_unmask() whenever napi_schedule_prep() fails, re-enabling
interrupts after sysport_stop() masked and freed them (or while another CPU
already owns NAPI).

Acking and rechecking pending work before napi_complete_done(), never
touching priv->csb after napi_complete_done(), and only unmasking when NAPI
actually completes avoids both races.

[Severity: High]
Can the missing barrier after intrl2_ack(priv, 1) lose TX completion
interrupts?

intrl2_ack() uses writel_relaxed(), which is posted on ARM/ARM64 and not
ordered against the subsequent normal-memory load of priv->csb[0].  The CPU
can read a stale priv->csb[0] =3D=3D priv->tx_cons before the posted
INTRL2_CPU_CLEAR write reaches the controller, clearing a newly latched
interrupt and unmasking INTRL2(1) with completed descriptors left
unreclaimed.

Flushing the clear with an MMIO readback and a barrier before sampling
priv->csb[0] (prior to napi_complete_done()) closes this window.

[ ... ]

> +	avail =3D TX_RING_SIZE - 1 -
> +		(u16)(READ_ONCE(priv->tx_prod) - READ_ONCE(priv->tx_cons));
> +	if (unlikely(!avail)) {
> +		netif_tx_stop_queue(txq);
> +		return NETDEV_TX_BUSY;
> +	}

[Severity: High]
As reported by Jie Feng on RFC [1], can calling bare
netif_tx_stop_queue(txq) here permanently stall TX?

The lockless netif_txq_completed_wake() helper can produce false wakeups on
a full ring, so sysport_xmit() can run with avail =3D=3D 0.  Without the
barrier and recheck in netif_txq_try_stop(), a concurrent completion drain
races with the stop:

CPU0 (sysport_xmit)               CPU1 (sysport_tx_poll)
avail =3D=3D 0
                                  reclaim all in-flight descriptors
                                  netif_txq_completed_wake()
                                    queue not stopped -> skip wake
netif_tx_stop_queue(txq)  <-- queue stopped with empty ring
return NETDEV_TX_BUSY

With zero packets in flight, no further TX completion IRQ arrives, and
sysport_netdev_ops does not implement ndo_tx_timeout, so the queue stays
wedged until manual ifdown/ifup.  Using netif_txq_try_stop() and returning
NETDEV_TX_BUSY only if the queue remains stopped fixes the lost wakeup.

[ ... ]

> +	desc =3D &priv->tx_ring[idx];
> +	desc->addr =3D cpu_to_le32(lower_32_bits(dma));
> +	desc->len_status =3D cpu_to_le32(FIELD_PREP(TX_DESC_LEN, skb->len) |
> +				       TX_DESC_SOP | TX_DESC_EOP |
> +				       TX_DESC_APP_CRC |
> +				       (upper_32_bits(dma) & 0xff));

[Severity: Medium]
Can FIELD_PREP(TX_DESC_LEN, skb->len) silently truncate oversized frames?

TX_DESC_LEN is a 14-bit field (maximum 16383), and packets larger than
16383 bytes can still reach sysport_xmit() via tc act_mirred redirection
from a larger-MTU device such as loopback (or AF_PACKET with
PACKET_VNET_HDR).  For a 16384-byte skb, FIELD_PREP() programs a 0-length
TX descriptor with SOP and EOP set while BQL and slot->len account for the
full length, risking a TX ring hang.

Checking skb->len against FIELD_MAX(TX_DESC_LEN) before DMA mapping, and
dropping the skb with priv->tx_dropped++ when exceeded, prevents this.

[ ... ]

> +static void sysport_set_rx_mode(struct net_device *ndev)
> +{
> +	struct bcmbca_sysport *priv =3D netdev_priv(ndev);
> +	u32 cmd =3D umac_readl(priv, UMAC_CMD);
> +
> +	if (ndev->flags & IFF_PROMISC)
> +		cmd |=3D CMD_PROMISC;
> +	else
> +		cmd &=3D ~CMD_PROMISC;
> +
> +	umac_writel(priv, cmd, UMAC_CMD);
> +}

[Severity: High]
Can unlocked read-modify-write updates to UMAC_CMD in sysport_set_rx_mode()
clobber link configuration from phylink?

sysport_open() calls sysport_set_rx_mode() right after phylink_start(), and
ndo_set_rx_mode runs under netif_addr_lock_bh(), while sysport_mac_link_up()
and sysport_mac_link_down() run asynchronously from the phylink workqueue:

CPU0 (sysport_set_rx_mode)        CPU1 (sysport_mac_link_up)
cmd =3D umac_readl(UMAC_CMD)
                                  cmd =3D umac_readl(UMAC_CMD)
                                  umac_writel(cmd | speed | TX_EN | RX_EN)
umac_writel(cmd)  <-- clears CMD_TX_EN, CMD_RX_EN and speed

This leaves the MAC unable to pass traffic even though phylink reports link
up, and sysport_set_rx_mode() can similarly race with CMD_SW_RESET in
sysport_umac_reset() during sysport_stop().  Serializing all UMAC_CMD
read-modify-write accesses with a spinlock using spin_lock_bh() prevents
these races.

[1] https://lore.kernel.org/r/CABOQOSXCj2UjN9m0niGiaYmqKp=3DyFHjxi12X54fMnW=
-yhk-6yQ@mail.gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206193516.1367=
71-1-wafgo01@gmail.com?part=3D2
