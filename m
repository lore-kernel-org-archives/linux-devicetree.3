Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803764;
	b=MK81tF1cmH9i9LGN7KSvGma7ynsU5FCFIdz7TBw2IeiIHMFHjFaVLCaz95XKOqfUI2zg
	 L6LLXixk9RkIKumWc5T4Ki85s1f01OV7hXXXZ09+ys1cKmxF0MqWcmabx5Uh/FS4eTBHz
	 OJdWlO+6cofXv+JqVcBEx49X+Dfoqj+PGgT0Pm8Ef+HjeLt34tclg0CZnCDAo3Y8c+5io
	 HEit3QGGIVDMvbGBII2VsJflMoEDTdYPatoNaU1OzmaWybU788dkNockz8vvU1c6uFbEg
	 5DogVthbnkPNft2orU0MOnE5QxCBtaGZBPQfgaSRqLVnhRlKbvBsiSmb1eRIi652ODw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803764;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Sa7VtIBJtcichuKuI29NZyrCv1aVD88tlpByottaFh4=;
	b=X2XxSnnqJteo+dZnuHwtsojGSNqN8ksoUQROIloAuX81FnUvwBaeH/yFzI0px8lbrP1b
	 Yx2PvXc1MSpj7XOhu1fdkzLUA3SPtah/f+k7qYsZSkYATj8taa7PUZCb5FXK7XKc0PY5+
	 1aM+p6C8ktjL45kD3LVqjqlGEgxY9JRdAQLlxqznK/2Vv9fzdNl1dfA5c4kQmCC6q6Cd4
	 AbYRb8t60BsouBgzvNdPrN1VQsSbPJorgDO0CjDddLju2NldAbQeh6BAhC0wQfgehBWUS
	 JeXCK9BGqgArQfdcK2xMdL+9EDiWjkVE2xyTUzvSowlkdFYVZV2BksoPj3YwJ2Zs3Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="czADMIB/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDDE606A32F
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 08:09:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=czADMIB/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 588181F0092B;
	Wed,  9 Dec 2026 08:09:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796803763;
	bh=Sa7VtIBJtcichuKuI29NZyrCv1aVD88tlpByottaFh4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=czADMIB/zZZqXaLHnYmbbwHs/3nN88yWzuem3irx2ydqsacN8rXHiLeFLqyIs3gYe
	 RwjqD9KFBTDgKuCQCMWy41WKkVqYizrZ9GYxOiR8BbdkqQZI8+xAyIdNmdyJ6Le4/q
	 X7shnnKE5Vx3KsyvLFYj6gv5P3yqAQt//mW3K2zmhw044R5h12ze6qmHFKEQbF2PoQ
	 5McxRHaMzBVjwPWb7Bpj62jvTM1xk1fh30p7lxILKQ9CRBEG2ww2hWiuYVVLM5CrJA
	 xaodmr1sAVm+JRcf/2WsiD5nr32WLMbwsVBbPOtpQ4bKqWI4GHkxJ0eqD1wT4tXeMY
	 hw9xGXaQaH/MQ==
Message-ID: <sashiko-outbox-258301@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 2/3] i2c: ma35d1: Add Nuvoton MA35D1 I2C driver
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zi-Yu Chen" <zychennvt@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209074441.2726458-3-zychennvt@gmail.com>
References: <20261209074441.2726458-1-zychennvt@gmail.com>
 <20261209074441.2726458-3-zychennvt@gmail.com>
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
Date: Wed, 09 Dec 2026 08:09:22 +0000

Thank you for your contribution! Sashiko AI review found 19 potential
issues to consider:
- [High] i2c: ma35d1: enable_irq_wake() called too late in suspend_noirq
- [Medium] i2c: ma35d1: clearing AA on xfer and unhandled target
  statuses break dual-mode
- [Medium] i2c: ma35d1: ma35d1_i2c_irq() mishandles 0xf8/SI idle state
  and floods logs
- [Medium] i2c: ma35d1: ignored i2c_slave_event() return for
  I2C_SLAVE_WRITE_RECEIVED
- [Medium] i2c: ma35d1: missing ordering between ISR complete and
  wait_event_timeout()
- [Medium] i2c: ma35d1: clock-gated MMIO race in ma35d1_unreg_target()
  and rpm suspend
- [Medium] i2c: ma35d1: race publishing target before MA35_ADDR0 in
  ma35d1_reg_target()
- [Medium] i2c: ma35d1: MA35_ADDR0 cleared before IRQ and AA in
  ma35d1_unreg_target()
- [Medium] i2c: ma35d1: premature IRQ enable and incomplete reset in
  ma35d1_i2c_reset()
- [Medium] i2c: ma35d1: stale target_reject not cleared on new target
  transactions
- [Medium] i2c: ma35d1: unsynchronized MA35_CTL_AA write in
  ma35d1_i2c_xfer()
- [Medium] i2c: ma35d1: missing i2c_mark_adapter_suspended()/resumed()
  in sleep ops
- [Medium] i2c: ma35d1: enable_irq_wake() called too late in
  ma35d1_i2c_suspend()
- [Medium] i2c: ma35d1: unconditional target wakeup without
  device_may_wakeup()
- [Medium] i2c: ma35d1: ma35d1_i2c_resume() omits register restore on
  hibernation
- [Medium] i2c: ma35d1: runtime PM enabled before register init without
  usage ref
- [Low] i2c: ma35d1: open-coded i2c_8bit_addr_from_msg() in
  ma35d1_i2c_set_addr()
- [Low] i2c: ma35d1: ma35d1_unreg_target() misinterprets
  pm_runtime_put_sync() return
- [Low] i2c: ma35d1: ma35d1_i2c_probe() skips reset pulse and enables
  CTL0 early
--

commit 09b6dddd6534caa43b60048dac6e4535f7db6395
Author: Zi-Yu Chen <zychennvt@gmail.com>

i2c: ma35d1: Add Nuvoton MA35D1 I2C driver support

This commit adds the I2C bus driver for the Nuvoton MA35D1 SoC,
supporting standard, fast, and fast-plus modes as well as controller and
target operation.

> diff --git a/drivers/i2c/busses/i2c-ma35d1.c b/drivers/i2c/busses/i2c-ma3=
5d1.c
> new file mode 100644
> index 0000000000000..9f0e59700ed05
> --- /dev/null
> +++ b/drivers/i2c/busses/i2c-ma35d1.c

[ ... ]

> +static void ma35d1_i2c_write_ctl(struct ma35d1_i2c *i2c, unsigned int ct=
l)
> +{
> +	unsigned int val;
> +
> +	guard(spinlock_irqsave)(&i2c->lock);
> +	val =3D readl(i2c->regs + MA35_CTL0);
> +	val &=3D ~(MA35_CTL_SI_AA);
> +	val |=3D ctl;
> +	writel(val, i2c->regs + MA35_CTL0);
> +}

[Severity: Medium]
Can clearing MA35_CTL_AA here break simultaneous controller and target
mode?

When a controller transfer starts, ma35d1_i2c_doxfer() calls
ma35d1_i2c_write_ctl(i2c, MA35_CTL_STA), which strips MA35_CTL_AA even if
an external master is actively transferring with the local target.  That
forces a mid-transfer NACK on target receive or generates
MA35_S_TRAN_LAST_DATA_ACK (0xc8) on target transmit.

In addition, MA35_S_RECE_ARB_LOST (0x68), MA35_ADDR_TRAN_ARB_LOST (0xb0),
and MA35_S_TRAN_LAST_DATA_ACK (0xc8) are missing from
ma35d1_i2c_irq_target_trx() and fall into default: ->
ma35d1_i2c_restore_idle().  When i2c->msg is non-NULL,
ma35d1_i2c_restore_idle() calls ma35d1_i2c_stop(i2c, -EIO), issuing STOP
while addressed as a target, dropping target events, and preventing
__i2c_transfer() from retrying on arbitration loss (which requires
-EAGAIN).

> +
> +static void ma35d1_i2c_set_addr(struct ma35d1_i2c *i2c)
> +{
> +	unsigned int rw =3D i2c->msg->flags & I2C_M_RD;
> +
> +	writel(((i2c->msg->addr & 0x7f) << 1) | rw, i2c->regs + MA35_DAT);
> +}

[Severity: Low]
Can this use i2c_8bit_addr_from_msg() from include/linux/i2c.h instead of
open-coding the 7-bit address and R/W bit packing?

[ ... ]

> +static void ma35d1_i2c_reset(struct ma35d1_i2c *i2c)
> +{
> +	unsigned int clkdiv, slvaddr;
> +
> +	clkdiv =3D readl(i2c->regs + MA35_CLKDIV);
> +	slvaddr =3D readl(i2c->regs + MA35_ADDR0);
> +
> +	disable_irq(i2c->irq);
> +	i2c->msg =3D NULL;
> +	reset_control_assert(i2c->rst);
> +	usleep_range(10, 20);
> +	reset_control_deassert(i2c->rst);
> +	enable_irq(i2c->irq);
> +
> +	writel(clkdiv, (i2c->regs + MA35_CLKDIV));
> +	ma35d1_i2c_write_ctl(i2c, MA35_CTL_I2CEN | MA35_CTL_INTEN);
> +
> +	if (i2c->target)
> +		writel(slvaddr, i2c->regs + MA35_ADDR0);
> +}

[Severity: Medium]
Should enable_irq(i2c->irq) be moved to the end of ma35d1_i2c_reset(),
after restoring MA35_CLKDIV, MA35_ADDR0, and MA35_CTL0?

Because the IRQ is re-enabled and MA35_CTL_I2CEN | MA35_CTL_INTEN is set
before MA35_ADDR0 is restored, an interrupt arriving in that window runs
ma35d1_i2c_restore_idle() and enables MA35_CTL_AA while MA35_ADDR0 is
still 0.  This function also leaves i2c->msg_num, i2c->msg_ptr, and
i2c->target_reject stale and does not notify an interrupted target with
I2C_SLAVE_STOP.

[ ... ]

> +	switch (i2c_status) {
> +	case MA35_S_RECE_ADDR_ACK:
> +		/* Own SLA+W has been receive; ACK has been return */
> +		ret =3D i2c_slave_event(i2c->target, I2C_SLAVE_WRITE_REQUESTED,
> +				      &byte);
> +		if (ret)
> +			i2c->target_reject =3D true;
> +		break;

[Severity: Medium]
Can a stale i2c->target_reject =3D=3D true persist into a new target
transaction here?

Neither MA35_S_RECE_ADDR_ACK (when ret =3D=3D 0) nor MA35_S_TRAN_ADDR_ACK
clears i2c->target_reject, and ma35d1_i2c_restore_idle() skips clearing
it when i2c->msg is non-NULL.  If a rejected write is interrupted by a
reset or bus error, the next valid target transaction writes MA35_CTL_SI
without MA35_CTL_AA, NACKing valid writes or truncating reads after one
byte.  Setting i2c->target_reject =3D (ret !=3D 0) here and clearing it in
MA35_S_TRAN_ADDR_ACK and ma35d1_i2c_reset() avoids this.

[ ... ]

> +	case MA35_S_RECE_DATA_ACK:
> +		/*
> +		 * Previously address with own SLA address Data has been received;
> +		 * ACK has been returned
> +		 */
> +		byte =3D readb(i2c->regs + MA35_DAT);
> +		i2c_slave_event(i2c->target, I2C_SLAVE_WRITE_RECEIVED, &byte);
> +		break;

[Severity: Medium]
Should the return value of i2c_slave_event() be checked here to set
i2c->target_reject =3D true on error?

Target backends such as i2c-slave-testunit return a negative errno from
I2C_SLAVE_WRITE_RECEIVED to request a NACK; discarding it leaves
MA35_CTL_AA set and keeps ACKing subsequent write bytes.

[ ... ]

> +static irqreturn_t ma35d1_i2c_irq(int irqno, void *dev_id)
> +{
> +	struct ma35d1_i2c *i2c =3D dev_id;
> +	unsigned long status;
> +
> +	status =3D readl(i2c->regs + MA35_STATUS0);
> +
> +	if (status =3D=3D MA35_BUS_ERROR) {
> +		dev_err(i2c->dev, "bus error\n");
> +		ma35d1_i2c_restore_idle(i2c, true);
> +		return IRQ_HANDLED;
> +	}
> +
> +	if (ma35d1_is_controller_status(status))
> +		return ma35d1_i2c_irq_controller_trx(i2c, status);
> +	else
> +		return ma35d1_i2c_irq_target_trx(i2c, status);
> +}

[Severity: Medium]
Should ma35d1_i2c_irq() check MA35_CTL_SI or MA35_BUS_RELEASED (0xf8) and
return IRQ_NONE when idle?

Right now status 0xf8 is dispatched to ma35d1_i2c_irq_target_trx().  When
a target is registered, 0xf8 hits default: and calls
ma35d1_i2c_restore_idle(), which aborts any in-flight controller transfer
with STOP and -EIO.

In addition, the dev_err() calls in this level-triggered hardirq handler
(and in ma35d1_i2c_irq_controller_trx() and ma35d1_i2c_irq_target_trx())
are unratelimited and can flood the kernel log under repeated bus errors.

[ ... ]

> +	timeout =3D wait_event_timeout(i2c->wait, i2c->msg_num =3D=3D 0, HZ * 5=
);
> +	ret =3D i2c->msg_idx;
> +
> +	if (timeout =3D=3D 0) {

[Severity: Medium]
Is there missing memory ordering between ma35d1_i2c_controller_complete()
and wait_event_timeout() here?

wait_event_timeout() tests i2c->msg_num =3D=3D 0 locklessly on its fast pat=
h,
while ma35d1_i2c_controller_complete() writes i2c->msg_idx and
i2c->msg_num =3D 0 with plain stores and no release barrier:

CPU0 (ma35d1_i2c_doxfer)          CPU1 (ma35d1_i2c_irq)
                                  i2c->msg->buf[...] =3D byte;
                                  i2c->err =3D ret;
                                  i2c->msg_idx++;
                                  i2c->msg_num =3D 0;  (no release barrier)
wait_event_timeout(...)
  i2c->msg_num =3D=3D 0  (lockless)
ret =3D i2c->msg_idx;               <-- may read stale msg_idx/err/buf

On weakly-ordered ARM64 SMP, CPU0 can observe i2c->msg_num =3D=3D 0 before
CPU1's stores to msg->buf[], i2c->err, and i2c->msg_idx are visible,
returning corrupted RX data or dropping transfer errors.  Reading
i2c->msg_idx before checking timeout =3D=3D 0 also races with an active IRQ
on timeout; using struct completion fixes both.

[ ... ]

> +	ret =3D ma35d1_i2c_doxfer(i2c, msgs, num);
> +
> +	if (i2c->target)
> +		ma35d1_i2c_write_ctl(i2c, MA35_CTL_AA);
> +	pm_runtime_put_autosuspend(i2c->dev);

[Severity: Medium]
Can this unsynchronized MA35_CTL_AA write overwrite a target-mode NACK?

Once ma35d1_i2c_controller_complete() clears i2c->msg =3D NULL, an IRQ
during readl_poll_timeout() or preemption can re-arm MA35_CTL_AA via
ma35d1_i2c_restore_idle() and enter a new target transaction:

CPU0 (ma35d1_i2c_xfer)            CPU1 (ma35d1_i2c_irq)
ma35d1_i2c_doxfer() returns
  (i2c->msg =3D=3D NULL)
                                  ma35d1_i2c_restore_idle()
                                    ma35d1_i2c_write_ctl(..., MA35_CTL_AA)
                                  MA35_S_RECE_ADDR_ACK:
                                    i2c_slave_event(...) -> -EBUSY
                                    i2c->target_reject =3D true;
                                    ma35d1_i2c_write_ctl(..., MA35_CTL_SI)
ma35d1_i2c_write_ctl(..., AA)     <-- re-sets AA, ACKs rejected byte

Because i2c->lock only covers the single register RMW, CPU0 can set
MA35_CTL_AA back to 1 and ACK a byte the target backend rejected.
Synchronizing with the IRQ handler and checking !i2c->target_reject would
close this race.

[ ... ]

> +	i2c->target =3D target;
> +
> +	slvaddr =3D target->addr << 1;
> +	writel(slvaddr, i2c->regs + MA35_ADDR0);
> +
> +	/* I2C enter SLV mode */
> +	ma35d1_i2c_write_ctl(i2c, MA35_CTL_AA);

[Severity: Medium]
Can publishing i2c->target before programming MA35_ADDR0 race with
ma35d1_i2c_irq()?

CPU0 (ma35d1_reg_target)          CPU1 (ma35d1_i2c_irq)
i2c->target =3D target;
                                  ma35d1_i2c_restore_idle()
                                    if (i2c->target)
                                      write_ctl(..., MA35_CTL_AA) <-- ADDR0=
=3D0
writel(slvaddr, MA35_ADDR0);

If an interrupt fires in that window, ma35d1_i2c_restore_idle() enables
MA35_CTL_AA while MA35_ADDR0 is still 0, causing the controller to ACK
address 0x00.  Disabling the IRQ around target setup and writing
MA35_ADDR0 before setting i2c->target and MA35_CTL_AA prevents this.

[ ... ]

> +	writel(0, i2c->regs + MA35_ADDR0);
> +	disable_irq(i2c->irq);
> +	/* Clear AA bit */
> +	ma35d1_i2c_write_ctl(i2c, 0);
> +	i2c->target =3D NULL;
> +	i2c->target_reject =3D false;
> +	enable_irq(i2c->irq);

[Severity: Medium]
Should MA35_ADDR0 be cleared after disable_irq(i2c->irq) and clearing
MA35_CTL_AA?

Zeroing MA35_ADDR0 while MA35_CTL_AA and the IRQ are still enabled leaves
the controller briefly listening on address 0x00 and racing with
ma35d1_i2c_irq_target_trx(), which can deliver spurious address-0x00
events and re-assert MA35_CTL_SI_AA.

> +
> +	ret =3D pm_runtime_put_sync(i2c->dev);
> +	if (ret < 0)
> +		dev_err(i2c->dev, "failed to suspend i2c controller\n");

[Severity: Low]
Will this log a spurious dev_err() on valid runtime PM states?

When CONFIG_PM is disabled (ARCH_MA35 does not select CONFIG_PM),
pm_runtime_put_sync() unconditionally returns -ENOSYS; with CONFIG_PM
enabled, it can also return -EBUSY, -EAGAIN, or -EPERM under normal
conditions (such as PM QoS latency 0 or an active child).  Using
pm_runtime_put_autosuspend() as in ma35d1_i2c_xfer() also matches the
autosuspend configuration in ma35d1_i2c_probe().

[ ... ]

> +static int ma35d1_i2c_suspend(struct device *dev)
> +{
> +	struct ma35d1_i2c *i2c =3D dev_get_drvdata(dev);
> +	unsigned int val;
> +	int ret;

[Severity: Medium]
Should ma35d1_i2c_suspend() and ma35d1_i2c_resume() call
i2c_mark_adapter_suspended() and i2c_mark_adapter_resumed()?

Without marking the adapter suspended, the I2C core neither serializes
suspend against in-flight transfers via i2c_lock_bus() nor rejects
transfers while suspended with -ESHUTDOWN.  In target mode,
runtime_status remains RPM_ACTIVE across suspend, so a transfer arriving
during suspend enters ma35d1_i2c_doxfer() while IRQs are suspended, times
out after 5 seconds, and calls ma35d1_i2c_reset(), wiping MA35_WKCTL.

> +
> +	/* Prepare for wake-up from I2C events if target mode is active */
> +	if (i2c->target) {
> +		ma35d1_i2c_write_ctl(i2c, MA35_CTL_AA);
> +
> +		/* Setup wake-up control */
> +		writel(0x1, i2c->regs + MA35_WKCTL);
> +
> +		/* Clear pending wake-up flags */
> +		val =3D readl(i2c->regs + MA35_WKSTS);
> +		writel(val, i2c->regs + MA35_WKSTS);

[Severity: Medium]
Should target-mode wakeup be gated on device_may_wakeup(dev) after
registering wakeup capability with device_init_wakeup()?

Branching unconditionally on i2c->target prevents userspace from
disabling wakeup or letting the controller clock suspend via
pm_runtime_force_suspend(), and because NOIRQ_SYSTEM_SLEEP_PM_OPS also
binds ma35d1_i2c_suspend() to freeze_noirq and poweroff_noirq, wakeup is
even armed during hibernation freeze.

> +
> +		ret =3D enable_irq_wake(i2c->irq);
> +		if (ret) {
> +			writel(0, i2c->regs + MA35_WKCTL);
> +			return ret;
> +		}
> +		return 0;
> +	}
> +	return pm_runtime_force_suspend(dev);
> +}

[Severity: High]
Is enable_irq_wake() called too late here for target-mode wakeup to work?

ma35d1_i2c_suspend() is wired to .suspend_noirq, which runs after
dpm_suspend_noirq() calls suspend_device_irqs().  On MA35D1's arm,gic-400
(IRQCHIP_MASK_ON_SUSPEND | IRQCHIP_SKIP_SET_WAKE), suspend_device_irq()
has already disabled and hardware-masked i2c->irq without setting
IRQD_WAKEUP_ARMED, and enable_irq_wake() does not unmask it.  Target
wakeup interrupts will therefore remain masked in hardware throughout
suspend.

> +
> +static int ma35d1_i2c_resume(struct device *dev)
> +{
> +	struct ma35d1_i2c *i2c =3D dev_get_drvdata(dev);
> +	unsigned int val;
> +
> +	if (i2c->target) {
> +		/* Disable wake-up */
> +		writel(0x0, i2c->regs + MA35_WKCTL);
> +
> +		/* Clear pending wake-up flags */
> +		val =3D readl(i2c->regs + MA35_WKSTS);
> +		writel(val, i2c->regs + MA35_WKSTS);
> +
> +		disable_irq_wake(i2c->irq);
> +		return 0;
> +	}
> +	return pm_runtime_force_resume(dev);
> +}

[Severity: Medium]
Does ma35d1_i2c_resume() fail to restore hardware registers after
hibernation?

NOIRQ_SYSTEM_SLEEP_PM_OPS binds ma35d1_i2c_resume() to .restore_noirq,
where the SoC has lost power and MA35_CLKDIV, MA35_CTL0, and MA35_ADDR0
have reset to 0.  Because clkdiv is only a local variable in
ma35d1_i2c_probe() and neither resume path restores these registers, the
first transfer after restore times out and ma35d1_i2c_reset() reads 0
back from hardware and writes 0 into MA35_CLKDIV and MA35_ADDR0.

> +
> +static int ma35d1_i2c_runtime_suspend(struct device *dev)
> +{
> +	struct ma35d1_i2c *i2c =3D dev_get_drvdata(dev);
> +
> +	clk_disable(i2c->clk);
> +
> +	return 0;
> +}

[Severity: Medium]
Can ma35d1_i2c_irq() perform clock-gated MMIO accesses when
ma35d1_unreg_target() triggers ma35d1_i2c_runtime_suspend()?

In ma35d1_unreg_target(), ma35d1_i2c_write_ctl(i2c, 0) clears bit 3
instead of writing 1 to clear a pending W1C MA35_CTL_SI flag, and then
re-enables the IRQ right before pm_runtime_put_sync():

CPU0 (ma35d1_unreg_target)        CPU1 (ma35d1_i2c_irq)
writel(0, MA35_ADDR0);
  (external master latches SI)
disable_irq(i2c->irq);
ma35d1_i2c_write_ctl(i2c, 0);     (SI is W1C, stays pending)
enable_irq(i2c->irq);
pm_runtime_put_sync(i2c->dev);
  ma35d1_i2c_runtime_suspend()
    clk_disable(i2c->clk);
                                  readl(MA35_STATUS0)  <-- clock-gated MMIO

If no controller transfer refreshed last_busy within the autosuspend
window, pm_runtime_put_sync() gates i2c->clk immediately without
disabling or synchronizing i2c->irq, which can lose register writes or
trigger an SError on ARM64.

[ ... ]

> +	pm_runtime_set_autosuspend_delay(dev, MA35_I2C_PM_TIMEOUT_MS);
> +	pm_runtime_use_autosuspend(dev);
> +	pm_runtime_set_active(dev);
> +	pm_runtime_enable(dev);
> +
> +	ret =3D devm_add_action_or_reset(dev, ma35d1_i2c_pm_cleanup, dev);
> +	if (ret)
> +		return dev_err_probe(dev, ret,
> +				     "failed to add pm cleanup action\n");

[Severity: Medium]
Can enabling runtime PM here with usage_count =3D=3D 0 allow i2c->clk to be
gated before MA35_CTL0 and MA35_CLKDIV are written?

A consumer linked via DL_FLAG_PM_RUNTIME (such as an i2c-mux referencing
this controller through i2c-parent) does not hold device_lock(supplier)
during probe:

CPU0 (ma35d1_i2c_probe)           CPU1 (consumer __driver_probe_device)
                                  pm_runtime_get_suppliers(dev)
pm_runtime_enable(dev);
devm_add_action_or_reset(...)
                                  -EPROBE_DEFER -> pm_runtime_put_suppliers=
()
                                    pm_runtime_put(i2c_dev) -> rpm_suspend()
                                      clk_disable(i2c->clk)
writel(..., MA35_CTL0)            <-- clock-gated MMIO write

Because last_busy is 0, once monotonic uptime reaches 5 seconds the
autosuspend expiration is immediate.  Moving pm_runtime_enable() after
the hardware register writes (or holding a usage reference across probe)
prevents this.

> +
> +	writel(MA35_CTL_I2CEN | MA35_CTL_INTEN, i2c->regs + MA35_CTL0);
> +	writel(FIELD_PREP(MA35_CLKDIV_MSK, clkdiv), i2c->regs + MA35_CLKDIV);
> +
> +	ret =3D devm_request_irq(dev, i2c->irq, ma35d1_i2c_irq, 0, dev_name(dev=
),
> +			       i2c);

[Severity: Low]
Can stale bootloader or kexec register state cause spurious interrupts
here?

devm_reset_control_get_exclusive_deasserted() only clears the reset bit
and does not reset a peripheral that is already out of reset.  Writing
MA35_CTL_I2CEN | MA35_CTL_INTEN before MA35_CLKDIV and before
devm_request_irq() leaves any pending W1C MA35_CTL_SI (or auxiliary
interrupt status) uncleared while enabling interrupts.  Pulsing the reset
line, programming MA35_CLKDIV before MA35_CTL0, and requesting the IRQ
before setting MA35_CTL_INTEN avoids this.

[ ... ]

> +static const struct dev_pm_ops ma35d1_i2c_pmops =3D {
> +	NOIRQ_SYSTEM_SLEEP_PM_OPS(ma35d1_i2c_suspend, ma35d1_i2c_resume)
> +		RUNTIME_PM_OPS(ma35d1_i2c_runtime_suspend,
> +			       ma35d1_i2c_runtime_resume, NULL)
> +};

[Severity: Medium]
Should target wakeup be armed in .suspend or .suspend_late (or via
dev_pm_set_wake_irq()) rather than only in NOIRQ_SYSTEM_SLEEP_PM_OPS()?

dpm_suspend_noirq() runs device_wakeup_arm_wake_irqs() and
suspend_device_irqs() before .suspend_noirq callbacks, so arming
enable_irq_wake() only inside ma35d1_i2c_suspend() leaves the GIC-400
interrupt masked and IRQD_WAKEUP_ARMED unset during system suspend.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209074441.2726=
458-1-zychennvt@gmail.com?part=3D2
