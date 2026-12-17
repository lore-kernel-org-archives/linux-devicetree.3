Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537295;
	b=lLMIWSVjhYETeqJ2pa1bOfm9HggN6iBLJgPgQ3caAlyP/s+miH6m+16Tg5xyoCrml22h
	 wWIm46oDAM2qxfeqbgB0a20pmFMBWDGNJ+RaWJ2sonh4qSmKUgKG3Ck38nRW+84PDArvk
	 XDLqITP8sP6AQxL5zJDY7P9U/PY6brcpNxWoN61W/snwgn3EDxVCynYB0L7pVuRaO0DC5
	 6oKxHoEUwKruWhwUJeei94AABNxyBCP5IzJv5TNXihWo4ocp9NZLtp1M0AHXW2bTrrB+Y
	 /jEgs11eFzDF6vwrLf+PjMZoefSDiXqtzWH6dRMdfJ+yIYHyJJ8G4yS10AV6GRnNJBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537295;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=D5jCbOUvDgqEHR7hUmCbgG9EUxR2elGThI0n4Z92Uws=;
	b=4PoabEdF8jzJMffY7R1kFsYvVZNxeP9Qdm5K53A0PcLviO9cLf0ONVWbmNwIqHHcMJda
	 unx2EzHfCyG+hGWclV3Kw4zC0qEFIgQnzMjb7PrQR5ctIs+H6sgmQyVf33/7duwFSjs+E
	 fHDlq9zUpSJbGL9QiGs1upOax736PBdBYJiX7VVdqzzq3r3cREqptQDAecKIcETzcL2IS
	 mTiUo+ngTzuYIC84xp9vgJVgQEuCJ53h83q7lUb2l5KEYs7FQ7XwkxNCwN6RWfe3GIXl7
	 Jtg9ffiyt4da04BbF1PvUxEXMe2qvEA1PpQoBKEVqlwAanyfgBVFu/rhhLYDcRaMrWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q5AKSKdj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 685A3606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:54:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q5AKSKdj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 160681F000D9;
	Thu, 17 Dec 2026 19:54:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797537295;
	bh=D5jCbOUvDgqEHR7hUmCbgG9EUxR2elGThI0n4Z92Uws=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q5AKSKdjyVflyRU9IgUCR83WikT0KIGm+RMMBYeeAAs7JM+tNVmGTLmmjHQ5i44or
	 AmqLIJZZC4WgoklJaFechWlyXuJECr/DMIe9hPSPxNcGAPPZbmVvfnxFDlgN9LQ0ho
	 HoRLahPsY3HwuK8uywrPLh1P18GC+quw0FmGFy0Du0RR6DKUl7rVCB8xuUINq0vhGZ
	 toT5Fma0JUTBOMroAK4pA1FzJAQ6c7vCad3rEhhFme6KiWC0qoT5gFidMUPh+iCiuy
	 ar09g6UVYLKHUX0v9OSg05yw8YAFKCwoadjcWlFseDmXW0B2FCMndOiSTD0W52zOCQ
	 R2AxMByKe+H+A==
Message-ID: <sashiko-outbox-276090@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 24/36] media: qcom: av1e: Drain the encoder on
 V4L2_ENC_CMD_STOP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dipayaan Roy" <dipayaan.roy@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261217184700.2460913-25-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-25-dipayaan.roy@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 19:54:54 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] media: qcom: av1e: av1e_work() drain races with STREAMOFF and
  STREAMON
- [Medium] media: qcom: av1e: av1e_stop_streaming() loses last_pending
  on OUTPUT
- [Medium] media: qcom: av1e: premature vb2_clear_last_buffer_dequeued()
  on start
- [Medium] media: qcom: av1e: unlocked gap clearing drain_sent before
  setting error
- [Medium] media: qcom: av1e: av1e_drain_done() races with
  V4L2_ENC_CMD_START
- [Medium] media: qcom: av1e: unchecked sub->id in
  av1e_subscribe_event()
- [Medium] media: qcom: av1e: spurious EOS on STREAMOFF(OUTPUT) after
  drain error
--

commit 98649bb1fdb0b799d015a615f243fac2b73d0ff8
Author: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>

media: qcom: av1e: Drain the encoder on V4L2_ENC_CMD_STOP

This commit implements stateful encoder draining via V4L2_ENC_CMD_STOP and
V4L2_ENC_CMD_START, submitting HFI_CMD_DRAIN from the work item and
signaling V4L2_BUF_FLAG_LAST and V4L2_EVENT_EOS on completion.

> diff --git a/drivers/media/platform/qcom/av1e/av1e_vidc.c b/drivers/media=
/platform/qcom/av1e/av1e_vidc.c
> index c4041f2368f8f..9695e6d0bb38d 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_vidc.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_vidc.c

[ ... ]

> @@ -519,6 +534,45 @@ static void av1e_frame_done(struct av1e_session *ses=
s,
>  	av1e_queue_work(inst);
>  }

[ ... ]

> +static void av1e_drain_done(struct av1e_session *sess)
> +{
> +	struct av1e_inst *inst =3D sess->priv;
> +	struct vb2_v4l2_buffer *vbuf;
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&inst->buf_lock, flags);
> +	/* Late, a STREAMOFF since then has ended the drain */
> +	if (!inst->drain_sent) {
> +		spin_unlock_irqrestore(&inst->buf_lock, flags);
> +		return;
> +	}
> +	inst->drain_sent =3D false;
> +	inst->stopped =3D true;
> +	vbuf =3D v4l2_m2m_dst_buf_remove(inst->fh.m2m_ctx);
> +	if (!vbuf)
> +		inst->last_pending =3D true;
> +	spin_unlock_irqrestore(&inst->buf_lock, flags);
> +
> +	dev_dbg(inst->core->dev, "session %u: drained\n", sess->id);
> +
> +	if (vbuf)
> +		av1e_signal_last(inst, vbuf);
> +}

[Severity: Medium]
Can av1e_drain_done() deliver a stale V4L2_BUF_FLAG_LAST buffer onto a
stream already resumed by V4L2_ENC_CMD_START?

Because inst->buf_lock is released after setting inst->stopped and before
calling av1e_signal_last(), a concurrent V4L2_ENC_CMD_START can resume the
encoder in between:

CPU0 (IRQ thread)                 CPU1
av1e_drain_done()
  spin_lock(&inst->buf_lock)
  inst->drain_sent =3D false
  inst->stopped =3D true
  vbuf =3D v4l2_m2m_dst_buf_remove()
  spin_unlock(&inst->buf_lock)
                                  av1e_encoder_cmd(V4L2_ENC_CMD_START)
                                    inst->stopped =3D false
                                    vb2_clear_last_buffer_dequeued()
                                    av1e_queue_work(inst)
  av1e_signal_last(inst, vbuf)      <-- queues EOS + FLAG_LAST after START

When userspace dequeues that late buffer on the resumed stream, vb2_dqbuf()
sets last_buffer_dequeued again, causing subsequent capture VIDIOC_DQBUF
calls to fail with -EPIPE.

[ ... ]

> @@ -658,11 +730,38 @@ static void av1e_device_run(void *priv)

[ ... ]

>  static void av1e_work(struct work_struct *work)
>  {
>  	struct av1e_inst *inst =3D container_of(work, struct av1e_inst, work);
>  	struct v4l2_m2m_ctx *ctx =3D inst->fh.m2m_ctx;
> +	unsigned long flags;
> +	bool drain =3D false;
> +	int ret;
> +
> +	spin_lock_irqsave(&inst->buf_lock, flags);
> +	if (inst->started && av1e_at_drain(inst) && !inst->submitting) {
> +		inst->drain_pending =3D false;
> +		inst->drain_sent =3D true;
> +		drain =3D true;
> +	}
> +	spin_unlock_irqrestore(&inst->buf_lock, flags);
> +
> +	if (drain) {
> +		ret =3D av1e_session_drain(&inst->sess);
> +		if (ret) {
> +			dev_err(inst->core->dev, "session %u: drain failed %d\n", inst->sess.=
id,
> +				ret);
> +			spin_lock_irqsave(&inst->buf_lock, flags);
> +			inst->drain_sent =3D false;
> +			spin_unlock_irqrestore(&inst->buf_lock, flags);
> +			WRITE_ONCE(inst->error, true);

[Severity: Medium]
Is there an unlocked window here between clearing inst->drain_sent and
setting inst->error?

After spin_unlock_irqrestore(), another CPU sees inst->started true with
drain_sent, stopped, and error all false, so av1e_device_run() can submit
post-STOP buffers or av1e_encoder_cmd() can accept a new drain instead of
returning -EIO.  Setting inst->error under inst->buf_lock closes this gap.

> +			vb2_queue_error(v4l2_m2m_get_src_vq(ctx));
> +			vb2_queue_error(v4l2_m2m_get_dst_vq(ctx));
> +		}
> +	}

[Severity: High]
Can the drain submission in av1e_work() race with VIDIOC_STREAMOFF and
VIDIOC_STREAMON?

av1e_work() drops inst->buf_lock before calling av1e_session_drain()
without holding inst->lock, and av1e_stop_streaming() never cancels or
flushes inst->work:

kworker                           CPU1
av1e_work()
  spin_lock(&inst->buf_lock)
  inst->drain_sent =3D true
  spin_unlock(&inst->buf_lock)
                                  av1e_stop_streaming()
                                    inst->started =3D false
                                    av1e_session_stop(&inst->sess)
                                    inst->error =3D false
                                    __vb2_queue_cancel()
                                      q->error =3D 0
  av1e_session_drain(&inst->sess)
    returns -EINVAL
  WRITE_ONCE(inst->error, true)
  vb2_queue_error(src_vq)
  vb2_queue_error(dst_vq)           <-- poisons queues after STREAMOFF

Because vb2_core_streamon() does not clear q->error, this leaves the
still-streaming capture queue (on an output-only STREAMOFF) or a later
restarted stream permanently errored.

If STREAMOFF and STREAMON both complete before av1e_session_drain() runs,
the stale HFI_CMD_DRAIN is sent to the restarted session instead, moving it
to AV1E_SESS_DRAINING and causing new frames to fail with -EINVAL.

[ ... ]

> @@ -825,6 +937,8 @@ static int av1e_start_streaming(struct vb2_queue *q, =
unsigned int count)
>  	if (V4L2_TYPE_IS_OUTPUT(q->type)) {
>  		inst->sequence_out =3D 0;
>  		other =3D v4l2_m2m_get_dst_vq(ctx);
> +		/* Encoding resumes after a drain, CAPTURE dequeues past the LAST buff=
er */
> +		vb2_clear_last_buffer_dequeued(other);
>  	} else {
>  		inst->sequence_cap =3D 0;
>  		other =3D v4l2_m2m_get_src_vq(ctx);

[Severity: Medium]
Should vb2_clear_last_buffer_dequeued(other) wait until after
av1e_session_start() succeeds?

av1e_core_init(), av1e_session_create(), and av1e_session_start() can all
fail below.  On failure, the output queue does not start streaming, but
other->last_buffer_dequeued has already been cleared and is never restored,
so blocking capture VIDIOC_DQBUF calls hang instead of returning -EPIPE.

[ ... ]

> @@ -874,12 +992,17 @@ static void av1e_stop_streaming(struct vb2_queue *q)
>  {
>  	struct av1e_inst *inst =3D vb2_get_drv_priv(q);
> +	struct vb2_v4l2_buffer *vbuf =3D NULL;
>  	unsigned long flags;
> -	bool started;
> +	bool started, draining;
> =20
>  	spin_lock_irqsave(&inst->buf_lock, flags);
>  	started =3D inst->started;
> +	draining =3D inst->drain_pending || inst->drain_sent;
>  	inst->started =3D false;
> +	inst->drain_pending =3D false;
> +	inst->drain_sent =3D false;
> +	inst->last_pending =3D false;
>  	spin_unlock_irqrestore(&inst->buf_lock, flags);

[Severity: Medium]
Does clearing inst->last_pending unconditionally here drop the pending
V4L2_BUF_FLAG_LAST signal on an output VIDIOC_STREAMOFF?

If av1e_drain_done() finishes with no capture buffer queued, it clears
inst->drain_sent and sets inst->last_pending.  When userspace then calls
VIDIOC_STREAMOFF on the output queue before queueing that final capture
buffer, draining is false and inst->last_pending is wiped out.

The next capture buffer queued in av1e_buf_queue() is then enqueued
normally instead of being returned with V4L2_BUF_FLAG_LAST and
V4L2_EVENT_EOS, stalling userspace in VIDIOC_DQBUF or poll().  Preserving
inst->last_pending across output STREAMOFF avoids losing the EOS signal.

[ ... ]

> @@ -912,8 +1035,18 @@ static void av1e_stop_streaming(struct vb2_queue *q)
>  	}
> =20
>  	spin_lock_irqsave(&inst->buf_lock, flags);
> +	inst->stopped =3D false;
>  	inst->error =3D false;
> +	/* STREAMOFF(OUTPUT) ends a drain at once, the next CAPTURE buffer is L=
AST */
> +	if (draining && V4L2_TYPE_IS_OUTPUT(q->type)) {
> +		vbuf =3D v4l2_m2m_dst_buf_remove(inst->fh.m2m_ctx);
> +		if (!vbuf)
> +			inst->last_pending =3D true;
> +	}
>  	spin_unlock_irqrestore(&inst->buf_lock, flags);
> +
> +	if (vbuf)
> +		av1e_signal_last(inst, vbuf);
>  }

[Severity: Medium]
Can this send a spurious V4L2_EVENT_EOS and V4L2_BUF_FLAG_LAST buffer when
a drain fails with a firmware error?

When HFI_CMD_DRAIN fails in av1e_session_process_msg_pkt(),
av1e_session_err() sets inst->error without clearing inst->drain_sent.
Calling output VIDIOC_STREAMOFF before capture VIDIOC_STREAMOFF then sees
draining true and calls av1e_signal_last() (or sets inst->last_pending).

Because V4L2 events queued on inst->fh survive STREAMOFF on both queues,
that spurious V4L2_EVENT_EOS leaks into a subsequent encoding session on
the same file handle.  Checking !READ_ONCE(inst->error) when computing
draining avoids signaling a clean EOS after an error.

[ ... ]

> @@ -1127,6 +1260,66 @@ static int av1e_enum_framesizes(struct file *filp,=
 void *fh, struct v4l2_frmsize
>  	return 0;
>  }

[ ... ]

> +static int av1e_subscribe_event(struct v4l2_fh *fh, const struct v4l2_ev=
ent_subscription *sub)
> +{
> +	switch (sub->type) {
> +	case V4L2_EVENT_EOS:
> +		return v4l2_event_subscribe(fh, sub, 2, NULL);
> +	default:
> +		return -EINVAL;
> +	}
> +}

[Severity: Medium]
Should the V4L2_EVENT_EOS case reject a non-zero sub->id with -EINVAL?

V4L2_EVENT_EOS has no event source ID, yet v4l2_event_subscribe() allocates
a struct v4l2_subscribed_event for every distinct (type, id) pair without a
cap and walks fh->subscribed linearly under fh->vdev->fh_lock.

A local user with video device access can loop over distinct sub->id values
to exhaust kernel memory or stall that IRQ-disabled spinlock until the fd
is closed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217184700.2460=
913-1-dipayaan.roy@oss.qualcomm.com?part=3D24
