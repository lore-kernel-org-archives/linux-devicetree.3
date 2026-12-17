Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503268;
	b=jcQRKYIMbinsa2n98dR7Yf0MBZE44ZC/8r+thbh2t2FM9kYvAudg9ElsYxLDe4NJ0ceV
	 uh3z+YfB9YFW+/K0wYAfh20A5W2VxrKRtknaoB8jXNxYtKqDntzssJT6HAHWHE2flCZgB
	 lGJN2Cw4u4/hnSE5fctKp/j+2zr/6byX0dOOtii9Ao/+lz59uZRgRVXSU1BdQa2hIek49
	 +UcLD90AllWgvPUbzsFphJg+ckoA+KW7JoSCdmyfRMRz+FFshg9AMHRxsurvt61RULxm6
	 DOU3MqbSFnX/E1RuidjRXeIrVInPiprzD2ORn+9qqe6lJV5T7y5kRsWIumID05YjrLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503268;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=b483pUJLrBIUQre2cNoEC/LyGfry0qK/I8G68SZ8o/w=;
	b=kXM3j1cj4SDJPGfVhd9j0ERKZHkYgsE6tD5NEO6zYYbmpZ+klHBNeTQtXCcSNQkm7RBg
	 0M0K8gJby9b2sd4OI+12pw/adHck7EmBgw3EhQG+5S4Pfnkhie6v2G0z8BgmWxq8+JkXG
	 PH29uOAe/lESIaFW6krpwAqSK3QCYCKpepCrQigya0HNbR7S+CuwPYyJVHKwmq+7XMaDq
	 SjSlHGqSI7qtTahgpK4CWV9Ib6h9eqOHyNO5icZejyoeohcK3L276kaPJpJW6KTbkscsv
	 x7Vo0Nz8naTevkLlYMyRfm27ex5yz8NI0+4FrDgS+YqCy21ujSmiajY9ymv2M4vlZjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z2Coxdy7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6610606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z2Coxdy7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F3FB1F00936;
	Thu, 17 Dec 2026 10:27:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797503268;
	bh=b483pUJLrBIUQre2cNoEC/LyGfry0qK/I8G68SZ8o/w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z2Coxdy7BTm3b7Gvaw3Vxn9qcAw94iJTAz4NRFvZOBCB1d4TQCP0FNh4ih21LqtB1
	 imno1fnlTnuQcncJjSYbQamwRIH7XqKjXaVmkieU/47Kl938jUhrfAb5XT4fmjUwsM
	 jG/IqO5wi4rVuCUNhnosjpt1eSWD9w7xYTO6JMpGQAeGP/cf+HNlavsMX8OTlnGDJ1
	 l2ejkuuNAN3o7/JwYfvIdh7M1IjP5zkHUy0VWUFDk1pM+eS877vamrEBryTkZiuUOK
	 pLhyck/XfEJNRS/e0rVvs5HDdZEa9J4YKfBnWnoMF4pA+02xtloS9CqROyTT+nmH7+
	 V5cPmV57bMESw==
Message-ID: <sashiko-outbox-275054@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v27 7/8] coresight: ctcu: enable byte-cntr for TMC ETR
 devices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jie Gan" <jie.gan@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-enable-byte-cntr-for-ctcu-v27-7-a74e60dc9011@oss.qualcomm.com>
References: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
 <20261217-enable-byte-cntr-for-ctcu-v27-7-a74e60dc9011@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 10:27:48 +0000

Thank you for your contribution! Sashiko AI review found 14 potential
issues to consider:
- [Medium] coresight: ctcu: pm_runtime_put() UAF after complete_all() on
  prepare error
- [Medium] coresight: ctcu: premature read_lock release races concurrent
  read()
- [Medium] coresight: ctcu: TOCTOU race with buffer_size_store()
  mismatches IRQCTRL
- [Medium] coresight: tmc: full DMA sync under raw spinlock in
  tmc_etr_switch_buf_node()
- [Medium] coresight: tmc: tmc_read() converts negative byte-cntr errors
  into EOF
- [Medium] coresight: ctcu: UAF and hang in ctcu_platform_remove() vs
  byte-cntr ops
- [Medium] coresight: ctcu: TOCTOU in tmc_read_prepare_etr() leaves
  byte-cntr stuck
- [Medium] coresight: tmc: per-read global lock and graph walks in
  byte-cntr reads
- [Medium] coresight: tmc: missing dma_sync_single_for_device() on ETR
  buffer reuse
- [Low] coresight: ctcu: unpaired READ_ONCE() and plain writes on state
  flags
- [Low] coresight: ctcu: ctcu_program_register() uses native-endian
  __raw_writel()
- [Low] coresight: ctcu: IRQCTRL registers not cleared on probe or
  shutdown
- [Low] coresight: ctcu: cacheline false sharing of irq_cnt in
  ctcu_drvdata
- [Low] coresight: ctcu: mismatched lock and comment for buf_node reset
--

commit 9105011d70947fb386ba08615ec7d899f1398f74
Author: Jie Gan <jie.gan@oss.qualcomm.com>

coresight: ctcu: enable byte-cntr for TMC ETR devices

This commit adds CTCU byte-counter support for TMC ETR devices so trace data
can be streamed to userspace by switching between ETR buffers on interrupt
thresholds or timeouts, while falling back to the generic sysfs read when
byte-cntr is not active.

> diff --git a/drivers/hwtracing/coresight/coresight-ctcu-byte-cntr.c b/dri=
vers/hwtracing/coresight/coresight-ctcu-byte-cntr.c
> new file mode 100644
> index 0000000000000..ab23448ca544a
> --- /dev/null
> +++ b/drivers/hwtracing/coresight/coresight-ctcu-byte-cntr.c

[ ... ]

> +			cnt =3D atomic_xchg(irq_cnt, 0);
> +			byte_cntr_data->buf_node =3D
> +				tmc_etr_switch_buf_node(etr_drvdata);

[Severity: Medium]
Does calling tmc_etr_switch_buf_node() on every buffer switch hold
drvdata->spinlock with IRQs disabled across the full DMA cache sync?

tmc_etr_switch_buf_node() calls __tmc_etr_disable_hw() under
raw_spin_lock_irqsave(&drvdata->spinlock), which runs tmc_etr_sync_sg_buf()
(two O(nr_pages) linear scans in tmc_pages_get_offset() plus per-page
dma_sync_single_for_cpu() over the whole 1+ MiB buffer) before restarting
the ETR.  On non-coherent ARM64 platforms this causes recurring IRQ-off
latency spikes and keeps trace capture stopped for the entire sync,
increasing FIFO overflows.  Once RRP/RWP/STS are captured and the ETR is
restarted on the new buffer, the detached buffer is owned by the reader and
could be synced after dropping drvdata->spinlock.

[Severity: Medium]
Can switching back to a reused or newly allocated ETR buffer in
tmc_etr_switch_buf_node() corrupt trace data on non-coherent hardware?

When an ETR buffer is synced for the CPU, tmc_etr_sync_sysfs_buf() calls
dma_sync_single_for_cpu() and, if etr_buf->full is set, writes a 16-byte
barrier packet via tmc_etr_buf_insert_barrier_packet(), dirtying a CPU
cache line; newly allocated flat buffers from dma_alloc_noncoherent() are
also zeroed by the CPU.  tmc_etr_switch_buf_node() hands picked_node's
buffer back to ETR DMA without calling dma_sync_single_for_device(), so
dirty cache lines can be evicted to DRAM while the ETR is writing new trace
data and silently overwrite it.

[ ... ]

> +	pos =3D byte_cntr_data->buf_node->pos;
> +	sysfs_buf =3D byte_cntr_data->buf_node->sysfs_buf;
> +	actual =3D tmc_etr_read_sysfs_buf(sysfs_buf, pos, len, bufpp);
> +	if (actual <=3D 0) {
> +		/* Reset buf_node upon reading is finished or failed */
> +		byte_cntr_data->buf_node->reading =3D false;
> +		byte_cntr_data->buf_node =3D NULL;
> +
> +		/*
> +		 * Nothing in the buffer, waiting for the next buffer
> +		 * to be filled.
> +		 */
> +		if (actual =3D=3D 0)
> +			goto wait_buffer;
> +	}
> +
> +	return actual;
> +}

[Severity: Medium]
Can concurrent read() calls on the same /dev/tmc_etr* file descriptor race
once tmc_byte_cntr_get_data() drops read_lock before copy_to_user()?

Because tmc_open() uses nonseekable_open(), VFS does not serialize read()
on the same fd:

CPU0                              CPU1
tmc_read()
  tmc_byte_cntr_get_data()
    lock(read_lock)
    bufp =3D node0->sysfs_buf + pos
    unlock(read_lock)
  copy_to_user(data, bufp, ...)
                                  tmc_read()
                                    tmc_byte_cntr_get_data()
                                      lock(read_lock)
                                      actual =3D=3D 0
                                      node0->reading =3D false
                                      tmc_etr_switch_buf_node()
                                        /* ETR DMA writes node0 */
                                        <-- DMA races copy_to_user()
  tmc_etr_update_buf_node_pos()
    node1->pos +=3D actual            <-- corrupts node1->pos

CPU1 can recycle node0 back to active ETR DMA while CPU0 is still copying
from it, and CPU0's unlocked tmc_etr_update_buf_node_pos() can then advance
the newly switched node1's pos (or *ppos if no node has reading set).
Concurrent additions to the same node's pos can also overshoot
sysfs_buf->len, making tmc_etr_read_sysfs_buf() return a negative delta
that causes premature EOF or collides with -EINVAL in
tmc_etr_get_sysfs_trace().  In addition, tmc_etr_update_buf_node_pos()
walks drvdata->etr_buf_list and updates 64-bit nd->pos without read_lock or
drvdata->spinlock.

[ ... ]

> +		powered =3D pm_runtime_get_if_active(byte_cntr_data->ctcu_drvdata->dev=
);
> +
> +		/*
> +		 * reading was set before the sleeping allocations, so
> +		 * ctcu_platform_remove() may be waiting for the session to end.
> +		 * Complete the session with reading cleared in one critical
> +		 * section, so that a new session can't start in between.
> +		 */
> +		scoped_guard(raw_spinlock_irqsave, &byte_cntr_data->spin_lock) {
> +			/*
> +			 * The byte-cntr can't serve the trace, e.g. the buffer
> +			 * is of the reserved mode, and the generic read is used
> +			 * instead. Stop the byte-cntr now, otherwise
> +			 * ctcu_byte_cntr_stop() skips it if the path is
> +			 * disabled with the generic read still open.
> +			 */
> +			if (ret =3D=3D -EINVAL && byte_cntr_data->enable) {
> +				if (powered > 0)
> +					ctcu_cfg_byte_cntr_reg(byte_cntr_data->ctcu_drvdata,
> +							       0, byte_cntr_data->irq_ctrl_offset);
> +				byte_cntr_data->enable =3D false;
> +			}
> +			byte_cntr_data->reading =3D false;
> +			complete_all(&byte_cntr_data->session_done);
> +		}
> +
> +		if (powered > 0)
> +			pm_runtime_put(byte_cntr_data->ctcu_drvdata->dev);
> +		module_put(THIS_MODULE);
> +		return ret;

[Severity: Medium]
Can pm_runtime_put(byte_cntr_data->ctcu_drvdata->dev) trigger a
use-after-free and race runtime PM teardown after session_done is
completed?

CPU0                              CPU1
tmc_read_prepare_byte_cntr()      ctcu_platform_remove()
  pm_runtime_get_if_active(...)
  lock(spin_lock)
  reading =3D false
  complete_all(&session_done)
  unlock(spin_lock)
                                    wait_for_completion(&session_done)
                                    lock/unlock(spin_lock)
                                    pm_runtime_disable(...)
                                    /* devres frees ctcu_drvdata */
  pm_runtime_put(
    byte_cntr_data->ctcu_drvdata->dev)  <-- use-after-free

Calling pm_runtime_put() before the critical section that clears reading
and completes session_done avoids both the use-after-free and the late
pm_runtime_put() after pm_runtime_disable().

[ ... ]

> +	/*
> +	 * Drop the buf_node before the list is freed, as a reader which enters
> +	 * while reading is still set must not use the freed node.
> +	 */
> +	scoped_guard(raw_spinlock_irqsave, &byte_cntr_data->spin_lock)
> +		byte_cntr_data->buf_node =3D NULL;

[Severity: Low]
Does taking byte_cntr_data->spin_lock here (and in
tmc_read_prepare_byte_cntr()) actually protect byte_cntr_data->buf_node
against a reader?

tmc_byte_cntr_get_data() never acquires spin_lock and instead protects all
buf_node accesses with byte_cntr_data->read_lock.  VFS file refcounting and
the reading flag prevent a concurrent reader from entering during prepare
or unprepare, so either removing the spin_lock guard and updating the
comment or taking read_lock would match the actual locking model.

[ ... ]

> +	/*
> +	 * buffer_size can be written at any time, read it once. A small buffer
> +	 * would raise the interrupt too often, use the generic read then.
> +	 */
> +	size =3D READ_ONCE(etr_drvdata->size);
> +	if (size < BYTE_CNTR_MIN_BUF_SIZE)
> +		return;
> +
> +	/* A new trace starts with an empty etr_buf */
> +	atomic_set(&byte_cntr_data->irq_cnt, 0);
> +
> +	/*
> +	 * Configure the byte-cntr register to enable IRQ while the path is
> +	 * enabled, the CTCU is powered then. The configured size is 5% of the
> +	 * buffer_size.
> +	 */
> +	ctcu_cfg_byte_cntr_reg(byte_cntr_data->ctcu_drvdata, size / MAX_IRQ_CNT,
> +			       byte_cntr_data->irq_ctrl_offset);
> +	byte_cntr_data->enable =3D true;

[Severity: Medium]
Can a concurrent write to buffer_size cause CTCU_ETR*_IRQCTRL to be
programmed for a different size than the ETR sysfs_buf that gets allocated?

coresight_enable_path_from_to() enables the CTCU helper before the ETR
sink:

CPU0                              CPU1
ctcu_byte_cntr_start()
  size =3D READ_ONCE(etr_drvdata->size)  /* e.g. 1 MiB */
  program IRQCTRL for 1 MiB
  enable =3D true
                                  buffer_size_store()
                                    drvdata->size =3D 4 KiB
tmc_etr_get_sysfs_buffer()
  allocates 4 KiB sysfs_buf       <-- mismatches IRQCTRL

tmc_create_etr_buf_list() then adopts drvdata->sysfs_buf->size without
checking BYTE_CNTR_MIN_BUF_SIZE or the programmed threshold, so byte-cntr
can run on a 4 KiB buffer with a 1 MiB threshold and silently overwrite
trace data without triggering MAX_IRQ_CNT (or fire interrupts too often if
resized upward).  buffer_size_store() also performs a plain write to
drvdata->size without WRITE_ONCE().

[ ... ]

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

[Severity: Low]
Should plain assignments to shared state flags paired with lockless
READ_ONCE() callers use WRITE_ONCE() to avoid KCSAN data races?

byte_cntr_data->enable is read locklessly with READ_ONCE() in
tmc_byte_cntr_get_data() while written plainly in ctcu_byte_cntr_start(),
ctcu_byte_cntr_stop(), tmc_read_prepare_byte_cntr(), and
ctcu_platform_remove().  The same unpaired pattern occurs on
byte_cntr_data->irq_enabled, byte_cntr_data->reading, and
etr_drvdata->reading (and tmc_read_unprepare_byte_cntr() reads irq_enabled
and reading without spin_lock or READ_ONCE()).

> diff --git a/drivers/hwtracing/coresight/coresight-ctcu-core.c b/drivers/=
hwtracing/coresight/coresight-ctcu-core.c
> index d3aea32f822b0..3200f641c0001 100644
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
Does ctcu_program_register() write a byte-swapped threshold on big-endian
kernels?

CS_UNLOCK() and CS_LOCK() use little-endian writel_relaxed(), whereas
ctcu_writel() expands to native-endian __raw_writel().  Under
CONFIG_CPU_BIG_ENDIAN, this programs a byte-swapped value into
CTCU_ETR0_IRQCTRL and CTCU_ETR1_IRQCTRL; switching ctcu_writel() and
ctcu_readl() to writel_relaxed() and readl_relaxed() fixes the mismatch.

[ ... ]

> @@ -195,7 +301,12 @@ static int ctcu_probe(struct platform_device *pdev)
>  			for (i =3D 0; i < cfgs->num_etr_config; i++) {
>  				etr_cfg =3D &cfgs->etr_cfgs[i];
>  				drvdata->atid_offset[i] =3D etr_cfg->atid_offset;
> +				drvdata->byte_cntr_data[i].irq_ctrl_offset =3D
> +					etr_cfg->irq_ctrl_offset;
>  			}
> +			ret =3D ctcu_byte_cntr_init(dev, drvdata, cfgs->num_etr_config);
> +			if (ret)
> +				return ret;
>  		}
>  	}

[Severity: Low]
Should CTCU_ETR*_IRQCTRL be cleared to 0 during probe (before requesting
the IRQ) and on platform shutdown?

ctcu_probe() calls ctcu_byte_cntr_init() to unmask the IRQ without
resetting IRQCTRL, and ctcu_driver has no .shutdown callback.  If firmware
or a prior kernel (such as after kexec during active byte-cntr tracing)
leaves a non-zero threshold in IRQCTRL, subsequent non-byte-cntr sysfs or
perf ETR tracing will fire continuous spurious interrupts into
byte_cntr_handler().

[ ... ]

> +		/* Wake up the blocked reader, then wait for the session to end */
> +		wake_up_all(&byte_cntr_data->wq);
> +		wait_for_completion(&byte_cntr_data->session_done);
> +
> +		/*
> +		 * The ending session completes it with the lock held. Take the
> +		 * lock once more, to be sure that it has released the lock
> +		 * before byte_cntr_data is freed.
> +		 */
> +		raw_spin_lock_irqsave(&byte_cntr_data->spin_lock, flags);
> +		raw_spin_unlock_irqrestore(&byte_cntr_data->spin_lock, flags);
> +	}
> +
> +	/*
> +	 * No byte-cntr session is left and a new one can't start now. Stop the
> +	 * tmc driver from calling the byte-cntr ops before the CTCU device is
> +	 * unregistered and freed.
> +	 */
> +	ctcu_byte_cntr_put_ops(drvdata);

[Severity: Medium]
Can dynamic CTCU device removal race with in-flight byte-cntr ops callers
and cause a use-after-free or an unbounded hang?

tmc_etr_get_byte_cntr_ops() only pins ops->owner (a no-op when
CONFIG_CORESIGHT_CTCU=3Dy) and does not pin the CTCU device or drain
in-flight ops callers, while tmc_etr_get_ctcu_device() returns an
unrefcounted coresight_device without coresight_mutex:

CPU0                              CPU1
tmc_read_prepare_byte_cntr()      ctcu_platform_remove()
  ctcu_get_byte_cntr(...)
                                    enable =3D false; removing =3D true
                                    wait_for_completion(&session_done)
                                    ctcu_byte_cntr_put_ops(drvdata)
                                    ctcu_remove(pdev)
                                    /* devres frees ctcu_drvdata */
  lock(&byte_cntr_data->spin_lock)  <-- use-after-free

In addition, if CPU0 has already called reinit_completion(&session_done)
and sleeps in tmc_create_etr_buf_list() while ctcu_platform_remove() sets
removing =3D true and blocks on session_done, tmc_read_prepare_byte_cntr()
never re-checks removing before returning 0, leaving ctcu_platform_remove()
blocked until userspace closes the fd.

> diff --git a/drivers/hwtracing/coresight/coresight-ctcu.h b/drivers/hwtra=
cing/coresight/coresight-ctcu.h
> index e9594c38dd91c..93ba725237967 100644
> --- a/drivers/hwtracing/coresight/coresight-ctcu.h
> +++ b/drivers/hwtracing/coresight/coresight-ctcu.h

[ ... ]

> +struct ctcu_byte_cntr {
> +	bool			enable;
> +	bool			irq_enabled;
> +	bool			reading;
> +	bool			removing;
> +	int			irq;
> +	bool			irq_wake;
> +	atomic_t		irq_cnt;
> +	wait_queue_head_t	wq;
>  	raw_spinlock_t		spin_lock;
> -	u32			atid_offset[ETR_MAX_NUM];
> +	struct mutex		read_lock;
> +	struct completion	session_done;
> +	u32			irq_ctrl_offset;
> +	struct ctcu_drvdata	*ctcu_drvdata;
> +	struct etr_buf_node	*buf_node;
> +};
> +
> +struct ctcu_drvdata {
> +	void __iomem			*base;
> +	struct clk			*apb_clk;
> +	struct device			*dev;
> +	struct coresight_device		*csdev;
> +	struct ctcu_byte_cntr		byte_cntr_data[ETR_MAX_NUM];

[Severity: Low]
Does packing irq_cnt next to reader-hot fields in struct ctcu_byte_cntr
(embedded at offset 32 of struct ctcu_drvdata) cause cacheline false
sharing?

On 64-bit arm64 with 64-byte cachelines, byte_cntr_data[0].irq_cnt shares a
cacheline with byte_cntr_data[0].{enable, irq_enabled, reading}, and
byte_cntr_data[1].irq_cnt shares a cacheline with
byte_cntr_data[0].{ctcu_drvdata, buf_node}.  Every byte_cntr_handler()
atomic increment bounces those lines against CPUs executing
tmc_byte_cntr_get_data(); aligning struct ctcu_byte_cntr to
____cacheline_aligned_in_smp and separating irq_cnt avoids this.

> diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hw=
tracing/coresight/coresight-tmc-etr.c
> index 569616f22999c..a4b5f69992132 100644
> --- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
> +++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c

[ ... ]

> +static const struct tmc_sysfs_ops *tmc_etr_get_byte_cntr_ops(void)
> +{
> +	const struct tmc_sysfs_ops *ops;
> +
> +	guard(spinlock)(&byte_cntr_sysfs_ops_lock);
> +	ops =3D byte_cntr_sysfs_ops;
> +	if (ops && !try_module_get(ops->owner))
> +		ops =3D NULL;
> +
> +	return ops;
> +}

[ ... ]

> +	byte_cntr_ops =3D READ_ONCE(drvdata->reading) ? NULL :
> +			tmc_etr_get_byte_cntr_ops();
> +	if (byte_cntr_ops) {
> +		ret =3D byte_cntr_ops->get_trace_data(drvdata, pos, len, bufpp);
> +		tmc_etr_put_byte_cntr_ops(byte_cntr_ops);

[Severity: Medium]
Can the byte-cntr ops and CTCU port lookup be cached per open session
instead of re-acquiring byte_cntr_sysfs_ops_lock and walking CoreSight
connections on every read()?

tmc_read_prepare_byte_cntr() already pins THIS_MODULE for the whole open
session, yet every read() syscall takes the global byte_cntr_sysfs_ops_lock
spinlock, calls try_module_get()/module_put(), scans out_conns[] and
in_conns[], and locks read_lock.  Because ETR_MODE_ETR_SG caps each read to
PAGE_SIZE (4 KiB), this repeats 256 times per MiB (including while draining
the final buffer after tracing stops, since drvdata->reading stays false)
and contends across dual ETR readers.

> +		/*
> +		 * -EINVAL means byte-cntr has no active read session. 0 means
> +		 * byte-cntr has no more data because the sink has stopped, the
> +		 * last etr_buf is read by the generic read. Anything else is
> +		 * the result of the byte-cntr session.
> +		 */
> +		if (ret !=3D -EINVAL && ret !=3D 0)
> +			return ret;
> +	}
> +
> +	return tmc_etr_read_sysfs_buf(drvdata->sysfs_buf, pos, len, bufpp);
>  }

[Severity: Medium]
Does tmc_read() silently turn negative error codes returned by
tmc_byte_cntr_get_data() into 0 (EOF)?

tmc_etr_get_sysfs_trace() propagates -ERESTARTSYS, -EINTR, -ENOMEM, and
-ENODEV from tmc_byte_cntr_get_data(), but tmc_read() discards all negative
values:

drivers/hwtracing/coresight/coresight-tmc-core.c:tmc_read() {
	...
	actual =3D tmc_get_sysfs_trace(drvdata, *ppos, len, &bufp);
	if (actual <=3D 0)
		return 0;
	...
}

Any signal arriving during the 3-second wait_event_interruptible_timeout()
(including SA_RESTART signals) prevents syscall restart and makes userspace
see premature EOF and abort trace collection; -ENOMEM and -ENODEV are
likewise masked as clean EOF.  (Propagating actual < 0 in tmc_read() will
also require clamping pos >=3D len to 0 in tmc_etr_read_sysfs_buf() and
tmc_etb_get_sysfs_trace().)  In addition, when len =3D=3D 0 during an active
byte-cntr session, tmc_byte_cntr_get_data() returns 0, causing
tmc_etr_get_sysfs_trace() to fall through to tmc_etr_read_sysfs_buf() on
the live drvdata->sysfs_buf.

[ ... ]

> +	byte_cntr_ops =3D tmc_etr_get_byte_cntr_ops();
> +	if (byte_cntr_ops) {
> +		ret =3D byte_cntr_ops->read_prepare(drvdata);
> +		tmc_etr_put_byte_cntr_ops(byte_cntr_ops);
> +		/*
> +		 * -EINVAL and -ENODEV mean byte-cntr is not applicable to this
> +		 * read, use the generic read. Return anything else, including
> +		 * the errors of a byte-cntr session that failed to start.
> +		 */
> +		if (ret !=3D -EINVAL && ret !=3D -ENODEV)
> +			return ret;
> +
> +		ret =3D 0;
> +	}
> +
>  	raw_spin_lock_irqsave(&drvdata->spinlock, flags);

[Severity: Medium]
Can a TOCTOU race between byte_cntr_ops->read_prepare() and acquiring
drvdata->spinlock leave byte_cntr_data->enable stuck true and
CTCU_ETR*_IRQCTRL armed?

CPU0                              CPU1
tmc_read_prepare_etr()
  read_prepare() -> -EINVAL
    /* sink is CS_MODE_DISABLED */
                                  coresight_enable_sysfs()
                                    ctcu_byte_cntr_start()
                                      program IRQCTRL; enable =3D true
                                    tmc_enable_etr_sink_sysfs()
                                      mode =3D CS_MODE_SYSFS
  lock(drvdata->spinlock)
  __tmc_etr_disable_hw()
  drvdata->reading =3D true
  unlock(drvdata->spinlock)
                                  coresight_disable_sysfs()
                                    tmc_disable_etr_sink() -> -EBUSY
                                      /* stays CS_MODE_SYSFS */
                                    ctcu_byte_cntr_stop()
                                      /* skips due to CS_MODE_SYSFS */
                                      <-- enable & IRQCTRL stuck

Because coresight_disable_sink() ignores -EBUSY, the path is released and
CTCU is powered down with byte_cntr_data->enable stuck true (causing
irq_enabled_store() to return -EBUSY) and IRQCTRL still armed; closing the
generic read then re-enables ETR hardware.  The same stuck state happens if
a racing tmc_read_prepare_byte_cntr() fails tmc_create_etr_buf_list() with
-EBUSY, since its error path only stops byte-cntr when ret =3D=3D -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-enable-byt=
e-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com?part=3D7
