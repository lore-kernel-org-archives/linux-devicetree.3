Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247144;
	b=E6koP4daiZfTuLVBJLlIV27j307vcjBX2aKdnZqsEs9H+a0e49/EmDWS3jHHoO+TL2CF
	 9PAjGk2c5iMADwOY17QGnrgeYbz9KkcsjbbbDzem+vCXZji/UCnxoXeHgfk3l3NL8dZUz
	 IqCBZqfspu+bhijxExrPjIfInwt2F++mRNoH0pK/4iObcx3pq5SX8Bg29RNLzuE5wj2vG
	 qkd8jmYxb6zWE4K/AEx7oLX2+tRgtpwwEossvgFSMHBetZbhc/GcmZTPhnsdj/tBzG2ql
	 FBA75MMiyAVSmLCrnaKoxd60OfA0hhAcY7Qa1FziFP3K3+7TCz31UrzBJ5B4elHRcJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247144;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kfkpME3Vqy0Dzg1+pS6YUFbixZfiDPhGof/LBO/3tGI=;
	b=zUPu+LipZCgdJrSesD9lShiXGVXOCR2gKsmq6cjsbzfLe/P8a51HCBRgS1vwRwGMLjJT
	 O5WFl1mLjmkHywZ0/wR5f43LltuyTOjDz7v0OvQK37P8ONaY+I5IR3PhxbFj7Yz+4NOEs
	 oLtIGJCV2zy6PsJE5uDzlt9UW2G8hrVYGz0uHN5/pfK069ztManFQw/4LlSdrdSW7+F1k
	 vPVUkifmyrLJ2M8+r5pUeTtBegCRlrmScFdWp7Z5P1Rru1VA1QMX58tr1jgyb20oppsoG
	 29Fvgu1VWKL8179cjjJtPI8YgMavpQvg1MLMpOj03KTECYCFhVO5dcGxS0iP2Gm905A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WlgUso4V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87BA3606A682
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:19:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WlgUso4V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D63C1F00936;
	Mon, 14 Dec 2026 11:19:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797247144;
	bh=kfkpME3Vqy0Dzg1+pS6YUFbixZfiDPhGof/LBO/3tGI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WlgUso4Vn3na4r56Tf1q2TdIzi44YGui7lbKy8JgxGq6ErFcUIC2ujK6jttuGRZjJ
	 tZAnEZgbN/5kAX4vkFpnuau2N0ztpRK1YNCE7PkH7sxOo2i6ek0fTL4HJ9KSoBHPOa
	 pTWLI5zYSBz4aFumgI1YbE1ptpCA4AbQUr481COX7zWhdK9afDFN/oN/9eh2OSWxz0
	 hcZ6dViE9NFmn2wWv53+AdRpJFWTPRsJVQJfOBQq8lqTo7fyLSrEkyoLigaoaqAU5E
	 p26h2kKczI7z4e5ndfy3LPsls4rHDTctWF3kQgwvp0le+MBub0trsQD7HFW63i4g/L
	 zl1/Vg4Qrg+kQ==
Message-ID: <sashiko-outbox-268422@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v25 7/8] coresight: ctcu: enable byte-cntr for TMC ETR
 devices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jie Gan" <jie.gan@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-enable-byte-cntr-for-ctcu-v25-7-3b2a3b132149@oss.qualcomm.com>
References: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
 <20261214-enable-byte-cntr-for-ctcu-v25-7-3b2a3b132149@oss.qualcomm.com>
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
Date: Mon, 14 Dec 2026 11:19:03 +0000

Thank you for your contribution! Sashiko AI review found 15 potential
issues to consider:
- [High] coresight: ctcu: ctcu_byte_cntr_stop() calls wake_up() under
  perf raw_spinlock
- [Medium] coresight: ctcu: CATU fallback bypasses byte-cntr check and
  breaks switching
- [Medium] coresight: ctcu: unchecked enable_irq_wake() causes
  unbalanced wake disable
- [Medium] coresight: ctcu: UAF of unrefcounted CTCU device during
  ctcu_platform_remove()
- [Medium] coresight: ctcu: perf ctcu_byte_cntr_stop() races with sysfs
  byte-cntr start
- [Medium] coresight: TOCTOU race hijacks generic ETR reads into
  byte-cntr
- [Medium] coresight: spurious wake_up() on every byte-cntr IRQ before
  threshold
- [Medium] coresight: full DMA sync under raw spinlock in
  tmc_etr_switch_buf_node()
- [Medium] coresight: ctcu_byte_cntr_init() drops -EPROBE_DEFER and DT
  IRQ flags
- [Medium] coresight: late irq_cnt reset drops new-buffer byte-cntr
  interrupts
- [Medium] coresight: tmc: tmc_read() converts negative byte-cntr errors
  into EOF
- [Medium] coresight: ctcu: unlocked read_lock drop and pos update race
  on concurrent read
- [Medium] coresight: tmc: per-read global spinlock and topology walk in
  ETR sysfs reads
- [Low] coresight: ctcu: mix of goto and scoped_guard in
  tmc_read_prepare_byte_cntr()
- [Low] coresight: ctcu: ctcu_program_register() writes MMIO with
  __raw_writel()
--

commit e583981996b6260acd4a76ca3697aebf7abf8aea
Author: Jie Gan <jie.gan@oss.qualcomm.com>

coresight: ctcu: enable byte-cntr for TMC ETR devices

This commit adds byte-cntr support to the CoreSight CTCU driver and hooks
it into TMC ETR sysfs reads so trace data can be streamed out while the ETR
continues tracing.  It also adds per-port irq_enabled sysfs attributes to
control the feature.

> diff --git a/drivers/hwtracing/coresight/coresight-ctcu-byte-cntr.c b/dri=
vers/hwtracing/coresight/coresight-ctcu-byte-cntr.c
> new file mode 100644
> index 0000000000000..b89849a0cd901
> --- /dev/null
> +++ b/drivers/hwtracing/coresight/coresight-ctcu-byte-cntr.c
> @@ -0,0 +1,499 @@

[ ... ]

> +static irqreturn_t byte_cntr_handler(int irq, void *data)
> +{
> +	struct ctcu_byte_cntr *byte_cntr_data =3D data;
> +
> +	atomic_inc(&byte_cntr_data->irq_cnt);
> +	wake_up(&byte_cntr_data->wq);
> +
> +	return IRQ_HANDLED;
> +}

[Severity: Medium]
Should byte_cntr_handler() only call wake_up() once irq_cnt reaches
MAX_IRQ_CNT - 1?

The only waiter on byte_cntr_data->wq is tmc_byte_cntr_get_data(), which
sleeps until irq_cnt >=3D MAX_IRQ_CNT - 1 or !byte_cntr_data->enable.
Waking it unconditionally on every 5% interrupt causes 18 spurious wakeups
and context switches per ETR buffer, adding CPU contention during
high-rate tracing.  Using atomic_inc_return() and only waking when the
threshold is reached avoids this, since ctcu_byte_cntr_stop() and
ctcu_platform_remove() issue their own wakeups when clearing enable.

[ ... ]

> +static struct ctcu_byte_cntr *ctcu_get_byte_cntr(struct coresight_device=
 *ctcu,
> +						 struct coresight_device *etr)
> +{
> +	struct ctcu_byte_cntr *byte_cntr_data;
> +	struct ctcu_drvdata *drvdata;
> +	int port;
> +
> +	/* The ETR may not be connected to a CTCU device */
> +	if (!ctcu)
> +		return NULL;
> +
> +	drvdata =3D dev_get_drvdata(ctcu->dev.parent);
> +	port =3D coresight_get_in_port(etr, ctcu);
> +	if (port < 0 || port >=3D ETR_MAX_NUM)
> +		return NULL;
> +
> +	byte_cntr_data =3D &drvdata->byte_cntr_data[port];
> +	/* The port is not initialized by ctcu_byte_cntr_init() */
> +	if (!byte_cntr_data->ctcu_drvdata)
> +		return NULL;
> +
> +	return byte_cntr_data;
> +}

[Severity: Medium]
Can ctcu_get_byte_cntr() and its callers use-after-free the CTCU device
and ctcu_drvdata if a CTCU platform device is removed concurrently?

tmc_etr_get_ctcu_device() returns a raw coresight_device pointer without
holding coresight_mutex or taking a device reference.  Although
tmc_etr_get_byte_cntr_ops() pins the module, that is a no-op when built-in
and does not prevent dynamic platform device removal (such as a DT overlay
removal or removing one of multiple CTCU devices):

CPU0                              CPU1
tmc_read_prepare_byte_cntr()
  ctcu_get_byte_cntr()
                                  ctcu_platform_remove()
                                    wait_for_completion(&session_done)
                                      /* already completed */
                                    ctcu_byte_cntr_put_ops()
                                    ctcu_remove() -> coresight_unregister()
                                    /* devres frees ctcu_drvdata */
  raw_spin_lock_irqsave(
    &byte_cntr_data->spin_lock)   <-- use-after-free

The same race applies to generic reads entering tmc_byte_cntr_get_data(),
which never reinit session_done.

[ ... ]

> +		if (byte_cntr_data->enable) {
> +			byte_cntr_data->buf_node =3D
> +				tmc_etr_switch_buf_node(etr_drvdata);

[Severity: Medium]
Does calling tmc_etr_switch_buf_node() on every buffer fill and timeout
keep local interrupts and the ETR disabled across full DMA cache
invalidation?

tmc_etr_switch_buf_node() holds raw_spin_lock_irqsave(&drvdata->spinlock)
across __tmc_etr_disable_hw() before re-enabling the ETR on the next
buffer.  __tmc_etr_disable_hw() runs tmc_etr_sync_sysfs_buf(), which for
SG buffers scans data_pages->daddrs[] and runs dma_sync_single_for_cpu()
on every page of the multi-MB buffer.  Since the switched-out buffer is
owned exclusively by the reader, sampling RRP/RWP/STS under the raw
spinlock and running the DMA cache sync after re-enabling the ETR and
dropping the lock would avoid millisecond-scale IRQ-off spikes and trace
capture drops.

> +			if (!byte_cntr_data->buf_node) {
> +				/*
> +				 * The sink has stopped, let the generic read
> +				 * handle the last etr_buf.
> +				 */
> +				if (coresight_get_mode(etr_drvdata->csdev) !=3D CS_MODE_SYSFS)
> +					return 0;
> +
> +				dev_err(dev, "Switch buffer failed for the byte-cntr\n");
> +				return -ENOMEM;
> +			}
> +
> +			/*
> +			 * Get the interrupt count of the switched out etr_buf
> +			 * and reset it for the next etr_buf.
> +			 */
> +			if (atomic_xchg(irq_cnt, 0) >=3D MAX_IRQ_CNT)
> +				dev_warn(dev, "Data overwrite happened\n");

[Severity: Medium]
Can resetting irq_cnt after tmc_etr_switch_buf_node() returns drop
interrupts belonging to the newly active ETR buffer?

tmc_etr_switch_buf_node() restarts ETR capture into the new buffer via
__tmc_etr_enable_hw() and releases drvdata->spinlock before returning:

CPU0                              CPU1 (<hardirq>)
tmc_etr_switch_buf_node()
  __tmc_etr_enable_hw()
  raw_spin_unlock_irqrestore()
                                  byte_cntr_handler()
                                    atomic_inc(&irq_cnt) /* 19 -> 20 */
atomic_xchg(irq_cnt, 0)           <-- drops new-buffer IRQ count

Any interrupt from the new buffer before atomic_xchg() pushes irq_cnt to
MAX_IRQ_CNT (causing a spurious overwrite warning) and gets discarded,
delaying the next buffer switch past capacity.

[ ... ]

> +	if (READ_ONCE(etr_drvdata->reading))
> +		return -EBUSY;
> +
> +	raw_spin_lock_irqsave(&byte_cntr_data->spin_lock, flags);

[ ... ]

> +	reinit_completion(&byte_cntr_data->session_done);
> +	byte_cntr_data->reading =3D true;
> +	raw_spin_unlock_irqrestore(&byte_cntr_data->spin_lock, flags);
> +
> +	/* Setup an available etr_buf_list for byte-cntr */
> +	ret =3D tmc_create_etr_buf_list(etr_drvdata, 2);

[Severity: Medium]
Can a concurrent generic open race with tmc_read_prepare_byte_cntr() and
have its reads hijacked into byte-cntr mode?

byte_cntr_data->reading is published before tmc_create_etr_buf_list()
populates drvdata->etr_buf_list under drvdata->spinlock, so a generic
opener that already fell through from read_prepare() can slip in while
etr_buf_list is still empty:

CPU0 (byte-cntr open)             CPU1 (generic open)
                                  tmc_read_prepare_etr()
                                    read_prepare() -> -EINVAL
tmc_read_prepare_byte_cntr()
  READ_ONCE(etr_drvdata->reading)
  byte_cntr_data->reading =3D true
  tmc_create_etr_buf_list()
    /* sleeping allocations */
                                    lock(&drvdata->spinlock)
                                    __tmc_etr_disable_hw()
                                    drvdata->reading =3D true
                                    unlock(&drvdata->spinlock)
                                  tmc_read() -> tmc_etr_get_sysfs_trace()
                                    tmc_byte_cntr_get_data() <-- hijacked

Because tmc_etr_get_sysfs_trace() does not check READ_ONCE(drvdata->reading)
like tmc_read_unprepare_etr() does, CPU1 enters tmc_byte_cntr_get_data()
with an empty etr_buf_list, blocks until timeout, and fails with -ENOMEM.
The same window exists in tmc_read_unprepare_byte_cntr() between
tmc_clean_etr_buf_list() and clearing byte_cntr_data->reading.

Additionally, when CPU0 later resumes in tmc_create_etr_buf_list() and
gets -EBUSY, the err_reading path only stops byte-cntr on -EINVAL, leaving
byte_cntr_data->enable stuck true if the trace path is disabled while the
generic read holds the sink.

> +	if (ret)
> +		goto err_reading;
> +
> +	/*
> +	 * The byte-cntr register is configured and the interrupts are counted
> +	 * since the path was enabled, so irq_cnt is not reset here.
> +	 */
> +	scoped_guard(raw_spinlock_irqsave, &byte_cntr_data->spin_lock)
> +		byte_cntr_data->buf_node =3D NULL;

[Severity: Low]
This isn't a bug, but tmc_read_prepare_byte_cntr() mixes manual
raw_spin_lock_irqsave()/raw_spin_unlock_irqrestore() and goto error
unwinding with scoped_guard() for the same spin_lock.  Per the Cleanup API
conventions, a new function should use one style consistently.

> +	/* enable_irq_wake() may sleep on slow-bus irqchips, call it unlocked */
> +	enable_irq_wake(byte_cntr_data->irq);

[Severity: Medium]
What happens on close if enable_irq_wake() fails here?

When irq_set_irq_wake() fails (for example, -ENXIO on an irqchip without
IRQCHIP_SKIP_SET_WAKE or irq_set_wake), it resets desc->wake_depth back to
0.  tmc_read_unprepare_byte_cntr() then calls disable_irq_wake()
unconditionally, which triggers WARN(1, "Unbalanced IRQ %d wake disable")
in irq_set_irq_wake().

[ ... ]

> +	/*
> +	 * The etr_bufs of the reserved mode share one memory region, and the
> +	 * CATU is only programmed with the etr_buf of the CATU mode when the
> +	 * path is enabled, so they can't be switched by byte-cntr.
> +	 */
> +	if (etr_drvdata->etr_mode =3D=3D ETR_MODE_RESRV ||
> +	    etr_drvdata->etr_mode =3D=3D ETR_MODE_CATU)
> +		return;

[Severity: Medium]
Can byte-cntr still be started when the ETR ends up using an ETR_MODE_CATU
buffer?

drvdata->etr_mode defaults to ETR_MODE_AUTO, and tmc_alloc_etr_buf() falls
back to ETR_MODE_CATU when flat and ETR_SG allocations are unavailable and
a CATU is attached (or an existing CATU sysfs_buf may be reused).  Unlike
ETR_MODE_RESRV, neither tmc_etr_check_live_buf() nor
tmc_create_etr_buf_list() rejects ETR_MODE_CATU, so
tmc_read_prepare_byte_cntr() succeeds instead of falling back to generic
read.

When userspace later reads, tmc_etr_switch_buf_node() explicitly rejects
ETR_MODE_CATU and returns NULL, causing tmc_byte_cntr_get_data() to fail
with -ENOMEM instead of reading the trace.

[ ... ]

> +void ctcu_byte_cntr_stop(struct coresight_device *csdev, struct coresigh=
t_path *path)
> +{
> +	struct coresight_device *sink =3D coresight_get_sink(path);
> +	struct ctcu_byte_cntr *byte_cntr_data;
> +
> +	if (coresight_get_mode(sink) =3D=3D CS_MODE_SYSFS)
> +		return;
> +
> +	byte_cntr_data =3D ctcu_get_byte_cntr(csdev, sink);
> +	if (!byte_cntr_data)
> +		return;
> +
> +	scoped_guard(raw_spinlock_irqsave, &byte_cntr_data->spin_lock) {
> +		/*
> +		 * Configure the byte-cntr register to disable IRQ before the
> +		 * path is released, the CTCU is still powered.
> +		 */
> +		if (byte_cntr_data->enable)
> +			ctcu_cfg_byte_cntr_reg(byte_cntr_data->ctcu_drvdata, 0,
> +					       byte_cntr_data->irq_ctrl_offset);
> +		byte_cntr_data->enable =3D false;
> +	}

[Severity: Medium]
Can perf teardown in ctcu_byte_cntr_stop() race with sysfs path enablement
and silently disable byte-cntr for the new sysfs session?

Perf does not hold coresight_mutex and disables the sink before calling
ctcu_disable(), whereas sysfs enables helpers before enabling the sink:

CPU0 (perf stop)                  CPU1 (sysfs enable)
coresight_disable_sink()
  /* mode =3D CS_MODE_DISABLED */
                                  ctcu_enable() -> ctcu_byte_cntr_start()
                                    /* sees CS_MODE_DISABLED */
                                    ctcu_cfg_byte_cntr_reg(..., >0)
                                    byte_cntr_data->enable =3D true
                                  tmc_enable_etr_sink_sysfs()
                                    /* allocates DMA buffer */
ctcu_disable()
  ctcu_byte_cntr_stop()
    /* still CS_MODE_DISABLED */
    ctcu_cfg_byte_cntr_reg(..., 0)
    byte_cntr_data->enable =3D false  <-- disables new sysfs byte-cntr
                                    /* mode =3D CS_MODE_SYSFS */

The newly enabled sysfs trace then runs with IRQCTRL zeroed and
byte_cntr_data->enable cleared, so reads fall back to generic read.

> +	/* Wake up the blocked reader, which exits the byte-cntr reading */
> +	wake_up(&byte_cntr_data->wq);
> +}

[Severity: High]
Can ctcu_byte_cntr_stop() acquire a sleeping spinlock_t inside raw
spinlock context during perf ETM teardown?

On perf event stop or task context switch, event_sched_out() holds
raw_spinlock_t ctx->lock and calls etm_event_del() -> etm_event_stop() ->
coresight_disable_path() -> ctcu_disable() -> ctcu_byte_cntr_stop().
Because the sink mode is not CS_MODE_SYSFS, this unconditionally calls
wake_up(&byte_cntr_data->wq) -> __wake_up_common_lock(), which takes
spinlock_t wq_head->lock even when byte_cntr_data->enable was false.

This triggers a lockdep invalid wait context splat under
CONFIG_PROVE_RAW_LOCK_NESTING and sleeps in atomic context on
CONFIG_PREEMPT_RT.  Only waking the waitqueue when byte_cntr_data->enable
was actually true (or skipping ctcu_byte_cntr_stop() on perf paths) would
avoid this.

[ ... ]

> +		irq_num =3D of_irq_get(nd, i);
> +		if (irq_num <=3D 0) {
> +			dev_err(dev, "Failed to get IRQ from DT for port%d\n", i);
> +			continue;
> +		}
> +
> +		ret =3D devm_request_irq(dev, irq_num, byte_cntr_handler,
> +				       IRQF_TRIGGER_RISING,
> +				       dev_name(dev), byte_cntr_data);

[Severity: Medium]
Should ctcu_byte_cntr_init() propagate -EPROBE_DEFER from of_irq_get()
instead of swallowing it?

When the interrupt controller domain is not registered yet, of_irq_get()
returns -EPROBE_DEFER; continuing here permanently drops byte-cntr support
for that port instead of deferring probe.

In addition, interrupts is optional in the CTCU DT binding (and omitted by
most existing Qualcomm dtsi files), so logging dev_err() when an IRQ is
absent produces boot-time error spam.  Finally, passing IRQF_TRIGGER_RISING
to devm_request_irq() overrides the trigger type configured in DT instead
of passing 0 to preserve it.

> diff --git a/drivers/hwtracing/coresight/coresight-ctcu-core.c b/drivers/=
hwtracing/coresight/coresight-ctcu-core.c
> index d3aea32f822b0..0a3849e57c67f 100644
> --- a/drivers/hwtracing/coresight/coresight-ctcu-core.c
> +++ b/drivers/hwtracing/coresight/coresight-ctcu-core.c

[ ... ]

> +void ctcu_program_register(struct ctcu_drvdata *drvdata, u32 val, u32 of=
fset)
> +{
> +	guard(raw_spinlock_irqsave)(&drvdata->spin_lock);
> +	CS_UNLOCK(drvdata->base);
> +	ctcu_writel(drvdata, val, offset);
> +	CS_LOCK(drvdata->base);
> +}

[Severity: Low]
Does ctcu_program_register() write a byte-swapped value to the IRQCTRL
register on big-endian kernels?

CS_UNLOCK() and CS_LOCK() use writel_relaxed(), whereas ctcu_writel()
expands to native-endian __raw_writel(), which performs no cpu_to_le32()
conversion under CONFIG_CPU_BIG_ENDIAN.  Switching ctcu_writel() and
ctcu_readl() to writel_relaxed() and readl_relaxed() matches the rest of
drivers/hwtracing/coresight/.

> diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hw=
tracing/coresight/coresight-tmc-etr.c
> index 0e98709063863..e71c6ae1e5a9c 100644
> --- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
> +++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c

[ ... ]

> +ssize_t tmc_etr_get_sysfs_trace(struct tmc_drvdata *drvdata,
> +				loff_t pos, size_t len, char **bufpp)
> +{
> +	ssize_t ret;
> +	const struct tmc_sysfs_ops *byte_cntr_ops =3D tmc_etr_get_byte_cntr_ops=
();
> +
> +	if (byte_cntr_ops) {
> +		ret =3D byte_cntr_ops->get_trace_data(drvdata, pos, len, bufpp);
> +		tmc_etr_put_byte_cntr_ops(byte_cntr_ops);

[Severity: Medium]
Does calling tmc_etr_get_byte_cntr_ops() and get_trace_data()
unconditionally here add a global spinlock, atomic module refcounting, and
two topology walks to every 4 KB ETR read()?

tmc_sg_table_get_data() caps each SG or CATU read() to PAGE_SIZE, so
reading a 64 MB buffer hits byte_cntr_sysfs_ops_lock, try_module_get() /
module_put(), coresight_find_output_type(), and coresight_get_in_port()
16,384 times.  Unlike tmc_read_unprepare_etr(), this does not even skip
generic reads when READ_ONCE(drvdata->reading) is true, and active
byte-cntr sessions already pin the CTCU module for the whole open file
lifetime.

> +		/*
> +		 * -EINVAL means byte-cntr has no active read session. 0 means
> +		 * byte-cntr has no more data because the sink has stopped, the
> +		 * last etr_buf is read by the generic read. Anything else is
> +		 * the result of the byte-cntr session.
> +		 */
> +		if (ret !=3D -EINVAL && ret !=3D 0)
> +			return ret;
> +	}

[Severity: Medium]
Are the negative error codes returned here (-ERESTARTSYS, -EINTR, -ENOMEM,
-ENODEV) silently turned into EOF by tmc_read()?

tmc_read() discards all negative returns from tmc_get_sysfs_trace():

drivers/hwtracing/coresight/coresight-tmc-core.c:tmc_read() {
	...
	actual =3D tmc_get_sysfs_trace(drvdata, *ppos, len, &bufp);
	if (actual <=3D 0)
		return 0;
	...
}

Any signal arriving during wait_event_interruptible_timeout() (including
SA_RESTART signals like SIGCHLD or SIGWINCH) causes read() to return 0
instead of restarting or returning -EINTR, silently truncating an active
trace capture.  Updating tmc_read() to propagate negative values also
requires tmc_etr_read_sysfs_buf() and tmc_etb_get_sysfs_trace() to return
0 rather than a negative delta when pos >=3D len.

[ ... ]

> +bool tmc_etr_update_buf_node_pos(struct tmc_drvdata *drvdata, ssize_t si=
ze)
> +{
> +	struct etr_buf_node *nd, *next;
> +
> +	if (drvdata->config_type !=3D TMC_CONFIG_TYPE_ETR)
> +		return false;
> +
> +	list_for_each_entry_safe(nd, next, &drvdata->etr_buf_list, link) {
> +		if (nd && nd->reading) {
> +			nd->pos +=3D size;
> +			return true;
> +		}
> +	}
> +
> +	return false;
> +}

[Severity: Medium]
Can concurrent read() calls on the same open /dev/tmc_etr* fd race on
etr_buf_list, nd->reading, and nd->pos after tmc_byte_cntr_get_data()
drops read_lock?

tmc_open() uses nonseekable_open(), so VFS does not serialize concurrent
read() calls on the fd.  tmc_byte_cntr_get_data() drops read_lock before
returning bufp to tmc_read(), leaving copy_to_user() and
tmc_etr_update_buf_node_pos() completely unlocked:

CPU0 (read #1)                    CPU1 (read #2)
tmc_byte_cntr_get_data()
  /* returns bufp in node0 */
  /* drops read_lock */
copy_to_user(..., bufp, ...)
  /* sleeps on page fault */
                                  tmc_byte_cntr_get_data()
                                    /* finishes node0, actual =3D=3D 0 */
                                    node0->reading =3D false
                                    tmc_etr_switch_buf_node()
                                      /* hands node0 back to ETR DMA */
  /* still copying from node0 */  <-- DMA overwrites buffer during copy
tmc_etr_update_buf_node_pos()
  /* advances node1->pos */       <-- wrong-node pos update

In addition, if two concurrent readers both add their lengths to the same
node0->pos, it can overshoot sysfs_buf->len so the next
tmc_etr_read_sysfs_buf() returns a negative delta (such as -22 =3D=3D -EINV=
AL)
that collides with the -EINVAL fallback sentinel in
tmc_etr_get_sysfs_trace() and falls through to read the live unsynced DMA
buffer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-enable-byt=
e-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com?part=3D7
