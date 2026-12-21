Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860237;
	b=YAKvzVvdwG7+QYPa0Z5HvHqjQhrdoo5Vk12YM3FO5oHFPAqOkZ/t3I96Cm8M2mtgYgxV
	 ZL6iqnP9JdgHTi/buGSXPeOFghYFuGHilvdiDsjmSXkdi91m+ZZlEMs49fDf1N355DMVr
	 2UvwLzbV7cZMccbU2fcAYYfDZwRdzVWs8Ea8EGL0yra2MUaa8urXxw4mdi83z5iO+/ng4
	 WocOMkjGz8d/tWHQBnoY392vYoSlIOHktRmNsVF9swagK460ah3dViBHut8Jk/hTU4/wB
	 cjXWo1BbKJiQM0C3pAMZvkPxsQtfKa9pEdGkd4mkCuvZocuU18tNO3g67xJ1PFPDATg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860237;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RnWfZ48nlhfNWF1R+XX8QK2G0oNAlDXQAUD15QiuWQU=;
	b=aGLhiEzEGznKmUW5R63O1przTXsI6/KsvyGzcezbj5dmNmalHnD0OgNQjAoue6UoAz8H
	 XfclKRvgvz39OLpmRhYsXT5GB/oTP3/r1AuSVqgTpBmWfFpp+GPrYjb+2t+x2OIEAcvk6
	 PSzBMEbeERNMHyQtcMIbkRiHCk2GBn7ogWb64TdAELsAHUnM8YcrF368Y8WG99HEsIkMR
	 49Ynws8ZRbz0W+TH51d55yd59oZTehXNZyCMTj9IF8KO734EYlZ48PhddNsCpQAR3ilF1
	 bEb8uoB59CShtGKU/RXsKY7lb1U7ey6St1fYtbs3BipbWNnNe8Sk85HRLF+FhuqCacA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThKW81Fw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6658606A685
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThKW81Fw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CB1F1F000D9;
	Mon, 21 Dec 2026 13:37:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797860237;
	bh=RnWfZ48nlhfNWF1R+XX8QK2G0oNAlDXQAUD15QiuWQU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ThKW81FwkIp5jRA5LscsHlpCnKgrQyC7LZYCVH5lyOvazAShfdnsHabPLWHm/MwE0
	 I+pZ+JRVXTNdqZp70zgZUAuG9Dl/1/maIMMf4N+iV8yEir1+FXCYB25j6DGy2DEBCQ
	 Ew9DNfu7fkjEFN0JFK5jBVlszj4cYp3Ceb2kNX5fp0l3zQ7p8mguNQukkqf4W3RlY5
	 esypaTDPitHl1F7yY7GDgndBeEx1VJcN5culbX4MvB62nNRiR+O0/WBnnmgt6uuNsh
	 VnWDvODLKrZw8hLhOMBMws0fxloiGE5kGZWYv3pvPq6ut/nF4/enXtY/m6FZnPd7Zd
	 fGp+1HeK0usLA==
Message-ID: <sashiko-outbox-281713@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 2/3] i3c: master: Add Qualcomm I3C controller driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Viken Dadhaniya" <viken.dadhaniya@oss.qualcomm.com>
Cc: linux-i3c@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261221-i3c-qcom-geni-sdr-mode-support-v8-2-592e26a7bb26@oss.qualcomm.com>
References: <20261221-i3c-qcom-geni-sdr-mode-support-v8-0-592e26a7bb26@oss.qualcomm.com>
 <20261221-i3c-qcom-geni-sdr-mode-support-v8-2-592e26a7bb26@oss.qualcomm.com>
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
Date: Mon, 21 Dec 2026 13:37:16 +0000

Thank you for your contribution! Sashiko AI review found 15 potential
issues to consider:
- [High] i3c: qcom-geni: devres teardown order causes double
  deactivation
- [High] i3c: qcom-geni: unlocked IRQ handling and missing
  synchronize_irq() cause UAF
- [Medium] i3c: qcom-geni: missing OPP registration and voting for 100
  MHz SE clock
- [Medium] i3c: qcom-geni: fixed 250 ms XFER_TIMEOUT breaks large
  slow-bus xfers
- [Medium] i3c: qcom-geni: DAA address-write NACK swallowed as
  I3C_ERROR_M2
- [Medium] i3c: qcom-geni: stalled bus and invalid abort on DAA error
  paths
- [Medium] i3c: qcom-geni: reinit_completion() before IBI_GEN_IRQ_CLR in
  ibi_hw_init()
- [Medium] i3c: qcom-geni: FIFO word count passed as byte DMA threshold
  in i2c_xfers()
- [Medium] i3c: qcom-geni: zero i3c_t_cycle_cnt in 1000 kHz
  geni_i3c_clk_map entry
- [Medium] i3c: qcom-geni: unhandled TX_SBE and RX_SBE DMA bus errors in
  geni_i3c_irq()
- [Medium] i3c: qcom-geni: SE-DMA started before geni_se_setup_m_cmd()
  outside irq_lock
- [Low] i3c: qcom-geni: dev_err_probe() called from
  geni_i3c_runtime_resume()
- [Low] i3c: qcom-geni: M_CMD_ABORT_EN else-if in geni_i3c_irq() skips
  done
- [Low] i3c: qcom-geni: geni_i3c_reset_dma_fsm() waits on unenabled
  reset IRQs
- [Low] i3c: qcom-geni: CLK_DIV_VALUE_MASK duplicates and widens shared
  CLK_DIV_MSK
--

commit 3f7550aead7e5e758fc7c27c0af05eac2d363ff1
Author: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>

i3c: master: Add Qualcomm I3C controller driver

This commit adds the i3c-qcom-geni driver for Qualcomm QUPv3 GENI-based
I3C master controllers, supporting SDR private transfers, CCC commands,
DAA, I2C transfers, and IBI controller initialization.

> diff --git a/drivers/i3c/master/i3c-qcom-geni.c b/drivers/i3c/master/i3c-=
qcom-geni.c
> new file mode 100644
> index 0000000000000..1f7dd41aea15f
> --- /dev/null
> +++ b/drivers/i3c/master/i3c-qcom-geni.c

[ ... ]

> +/* SE_GENI_M_CLK_CFG field shifts */
> +#define	CLK_DIV_VALUE_MASK		GENMASK(23, 4)

[Severity: Low]
Could qcom_geni_i3c_conf() reuse CLK_DIV_MSK from
include/linux/soc/qcom/geni-se.h instead of defining CLK_DIV_VALUE_MASK?
The shared header defines the GENI_SER_M_CLK_CFG divider field as
GENMASK(15, 4), whereas CLK_DIV_VALUE_MASK widens it to bits 23:4.

[ ... ]

> +#define XFER_TIMEOUT		msecs_to_jiffies(250)

[Severity: Medium]
Can this fixed 250 ms XFER_TIMEOUT abort valid multi-kilobyte transfers on
slow buses?

At 100 kHz, each I2C byte takes 90 us, so 250 ms caps a single transfer at
roughly 2.7 KB (or ~11 KB at 400 kHz), while i2c_msg.len and i3c_xfer.len
allow up to 65,535 bytes with no max-length quirk set.  Scaling the timeout
from the bus rate and transfer length (as i2c-qcom-geni does with
i2c_update_timeout()) or honoring m->i2c.timeout would avoid spuriously
failing valid transfers with -ETIMEDOUT.

[ ... ]

> +	{
> +		.clk_freq_out =3D 1000 * HZ_PER_KHZ,
> +		.clk_src_freq =3D 19200 * HZ_PER_KHZ,
> +		.clk_div =3D 1,
> +		.i2c_t_high_cnt =3D 4,
> +		.i2c_t_low_cnt =3D 9,
> +		.i3c_t_high_cnt =3D 7,
> +		.i3c_t_cycle_cnt =3D 0,
> +		.i2c_t_cycle_cnt =3D 19
> +	},

[Severity: Medium]
Should i3c_t_cycle_cnt be non-zero here (matching 8 in the other 19.2 MHz
entries) instead of 0?

On pure I3C buses, geni_i3c_init_clk_configs() defaults clk_od_cfg to this
1000 kHz entry, so every CCC programs SE_I3C_SCL_CYCLE to 0 alongside
SE_I3C_SCL_HIGH =3D 7.  Setting i3c-scl-hz to 1 MHz selects it for clk_pp_c=
fg
as well, contradicting the timing formula above the table and risking
out-of-spec push-pull SCL timing.

[ ... ]

> +static irqreturn_t geni_i3c_irq(int irq, void *dev)
> +{
> +	struct geni_i3c_dev *gi3c =3D dev;
> +	u32 dm_tx_st, dm_rx_st;
> +	u32 m_stat, rx_st, dma_mode;
> +
> +	m_stat =3D readl_relaxed(gi3c->se.base + SE_GENI_M_IRQ_STATUS);
> +	rx_st =3D readl_relaxed(gi3c->se.base + SE_GENI_RX_FIFO_STATUS);
> +	dm_tx_st =3D readl_relaxed(gi3c->se.base + SE_DMA_TX_IRQ_STAT);
> +	dm_rx_st =3D readl_relaxed(gi3c->se.base + SE_DMA_RX_IRQ_STAT);
> +	dma_mode =3D readl_relaxed(gi3c->se.base + SE_GENI_DMA_MODE_EN);
> +
> +	scoped_guard(spinlock, &gi3c->irq_lock) {

[Severity: High]
Can reading the IRQ status registers before acquiring irq_lock, and then
clearing IRQs and completing gi3c->done after releasing it, cause a DMA
use-after-free when a timed-out transfer overlaps the next one?

geni_i3c_execute_command() also accesses cur_is_write, cur_buf, cur_len,
cur_idx, and err outside irq_lock, and skips abort and synchronize_irq()
if M_GENI_CMD_ACTIVE has already cleared by the time the timeout fires:

CPU0 (xfer thread)                 CPU1 (geni_i3c_irq)
geni_i3c_execute_command() [xfer 1]
  wait_for_completion_timeout() =3D=3D 0
                                   readl_relaxed(SE_DMA_RX_IRQ_STAT)
                                   ... [xfer 1 RX_DMA_DONE]
  M_GENI_CMD_ACTIVE =3D=3D 0 (no abort)
  gi3c->err =3D 0
geni_i3c_master_i2c_xfers() [xfer 2]
  buf =3D i2c_get_dma_safe_msg_buf()
  geni_se_rx_dma_prep(..., buf, ...)
  geni_se_setup_m_cmd()
                                   complete(&gi3c->done)  <-- stale xfer 1
  wait_for_completion_timeout() > 0
  geni_se_rx_dma_unprep()
  i2c_put_dma_safe_msg_buf(buf)    <-- DMA use-after-free while active

A late IRQ can also zero SE_GENI_TX_WATERMARK_REG after the next FIFO TX
command enables it, stalling the transfer.  Holding irq_lock across the
entire IRQ handler (from status reads through IRQ clears and completions,
as in i2c-qcom-geni) and calling synchronize_irq() on the timeout/error
path before reusing or unmapping buffers would close this race.

> +		if (m_stat & SE_I3C_ERR || dm_rx_st & DM_I3C_CB_ERR) {
> +			if (m_stat & SE_I3C_ERR)
> +				geni_i3c_handle_err(gi3c, m_stat);
> +			if (dm_rx_st & DM_I3C_CB_ERR)
> +				geni_i3c_set_err(gi3c, -EIO, "DMA callback error");

[Severity: Medium]
Are TX_SBE and RX_SBE DMA bus errors missing from this check?

geni_se_tx_init_dma() and geni_se_rx_init_dma() both enable
GENI_SE_DMA_AHB_ERR_EN (BIT(2)), but DM_I3C_CB_ERR only covers
GENMASK(10, 5).  If an AHB error occurs alongside TX_DMA_DONE or
RX_DMA_DONE, geni_i3c_irq() clears the status bits and completes
gi3c->done with gi3c->err =3D=3D 0, silently reporting a failed DMA transfer
as successful (or stalling until XFER_TIMEOUT if SBE fires alone).

[ ... ]

> +	if (m_stat & M_CMD_ABORT_EN) {
> +		writel_relaxed(0, gi3c->se.base + SE_GENI_TX_WATERMARK_REG);
> +		complete(&gi3c->abort_done);
> +	} else if ((m_stat & SE_I3C_ERR) || (dm_rx_st & DM_I3C_CB_ERR)) {
> +		complete(&gi3c->done);
> +	} else if (dma_mode) {
> +		if ((gi3c->cur_is_write && (dm_tx_st & TX_DMA_DONE)) ||
> +		    (!gi3c->cur_is_write && (dm_rx_st & RX_DMA_DONE)))
> +			complete(&gi3c->done);
> +	} else if (m_stat & M_CMD_DONE_EN) {
> +		writel_relaxed(0, gi3c->se.base + SE_GENI_TX_WATERMARK_REG);
> +		complete(&gi3c->done);
> +	}

[Severity: Low]
Should M_CMD_ABORT_EN be checked in its own independent if statement rather
than chaining the done completions with else-if?

If M_CMD_ABORT_EN arrives in the same status read as SE_I3C_ERR, DMA done,
or M_CMD_DONE_EN (for example from a delayed abort IRQ), all status bits
are cleared above but complete(&gi3c->done) is skipped, forcing the waiter
to block for the full XFER_TIMEOUT.

[ ... ]

> +	reinit_completion(reset_done);
> +	writel_relaxed(1, gi3c->se.base + reset_reg);
> +	time_remaining =3D wait_for_completion_timeout(reset_done, XFER_TIMEOUT=
);

[Severity: Low]
Does anything enable TX_RESET_DONE or RX_RESET_DONE in
SE_DMA_{TX,RX}_IRQ_EN_SET before waiting on reset_done?

geni_se_{tx,rx}_init_dma() only enables DONE, EOT, and AHB_ERR interrupts,
and this driver never calls geni_load_se_firmware().  If platform firmware
does not leave GENI_SE_DMA_RESET_DONE_EN set (or power collapse clears it),
DMA error recovery will hit XFER_TIMEOUT every time.

[ ... ]

> +		if (mode =3D=3D GENI_SE_DMA) {
> +			ret =3D geni_se_tx_dma_prep(&gi3c->se, gi3c->cur_buf, len, &tx_dma);
> +			if (ret) {
> +				mode =3D GENI_SE_FIFO;
> +				geni_se_select_mode(&gi3c->se, mode);
> +			}
> +		}
> +	} else {
> +		dev_dbg(gi3c->se.dev, "I3C cmd: %#x param: %#x read len: %u\n",
> +			xfer->m_cmd, xfer->m_param, len);
> +		writel_relaxed(len, gi3c->se.base + SE_I3C_RX_TRANS_LEN);
> +		if (mode =3D=3D GENI_SE_DMA) {
> +			ret =3D geni_se_rx_dma_prep(&gi3c->se, gi3c->cur_buf, len, &rx_dma);
> +			if (ret) {
> +				mode =3D GENI_SE_FIFO;
> +				geni_se_select_mode(&gi3c->se, mode);
> +			}
> +		}
> +	}
> +
> +	/*
> +	 * Start the command and enable the FIFO TX watermark atomically with
> +	 * respect to the IRQ handler.  A command error can otherwise disable t=
he
> +	 * watermark before it is enabled here, leaving a stale interrupt enabl=
ed.
> +	 */
> +	spin_lock_irq(&gi3c->irq_lock);
> +	geni_se_setup_m_cmd(&gi3c->se, xfer->m_cmd, xfer->m_param);

[Severity: Medium]
Is starting SE-DMA via geni_se_{tx,rx}_dma_prep() before
geni_se_setup_m_cmd() and outside irq_lock safe?

geni_se_{tx,rx}_dma_prep() immediately enables DMA IRQs and starts the DMA
engine.  A small TX DMA transfer that fits in the FIFO, or an immediate
DMA error, can raise geni_i3c_irq() and complete gi3c->done before
geni_se_setup_m_cmd() launches the bus command, causing premature
completion or starting a bus transaction after a DMA error.  Sibling GENI
drivers (i2c-qcom-geni, spi-geni-qcom, qcom_geni_serial) issue
geni_se_setup_m_cmd() before starting SE-DMA.

[ ... ]

> +		if (gi3c->cur_idx !=3D sizeof(rx_buf)) {
> +			dev_err(gi3c->se.dev, "incomplete DAA response: %d bytes\n",
> +				gi3c->cur_idx);
> +			return -EIO;
> +		}
> +
> +		pid =3D get_unaligned_be48(rx_buf);
> +
> +		dev_dbg(gi3c->se.dev, "DAA device PID: 0x%012llx\n", pid);
> +
> +		addr =3D i3c_master_get_free_addr(&gi3c->ctrlr, gi3c->last_addr + 1);
> +		if (addr < 0) {
> +			geni_i3c_abort_xfer(gi3c);
> +			return addr;
> +		}

[Severity: Medium]
Do both of these error paths leave the I3C bus stalled in STOP_STRETCH
without emitting a STOP condition?

When the preceding I2C_READ with STOP_STRETCH returns 0, the GENI master
command has already finished (M_GENI_CMD_ACTIVE is clear) while the bus
stays stretched awaiting the dynamic address byte.  Returning -EIO on a
short response leaves the bus stalled for subsequent CCCs such as RSTDAA;
on free-address exhaustion, calling geni_i3c_abort_xfer() aborts an idle
command instead of sending STOP, causing a spurious 250 ms abort timeout
and leaving gi3c->err set to -ETIMEDOUT.

[ ... ]

> +			if (ret =3D=3D -ENOTCONN || ret =3D=3D -EBUSY)
> +				cmd->err =3D I3C_ERROR_M2;
> +			return ret;

[Severity: Medium]
Does this unconditionally turn a dynamic-address-write NACK during ENTDAA
into I3C_ERROR_M2?

geni_i3c_perform_daa() already handles normal empty-bus termination on its
I2C_READ step by returning 0, so a non-zero -ENOTCONN or -EBUSY reaching
here from geni_i3c_perform_daa() means a target NACKed its assigned
dynamic address byte.  Because i3c_master_entdaa_locked() converts any
I3C_ERROR_M2 return to 0, that failed address assignment is silently
swallowed and remaining unassigned targets are left un-enumerated.

[ ... ]

> +		buf =3D i2c_get_dma_safe_msg_buf(&msgs[i], gi3c->tx_depth / 2);
> +		xfer.mode =3D buf ? GENI_SE_DMA : GENI_SE_FIFO;

[Severity: Medium]
Should the DMA threshold multiply gi3c->tx_depth by PACKING_BYTES_PER_WORD?

geni_se_get_tx_fifo_depth() returns the FIFO depth in 4-byte words, while
i2c_get_dma_safe_msg_buf() expects a byte threshold of at least 1.  Passing
tx_depth / 2 demotes small 8-to-31-byte messages on a 16-word FIFO from
FIFO mode to SE-DMA with bounce-buffer allocation and DMA map/unmap on
every transfer, and passes threshold 0 if tx_depth is 1.

[ ... ]

> +	reinit_completion(&gi3c->ibi_enable_done);
> +	writel_relaxed(ENABLE_CHANGE_IRQ_EN, gi3c->ibi_base + IBI_GEN_IRQ_CLR);
> +	writel_relaxed(ENABLE_CHANGE_IRQ_EN, gi3c->ibi_base + IBI_GEN_IRQ_EN);
> +	writel_relaxed(val | IBI_C_ENABLE, gi3c->ibi_base + IBI_GEN_CONFIG);

[Severity: Medium]
Can a stale ENABLE_CHANGE_IRQ_EN interrupt complete ibi_enable_done before
IBI_C_ENABLE is written?

gi3c->ibi_mgr_irq is already enabled when geni_i3c_ibi_hw_init() runs (on
both probe and geni_i3c_runtime_resume()), and ENABLE_CHANGE_IRQ_EN is
never masked after an earlier enable or timeout:

CPU0 (geni_i3c_ibi_hw_init)        CPU1 (geni_i3c_ibi_mgr_irq)
reinit_completion(&ibi_enable_done)
                                   readl_relaxed(IBI_GEN_IRQ_STATUS)
                                   complete(&ibi_enable_done)  <-- stale
writel_relaxed(..., IBI_GEN_IRQ_CLR)
writel_relaxed(..., IBI_GEN_CONFIG)
wait_for_completion_timeout()      <-- returns early before IBI ready

Clearing IBI_GEN_IRQ_EN and IBI_GEN_IRQ_CLR (with the IRQ synchronized or
disabled) before calling reinit_completion() would avoid premature return.

> +
> +	timeout =3D wait_for_completion_timeout(&gi3c->ibi_enable_done, XFER_TI=
MEOUT);
> +	if (!timeout)
> +		return dev_err_probe(gi3c->se.dev, -ETIMEDOUT, "Timeout enabling IBI c=
ontroller\n");

[Severity: Low]
Should this use dev_err() and return -ETIMEDOUT instead of
dev_err_probe()?  geni_i3c_ibi_hw_init() is also called on every runtime
PM resume from geni_i3c_runtime_resume(), outside probe context.

[ ... ]

> +	gi3c->se.clk =3D devm_clk_get(&pdev->dev, NULL);
> +	if (IS_ERR(gi3c->se.clk))
> +		return dev_err_probe(&pdev->dev, PTR_ERR(gi3c->se.clk),
> +					     "unable to get serial engine core clock: %pe\n",
> +					     gi3c->se.clk);
> +
> +	ret =3D geni_icc_get(&gi3c->se);

[Severity: Medium]
Does this driver miss registering operating-points-v2 and voting for the
required OPP when switching to the 100 MHz SE clock?

The companion DT binding documents operating-points-v2 and power-domains,
and geni_i3c_clk_map[] uses a 100 MHz source clock for 12.5 MHz I3C
push-pull transfers.  Unlike geni_se_resources_init() and spi-geni-qcom,
this driver never calls devm_pm_opp_of_add_table() or
dev_pm_opp_set_rate() in qcom_geni_i3c_conf(), so 100 MHz operation can
run without the required SVS voltage corner when no other consumer holds
the rail up.

[ ... ]

> +	ret =3D devm_pm_runtime_enable(gi3c->se.dev);
> +	if (ret)
> +		return dev_err_probe(&pdev->dev, ret, "failed to enable runtime PM\n");
> +
> +	ret =3D devm_add_action_or_reset(&pdev->dev, geni_i3c_resources_off, gi=
3c);
> +	if (ret)
> +		return ret;

[Severity: High]
Does registering devm_pm_runtime_enable() before geni_i3c_resources_off()
cause double IRQ disablement and double resource deactivation on unbind or
late probe failure?

Devres unwinds in LIFO order, so geni_i3c_resources_off() runs while
runtime PM is still enabled.  During the 250 ms autosuspend window after
probe or a transfer, the device is RPM_ACTIVE with usage_count =3D=3D 0, so
geni_i3c_resources_off() calls disable_irq() on both IRQs and
geni_se_resources_deactivate() without marking the device suspended.
pm_runtime_disable_action() then calls pm_runtime_dont_use_autosuspend(),
which triggers geni_i3c_runtime_suspend() and deactivates the IRQs, SE
clock, and shared QUP wrapper clocks a second time (potentially gating
wrapper clocks out from under active sibling Serial Engines).

Registering geni_i3c_resources_off() before devm_pm_runtime_enable() and
checking !pm_runtime_status_suspended() instead of pm_runtime_active()
(which returns true whenever disable_depth is non-zero) would avoid the
double deactivation and the concurrent runtime PM race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-i3c-qcom-g=
eni-sdr-mode-support-v8-0-592e26a7bb26@oss.qualcomm.com?part=3D2
