Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515812;
	b=EyjOJD8JxC/PrfOycAi4UdjJi2Tc/FNuTK6lFdl/PlqoNGP1eWZFhT1t72ueQVj4R2BV
	 88eHcoeFnzbM8Ih8APu1GyYBnwqrU4gtgRUcmoLmtzzvnVTzz7IpCQA8aBYlPzbfSUB24
	 ekq4hQSiQEWk7uLVXuBVnbw9zR4SjvVIK10UymC5/DZXur1ZCfS0chReNNvnnR0svP+Jy
	 YeNpDblSETF66N6AJ6vOxhiYCFkfHD4xeZ9RAx+1UxGkJCUqJS+8SI0xAXSENvi3UKJDQ
	 /DGpUZP2dLqkmw+IMQhK+7OuiZCH3ESm3ttGQMiuZGPV6me6SRWvuqV0ktavT+XQ4Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515812;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IICv6nHfcXMeWSx3E0iWxueqMN4Z3dzuBGwfLb8EYNA=;
	b=EOgLlfxI91oSD6ZEFy94YEAIiemUlPTspqZjLil3Q7hIEZ4kJuEQpiRx7WhaNyAF7Kj6
	 +VK8YtbbiSB43JkPGrkW+gtG0PcGZ1iEE+fpRRKEjrMT3LirxMamIvmQptP8gNg8D1WK5
	 554zKecmtbukQ2bla6v8nfp/IPYQe+CQyzJyoVLOV6n1yaXdiVEKGEPJeX+2PVxMR05w+
	 4uTJINiTc5zSuq9ncFtFbPscYuKy+efNhGAbCBpZWQYAsuUUGrP9lLQC7fmjcXTk/RDVy
	 PSu9f+JJ9+UK8Oda4xcO60wm/FKjdZ7MAuyDCRwJAq382UHRZjuszA35K6IIMPDAFew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ho7fUfam;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6381F606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ho7fUfam
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEBEC1F00936;
	Thu, 17 Dec 2026 13:56:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515812;
	bh=IICv6nHfcXMeWSx3E0iWxueqMN4Z3dzuBGwfLb8EYNA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ho7fUfam9Cxpws03uUD85xSfaSPl3NmMf0zmlXVLKg+sBBtTyqj3WhLm1+10hSiAh
	 pjzSDpH590rFZD5n/65gVRYeiVxl3Xn6Lj9hL/0zTCRsbLymVg2icsu6ZkVjBa4dWO
	 H3Fp1IZduG39dECtLT7ZqJ3kz41F3UkzFk/8VBV39P5ZS6bduJpxiDDCoogiNR9Z2z
	 Z6lxw3zt9h6r3A4wjDe+6o9U8WwOQ85b/r5KmBrUtrd8mbehI0YSMr07To999m1+4T
	 kdqRuDG6Pfaij9xCUXK82coek8YXaAe/9L0JMLKw3RrfNU7hDmBVQToLhZiiJKc/9I
	 XNDxsq3Hv7EKQ==
Message-ID: <sashiko-outbox-275425@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/4] i2c: atciic100: Add ATCIIC100 I2C driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "CL Wang" <cl634@andestech.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217134125.370158-3-cl634@andestech.com>
References: <20261217134125.370158-1-cl634@andestech.com>
 <20261217134125.370158-3-cl634@andestech.com>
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
Date: Thu, 17 Dec 2026 13:56:51 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] i2c: atciic100: lockless IRQ race on i2c->buf in
  atciic_xfer_wait()
- [Medium] i2c: atciic100: incomplete NACK check in atciic_xfer_wait()
- [Medium] i2c: atciic100: unconditional IRQ_HANDLED in
  atciic_irq_handler()
- [Medium] i2c: atciic100: excessive poll sleep and timeout reset in
  atciic_xfer_wait()
- [Medium] i2c: atciic100: unhandled arbitration loss in
  atciic_xfer_wait()
- [Low] i2c: atciic100: legacy I2C_CLASS_HWMON set on DT adapter in
  atciic_probe()
--

commit 9379f20b4d039547ccb61435999aee5b95f7c549
Author: Ben Zong-You Xie <ben717@andestech.com>

i2c: atciic100: Add ATCIIC100 I2C driver

This patch adds a platform driver for the Andes ATCIIC100 I2C controller
supporting interrupt-driven and polled transfers up to 256 bytes.

> diff --git a/drivers/i2c/busses/i2c-atciic100.c b/drivers/i2c/busses/i2c-=
atciic100.c
> new file mode 100644
> index 0000000000000..a1658e9418876
> --- /dev/null
> +++ b/drivers/i2c/busses/i2c-atciic100.c
> @@ -0,0 +1,593 @@

[ ... ]

> +		i2c->addr_hit =3D status & ATCIIC_STATUS_ADDR_HIT;
> +		i2c->xfer_done =3D true;
> +
> +		regmap_write(i2c->map, ATCIIC_INTEN_REG, 0);
> +		/* Write 1 to clear the status */
> +		regmap_write(i2c->map, ATCIIC_STATUS_REG,
> +			     status & ATCIIC_STATUS_W1C);
> +		return true;

[Severity: Medium]
Does this discard arbitration loss from the status register?

ATCIIC_STATUS_W1C clears all W1C status bits in GENMASK(9, 3), including
arbitration loss, while only saving ATCIIC_STATUS_ADDR_HIT.  In
atciic_xfer_wait(), arbitration loss is then reported as -ENXIO or -EIO
instead of -EAGAIN, which leaves adap->retries =3D 1 unused.  On a non-final
message of a combined transfer, atciic_xfer_wait() also calls
atciic_send_stop() even though the controller no longer owns the bus,
risking bus disruption or a 400 ms poll timeout.

[ ... ]

> +static irqreturn_t atciic_irq_handler(int irq, void *data)
> +{
> +	struct atciic *i2c =3D data;
> +	unsigned int i2c_status;
> +
> +	regmap_read(i2c->map, ATCIIC_STATUS_REG, &i2c_status);
> +	if (atciic_xfer_common(i2c, i2c_status))
> +		complete(&i2c->completion);
> +
> +	return IRQ_HANDLED;
> +}

[Severity: Medium]
Should atciic_irq_handler() return IRQ_NONE when no transfer is active or
no expected status bit was handled?

When !i2c->buf or none of the handled status bits are set,
atciic_xfer_common() returns without masking ATCIIC_INTEN_REG or clearing
ATCIIC_STATUS_W1C.  Because the controller interrupt is level-triggered,
unconditionally returning IRQ_HANDLED prevents note_interrupt() from
detecting and disabling a stuck or spurious interrupt, which can lock up
the CPU in an interrupt storm.  atciic_probe() also requests the IRQ
without first clearing ATCIIC_INTEN_REG or pending W1C status bits.

[ ... ]

> +		while (!i2c->xfer_done) {
> +			mask =3D ATCIIC_STATUS_CMPL;
> +			if (i2c->buf_len)
> +				mask |=3D read ? ATCIIC_STATUS_FIFO_FULL
> +					     : ATCIIC_STATUS_FIFO_EMPTY;
> +
> +			ret =3D regmap_read_poll_timeout(i2c->map,
> +						       ATCIIC_STATUS_REG,
> +						       val, val & mask, 2000,
> +						       ATCIIC_TIMEOUT_US);
> +			if (ret)
> +				goto out;
> +
> +			atciic_xfer_common(i2c, val);
> +		}

[Severity: Medium]
Does polling with a 2000 us sleep and a per-iteration timeout hurt polling
throughput and weaken the transfer timeout?

regmap_read_poll_timeout() sleeps 501 to 2000 us on each miss and resets
the 400 ms deadline on every loop iteration.  With a 2- or 4-byte FIFO, a
256-byte transfer takes up to 128 or 64 iterations, turning a few
milliseconds of wire time into 32 to 256 ms and allowing a stalling
transfer to hold adap->bus_lock for over 50 seconds instead of 400 ms.
Computing a single deadline before the loop and using a shorter sleep
interval (as atciic_send_stop() does with 10 us) would avoid both issues.

[ ... ]

> +	/* Check if all data is successfully transferred */
> +	ret =3D regmap_read(i2c->map, ATCIIC_CTRL_REG, &ctrl);
> +	if (!ret && FIELD_GET(ATCIIC_CTRL_DATA_CNT, ctrl))
> +		ret =3D -EIO;

[Severity: Medium]
Can this miss a data-phase NACK and report a failed transfer as successful?

ATCIIC_CTRL_DATA_CNT is an 8-bit field where 0 encodes 256 bytes, so
checking only DataCnt !=3D 0 is ambiguous.  If hardware decrements DataCnt
only on ACK, a 256-byte transfer whose first data byte is NACKed leaves
DataCnt at 0 while i2c->buf_len is still non-zero; if hardware decrements
before ACK, a NACK on the final byte of any write also leaves DataCnt at 0.
Because ret stays 0, ATCIIC_CMD_CLEAR_FIFO and atciic_send_stop() are
skipped, leaving unsent bytes in the TX FIFO to corrupt the next write.
Checking i2c->buf_len and the controller's ACK status bit would catch both
cases.

> +out:
> +	/* Stop new interrupts and wait for a running handler to finish */
> +	regmap_write(i2c->map, ATCIIC_INTEN_REG, 0);
> +	if (i2c->irq > 0)
> +		synchronize_irq(i2c->irq);
> +
> +	i2c->buf =3D NULL;
> +	i2c->buf_len =3D 0;

[Severity: High]
Can a late interrupt race with transfer teardown and dereference a NULL or
freed i2c->buf?

atciic_xfer_wait() clears ATCIIC_INTEN_REG without a readback and relies on
synchronize_irq() instead of a spinlock.  On Andes platforms using
andestech,nceplic100, plic_chip in drivers/irqchip/irq-sifive-plic.c does
not implement irq_get_irqchip_state, so synchronize_irq() returns
immediately if an interrupt is already latched in the PLIC before
IRQD_IRQ_INPROGRESS is set:

CPU0                              CPU1
atciic_xfer_wait()
  regmap_write(INTEN, 0)
  synchronize_irq()
                                  atciic_irq_handler()
                                    atciic_xfer_common()
                                      if (!i2c->buf) // non-NULL
  i2c->buf =3D NULL;
  i2c->buf_len =3D 0;
                                      *i2c->buf++ =3D val; <-- NULL deref
                                      i2c->buf_len--;    <-- u16 underflow

Depending on timing, CPU1 can hit a NULL pointer dereference on i2c->buf,
underflow u16 i2c->buf_len to 65535, or touch the caller's msg->buf after
atciic_xfer_wait() returns and the caller frees it.  On transfer setup,
i2c->buf =3D msg->buf is also written before buf_len, read, and
reinit_completion(), so a late or spurious IRQ can run with stale fields or
race complete() against reinit_completion().  Protecting the shared
transfer state with a spinlock across atciic_xfer_wait() and
atciic_irq_handler() would close both races.

[ ... ]

> +	adap =3D &i2c->adap;
> +	strscpy(adap->name, pdev->name, sizeof(adap->name));
> +	adap->algo =3D &atciic_algo;
> +	adap->class =3D I2C_CLASS_HWMON;

[Severity: Low]
Should adap->class be left unset for a Devicetree-only I2C controller?

Setting I2C_CLASS_HWMON enables legacy auto-probing for hwmon drivers with
a detect callback.  Because atciic_func() omits I2C_FUNC_SMBUS_QUICK,
i2c_default_probe() falls back to SMBus read-byte transactions on unclaimed
candidate addresses, which can disturb stateful devices not bound via
Devicetree.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217134125.3701=
58-1-cl634@andestech.com?part=3D2
