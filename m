Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768997;
	b=YsBMcI0CVCfzypWkLxUfDExvI39DpwPg5/7KUlSDXTOtkEqcvM2NCrEt6+aMtAxCovUm
	 lPw+bs0hjSeaZOtL9ERMuZ0t5ZWKe1XtS/gOibYBp/giz6n31LKtCwArAFXwWQTfeZv9S
	 xFDBBoPUdouHjf7odi0U4/hiPUXMCK8OEMXwod3rXFzLM/wJXG1rOhy+yz8TV2NQek5q+
	 ymufUbfRhAVF/LaiW8A+agzF8OI3Pdy5sywkKVt9OFZYXqLPFd5qOwbi6C3CXdcMPqrgC
	 wCwxVR33SgZHp/WXKk4rubzN+k6M5vu+wP5XLLMPdtIRu7WQYySbbl0egHa0vpm8dgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768997;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0h9quufRMHr1PQNwaDeQhqMPK7+5hw3pQ2SSxpvBrzc=;
	b=DOJCzQ34B+01TSOsQFken/A0tURZqwMh/kwxFAMreFuiQnqU9pu7VhYxSlBR4z7hm0yS
	 ce/GL2ndmqVSxUrXfAwSPWDWT0169HeOJ6ChbQpALXrZW64QA12QANaiZJwqtLNhkoZ5I
	 VmHWIdEl4ew2Ac5DhI4ypOChPlMckAlVo5a2/roG7HI1acNNiqb/97C6V1lU1dSJiHt8C
	 J230EufnrSxgc0ePe/ql0gLlT8M910DYVbBZ5p4wPSOiyIMJFynyvmtGz1MfSWPv73evS
	 R6BeHxrg8MBUclqt5MgXYhkDB8fsz34y+2b2M4CQqY9Ua+wJ0HgbwtwupJGAjL5LzIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GfaLol1t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8AC0606A335
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 22:29:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GfaLol1t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 452D81F00936;
	Tue,  8 Dec 2026 22:29:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796768997;
	bh=0h9quufRMHr1PQNwaDeQhqMPK7+5hw3pQ2SSxpvBrzc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GfaLol1tvsUthXewW5cSwxgH6HGrXEXMu/gfYk7+J5fRlgyWBELHdnMAd1uZEz+qQ
	 4/RXbrS7lhBoxagcvp1Ww/m3a5AWB5Ov6v6lInG4SPRKukZ6ZG5aESzyLOx8l3dO7N
	 GE62k8f0uqu8ZsWHx8pPSH3mgEsefXhPA4P3VtomqWnBjw1N/h0gIe7qUE5uM/d14H
	 Q6wMyKbyVYi3Rk45CWx1Jz5t31gUSj0RmdBMYvBVInwOxwE14Ds5FeinMW4rwsSOFg
	 cf7CthDwdvrVICtVM67bQspCutdWlXRw6o7/lalS4ciXRvuLahyctU799eRLA1ec2f
	 v3xBUuwR3TkTw==
Message-ID: <sashiko-outbox-257621@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 18/27] media: mali-vpu: start decoder firmware
 through LSID scheduling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Charvi Mehta" <charvi.mehta@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261208175752.2626037-19-charvi.mehta@arm.com>
References: <20261208175752.2626037-1-charvi.mehta@arm.com>
 <20261208175752.2626037-19-charvi.mehta@arm.com>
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
Date: Tue, 08 Dec 2026 22:29:56 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] media: mali-vpu: RPC MEM_FREE and MEM_RESIZE free pages before
  MMU TLB flush
- [High] media: mali-vpu: mali_vpu_session_fw_bin_ready() unlocks after
  complete_all()
- [Medium] media: mali-vpu: wait_pending() in fw_init() is a no-op for
  JOB and PING
- [Medium] media: mali-vpu: mali_vpu_fw_write_msg() syncs in_wpos before
  payload
- [Medium] media: mali-vpu: duplicate MVE job queued in
  mali_vpu_session_fw_init()
- [Low] media: mali-vpu: data race on fw->pending_response_count in
  wait_pending()
--

commit ac9fd0cc79e713ba0aa7f0329de98ddd0a602886
Author: Charvi Mehta <charvi.mehta@arm.com>

media: mali-vpu: start decoder firmware through LSID scheduling

This commit wires up VB2 streaming callbacks and V4L2 streamon/streamoff
ioctls to activate LSID scheduling, start and stop decoder firmware, and
coordinate firmware response waits with session cleanup and IRQ handling.

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c b/dri=
vers/media/platform/arm/mali-vpu/mali-vpu-session.c
> index 20da0db556624..2289b777016da 100644
> --- a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c

[ ... ]

> +static int mali_vpu_session_fw_send_job(struct mali_vpu_session *sess, u=
16 frames)
> +{
> +	int ret;
> +
> +	ret =3D mali_vpu_fw_send_job(&sess->fw, sess->ncores, frames);
> +	if (ret)
> +		return ret;
> +
> +	mali_vpu_sched_send_irq(&sess->sched_sess, &sess->vpu_dev->sched);
> +	return 0;
> +}

[Severity: Medium]
Can mali_vpu_fw_write_msg() expose an updated host->in_wpos before its
payload reaches DRAM on non-coherent DMA platforms?

In struct mve_comm_area_host, in_wpos sits in cache line 0 ahead of
in_data.  mali_vpu_fw_write_msg() updates in_wpos and then cleans the
entire 4 KiB page in one dma_sync_single_for_device() call:

drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c:mali_vpu_fw_write_m=
sg() {
    ...
	dma_wmb();
	WRITE_ONCE(host->in_wpos, wpos);

	dma_sync_single_for_device(fw->dev, host_page->dma, sizeof(*host), DMA_TO_=
DEVICE);
    ...
}

Because cache maintenance cleans cache lines in ascending address order,
cache line 0 can reach DRAM before higher in_data cache lines.  Once LSID
execution is active, running firmware can observe the new in_wpos and read
stale command data.  Syncing the written in_data region before updating
and syncing host->in_wpos would preserve producer-consumer ordering.

[ ... ]

> +static int mali_vpu_session_wait_pending(struct mali_vpu_session *sess)
> +{
> +	long timeout;
> +
> +	lockdep_assert_held(&sess->lock);
> +
> +	while (sess->fw_bin_state =3D=3D MALI_VPU_SESSION_FW_BIN_READY &&
> +	       sess->fw.pending_response_count) {
> +		/*
> +		 * Let IRQ work process responses and update pending_response_count.
> +		 * Queue callers retain vq_lock while waiting.
> +		 */
> +		mutex_unlock(&sess->lock);
> +
> +		timeout =3D wait_event_timeout(sess->fw_waitq,
> +					     READ_ONCE(sess->fw_bin_state) !=3D
> +					     MALI_VPU_SESSION_FW_BIN_READY ||
> +					     !READ_ONCE(sess->fw.pending_response_count),
> +					     msecs_to_jiffies(mali_vpu_fw_response_timeout_ms));
> +
> +		mutex_lock(&sess->lock);
> +
> +		if (!timeout && sess->fw.pending_response_count)
> +			return -ETIMEDOUT;
> +	}
> +
> +	return 0;
> +}

[Severity: Low]
Is there a data race on sess->fw.pending_response_count here?

mali_vpu_session_wait_pending() drops sess->lock and reads
pending_response_count via READ_ONCE(), while mali_vpu_session_irq()
concurrently calls mali_vpu_fw_parse_msg() which performs a plain
fw->pending_response_count-- (and mali_vpu_fw_send_state_change() does
fw->pending_response_count++).  This triggers KCSAN reports during
streamoff or session cleanup.  Updating pending_response_count with
WRITE_ONCE() or using atomic_t would avoid the race.

> +
> +static int mali_vpu_session_fw_init(struct mali_vpu_session *sess)
> +{
> +	int ret;
> +
> +	lockdep_assert_held(&sess->vq_lock);
> +	lockdep_assert_held(&sess->lock);
> +
> +	if (sess->fw_requested_state !=3D sess->fw_state) {
> +		if (sess->fw_requested_state !=3D MALI_VPU_FW_STATE_RUNNING)
> +			return -EBUSY;
> +
> +		return mali_vpu_session_sched_activate(sess);
> +	}
> +
> +	if (sess->fw_state =3D=3D MALI_VPU_FW_STATE_RUNNING)
> +		return 0;
> +
> +	ret =3D mali_vpu_session_fw_send_job(sess, 0);
> +	if (ret)
> +		return ret;
> +
> +	/* Map the LSID so the stopped firmware can process queued requests. */
> +	ret =3D mali_vpu_session_sched_activate(sess);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Does mali_vpu_session_fw_init() queue a duplicate MVE_REQUEST_CODE_JOB on
streamoff-to-streamon restarts?

mali_vpu_session_streamoff() stops the firmware and transitions fw_state
to MALI_VPU_FW_STATE_STOPPED while leaving sess->sched_sess.lsid mapped
with its infinite job active.  On the next VIDIOC_STREAMON (such as a
V4L2 seek), mali_vpu_session_fw_init() unconditionally sends another
MVE_REQUEST_CODE_JOB with frames =3D 0, while mali_vpu_session_sched_activa=
te()
returns 0 early without submitting a matching hardware JOBQUEUE entry.
This violates the mve_request_job protocol contract and risks firmware
job-queue exhaustion or a fatal firmware error.  Sending the job only when
!sess->sched_sess.lsid would keep firmware and hardware scheduler requests
paired.

> +
> +	ret =3D mali_vpu_session_fw_send_ping(sess);
> +	if (ret)
> +		return ret;
> +
> +	/* Wait for pending firmware responses before requesting RUNNING. */
> +	ret =3D mali_vpu_session_wait_pending(sess);
> +	if (ret)
> +		return ret;
> +
> +	/* File close can withdraw streaming while we wait with vq_lock held. */
> +	if (!mali_vpu_session_can_stream(sess))
> +		return 0;
> +
> +	return mali_vpu_session_fw_send_state(sess, MALI_VPU_FW_STATE_RUNNING);
> +}

[Severity: Medium]
Can mali_vpu_session_wait_pending() actually wait for the job or ping
responses here?

mali_vpu_session_fw_init() returns early when fw_requested_state !=3D
fw_state, so no state change is in flight.  Neither mali_vpu_fw_send_job()
nor mali_vpu_fw_send_ping() increments fw->pending_response_count, so
pending_response_count is guaranteed to be 0 here.

As a result, mali_vpu_session_wait_pending() returns 0 immediately without
waiting for firmware replies before sending MALI_VPU_FW_STATE_RUNNING,
leaving unresponsive firmware undetected during streamon and making the
!mali_vpu_session_can_stream() re-check dead code.

[ ... ]

> @@ -313,8 +565,27 @@ static void mali_vpu_session_fw_bin_ready(struct mal=
i_vpu_fw_bin *vpu_fw_bin,
> =20
>  	sess->fw_bin_state =3D MALI_VPU_SESSION_FW_BIN_READY;
> =20
> +	/*
> +	 * A synchronous callback leaves startup to session preparation.
> +	 * A delayed callback completes startup itself.
> +	 */
> +	if (!same_thread && mali_vpu_session_can_stream(sess)) {
> +		ret =3D mali_vpu_session_fw_init(sess);
> +		if (ret) {
> +			dev_err(sess->vpu_dev->dev,
> +				"failed to start streaming: %d\n", ret);
> +			sess->fw_bin_state =3D MALI_VPU_SESSION_FW_BIN_UNINITIALIZED;
> +			goto err_fw_cleanup;
> +		}
> +	}
> +
>  	goto out_complete;
> =20
> +err_fw_cleanup:
> +	mali_vpu_fw_cleanup(&sess->fw);
> +	sess->fw_state =3D MALI_VPU_FW_STATE_STOPPED;
> +	sess->fw_requested_state =3D MALI_VPU_FW_STATE_STOPPED;
> +
>  err_cache_put:
>  	mali_vpu_fw_cache_put(vpu_fw_bin);

[Severity: High]
Can calling complete_all(&sess->fw_load_done) before unlocking
sess->vq_lock cause a use-after-free on struct mali_vpu_session?

At out_complete, mali_vpu_session_fw_bin_ready() signals fw_load_done
while still holding sess->lock and sess->vq_lock:

drivers/media/platform/arm/mali-vpu/mali-vpu-session.c:mali_vpu_session_fw_=
bin_ready() {
    ...
out_complete:
	complete_all(&sess->fw_load_done);

	if (!same_thread) {
		mutex_unlock(&sess->lock);
		mutex_unlock(&sess->vq_lock);
	}
}

When close() races with an asynchronous firmware-load completion,
__mutex_unlock_slowpath() clears lock->owner before taking lock->wait_lock,
so cleanup can acquire, release, destroy, and free sess->vq_lock before
the callback's unlock finishes:

CPU0                                 CPU1
mali_vpu_session_fw_bin_ready()
  complete_all(&sess->fw_load_done)
                                     mali_vpu_release()
                                       mali_vpu_session_cleanup()
                                         wait_for_completion_timeout()
  mutex_unlock(&sess->lock)
  mutex_unlock(&sess->vq_lock)
                                         mutex_lock(&sess->vq_lock)
                                           sets MUTEX_FLAG_WAITERS
    __mutex_unlock_slowpath()
      clears lock->owner
                                           acquires sess->vq_lock
                                         mutex_unlock(&sess->vq_lock)
                                         mutex_destroy(&sess->vq_lock)
                                       kfree(sess)
      raw_spin_lock(&lock->wait_lock)  <-- use-after-free

Unlocking sess->lock and sess->vq_lock before calling
complete_all(&sess->fw_load_done), and waiting on fw_load_done in
mali_vpu_session_cleanup() whenever an async load was started and
!completion_done(&sess->fw_load_done), would prevent sess from being freed
while the callback still holds its mutexes.

[ ... ]

> @@ -411,5 +682,7 @@ void mali_vpu_session_irq(struct mali_vpu_session *se=
ss)
>  	} while (ret >=3D 0);
> =20
>  unlock_mutex:
> +	wake_up(&sess->fw_waitq);
> +
>  	mutex_unlock(&sess->lock);
>  }

[Severity: High]
Do MVE_RPC_FUNCTION_MEM_FREE and MVE_RPC_FUNCTION_MEM_RESIZE free backing
pages before the VPU MMU TLB is flushed?

mali_vpu_session_irq() flushes the MMU only after mali_vpu_fw_handle_rpc()
returns:

drivers/media/platform/arm/mali-vpu/mali-vpu-session.c:mali_vpu_session_irq=
() {
    ...
	ret =3D mali_vpu_fw_handle_rpc(&sess->fw, &flush_mmu);
	if (ret) {
		if (flush_mmu)
			mali_vpu_sched_flush_mmu(&sess->sched_sess, &sess->vpu_dev->sched);
    ...
}

Inside mali_vpu_fw_handle_rpc(), mali_vpu_rpc_mem_free() and
mali_vpu_rpc_mem_resize() shrink unmap PTEs and immediately call
mali_vpu_mmu_free_page() (dma_unmap_page() and __free_page()), and
mali_vpu_fw_handle_rpc() also publishes MVE_RPC_STATE_RETURN to DMA memory
before returning.

This creates a DMA use-after-free window where active VPU hardware using
stale TLB entries can access physical pages already returned to the page
allocator, and lets firmware polling rpc_area->state observe a MEM_RESIZE
growth response before the TLB is invalidated.  Flushing the VPU MMU TLB
after updating PTEs and before freeing backing pages or publishing
MVE_RPC_STATE_RETURN would close both windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208175752.2626=
037-1-charvi.mehta@arm.com?part=3D18
