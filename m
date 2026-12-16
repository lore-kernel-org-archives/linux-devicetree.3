Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430781;
	b=VF77NdDwcAGw0ZwhzGkp6FPYOzsMtsuTHiEuzdSs0Z7Xy3peHfiZ5FbwyXw7pt3DFOuz
	 upNDyZGIk7VR9TuVGZclLp5ukkyin19q3OkH5dl4hI6fML+MVjW6SRIH4lY5l2BCNCPcD
	 5Z0MILOf//PYlZhtoKkrlUZtIWj6XoouShv7XaKFcpupgVyjYH6qeHdEFYcgKQWiauJoc
	 4w2rABZUguc0Z/EI3MTaOTAUKuyq8Q9N8Y8ZBx4G6wTSb4wxPS8Zl+3EAaWFEcn0+JgOP
	 5ef2srGjmZeH0Ssm6EEtDMJhflsumjIASDhQ/L42TKypzOGqhL4scaQMU/baV9VF2Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430781;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Z0YQH+JSQrEYgMTihQhXQrsAGXo6LTJGD1g7ybEit2g=;
	b=LoeDbn5xLsl3u4U/1tSvB9aYqfD3n/7At3LpH0vJG/LlTuFbPJnf4YC19XeIzSJDFDms
	 8H9nJApGmi/JBJODeQ0CKwX2JlAceSJW34Ke/YSBjrzn+tBFoAYyBrfTC1MkZQcHvB3gN
	 2Xs8h0SC/E7A7K9ozHtzQvZN5cDuMIHTEvI8Mf74I7+h4U1hrvi8W8LGG1ZmiQe/Dvey4
	 qFWp7ejPz5Ue0cB4juuDiWk8XhScDDPltAiIn6g88KmQYOEuO6vmpM8J+3UMSZJriUZHZ
	 Nl9D++DMYGD9FcBDBPI+AtOxQbN3D0zhcLkMwQiWRajo37pzfEjHoFyVafbjDb/AS3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LLcsww1l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00316606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LLcsww1l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 778B81F00936;
	Wed, 16 Dec 2026 14:19:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430780;
	bh=Z0YQH+JSQrEYgMTihQhXQrsAGXo6LTJGD1g7ybEit2g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LLcsww1l0kpTE6rqKPdOCPJe4qdbceYjgHt0qHZ6F4aJHbw5XhuGhHjyS8ltDwR3G
	 nVtAroUNt/Oz6DFSgARxZKPsHkNCsOw0aCxuE0m1leGrrf4O8TazAKUSPfqdqi9FeI
	 3XXpTy228FMWmRLKwdiXCLT8JvDtsUcaJng2XlqU7Ma6NO4sIjK8SrO0BUeMl5MB0s
	 X2CULHxGhAf9EoMHQpyOoMtLddyoqi6IVccfOU2TY++mFHLoGS1/BIj0TsKuFysmo/
	 1hcuA/eclm6UzOQ0FmcMoEmpPcL8AJ5OJImgs7qpn8SP1DcqoAo3+palPnCEqrkhNO
	 F4yINxE/F2BUA==
Message-ID: <sashiko-outbox-273197@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] spi: atcspi200: add optional interrupt support
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmVub8OudCBNb25pbg==?= <benoit.monin@bootlin.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-mt2824-spi-v1-3-f588a5bd1082@bootlin.com>
References: <20261216-mt2824-spi-v1-0-f588a5bd1082@bootlin.com>
 <20261216-mt2824-spi-v1-3-f588a5bd1082@bootlin.com>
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
Date: Wed, 16 Dec 2026 14:19:40 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] spi: atcspi200: 1-jiffy timeout for small transfers in
  atcspi_xfer_data_irq()
- [Medium] spi: atcspi200: lost-update race on ATCSPI_INTR_EN in
  atcspi_irq()
- [Medium] spi: atcspi200: RMW race on ATCSPI_INTR_EN between
  atcspi_irq() and timeout
- [Low] spi: atcspi200: TX FIFO refill after ATCSPI_END_INT in
  atcspi_irq()
- [Low] spi: atcspi200: host-endian unaligned FIFO access in data_merge
  mode
--

commit 5e36f3c22e381acf490f4d1963276ab5da09cc7a
Author: Beno=C3=AEt Monin <benoit.monin@bootlin.com>

spi: atcspi200: add optional interrupt support

This commit adds an optional interrupt-driven PIO transfer path to the
ATCSPI200 SPI controller driver, falling back to polling when no IRQ is
available or when requesting it fails.  It also defers writing ATCSPI_CMD
until each transfer path starts and factors out atcspi_reset_engine().

> diff --git a/drivers/spi/spi-atcspi200.c b/drivers/spi/spi-atcspi200.c
> index b532c58c0ab91..07ae67f2aa3f6 100644
> --- a/drivers/spi/spi-atcspi200.c
> +++ b/drivers/spi/spi-atcspi200.c

[ ... ]

> @@ -141,6 +168,192 @@ static int atcspi_wait_fifo_ready(struct atcspi_dev=
 *spi,

[ ... ]

> +static void atcspi_fifo_read(struct atcspi_dev *spi, void *dst, unsigned=
 int nb_words)
> +{
> +	unsigned int val, i;
> +
> +	if (spi->data_merge) {
> +		unsigned int *buf =3D dst;
> +
> +		for (i =3D 0; i < nb_words; i++) {
> +			regmap_read(spi->regmap, ATCSPI_DATA, &val);
> +			put_unaligned(val, buf++);
> +		}
> +	} else {

[ ... ]

> +static void atcspi_fifo_write(struct atcspi_dev *spi, const void *src, u=
nsigned int nb_words)
> +{
> +	unsigned int val, i;
> +
> +	if (spi->data_merge) {
> +		const unsigned int *buf =3D src;
> +
> +		for (i =3D 0; i < nb_words; i++) {
> +			val =3D get_unaligned(buf++);
> +			regmap_write(spi->regmap, ATCSPI_DATA, val);
> +		}
> +	} else {

[Severity: Low]
Should atcspi_fifo_read() and atcspi_fifo_write() use put_unaligned_le32()
and get_unaligned_le32() instead of host-endian put_unaligned() and
get_unaligned()?

devm_regmap_init_mmio() defaults to little-endian register values, so
ATCSPI_DATA packs the first SPI byte in bits [7:0].  On a big-endian host,
host-endian stores and loads will byte-swap every 4-byte word in data_merge
mode.

[ ... ]

> +static irqreturn_t atcspi_irq(int irq, void *dev_id)
> +{
> +	struct atcspi_dev *spi =3D dev_id;
> +	int num_byte =3D spi->data_merge ? 4 : 1;
> +	unsigned int st, en, status, n;
> +
> +	regmap_read(spi->regmap, ATCSPI_INTR_ST, &st);
> +	regmap_read(spi->regmap, ATCSPI_INTR_EN, &en);
> +	st &=3D en;
> +	if (!st)
> +		return IRQ_NONE;
> +
> +	regmap_write(spi->regmap, ATCSPI_INTR_ST, st);
> +
> +	regmap_read(spi->regmap, ATCSPI_STATUS, &status);

[ ... ]

> +	if (st & ATCSPI_TX_FIFO_INT) {
> +		n =3D min(atcspi_tx_fifo_avail(spi, status), spi->tx_words);
> +		atcspi_fifo_write(spi, spi->tx_ptr, n);
> +		spi->tx_words -=3D n;
> +		spi->tx_ptr +=3D n * num_byte;
> +		if (!spi->tx_words) {
> +			en &=3D ~ATCSPI_TX_FIFO_INT;
> +			regmap_write(spi->regmap, ATCSPI_INTR_EN, en);
> +		}
> +	}

[Severity: Medium]
Can writing the cached en value back to ATCSPI_INTR_EN race with the
timeout path in atcspi_xfer_data_irq() and re-enable ATCSPI_END_INT?

regmap only holds its spinlock per individual read or write, so a timeout
on another CPU can clear ATCSPI_INTR_EN between the read of en and the
writeback when tx_words reaches zero:

CPU0                                  CPU1
                                      atcspi_irq()
                                        regmap_read(INTR_EN, &en)
                                        atcspi_fifo_write(...)
                                        spi->tx_words =3D 0
wait_for_completion_timeout() =3D=3D 0
regmap_write(INTR_EN, 0)
synchronize_irq(spi->irq)
                                        en &=3D ~ATCSPI_TX_FIFO_INT
                                        regmap_write(INTR_EN, en)
                                          <-- re-enables ATCSPI_END_INT
atcspi_reset_engine(spi)

Once synchronize_irq() returns, ATCSPI_END_INT is still enabled while the
controller is being reset or starting the next transfer.  Using
regmap_clear_bits(spi->regmap, ATCSPI_INTR_EN, ATCSPI_TX_FIFO_INT) would
serialize the update under regmap's spinlock.

> +
> +	if (st & ATCSPI_END_INT) {
> +		regmap_write(spi->regmap, ATCSPI_INTR_EN, 0);
> +		complete(&spi->xfer_done);
> +	}

[Severity: Low]
Can the ATCSPI_TX_FIFO_INT block above write into the TX FIFO even when
ATCSPI_END_INT is already set in st?

If a premature ATCSPI_END_INT arrives alongside ATCSPI_TX_FIFO_INT,
atcspi_irq() pushes the remaining words into ATCSPI_DATA after the
transaction has ended and decrements spi->tx_words to zero.  That hides the
truncated transfer from the spi->tx_words check in atcspi_xfer_data_irq()
and leaves stale data in the TX FIFO for the next write.  Guarding the TX
refill with !(st & ATCSPI_END_INT) avoids both.

[ ... ]

> +	timeout =3D msecs_to_jiffies(ATCSPI_XFER_TIMEOUT(op->data.nbytes));
> +	if (!wait_for_completion_timeout(&spi->xfer_done, timeout)) {

[Severity: Medium]
Is ATCSPI_XFER_TIMEOUT(op->data.nbytes) too short for small transfers?

ATCSPI_XFER_TIMEOUT(n) is defined as (n * 10) ms, which previously only ran
for DMA transfers of at least 256 bytes (2560 ms).  For a 1-byte transfer
such as a SPI NOR status read, msecs_to_jiffies(10) evaluates to 1 jiffy at
CONFIG_HZ=3D100; calling wait_for_completion_timeout() near a tick boundary
can expire in microseconds and trigger spurious -ETIMEDOUT failures and
controller resets.  Enforcing a minimum floor (for example matching
ATCSPI_RDY_TIMEOUT_US) plus jiffy slack would prevent premature timeouts.

> +		regmap_write(spi->regmap, ATCSPI_INTR_EN, 0);
> +		synchronize_irq(spi->irq);
> +
> +		if (!completion_done(&spi->xfer_done))
> +			has_timedout =3D true;
> +	}
> +
> +	/* Reset the SPI controller if the transfer never completed */
> +	if (has_timedout) {
> +		atcspi_reset_engine(spi);
> +
> +		return -ETIMEDOUT;
> +	}
> +
> +	/* Reset the controller for completed but truncated transfer */
> +	if (spi->rx_words || spi->tx_words) {
> +		atcspi_reset_engine(spi);
> +
> +		return -EIO;
> +	}

[Severity: Medium]
If a stale ATCSPI_END_INT survives a timeout and completes spi->xfer_done
early on the next transfer, can the truncated-transfer path return -EIO
while interrupts are still active?

Because atcspi_reset_engine() only resets ATCSPI_CTRL without clearing
ATCSPI_INTR_EN or ATCSPI_INTR_ST, a delayed ATCSPI_END_INT left armed by
the ATCSPI_INTR_EN race in atcspi_irq() can fire during the next call:

CPU0                                  CPU1
atcspi_xfer_data_irq() (next op)
  reinit_completion(&spi->xfer_done)
                                      atcspi_irq() (stale END_INT)
                                        complete(&spi->xfer_done)
  regmap_write(INTR_ST, en)
  regmap_write(INTR_EN, en)
  regmap_write(CMD, opcode)
  wait_for_completion_timeout()       <-- consumes stale completion
  if (spi->rx_words || spi->tx_words)
    atcspi_reset_engine(spi)
    return -EIO                       <-- INTR_EN still enabled,
                                          no synchronize_irq()

Returning -EIO without disabling ATCSPI_INTR_EN and calling
synchronize_irq() allows atcspi_irq() to access spi->rx_ptr or spi->tx_ptr
after the caller has freed or reused the buffer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-mt2824-spi=
-v1-0-f588a5bd1082@bootlin.com?part=3D3
