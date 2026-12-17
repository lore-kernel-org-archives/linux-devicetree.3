Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538298;
	b=AOFKtIhozjiOi5kfqr0SeiE6byRi8vhj1QjiNgNYzUA8kEkRFVEKUf53CAvIy31RpWmz
	 xNPo8MdQqEFHW2gEqO1ix7NbkZG5LINR+yIEKK/lyIjRlKS31z5hnjVpm5gJv4xv7JK/V
	 oVoWYR95/3+4LvF3VAv49/qSIL/iZDfZeu3gFi6ee9wKW3qsCfsaS2PWrmzBTsSMnATV+
	 X2NzzCPRDdR4jmQFR0gCAs555vRVCyz0al+e3nSshl//0J9H9OXB/9jJhAGgSW5D3QcaM
	 E53Ul29NdLbW6w5aNCWK2euHfnGcBFz84tJsfjNf/8UG2nYj6/voRt75d9mfSD1FQFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538298;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=syNB+lk6qYG8lqKtXek/ATDpNlX+4iYARSxsgYh8xkM=;
	b=3pdE3YSP81f8JGnDRqRsELZftXxabj3ipiCVIc16HmJJsDVPa+jlmsC5gC6MO9Hh/SsJ
	 Hl+cEJ4jQdiCv5dx4YNgJlNj8Uuv0IXpbpane0vR3m9YH0hB/+EVVsrGSOkngxoccAzgU
	 YoktMWtrOUk+2xn09Zyu13xu6w7mE2SWj2Q27tNiSndC7JF/BO61YieZLR02YyctTgJah
	 A8WGDrZt+xTiiyKcqyDiWTtmZ77/XJ5UrjQ0+kHNhoB3V9Q5VYBJARuqNWnAJZy0Ql+8b
	 G+QmdFIotAn197dAgWMYL6DhVASGoVKsXuPe/L6iY3eSCgcW7CLraMvodA955I/TJQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ElLhUgr0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D9B3606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 20:11:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ElLhUgr0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DAEF1F000D9;
	Thu, 17 Dec 2026 20:11:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538297;
	bh=syNB+lk6qYG8lqKtXek/ATDpNlX+4iYARSxsgYh8xkM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ElLhUgr0192CaPzeXi1f/jbySQpoHZJgNsUTmHKEFXoZt6S8r0czs5r4pktFx6rJz
	 P63VXiR5PoJMKh2xo+jWyjLWcdS6EHOxfNoQc1pdS9FqGPizZwnlH05SdoB70fWfmF
	 Ij+MfQf/V1TpQIHf1G57gt3WzLdIUvLd+15c+f+Cygula88pIoudfUxZMbL6ypz/WN
	 jpbBkqTpfMHmFTEISqxoiTvU7BnoTqnHO2oN+sET2ssfoIDHYO/LIik1gdrP/q4kvg
	 diztEymQiK7+HvfZBZAA44kvYd7v72uJXJGLItfAnMsCHxTZBH8vXDpDk7u7kFoWqz
	 MhujxuiEEFHvA==
Message-ID: <sashiko-outbox-276144@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 30/36] media: qcom: av1e: Detect a hung firmware
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dipayaan Roy" <dipayaan.roy@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261217184700.2460913-31-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-31-dipayaan.roy@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 20:11:37 +0000

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [Medium] media: qcom: av1e: av1e_core_fatal() lacks atomic boot_id
  validation
- [Medium] media: qcom: av1e: stale av1e_core_hang_work() causes
  spurious core reset
- [Medium] media: qcom: av1e: delayed av1e_session_error_all() fails
  rebooted sessions
- [Medium] media: qcom: av1e: stale boot can fail new core in
  submit/wait_fence
- [Medium] media: qcom: av1e: stuck vb2 queue error after fatal error in
  start
- [Medium] media: qcom: av1e: core UAF via reset_work queued after core
  deinit
- [Medium] media: qcom: av1e: drain_work re-armed after cancel in
  session stop
- [Medium] media: qcom: av1e: drain_work left armed across drain
  done/error
- [Medium] media: qcom: av1e: missing cancel_work_sync() in
  av1e_stop_streaming()
- [Medium] media: qcom: av1e: unvalidated fence ID in
  av1e_session_process_fence()
- [Low] media: qcom: av1e: unclosed start fence on close-fence write
  failure
- [Low] media: qcom: av1e: stale drain_work callback causes spurious
  timeout
--

commit 358dec58f4f8414046b4ca3d2529ba69091b9b2f
Author: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>

media: qcom: av1e: Detect a hung firmware

This commit adds delayed-work hang and drain watchdogs to the Qualcomm AV1E
encoder driver and wires fence, OPEN, CLOSE, and sync-buffer failures into
av1e_core_fatal() so they trigger a core reset.

> diff --git a/drivers/media/platform/qcom/av1e/av1e_core.c b/drivers/media=
/platform/qcom/av1e/av1e_core.c
> index 809d914dc18e3..fa590150d75b3 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_core.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_core.c

[ ... ]

> @@ -235,9 +237,58 @@ static void av1e_core_reset_work(struct work_struct =
*work)
>  	av1e_core_reset_failed(container_of(work, struct av1e_core, reset_work)=
);
>  }
> =20
> +static bool av1e_core_fw_idle(struct av1e_core *core)
> +{
> +	return READ_ONCE(core->last_fence_id) =3D=3D READ_ONCE(core->completed_=
fence_id) ||
> +	       READ_ONCE(core->state) !=3D AV1E_CORE_INIT;
> +}
> +
> +/*
> + * Nothing waits for an ENC_FRAME, a FW that stops with frames queued wo=
uld
> + * leave the application blocked in DQBUF. Armed by av1e_core_kick_hang_=
check().
> + * This catches a FW that stops taking commands. One that took the frame=
s and
> + * returns none is not caught, it may hold frames until more input or a =
DRAIN.
> + */
> +static void av1e_core_hang_work(struct work_struct *work)
> +{
> +	struct av1e_core *core =3D container_of(to_delayed_work(work), struct a=
v1e_core,
> +					      hang_work);
> +
> +	if (!av1e_core_fw_idle(core))
> +		av1e_core_fatal(core, "no fence completed");
> +}
> +
> +/*
> + * Arm the hang check for a new submission, or restart it when a fence
> + * completed (@progress). Not under @lock, the IRQ thread calls it.
> + */
> +void av1e_core_kick_hang_check(struct av1e_core *core, bool progress)
> +{
> +	unsigned long delay =3D msecs_to_jiffies(AV1E_SESS_TIMEOUT_MS);
> +
> +	if (READ_ONCE(core->state) !=3D AV1E_CORE_INIT)
> +		return;
> +
> +	/* The fence ids before the pending bit, pairs with the barrier below */
> +	smp_mb();
> +
> +	if (!progress) {
> +		queue_delayed_work(system_freezable_wq, &core->hang_work, delay);
> +	} else if (av1e_core_fw_idle(core)) {
> +		cancel_delayed_work(&core->hang_work);
> +		/* A submission in between found the work still pending, arm it for th=
at */
> +		smp_mb();
> +		if (!av1e_core_fw_idle(core))
> +			mod_delayed_work(system_freezable_wq, &core->hang_work, delay);
> +	} else {
> +		mod_delayed_work(system_freezable_wq, &core->hang_work, delay);
> +	}
> +}

[Severity: Medium]
Can a stale hang_work timer or callback spuriously fail a healthy core?

av1e_session_submit() rings the doorbell with av1e_vpu_host_int_req() before
calling av1e_core_kick_hang_check(core, false):

CPU0 (av1e_session_submit)        CPU1 (IRQ thread)
av1e_vpu_host_int_req()
                                  av1e_session_process_fence()
                                    WRITE_ONCE(completed_fence_id, 1)
                                    av1e_core_kick_hang_check(core, true)
                                      cancel_delayed_work()  /* no-op */
av1e_core_kick_hang_check(..., false)
  queue_delayed_work(&hang_work)  <-- armed while core is idle

When the next submission arrives just before AV1E_SESS_TIMEOUT_MS elapses,
queue_delayed_work() is a no-op because hang_work is already pending, and
av1e_core_hang_work() fires immediately and calls av1e_core_fatal().

Separately, because av1e_core_hang_work() checks only !av1e_core_fw_idle()
without a deadline timestamp or progress epoch, an already-running callback
can race with mod_delayed_work() or cancel_delayed_work() on fence completi=
on
and fail the core right after forward progress or a new submission.

[ ... ]

> @@ -341,6 +392,7 @@ void av1e_core_deinit(struct av1e_core *core)
>  	 * does nothing. A failed core is reset as av1e_core_reset_work() would.
>  	 */
>  	av1e_core_set_irq(core, false);
> +	cancel_delayed_work_sync(&core->hang_work);
>  	state =3D cmpxchg(&core->state, AV1E_CORE_INIT, AV1E_CORE_DEINIT);
>  	if (state =3D=3D AV1E_CORE_ERROR)
>  		av1e_core_reset(core);

[Severity: Medium]
Can a late av1e_core_fatal() call queue core->reset_work after
av1e_core_deinit() cancels it, causing a use-after-free of core?

Previously only the IRQ thread called av1e_core_fatal(), which
av1e_core_set_irq(core, false) drained before cancel_work_sync().  This pat=
ch
adds unlocked non-IRQ callers (av1e_session_drain_work(),
av1e_session_wait_fence(), av1e_session_start(), and av1e_session_stop())
that av1e_core_deinit() does not quiesce:

CPU0                              CPU1
av1e_session_drain_work()
  av1e_core_fatal()
    cmpxchg(INIT -> ERROR)
                                  av1e_remove() -> av1e_core_deinit()
                                    core->removed =3D true
                                    av1e_core_reset()
                                    cancel_work_sync(&core->reset_work)
                                  v4l2_device_put()
    queue_work(..., &reset_work)
                                  av1e_close() -> av1e_v4l2_release()
                                    mutex_destroy(&core->lock)
                                    kfree(core)
av1e_core_reset_work()
  mutex_lock(&core->lock)  <-- use-after-free

av1e_v4l2_release() frees core without canceling core->reset_work.  Canceli=
ng
reset_work in av1e_v4l2_release() or holding a v4l2_device reference across
reset_work would close this window.

> diff --git a/drivers/media/platform/qcom/av1e/av1e_session.c b/drivers/me=
dia/platform/qcom/av1e/av1e_session.c
> index fd52d2e126f6e..8443d74c4a7ad 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_session.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_session.c
> @@ -118,6 +118,7 @@ static int av1e_session_wait_fence(struct av1e_sessio=
n *sess, u32 fence_id)
>  	if (!ret) {
>  		dev_err(core->dev, "timeout waiting for fence %u, completed %u\n", fen=
ce_id,
>  			READ_ONCE(core->completed_fence_id));
> +		av1e_core_fatal(core, "fence timeout");
>  		return -ETIMEDOUT;
>  	}
> =20
> @@ -153,6 +154,7 @@ static int av1e_session_submit(struct av1e_session *s=
ess, av1e_session_cmd_fn fn
>  		mutex_lock(&core->lock);
>  		if (!wait) {
>  			dev_err(core->dev, "session %u: no free fence\n", sess->id);
> +			av1e_core_fatal(core, "fence queue stuck");
>  			ret =3D -ETIMEDOUT;
>  			goto unlock;
>  		}

[Severity: Medium]
Can a timed-out session from an older boot kill a newly rebooted core in
av1e_session_submit() and av1e_session_wait_fence()?

In av1e_session_submit(), core->lock is dropped around wait_event_timeout().
If boot N hangs and another thread resets and cold-boots the core to boot N=
+1
under core->lock while this thread waits to reacquire it, av1e_session_subm=
it()
calls av1e_core_fatal() before the av1e_session_alive(sess) check that foll=
ows
the loop, failing the healthy new boot.

av1e_session_wait_fence() has the same missing av1e_session_alive(sess) che=
ck
before calling av1e_core_fatal().

[ ... ]

> @@ -190,6 +192,7 @@ static int av1e_session_submit(struct av1e_session *s=
ess, av1e_session_cmd_fn fn
>  	if (!ret_close) {
>  		core->curr_sync_id =3D sync_id;
>  		av1e_vpu_host_int_req(core);
> +		av1e_core_kick_hang_check(core, false);
>  	}
> =20
>  	if (!ret)

[Severity: Low]
If av1e_hfi_send_close_fence() fails after core->last_fence_id was updated,
should this fail the core instead of silently skipping
av1e_core_kick_hang_check()?

av1e_hfi_queue_try_write() re-reads firmware-writable qhdr->qheader_read_idx
and can fail with -EINVAL or -ENOSPC if firmware corrupted it after the
earlier av1e_hfi_cmdq_space() check.  Skipping av1e_core_kick_hang_check()
without calling av1e_core_fatal() leaves an unclosed start fence in CmdQ and
core->last_fence_id ahead of completed_fence_id, leaving an idle core stuck
returning -ENOSPC with no recovery triggered.

[ ... ]

> @@ -666,6 +669,21 @@ static int av1e_session_alloc_buffers(struct av1e_se=
ssion *sess)
>  	return ret;
>  }
> =20
> +/*
> + * The DRAIN response only comes after the frames before it, its fence is
> + * done long before. No response and no frame for the HW timeout: the FW=
 hung.
> + */
> +static void av1e_session_drain_work(struct work_struct *work)
> +{
> +	struct av1e_session *sess =3D container_of(to_delayed_work(work), struc=
t av1e_session,
> +						 drain_work);
> +
> +	if (av1e_session_get_state(sess) =3D=3D AV1E_SESS_DRAINING && av1e_sess=
ion_alive(sess)) {
> +		dev_err(sess->core->dev, "session %u: no DRAIN response\n", sess->id);
> +		av1e_core_fatal(sess->core, "drain timeout");
> +	}
> +}

[Severity: Low]
Can an already-running av1e_session_drain_work() callback spuriously fail t=
he
core right after frame progress?

Once the timer expires and a worker enters av1e_session_drain_work(),
mod_delayed_work() from an HFI_CMD_SESSION_ENC_FRAME response (or
cancel_delayed_work() from HFI_CMD_DRAIN) does not stop the running callbac=
k.
Without checking a drain deadline or generation, the callback still sees
AV1E_SESS_DRAINING and calls av1e_core_fatal() despite the progress.

[ ... ]

> @@ -761,8 +782,10 @@ int av1e_session_start(struct av1e_session *sess)
>  	if (state !=3D AV1E_SESS_STARTED) {
>  		dev_err(core->dev, "session %u: start failed, state %d\n", sess->id, s=
tate);
>  		ret =3D -EIO;
> -		if (state =3D=3D AV1E_SESS_STARTING)
> +		if (state =3D=3D AV1E_SESS_STARTING) {
> +			av1e_core_fatal(core, "no OPEN response");
>  			ret =3D -ETIMEDOUT;
> +		}
>  		goto err_stop;
>  	}

[Severity: Medium]
Does calling av1e_core_fatal() during av1e_session_start() leave both vb2
queues stuck in error state after VIDIOC_STREAMON fails?

av1e_core_fatal() calls av1e_session_error_all(), which invokes
av1e_session_err() on sessions in AV1E_SESS_STARTING and calls
vb2_queue_error() on both queues while av1e_start_streaming() is running.
av1e_start_streaming() then returns buffers as VB2_BUF_STATE_QUEUED and fai=
ls
STREAMON, but vb2_core_streamon() never clears q->error on failure or retry
(only __vb2_queue_cancel() does), so a retried STREAMON leaves both queues
returning -EIO on QBUF and DQBUF until userspace issues STREAMOFF.

[Severity: Medium]
Can a delayed av1e_session_error_all() from this unlocked av1e_core_fatal()
fail sessions started on a newly rebooted core?

Before this patch, only the IRQ thread called av1e_core_fatal(), so
av1e_core_reset() calling av1e_core_set_irq(core, false) waited for
av1e_session_error_all() to finish.  The new unlocked callers
(av1e_session_start(), av1e_session_stop(), av1e_session_wait_fence(), and
av1e_session_drain_work()) are not waited on by av1e_core_reset():

CPU0                              CPU1
av1e_session_start()
  av1e_core_fatal()
    cmpxchg(INIT -> ERROR)
                                  av1e_core_init()
                                    av1e_core_reset()
                                    cold boot (boot_id++)
                                    state =3D AV1E_CORE_INIT
                                  av1e_session_start(S2)
                                    S2->state =3D AV1E_SESS_STARTED
    av1e_session_error_all()
      av1e_session_error_locked(S2)  <-- kills healthy session S2

Filtering av1e_session_error_all() by the failed boot_id would avoid failing
sessions created after the reset.

[ ... ]

> @@ -810,11 +834,22 @@ int av1e_session_stop(struct av1e_session *sess)
>  		state =3D av1e_session_get_state(sess);
>  		if (state !=3D AV1E_SESS_STOPPED) {
>  			dev_err(core->dev, "session %u: stop failed, state %d\n", sess->id, s=
tate);
> +			/*
> +			 * The FW keeps the session either way, only a reset drops it.
> +			 * A core reset and booted again since then has no such session.
> +			 */
> +			if ((state =3D=3D AV1E_SESS_STOPPING || state =3D=3D AV1E_SESS_ERROR)=
 &&
> +			    av1e_session_alive(sess))
> +				av1e_core_fatal(core,
> +						sent ? "no CLOSE response" : "CLOSE not sent");
>  			if (!ret)
>  				ret =3D -EIO;
>  		}
>  	}

[Severity: Medium]
Is the unlocked av1e_session_alive(sess) check before av1e_core_fatal()
sufficient to keep a stale boot from failing a rebooted core?

av1e_session_alive(sess) is checked separately from the cmpxchg() on
core->state inside av1e_core_fatal().  If this thread is preempted between
the two while boot N fails, resets, and cold-boots to boot N+1, cmpxchg()
matches the new AV1E_CORE_INIT state and kills the healthy rebooted core.

av1e_session_drain_work() has the same window, and av1e_session_start() omi=
ts
av1e_session_alive(sess) altogether.  Passing the caller's boot_id into
av1e_core_fatal() and validating it atomically with core->state would preve=
nt
stale-boot callers from failing a newer boot.

> =20
> +	/* Out of DRAINING, nothing arms the timeout again. Does not take core-=
>lock */
> +	cancel_delayed_work_sync(&sess->drain_work);
> +
>  	/*

[Severity: Medium]
Can sess->drain_work still be re-armed after cancel_delayed_work_sync() when
fw_alive is false?

If av1e_core_fatal() has moved core->state to AV1E_CORE_ERROR before
av1e_session_error_all() updates sess->state, av1e_session_alive(sess) is
false while sess->state is still AV1E_SESS_DRAINING.  av1e_session_stop()
then skips the AV1E_SESS_STOPPING transition and runs
cancel_delayed_work_sync() while sess->state remains AV1E_SESS_DRAINING.

Before sess->state is set to AV1E_SESS_CREATED at the end of
av1e_session_stop(), the IRQ thread handling HFI_CMD_SESSION_ENC_FRAME can
still observe AV1E_SESS_DRAINING and re-arm drain_work.  Because
av1e_session_drain() uses queue_delayed_work(), restarting streaming and
issuing a new drain within AV1E_SESS_TIMEOUT_MS will not extend that stale
timer and can spuriously fail the new boot.

[ ... ]

> @@ -887,8 +922,13 @@ int av1e_session_drain(struct av1e_session *sess)
> =20
>  	/* A stop, an error or the DRAIN response since then keeps its state */
>  	spin_lock(&sess->core->sess_lock);
> -	if (ret && sess->state =3D=3D AV1E_SESS_DRAINING)
> -		sess->state =3D prev;
> +	if (sess->state =3D=3D AV1E_SESS_DRAINING) {
> +		if (ret)
> +			sess->state =3D prev;
> +		else
> +			queue_delayed_work(system_freezable_wq, &sess->drain_work,
> +					   msecs_to_jiffies(AV1E_SESS_TIMEOUT_MS));
> +	}
>  	spin_unlock(&sess->core->sess_lock);
>  	if (ret)
>  		wake_up_all(&sess->state_wq);

[Severity: Medium]
Can an in-flight av1e_work() call av1e_session_drain() concurrently with or
after av1e_stop_streaming()?

av1e_work() drops inst->buf_lock before calling av1e_session_drain(), and
av1e_stop_streaming() does not call cancel_work_sync(&inst->work):

CPU0                              CPU1
av1e_work()
  drain =3D true
  spin_unlock(&inst->buf_lock)
                                  av1e_stop_streaming()
                                    av1e_session_stop()
                                    inst->error =3D false
                                  av1e_start_streaming()
                                    state =3D AV1E_SESS_STARTED
  av1e_session_drain()
    queue_delayed_work(&drain_work)  <-- unsolicited drain on new stream

If streaming is not restarted, av1e_session_drain() instead returns -EINVAL
and av1e_work() sets inst->error =3D true and calls vb2_queue_error() on bo=
th
queues after STREAMOFF, poisoning the next STREAMON.

[ ... ]

> @@ -912,12 +952,14 @@ void av1e_session_process_fence(struct av1e_core *c=
ore)
> =20
>  	if (sync_id > core->hfi.queue_info.max_dma_queue_entries) {
>  		dev_err(core->dev, "invalid sync id %u\n", sync_id);
> +		av1e_core_fatal(core, "sync buffer corrupt");
>  		return;
>  	}
> =20
>  	if (fence !=3D READ_ONCE(core->completed_fence_id)) {
>  		dev_dbg(core->dev, "fence %u sync %u completed\n", fence, sync_id);
>  		WRITE_ONCE(core->completed_fence_id, fence);
> +		av1e_core_kick_hang_check(core, true);
>  		wake_up_all(&core->fence_wq);
>  	}
>  }

[Severity: Medium]
Should fence from the DMA sync buffer also be range-checked before updating
core->completed_fence_id and kicking the hang check?

Only sync_id is validated here.  A corrupt future fence past
core->last_fence_id makes av1e_session_fence_done() return true prematurely
(allowing av1e_session_stop() to free DMA buffers while firmware may still
access them) and underflows av1e_session_fence_space().  A backwards or
oscillating fence rewinds completed_fence_id and calls
av1e_core_kick_hang_check(core, true), postponing hang_work without real
progress.

Checking (u32)(fence - completed) <=3D (u32)(last - completed) and calling
av1e_core_fatal(core, "sync buffer corrupt") otherwise would catch both.

[ ... ]

> @@ -1059,6 +1107,7 @@ void av1e_session_process_msg_pkt(struct av1e_core =
*core, struct av1e_hfi_pkt *p
>  			av1e_session_error(sess);
>  			break;
>  		}
> +		cancel_delayed_work(&sess->drain_work);
>  		if (!av1e_session_transition(sess, AV1E_SESS_DRAINING, AV1E_SESS_DRAIN=
ED)) {
>  			/* A stop ends the drain, the FW still answers it */
>  			enum av1e_session_state state =3D av1e_session_get_state(sess);

[Severity: Medium]
Can sess->drain_work remain armed after HFI_CMD_DRAIN completes or fails to
submit?

cancel_delayed_work() runs outside core->sess_lock and before
av1e_session_transition() moves sess->state out of AV1E_SESS_DRAINING:

CPU0 (av1e_session_drain)         CPU1 (IRQ thread, HFI_CMD_DRAIN)
av1e_session_submit()
                                  cancel_delayed_work(&drain_work)
spin_lock(&core->sess_lock)
if (state =3D=3D AV1E_SESS_DRAINING)
  queue_delayed_work(&drain_work)  <-- armed after cancel
spin_unlock(&core->sess_lock)
                                  av1e_session_transition(..., DRAINED)

Similarly, if an HFI_CMD_SESSION_ENC_FRAME response arms drain_work while
av1e_session_submit() is in flight and submit fails, av1e_session_drain()
reverts sess->state without canceling drain_work.  Because
av1e_session_drain() uses queue_delayed_work() rather than mod_delayed_work=
(),
a subsequent drain within AV1E_SESS_TIMEOUT_MS does not push out the leftov=
er
timer and can trigger a premature drain timeout.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217184700.2460=
913-1-dipayaan.roy@oss.qualcomm.com?part=3D30
