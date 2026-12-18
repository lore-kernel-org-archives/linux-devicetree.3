Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579414;
	b=cV6XaNenPy6mZx9zr+IabzKNKSNMNnCgeemqtnqkIMb5YMdZfdRrkVyirdVFPs5sZI9j
	 0aeyrygJeI7StrgvwvYqCYfIcBqumQtVL5PVKI19hqZ/nJgP9kRIxL2EdcDmPbbc/6zOf
	 cd6++MFPFJpZj4zPsPWKU0CrQqp+z6LyDY/NaXkodJctXtLTKQYCUn6EuQ5Fpy2kGJX6u
	 tbjvVlZiDsCgRybnEZD8hdMx22C8W5DfDIXAvFr+1OB5Csm2uS1myKPZW+skxJOEJ2zZu
	 X7fQwJkbwEOwKYI9jUWwDQewBGvZx5gY+BTCFRGwmwrEvFMyxWCaXyFaWosVvsakpPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579414;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p4TOmQ4vqPasGyUYTw9t284GDmux5fJZHvHVpVCMJuw=;
	b=g9NxWUZIsC2Hwj7bxw/NBVxGahm7fe//fctiXZqn+2dpiZhoqq2OLe1tzaT4xMyXDHlX
	 ISdjx/lzRlKRtShUF4xB+t9B/oLI00GzLz3RLmmE9cnT2RTanIWcxIGzeoxBRuJ+M/Alb
	 VWYlFAZyH/swiT984kHsKWwYIpmfHHYIhqVVTA+cS+xpePU0U72PuHXO3uOIUSxePd+Nd
	 f91o3BLI7AqDBTNBbe+Qh4kN7YTYQbNx+dpzyTaOCq1nwSfAOYkxIzljnFHRbClTeIclv
	 9VUbCrRNKTwESj2zNJ69KnfdMz+QmcbKvvg5g7+zwitM/rcHkOCCN0/Chnu26sJWp6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgznoD1C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E985606A331
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:36:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgznoD1C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0D7E1F000DA;
	Fri, 18 Dec 2026 07:36:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797579413;
	bh=p4TOmQ4vqPasGyUYTw9t284GDmux5fJZHvHVpVCMJuw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mgznoD1CvmDYZqYmK6LUe5Ky+ryrLlsCVk4O9TNI51hDFLBtg6hbL7vL1IoYl2FhE
	 9rca4VoP++0zfGd+PgM1hxWOi3j2CU46uiqraVG4DSAFta+3AY8I9JOktIJF4E7Smm
	 cJxMbmbMoCMqgTL9y99J1Z2sTrfNr97+Av2lMF6puP9XiEzxVMohj5i0f9D4II8Oxo
	 KXTDflgC1mQk1TqcKuttu/Cd8VpAIbiylx2Hf6btMgzldeLtmmaUO7kYn+iBHicM2T
	 sSy7W1RHfpzf/URHpFJUVozVHzQmafVX2iVxkVOMzaDo6Trhogu5vp0Qb8R8STY0lz
	 6qmhs7YETTpnA==
Message-ID: <sashiko-outbox-276926@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/5] spi: dw-g2: Add support for Synopsys DWC SSI
 v2.02a controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prakriti Sharma" <Prakriti.Sharma@synopsys.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218071053.127477-3-prakriti@synopsys.com>
References: <20261218071053.127477-1-prakriti@synopsys.com>
 <20261218071053.127477-3-prakriti@synopsys.com>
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
Date: Fri, 18 Dec 2026 07:36:53 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] spi: dw-g2: CPOL/CPHA not set before GPIO CS assert and SSI
  disabled mid-msg
- [Medium] spi: dw-g2: zero-slack 1 us hrtimer sleep in
  dw_spi_g2_wait_idle()
- [Medium] spi: dw-g2: dw_spi_g2_adjust_mem_op_size() clamps GPIO-CS
  spi-mem ops to FIFO
- [Medium] spi: dw-g2: dw_spi_g2_irq_finalize() disables SSI before
  SR_BUSY clears
- [Low] spi: dw-g2: dw_spi_g2_xfer_fifo() skips cpu_relax() on read
  polling loop
--

commit 91cc167b1c5cf6867b359768fc9d992b543d3c5c
Author: Prakriti Sharma <Prakriti.Sharma@synopsys.com>

spi: dw-g2: Add support for Synopsys DWC SSI v2.02a controller

This commit introduces the core and MMIO platform driver for the Synopsys
DesignWare SSI Gen2 (v2.02a) SPI controller, providing IRQ-driven
transfer_one() support and polled spi-mem command-only and short register
operations.

> diff --git a/drivers/spi/spi-dw-g2-core.c b/drivers/spi/spi-dw-g2-core.c
> new file mode 100644
> index 0000000000000..9e195d92ad9d3
> --- /dev/null
> +++ b/drivers/spi/spi-dw-g2-core.c
> @@ -0,0 +1,1068 @@

[ ... ]

> +static int dw_spi_g2_wait_idle(struct dw_spi_g2 *dws)
> +{
> +	u32 sr;
> +
> +	return readl_poll_timeout(dws->regs + DW_SPI_G2_SR, sr,
> +				  (sr & DW_SPI_G2_SR_TFE) &&
> +				  !(sr & DW_SPI_G2_SR_BUSY),
> +				  1, dw_spi_g2_xfer_timeout_us(dws, dws->fifo_len));
> +}

[Severity: Medium]
Should readl_poll_timeout() avoid passing a 1 us sleep interval here?

poll_timeout_us() expands a non-zero sleep_us to
usleep_range((sleep_us >> 2) + 1, sleep_us), so sleep_us=3D1 becomes
usleep_range(1, 1) with zero timer coalescing slack.  Since
dw_spi_g2_cmd_only() and dw_spi_g2_reg_op() call dw_spi_g2_wait_idle()
immediately after asserting CS, the first status read misses and triggers
hrtimer setup and wakeup overhead on every op, or repeated 1 us hrtimer
interrupts during slower multi-millisecond FIFO writes.  Using sleep_us=3D0
for short waits or a larger sleep interval (>=3D 10 us) would avoid this.

[ ... ]

> +static int dw_spi_g2_xfer_fifo(struct dw_spi_g2 *dws,
> +			       const u8 *tx_buf, u32 tx_len,
> +			       u8 *rx_buf, u32 rx_len)
> +{

[ ... ]

> +		if (tx_sent =3D=3D tx_len)
> +			cond_resched();
> +		else
> +			cpu_relax();
> +	}

[Severity: Low]
Does this skip cpu_relax() on polled reads when no other task needs
rescheduling?

dw_spi_g2_reg_op() calls dw_spi_g2_xfer_fifo() with tx_len =3D=3D 0, so
tx_sent =3D=3D tx_len is always true and the else branch never runs.  When
cond_resched() returns without rescheduling, the loop tight-spins on
readl(DW_SPI_G2_SR) and ktime_get() without a CPU pause hint, which can
saturate the MMIO bus or starve SMT siblings at low SPI clock rates.
Calling cpu_relax() unconditionally after cond_resched() avoids this.

[ ... ]

> +static void dw_spi_g2_irq_finalize(struct dw_spi_g2 *dws, int status)
> +{
> +	struct spi_controller *ctlr =3D dws->ctlr;
> +
> +	dws->irq_xfer =3D false;
> +	dw_spi_g2_mask_intr(dws, DW_SPI_G2_IMR_XFER_ERR);
> +	dw_spi_g2_transfer_end(dws);
> +
> +	if (status && ctlr->cur_msg)
> +		ctlr->cur_msg->status =3D status;
> +
> +	spi_finalize_current_transfer(ctlr);
> +}

[Severity: Medium]
Can dw_spi_g2_irq_finalize() disable SSI before DW_SPI_G2_SR_BUSY clears?

dw_spi_g2_irq_handle() calls dw_spi_g2_irq_finalize() as soon as the final
byte is popped from DR0, which immediately clears SSIENR, SER, and
DEDICATED_CS_EN via dw_spi_g2_transfer_end().  In CPHA=3D0 modes (SPI Mode 0
and 2), the last bit is sampled on the leading edge of the final SCLK cycle
half a clock period before the trailing edge and CS hold time finish, so
disabling SSIENR right away at slower clock rates can truncate the last
clock pulse or corrupt the frame.  Notice that dw_spi_g2_xfer_fifo() waits
for SR_TFE and !SR_BUSY before ending the transfer, and the Gen1 driver's
dw_spi_transfer_handler() does not disable SSIENR in the ISR.

[ ... ]

> +static int dw_spi_g2_adjust_mem_op_size(struct spi_mem *mem,
> +					struct spi_mem_op *op)
> +{
> +	struct dw_spi_g2 *dws =3D spi_controller_get_devdata(mem->spi->controll=
er);
> +	u32 limit =3D DW_G2_MAX_CHUNK;
> +
> +	/*
> +	 * Standard-SPI ops are sent by reg_op() as one TR/TO FIFO stream:
> +	 * cmd + addr + dummy + data must fit the FIFO in a single fill.
> +	 */
> +	if (dw_spi_g2_op_is_std_spi(op)) {
> +		u32 hdr =3D op->cmd.nbytes + op->addr.nbytes + op->dummy.nbytes;
> +		u32 fifo =3D min_t(u32, dws->fifo_len, DW_SPI_G2_REG_OP_BUF_SIZE);
> +
> +		if (hdr >=3D fifo)
> +			return -EINVAL;
> +		limit =3D fifo - hdr;
> +	}
> +
> +	if (op->data.nbytes)
> +		op->data.nbytes =3D min_t(u32, op->data.nbytes, limit);
> +
> +	return 0;
> +}

[Severity: Medium]
Should dw_spi_g2_adjust_mem_op_size() skip the FIFO clamp for GPIO-CS
devices?

spi_mem_exec_op() bypasses exec_op() when spi_get_csgpiod(mem->spi, 0) is
set and falls back to spi_sync() -> dw_spi_g2_transfer_one(), which handles
arbitrary lengths, yet spi_mem_adjust_op_size() still invokes
adjust_op_size() unconditionally.  Clamping standard-SPI ops to a single
FIFO fill splits 256-byte SPI-NOR page programs into two separate program
cycles on cs-gpios flash devices, roughly halving write throughput.

[ ... ]

> +static int dw_spi_g2_prepare_message(struct spi_controller *ctlr,
> +				     struct spi_message *msg)
> +{
> +	struct spi_transfer *xfer;
> +
> +	if (spi_get_csgpiod(msg->spi, 0))
> +		return 0;

[Severity: High]
As reported by Mark Brown on v3 [1], does returning early here leave
CPOL/CPHA unconfigured when GPIO CS is asserted, and disable SSI between
transfers in a message?

spi_transfer_one_message() asserts GPIO CS via spi_set_cs() after
prepare_message() and before transfer_one().  Because dw_spi_g2_setup()
never writes CTRLR0 and dw_spi_g2_transfer_one() only programs SCPOL/SCPHA
and enables DEDICATED_CS_EN and SSIENR after CS is already active, SCLK can
idle at the wrong polarity on CPOL=3D1 devices (SPI Mode 2/3) and inject a
spurious leading clock edge.  In addition, dw_spi_g2_irq_finalize() calls
dw_spi_g2_transfer_end() at the end of every transfer, disabling SSIENR and
DEDICATED_CS_EN mid-message while GPIO CS remains asserted.

See commit 0877b0b54a4c ("spi: dw: configure CPOL/CPHA for each message
before sending") in spi-dw-core.c for how the Gen1 driver configures CTRLR0
and enables the controller in prepare_message() for GPIO-CS devices.

[1] https://lore.kernel.org/r/179685694166.65207.8072430929333538927.b4-rev=
iew@b4

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218071053.1274=
77-1-prakriti@synopsys.com?part=3D2
