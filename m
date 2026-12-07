Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609494;
	b=jfmqW5VR/uRCj+T6j1896q3Zot26+QOOqQw6XSX20t8Yzl5QSzW2thC0TBAyOsMhkxZ+
	 1ubwx7l0ADLLB8crcQnF/kjfHSFbVvYzZv6/Sz4gggrprTem9e+YCqQOukyZjAEwx2g+F
	 1ahSLiH59z+TW5gHKMnsnZaTlRctSkSxOIDnPKp9vIB5PIpmrCjvlZVp7Ty2IzJtG3pLZ
	 qmm7XwW4zDN1rQpyUuOeSmSfz/jGbuQkdTJyP7uScJ9Gi25jrxGaWi0HR+b6mL57TZQzJ
	 KW0ilfMEGjKB7Az6DxfgE1FY5PutAGKlvEATuJRRm/APsG4jDa86IuuJUYDEemMLTIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609494;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=bUYgdNSZbkzbX20mYf7kmPnLthpv0QT6XL9O/2YjAw4=;
	b=gwRvgr7HQNpNPAPoptOghx8Q/PSyDFMvzAOJhonL+b5ndKA2uAYsf7evRXYtzUfMpfG5
	 plxPeZWjaPsi6va1YV1sh/ao2YEYiGTMwig7EdE89H7NaLhOYP9Kierwy5nJ0isnzjr9t
	 P8HUoiPJqo75yfQDW/zHrmtU3yH6keQ1LrDJ0KP//XguO2jKOPQGAsMVqbJCL+4R5XGJr
	 D2CWXRKcFmONv4dfrPhY6nZPxgtjkJn8iW6hHL3uyvFypjRqT4nR/KmGT1VtSyY85K7vX
	 qCzP3NucQSSgmMaQuZT4t+JTPYLAEKnh7/UmYe3hifFUDQJ+f8j4lzjJnBJLrwNcQaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lkvDDr96;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66FA9606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 02:11:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lkvDDr96
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3F8D1F0093B;
	Mon,  7 Dec 2026 02:11:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796609493;
	bh=bUYgdNSZbkzbX20mYf7kmPnLthpv0QT6XL9O/2YjAw4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lkvDDr961CKLpU/JUfwpHpBCG8/lcuNKG/Yey0IIz3pCUJmMcJKJ8wxr5j6luQuXz
	 SEPlHfk/msaBLeSAXaPDXnz9D86G3q4+5qLV5ZUu/e3eFEFJsQCKeNY0KslhU2H7aE
	 iEERmEHcytkHBkygR847ipqE0KEFzDEzsLixCb8T+xqk6m0IyOH91NZTmXkRLyRpDJ
	 7GBZaHkezFIp6lbfQq1Em/30LeANzhfPRr7BVWoe04/vT4pbdPwuZc9vdx7Nh20sRm
	 w46id/5Qzz4Asv6BG7odxe3MPS6W6GvkB2zTlPdQyFblM5IPEwqCDHnWoSpU+fpeq7
	 L6XhZeapwKeug==
Message-ID: <sashiko-outbox-253109@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/5] spi: loongson: Add SPI-IO interrupt-driven
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Binbin Zhou" <zhoubinbin@loongson.cn>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <baf37aa092709a3f24139a756c7a20edeb9bab8d.1796607746.git.zhoubinbin@loongson.cn>
References: <cover.1796607746.git.zhoubinbin@loongson.cn>
 <baf37aa092709a3f24139a756c7a20edeb9bab8d.1796607746.git.zhoubinbin@loongson.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 02:11:33 +0000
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
- [High] spi: loongson: loongson_spi_io_unprepare_message() breaks
  keep_cs
- [High] spi: loongson: CFG1 CPOL/mode programmed after CS is already
  asserted
- [High] spi: loongson: error IRQs left enabled on completion in irq
  handler
- [Medium] spi: loongson: probe leaves CFG1 and frame_bytes
  uninitialized
- [Medium] spi: loongson: unbounded SR2.RXFLV poll loop in
  loongson_spi_io_drain_rx()
- [Low] spi: loongson: loongson_spi_io_cfg_write() kernel-doc
  contradicts code
--

commit c8789a948f09f401f787d1a110ba38a7efd8a7d0
Author: Binbin Zhou <zhoubinbin@loongson.cn>

spi: loongson: Add SPI-IO interrupt-driven driver

This commit adds a platform driver for the Loongson-2K0300 SPI-IO
controller supporting 8/16/32-bit words, SPI modes 0-3, LSB-first,
programmable clocking, hardware chip select, and interrupt-driven FIFO
batch transfers.

> diff --git a/drivers/spi/spi-loongson-io.c b/drivers/spi/spi-loongson-io.c
> new file mode 100644
> index 0000000000000..fc4c624279a70
> --- /dev/null
> +++ b/drivers/spi/spi-loongson-io.c

[ ... ]

> + * The caller must ensure that no transfer is active. In normal SS mode
> + * ss_o =3D !SPE, so callers must also ensure CS is deasserted; toggling=
 SPE
> + * while CS is active glitches the CS line.
> + */
> +static void loongson_spi_io_cfg_write(struct loongson_spi_priv *priv, u3=
2 reg, u32 val)
> +{
> +	u32 cr1 =3D loongson_spi_readl(priv, LOONGSON_SPI_IO_CR1_REG);
> +	u32 cr1_off;
> +
> +	if (cr1 & LOONGSON_SPI_IO_CR1_SPE) {
> +		/*
> +		 * (SPE=3D0, SSREV=3D!R) yields the same CS level as (SPE=3D1, SSREV=
=3DR),
> +		 * so the chip-select line does not move across the two CR1 writes.
> +		 */
> +		cr1_off =3D (cr1 & ~LOONGSON_SPI_IO_CR1_SPE) ^ LOONGSON_SPI_IO_CR1_SSR=
EV;
> +		loongson_spi_writel(priv, LOONGSON_SPI_IO_CR1_REG, cr1_off);
> +	}

[Severity: Low]
This isn't a bug, but the kernel-doc comment above
loongson_spi_io_cfg_write() contradicts the implementation right below it
and the comment on loongson_spi_io_update_state().  Because cr1_off flips
SSREV in lockstep with clearing SPE, toggling SPE does not glitch CS while
it is active.

[ ... ]

> +static void loongson_spi_io_drain_rx(struct loongson_spi_priv *priv)
> +{
> +	while (FIELD_GET(LOONGSON_SPI_IO_SR2_RXFLV,
> +			 loongson_spi_readl(priv, LOONGSON_SPI_IO_SR2_REG)))
> +		loongson_spi_io_read_dr(priv);
> +}

[Severity: Medium]
Can this loop hang indefinitely if the controller is wedged or an MMIO read
returns all-ones?

loongson_spi_io_drain_rx() is called from loongson_spi_io_prepare_message()
and on timeout recovery via loongson_spi_io_handle_err() ->
loongson_spi_io_reset_state().  If SR2.RXFLV stays non-zero after a
transfer timeout, the SPI message pump will spin forever here.  Since the
RX FIFO is only four bytes deep, bounding the loop to a small iteration
count or timeout would prevent a hang.

[ ... ]

> +static void loongson_spi_io_update_state(struct spi_device *spi, struct =
spi_transfer *t)
> +{
> +	struct loongson_spi_priv *priv =3D spi_controller_get_devdata(spi->cont=
roller);
> +	u8 bits_per_word =3D spi->bits_per_word;
> +	u32 brint;
> +
> +	if (t && t->bits_per_word)
> +		bits_per_word =3D t->bits_per_word;
> +
> +	if (t && t->speed_hz) {
> +		brint =3D loongson_spi_io_calc_brint(priv, t->speed_hz);
> +		if (priv->brint !=3D brint)
> +			loongson_spi_io_set_clk(priv, brint);
> +	}
> +
> +	if (((spi->mode ^ priv->mode) & (SPI_MODE_X_MASK | SPI_LSB_FIRST)) ||
> +	    priv->bits_per_word !=3D bits_per_word)
> +		loongson_spi_io_set_mode(priv, spi->mode, bits_per_word);
> +}

[Severity: High]
Won't programming CFG1 here toggle SCLK while chip select is already
asserted?

In drivers/spi/spi.c, spi_transfer_one_message() calls spi_set_cs() before
invoking transfer_one().  Because loongson_spi_io_update_state() is only
called from loongson_spi_io_transfer_one() ->
loongson_spi_io_setup_transfer(), the first transfer to a Mode 2 or Mode 3
device (or any CPOL change between messages) writes CFG1.CPOL after CS is
active.  That idle-clock transition clocks a spurious SCLK edge into the
selected target and shifts the bit stream.

Programming the device-scoped mode bits (CPOL, CPHA and LSB_FIRST) in
loongson_spi_io_prepare_message() would set SCLK polarity before CS is
asserted.

[ ... ]

> +		if (priv->remaining =3D=3D 0) {
> +			loongson_spi_update_bits(priv, LOONGSON_SPI_IO_IER_REG,
> +						 LOONGSON_SPI_IO_IER_EOTIE, 0);
> +			loongson_spi_update_bits(priv, LOONGSON_SPI_IO_CR1_REG,
> +						 LOONGSON_SPI_IO_CR1_CSTART, 0);
> +			priv->xfer_ret =3D 0;
> +			complete(&priv->xfer_completion);
> +		} else {

[Severity: High]
Should the normal completion path mask all interrupts in IER instead of
only clearing EOTIE with an unlocked read-modify-write?

Leaving LOONGSON_SPI_IO_IER_ERR_MASK enabled and priv->xfer_mode set to
XFER_INTERRUPT across complete() opens several races between the hardirq
handler and process context:

CPU0 (transfer_one_irq)           CPU1 (<hardirq>)
wait_for_completion_timeout()
  [times out]
                                  loongson_spi_io_irq_handler()
                                    readl(IER) -> EOTIE | ERR_MASK
loongson_spi_writel(IER, 0)
                                    writel(IER, ERR_MASK)  <-- re-arms ERR
synchronize_irq()

Even without a timeout, error IRQs stay armed between transfers in a
multi-transfer message.  An error IRQ arriving after complete() or during
the next transfer's setup races on CR1 and priv->xfer_ret, and can have its
IER =3D 0 overwritten by the RMW in loongson_spi_io_transfer_one_irq().

If an EOT IRQ then runs while priv->remaining is 0, subtracting
priv->batch_size underflows unsigned priv->remaining and accesses past
rx_buf and tx_buf.  Also, an error IRQ arriving while priv->xfer_mode is
XFER_IDLE clears SR1 without masking IER_ERR_MASK, risking an IRQ storm.

Writing 0 to IER and setting priv->xfer_mode to XFER_IDLE before complete()
(and checking priv->remaining >=3D priv->batch_size) would close these race=
s.

[ ... ]

> +static int loongson_spi_io_unprepare_message(struct spi_controller *ctrl,
> +					     struct spi_message *msg)
> +{
> +	struct loongson_spi_priv *priv =3D spi_controller_get_devdata(ctrl);
> +
> +	loongson_spi_io_reset_state(priv);
> +
> +	return 0;
> +}

[Severity: High]
Does calling loongson_spi_io_reset_state() here break xfer->cs_change
(keep_cs) across messages?

loongson_spi_io_reset_state() calls loongson_spi_io_reginit(), which
unconditionally sets LOONGSON_SPI_IO_CR1_SSREV and drives hardware CS high
(deasserted).  When the last transfer of a message sets xfer->cs_change,
spi_transfer_one_message() intentionally keeps CS asserted across
unprepare_message() and leaves ctlr->last_cs pointing at that target.

On the next message to the same device, spi_set_cs() sees that
spi_is_last_cs(spi) is still true and returns early without calling
loongson_spi_io_set_cs(), so the entire subsequent message runs with
hardware CS deasserted.  Running loongson_spi_io_reset_state() here also
performs unnecessary MMIO writes on every message by reprogramming CFG3
and CR2 thresholds.

[ ... ]

> +	loongson_spi_io_reginit(priv);
> +	loongson_spi_io_set_clk(priv, loongson_spi_io_calc_brint(priv, host->ma=
x_speed_hz));
> +	loongson_spi_writel(priv, LOONGSON_SPI_IO_IER_REG, 0);
> +	loongson_spi_writel(priv, LOONGSON_SPI_IO_SR1_REG, LOONGSON_SPI_IO_SR1_=
CLEAR_MASK);

[Severity: Medium]
Should probe initialize CFG1.DSIZE and priv->frame_bytes before registering
the controller?

devm_spi_alloc_host() leaves priv->frame_bytes at 0, while
loongson_spi_io_prepare_message() calls loongson_spi_io_drain_rx() ->
loongson_spi_io_read_dr() before the first transfer_one() ever calls
loongson_spi_io_set_mode().

If stale RX FIFO data is present after probe, loongson_spi_io_read_dr()
falls into its default branch and issues a 32-bit readl() regardless of the
hardware DSIZE width, which can fail to drain the FIFO properly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796607746.gi=
t.zhoubinbin@loongson.cn?part=3D3
