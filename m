Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609418;
	b=242/XhbBq3Ll+8aJycSCYd1ysvBEOSGgq5lPHy21S1lHX4cjzGX07EJAqWnj64AFJsRb
	 e1wO7vDidfo5gwtWto68c7t9R4N7LTi3la75y1ll58NsU5lRfyP3z4/+fI9lQIAh9W7B4
	 UHNt5qnaXQn/2jCTlO8PJHKurBdOpQLE70jxRt/w4SctoSEmRYj1hlb+sKUm8Zn6SamoU
	 bZu1XaKX6uaW/vcnCEPnMDDEwL3mny0lSrkuKYaQ8nllCukMDuDRHFS4yipGdYbT7XYwa
	 N0CMhsvoZQvOXQLFpnJ3RUL0zzWETIgd19HMHCBj8DGaUL1AOzLbIptkWluBKAphoeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609418;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=1/bipTNbPjhSwWF1Tf6WMrC0m/H4ic5TBWEAdW5luig=;
	b=umUwdDrvh4BCd4ehrTJ+Kit+0UdwS7acm+VcSRdOEmm37WCfyNEYEl1Y69Y2LziE1Ivy
	 SAuyZ7rh1F2PRmF5DHqgxT9wSUk8Ciu9H3KaJ9UE8LwUumEu1G8OXWp4pxOoUHAOCPNyg
	 3D8O0/uVzz8HB5+7gWMSDrozH0ydRgkhny1GvgDAgdh7ZThNIvezqlTg+mZf+EpFMNJBt
	 DZTcRYiaFBHXtJNAOHgiY22hVzTGQbueOARAto2BT0aEJsEq3cmhwxTXl8B0aK3in4gCq
	 p0NFIackQc4Yo4f5p68A273X5pkfXwhfdVuBkb1V6qu0bCP/Ierec/wEYD/7fX9TeKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RneaSkAx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E284D606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 02:10:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RneaSkAx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F4C41F00A10;
	Mon,  7 Dec 2026 02:10:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796609417;
	bh=1/bipTNbPjhSwWF1Tf6WMrC0m/H4ic5TBWEAdW5luig=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RneaSkAx9/szh/eqvZIhnnHBjSfLALo1/fc6WVNK/Dq4iwb10JAM/SDsiGjgPve8D
	 ijVKKgn0AUklXodgoqYVk1SX7xsleHK0LLqaZNRrjDNfZ6XFHHA0scFNHpuYVQCqSa
	 ItkQ/GjW7gI02cBCsKt/XAQMsRYFQyixPZi2cCMFWizWgiizR0EJv42sioZCWRXEf1
	 Ze/n0akYox9gTGvB6kxrGCuqNycuE+ctKhInjdchmHcHIZc0rYf2J7RE2rh2l6Ci6W
	 7WE2ihhiHUkP0MpLcjHyka/RkXBj32dOIVHUpbJ5GNwou3CuJrohgkqyZ07sBNt5I1
	 uIbJ1YVPPU7gA==
Message-ID: <sashiko-outbox-253107@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/5] spi: loongson: Add DMA support to SPI-IO driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Binbin Zhou" <zhoubinbin@loongson.cn>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <9b20f6a96679e125e42641bdf09ea5c101810767.1796607746.git.zhoubinbin@loongson.cn>
References: <cover.1796607746.git.zhoubinbin@loongson.cn>
 <9b20f6a96679e125e42641bdf09ea5c101810767.1796607746.git.zhoubinbin@loongson.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 02:10:17 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] spi: loongson: loongson_spi_dma_transfer() clears RXDMAEN
  before RX drain
- [High] spi: loongson: loongson_spi_dma_transfer() ignores RX DMA drain
  timeout
- [Medium] spi: loongson: error IRQ races with chunk setup in
  loongson_spi_dma_transfer()
- [Medium] spi: loongson: loongson_spi_io_transfer_one_irq() leaves
  error IRQs unmasked
- [Medium] spi: loongson: loongson_spi_io_request_dma_chan() swallows
  runtime errors
- [Low] spi: loongson: CR2 DMA enable bits not cleared in
  loongson_spi_io_probe()
--

commit 1e4c3da7686d2a2f5aaed658bca93dd5c92deadb
Author: Binbin Zhou <zhoubinbin@loongson.cn>

spi: loongson: Add DMA support to SPI-IO driver

This commit adds optional full-duplex DMA support to the Loongson SPI-IO
controller driver, requesting "tx" and "rx" DMA channels at probe time
and falling back to interrupt mode when neither channel is present or
when DMA setup fails before starting the bus.

> diff --git a/drivers/spi/spi-loongson-io.c b/drivers/spi/spi-loongson-io.c
> index fc4c624279a70..b971095bfa7fe 100644
> --- a/drivers/spi/spi-loongson-io.c
> +++ b/drivers/spi/spi-loongson-io.c

[ ... ]

> @@ -505,14 +591,244 @@ static void loongson_spi_io_start_batch(struct loo=
ngson_spi_priv *priv)

[ ... ]

> +	priv->xfer_ret =3D 0;
> +	priv->xfer_mode =3D XFER_DMA;

[Severity: Medium]
Can error interrupts still be unmasked here from a preceding interrupt
transfer in the same spi_message?

When an interrupt transfer finishes normally, loongson_spi_io_irq_handler()
only clears LOONGSON_SPI_IO_IER_EOTIE, leaving LOONGSON_SPI_IO_IER_ERR_MASK
enabled, and loongson_spi_io_transfer_one_irq() returns without masking
error interrupts or calling synchronize_irq().  In a command-plus-payload
message where an interrupt transfer is followed by a DMA transfer,
unprepare_message() does not run between transfers:

CPU0                                    CPU1 (<hardirq>)
loongson_spi_io_transfer_one_irq()
  ...
                                        loongson_spi_io_irq_handler()
                                          clear EOTIE (ERR_MASK stays set)
                                          complete(&priv->xfer_completion)
  priv->xfer_mode =3D XFER_IDLE
  return priv->xfer_ret
loongson_spi_dma_transfer()
  priv->xfer_mode =3D XFER_DMA
                                        loongson_spi_io_irq_handler()
                                          SR1_ERR_MASK set
                                          writel(IER_REG, 0)
                                          priv->xfer_ret =3D -EIO
                                          complete(&priv->xfer_completion)
  reinit_completion(&priv->xfer_completion)  <-- error lost

An error interrupt firing between complete() and the end of
loongson_spi_io_transfer_one_irq() can also race on priv->xfer_ret before
process context reads it.  Clearing LOONGSON_SPI_IO_IER_ERR_MASK and
calling synchronize_irq() when an interrupt transfer completes avoids
both races.

[ ... ]

> +	/* Everything the handler touches is ready; now unmask IRQs. */
> +	loongson_spi_update_bits(priv, LOONGSON_SPI_IO_IER_REG,
> +				 LOONGSON_SPI_IO_IER_EOTIE | LOONGSON_SPI_IO_IER_ERR_MASK,
> +				 LOONGSON_SPI_IO_IER_EOTIE | LOONGSON_SPI_IO_IER_ERR_MASK);
> +
> +	for (done =3D 0; done < frames; done +=3D chunk_frames) {
> +		if (done) {
> +			chunk_frames =3D min_t(u32, frames - done,
> +					     LOONGSON_SPI_IO_MAX_FRAMES);
> +			priv->xfer_ret =3D 0;
> +			reinit_completion(&priv->xfer_completion);
> +			loongson_spi_writel(priv, LOONGSON_SPI_IO_CR3_REG, chunk_frames - 1);
> +			loongson_spi_writel(priv, LOONGSON_SPI_IO_CR4_REG, 0);
> +			loongson_spi_writel(priv, LOONGSON_SPI_IO_SR1_REG,
> +					    LOONGSON_SPI_IO_SR1_EOT);
> +		}
> +
> +		*bus_started =3D true;
> +		loongson_spi_update_bits(priv, LOONGSON_SPI_IO_CR1_REG,
> +					 LOONGSON_SPI_IO_CR1_CSTART,
> +					 LOONGSON_SPI_IO_CR1_CSTART);
> +
> +		ret =3D loongson_spi_dma_wait_eot(priv, xfer);
> +		if (ret)
> +			break;
> +	}

[Severity: Medium]
Can an error interrupt race with the per-chunk setup and the CR1_CSTART
update while EOTIE and ERR_MASK stay unmasked across the loop?

Because loongson_spi_io_optimize_message() splits DMA transfers at 256 KiB,
8-bit and 16-bit transfers span multiple 65536-frame chunks, and
loongson_spi_io_irq_handler() leaves IER_REG unmasked on XFER_DMA EOT:

CPU0                                    CPU1 (<hardirq>)
loongson_spi_dma_transfer()
  unmask EOTIE | ERR_MASK
  ... (chunk 0 EOT completes)
  if (done):
                                        loongson_spi_io_irq_handler()
                                          SR1_ERR_MASK set
                                          writel(IER_REG, 0)
                                          clear CR1_START_MASK
                                          priv->xfer_ret =3D -EIO
                                          complete(&priv->xfer_completion)
    priv->xfer_ret =3D 0                  <-- error overwritten
    reinit_completion(&priv->xfer_completion)
    set CR1_CSTART                      <-- IER_REG is 0, stalls

The -EIO error is lost and loongson_spi_dma_wait_eot() hangs until timeout.
Even on the first chunk, the unlocked read-modify-write on CR1_REG to set
CSTART races with the error handler clearing CR1_START_MASK, which can
re-enable CSTART and AUTOSUS after an error.  Masking IER_REG during chunk
setup (and synchronizing before touching CR1_REG) avoids both races.

> +
> +out_stop:
> +	loongson_spi_update_bits(priv, LOONGSON_SPI_IO_IER_REG,
> +				 LOONGSON_SPI_IO_IER_EOTIE |
> +				 LOONGSON_SPI_IO_IER_ERR_MASK, 0);
> +	synchronize_irq(priv->irq);
> +
> +	priv->xfer_mode =3D XFER_IDLE;
> +
> +	loongson_spi_update_bits(priv, LOONGSON_SPI_IO_CR1_REG,
> +				 LOONGSON_SPI_IO_CR1_CSTART, 0);
> +	loongson_spi_update_bits(priv, LOONGSON_SPI_IO_CR2_REG,
> +				 LOONGSON_SPI_IO_CR2_DMAEN_MASK, 0);
> +
> +	/*
> +	 * On success, wait for RX DMA to retire so trailing frames still in
> +	 * the FIFO reach xfer->rx_buf before the channels are terminated.
> +	 * On failure/timeout, terminate first and drop FIFO residue.
> +	 */
> +	if (!ret && *bus_started) {
> +		if (!wait_for_completion_timeout(&priv->dma_rx_completion,
> +						 loongson_spi_io_timeout(priv, xfer)))
> +			dev_warn(priv->dev, "RX DMA drain timeout");
> +	}

[Severity: High]
Does clearing LOONGSON_SPI_IO_CR2_DMAEN_MASK here disable RXDMAEN before
the RX FIFO has finished draining?

When EOT fires, trailing received frames can still sit in the RX FIFO.
Clearing RXDMAEN before wait_for_completion_timeout(&priv->dma_rx_completio=
n,
...) stops the SPI controller from asserting RX DMA requests, so those
trailing words are never transferred to xfer->rx_buf and the wait stalls
until timeout before dmaengine_terminate_sync() aborts the channel.  On the
success path, LOONGSON_SPI_IO_CR2_RXDMAEN needs to stay enabled until the
RX DMA drain completes.

> +
> +	/* Quiesce both DMA channels before returning. */
> +	dmaengine_terminate_sync(ctrl->dma_tx);
> +	dmaengine_terminate_sync(ctrl->dma_rx);
> +
> +	if (ret)
> +		loongson_spi_io_drain_rx(priv);
> +
> +	return ret;

[Severity: High]
If waiting for priv->dma_rx_completion times out, should ret be set to
-ETIMEDOUT instead of returning 0?

Leaving ret at 0 skips loongson_spi_io_drain_rx(priv) and reports success
even though the RX DMA channel was terminated with tail bytes unwritten in
xfer->rx_buf.  Leftover bytes in the hardware RX FIFO then corrupt later
transfers in the same spi_message, and for spidev callers (which allocate
rx_buffer with uninitialized kmalloc()), unwritten tail bytes can expose
uninitialized kernel slab memory to userspace.

[ ... ]

> @@ -780,11 +1164,42 @@ static int loongson_spi_io_unprepare_message(struc=
t spi_controller *ctrl,

[ ... ]

> +static struct dma_chan *loongson_spi_io_request_dma_chan(struct device *=
dev,
> +							 const char *name)
> +{
> +	struct dma_chan *chan =3D devm_dma_request_chan(dev, name);
> +
> +	if (IS_ERR(chan)) {
> +		int ret =3D PTR_ERR(chan);
> +
> +		if (ret =3D=3D -EPROBE_DEFER)
> +			return chan;
> +		dev_info(dev, "%s DMA unavailable with %d", name, ret);
> +		return NULL;
> +	}
> +
> +	return chan;
> +}

[ ... ]

> @@ -833,6 +1250,27 @@ static int loongson_spi_io_probe(struct platform_de=
vice *pdev)

[ ... ]

> +	host->dma_tx =3D loongson_spi_io_request_dma_chan(dev, "tx");
> +	if (IS_ERR(host->dma_tx))
> +		return PTR_ERR(host->dma_tx);
> +
> +	host->dma_rx =3D loongson_spi_io_request_dma_chan(dev, "rx");
> +	if (IS_ERR(host->dma_rx))
> +		return PTR_ERR(host->dma_rx);
> +
> +	if (host->dma_tx && host->dma_rx) {
> +		/* Let SPI core provide and map dummy buffers for full-duplex DMA. */
> +		host->flags |=3D SPI_CONTROLLER_MUST_RX | SPI_CONTROLLER_MUST_TX;
> +		host->can_dma =3D loongson_spi_can_dma;
> +		dev_info(dev, "DMA channels acquired");
> +	} else if (host->dma_tx || host->dma_rx) {
> +		/* Full-duplex DMA needs both channels; one alone is invalid. */
> +		return dev_err_probe(dev, -EINVAL,
> +				     "Both 'tx' and 'rx' DMA channels are required");
> +	} else {
> +		dev_info(dev, "no DMA channels, using interrupt mode only");
> +	}

[Severity: Medium]
Can a runtime DMA channel allocation failure on the second channel abort
the entire SPI controller probe with -EINVAL?

loongson_spi_io_request_dma_chan() maps every non-EPROBE_DEFER error to
NULL, conflating a missing DT entry with runtime exhaustion or -ENOMEM.
On Loongson-2K0300 (which shares 8 DMA channels), if both tx and rx are
validly specified in DT but only one channel is free, tx succeeds while rx
fails (loongson2_cmc_dma_of_xlate() returns -EINVAL for a busy channel,
and of_dma_router_xlate() turns route exhaustion into -ENODEV).  Probe then
hits the single-channel error branch and leaves the SPI bus unavailable,
even though having zero free channels falls back cleanly to interrupt mode.
Falling back on partial acquisition would need dma_request_chan() and
dma_release_channel() (or registering devm cleanup only after both channels
succeed) so the acquired channel is not held unused.

> +
>  	loongson_spi_io_reginit(priv);
>  	loongson_spi_io_set_clk(priv, loongson_spi_io_calc_brint(priv, host->ma=
x_speed_hz));
>  	loongson_spi_writel(priv, LOONGSON_SPI_IO_IER_REG, 0);

[Severity: Low]
Should probe (or loongson_spi_io_reginit()) also clear
LOONGSON_SPI_IO_CR2_DMAEN_MASK in LOONGSON_SPI_IO_CR2_REG?

If firmware or a previous kexec kernel leaves RXDMAEN or TXDMAEN set, the
first interrupt-driven transfer runs with hardware DMA requests enabled
because loongson_spi_io_set_thresh() only updates the threshold bits and
CR2_DMAEN_MASK is not cleared until loongson_spi_io_unprepare_message().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796607746.gi=
t.zhoubinbin@loongson.cn?part=3D4
