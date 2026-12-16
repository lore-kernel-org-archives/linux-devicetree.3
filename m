Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399675;
	b=K/OpsBKdo7LYrJbT4JuUo4VpMa+iTIXZ98wQ7KCxTxnmntEq/4do8FQ48NuSyKvsfsu2
	 fmskDvK/VyjTpz8n9y2bXcarTVn00jkoEIm0jbgyb8BqwZi0IkFr5hkRqvx+JKp30vkac
	 FC3BA5tjJqR24bfYbPwDeWbMqlK5GyrZjb4ZdmexsnDMayD4H14GygWn9PpJkeIuflJBn
	 tS5HWekpribxkClXxiLSz+tR3xKkAGEhQWx3MTysp6mC2B5Rivmt/DT4JjLVArJwQwxDz
	 gQBdvtXk6NS/93xacYY5ydmH66TEp/9FKnPa3zLSyjXC5MMrGT3U+1cUJkvvOcdeP5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399675;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=f9kZ92y35t2/HOvMdCEq3VCWw17F8yD4JKGxFzZ1Q/0=;
	b=RduW4fnsya+RQkgWO8rIPAtKVLLyyUvbUpjjGU1hGybW/GkWvUdeQU+TAUUOgjSb39pc
	 l/0hVCMxsPnwwpgSUoIrQKaYpfYEOe+X7zbuTPE+RbFwD3TKvwYLouDF/wa1XFPnpt68b
	 WWrc7ZQ7opGp304sRb1XWQdfgvdiPGPbKLlaMj8Czdsqf5Wnk5YorR4A9j5kQYQWqrgjt
	 XY91Ol6/w4xbRbA7N419pthWBU+Ev3IoLwKJWgvSK/dR/+iKBy0FH3VzJbHja0ZXRhgTR
	 iGqBNedXl02L/u2ONenaw7tHyG5ySrPirTqD668YjfKkdXqAASoIxpSTwkjodBTi/Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JN5S38aH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8474606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:41:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JN5S38aH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 901111F01562;
	Wed, 16 Dec 2026 05:41:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399674;
	bh=f9kZ92y35t2/HOvMdCEq3VCWw17F8yD4JKGxFzZ1Q/0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JN5S38aHy1uWm3MS6vuv8nbCxB9+7c9gBgaqNM6tb/n9rvsz2+3pQPT+hGuiJKTWM
	 KMc7tIiOzMZxhQpnBQsAHiioE/RCQqzaILomPdc4eBpxfzp1UdnOPvvPhA3v5f0CpQ
	 Hsk2ff/FyEI2l+Bue4USBhReYDNPKf/RN5R+TDWMgSb38mVKuo9TJvclnxxD24dpFj
	 NWdbM2WqBZddRdWIQIlMZqv4gwIzg3GvP4pi/kcVECplBh4/JYMTQC1GOCb8RRUtX4
	 4A37bMG/nvc/pejwqZfnABNfMlYnFVIAcF/iNaJNBtN08A/Cao4HDoCNjVS2JTps3J
	 ygd+RpvmfAHRg==
Message-ID: <sashiko-outbox-272191@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v26 7/8] coresight: ctcu: enable byte-cntr for TMC ETR
 devices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jie Gan" <jie.gan@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-enable-byte-cntr-for-ctcu-v26-7-56c63b2edb47@oss.qualcomm.com>
References: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
 <20261216-enable-byte-cntr-for-ctcu-v26-7-56c63b2edb47@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 05:41:14 +0000

Thank you for your contribution! Sashiko AI review found 14 potential
issues to consider:
- [Medium] coresight: ctcu: unlocked size read races buffer_size_store()
  and allows zero
- [Medium] coresight: ctcu: hardirq wake_up() storm and missing min
  buffer_size guard
- [Medium] coresight: tmc: full DMA sync under raw spinlock in
  tmc_etr_switch_buf_node()
- [Medium] coresight: tmc: tmc_read() converts negative byte-cntr errors
  into EOF
- [Medium] coresight: ctcu: UAF of unrefcounted CTCU device during
  ctcu_platform_remove()
- [Medium] coresight: ctcu: TOCTOU race in tmc_read_prepare_etr() leaves
  byte-cntr enabled
- [Medium] coresight: ctcu: premature read_lock release races with
  concurrent read()
- [Medium] coresight: tmc: per-read global lock and graph walks in
  byte-cntr reads
- [Medium] coresight: tmc: missing dma_sync_single_for_device() on ETR
  buffer reuse
- [Low] coresight: ctcu: unlocked enable/irq_enabled reads and buf_node
  lock mismatch
- [Low] coresight: ctcu: unbounded signed 32-bit atomic_t overflow of
  irq_cnt
- [Low] coresight: ctcu: mix of goto and scoped_guard() in
  tmc_read_prepare_byte_cntr()
- [Low] coresight: ctcu: IRQCTRL registers not cleared on probe or
  system shutdown
- [Low] coresight: ctcu: ctcu_program_register() writes MMIO with
  __raw_writel()
--

commit d7ec969d7b8e4a581b6367b6614950b884eac89b
Author: Jie Gan <jie.gan@oss.qualcomm.com>

coresight: ctcu: enable byte-cntr for TMC ETR devices

This commit adds CTCU byte-cntr support to stream trace data from TMC ETR
devices to userspace using double-buffered etr_buf switching driven by
CTCU threshold interrupts. It also exposes per-port irq_enabled sysfs
attributes on CTCU devices and hooks byte-cntr sysfs read operations into
the TMC ETR driver.

> diff --git a/drivers/hwtracing/coresight/coresight-ctcu-byte-cntr.c b/dri=
vers/hwtracing/coresight/coresight-ctcu-byte-cntr.c
> new file mode 100644
> index 0000000000000..270ec8e3393ef
> --- /dev/null
> +++ b/drivers/hwtracing/coresight/coresight-ctcu-byte-cntr.c

[ ... ]

> +static irqreturn_t byte_cntr_handler(int irq, void *data)
> +{
> +	struct ctcu_byte_cntr *byte_cntr_data =3D data;
> +
> +	/* The reader only waits for the etr_buf to be almost full */
> +	if (atomic_inc_return(&byte_cntr_data->irq_cnt) >=3D MAX_IRQ_CNT - 1)
> +		wake_up(&byte_cntr_data->wq);
> +
> +	return IRQ_HANDLED;
> +}

[Severity: Low]
Can byte_cntr_data->irq_cnt overflow signed 32-bit atomic_t if tracing
runs for a long time without a reader resetting it?

Because ctcu_byte_cntr_start() enables periodic interrupts as soon as the
path is enabled and tmc_read_unprepare_byte_cntr() leaves them running,
unbounded increments can wrap irq_cnt to INT_MIN. Once negative, the
signed >=3D checks in byte_cntr_handler() and tmc_byte_cntr_get_data()
evaluate false, delaying wakeups until the 3-second timeout and
suppressing the data overwrite warning. Capping irq_cnt at MAX_IRQ_CNT
would prevent wraparound.

[Severity: Medium]
Does calling wake_up() for every irq_cnt >=3D MAX_IRQ_CNT - 1 cause
unnecessary hardirq spinlock traffic when no reader is resetting irq_cnt?

wake_up() unconditionally acquires and releases wq->lock even when the
waitqueue is empty. Checking =3D=3D MAX_IRQ_CNT - 1 (or guarding with
wq_has_sleeper()) would avoid taking wq->lock on every subsequent
interrupt while tracing without an active or caught-up reader.

Separately, ctcu_byte_cntr_start() programs IRQCTRL with
(etr_drvdata->size / MAX_IRQ_CNT) / 8 without enforcing a minimum
threshold. For a valid PAGE_SIZE (4096-byte) buffer_size, this programs
IRQCTRL to 25 (a hardirq every 200 bytes), which can cause an interrupt
storm under active tracing.

[ ... ]

> +wait_buffer:
> +	if (!byte_cntr_data->buf_node) {
> +		ret =3D wait_event_interruptible_timeout(byte_cntr_data->wq,
> +				(atomic_read(irq_cnt) >=3D MAX_IRQ_CNT - 1) ||
> +				!byte_cntr_data->enable,
> +				BYTE_CNTR_TIMEOUT);
> +		if (ret < 0)
> +			return ret;
> +		/*
> +		 * The current etr_buf is almost full or timeout is triggered,
> +		 * so switch the buffer and mark the switched buffer as reading.
> +		 */
> +		if (byte_cntr_data->enable) {

[Severity: Low]
Are the plain reads of byte_cntr_data->enable here (and irq_enabled in
irq_enabled_show()) data races against locked writes under
byte_cntr_data->spin_lock?

ctcu_byte_cntr_stop() and ctcu_platform_remove() clear enable under
spin_lock, while tmc_byte_cntr_get_data() reads it without spin_lock or
READ_ONCE(). Likewise, irq_enabled_show() reads irq_enabled without
spin_lock or READ_ONCE() while irq_enabled_store() updates it under
spin_lock.

Also, tmc_read_prepare_byte_cntr() and tmc_read_unprepare_byte_cntr()
clear byte_cntr_data->buf_node under byte_cntr_data->spin_lock, but
tmc_byte_cntr_get_data() accesses buf_node only under
byte_cntr_data->read_lock, so spin_lock does not serialize buf_node
against readers.

[ ... ]

> +			byte_cntr_data->buf_node =3D
> +				tmc_etr_switch_buf_node(etr_drvdata);

[Severity: Medium]
Does calling tmc_etr_switch_buf_node() on every buffer switch hold
drvdata->spinlock (raw_spin_lock_irqsave) across full DMA cache
invalidation?

tmc_etr_switch_buf_node() calls __tmc_etr_disable_hw() under
raw_spin_lock_irqsave(&drvdata->spinlock) before restarting ETR capture on
the next buffer. On non-coherent platforms, __tmc_etr_disable_hw() runs
O(nr_pages) linear scans in tmc_pages_get_offset() and per-page
dma_sync_single_for_cpu() across the entire multi-MB buffer, causing
millisecond-scale IRQ-off latency spikes and trace capture blackouts on
every switch. Sampling RRP/RWP/STS under the spinlock and deferring the
DMA cache sync until after restarting the ETR and releasing the lock would
avoid this.

[Severity: Medium]
Is dma_sync_single_for_device() missing before handing a buffer back to
ETR DMA in tmc_etr_switch_buf_node()?

A freshly allocated flat buffer from dma_alloc_noncoherent() has dirty CPU
cache lines from zeroing in dma_direct_alloc_pages(), and a previously
read buffer has been synced for CPU via dma_sync_single_for_cpu() and may
have barrier packets written to it by tmc_etr_buf_insert_barrier_packet().
Restarting ETR DMA on picked_node without calling
dma_sync_single_for_device() can let dirty cache lines evict to DRAM and
silently corrupt captured trace data on non-coherent ARM64 systems.

[ ... ]

> +	/* Setup an available etr_buf_list for byte-cntr */
> +	ret =3D tmc_create_etr_buf_list(etr_drvdata, 2);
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
This isn't a bug, but tmc_read_prepare_byte_cntr() mixes scoped_guard()
with goto-based error handling (goto err_reading) for a single error site.
Handling the failure inline in the if (ret) branch would avoid mixing the
two styles.

[ ... ]

> +	/*
> +	 * Configure the byte-cntr register to enable IRQ while the path is
> +	 * enabled, the CTCU is powered then. The configured size is 5% of the
> +	 * buffer_size.
> +	 */
> +	ctcu_cfg_byte_cntr_reg(byte_cntr_data->ctcu_drvdata,
> +			       etr_drvdata->size / MAX_IRQ_CNT,
> +			       byte_cntr_data->irq_ctrl_offset);
> +	byte_cntr_data->enable =3D true;

[Severity: Medium]
Can etr_drvdata->size race with buffer_size_store() here or be 0 when
programming IRQCTRL?

coresight_enable_path_from_to() enables the CTCU helper before the ETR
sink allocates sysfs_buf, and buffer_size_store() updates drvdata->size
without locking and accepts 0. A concurrent buffer_size write can program
IRQCTRL for the wrong buffer size, and a size of 0 writes 0 to IRQCTRL
(disabling hardware interrupts) while still setting
byte_cntr_data->enable =3D true.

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
Does ctcu_program_register() write byte-swapped IRQCTRL values on
big-endian kernels?

ctcu_writel() expands to native-endian __raw_writel(), whereas CS_UNLOCK()
and CS_LOCK() (and other CoreSight drivers) use little-endian
writel_relaxed(). On CONFIG_CPU_BIG_ENDIAN, this writes a byte-swapped
threshold into IRQCTRL and breaks byte-cntr interrupts. Switching
ctcu_writel()/ctcu_readl() to writel_relaxed()/readl_relaxed() would fix
the mismatch.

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
Can stale non-zero IRQCTRL values from firmware or a kexec'd kernel cause
spurious byte-cntr interrupts after probe?

ctcu_probe() calls ctcu_byte_cntr_init() (which unmasks the IRQ via
devm_request_irq()) before drvdata->base and drvdata->spin_lock are
initialized and without clearing the IRQCTRL registers to 0. ctcu_driver
also lacks a .shutdown callback to clear IRQCTRL on kexec/reboot, so
subsequent non-byte-cntr tracing can trigger continuous interrupts into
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
Can ctcu_platform_remove() free csdev and drvdata while an in-flight
byte-cntr ops caller still holds an unrefcounted pointer to them?

tmc_etr_get_byte_cntr_ops() only pins ops->owner (a no-op when
CONFIG_CORESIGHT_CTCU=3Dy, and insufficient when one of multiple CTCU
devices is removed dynamically), and tmc_etr_get_ctcu_device() returns a
raw coresight_device pointer without holding coresight_mutex or taking
get_device():

CPU0                                  CPU1
tmc_read_prepare_byte_cntr()
  ctcu =3D tmc_etr_get_ctcu_device()
  byte_cntr_data =3D ctcu_get_byte_cntr()
                                      ctcu_platform_remove()
                                        wait_for_completion(&session_done)
                                          /* already complete */
                                        ctcu_byte_cntr_put_ops()
                                        ctcu_remove() -> frees csdev/pdata
                                        devres frees ctcu_drvdata
  raw_spin_lock(&byte_cntr_data->spin_lock)  <-- use-after-free

Because session_done starts out completed, wait_for_completion() returns
immediately if CPU0 has not reached reinit_completion() yet, leaving CPU0
to dereference freed ctcu and byte_cntr_data memory.

> diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hw=
tracing/coresight/coresight-tmc-etr.c
> index 73310a44eec8d..261470fa0640b 100644
> --- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
> +++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c

[ ... ]

> +	byte_cntr_ops =3D READ_ONCE(drvdata->reading) ? NULL :
> +			tmc_etr_get_byte_cntr_ops();
> +	if (byte_cntr_ops) {
> +		ret =3D byte_cntr_ops->get_trace_data(drvdata, pos, len, bufpp);
> +		tmc_etr_put_byte_cntr_ops(byte_cntr_ops);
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
Does every byte-cntr read() syscall pay a global spinlock, module
refcounting, and two CoreSight topology scans unnecessarily?

Because drvdata->reading stays false for the entire byte-cntr session
(including while draining the tail buffer after tracing stops), every
read() acquires the single global byte_cntr_sysfs_ops_lock, runs
try_module_get()/module_put() even though tmc_read_prepare_byte_cntr()
already pinned the module, and scans out_conns[] and in_conns[] in
tmc_etr_get_ctcu_device() and ctcu_get_byte_cntr(). In ETR_MODE_ETR_SG
mode, tmc_sg_table_get_data() caps each read to PAGE_SIZE, multiplying
this global lock contention across 256 calls per MB. Caching the resolved
session state on open() would remove this overhead from the read hot path.

[Severity: Medium]
Does tmc_read() silently convert all negative error codes returned here
into 0 (EOF)?

tmc_byte_cntr_get_data() returns -ERESTARTSYS, -EINTR, -ENOMEM, and
-ENODEV, and tmc_etr_get_sysfs_trace() propagates them, but tmc_read()
still has:

drivers/hwtracing/coresight/coresight-tmc-core.c:tmc_read() {
    ...
	actual =3D tmc_get_sysfs_trace(drvdata, *ppos, len, &bufp);
	if (actual <=3D 0)
		return 0;
    ...
}

Any signal arriving during the 3-second wait_event_interruptible_timeout()
is turned into clean EOF instead of restarting the syscall or returning
-EINTR, prematurely truncating live trace capture. Propagating actual < 0
from tmc_read() will also need clamping pos >=3D len to 0 in
tmc_etr_read_sysfs_buf() and tmc_etb_get_sysfs_trace().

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
Can concurrent read() calls on the same open /dev/tmc_etr* fd race across
the released read_lock and corrupt data or buffer positions?

tmc_open() uses nonseekable_open(), so VFS does not serialize concurrent
read() calls with f_pos_lock. tmc_byte_cntr_get_data() drops
byte_cntr_data->read_lock upon return, before tmc_read() runs
copy_to_user() and calls tmc_etr_update_buf_node_pos() completely
unlocked:

CPU0                                  CPU1
tmc_byte_cntr_get_data()
  lock(read_lock)
  bufp =3D node0 + pos
  unlock(read_lock)
tmc_read()
  copy_to_user(bufp, actual)
                                      tmc_byte_cntr_get_data()
                                        actual =3D=3D 0 on node0
                                        node0->reading =3D false
                                        tmc_etr_switch_buf_node()
                                          /* ETR DMA writes to node0 */
  ... copying from node0 ...  <-- DMA overwrite during copy_to_user()
  tmc_etr_update_buf_node_pos()  <-- updates wrong node or *ppos

Two concurrent readers on the same node can also both add to nd->pos so it
overshoots sysfs_buf->len, making tmc_etr_read_sysfs_buf() return a
negative byte delta that can collide with the -EINVAL fallback sentinel in
tmc_etr_get_sysfs_trace() and read the live unsynced DMA buffer.

[ ... ]

>  int tmc_read_prepare_etr(struct tmc_drvdata *drvdata)
>  {
>  	int ret =3D 0;
>  	unsigned long flags;
> +	const struct tmc_sysfs_ops *byte_cntr_ops;
> =20
>  	/* config types are set a boot time and never change */
>  	if (WARN_ON_ONCE(drvdata->config_type !=3D TMC_CONFIG_TYPE_ETR))
>  		return -EINVAL;
> =20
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
Can a TOCTOU race between byte_cntr_ops->read_prepare() returning -EINVAL
and acquiring drvdata->spinlock leave byte_cntr_data->enable stuck true
after the CTCU is clock-gated?

CPU0                                  CPU1
tmc_read_prepare_etr()
  tmc_read_prepare_byte_cntr()
    sink is CS_MODE_DISABLED -> -EINVAL
                                      coresight_enable_sysfs()
                                        ctcu_byte_cntr_start()
                                          IRQCTRL !=3D 0; enable =3D true
                                        tmc_enable_etr_sink_sysfs()
  lock(&drvdata->spinlock)
  drvdata->reading =3D true
  unlock(&drvdata->spinlock)
                                      coresight_disable_sysfs()
                                        tmc_disable_etr_sink() -> -EBUSY
                                        ctcu_byte_cntr_stop()
                                          sink is CS_MODE_SYSFS -> returns
                                        CTCU runtime PM suspends apb_clk

Because tmc_disable_etr_sink() returns -EBUSY when drvdata->reading is
true (and coresight_disable_sink() ignores -EBUSY), ctcu_byte_cntr_stop()
exits early without clearing IRQCTRL or byte_cntr_data->enable before the
CTCU clocks are gated. After that, irq_enabled_store() fails with -EBUSY
and a later open that hits -EINVAL in tmc_read_prepare_byte_cntr()
err_reading writes to IRQCTRL on the clock-gated CTCU.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-enable-byt=
e-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com?part=3D7
