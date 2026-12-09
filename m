Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837850;
	b=2wwhpYOEkCYDIZ8WkTkN7pzwO/7Lr5ty76IQ9Yo4xomifU+0BA0vr45r63WmqiYXixw5
	 QiDmSMaWX9EBSIlbaZELeK/g5q3JHSh2pbapHGCyrLzFRSmrW+KRZEn5nB5HSOltPwfUQ
	 swvt5D9ptUG2jNFBVhwUjRq+oYqckguZB9pFQ3tYA04qWqZY4AJUGc5YEfXHJRKhpf4yN
	 abv4Ns7Ws7AfQGTFSukhonEkcvfJWOg0dVekmgxvazAZ3ROxez7kN726oCvnBWAlGMWeq
	 wJiPZjuthED/6KQxwdIbLTd9DX7RvcES2AbFxjT5zRFLDWh2jFL4dEJ/N9oOjbe2kvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837850;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OJcig5cRp+8fF8EQ3/x2p793SDxA4ZscO3Xw/ge/Jkw=;
	b=pKOUpBOI4NP/vPaK1ftHlOWmQ1lD7j6/+CeCBFYd95thVO+MDBNcLnPHQBQaVFu/OpHh
	 XXdNXJFB9uzElyXljKA9GtXSE9uvxdtKuaOlMb6tMqyGUNWRfpT/hF25JUTJDmMdgDzSY
	 LARnZQDjqgKhBSBc+ASEskeBf4xz+XD/h5glzfEQeD9kJmWS9TDOTjgisJoP69SECwzM2
	 78YbUXk8ElUZYX2jzzpf4YL+PZc/FDY5u35NRaFe92A/RAOnBTAv7qrlLnUELoSDuffFl
	 1q32ATIIfqOwThgq4LDYGWAmMip4xMziXEmmNI6QFrMpKLvgwWW1uW3DWhCT1uQlGNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lp59anQF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2710A606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 17:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lp59anQF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B3D21F00936;
	Wed,  9 Dec 2026 17:37:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837849;
	bh=OJcig5cRp+8fF8EQ3/x2p793SDxA4ZscO3Xw/ge/Jkw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Lp59anQFr0AB1Q1rIHyAhc3QwqEZNBzBBYw0/XcBwQOpaTeXkBLYt82++vgnEx4sk
	 FuAKEOZQwge7h4tZwbblm7YJt1qg1JKWJPsNUp+oDXFkX14r/w6X9r/Rcpsm5Qe/GC
	 r4jJXq5XbrBtwal/xfWtxcI13+kX9XL9NsVs+ZbCS5+t5UUXb3H0YGxAJxKM21jYIo
	 wFx7m7dJjQcYFmoP8CkHZkXnvrN/M9OfRgrel26WCeaZRjDGJYvJ6xgoPcK4B4Wm0K
	 BR9wYtHpTLHG2/UuvjWdCuXs8GN/q7vTyOCWEzgTM1yP7cfxuIFAzUA8o4z24Kmccn
	 pUdJfq2mPPxTw==
Message-ID: <sashiko-outbox-259298@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/2] i2c: qcom-target: Add driver for Qualcomm I2C
 target controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Viken Dadhaniya" <viken.dadhaniya@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-i2c-qcom-slave-v6-2-95a3a3b5d8bd@oss.qualcomm.com>
References: <20261209-i2c-qcom-slave-v6-0-95a3a3b5d8bd@oss.qualcomm.com>
 <20261209-i2c-qcom-slave-v6-2-95a3a3b5d8bd@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 17:37:29 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] i2c: qcom-target: RESTART_DETECTED corrupts state and NACK on
  rx_bits
- [High] i2c: qcom-target: TX FIFO not cleared on STOP or repeated start
- [Medium] i2c: qcom-target: short-write RX FIFO bytes not drained on
  RESTART_DETECTED
- [Medium] i2c: qcom-target: IRQ requested before quiesce and enabled
  without target
- [Medium] i2c: qcom-target: missing PM lock causes unclocked MMIO and
  resume race
- [Medium] i2c: qcom-target: resume failure leaves untracked unclocked
  state
- [Medium] i2c: missing MMIO flush before udelay() in
  qcom_i2c_target_hw_reset()
- [Low] i2c: qcom-target: missing pinctrl sleep/default selection in PM
  callbacks
- [Low] i2c: qcom-target: missing client check in
  qcom_i2c_target_unreg_target()
--

commit 3f72d4a5edfe8840c0c13e11b61c5a79fad9ddd0
Author: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>

i2c: qcom-target: Add driver for Qualcomm I2C target controller

This commit adds the Qualcomm I2C target-only controller driver for QDU1000
and compatible SoCs, registering it with the Linux I2C slave framework and
managing its clocks, interconnect bandwidth, IRQs, and system-sleep PM
callbacks.

> diff --git a/drivers/i2c/busses/i2c-qcom-target.c b/drivers/i2c/busses/i2=
c-qcom-target.c
> new file mode 100644
> index 0000000000000..2261b6319130a
> --- /dev/null
> +++ b/drivers/i2c/busses/i2c-qcom-target.c

[ ... ]

> +static void qcom_i2c_target_hw_reset(struct qcom_i2c_target *target)
> +{
> +	/* Clear error bits before SW_RESET; the reset may not be instantaneous=
 */
> +	writel(BIT(ERR_CONDITION) | BIT(CLOCK_LOW_TIMEOUT),
> +	       target->base + I2C_S_IRQ_CLR);
> +	writel(SW_RESET, target->base + I2C_S_SW_RESET_REG);
> +
> +	/*
> +	 * I2C_S_SW_RESET_REG is write-only so completion cannot be polled.
> +	 * This helper is called from the hard IRQ handler, so the reset delay
> +	 * must not sleep. Use a short busy wait before reconfiguring the
> +	 * controller.
> +	 */
> +	udelay(20);
> +	qcom_i2c_target_hw_init(target);
> +	writel(target->target->addr, target->base + I2C_S_DEVICE_ADDR);
> +	writel(I2C_S_CORE_EN, target->base + I2C_S_CONFIG);
> +}

[Severity: Medium]
Is the posted SW_RESET write guaranteed to reach the controller before
udelay(20) begins?

devm_platform_ioremap_resource() maps MMIO as Device-nGnRE on ARM64, and
writel() has an empty __io_aw(), so the write can sit buffered while the
delay loop runs.  Without an intervening readl() from a safe readable
register to flush the posted write, the reconfiguration writes after
udelay(20) can arrive while the reset is still active and be lost, leaving
the controller disabled or misconfigured after error recovery.

[ ... ]

> +	if (!test_bit(WRITE_NACK, &target->status))
> +		qcom_i2c_target_drain_rx_fifo(target);
> +	i2c_slave_event(target->target, I2C_SLAVE_STOP, &val);
> +	target->status =3D 0;
> +	writel(CLEAR_RX_FIFO, target->base + I2C_S_CONTROL);

[Severity: High]
Should I2C_S_TX_FIFO also be cleared with CLEAR_TX_FIFO here and when
leaving a read phase on RESTART_DETECTED?

If STRCH_RD fires in an earlier interrupt just before the master NACKs the
final byte and ends the read with STOP or a repeated start,
qcom_i2c_target_handle_strch_rd() has already pushed a prefetched byte into
I2C_S_TX_FIFO.  Leaving that stale byte in the FIFO shifts it out ahead of
the first byte on the next read transaction, corrupting later reads.

[ ... ]

> +	if (irq_stat & BIT(RESTART_DETECTED)) {
> +		int ret;
> +
> +		dev_dbg(target->dev, "Repeated start bit detected\n");
> +		/*
> +		 * The final write byte can remain in the FIFO when the master
> +		 * issues a repeated start before this IRQ is handled. Deliver it
> +		 * before discarding the old transaction state. Do not ACK_RESUME
> +		 * here: a co-asserted STRCH_RD belongs to the new read phase and
> +		 * must remain stretched until its first byte is in the TX FIFO.
> +		 */
> +		if (rx_bits) {
> +			ret =3D qcom_i2c_target_write_requested(target);
> +			if (!ret && !test_bit(WRITE_NACK, &target->status)) {
> +				ret =3D qcom_i2c_target_drain_rx_fifo(target);
> +				if (ret)
> +					set_bit(WRITE_NACK, &target->status);
> +			}
> +			if (ret || test_bit(WRITE_NACK, &target->status))
> +				writel(CLEAR_RX_FIFO, target->base + I2C_S_CONTROL);
> +			writel(rx_bits, target->base + I2C_S_IRQ_CLR);
> +			rx_bits =3D 0;
> +		}

[Severity: Medium]
Can short-write bytes remain undrained in I2C_S_RX_FIFO across a repeated
start when rx_bits is 0?

qcom_i2c_target_handle_stop() checks RX_FIFO_COUNT_MASK in
I2C_S_FIFOS_STATUS for the short-write case where bytes sit in the RX FIFO
without RX_DATA_AVAIL or STRCH_WR firing.  Gating the pre-restart drain
strictly on if (rx_bits) skips those bytes in a write-then-read transaction
such as setting an EEPROM offset on slave-24c02, so the read serves data
from a stale offset and the leftover bytes are delivered out of order at
STOP time.

> +		target->status =3D 0;
> +		/*
> +		 * Keep clock stretch asserted when STRCH_RD is co-asserted so
> +		 * qcom_i2c_target_handle_strch_rd() can fill TX FIFO first.
> +		 */
> +		if (!(irq_stat & BIT(STRCH_RD)))
> +			writel(ACK_RESUME, target->base + I2C_S_CONTROL);
> +		writel(BIT(RESTART_DETECTED), target->base + I2C_S_IRQ_CLR);
> +	}
> +
> +	if (irq_stat & BIT(STRCH_RD))
> +		qcom_i2c_target_handle_strch_rd(target);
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

[Severity: High]
Does draining rx_bits before clearing target->status corrupt repeated-start
transactions that enter a write phase?

When RESTART_DETECTED and rx_bits co-assert after a read phase
(READ_IN_PROGRESS set, STRCH_RD clear), the RX bytes belong to the new
write phase.  Draining them before target->status =3D 0 clears
WRITE_IN_PROGRESS and WRITE_NACK for the active write, omits NACK on
backend rejection, and then writes ACK_RESUME; on the next byte,
qcom_i2c_target_handle_rx_data() emits a duplicate
I2C_SLAVE_WRITE_REQUESTED that resets backend state such as
eeprom->idx_write_cnt in i2c-slave-eeprom.

On a write-to-write repeated start with WRITE_IN_PROGRESS already set, the
same block appends the new write's first bytes onto the old write before
resetting target->status.  In addition, when STRCH_RD and rx_bits co-assert
without RESTART_DETECTED, dispatching qcom_i2c_target_handle_strch_rd()
before qcom_i2c_target_handle_rx_data() delivers I2C_SLAVE_READ_REQUESTED
before pending write bytes are drained.

[ ... ]

> +static int qcom_i2c_target_unreg_target(struct i2c_client *client)
> +{
> +	struct qcom_i2c_target *target =3D i2c_get_adapdata(client->adapter);
> +
> +	if (!target->target)
> +		return -EINVAL;

[Severity: Low]
Should this check target->target !=3D client instead of !target->target?

i2c_slave_unregister() does not verify that client is the currently
registered target.  In i2c-slave-testunit, i2c_slave_testunit_work()
unregisters and re-registers without checking for -EBUSY; if another client
registers in the gap, i2c_slave_testunit_remove() later calls
i2c_slave_unregister() and disables the active client's hardware while
clearing target->target.

[ ... ]

> +	ret =3D devm_request_irq(dev, target->irq, qcom_i2c_target_irq, 0,
> +			       dev_name(dev), target);
> +	if (ret) {
> +		dev_err_probe(dev, ret, "request_irq failed for IRQ %d\n",
> +			      target->irq);
> +		goto err_disable_icc;
> +	}
> +
> +	qcom_i2c_target_hw_init(target);

[Severity: Medium]
Can requesting the IRQ before quiescing the hardware race with an active
controller or leave interrupts enabled with no target registered?

If firmware or kexec leaves I2C_S_CORE_EN or interrupts enabled, the
level-triggered IRQ fires immediately and races with
qcom_i2c_target_hw_init().  Because the !READ_ONCE(target->target) path in
qcom_i2c_target_irq() only writes I2C_S_IRQ_CLR without disabling
I2C_S_CONFIG or releasing clock stretch, it can cause an interrupt storm or
a stuck bus.

Calling qcom_i2c_target_hw_disable() and clearing I2C_S_DEVICE_ADDR before
devm_request_irq(), and calling qcom_i2c_target_hw_init() in
qcom_i2c_target_resume() only when target->target is non-NULL, keeps
interrupts masked while idle.

[ ... ]

> +static int __maybe_unused qcom_i2c_target_suspend(struct device *dev)
> +{
> +	struct qcom_i2c_target *target =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	disable_irq(target->irq);
> +	writel(0, target->base + I2C_S_IRQ_EN);
> +	writel(0, target->base + I2C_S_CONFIG);
> +
> +	ret =3D icc_set_bw(target->icc_path, 0, 0);
> +	if (ret)
> +		dev_err(dev, "icc_set_bw failed on suspend: %d\n", ret);
> +
> +	clk_disable_unprepare(target->ahb_clk);
> +	clk_disable_unprepare(target->xo_clk);
> +
> +	return 0;
> +}

[Severity: Low]
Should qcom_i2c_target_suspend() call pinctrl_pm_select_sleep_state(dev)
and qcom_i2c_target_resume() call pinctrl_pm_select_default_state(dev)?

Documentation/devicetree/bindings/i2c/qcom,qdu1000-i2c-target.yaml defines
default and sleep pinctrl states, and the driver core does not switch pins
to sleep automatically on suspend.  Without these calls, boards configuring
a sleep pinctrl state never transition the I2C pins into low-power mode
during system sleep.

> +static int __maybe_unused qcom_i2c_target_resume(struct device *dev)
> +{
> +	struct qcom_i2c_target *target =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	ret =3D clk_prepare_enable(target->xo_clk);
> +	if (ret) {
> +		dev_err(dev, "failed to enable XO clock\n");
> +		return ret;
> +	}
> +
> +	ret =3D clk_prepare_enable(target->ahb_clk);
> +	if (ret) {
> +		dev_err(dev, "failed to enable AHB clock\n");
> +		goto err_disable_xo;
> +	}
> +
> +	ret =3D icc_set_bw(target->icc_path, APPS_PROC_TO_I2C_TARGET_VOTE,
> +			 APPS_PROC_TO_I2C_TARGET_VOTE);
> +	if (ret) {
> +		dev_err(dev, "icc_set_bw failed\n");
> +		goto err_disable_ahb;
> +	}

[Severity: Medium]
If qcom_i2c_target_resume() fails here, does a later remove or suspend
access unclocked registers and double-disable the clocks?

The PM core clears dev->power.is_suspended before calling the resume
callback and keeps the device bound if resume returns an error.  Because
the driver does not record that the clocks, ICC vote, and IRQ remain
disabled, a subsequent qcom_i2c_target_remove() or suspend performs MMIO
writes with clocks off, double-calls clk_disable_unprepare() on both
clocks, and nests another disable_irq().

> +	qcom_i2c_target_hw_init(target);
> +	target->status =3D 0;
> +	if (target->target) {
> +		writel(target->target->addr, target->base + I2C_S_DEVICE_ADDR);
> +		writel(I2C_S_CORE_EN, target->base + I2C_S_CONFIG);
> +	}

[Severity: Medium]
Can qcom_i2c_target_resume() race with qcom_i2c_target_unreg_target() and
dereference a cleared or freed target->target?

i2c_slave_register() and i2c_slave_unregister() serialize via
i2c_lock_bus(), which suspend and resume do not acquire, and disable_irq()
nests instead of excluding process-context callers.  A backend such as
i2c-slave-testunit calls i2c_slave_unregister() from non-freezable
system_dfl_long_wq:

CPU0 (resume)                     CPU1 (kworker)
qcom_i2c_target_resume()
  if (target->target)
                                  i2c_slave_unregister()
                                    qcom_i2c_target_unreg_target()
                                      WRITE_ONCE(target->target, NULL)
                                  /* client unregistered / freed */
  writel(target->target->addr,
         ...)  <-- NULL deref / use-after-free

Without locking and a suspended state flag, reg_target() or unreg_target()
can also write MMIO registers while ahb_clk and xo_clk are disabled during
suspend, or re-enable I2C_S_CONFIG and I2C_S_IRQ_EN during
qcom_i2c_target_suspend() just before clocks are gated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-i2c-qcom-s=
lave-v6-0-95a3a3b5d8bd@oss.qualcomm.com?part=3D2
