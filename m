Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543624;
	b=VV6IhtFRuZpS4ffecfi0TfxRcQqlG8VAjZBLFvSW/B3ONk4hb8uazTw/CebsEPMXV51S
	 aPiBlRDNiyxj7QRXVAoa+yx9ePF8Up9KcofG+XkJhwlQdsS+hTlaa2Hx2a9uItNkrI9I9
	 21fcYwWinlF0vaWeEYpXcDJFqt03eB+OxbLSFIbpQaXYJsQj2jTjI+YbF04+V/ylOus9x
	 C0Gs/qgKwNjGEkegqyQwTD94xLNcCBaKk0khWFXfla3yK77YWalEePx76+uP9WXyVhYrW
	 LYBI6dYklMzlDJKQo7rkeRkESjh+fsBxdvLs+HL5gmAECRiRq1GZ/DAWnoaz2+F7aVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543624;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vTpYSYnLds8DzkNfIkccMtGZEnOZ/EAYjou9X9KOXOI=;
	b=S4GaxiXbzSTZu0Zwz3DgHOK6r3H2QYJUHtFjvEmYnFOu62OAVAly/EBgrf5PTk1YrRTs
	 lWZjsc3g9duUwBPvq0QRqUPcIKuDqYr+oQsLQrKuPddwtgzXvhNYw9UylhYm+vNnUXC8s
	 1lQvC5yxOmpv06WrJyZnd4/2jT/J9wpvyqzsPm0EhUdOLptLjPdrSIqt3aTwhbnL9QrmS
	 6KlBpzGzpul3TKFY3uuPpS1pFghfl5GRq5sm2IUpdsJ0QSmYmEmCsKo1OuISyPyLWC4bZ
	 g79XlkUXeM+WZ1ObaxsNhwn8axmef0yEGIPzsBKRoRrovQ1U+E/sJpBv2aVfuRg2oNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="T+X9dq/4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EB08606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 21:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T+X9dq/4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 971B81F000D9;
	Thu, 17 Dec 2026 21:40:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797543623;
	bh=vTpYSYnLds8DzkNfIkccMtGZEnOZ/EAYjou9X9KOXOI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T+X9dq/4LILvqxRTHvZIdWLJsbLp4tNbRgVdpcEuTz1bloupUTDwBvuuS7q3FyboN
	 BLhxgz290kI5ny2Dk9mzKTHIr/xm9wLelrJGaXxbmcynbyLjKg1TR8qqDhi46V1wBI
	 Np52LOP5JTp2OfFfkqL4P86yRLqJOMn9ibCOpbMxCBiRFlAvQzis0nAy4HWiQqrmiD
	 TVJ77lPWeP8aVXlzeEUNikZoIe8w8JpGad+7Avat+3sNrne2n9uzcz1yA0KCnT4G85
	 1r3tV8r5lnV27AiHSzhjXQqbNhv2c97JzogtoxKdmqpJGb5KRw+nHDxChLuBwTxC1A
	 Jj7jQKtvjAR3A==
Message-ID: <sashiko-outbox-276277@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 2/2] net: ethernet: broadcom: Add BCMBCA
 SYSTEMPORT driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216214012.273316-3-wafgo01@gmail.com>
References: <20261216214012.273316-1-wafgo01@gmail.com>
 <20261216214012.273316-3-wafgo01@gmail.com>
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
Date: Thu, 17 Dec 2026 21:40:23 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] net: bcmbca_sysport: NAPI poll over-accounts budget and
  defeats coalescing
- [Medium] net: bcmbca_sysport: un-flushed writel_relaxed() IRQ mask/ack
  before GIC EOI
- [Medium] net: bcmbca_sysport: RX buffer size not programmed in
  sysport_hw_init()
--

commit be79a502223b268e4138dde17ec95fc13c45e6b1
Author: Wadim Mueller <wafgo01@gmail.com>

net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver

This commit adds the bcmbca_sysport Ethernet driver for the SYSTEMPORT
controller in Broadcom BCM47622 family SoCs, supporting a single RX queue
and TX ring with DDR descriptor rings and phylink.

> diff --git a/drivers/net/ethernet/broadcom/bcmbca_sysport.c b/drivers/net=
/ethernet/broadcom/bcmbca_sysport.c
> new file mode 100644
> index 0000000000000..8ba0dbb34a2a9
> --- /dev/null
> +++ b/drivers/net/ethernet/broadcom/bcmbca_sysport.c
> @@ -0,0 +1,1230 @@

[ ... ]

> +static int sysport_rx_poll(struct napi_struct *napi, int budget)
> +{

[ ... ]

> +	if (done < budget) {
> +		/* ack first, a frame after the check raises the IRQ again */
> +		intrl2_ack_sync(priv, 0);
> +		if (lower_16_bits(sysport_readl(priv, RDMA_PINDEX(0))) !=3D
> +		    priv->rx_cons)
> +			return budget;
> +		if (napi_complete_done(napi, done))
> +			intrl2_unmask(priv, 0);
> +	}
> +
> +	return done;
> +}

[Severity: Medium]
Can returning the full budget here over-account netdev_budget and defeat
interrupt coalescing?

sysport_rx_poll() reads RDMA_PINDEX(0) once at entry.  With RX_COAL_FRAMES
at 32 and NAPI_WEIGHT at 64, frames arriving during the poll hit the post-a=
ck
check and return full budget (64) without consuming the remaining budget.

sysport_tx_poll() does the same with priv->csb[0], returning NAPI_POLL_WEIG=
HT
(64) from a TX-only NAPI whenever a new completion arrives while freeing the
batch.

In net_rx_action(), returning full budget charges 64 against netdev_budget,
flushes GRO early, bypasses hardware coalescing, and triggers premature
time_squeeze.  Looping to consume remaining budget in sysport_rx_poll() and
draining new completions in sysport_tx_poll() would avoid this.

> +static irqreturn_t sysport_rx_isr(int irq, void *data)
> +{
> +	struct bcmbca_sysport *priv =3D data;
> +
> +	if (!intrl2_pending(priv, 0))
> +		return IRQ_NONE;
> +
> +	intrl2_mask(priv, 0);
> +	intrl2_ack(priv, 0);
> +	napi_schedule(&priv->rx_napi);
> +	return IRQ_HANDLED;
> +}

[Severity: Medium]
Should this flush the posted INTRL2 mask and ack writes before returning?

Both intrl2-0 and intrl2-1 are level-triggered active-high GIC SPIs.
intrl2_mask() and intrl2_ack() use writel_relaxed(), and gic_eoi_irq() also
writes GIC_CPU_EOI with writel_relaxed() to a separate AXI slave.

If EOI completes before the posted writes deassert the level-high line, the
GIC immediately re-raises the interrupt and intrl2_pending() returns IRQ_NO=
NE.
Calling intrl2_ack_sync() after intrl2_mask() here and in sysport_tx_isr()
would flush both writes before EOI.

[ ... ]

> +static int sysport_hw_init(struct bcmbca_sysport *priv)
> +{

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
Does sysport_hw_init() need to program the RDMA RX packet buffer size
register to RX_BUF_SIZE (2048)?

RX descriptors carry no per-descriptor length, and bcmbca_sysport_probe()
notes that CFE leaves RX DMA running into its own buffers.  sysport_hw_init=
()
only resets UniMAC and pulses the TOPCTRL flush registers, which does not
reset RDMA configuration registers.

If a bootloader or prior kexec kernel programmed a smaller RX buffer size,
valid frames up to SYSPORT_MAX_MTU will be split across multiple descriptors
and dropped as rx_length_errors in sysport_rx_poll().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216214012.2733=
16-1-wafgo01@gmail.com?part=3D2
