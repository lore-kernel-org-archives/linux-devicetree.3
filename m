Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798178357;
	b=JgD4erV25WlsfTCkvCQ/4rMDJ9FKECKVvcTkzWQNeXVlxuPu8KBoUGSrdjt6Y+/KGpMn
	 a/bSWS6V6IAynLHHypOROxyMbOVZz1BcgVHyJpwsKGZk3kOBDX7pDLsxUgMRug0CWZeO+
	 kc3+3iM/ZtLfphMWh16NTkd4UEsfAGKEHdzvYCSULKGQnQE4pLQda2y0rsSwy8798Chzp
	 rr/wHKJWUU3Ivw+/i19k1lWGzcqld5s3iyojcVyueclLnEgddxPnS/Gv3e+SOt/gTLNyB
	 R9uEzBz8yn2rz85K3IJ6OOik/4+t3gmq+2zrzxwKMZmuSbgoPeoVW9y0CceS3VulwPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798178357;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eVbxgtq+ndbnvnbl75jHss4PZTXFJgvePa4GPFlWgsU=;
	b=tm0WSvWXDdPaNh9z5b8WbDOiae/JDvYGuGOZuSrgqJt7kRk3R7ysNp4BXP95YvRutGNh
	 Jxc+dvMo3e1C5UnFtSKj7qjplPJg9O9Yo/zGllSQP7yUWptFNn2kgUqwjLNReOk0OW6GU
	 dgCcsS9C6oKySMqFWAHooX9juojBj0muI1nTHuyPhFt7F9A1cenLki3LPbWDr3Qad0Ztr
	 +6TxKbUVr3X4nLSlTKk6U6mPpvDLhTJBxtKsEq6H/5QhSyjEbYGDRavZGoe9G2bEHpdON
	 rBZUqAX97xtHyJkRs2thx5BDjdOIIEVAg17u0eO/VNOfirQorvvtSxBWPn3XOFoAFgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dGlMw+LM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53E4B606A31A
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 05:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dGlMw+LM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3BEA1F000D9;
	Fri, 25 Dec 2026 05:59:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798178357;
	bh=eVbxgtq+ndbnvnbl75jHss4PZTXFJgvePa4GPFlWgsU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dGlMw+LMN8whrQSwDsllEvUpX+RASw6qJ5CUsRMrROLzUst5JP5KYabLkTDaGBC5B
	 S1gk6i1nkf6hMVVMVWqi6fiPHLf+KXab1Y8Hm4adBuvd9ScrNINklAW7nSE8tx/y1n
	 3jsWJ0/c6COFv95tC70QicNilj3cuh9LHo1WIBKNJowxIgWb6NiuyhLdRU1IkBq2HR
	 VBh78TLz57vnAonNw6LqgAEHfDmkOCCxkAnMAu7hjL157Cd4aXj6YoYqKq7eWubyxX
	 BFEFiqxTr/6p7e7VBPk8quHKi2CrFoNaTU91J88SxT9/3uAl5SBP0J06Ep4giBD2yx
	 2LLpVzN+n9XsQ==
Message-ID: <sashiko-outbox-287938@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/5] spi: dw-g2: Add support for Synopsys DWC SSI
 v2.02a controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prakriti Sharma" <Prakriti.Sharma@synopsys.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225045916.410247-3-prakriti@synopsys.com>
References: <20261225045916.410247-1-prakriti@synopsys.com>
 <20261225045916.410247-3-prakriti@synopsys.com>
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
Date: Fri, 25 Dec 2026 05:59:16 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] spi: dw-g2: GPIO-CS target disabled in prepare_message() and
  irq_finalize()
- [Medium] spi: dw-g2: hardirq busy-poll stall in
  dw_spi_g2_irq_finalize()
- [Medium] spi: dw-g2: inflated busy-spin in dw_spi_g2_wait_idle()
  defeats sleep fallback
- [Low] spi: dw-g2: data race on ctlr->cur_msg->status on transfer
  timeout
--

commit fe082bf8b92b3f811617b9706042a069494f6379
Author: Prakriti Sharma <Prakriti.Sharma@synopsys.com>

spi: dw-g2: Add support for Synopsys DWC SSI v2.02a controller

This commit adds a core and MMIO platform driver for the Synopsys
DesignWare SSI Gen2 (v2.02a) SPI controller, supporting interrupt-driven
transfer_one() transfers and polled spi-mem command-only and short
register operations.

> diff --git a/drivers/spi/spi-dw-g2-core.c b/drivers/spi/spi-dw-g2-core.c
> new file mode 100644
> index 0000000000000..a0adbc99f362c
> --- /dev/null
> +++ b/drivers/spi/spi-dw-g2-core.c

[ ... ]

> +static int dw_spi_g2_wait_idle(struct dw_spi_g2 *dws)
> +{
> +	u32 sr;
> +
> +	if (!readl_poll_timeout_atomic(dws->regs + DW_SPI_G2_SR, sr,
> +				       (sr & DW_SPI_G2_SR_TFE) &&
> +				       !(sr & DW_SPI_G2_SR_BUSY),
> +				       0, DW_SPI_G2_IDLE_SPIN_US))
> +		return 0;
> +
> +	return readl_poll_timeout(dws->regs + DW_SPI_G2_SR, sr,
> +				  (sr & DW_SPI_G2_SR_TFE) &&
> +				  !(sr & DW_SPI_G2_SR_BUSY),
> +				  DW_SPI_G2_IDLE_POLL_US,
> +				  dw_spi_g2_xfer_timeout_us(dws, dws->fifo_len));
> +}

[Severity: Medium]
Does readl_poll_timeout_atomic() with delay_us =3D 0 spin far longer than
DW_SPI_G2_IDLE_SPIN_US here?

poll_timeout_us_atomic() does not read ktime_get(); when delay_us is 0 it
counts each loop iteration as 1 ns, so 20 us becomes 20,001 barriered
readl() calls (~1-10 ms of busy-spinning).  That defeats the sleeping
fallback on long FIFO fills.  Since dw_spi_g2_wait_idle() already sleeps
below, readl_poll_timeout() with sleep_us =3D 0 would enforce a real 20 us
wall-clock spin budget via ktime_get().

[ ... ]

> +static void dw_spi_g2_irq_finalize(struct dw_spi_g2 *dws, int status)
> +{
> +	struct spi_controller *ctlr =3D dws->ctlr;
> +	u32 sr;
> +
> +	dws->irq_xfer =3D false;
> +	dw_spi_g2_mask_intr(dws, DW_SPI_G2_IMR_XFER_ERR);
> +
> +	/*
> +	 * The last RX byte can land before the final SCLK edge and the CS
> +	 * hold time, so let the shifter go idle before disabling the SSI.
> +	 */
> +	if (!status &&
> +	    readl_poll_timeout_atomic(dws->regs + DW_SPI_G2_SR, sr,
> +				      !(sr & DW_SPI_G2_SR_BUSY), 0,
> +				      dw_spi_g2_bus_time_us(dws, 1)))
> +		status =3D -ETIMEDOUT;

[Severity: Medium]
Can this busy-poll lock up the CPU in hardirq with dws->irq_lock held?

dw_spi_g2_irq_finalize() runs inside dw_spi_g2_irq() under dws->irq_lock.
Because readl_poll_timeout_atomic() with delay_us =3D 0 counts 1 iteration =
as
1 ns, dw_spi_g2_bus_time_us(dws, 1) inflates into ~10.5 million MMIO reads
(~0.5-5 s) at ctlr->min_speed_hz if SR_BUSY fails to clear, stalling local
interrupts and blocking dw_spi_g2_handle_err() or sibling multi_irq CPUs.
Using a non-zero delay_us with a bounded cap, or deferring the wait out of
hardirq, would avoid the stall.

> +	dw_spi_g2_transfer_end(dws);
> +
> +	if (status && ctlr->cur_msg)
> +		ctlr->cur_msg->status =3D status;
> +
> +	spi_finalize_current_transfer(ctlr);
> +}

[Severity: Low]
Can this write to ctlr->cur_msg->status race with
spi_transfer_one_message() on a transfer timeout?

When spi_transfer_wait() times out, spi_transfer_one_message() writes and
reads msg->status without dws->irq_lock before ctlr->handle_err() quiesces
the IRQ handler:

CPU0                            CPU1
spi_transfer_one_message()
  spi_transfer_wait()
    -> -ETIMEDOUT
  msg->status =3D -ETIMEDOUT;     <hardirq> dw_spi_g2_irq()
                                  spin_lock(&dws->irq_lock)
                                  dw_spi_g2_irq_finalize(..., -EIO)
  if (msg->status && ...)           ctlr->cur_msg->status =3D -EIO;
                                      <-- data race
  ctlr->handle_err(ctlr, msg)

Reporting errors via xfer->error |=3D SPI_TRANS_FAIL_IO (which
spi_transfer_wait() checks only after completion) avoids concurrent writes
to cur_msg->status from hardirq.

[ ... ]

> +static int dw_spi_g2_prepare_message(struct spi_controller *ctlr,
> +				     struct spi_message *msg)
> +{
> +	struct dw_spi_g2 *dws =3D spi_controller_get_devdata(ctlr);
> +	struct spi_transfer *xfer;
> +
> +	if (spi_get_csgpiod(msg->spi, 0)) {
> +		dws->cs =3D dw_spi_g2_hw_cs(msg->spi);
> +		dws->curr_spi =3D msg->spi;
> +		dw_spi_g2_enable(dws, false);
> +		dw_spi_g2_target_disable(dws, dws->cs);
> +		dw_spi_g2_writel(dws->regs, DW_SPI_G2_CTRLR0(dws->cs),
> +				 dw_spi_g2_build_ctrlr0(dws, DW_SPI_G2_CTRLR0_TMOD_TR,
> +							DW_SPI_G2_FRF_STANDARD));
> +		dw_spi_g2_enable(dws, true);
> +		return 0;
> +	}

[Severity: High]
Should dw_spi_g2_prepare_message() call dw_spi_g2_target_enable() before
dw_spi_g2_enable(dws, true) here?

Every other enable path in this driver enables BIT(dws->cs) in
DW_SPI_G2_DEDICATED_CS_EN before enabling SSIENR.  Leaving the per-CS
register bank disabled means the new SCPOL/SCPHA setting in CTRLR0(dws->cs)
is not active when spi_transfer_one_message() asserts the GPIO chip select,
so CPOL=3D1 devices see SCLK transition after CS is already active, injecti=
ng
a spurious leading clock edge.

In addition, on multi-transfer GPIO-CS messages (including spi-mem ops on
cs-gpios), dw_spi_g2_irq_finalize() unconditionally calls
dw_spi_g2_transfer_end(), disabling SSIENR and DEDICATED_CS_EN between
transfers while GPIO CS remains asserted.  Also, if a GPIO-CS message has
only zero-length or bufferless transfers so transfer_one() is skipped,
SSIENR is left enabled because no unprepare_message callback is registered.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225045916.4102=
47-1-prakriti@synopsys.com?part=3D2
