Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890015;
	b=XnSjm3YewxO9iNAhTYjr0UNBiR3uqA5uuD4MaKeL2JJdaQniLxPEUklBhh7882J5KNI2
	 n21AZjR6AkLV6ms9jD0CaohcKut2G++ZBkn2gL5FxSVsc2/zpNzzd4VvYncewjof12tAO
	 QWMY6NuWO5Z9IJ4XZxAmQ2l834IsT44+SBeEF50EpbUOOfxwCQGcr0ocRK4nzaUtiL4+n
	 NKCJg2qgEs8TI04nzNnKReWEwJPuEL7PiuuHahEgSgdykF6wJdFvAmrgoGXl3je/Bk/vX
	 KAX83ns/ig1EgPlaD1SjsyuD/Q/8frcWfzGncWLW3+nOt6DyX1k4t4inBrJ/XK8LU+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890015;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QMKsibjalLMRv7+fUUd7/V0CJfHvmpGVnQR2S1pB9CI=;
	b=L4vANkPP9TiCVJxl1C2LqZ7o8qDIEbTGaWRBie/Wrxf12lWYNE6sDKP7yPLJO80kduHF
	 hDWTejlzDnBXfku9emxeMYusQeSguBBxiFHCHDGgesb5V2CyROtZdZetFW9bEyR75zqz/
	 Q124WBTlDidVJCQF/N6bKx80ubQrKV1Esv/JO/HMxoqKlWc6uaivKHNsy8Pa0BwdmCkhy
	 J6iPvQyutjPZBlupKmKfuAXTDDG0OJ0m3WnPotRd9zlJlOwGO5ZtESHSh3/jldy55sX4M
	 7e2UD3YHZjM1z1mn84EgaD0LUu1xKpXkzyhY6aPkkiIghD/+mczaEPZn1dIg5eogZLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n0GPJTXn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC2B606A327
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:06:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n0GPJTXn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11F2E1F00936;
	Thu, 10 Dec 2026 08:06:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890015;
	bh=QMKsibjalLMRv7+fUUd7/V0CJfHvmpGVnQR2S1pB9CI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n0GPJTXns12ycVW+8tQ33Z/gWB6KgpxNjSEUSGErCyyzIoyZ9g0adZA9Re70Zj5YO
	 COzdy+MWPL+FD4jzYn1rJS+kduIAany3ar73sTH8yChk4GnI4OIfKTmESDIWkaW0WN
	 z7wfs66vWiiMhfuJ/OW2gGf2zG6rzA/1BaZ28qHJduWtZw0R6h8OP/z0c3fOcOh2rH
	 AvqZti0a1gVW0uOPGSSXl3FD4oZVS+aBcoQuz3IWYUBL0wqYP5kct3YZRHaK5dShNN
	 wdbB0OV100IbAUlNeLyQvg/RqS5NNpj9yrBevjZzrSorwj4YqyeDR9WJYoCui+qWao
	 g433WtXT2/x+A==
Message-ID: <sashiko-outbox-260479@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 2/2] net: ethernet: broadcom: Add BCMBCA
 SYSTEMPORT driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209080642.24787-3-wafgo01@gmail.com>
References: <20261209080642.24787-1-wafgo01@gmail.com>
 <20261209080642.24787-3-wafgo01@gmail.com>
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
Date: Thu, 10 Dec 2026 08:06:54 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] net: bcmbca_sysport: sysport_dma_stop() ignores timeouts
  before ring free
- [Medium] net: bcmbca_sysport: stale rx_ring status kept on RX alloc
  failure
- [Medium] net: bcmbca_sysport: relaxed RDMA_PINDEX read paired with
  dma_rmb()
- [Medium] net: bcmbca_sysport: sysport_umac_reset() keeps CMD_SW_RESET,
  no readback
- [Medium] net: bcmbca_sysport: TX queue not stopped after tx_napi
  disable or probe
- [Low] net: bcmbca_sysport: plain u64 stats race with u64_stats_sync on
  64-bit
- [Low] net: broadcom: Kconfig references non-existent BCMSYSPORT symbol
--

commit 8ef6073698c614184cfe1c0e53f38aaa47cc5d06
Author: Wadim Mueller <wafgo01@gmail.com>

net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver

This commit adds an Ethernet driver for the Broadcom BCMBCA SYSTEMPORT
controller in BCM47622 family SoCs, using UniMAC with DDR descriptor rings,
a 32-byte RX status block, and a single RX/TX queue pair.

> diff --git a/drivers/net/ethernet/broadcom/Kconfig b/drivers/net/ethernet=
/broadcom/Kconfig
> index f0bac0dd14390..c5bbfdc4920f6 100644
> --- a/drivers/net/ethernet/broadcom/Kconfig
> +++ b/drivers/net/ethernet/broadcom/Kconfig
> @@ -52,6 +52,19 @@ config B44_PCI
>  	depends on B44_PCI_AUTOSELECT && B44_PCICORE_AUTOSELECT
>  	default y
> =20
> +config BCMBCA_SYSPORT
> +	tristate "Broadcom BCMBCA SYSTEMPORT Ethernet support"
> +	depends on ARCH_BCMBCA || COMPILE_TEST
> +	depends on HAS_DMA
> +	select PHYLINK
> +	help
> +	  Driver for the SYSTEMPORT Ethernet controller in Broadcom BCA SoCs
> +	  of the BCM47622 family, e.g. BCM6755. This is not the same
> +	  hardware as the one supported by BCMSYSPORT.

[Severity: Low]
There is no Kconfig symbol named BCMSYSPORT; the existing bcmsysport driver
is controlled by config SYSTEMPORT in this same file.  Should this reference
SYSTEMPORT instead?

> diff --git a/drivers/net/ethernet/broadcom/bcmbca_sysport.c b/drivers/net=
/ethernet/broadcom/bcmbca_sysport.c
> new file mode 100644
> index 0000000000000..04b0a4b9d7506
> --- /dev/null
> +++ b/drivers/net/ethernet/broadcom/bcmbca_sysport.c

[ ... ]

> +	struct u64_stats_sync rx_stats_sync;
> +	u64 rx_packets;
> +	u64 rx_bytes;
> +	u64 rx_errors;
> +	u64 rx_dropped;
> +	u64 rx_missed_errors;
> +	u64 rx_length_errors;
> +	struct sysport_rx_slot rx_slots[RX_RING_SIZE];
> +
> +	/* xmit */
> +	u16 tx_prod ____cacheline_aligned_in_smp;
> +	struct u64_stats_sync tx_drop_stats_sync;
> +	u64 tx_dropped;
> +
> +	/* TX NAPI */
> +	struct napi_struct tx_napi ____cacheline_aligned_in_smp;
> +	u16 tx_cons;
> +	struct u64_stats_sync tx_stats_sync;
> +	u64 tx_packets;
> +	u64 tx_bytes;

[Severity: Low]
Should these u64_stats_sync-protected counters use u64_stats_t instead of
plain u64?

On 64-bit builds (including 64-bit ARCH_BCMBCA and COMPILE_TEST), the
u64_stats_sync helpers compile to no-ops, so concurrent plain updates in
NAPI/xmit and plain reads in sysport_get_stats64() cause data races and
allow load/store tearing.  Using u64_stats_t with u64_stats_add(),
u64_stats_inc(), and u64_stats_read() avoids this.

[ ... ]

> +static int sysport_rx_poll(struct napi_struct *napi, int budget)
> +{
> +	struct bcmbca_sysport *priv =3D container_of(napi, struct bcmbca_syspor=
t, rx_napi);
> +	unsigned int errors =3D 0, len_errors =3D 0, dropped =3D 0;
> +	struct net_device *ndev =3D priv->ndev;
> +	unsigned int done =3D 0, pkts =3D 0;
> +	u64 bytes =3D 0;
> +	u32 val;
> +	u16 pindex, missed;
> +
> +	val =3D sysport_readl(priv, RDMA_PINDEX(0));
> +	dma_rmb();

[Severity: Medium]
Does sysport_readl() followed by dma_rmb() order this MMIO read before
reading the incoming RX buffers?

sysport_readl() uses readl_relaxed(), and dma_rmb() does not order MMIO
reads against normal memory loads, so the CPU can read stale RSB or packet
data from a newly produced buffer.  Reading RDMA_PINDEX(0) with readl()
enforces the required MMIO-to-memory ordering.

[ ... ]

> +		new_buf =3D sysport_rx_alloc(priv, &new_dma, true);
> +		if (!new_buf) {
> +			/* keep old buffer in the ring */
> +			dropped++;
> +			dma_sync_single_for_device(priv->dev, slot->dma,
> +						   RX_BUF_SIZE, DMA_FROM_DEVICE);
> +			goto next;
> +		}
> +		dma_unmap_single(priv->dev, slot->dma, RX_BUF_SIZE, DMA_FROM_DEVICE);
> +		sysport_rx_post(priv, idx, new_buf, new_dma);

[Severity: Medium]
When sysport_rx_alloc() fails and the old buffer is kept in the ring,
should priv->rx_ring[idx].status also be cleared to 0?

Normal refill in sysport_rx_post() zeroes status before advancing
RDMA_CINDEX(0), whereas this fallback path hands the descriptor back to
RDMA with any hardware-written completion status or upper DMA address bits
still set, risking corrupted DMA writes or descriptor misbehavior on reuse.

[ ... ]

> +static int sysport_dma_stop(struct bcmbca_sysport *priv)
> +{
> +	u32 val;
> +	int ret;
> +
> +	sysport_rmw(priv, RDMA_CONTROL, RDMA_EN, 0);
> +	sysport_rmw(priv, TDMA_CONTROL, TDMA_EN, 0);
> +
> +	ret =3D readl_poll_timeout(priv->base + RDMA_STATUS, val,
> +				 val & RDMA_DISABLED, 10, 10000);
> +	if (ret)
> +		dev_warn(priv->dev, "RDMA did not stop: %08x\n", val);
> +
> +	ret =3D readl_poll_timeout(priv->base + TDMA_STATUS, val,
> +				 val & TDMA_DISABLED, 10, 10000);
> +	if (ret)
> +		dev_warn(priv->dev, "TDMA did not stop: %08x\n", val);
> +
> +	return 0;
> +}

[Severity: Medium]
Can ignoring RDMA/TDMA stop timeouts here lead to DMA use-after-free?

sysport_dma_stop() logs a warning and returns 0 even if either poll times
out, so sysport_stop() and the error path in sysport_open() proceed to call
sysport_free_rings() and free the coherent descriptor rings, RX fragments,
and TX skbs while hardware DMA may still access them.

Similarly, sysport_hw_init() proceeds to flush and reprogram the ring base
registers even if DMA failed to halt.  Propagating the timeout error and
skipping ring teardown for channels that did not stop would avoid this.

[ ... ]

> +static void sysport_umac_reset(struct bcmbca_sysport *priv)
> +{
> +	u32 cmd;
> +
> +	spin_lock_bh(&priv->cmd_lock);
> +	cmd =3D umac_readl(priv, UMAC_CMD) & ~(CMD_TX_EN | CMD_RX_EN);
> +	umac_writel(priv, cmd | CMD_SW_RESET, UMAC_CMD);
> +	udelay(10);
> +	umac_writel(priv, cmd, UMAC_CMD);
> +	spin_unlock_bh(&priv->cmd_lock);
> +}

[Severity: Medium]
If CMD_SW_RESET is already set in UMAC_CMD on entry, won't the final
umac_writel(priv, cmd, UMAC_CMD) leave UniMAC stuck in reset?

Masking out CMD_SW_RESET when computing cmd avoids preserving a pre-existing
reset bit.

In addition, umac_writel() uses writel_relaxed() without a readl()
read-back before udelay(10), and sysport_hw_init() does the same when
asserting TOPCTRL_FLUSH before usleep_range(1000, 2000); without a
read-back, posted writes can shorten or drop the reset and flush pulses.

[ ... ]

> +static int sysport_stop(struct net_device *ndev)
> +{
> +	struct bcmbca_sysport *priv =3D netdev_priv(ndev);
> +
> +	netif_stop_queue(ndev);
> +	phylink_stop(priv->phylink);
> +	phylink_disconnect_phy(priv->phylink);
> +
> +	napi_disable(&priv->rx_napi);
> +	napi_disable(&priv->tx_napi);
> +	/* a poll can still unmask right after napi_complete_done() */
> +	synchronize_net();
> +	intrl2_mask(priv, 0);
> +	intrl2_mask(priv, 1);
> +	free_irq(priv->irq_rx, priv);
> +	free_irq(priv->irq_tx, priv);
> +
> +	/* a pause frame can stall TDMA, reset UniMAC before draining */
> +	sysport_umac_reset(priv);
> +	sysport_dma_stop(priv);
> +	sysport_free_rings(priv);
> +	return 0;
> +}

[Severity: Medium]
Can a TX completion during sysport_stop() wake the TX queue and cause a
NULL pointer dereference in sysport_xmit() on the next open?

With netconsole attached, dev->npinfo remains set across ifdown/ifup.
Because netif_stop_queue() runs before napi_disable(&priv->tx_napi) and is
not called again afterward, an in-flight TX completion can clear
__QUEUE_STATE_DRV_XOFF before priv->tx_ring is freed:

CPU0                              CPU1
sysport_stop()
  netif_stop_queue(ndev)
                                  sysport_tx_poll()
                                    netif_txq_completed_wake(...)
                                      /* clears DRV_XOFF */
  napi_disable(&priv->tx_napi)
  sysport_free_rings(priv)
    priv->tx_ring =3D NULL

__dev_open()
  set_bit(__LINK_STATE_START, ...)
  sysport_open()
                                  __netpoll_send_skb()
                                    netpoll_start_xmit()
                                      sysport_xmit()
                                        desc =3D &priv->tx_ring[idx]
                                          <-- NULL pointer dereference

If sysport_alloc_rings() has already completed when __netpoll_send_skb()
runs, sysport_xmit() instead corrupts TX descriptors and leaks the mapped
skb while sysport_hw_init() is resetting the hardware.

The same race occurs on the first open because bcmbca_sysport_probe()
registers ndev without calling netif_stop_queue().  Stopping the TX queue
before register_netdev() and again after napi_disable(&priv->tx_napi)
closes both windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209080642.2478=
7-1-wafgo01@gmail.com?part=3D2
