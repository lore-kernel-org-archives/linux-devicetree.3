Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451298;
	b=yLz4lCeguaawhS8Igp/rKKlLLaVMaNI25PlXxppL+gwc2EN2/5PKVJE9vDc2K3RSYBtP
	 EHlbt1AeZXjMbwsSim7ZzJKR0AeT1rAD5hD49x4kL4o0snkT0b/uswrJUbyobBO3uv1kF
	 LkN5s1iQ37Q/hu0QbUnlcjvrIM3e/MLOaPOHuk072GxGIM4hOhbMzDCeLW5fUeOD+unec
	 yem5k3v7C6aDwYziT5qEAzERmAfCXZfIIEHnLpWNsPRtJhql12Gym4PxZFdXJxyMHD5wB
	 7soazxUwVeUkYoUi3nnMKQBsApzvA4Yal9HEPPOm3PSLbkHcIsoN8bYPKwpoNc5IhZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451298;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9X3H/5x1vLH6ClGJy605Si/a06EuFKfgKVOtESLzELY=;
	b=Tfe+n4ZAEOqa1QIn/0Au8bVw9I0mQ4I87VeaUcNHalrN2cQ/qAMJtTQkmSdstC0ktHxO
	 KcYtYPlkpWRZCvX9EW+yi+C8bfRbNbfGX5FjMKSbuGJ1Fd+dvvGwyvsp6n6i5a6KewAk6
	 ERxrBDiMH1VjN05HJIkxUS3TJ6hx9QynTGKLNX5Ipc42uDeqZOouacyM0dtMIg3Qx0P7J
	 Wg9Y81k0pWeCxqxLJRInTbp1IpUbFzohR1Be7Qv5vyNTLillqH3nq2fu8KVQxONSlpkk4
	 9hb6jpn8ZNNuR1/qpgC7CGjl0NGyrysdl3VMeH8mLlr/95GNkKpTbYEMm5Whe1xo2Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MgHpbouq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1FA7606A31F;
	Mon, 28 Dec 2026 09:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MgHpbouq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4460A1F000D9;
	Mon, 28 Dec 2026 09:48:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798451297;
	bh=9X3H/5x1vLH6ClGJy605Si/a06EuFKfgKVOtESLzELY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MgHpbouqMvPPftFhY4Oya9cVkUmMwcSs9TS+qckfNzWXvF8SiixJiSJYHt/7kVM2g
	 sPPO8WF2rNvv02JqMfSc/+HWBSoG4kreSDaJkzBEIY9saoEbiKyWc+SahnwDSuYqP2
	 R4XFdPHpimaZf/x6J1PGlImXajBec6KKANHh/CVAWI2sjkdeDbNawTjHNw6D6+8TUf
	 luncSFBn54//Y5t0ncIZyT6y7PTniBZGDfWWYmgYh0GKptGO8tnoK8AFrO3uGg/b/S
	 RT8aHBeheZdTxjAsrImWMv6CBFQ3AsjODA8jxw64SreaOPcOWXY7bo9qPcWNMEL4d5
	 QwWfBY0ObcGhg==
Message-ID: <sashiko-outbox-290190@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/2] i2c: qcom-target: Add driver for Qualcomm I2C
 target controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Viken Dadhaniya" <viken.dadhaniya@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228-i2c-qcom-slave-v7-2-3a8e5b5a06f7@oss.qualcomm.com>
References: <20261228-i2c-qcom-slave-v7-0-3a8e5b5a06f7@oss.qualcomm.com>
 <20261228-i2c-qcom-slave-v7-2-3a8e5b5a06f7@oss.qualcomm.com>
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
Date: Mon, 28 Dec 2026 09:48:16 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] i2c: qcom-target: premature ACK_RESUME in qcom_i2c_target_irq()
- [High] i2c: qcom-target: RX FIFO misattribution on RESTART in
  qcom_i2c_target_irq()
- [Medium] i2c: qcom-target: unbounded hardirq loop in
  qcom_i2c_target_drain_rx_fifo()
- [Medium] i2c: qcom-target: stale status and RX FIFO on direction
  switch without RESTART
- [Medium] i2c: qcom-target: missing I2C_SLAVE_STOP in
  qcom_i2c_target_suspend()
- [Medium] i2c: qcom-target: unguarded RX drain in
  qcom_i2c_target_handle_stop()
- [Medium] i2c: qcom-target: late FIFO and IRQ clear in
  qcom_i2c_target_handle_stop()
- [Medium] i2c: qcom-target: udelay(20) busy-wait and error IRQ storm in
  hard IRQ handler
- [Medium] i2c: qcom-target: missing MMIO readback flush after
  I2C_S_IRQ_CLR in ISR
- [Medium] i2c: qcom-target: missing readback flush in
  qcom_i2c_target_hw_disable()
- [Low] i2c: qcom-target: clocks and ICC vote held active without a
  registered target
--

commit d90c1028aa45a4ea6820faa9b4e7c32c792fe31c
Author: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>

i2c: qcom-target: Add driver for Qualcomm I2C target controller

This commit adds a driver for the Qualcomm I2C target controller found on
QDU1000 and compatible SoCs, registering it with the Linux I2C slave
framework. It handles RX FIFO draining, read/write clock stretching, STOP
and repeated-start events, software-reset error recovery, clocks,
interconnect bandwidth voting, and system-sleep PM callbacks.

> diff --git a/drivers/i2c/busses/i2c-qcom-target.c b/drivers/i2c/busses/i2=
c-qcom-target.c
> new file mode 100644
> index 0000000000000..f9c3b7351bfe9
> --- /dev/null
> +++ b/drivers/i2c/busses/i2c-qcom-target.c

[ ... ]

> +static void qcom_i2c_target_hw_disable(struct qcom_i2c_target *target)
> +{
> +	writel(0, target->base + I2C_S_IRQ_EN);
> +	writel(0, target->base + I2C_S_CONFIG);
> +	writel(CLEAR_TX_FIFO | CLEAR_RX_FIFO, target->base + I2C_S_CONTROL);
> +	writel(QCOM_I2C_TARGET_IRQ_MASK, target->base + I2C_S_IRQ_CLR);
> +}

[Severity: Medium]
Does qcom_i2c_target_hw_disable() need an MMIO readback flush before
returning?

Callers such as qcom_i2c_target_suspend() and qcom_i2c_target_remove()
immediately drop the interconnect vote and disable ahb_clk.  Because
writel() on arm64 is posted with no post-write barrier, these disable
writes can still be buffered on the AHB interconnect when ahb_clk is
gated, risking dropped writes or an AHB bus fault.

[ ... ]

> +static int qcom_i2c_target_drain_rx_fifo(struct qcom_i2c_target *target)
> +{
> +	unsigned int rx_count;
> +	int ret =3D 0;
> +	u8 val;
> +
> +	while (!ret) {
> +		rx_count =3D FIELD_GET(RX_FIFO_COUNT_MASK,
> +				     readl_relaxed(target->base + I2C_S_FIFOS_STATUS));
> +		if (!rx_count)
> +			break;
> +
> +		while (rx_count--) {
> +			val =3D (u8)readl_relaxed(target->base + I2C_S_RX_FIFO);
> +			dev_dbg(target->dev, "Data from RX FIFO: 0x%x\n", val);
> +			ret =3D i2c_slave_event(target->target, I2C_SLAVE_WRITE_RECEIVED, &va=
l);
> +			if (ret)
> +				break;
> +		}
> +	}
> +
> +	return ret;
> +}

[Severity: Medium]
Can this outer loop spin indefinitely in hard IRQ context?

qcom_i2c_target_irq() is registered as a non-threaded hard IRQ handler,
and there is no per-interrupt byte or iteration cap on re-reading
RX_FIFO_COUNT_MASK.  With a backend that keeps returning 0 (such as
i2c-slave-eeprom), a continuous write stream when per-byte work is slowed
(e.g., with dev_dbg() enabled) or a stuck non-zero I2C_S_FIFOS_STATUS
read can keep local interrupts disabled and cause a CPU hard lockup.

[ ... ]

> +	udelay(20);
> +	qcom_i2c_target_hw_init(target);
> +	writel(target->target->addr, target->base + I2C_S_DEVICE_ADDR);
> +	writel(I2C_S_CORE_EN, target->base + I2C_S_CONFIG);
> +}

[Severity: Medium]
Can a noisy or faulty I2C bus trigger a hard-IRQ storm through
qcom_i2c_target_handle_error() -> qcom_i2c_target_hw_reset()?

Each ERR_CONDITION or CLOCK_LOW_TIMEOUT interrupt busy-waits for 20 us
with local interrupts disabled and immediately re-enables all error
interrupts and I2C_S_CORE_EN.  Repeated unexpected START/STOP conditions
at standard I2C bus speeds can continuously re-enter the handler and
starve the CPU; masking error interrupts in hard IRQ context and
deferring the reset delay to a threaded handler or workqueue with
usleep_range() would avoid this.

[ ... ]

> +	if (!test_bit(WRITE_IN_PROGRESS, &target->status)) {
> +		unsigned int rx_count;
> +
> +		rx_count =3D FIELD_GET(RX_FIFO_COUNT_MASK,
> +				     readl_relaxed(target->base + I2C_S_FIFOS_STATUS));
> +		if (rx_count)
> +			qcom_i2c_target_write_requested(target);
> +	}
> +
> +	if (!test_bit(WRITE_NACK, &target->status))
> +		qcom_i2c_target_drain_rx_fifo(target);

[Severity: Medium]
Can qcom_i2c_target_drain_rx_fifo() deliver I2C_SLAVE_WRITE_RECEIVED
without a preceding I2C_SLAVE_WRITE_REQUESTED?

When WRITE_IN_PROGRESS is clear (for example, at the end of a read),
STOP does not clock-stretch and I2C_S_CORE_EN remains enabled.  If a
back-to-back write latches a byte into the RX FIFO between the rx_count
read here and the read inside qcom_i2c_target_drain_rx_fifo(), that byte
is passed to the backend without I2C_SLAVE_WRITE_REQUESTED (corrupting
stateful backends such as mctp-i2c) and then cut off by I2C_SLAVE_STOP
and CLEAR_RX_FIFO.  Guarding the drain on WRITE_IN_PROGRESS as well as
!WRITE_NACK would prevent this.

> +	i2c_slave_event(target->target, I2C_SLAVE_STOP, &val);
> +	target->status =3D 0;
> +	writel(CLEAR_TX_FIFO | CLEAR_RX_FIFO, target->base + I2C_S_CONTROL);
> +	/*
> +	 * STOP terminates the transaction, so any other Rx or clock
> +	 * stretch bits latched in this same status read have already
> +	 * been serviced by the drain above or are now stale. Ack the
> +	 * whole word rather than just STOP_DETECTED; clearing only STOP
> +	 * would leave those bits set and immediately re-enter the
> +	 * handler, which for a co-asserted STRCH_RD would push a stale
> +	 * byte into the TX FIFO.
> +	 */
> +	writel(irq_stat, target->base + I2C_S_IRQ_CLR);

[Severity: Medium]
As reported by Loic Poulain on v2 [1], can flushing the FIFOs and
clearing irq_stat after the I2C_SLAVE_STOP callback corrupt a
back-to-back transaction?

STOP releases the bus without clock stretching, and backends such as
ipmb_dev_int allocate memory and wake waiters inside I2C_SLAVE_STOP.  If
a new transaction starts during that callback, CLEAR_RX_FIFO discards
its incoming bytes and writing irq_stat to I2C_S_IRQ_CLR can clear a
newly asserted clock-stretch bit, wedging SCL until CLOCK_LOW_TIMEOUT.

[ ... ]

> +	if (!test_and_set_bit(READ_IN_PROGRESS, &target->status)) {
> +		/* Repeated-start: controller switched direction from write to read */
> +		clear_bit(WRITE_IN_PROGRESS, &target->status);
> +		event =3D I2C_SLAVE_READ_REQUESTED;
> +	}

[Severity: Medium]
When a direction switch happens without RESTART_DETECTED, does this
leave WRITE_NACK set and any buffered short-write bytes undrained?

A stale WRITE_NACK will cause qcom_i2c_target_handle_rx_data() to NACK a
later write, and an unread offset byte in the RX FIFO causes backends
like i2c-slave-eeprom to serve data from the wrong address.

Symmetrically, qcom_i2c_target_write_requested() sets WRITE_IN_PROGRESS
without clearing READ_IN_PROGRESS.  On a read-to-write switch without
RESTART_DETECTED, the stale READ_IN_PROGRESS causes the next read to
deliver I2C_SLAVE_READ_PROCESSED instead of I2C_SLAVE_READ_REQUESTED
(skipping the first byte) and causes a subsequent RESTART_DETECTED to
treat old_read as true and skip draining the active write.

[ ... ]

> +	writel(val, target->base + I2C_S_TX_FIFO);
> +	writel(ACK_RESUME, target->base + I2C_S_CONTROL);
> +	writel(BIT(STRCH_RD), target->base + I2C_S_IRQ_CLR);
> +}

[Severity: Medium]
Can returning from the level-triggered ISR right after a posted writel()
to I2C_S_IRQ_CLR cause spurious IRQ re-entry?

The binding specifies IRQ_TYPE_LEVEL_HIGH, and on arm64 writel() does
not flush posted writes.  Without a readback flush (like the readl() of
I2C_S_IRQ_STATUS used in qcom_i2c_target_hw_reset()), the CPU can issue
GIC EOI before the clear reaches the controller across the NoC, causing
an immediate spurious re-entry on this per-byte TX path as well as in
qcom_i2c_target_handle_rx_data(), qcom_i2c_target_handle_stop(), and
qcom_i2c_target_irq().

[ ... ]

> +	if (irq_stat & BIT(STOP_DETECTED))
> +		return qcom_i2c_target_handle_stop(target, irq_stat);
> +
> +	rx_bits =3D irq_stat & (BIT(RX_FIFO_FULL) | BIT(RX_DATA_AVAIL) |
> +			      BIT(STRCH_WR));
> +
> +	if (irq_stat & BIT(RESTART_DETECTED)) {
> +		bool old_read =3D test_bit(READ_IN_PROGRESS, &target->status);
> +		bool old_write =3D test_bit(WRITE_IN_PROGRESS, &target->status);
> +		unsigned int rx_count;
> +		int ret;
> +
> +		dev_dbg(target->dev, "Repeated start bit detected\n");
> +		/*
> +		 * A repeated start can leave the last byte of the old write in the
> +		 * FIFO. The controller can also omit the Rx interrupt for a short
> +		 * write, so inspect the FIFO before retiring the old transaction.
> +		 * Do not consume Rx data after a read: it belongs to the new write
> +		 * phase and must be processed after the old state is cleared.
> +		 */
> +		rx_count =3D FIELD_GET(RX_FIFO_COUNT_MASK,
> +				     readl_relaxed(target->base + I2C_S_FIFOS_STATUS));
> +		if (!old_read && (old_write || rx_count)) {
> +			ret =3D qcom_i2c_target_write_requested(target);
> +			if (!ret && !test_bit(WRITE_NACK, &target->status)) {
> +				ret =3D qcom_i2c_target_drain_rx_fifo(target);
> +				if (ret)
> +					set_bit(WRITE_NACK, &target->status);
> +			}
> +			if (ret || test_bit(WRITE_NACK, &target->status))
> +				writel(CLEAR_RX_FIFO, target->base + I2C_S_CONTROL);
> +			if (rx_bits)
> +				writel(rx_bits, target->base + I2C_S_IRQ_CLR);
> +			rx_bits =3D 0;
> +		}
> +		if (old_read)
> +			writel(CLEAR_TX_FIFO, target->base + I2C_S_CONTROL);
> +		target->status =3D 0;

[Severity: High]
Can draining the RX FIFO here and then clearing target->status corrupt
write transaction boundaries on repeated starts?

On a write-to-write repeated start, post-restart write bytes already in
the RX FIFO are drained into the old write (because WRITE_IN_PROGRESS is
still set) or dropped via CLEAR_RX_FIFO if WRITE_NACK was set, and then
target->status =3D 0 causes later bytes of the new write to trigger a
mid-write I2C_SLAVE_WRITE_REQUESTED.

On an idle-to-write repeated start with rx_count > 0, the initial bytes
are delivered, target->status =3D 0 erases WRITE_IN_PROGRESS and
WRITE_NACK, and later bytes of the same write trigger a second spurious
I2C_SLAVE_WRITE_REQUESTED (resetting idx_write_cnt in i2c-slave-eeprom).
If the backend requested NACK, CLEAR_RX_FIFO is written without NACK and
ACK_RESUME is issued anyway.

Dispatching STOP_DETECTED ahead of RESTART_DETECTED and clearing the
whole irq_stat word in qcom_i2c_target_handle_stop() also drops the
repeated-start boundary when both bits assert in the same IRQ window.

> +		if (!(irq_stat & BIT(STRCH_RD)))
> +			writel(ACK_RESUME, target->base + I2C_S_CONTROL);
> +		writel(BIT(RESTART_DETECTED), target->base + I2C_S_IRQ_CLR);
> +	}
> +
> +	/*
> +	 * Coalesce all write-phase Rx bits into a single drain+ACK. When the
> +	 * RX FIFO fills at threshold, RX_FIFO_FULL, RX_DATA_AVAIL and STRCH_WR
> +	 * can all assert in the same irq_stat snapshot. Pass the combined mask
> +	 * so ACK_RESUME is written exactly once and all bits are cleared toget=
her.
> +	 */
> +	if (rx_bits)
> +		qcom_i2c_target_handle_rx_data(target, rx_bits);
> +
> +	if (irq_stat & BIT(STRCH_RD))
> +		qcom_i2c_target_handle_strch_rd(target);

[Severity: High]
Does this release clock stretching prematurely when rx_bits is non-zero?

On a read-to-write repeated start (old_read true, STRCH_RD clear,
rx_bits non-zero), rx_bits is deferred to qcom_i2c_target_handle_rx_data(),
but the ACK_RESUME check only tests !(irq_stat & BIT(STRCH_RD)) and not
!rx_bits.  ACK_RESUME is therefore written before consulting the backend,
bypassing backend NACKs, risking RX FIFO overflow, and writing
ACK_RESUME twice.

Similarly, when both rx_bits and BIT(STRCH_RD) are handled in the same
ISR invocation, qcom_i2c_target_handle_rx_data() writes ACK_RESUME (or
NACK | CLEAR_RX_FIFO) to I2C_S_CONTROL before
qcom_i2c_target_handle_strch_rd() fills I2C_S_TX_FIFO, releasing read
clock stretching with an empty TX FIFO.

[ ... ]

> +	ret =3D clk_prepare_enable(target->xo_clk);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to enable XO clock\n");
> +
> +	ret =3D clk_prepare_enable(target->ahb_clk);
> +	if (ret) {
> +		dev_err_probe(dev, ret, "failed to enable AHB clock\n");
> +		goto err_disable_xo;
> +	}
> +
> +	target->irq =3D platform_get_irq(pdev, 0);
> +	if (target->irq < 0) {
> +		ret =3D target->irq;
> +		goto err_disable_ahb;
> +	}
> +
> +	ret =3D qcom_i2c_target_icc_init(target);
> +	if (ret)
> +		goto err_disable_ahb;
> +
> +	qcom_i2c_target_hw_disable(target);

[Severity: Low]
Should xo_clk, ahb_clk, and the ICC bandwidth vote stay active when no
I2C target backend is registered?

Probe enables both clocks and places a continuous interconnect vote via
qcom_i2c_target_icc_init(), then immediately disables the controller.
When no target is attached (or after qcom_i2c_target_unreg_target()),
those clocks and RPMh votes remain pinned until system suspend or driver
removal, preventing idle clock and interconnect power collapse; gating
them on reg_target()/unreg_target() or runtime PM would avoid this.

[ ... ]

> +	disable_irq(target->irq);
> +	qcom_i2c_target_hw_disable(target);

[Severity: Medium]
Should qcom_i2c_target_suspend() notify target->target with
I2C_SLAVE_STOP before disabling the hardware?

qcom_i2c_target_hw_disable() aborts any in-flight transaction and clears
pending interrupts, and both the suspend rollback path and
qcom_i2c_target_resume() zero target->status without resetting the
backend.  Backends such as i2c-slave-testunit only clear TU_FLAG_NACK on
I2C_SLAVE_STOP, so suspending mid-transaction can leave them rejecting
post-resume transfers.

[1] https://lore.kernel.org/r/CAFEp6-0GkLx3G=3D8DxH6Rmk_niEnPKO0D4HZxeME5O9=
UB3bFZcQ@mail.gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-i2c-qcom-s=
lave-v7-0-3a8e5b5a06f7@oss.qualcomm.com?part=3D2
