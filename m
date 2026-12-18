Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599709;
	b=of4crrAC8AclGXBj4g+lHTPtUV3koETBZEbjpoUrHfw0NnqfaIPvsneM6z+EZ9a5gize
	 lNa9KogtbqPagorPmC94gOyXV7OQCUru9w0s4ZcTJLb0WfqitNs1XAa62gl6QWFY8z857
	 7Yecryf8uztTVx0uq8E2e2OE9ye3nN4OYTRyCWvM9xpd4b7V55bNzMTDA17w00khx95+m
	 xyBBaEr/k2c7LaHajgMvKLrWF3OwjEltb9wuDkzD732Ry/yBX7/6jz/bpEyFYrvN2TA/U
	 lnnCw4Hnd2j5Q4FK0pBji37foaxu+c+IlfTe45M4kTNi2mnNdIbopISgWQ/wwEqau6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599709;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3wL3C44szg+Dq7MZRc5o40mswceDJcHXTbSz6ajtFto=;
	b=dKzsvPIhUzk+7nsQfCGjlsu0oAyk0jSPIhUgnXdvo+/jtCwnuZELTh72sh/ON7PYjnib
	 ZS9rzeXF1u7NgNlT8bd5XisCA3kRv+/H1mIqjFRfiyvbv104rVSWgQXtkbFYGcf43jJuv
	 61d+5jSrbT9Amw0OJyu28HUw8k/zetKlOs/4Gsoz+Rg+tXkU44V38qmXj/shqR2TtVb8N
	 bBJuVMAbITgEwrxwuNFmiICuEuEWftAxrRALQ8BaTmQfNFLUBOdpqd7mYrjpQRwGfJjF8
	 2TJPpLmEJzFThYJgmeNTHGIsyc+YQVEVPZX352WAQnlMddQJqGJ3pJIcY2IySQPxKNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iapd80K6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC03606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:15:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iapd80K6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B69A1F000DB;
	Fri, 18 Dec 2026 13:15:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599708;
	bh=3wL3C44szg+Dq7MZRc5o40mswceDJcHXTbSz6ajtFto=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Iapd80K6X5wheBDknGEIrURqGGU93/5tljzKrwfi3IJXBzVfbZ4zY9UTLZiMfufsv
	 g27KSWBbGNJJcYqikcMFjEyERQnfKASuarDZoRDh7xXb0EdegyFpJpzAmgxc7qV0R0
	 aEp1KH2nmXciBizLWSXttQMU7NDfxZNyUpo4/vahuLbFklei8HFWnsu7bjfP1gG0cc
	 fB9TNtZMpNhQQkhQZ8cfVP1DqJoYDFzokUSsbwMgdyAXuoyCz2PZozHXAfpDzuB+fg
	 +mDdxCeb9aiBWfp3PxXVoL5G3ergdAtZl/vA1ertJ1VM2kfSKJDRxZ3aQ5abmfgOTH
	 N5bXK+xqPG+5g==
Message-ID: <sashiko-outbox-277742@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/5] i2c: Add Synopsys Advanced I2C (DWC_i2c) driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aniket Limaye" <a-limaye@ti.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-tda54-upstream-i2c-v6-2-3d9453e0ba9c@ti.com>
References: <20261218-tda54-upstream-i2c-v6-0-3d9453e0ba9c@ti.com>
 <20261218-tda54-upstream-i2c-v6-2-3d9453e0ba9c@ti.com>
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
Date: Fri, 18 Dec 2026 13:15:08 +0000

Thank you for your contribution! Sashiko AI review found 15 potential
issues to consider:
- [High] i2c: dwc-adv: broken STOP_DET handling in
  dwc_adv_i2c_process_transfer()
- [High] i2c: dwc-adv: dwc_adv_i2c_recv_len() misuses I2C_CLIENT_PEC
  causing OOB access
- [High] i2c: dwc-adv: missing IRQ mask and sync at xfer end causes UAF
  and races
- [Medium] i2c: dwc-adv: broken GPIO/pinctrl setup in
  dwc_adv_i2c_init_recovery_info()
- [Medium] i2c: dwc-adv: dwc_adv_i2c_recv_len() mutates i2c_msg breaking
  EAGAIN retries
- [Medium] i2c: dwc-adv: unclocked MMIO and clk underflow on recovery
  clk error
- [Medium] i2c: dwc-adv: adapter left suspended if
  pm_runtime_force_suspend() fails
- [Medium] i2c: dwc-adv: unbalanced clk disable in
  dwc_adv_i2c_pm_teardown()
- [Medium] i2c: dwc-adv: missing IRQ disable before
  pm_runtime_force_suspend()
- [Medium] i2c: dwc-adv: unchecked MMIO header offsets in
  dwc_adv_i2c_discover_regs()
- [Medium] i2c: dwc-adv: abort before IRQ masking in
  dwc_adv_i2c_disable()
- [Low] i2c: dwc-adv: dwc_adv_i2c_xfer() sends earlier parts before
  validating later
- [Low] i2c: dwc-adv: dwc_adv_i2c_msg_is_valid() ignores I2C_M_TEN flag
  mismatch
- [Low] i2c: dwc-adv: unmasked msg->addr written to IC_TAR in
  dwc_adv_i2c_xfer_init()
- [Low] i2c: dwc-adv: unsigned underflow in
  dwc_adv_i2c_scl_hcnt()/lcnt()
--

commit 08505d171392bb95c74be6e3e274b650d15210b5
Author: Aniket Limaye <a-limaye@ti.com>

i2c: Add Synopsys Advanced I2C (DWC_i2c) driver

This commit adds a controller-mode platform driver for the Synopsys
Advanced I2C (DWC_i2c) IP, discovering block register offsets at runtime
by walking the hardware header chain.

> diff --git a/drivers/i2c/busses/i2c-dwc-adv.c b/drivers/i2c/busses/i2c-dw=
c-adv.c
> new file mode 100644
> index 0000000000000..26deb0382d691
> --- /dev/null
> +++ b/drivers/i2c/busses/i2c-dwc-adv.c

[ ... ]

> +static int dwc_adv_i2c_next_header(struct dwc_adv_i2c_dev *dev, u32 hdr_=
offset,
> +				   u32 expected_id, u32 *next_offset)
> +{
> +	u32 hdr =3D dwc_adv_reg_read(dev, hdr_offset);
> +	u32 id =3D FIELD_GET(DWC_ADV_I2C_HEADER_ID, hdr);
> +	u32 length_words =3D FIELD_GET(DWC_ADV_I2C_HEADER_LENGTH, hdr);

[ ... ]

> +	if (next_offset)
> +		*next_offset =3D hdr_offset + length_words * 4;
> +
> +	return 0;
> +}

[ ... ]

> +	core_header =3D dwc_adv_reg_read(dev, DWC_ADV_I2C_OP_I2C_BLOCK_OFFSET);
> +	if (!core_header)
> +		return dev_err_probe(dev->dev, -ENODEV, "no I2C block offset\n");

[Severity: Medium]
Can an unpowered or unresponsive controller cause an out-of-bounds MMIO read
during probe here?

If DWC_ADV_I2C_OP_I2C_BLOCK_OFFSET reads back as 0xffffffff, the non-zero
check passes and dwc_adv_i2c_next_header() reads dev->base + 0xffffffff,
faulting past the ioremap window instead of returning -ENODEV.  The header
walk also advances hdr_offset + length_words * 4 without checking 4-byte
alignment, 32-bit overflow, block length coverage for fixed register offset=
s,
or the mapped resource size.  Retaining the resource size with
devm_platform_get_and_ioremap_resource() and bounds-checking each header and
block would prevent this.

[ ... ]

> +static u32 dwc_adv_i2c_scl_hcnt(u32 ic_clk, u32 tsymbol, u32 tf, int off=
set)
> +{
> +	return DIV_ROUND_CLOSEST_ULL((u64)ic_clk * (tsymbol + tf), MICRO) - 3 +=
 offset;
> +}
> +
> +static u32 dwc_adv_i2c_scl_lcnt(u32 ic_clk, u32 tlow, u32 tf, int offset)
> +{
> +	return DIV_ROUND_CLOSEST_ULL((u64)ic_clk * (tlow + tf), MICRO) - 1 + of=
fset;
> +}

[Severity: Low]
Can these unsigned subtractions underflow to 0xfffffffd..0xffffffff when the
reference clock is too slow for the requested bus speed?

For example, in Fast Mode Plus with the default 300 ns fall time and ic_clk
at or below 4464 kHz, the division yields 2 and subtracting 3 wraps u32 to
0xffffffff, which dwc_adv_i2c_write_timings() then programs into the timing
registers.  While commit "i2c: dwc-adv: Allow clock rate to be specified in
match data" later checks for a zero clock rate, low non-zero rates still
underflow here.

[ ... ]

> +static void dwc_adv_i2c_disable(struct dwc_adv_i2c_dev *dev)
> +{
> +	__dwc_adv_i2c_disable(dev);
> +
> +	dwc_adv_reg_write(dev, dev->regs.intr_mask, 0);
> +	dwc_adv_i2c_ack_intr(dev, DWC_ADV_I2C_INTR_CLR_ALL);
> +}

[Severity: Medium]
Can running __dwc_adv_i2c_disable() before masking dev->regs.intr_mask cause
an unacknowledged interrupt storm during runtime suspend?

At transfer end, __dwc_adv_i2c_disable_nowait() leaves interrupts unmasked.
During dwc_adv_i2c_runtime_suspend(), runtime_status is RPM_SUSPENDING, so
pm_runtime_get_if_active() in dwc_adv_i2c_isr() returns 0 and the ISR retur=
ns
IRQ_NONE.  If __dwc_adv_i2c_disable() enters the abort_needed path, it
re-enables the controller and asserts abort while TX_ABRT and STOP_DET are
still unmasked, causing a level-triggered IRQ storm until the IRQ core
permanently disables the line.  Masking dev->regs.intr_mask before
__dwc_adv_i2c_disable() avoids this.

[ ... ]

> +	dwc_adv_reg_write(dev, dev->regs.tar, msg->addr |
> +			   ((msg->flags & I2C_M_TEN) ? DWC_ADV_I2C_TAR_10BITADDR_CTRLR : 0));

[Severity: Low]
Can an unvalidated msg->addr inject IC_TAR control bits here?

i2cdev_ioctl_rdwr() copies the 16-bit msg->addr from userspace without range
checks, and dwc_adv_i2c_msg_is_valid() does not verify that msg->addr fits =
in
7 or 10 bits.  Bits 15:10 in msg->addr are therefore written directly into
IC_TAR control fields (such as DWC_ADV_I2C_TAR_10BITADDR_CTRLR) instead of
returning -EINVAL.

[ ... ]

> +static u8 dwc_adv_i2c_recv_len(struct dwc_adv_i2c_dev *dev, u8 len)
> +{
> +	struct i2c_msg *msgs =3D dev->msgs;
> +	u32 flags =3D msgs[dev->msg_read_idx].flags;
> +	u32 intr_mask;
> +
> +	/*
> +	 * Adjust the buffer length and mask the flag
> +	 * after receiving the first byte.
> +	 */
> +	len +=3D (flags & I2C_CLIENT_PEC) ? 2 : 1;
> +	dev->tx_buf_len =3D len - min_t(int, len, dev->rx_outstanding);
> +	msgs[dev->msg_read_idx].len =3D len;

[Severity: High]
Can testing I2C_CLIENT_PEC on i2c_msg.flags and overwriting msgs[].len cause
a slab out-of-bounds write and usercopy overflow?

I2C_CLIENT_PEC (0x04) is an internal i2c_client flag, not a UAPI i2c_msg
flag, and the I2C_M_RECV_LEN contract expects the driver to add the received
byte count to the caller-initialized msgs[].len.  Through i2cdev_ioctl_rdwr=
(),
a caller passing flags =3D I2C_M_RD | I2C_M_RECV_LEN | 0x04 with buf[0] =3D=
 1
allocates a 33-byte buffer (1 + I2C_SMBUS_BLOCK_MAX), yet when the target
returns 32 this code sets msgs[].len to 34, causing a 1-byte slab
out-of-bounds write in dwc_adv_i2c_read() and a 1-byte out-of-bounds read in
copy_to_user().

Conversely, callers that encode extra bytes such as PEC in msgs[].len witho=
ut
setting bit 0x04 have their transfer silently truncated.  Note also that
i2c-dev allows buf[0] up to 255, so incrementing msgs[].len can exceed u8 a=
nd
needs a wider return type.

> +	msgs[dev->msg_read_idx].flags &=3D ~I2C_M_RECV_LEN;

[Severity: Medium]
Does mutating msgs[].len and clearing I2C_M_RECV_LEN in place break automat=
ic
retries on arbitration loss?

dev->adap.retries is 3 and dwc_adv_i2c_handle_tx_abort() returns -EAGAIN on
TX_ARB_LOST, causing __i2c_transfer() to retry with the same msgs array.  If
arbitration is lost after the length byte is received, the retry runs with
I2C_M_RECV_LEN cleared and the aborted attempt's length, skipping dynamic
length parsing and reading the wrong number of bytes.

[ ... ]

> +	if (stat & DWC_ADV_I2C_INTR_STOP_DET &&
> +	    (dev->rx_outstanding =3D=3D 0 || (stat & DWC_ADV_I2C_INTR_RX_FULL)))
> +		dwc_adv_i2c_ack_intr(dev, DWC_ADV_I2C_INTR_CLR_STOP_DET);

[ ... ]

> +	if (stat & DWC_ADV_I2C_INTR_TX_EMPTY)
> +		dwc_adv_i2c_xfer_msg(dev);
> +
> +	/* A STOP in the middle of a read or write is an error */
> +	if ((stat & DWC_ADV_I2C_INTR_STOP_DET) &&
> +	    (dev->status & (DWC_ADV_I2C_STATUS_SW_WRITE_IN_PROGRESS |
> +			     DWC_ADV_I2C_STATUS_SW_READ_IN_PROGRESS))) {
> +		dev_err(dev->dev, "spurious STOP, status 0x%x\n", dev->status);
> +		dev->rx_outstanding =3D 0;
> +		dev->msg_err =3D -EIO;
> +	}
> +
> +tx_aborted:
> +	if (((stat & (DWC_ADV_I2C_INTR_TX_ABRT | DWC_ADV_I2C_INTR_STOP_DET)) ||
> +	     dev->msg_err) && dev->rx_outstanding =3D=3D 0)
> +		complete(&dev->cmd_complete);

[Severity: High]
Can valid multi-chunk reads and SMBus block reads be falsely aborted with
-EIO here when STOP_DET arrives before the final RX_FULL?

dwc_adv_i2c_read_clear_intrbits() skips clearing STOP_DET when
dev->rx_outstanding > 0 and RX_FULL is clear, but still returns STOP_DET set
in stat.  On any read spanning multiple RX_FULL interrupts (such as reads
larger than rx_fifo_depth / 2 or I2C_M_RECV_LEN reads), dwc_adv_i2c_read()
sets DWC_ADV_I2C_STATUS_SW_READ_IN_PROGRESS, so a STOP_DET arriving before
the last RX_FULL hits the spurious STOP check, drops the remaining RX FIFO
bytes, and completes the transfer with -EIO.

On a single-batch read where neither SW_WRITE_IN_PROGRESS nor
SW_READ_IN_PROGRESS is set, STOP_DET arriving while rx_outstanding > 0 and
RX_FULL is clear is left unacknowledged and unmasked, causing a
level-triggered interrupt storm until RX_FULL arrives or the transfer times
out.

When the spurious STOP branch does run with rx_outstanding > 0 and RX_FULL
clear, STOP_DET is never acknowledged and regs.intr_mask is not cleared, so
it either re-triggers or causes IRQ_NONE once __dwc_adv_i2c_disable_nowait()
clears regs.enable.

Finally, dwc_adv_i2c_xfer_msg() runs before dev->msg_err is assigned, so its
check to mask interrupts on dev->msg_err never executes on that interrupt,
and a concurrent TX_EMPTY can queue more bytes and clear
SW_WRITE_IN_PROGRESS before the spurious STOP check runs.

[ ... ]

> +static bool dwc_adv_i2c_msg_is_valid(struct dwc_adv_i2c_dev *dev,
> +				     struct i2c_msg *msgs, int idx)
> +{
> +	if (idx =3D=3D 0)
> +		return true;
> +
> +	if (msgs[idx - 1].addr !=3D msgs[idx].addr) {
> +		dev_err(dev->dev, "invalid target address\n");
> +		return false;
> +	}
> +
> +	return true;
> +}

[Severity: Low]
Should dwc_adv_i2c_msg_is_valid() also check that I2C_M_TEN matches between
consecutive messages in the same part?

dwc_adv_i2c_xfer_init() programs 7-bit versus 10-bit addressing once per
part from msgs[0], so a combined transfer without I2C_M_STOP that mixes 7-b=
it
and 10-bit messages with the same numeric address silently transmits the
second message in the wrong addressing mode instead of returning -EINVAL.

[ ... ]

> +	} else {
> +		/*
> +		 * Disable the controller before returning, so that late
> +		 * interrupts do not race with the following transfer.
> +		 */
> +		__dwc_adv_i2c_disable_nowait(dev);
> +	}

[Severity: High]
Can returning here without masking dev->regs.intr_mask or calling
synchronize_irq() cause a hard-IRQ use-after-free on caller buffers?

On normal STOP_DET or spurious STOP, dwc_adv_i2c_process_transfer() calls
complete(&dev->cmd_complete) without masking regs.intr_mask, leaving
TX_EMPTY or RX_FULL able to re-enter the ISR:

CPU0                              CPU1
dwc_adv_i2c_xfer_one_part()
  wait_for_completion_timeout()
                                  dwc_adv_i2c_isr()
                                    dwc_adv_i2c_process_transfer()
                                      complete(&dev->cmd_complete)
  __dwc_adv_i2c_disable_nowait()
  return -EIO
i2cdev_ioctl_rdwr()
  kfree(msgs[i].buf)
                                  dwc_adv_i2c_isr()
                                    dwc_adv_i2c_xfer_msg() / _read()
                                      *buf++ =3D data  <-- use-after-free

In addition, __dwc_adv_i2c_disable_nowait() does an unlocked read-modify-wr=
ite
on dev->status, and a late ISR that sees SW_ACTIVE cleared writes 0 to
regs.intr_mask, which can clobber the interrupt mask of the next transfer a=
nd
stall it until the 1-second timeout.

[ ... ]

> +	for (idx =3D 0; idx < num; idx++) {
> +		if (!dwc_adv_i2c_msg_is_valid(dev, &msgs[start], idx - start))
> +			return -EINVAL;
> +
> +		if (!(msgs[idx].flags & I2C_M_STOP) && idx !=3D num - 1)
> +			continue;
> +
> +		dev->msgs =3D &msgs[start];
> +		dev->msgs_num =3D idx - start + 1;
> +
> +		ret =3D dwc_adv_i2c_xfer_one_part(dev);
> +		if (ret)
> +			return ret;
> +
> +		start =3D idx + 1;
> +	}

[Severity: Low]
Can dwc_adv_i2c_xfer() transmit earlier I2C_M_STOP-delimited parts on the b=
us
before rejecting a later invalid part with -EINVAL?

Validating all parts of msgs[0..num-1] before calling
dwc_adv_i2c_xfer_one_part() would avoid partial bus side effects on malform=
ed
transfers.

[ ... ]

> +static void dwc_adv_i2c_prepare_recovery(struct i2c_adapter *adap)
> +{
> +	struct dwc_adv_i2c_dev *dev =3D i2c_get_adapdata(adap);
> +
> +	dwc_adv_i2c_disable(dev);
> +	reset_control_assert(dev->rst);
> +	dwc_adv_i2c_prepare_clk(dev, false);
> +}
> +
> +static void dwc_adv_i2c_unprepare_recovery(struct i2c_adapter *adap)
> +{
> +	struct dwc_adv_i2c_dev *dev =3D i2c_get_adapdata(adap);
> +	int ret;
> +
> +	ret =3D dwc_adv_i2c_prepare_clk(dev, true);
> +	if (ret) {
> +		dev_err(dev->dev, "failed to enable clock for recovery: %d\n", ret);
> +		reset_control_deassert(dev->rst);
> +		return;
> +	}
> +
> +	reset_control_deassert(dev->rst);
> +	dwc_adv_i2c_init(dev);
> +}

[Severity: Medium]
If dwc_adv_i2c_prepare_clk(dev, true) fails in
dwc_adv_i2c_unprepare_recovery(), do callers perform unclocked MMIO accesses
and underflow the clock enable counts?

dwc_adv_i2c_prepare_recovery() disables both dev->clk and dev->pclk, and
dwc_adv_i2c_unprepare_recovery() returns void with both clocks still gated =
on
error.  Callers of i2c_recover_bus() (dwc_adv_i2c_wait_bus_not_busy() and
dwc_adv_i2c_xfer_one_part()) then immediately read dev->regs.status or call
dwc_adv_i2c_init(), which can trigger bus aborts or hangs, and subsequent
runtime suspend or devm_clk teardown calls clk_disable_unprepare() a second
time.

> +static int dwc_adv_i2c_init_recovery_info(struct dwc_adv_i2c_dev *dev)
> +{
> +	struct i2c_bus_recovery_info *rinfo =3D &dev->rinfo;
> +
> +	rinfo->scl_gpiod =3D devm_gpiod_get_optional(dev->dev, "scl", GPIOD_OUT=
_HIGH);
> +	if (IS_ERR_OR_NULL(rinfo->scl_gpiod))
> +		return PTR_ERR_OR_ZERO(rinfo->scl_gpiod);
> +
> +	rinfo->sda_gpiod =3D devm_gpiod_get_optional(dev->dev, "sda", GPIOD_IN);
> +	if (IS_ERR(rinfo->sda_gpiod))
> +		return PTR_ERR(rinfo->sda_gpiod);
> +
> +	rinfo->pinctrl =3D devm_pinctrl_get(dev->dev);

[Severity: Medium]
Can requesting the recovery GPIOs here fail probe with -EBUSY on strict
pinmux controllers and drive SCL push-pull during recovery?

dwc_adv_i2c_init_recovery_info() acquires scl and sda before pinctrl is
switched to the gpio state, whereas i2c_gpio_init_generic_recovery() selects
pins_gpio first and restores pins_default afterward.  It also requests
scl_gpiod with GPIOD_OUT_HIGH instead of GPIOD_OUT_HIGH_OPEN_DRAIN, which c=
an
contend with a target holding SCL low and defeat stuck-low detection in
i2c_generic_scl_recovery().

When firmware provides scl-gpios without sda-gpios, leaving rinfo->sda_gpiod
NULL also causes i2c_gpio_init_generic_recovery() to pull SCL low for 20 us
during devm_i2c_add_adapter() while retrying sda.  Because dwc_adv_i2c_prob=
e()
already sets &dev->adap.dev's fwnode via device_set_node(), setting only
prepare_recovery and unprepare_recovery lets i2c_init_recovery() handle the
pinctrl and open-drain GPIO initialization cleanly.

[ ... ]

> +static int dwc_adv_i2c_suspend(struct device *device)
> +{
> +	struct dwc_adv_i2c_dev *dev =3D dev_get_drvdata(device);
> +
> +	i2c_mark_adapter_suspended(&dev->adap);
> +
> +	return pm_runtime_force_suspend(device);
> +}

[Severity: Medium]
Does dwc_adv_i2c_suspend() leave the adapter permanently marked suspended if
pm_runtime_force_suspend() fails?

When device_suspend_late() gets an error (for example from a PM domain
runtime_suspend callback), it aborts suspend without calling
dwc_adv_i2c_resume().  Without calling i2c_mark_adapter_resumed() on error,
I2C_ALF_IS_SUSPENDED remains set and all subsequent transfers fail with
-ESHUTDOWN.

[ ... ]

> +static const struct dev_pm_ops dwc_adv_i2c_pm_ops =3D {
> +	LATE_SYSTEM_SLEEP_PM_OPS(dwc_adv_i2c_suspend, dwc_adv_i2c_resume)
> +	RUNTIME_PM_OPS(dwc_adv_i2c_runtime_suspend, dwc_adv_i2c_runtime_resume,=
 NULL)
> +};

[Severity: Medium]
Can dwc_adv_i2c_isr() access unclocked MMIO registers if a hardware interru=
pt
races with dwc_adv_i2c_suspend()?

LATE_SYSTEM_SLEEP_PM_OPS runs in dpm_suspend_late(), before
suspend_device_irqs(), and pm_runtime_force_suspend() does not wait for
active usage_count holders before calling runtime_suspend:

CPU0                              CPU1
                                  dwc_adv_i2c_isr()
                                    pm_runtime_get_if_active() -> 1
dwc_adv_i2c_suspend()
  pm_runtime_force_suspend()
    dwc_adv_i2c_runtime_suspend()
      dwc_adv_i2c_prepare_clk(false)
                                    dwc_adv_i2c_handle_irq()
                                      dwc_adv_reg_read()  <-- unclocked MMIO

Using NOIRQ_SYSTEM_SLEEP_PM_OPS or bracketing pm_runtime_force_suspend() and
pm_runtime_force_resume() with disable_irq() and enable_irq() avoids this.

> +static void dwc_adv_i2c_pm_teardown(void *data)
> +{
> +	struct dwc_adv_i2c_dev *dev =3D data;
> +	int ret;
> +
> +	ret =3D pm_runtime_resume_and_get(dev->dev);
> +	if (!ret)
> +		dwc_adv_i2c_disable(dev);
> +	pm_runtime_dont_use_autosuspend(dev->dev);
> +	if (!ret)
> +		pm_runtime_put_noidle(dev->dev);
> +	pm_runtime_disable(dev->dev);
> +}

[Severity: Medium]
Can devm_clk_get_enabled() teardown double-disable dev->clk and dev->pclk
after dwc_adv_i2c_pm_teardown()?

dwc_adv_i2c_runtime_suspend() disables both clocks, while devm_clk release
unconditionally calls clk_disable_unprepare() on them.  If
pm_runtime_resume_and_get() fails while the device is runtime-suspended, the
clocks remain disabled and devm_clk teardown disables them a second time,
underflowing the CCF prepare/enable counts.

Even when pm_runtime_resume_and_get() succeeds, calling pm_runtime_put_noid=
le()
before pm_runtime_disable() drops usage_count to 0 while runtime PM is still
enabled, allowing a concurrent runtime suspend to gate the clocks before
devm_clk teardown disables them again.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-tda54-upst=
ream-i2c-v6-0-3d9453e0ba9c@ti.com?part=3D2
