Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245152;
	b=1YtS7NAK19qCpodkjHOYKXM3lEzTZkaBsCowxy6M20H6Tyg62PGTtK0fv5DjG24jTt+g
	 CKHSRYMFLNyWORbrZcrVtN4xt4RaxwVY2KBvzh1Vf8mKnBx6H8/MKH4FFV08dXiWzprtO
	 si1D5gEb42aX87hsSMq8kvF1Px1/wtyO2yI2E/w8KEbIRNgRscKOKcjEf6FybYqQz1R7F
	 kk8KpCNkxY0F+K2Hx1ZwzP7XUCvaPVmG3XJ/hMglFc72YuFb1w6lHjZu+ErImzxExj6KB
	 Q6q0GP4G6Xr3LtsK8R1pAXD74zQlJmic8XzlL/3JvWqx8fAU0tAGb3YRAgbAUyIpBFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245152;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0svOYpYazgRPl2IcWBrASIYnZ059iDOhI4KL55IPUuA=;
	b=niLSztYj2iuE36DZpGHFBJDpH+/i83JVoVpeyLEiY/rWeAc2wKCNKsHJFVA05vAr8TdT
	 GHnm4WvVdlfJ9HJDvB4v4k6TuNvzFyOGikrrfLYHcDnaGB93T7BZXhqmLSC0cL3clshnz
	 k9J2fXRZMGaRtl0uTeTJGagBwdxhD04dybSjbC7mpoBTXiHnhPujYeHDekYraZcxRPztl
	 gnODORm4wfSAbzBs+7sHsYBgtB8vseU/QtwIvRyXfnM9IUEu91NdRIw3JssEli40YKQb9
	 1/+Jy92S7LdIFT0pBIpWRxdYr2i6xnGSQG22evPU2YT8/LM+7fjdlQZqoNdRjlErEag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fc5hudjX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 614D6606A32F
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fc5hudjX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C94981F01568;
	Mon, 14 Dec 2026 10:45:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245152;
	bh=0svOYpYazgRPl2IcWBrASIYnZ059iDOhI4KL55IPUuA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fc5hudjXDI1QOskD4OBehCm8gjiosx+f7Qa04813TWRoCvsWqMl7YPeCsmJoGBZMa
	 2lfS2R/TWjIwo+qioeO0B5Riu5TXKBXLjGNZrm8PMlbc7c7aUhFB+wjlcDHkY88NGT
	 ko64JJMLnPbWqLKTVCyB4ls3f9ndbSwj4TAXqjjLXd5w5LfdD7a7H8LvQSIwYZOjyr
	 LoiaWGXZyGjgMBolNrExeduc2oTiekaSn1Xqv0n7v7n0pqoKhRqp/POPE0Z4b7aKH9
	 1GyxENyecGaDN3QSgXGIDEHHhghUvYhnqRYBC/mM9Q3OSswwiTfITpNGDu3GpIr6R9
	 UkDYzJWg5LVkw==
Message-ID: <sashiko-outbox-268326@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v4 2/2] net: ethernet: broadcom: Add BCMBCA
 SYSTEMPORT driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213104515.2030408-3-wafgo01@gmail.com>
References: <20261213104515.2030408-1-wafgo01@gmail.com>
 <20261213104515.2030408-3-wafgo01@gmail.com>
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
Date: Mon, 14 Dec 2026 10:45:51 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] net: bcmbca_sysport: leak of fresh rings in sysport_open() on
  DMA stop failure
- [Medium] net: bcmbca_sysport: unprogrammed RDMA_PKTBUF_SIZE in
  sysport_hw_init()
- [Medium] net: bcmbca_sysport: missing platform_driver shutdown leaves
  DMA active
- [Medium] net: bcmbca_sysport: relaxed MMIO read-backs before delays in
  reset and flush
- [Low] net: bcmbca_sysport: direct pdev->resource[0] use in
  bcmbca_sysport_probe()
--

commit 8925cd30c0458e942df0953dbc3b98860f011ab9
Author: Wadim Mueller <wafgo01@gmail.com>

net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver

This commit adds a driver for the SYSTEMPORT Ethernet controller found
in Broadcom BCM47622 family SoCs, using a single RX queue and TX ring
with DDR descriptor rings and phylink support.

> diff --git a/drivers/net/ethernet/broadcom/bcmbca_sysport.c b/drivers/net=
/ethernet/broadcom/bcmbca_sysport.c
> new file mode 100644
> index 0000000000000..9c68a08d14195
> --- /dev/null
> +++ b/drivers/net/ethernet/broadcom/bcmbca_sysport.c
> @@ -0,0 +1,1212 @@

[ ... ]

> +static void sysport_umac_reset(struct bcmbca_sysport *priv)
> +{
> +	u32 cmd;
> +
> +	spin_lock_bh(&priv->cmd_lock);
> +	cmd =3D umac_readl(priv, UMAC_CMD) &
> +	      ~(CMD_TX_EN | CMD_RX_EN | CMD_SW_RESET);
> +	umac_writel(priv, cmd | CMD_SW_RESET, UMAC_CMD);
> +	umac_readl(priv, UMAC_CMD);	/* flush posted write */
> +	udelay(10);
> +	umac_writel(priv, cmd, UMAC_CMD);
> +	spin_unlock_bh(&priv->cmd_lock);
> +}

[ ... ]

> +	/* ring indexes survive a soft reset, only the flush clears them */
> +	sysport_writel(priv, TOPCTRL_FLUSH, TOPCTRL_RX_FLUSH_CNTL);
> +	sysport_writel(priv, TOPCTRL_FLUSH, TOPCTRL_TX_FLUSH_CNTL);
> +	sysport_readl(priv, TOPCTRL_TX_FLUSH_CNTL);	/* flush posted write */
> +	usleep_range(1000, 2000);

[Severity: Medium]
Can umac_readl() and sysport_readl() fail to order the reset and flush
writes before the delays that follow?

Both helpers wrap readl_relaxed(), which does not guarantee ordering
against udelay() or usleep_range() on ARM and ARM64 when the return
value is discarded.  That allows the delay to start before the posted
write reaches hardware, shortening or defeating the reset and flush
pulses.  Using non-relaxed readl() for these read-backs, as
intrl2_ack_sync() already does, enforces the ordering.

[ ... ]

> +	sysport_rmw(priv, RDMA_CONTROL, RDMA_EN | RDMA_RING_CFG,
> +		    RDMA_RING_CFG_DDR_DESC);
> +	sysport_writel(priv, 0, RDMA_CINDEX(0));
> +	sysport_writel(priv, lower_32_bits(priv->rx_ring_dma),
> +		       RDMA_DDR_DESC_RING_START_LO(0));
> +	sysport_writel(priv, upper_32_bits(priv->rx_ring_dma),
> +		       RDMA_DDR_DESC_RING_START_HI(0));
> +	sysport_writel(priv, RX_RING_ORDER, RDMA_DDR_DESC_RING_SIZE(0));
> +	sysport_writel(priv, LOCRAM_RING_EN |
> +		       FIELD_PREP(LOCRAM_RING_SIZE, LOCRAM_RING_SIZE_VENDOR),
> +		       RDMA_LOCRAM_DESCRING_SIZE(0));
> +	sysport_writel(priv, FIELD_PREP(RDMA_INTR_TIMEOUT, RX_COAL_TIMEOUT) |
> +		       FIELD_PREP(RDMA_INTR_THRESH, RX_COAL_FRAMES),
> +		       RDMA_BUFDONE_INTR_CFG(0));

[Severity: Medium]
Should sysport_hw_init() also program RDMA_PKTBUF_SIZE to RX_BUF_SIZE
instead of relying on its reset value?

bcmbca_sysport_probe() notes that CFE leaves RX DMA running, and
sysport_hw_init() does not perform a block-level RDMA reset.  If a
bootloader or previous kexec kernel configured RDMA_PKTBUF_SIZE smaller
than 2048 bytes, valid frames larger than that size will be split across
descriptors and dropped as rx_length_errors in sysport_rx_poll().

[ ... ]

> +static int sysport_open(struct net_device *ndev)
> +{
> +	struct bcmbca_sysport *priv =3D netdev_priv(ndev);
> +	int ret;
> +
> +	ret =3D sysport_alloc_rings(priv);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D sysport_hw_init(priv);
> +	if (ret)
> +		goto err_dma;

[ ... ]

> +err_dma:
> +	if (sysport_dma_stop(priv))
> +		sysport_leak_rings(priv);
> +	else
> +		sysport_free_rings(priv);
> +	return ret;
> +}

[Severity: Medium]
Does sysport_open() leak the newly allocated rings when DMA is already
stuck?

If sysport_dma_stop() times out at the start of sysport_hw_init(), none
of the new ring or RX buffer DMA addresses have been written to hardware
yet.  Jumping to err_dma polls sysport_dma_stop() a second time and then
calls sysport_leak_rings(), permanently leaking the coherent rings and
all 512 DMA-mapped RX buffers on every failed open attempt.  Stopping DMA
before sysport_alloc_rings() (or freeing the rings directly when
sysport_hw_init() fails before programming their addresses) avoids both
the leak and the redundant timeout.

[ ... ]

> +	priv->base =3D devm_platform_ioremap_resource(pdev, 0);
> +	if (IS_ERR(priv->base))
> +		return PTR_ERR(priv->base);

[ ... ]

> +	netdev_info(ndev, "BCMBCA SYSTEMPORT rev %u at %pa, irq %d/%d\n",
> +		    sysport_readl(priv, TOPCTRL_REV_CNTL) & REV_MASK,
> +		    &pdev->resource[0].start, priv->irq_rx, priv->irq_tx);

[Severity: Low]
Could this use devm_platform_get_and_ioremap_resource(pdev, 0, &res) and
pass &res->start here instead of indexing pdev->resource[0] directly?

Accessing pdev->resource[0] bypasses the platform resource API and
assumes slot 0 is always the first IORESOURCE_MEM entry.

[ ... ]

> +static struct platform_driver bcmbca_sysport_driver =3D {
> +	.probe	=3D bcmbca_sysport_probe,
> +	.remove	=3D bcmbca_sysport_remove,
> +	.driver	=3D {
> +		.name		=3D "bcmbca-sysport",
> +		.of_match_table	=3D bcmbca_sysport_of_match,
> +	},
> +};

[Severity: Medium]
Should bcmbca_sysport_driver implement a .shutdown callback to quiesce
DMA?

On kexec or reboot, device_shutdown() calls .shutdown rather than
.remove, so sysport_stop() does not run.  If the interface is up, RDMA,
TDMA, and CSB DMA stay active and can keep writing into host DDR while a
kexec target kernel boots and reuses those pages, corrupting memory.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213104515.2030=
408-1-wafgo01@gmail.com?part=3D2
