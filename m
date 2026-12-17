Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503042;
	b=0DuP9A0qIsrD7RVl5z2nO/3iXrsVoPkk5zEhRJoJwZM8pR8Ivu8fuYlcsYs8ooVaRnVi
	 yNRODGDPYSqO5SEKmOWfV+TRSRcLwNyH1XUlJbxhXqa7ydycD02C7jNwwnVTI/rrlExU5
	 Pqr6STjHmOLqTBe2RXR3XsiZeYot/wTHhfxZ6ZmYBpd83+q2hPEknleVfgxcU5oMSebCx
	 1zVRRmnjklHwPjBeLWZ8cbeFZPBNarqQyp+hVCfpyXS9t/ghHNK0TsEB1Zfrv1/oByzoX
	 iKNQKxLrEdeqinQr3W4pOn/4zZ8NCpHhPd7JmqxGw3MxV9wHQpdAmqbEg1EIGEPh+2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503042;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9lA6Ezep/luQGfIKthMlcPnEgjl/axuoUaBlX3FTWro=;
	b=OUhc7CqUo3gUhRmX3S9cnENVH0hd7JZQ2EZs87HGZnh4Ipc1qK/DxVnTe8LIDafUgoyS
	 ziCyB0DxkEYpVrukCjBq3tPsqaw8ah8rNaR69mWXLrY+BIxImA2d1WtFTMh1up7b9zRYA
	 tLLT3rGQhFf49Gno/3OyZukSfvChzL+x90Hu/VozhRTnj18cZZre5EnnnsPw6Ia9NUw6/
	 TKQW9y9mWnTLnowRj8pmwjiRgTMUu/CSmuxNrzoD+S1mBzJF01D0e9VVQmw9qv1NW50Vp
	 Kv/UNCMbmuLps8FI3yveQ0Pf2MHiw0rNxkpmCog9xCDcbdQ5wt/A5+KY09FXVsFJ81w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJ6pXm5+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDBDC606A33F
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJ6pXm5+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FB4B1F00936;
	Thu, 17 Dec 2026 10:24:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797503042;
	bh=9lA6Ezep/luQGfIKthMlcPnEgjl/axuoUaBlX3FTWro=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RJ6pXm5+/K+DJ0xsRliItxiFcA6Rr2RiQpW5KCqqNhyXTMVIhH7U26/CxGJUuYrXv
	 b+8CXJUalmBp7EJFyVpxbFEC66Z1o2f8X0quhX7lFGinNWKH4muF0VJz5p+AQ4ukC2
	 YBxzamkVUSM0YES4TMfdV9oyehZ3GNY8HSr483YQchBDQZAzkNO0op+5XIUyZCWGwa
	 2MUKM8qnM9NS0oS882L1vuTT9xZRF9jYfui8zYqMZUI8bsLv//Bm836XxxkDWN4MfY
	 ThRc6FW8B/bvM6P20py0D4FWQhOsbwmjo0mfFl3XcyPpni3wllaRf57KcLBy2yA7aT
	 j/qkiOPs4Y8Dw==
Message-ID: <sashiko-outbox-275033@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v27 3/8] coresight: tmc: add a function to switch the
 ETR to a free etr_buf
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jie Gan" <jie.gan@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-enable-byte-cntr-for-ctcu-v27-3-a74e60dc9011@oss.qualcomm.com>
References: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
 <20261217-enable-byte-cntr-for-ctcu-v27-3-a74e60dc9011@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 10:24:01 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] coresight: tmc: full-buffer DMA sync held under raw spinlock
  on switch
- [Medium] coresight: tmc: missing dma_sync_single_for_device() on ETR
  buffer switch
- [Medium] coresight: tmc: ETR left disabled in CS_MODE_SYSFS on switch
  restart failure
- [Medium] coresight: tmc_etr_get_sysfs_buffer() returns unpinned
  etr_buf pointer
- [Medium] coresight: tmc_etr_switch_buf_node() lacks runtime-PM check
  before MMIO
- [Low] coresight: tmc: undocumented locking contract for
  tmc_etr_switch_buf_node()
--

commit ec3bf55a4f5669dbdba0286ac9146ebfad4a736e
Author: Jie Gan <jie.gan@oss.qualcomm.com>

coresight: tmc: add a function to switch the ETR to a free etr_buf

This commit adds tmc_etr_switch_buf_node() to stop the ETR, switch
drvdata->sysfs_buf and drvdata->etr_buf to a free node in etr_buf_list,
and restart the ETR under drvdata->spinlock.  It also updates
tmc_etr_get_sysfs_buffer() to snapshot drvdata->sysfs_buf before
releasing the lock.

> diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hw=
tracing/coresight/coresight-tmc-etr.c
> index c32cec14477d7..12384109fbdab 100644
> --- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
> +++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
> @@ -1224,6 +1224,76 @@ static void __tmc_etr_disable_hw(struct tmc_drvdat=
a *drvdata)
> =20
>  }
> =20
> +/**
> + * tmc_etr_switch_buf_node - switch the ETR to a free buffer of the etr_=
buf_list.
> + * @drvdata:	drvdata of the TMC device.
> + *
> + * Stop the ETR, hand over the current buffer for reading, switch to a f=
ree
> + * buffer and restart the ETR. All of this is done with @drvdata->spinlo=
ck held,
> + * so it can't race with the sink disable path.
> + *
> + * Return: the node of the switched out buffer, or NULL if the sink isn'=
t in
> + * sysfs mode or has been shut down, there is no free buffer, or the ETR=
 fails
> + * to restart. The ETR is left untouched in the first two cases. If the =
ETR
> + * fails to restart, the switched out buffer is kept as the current one.
> + */

[Severity: Low]
Could the kernel-doc here include an explicit Locking section like
tmc_create_etr_buf_list() and tmc_clean_etr_buf_list()?

Saying "All of this is done with @drvdata->spinlock held" can be misread
as a caller precondition, even though tmc_etr_switch_buf_node() acquires
drvdata->spinlock internally and would self-deadlock if called with it
held.  It would also help to document here and on struct etr_buf_node
that callers must clear curr_node->reading once done reading and
externally serialize tmc_etr_switch_buf_node(), reading clears, and
tmc_clean_etr_buf_list(), which frees all nodes without checking
nd->reading.

> +struct etr_buf_node *tmc_etr_switch_buf_node(struct tmc_drvdata *drvdata)
> +{
> +	struct etr_buf_node *nd, *curr_node =3D NULL, *picked_node =3D NULL;
> +	unsigned long flags;
> +
> +	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
> +	/*
> +	 * tmc_shutdown() stops the ETR and resets drvdata->etr_buf with the mo=
de
> +	 * left as sysfs, don't sync or restart it then.
> +	 */
> +	if (coresight_get_mode(drvdata->csdev) !=3D CS_MODE_SYSFS ||
> +	    drvdata->etr_buf !=3D drvdata->sysfs_buf)
> +		goto out;

[Severity: Medium]
Can tmc_etr_switch_buf_node() access ETR MMIO registers after the parent
device has runtime-suspended?

tmc_enable_etr_sink_sysfs() does not re-check drvdata->reading after
tmc_etr_get_sysfs_buffer() drops drvdata->spinlock, so a concurrent
generic /dev/tmc_etr* open can race in and leave the sink in
CS_MODE_SYSFS after path teardown drops runtime PM:

CPU0                                  CPU1
coresight_enable_sysfs()
  tmc_etr_get_sysfs_buffer()
    /* unlocks drvdata->spinlock */
                                      tmc_open() -> tmc_read_prepare_etr()
                                        drvdata->reading =3D true
  tmc_enable_etr_sink_sysfs()
    coresight_set_mode(..., CS_MODE_SYSFS)
coresight_disable_sysfs()
  tmc_disable_etr_sink() -> -EBUSY
  coresight_release_path_locked()
    pm_runtime_put(parent)
                                      tmc_release()
                                        drvdata->reading =3D false
/* parent runtime-suspends */
                                      tmc_etr_switch_buf_node()
                                        __tmc_etr_disable_hw() <-- MMIO

With the ETR clocks gated or power domain off, the MMIO accesses in
__tmc_etr_disable_hw() and __tmc_etr_enable_hw() can trigger an external
abort or bus hang.  Acquiring pm_runtime_get_if_active() on
drvdata->csdev->dev.parent before taking drvdata->spinlock would guard
against this.

[ ... ]

> +	__tmc_etr_disable_hw(drvdata);

[Severity: Medium]
Does calling __tmc_etr_disable_hw() here hold drvdata->spinlock with
hard IRQs disabled across a full-buffer DMA cache sync?

__tmc_etr_disable_hw() invokes tmc_etr_sync_sysfs_buf() ->
etr_buf->ops->sync() while drvdata->spinlock (a raw_spinlock_t) is held
and before __tmc_etr_enable_hw() restarts capture.  On non-coherent
platforms, tmc_etr_sync_flat_buf() and tmc_etr_sync_sg_buf() invalidate
the entire multi-megabyte buffer (with two O(nr_pages) scans in SG mode),
stalling hard IRQs and keeping the ETR disabled for hundreds of
microseconds to milliseconds on every periodic buffer switch.

Deferring etr_buf->ops->sync() and barrier-packet insertion on the
detached curr_node->sysfs_buf until after __tmc_etr_enable_hw() and
raw_spin_unlock_irqrestore() would avoid both the IRQ-off latency spike
and the extended trace blackout.

> +	/* The switched out buffer is free again once it has been read */
> +	curr_node->free =3D true;
> +	curr_node->pos =3D 0;
> +	curr_node->reading =3D true;
> +	picked_node->free =3D false;
> +	drvdata->sysfs_buf =3D picked_node->sysfs_buf;
> +	drvdata->etr_buf =3D picked_node->sysfs_buf;

[Severity: Medium]
Does picked_node->sysfs_buf need a dma_sync_single_for_device() before
__tmc_etr_enable_hw() starts ETR DMA into it?

Non-coherent flat buffers are CPU-zeroed on allocation via
dma_alloc_noncoherent() without syncing for device, and both flat and
ETR-SG buffers are synced for CPU and written with 16-byte barrier
packets in tmc_etr_sync_sysfs_buf() on overflow.  On non-coherent ARM64
platforms, arch_sync_dma_for_cpu() only invalidates cache lines while
arch_sync_dma_for_device() cleans them, so dirty CPU cache lines in
picked_node->sysfs_buf can evict to DRAM over active ETR DMA writes and
silently corrupt trace data.

> +	if (__tmc_etr_enable_hw(drvdata)) {
> +		dev_err(&drvdata->csdev->dev, "Failed to restart the ETR\n");
> +		/*
> +		 * The ETR is not programmed with the picked buffer, and it may
> +		 * retain the pointers of the switched out one. Keep using the
> +		 * switched out buffer, so a later sync matches the hardware.
> +		 */
> +		picked_node->free =3D true;
> +		curr_node->free =3D false;
> +		curr_node->reading =3D false;
> +		drvdata->sysfs_buf =3D curr_node->sysfs_buf;
> +		drvdata->etr_buf =3D curr_node->sysfs_buf;
> +		curr_node =3D NULL;
> +	}

[Severity: Medium]
If __tmc_etr_enable_hw() fails, doesn't this rollback leave the ETR
hardware disabled while software still considers it active in
CS_MODE_SYSFS?

__tmc_etr_disable_hw() has already synced curr_node->sysfs_buf and
cleared TMC_CTL, so when tmc_wait_for_tmcready() times out in
__tmc_etr_enable_hw(), tracing silently stalls and later
tmc_enable_etr_sink_sysfs() calls take the CS_MODE_SYSFS fast path
without re-enabling hardware.  Subsequent disable, shutdown, or switch
calls will also run __tmc_etr_disable_hw() again on an already-disabled
TMC, flushing and re-syncing after TMC_CTL was already cleared.

[ ... ]

> @@ -1286,12 +1356,14 @@ static struct etr_buf *tmc_etr_get_sysfs_buffer(s=
truct coresight_device *csdev)
>  	}
> =20
>  out:
> +	/* byte-cntr switches drvdata->sysfs_buf with the lock held */
> +	sysfs_buf =3D drvdata->sysfs_buf;
>  	raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
> =20
>  	/* Free memory outside the spinlock if need be */
>  	if (free_buf)
>  		tmc_etr_free_sysfs_buf(free_buf);
> -	return ret ? ERR_PTR(ret) : drvdata->sysfs_buf;
> +	return ret ? ERR_PTR(ret) : sysfs_buf;
>  }

[Severity: Medium]
Can tmc_etr_get_sysfs_buffer() return an unpinned etr_buf pointer that is
freed before the caller dereferences it?

Now that tmc_etr_switch_buf_node() replaces drvdata->sysfs_buf while the
ETR remains in CS_MODE_SYSFS, tmc_clean_etr_buf_list() frees any
switched-out buffer that no longer matches drvdata->sysfs_buf.  If
catu_enable_hw() calls tmc_etr_get_buffer() -> tmc_etr_get_sysfs_buffer()
(for instance when coresight-catu is loaded while ETR is active and a
second source is enabled), a concurrent byte-cntr switch and close can
free the returned buffer before catu_enable_hw() reads etr_buf->mode:

CPU0                                  CPU1
catu_enable_hw()
  tmc_etr_get_sysfs_buffer()
    sysfs_buf =3D buf0
    /* unlocks drvdata->spinlock */
                                      tmc_etr_switch_buf_node()
                                        drvdata->sysfs_buf =3D buf1
                                      tmc_release()
                                        tmc_clean_etr_buf_list()
                                          tmc_free_etr_buf(buf0)
  if (etr_buf->mode =3D=3D ETR_MODE_CATU) <-- use-after-free

Taking a reference on etr_buf->refcount before dropping
drvdata->spinlock (and releasing it once the caller is done) would keep
the buffer alive across the dereference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-enable-byt=
e-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com?part=3D3
