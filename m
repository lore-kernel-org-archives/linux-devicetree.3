Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636071;
	b=2Xg15n4F2R1VWJIxQLpdjG96u0mcFb9MeknXIhRjFgdFi2dy6VwqKk1brvkGO2FopVyI
	 rHHZXDJA67xUkIZNPAD8zMVL4xkz9VBivyDAN4EWUHBWcVWbwySFoQv8RiaL4M9cVAkjN
	 FdqVZJ6eDbeZ20G4bQRMeiEGCf+QPjlbk4m9QjKXpj8wNYzd3BWyqns9pofDP4GfPJ+c5
	 oMZkDFJovd5BWehC5XG6io2y5ndA3XGwOoIlf21iGDOf881/PweS0MfFWGlMki5/uHKOn
	 OGMnbx536YunP/u5k2qNrSOUJMiFqGSLbG9X4AcdpJcf/XpbrQOdxQRO4uNWGNF9/Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636071;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=5sxxKbhbpuGN9wVAjS6fayPFhpjkzxB1RbNY6HjZu40=;
	b=5Lw4x+uFaJG9WW8OhbWrK6gdXS4/mW+n49dE48OzzJ9C3pvW8bg6y3GFLdgljKErOr5o
	 4LEd9z8qMfCubZElQ6qWMEQE/lbPyK+yHybzzBSzz7NzlNuwP+0+letU32Ur3y+Bv91n5
	 hOtrUJueLKmJHGnapKg6qk4oYU4YFK1NoVa5Utm4cxpJVk2LIC0RopF4/KQq+W/Rzj3Ll
	 ycGuq1G+SMhpmi+ahRF3nklOfJ9GYo7RcmMkZE54M9p4062tD3DJ4RCbBxggllwo3v7zn
	 hzyD1riTnsdzRo8LUf0cmUXQIn93QWldrQbvIoHDe0vL5kseHrDYRTor2kaMehyHVOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cQ+ljsn+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FCF0606A324
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:34:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cQ+ljsn+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E2E41F00A07;
	Mon,  7 Dec 2026 09:34:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796636070;
	bh=5sxxKbhbpuGN9wVAjS6fayPFhpjkzxB1RbNY6HjZu40=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cQ+ljsn+AGXkanEOW2RLttlPbUK2kFMFe/4NiKZ9abOeKKUSGJ8FdSPzivWYTXUSa
	 zdjeMOJ04pbPG+zxL0CwvLeqw7bJXd2UD/1tuf8uilvCCDjRLmV6HgCcDjuVAN7onw
	 l1Uvg6rf1klJuKGfLuvJ7bLGKNhJ8mK67Chh+pgc7qzSkGDL2shWoe3WwwZCJi52mn
	 xrqQh6wIG9s+e/OPK4i1lRDPdQuUe+ZpP/oNZevcmGXqZ78ATusSCwEEfF0ftPoYRf
	 8FVtwPGsVa07aJpLInyYaA7Wk331DEcFVn85cn2cA6KO7cx6s3chBPNzjtYjTbaKAK
	 mq1UvnEFEUjog==
Message-ID: <sashiko-outbox-253700@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/5] spi: dw-g2: Add support for Synopsys DWC SSI
 v2.02a controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prakriti Sharma" <Prakriti.Sharma@synopsys.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207085728.190151-3-prakriti@synopsys.com>
References: <20261207085728.190151-1-prakriti@synopsys.com>
 <20261207085728.190151-3-prakriti@synopsys.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:34:30 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 16 potential
issues to consider:
- [High] spi: dw-g2: spurious IRQ_NONE across per-source IRQs in
  dw_spi_g2_irq()
- [High] spi: dw-g2: missing linux/interrupt.h include in
  spi-dw-g2-mmio.c
- [Medium] spi: dw-g2: BAUDR=3D1 programmed in standard SPI mode without
  INST_L/ADDR_L
- [Medium] spi: dw-g2: missing SPI_CPOL and SPI_CPHA setup in
  dw_spi_g2_build_ctrlr0()
- [Medium] spi: dw-g2: stale ICR error bits not cleared in handle_err()
  or transfer_one()
- [Medium] spi: dw-g2: fixed 200 ms timeout in dw_spi_g2_wait_idle()
  aborts slow writes
- [Medium] spi: dw-g2: 1us sleep_us and fixed 200ms timeout in
  dw_spi_g2_wait_idle()
- [Medium] spi: dw-g2: dw_spi_g2_transfer_one() ignores multi-bit
  tx_nbits/rx_nbits
- [Medium] spi: dw-g2: transfer_one() drops native CS mid-message and
  ignores cs-gpios
- [Medium] spi: dw-g2: preemptible FIFO fill before IMR unmask in
  dw_spi_g2_transfer_one()
- [Medium] spi: dw-g2: busy-spin without cond_resched() in
  dw_spi_g2_xfer_fifo()
- [Medium] spi: dw-g2: dw_spi_g2_transfer_one() enables SSI and fills
  FIFO with SER set
- [Low] spi: dw-g2: unnecessary Kconfig dependency of SPI_DW_SSI_G2 on
  SPI_DESIGNWARE
- [Low] spi: dw-g2: undefined and non-W1C bits set in DW_SPI_G2_ICR_ALL
- [Low] spi: dw-g2: file-local core functions declared non-static in
  header
- [Low] spi: dw-g2: missing zero clk_rate check in probe and
  dw_spi_g2_init()
--

commit 57805c5be9e18879d9c821a046d4981fd673a1b5
Author: Prakriti Sharma <Prakriti.Sharma@synopsys.com>

spi: dw-g2: Add support for Synopsys DWC SSI v2.02a controller

This commit adds the core and MMIO platform drivers for the Synopsys
DesignWare SSI Gen2 (v2.02a) SPI controller.  It implements interrupt-driven
transfer_one() support for standard SPI devices and polled spi-mem
command-only and short register operations.

> diff --git a/drivers/spi/Kconfig b/drivers/spi/Kconfig
> index a7b343d124a9f..3c2a7ea543fde 100644
> --- a/drivers/spi/Kconfig
> +++ b/drivers/spi/Kconfig
> @@ -381,6 +381,27 @@ config SPI_DESIGNWARE
> =20
>  if SPI_DESIGNWARE
> =20
> +config SPI_DW_SSI_G2
> +	tristate "Synopsys Designware SSI Gen2 controller"
> +	depends on SPI_DESIGNWARE

[Severity: Low]
Does SPI_DW_SSI_G2 need to live inside if SPI_DESIGNWARE and depend on
SPI_DESIGNWARE?  The Gen2 modules do not reference any symbols or headers
from spi-dw.o, so this dependency forces platforms with only the Gen2
controller to build the Gen1 core driver as well (and blocks
SPI_DW_SSI_G2=3Dy when SPI_DESIGNWARE=3Dm).  Making SPI_DW_SSI_G2 standalone
with imply SPI_MEM would avoid that coupling.

[ ... ]

> diff --git a/drivers/spi/spi-dw-g2-core.c b/drivers/spi/spi-dw-g2-core.c
> new file mode 100644
> index 0000000000000..bda13e9c5e592
> --- /dev/null
> +++ b/drivers/spi/spi-dw-g2-core.c

[ ... ]

> +static u32 dw_spi_g2_build_ctrlr0(struct dw_spi_g2 *dws, u8 tmod, u8 frf)
> +{

[ ... ]

> +	ctrlr0 |=3D
> +	    FIELD_PREP(DW_SPI_G2_CTRLR0_DFS_MASK, DW_SPI_G2_DFS_ENCODE(dfs));
> +	ctrlr0 |=3D FIELD_PREP(DW_SPI_G2_CTRLR0_TMOD_MASK, tmod);
> +	ctrlr0 |=3D FIELD_PREP(DW_SPI_G2_CTRLR0_FRF_MASK, frf);
> +
> +	return ctrlr0;
> +}

[Severity: Medium]
Should dw_spi_g2_build_ctrlr0() set DW_SPI_G2_CTRLR0_SCPOL and
DW_SPI_G2_CTRLR0_SCPHA from dws->curr_spi->mode?

dw_spi_g2_init() advertises SPI_CPOL | SPI_CPHA in ctlr->mode_bits and
dw_spi_g2_supports_mem_ops() accepts those devices, but only
dw_spi_g2_transfer_one() ORs in SCPOL and SCPHA.  All spi-mem paths
(dw_spi_g2_cmd_only_setup() and dw_spi_g2_reg_op_setup()) write the
returned ctrlr0 directly, silently forcing Mode 0 and breaking Mode 1/2/3
SPI flash devices.

[ ... ]

> +static int dw_spi_g2_xfer_fifo(struct dw_spi_g2 *dws,
> +			       const u8 *tx_buf, u32 tx_len,
> +			       u8 *rx_buf, u32 rx_len)
> +{

[ ... ]

> +	while (tx_sent < tx_len || rx_got < rx_len) {
> +		sr =3D dw_spi_g2_readl(dws->regs, DW_SPI_G2_SR);
> +
> +		if (rx_got < rx_len && (sr & DW_SPI_G2_SR_RFNE)) {
> +			u8 val =3D dw_spi_g2_readl(dws->regs, DW_SPI_G2_DR0);
> +
> +			if (rx_buf)
> +				rx_buf[rx_got] =3D val;
> +			rx_got++;
> +			continue;
> +		}
> +
> +		if (tx_sent < tx_len && (sr & DW_SPI_G2_SR_TFNF) &&
> +		    (rx_got =3D=3D rx_len || tx_sent - rx_got < dws->fifo_len)) {
> +			dw_spi_g2_writel(dws->regs, DW_SPI_G2_DR0,
> +					 tx_buf ? tx_buf[tx_sent] : 0);
> +			tx_sent++;
> +			continue;
> +		}
> +
> +		if (ktime_after(ktime_get(), deadline)) {
> +			dev_err(dws->dev,
> +				"FIFO timeout: tx %u/%u rx %u/%u SR=3D0x%08x\n",
> +				tx_sent, tx_len, rx_got, rx_len, sr);
> +			return -ETIMEDOUT;
> +		}
> +		cpu_relax();
> +	}
> +
> +	return dw_spi_g2_wait_idle(dws);
> +}

[Severity: Medium]
Can this busy-wait loop hog the CPU without rescheduling on
CONFIG_PREEMPT_NONE kernels?

All callers enter from sleepable spi-mem context, and a 256-byte read
through dw_spi_g2_reg_op() at low valid bus clocks (down to min_speed_hz,
around 1.5 kHz at 100 MHz ssi_clk) spins here for over a second.  Once all
rx_len bytes are drained the shifter is already idle, so the trailing
dw_spi_g2_wait_idle() returns on the first poll without sleeping.  Calling
cond_resched() once tx_sent =3D=3D tx_len avoids long stalls without risking
TX FIFO underrun.

[ ... ]

> +static int dw_spi_g2_reg_op(struct dw_spi_g2 *dws, const struct spi_mem_=
op *op)
> +{

[ ... ]

> +	if (op->data.dir =3D=3D SPI_MEM_DATA_IN) {
> +		/* TMOD=3DTR returns one byte per byte sent */
> +		ret =3D dw_spi_g2_xfer_fifo(dws, NULL, 0, buf, len);
> +		if (!ret)
> +			memcpy(op->data.buf.in, &buf[echo_bytes],
> +			       op->data.nbytes);
> +	} else {
> +		ret =3D dw_spi_g2_wait_idle(dws);
> +	}

[Severity: Medium]
Can SPI_MEM_DATA_OUT transfers time out prematurely here at slow SPI clock
rates?

dw_spi_g2_init() advertises min_speed_hz down to clk_rate / 65534 (~1.5 kHz
at 100 MHz), where clocking 256 queued bytes takes ~1.34 s.  Unlike the
SPI_MEM_DATA_IN branch, which scales its deadline with
dw_spi_g2_xfer_timeout_us(), dw_spi_g2_wait_idle() hardcodes a 200 ms
timeout (DW_SPI_G2_TIMEOUT_US) and aborts valid slow writes (and very slow
dw_spi_g2_cmd_only() ops) with -ETIMEDOUT.

[ ... ]

> +void dw_spi_g2_program_baudr(struct dw_spi_g2 *dws, u32 freq)
> +{

[ ... ]

> +	dw_spi_g2_writel(dws->regs, DW_SPI_G2_BAUDR(dws->cs),
> +			 dw_spi_g2_baudr(dws, freq));
> +}

[Severity: Medium]
Can dw_spi_g2_program_baudr() program BAUDR=3D1 in standard SPI mode without
INST_L or ADDR_L?

dw_spi_g2_transfer_one() notes that BAUDR=3D1 is disallowed for standard SPI
without INST_L/ADDR_L and clamps to 2U, but dw_spi_g2_cmd_only_setup() and
dw_spi_g2_reg_op_setup() write SPI_CTRLR0=3D0 and call
dw_spi_g2_program_baudr() without that clamp (and dw_spi_g2_setup() does
the same).  Because dw_spi_g2_mmio_probe() sets dws->max_freq equal to
dws->clk_rate, any device that omits spi-max-frequency or sets it >=3D
ssi_clk gets BAUDR=3D1 and breaks flash communication.

[ ... ]

> +static int dw_spi_g2_transfer_one(struct spi_controller *ctlr,
> +				  struct spi_device *spi,
> +				  struct spi_transfer *xfer)
> +{

[ ... ]

> +	ctrlr0 =3D dw_spi_g2_build_ctrlr0(dws, DW_SPI_G2_CTRLR0_TMOD_TR,
> +					DW_SPI_G2_FRF_STANDARD);

[Severity: Medium]
Should dw_spi_g2_transfer_one() reject transfers with xfer->tx_nbits or
xfer->rx_nbits greater than SPI_NBITS_SINGLE?

dw_spi_g2_init() advertises Dual, Quad, and Octal flags in ctlr->mode_bits,
so __spi_validate() allows multi-bit transfers (for example from spidev)
through to transfer_one().  Because this function unconditionally programs
DW_SPI_G2_FRF_STANDARD, multi-bit requests silently run in 1-bit mode and
corrupt the transfer instead of returning -EOPNOTSUPP or -EINVAL.

[ ... ]

> +	dw_spi_g2_target_enable(dws, dws->cs);
> +	dw_spi_g2_enable(dws, true);

[Severity: Medium]
Can enabling SSI here while DW_SPI_G2_SER is already asserted and the TX
FIFO is empty clock out a spurious 0x00 byte?

spi_transfer_one_message() calls dw_spi_g2_set_cs() before
dw_spi_g2_transfer_one(), leaving SER set when dw_spi_g2_enable(dws, true)
runs.  In contrast, the spi-mem paths clear SER before enabling SSI,
prefill DR0, and assert SER last.

> +
> +	dws->irq_xfer =3D true;
> +
> +	dw_spi_g2_irq_xfer_setup(dws);
> +	dw_spi_g2_irq_writer(dws);
> +	if (dws->irq_tx_rem)
> +		dw_spi_g2_umask_intr(dws, DW_SPI_G2_IMR_XFER_ERR);
> +	else
> +		dw_spi_g2_umask_intr(dws, DW_SPI_G2_IMR_XFER_ERR &
> +				     ~DW_SPI_G2_ISR_TXEI);

[Severity: Medium]
Can priming the TX FIFO here in preemptible context with IRQs enabled drop
native CS mid-transfer?

Because SER is already set and SSI is enabled, shifting starts on the
first DR0 write while IMR is still masked.  If an interrupt or preemption
hits during dw_spi_g2_irq_writer() or before dw_spi_g2_umask_intr(), the
TX FIFO drains and the hardware automatically de-asserts native CS,
splitting the SPI transaction.  Holding dws->irq_lock with
spin_lock_irqsave() across enabling SSI, priming DR0, and unmasking IMR
(or letting TXEI perform the initial fill) would close this window.

[ ... ]

> +static void dw_spi_g2_handle_err(struct spi_controller *ctlr,
> +				 struct spi_message *msg)
> +{
> +	struct dw_spi_g2 *dws =3D spi_controller_get_devdata(ctlr);
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&dws->irq_lock, flags);
> +	dws->irq_xfer =3D false;
> +	dw_spi_g2_mask_intr(dws, DW_SPI_G2_IMR_XFER_ERR);
> +	dw_spi_g2_enable(dws, false);
> +	spin_unlock_irqrestore(&dws->irq_lock, flags);
> +}

[Severity: Medium]
Should dw_spi_g2_handle_err() (or dw_spi_g2_transfer_one() before
unmasking IMR) clear DW_SPI_G2_ICR and drain stale RX FIFO entries?

Sticky FIFO error bits latched during an aborted or timed-out transfer
stay set in hardware.  When the next healthy dw_spi_g2_transfer_one()
unmasks DW_SPI_G2_IMR_XFER_ERR, dw_spi_g2_irq_handle() immediately sees
DW_SPI_G2_ISR_FIFO_ERR and fails the new transfer with -EIO.

> +
> +static irqreturn_t dw_spi_g2_irq_handle(struct dw_spi_g2 *dws)
> +{
> +	u32 isr, icr =3D 0;
> +
> +	isr =3D dw_spi_g2_readl(dws->regs, DW_SPI_G2_ISR);
> +	if (!isr)
> +		return IRQ_NONE;

[ ... ]

> +	dw_spi_g2_irq_reader(dws);
> +	if (!dws->irq_rx_rem) {
> +		dw_spi_g2_irq_finalize(dws, 0);
> +		return IRQ_HANDLED;
> +	}
> +
> +	if (dws->irq_rx_rem <=3D dw_spi_g2_readl(dws->regs, DW_SPI_G2_RXFTLR))
> +		dw_spi_g2_writel(dws->regs, DW_SPI_G2_RXFTLR, dws->irq_rx_rem - 1);
> +
> +	if (isr & DW_SPI_G2_ISR_TXEI) {
> +		dw_spi_g2_irq_writer(dws);
> +		if (!dws->irq_tx_rem)
> +			dw_spi_g2_mask_intr(dws, DW_SPI_G2_ISR_TXEI);
> +	}
> +
> +	return IRQ_HANDLED;
> +}

[Severity: High]
Can servicing both RX and TX in dw_spi_g2_irq_handle() cause spurious
IRQ_NONE returns when the four per-source IRQs are wired?

In full-duplex transfers larger than dws->fifo_len, TXFTLR (level) and
RXFTLR (level - 1) cause txe and rxf to fire together at every half-FIFO
boundary:

CPU0 (rxf IRQ)                    CPU1 (txe IRQ)
dw_spi_g2_irq()                   dw_spi_g2_irq()
  spin_lock(&dws->irq_lock)         spin_lock(&dws->irq_lock) (waits)
  dw_spi_g2_irq_handle()
    dw_spi_g2_irq_reader()
    dw_spi_g2_irq_writer()
  spin_unlock(&dws->irq_lock)
                                    dw_spi_g2_irq_handle()
                                      isr =3D readl(DW_SPI_G2_ISR) -> 0
                                      return IRQ_NONE  <-- spurious

Under sustained traffic where one line consistently wins the lock and
clears both sources, note_interrupt() can disable the losing IRQ line,
hanging subsequent transfers that depend on it to complete.

[ ... ]

> +int dw_spi_g2_init(struct dw_spi_g2 *dws)
> +{

[ ... ]

> +	ctlr->bits_per_word_mask =3D SPI_BPW_MASK(8);
> +	ctlr->flags =3D 0;
> +
> +	ctlr->setup =3D dw_spi_g2_setup;
> +	ctlr->set_cs =3D dw_spi_g2_set_cs;
> +	ctlr->transfer_one =3D dw_spi_g2_transfer_one;

[Severity: Medium]
Can multi-transfer spi_message transactions hold chip select across
transfers with this setup?

dw_spi_g2_mem_caps notes that native CS de-asserts as soon as the TX FIFO
drains, and dw_spi_g2_irq_finalize() / dw_spi_g2_transfer_one() also
toggle SSIENR and DEDICATED_CS_EN between transfers, breaking standard
multi-segment messages such as spi_write_then_read().  Unlike
spi-dw-core.c, dw_spi_g2_init() leaves ctlr->use_gpio_descriptors false
and ctlr->flags =3D 0, so DT cs-gpios are silently ignored as well.

[ ... ]

> diff --git a/drivers/spi/spi-dw-g2-mmio.c b/drivers/spi/spi-dw-g2-mmio.c
> new file mode 100644
> index 0000000000000..194779d77aa88
> --- /dev/null
> +++ b/drivers/spi/spi-dw-g2-mmio.c
> @@ -0,0 +1,161 @@
> +// SPDX-License-Identifier: GPL-2.0-only OR MIT
> +
> +#include <linux/bits.h>
> +#include <linux/clk.h>
> +#include <linux/module.h>
> +#include <linux/of.h>
> +#include <linux/platform_device.h>
> +#include <linux/reset.h>
> +
> +#include "spi-dw-g2.h"

[Severity: High]
Is #include <linux/interrupt.h> missing here?

dw_spi_g2_mmio_probe() calls devm_request_irq(), which is declared in
linux/interrupt.h, while spi-dw-g2.h only includes linux/irqreturn.h.
On DT-only builds with CONFIG_ACPI=3Dn this fails to compile with an
implicit declaration of devm_request_irq().

[ ... ]

> +	dws->clk_rate =3D clk_get_rate(dwsmmio->clk);

[Severity: Low]
Should probe reject a zero clk_get_rate() here?

If clk_get_rate() returns 0 (for example when CONFIG_HAVE_CLK is disabled
or the clock provider reports 0), dw_spi_g2_init() falls back
dws->max_freq to 100 MHz while leaving dws->clk_rate at 0.  That leaves
ctlr->min_speed_hz at 0 and makes dw_spi_g2_baudr() return 1 (passthrough)
for every requested speed.

[ ... ]

> diff --git a/drivers/spi/spi-dw-g2.h b/drivers/spi/spi-dw-g2.h
> new file mode 100644
> index 0000000000000..97ca19a42600f
> --- /dev/null
> +++ b/drivers/spi/spi-dw-g2.h

[ ... ]

> +/* Clear all writable bits */
> +#define DW_SPI_G2_ICR_ALL               0x0003AFFF

[Severity: Low]
Does DW_SPI_G2_ICR_ALL set bits that are not defined W1C clear bits?

The bitwise OR of the defined DW_SPI_G2_ICR_* macros above is 0x0003ADEE,
whereas 0x0003AFFF also sets bits 0 (TXEI), 4 (RXFI), and undefined bit 9.
Defining DW_SPI_G2_ICR_ALL by ORing the DW_SPI_G2_ICR_* macros would keep
it consistent with the register definitions and the comment in
dw_spi_g2_mmio_probe().

[ ... ]

> +/* APIs */
> +int dw_spi_g2_setup(struct spi_device *spi);
> +
> +int dw_spi_g2_init(struct dw_spi_g2 *dws);
> +
> +int dw_spi_g2_adjust_mem_op_size(struct spi_mem *mem, struct spi_mem_op =
*op);
> +
> +irqreturn_t dw_spi_g2_irq(int irq, void *dev_id);
> +
> +u32 dw_spi_g2_op_freq(struct dw_spi_g2 *dws,
> +		      const struct spi_mem_op *op);
> +void dw_spi_g2_program_baudr(struct dw_spi_g2 *dws, u32 freq);

[Severity: Low]
This isn't a bug, but dw_spi_g2_setup(), dw_spi_g2_adjust_mem_op_size(),
dw_spi_g2_op_freq(), and dw_spi_g2_program_baudr() are only used inside
spi-dw-g2-core.c and are not exported.  They can be marked static there
and dropped from this header.

[ ... ]

> +static inline int dw_spi_g2_wait_idle(struct dw_spi_g2 *dws)
> +{
> +	u32 sr;
> +
> +	return readl_poll_timeout(dws->regs + DW_SPI_G2_SR, sr,
> +				  (sr & DW_SPI_G2_SR_TFE) &&
> +				  !(sr & DW_SPI_G2_SR_BUSY),
> +				  1, DW_SPI_G2_TIMEOUT_US);
> +}

[Severity: Medium]
Is sleep_us=3D1 intended in readl_poll_timeout() here?

In poll_timeout_us(), sleep_us=3D1 expands to usleep_range(1, 1) with zero
timer slack.  Because dw_spi_g2_cmd_only() and dw_spi_g2_reg_op() call
dw_spi_g2_wait_idle() immediately after asserting CS, the first SR read
misses and forces an hrtimer sleep/wakeup on every short command and write
chunk; dw_spi_g2_wait_tfnf() and dw_spi_g2_wait_rfne() use the same 1 us
interval.  The hardcoded 200 ms DW_SPI_G2_TIMEOUT_US also times out slow
writes instead of scaling with bus speed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207085728.1901=
51-1-prakriti@synopsys.com?part=3D2
