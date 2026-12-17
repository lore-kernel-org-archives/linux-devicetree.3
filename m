Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536523;
	b=lpnOEwG3aC4tPw6pwkd3vJHsUSKPaHFhXnaCNTiTdXzmLb4zDEK9/xowZmKr+/XGkYAt
	 9rcwfj0N36ggoMcSW+/xGuAp4yYUUj+HEckrUPGU0XGE+h32C48/svGgOWCvuqQ08iE54
	 wY9kKQIdiyKktTqHRFb7dBKGfovPv5b8waPgi7scqSLyjkK1Zy2LTaRXpbP2z+JuqalXY
	 Y9DMqjPgvQdDmWt1ZWIq5hpe/7kPliFqQLUBUSYLRaf1/1h4qQzKAUDTnINCNqyYnneWh
	 idMW6PLZZoQ1dzoYuSA36CcV2dxZPIi+JhRif9Afxjg41Z21o8P23cf0T6NSuqK/LFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536523;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hiLPWQjj+fq0bcwZSWZP2hB2KDoP1PX+dWpOwHTGl3M=;
	b=TMN+lWXBeliN0lF9MCyvCB5QMztuslZ3CxzXt3tcuegDeDmsxpA3f8PTftWq2XIFF7uT
	 8odFUaBjXn+IXRlL3yEzVsk/Aam3c9kDhWvtFNn95mSbZgPEDnMvRyKz7Og56ckWv/JZ/
	 B56QI5gROWbFEOGT1t5WwhEc9fWfyddUyMsNB8U5VA5/Z0juR3BYwltSDMmjiicsTZaJq
	 fSmE21aLGbEPiZgP+dPEINKVvv5FpX2CX5BrTmCrwu7Wl5iTtpKE3m6eVG84Z3ZLvGFOP
	 ytKRzFJTDRU/31o0/yVIw9++tpe6JQYoEYNI01rOe3Xa/8ImsMoQhN64XTWpobJXk+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HOWaugsM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27368606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HOWaugsM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88CD21F000D9;
	Thu, 17 Dec 2026 19:42:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797536522;
	bh=hiLPWQjj+fq0bcwZSWZP2hB2KDoP1PX+dWpOwHTGl3M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HOWaugsMDcjAy2z5r1ReHbM/GK82aN2a9O0V9la9ytrzCGqMsjmUtfp/H4h5/XCIb
	 ZBnste0QMzR9SgVbF/eAQ/D41mzm8WSMCECRJrw7kEix9tiOJwiIHXzKhLCjqJaLRx
	 Oz3jXX0dNc6sw1Xc/LQJG8a1Iq9QWjnDEwGBt/9C3h1XXVKl6BrNToz8lG9bmx4X19
	 9gAOF6L9QjU3WtXtcF1z5dhdyiDBmFP/rku2oj2nwsblsg96KDg5fwAy2rpsPwTlOA
	 o7h6cgi8I3CuZA0DTdTqXZ7chUkJidUeOFyvCCH57B6jLuhIJ24MpoH1u1Vj5ccscT
	 AxDDJiwVmrh1w==
Message-ID: <sashiko-outbox-276063@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 22/36] media: qcom: av1e: Queue frames to the firmware
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dipayaan Roy" <dipayaan.roy@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261217184700.2460913-23-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-23-dipayaan.roy@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 19:42:02 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] media: av1e: missing acquire/release on core->state in
  av1e_core_init()
- [Medium] media: qcom: av1e: av1e_start_streaming() ignores peer queue
  error state
- [Medium] media: qcom: av1e: av1e_session_err() flags non-streaming vb2
  queue
- [Low] media: qcom: av1e: unsynchronized data race on inst->error
--

commit 2957b10d178ef6a25976d15228c71dc8ea4c9da1
Author: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>

media: qcom: av1e: Queue frames to the firmware

This patch wires the AV1E encoder to V4L2 mem2mem and videobuf2, starting
a firmware session once both queues stream and submitting frames through
HFI_CMD_SESSION_ENC_FRAME.

> diff --git a/drivers/media/platform/qcom/av1e/av1e_vidc.c b/drivers/media=
/platform/qcom/av1e/av1e_vidc.c
> index 74c7d39fa2cf9..8e84066d013c6 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_vidc.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_vidc.c

[ ... ]

> @@ -156,6 +216,430 @@ static int av1e_set_src_fmt(struct av1e_inst *inst,=
 u32 width, u32 height)
>  	return 0;
>  }
> =20
> +/* Atomic context, core->sess_lock held */
> +static void av1e_session_err(struct av1e_session *sess)
> +{
> +	struct av1e_inst *inst =3D sess->priv;
> +	struct v4l2_m2m_ctx *ctx =3D inst->fh.m2m_ctx;
> +
> +	WRITE_ONCE(inst->error, true);
> +	vb2_queue_error(v4l2_m2m_get_src_vq(ctx));
> +	vb2_queue_error(v4l2_m2m_get_dst_vq(ctx));
> +}

[Severity: Medium]
Can this call vb2_queue_error() on a queue that has not finished starting
streaming?

When the second queue calls VIDIOC_STREAMON, vb2_core_streamon() invokes
av1e_start_streaming() before setting q->streaming =3D 1.  If the firmware
rejects HFI_CMD_OPEN or HFI_CMD_START during av1e_session_start(),
av1e_session_err() marks both queues in error.

Because vb2_core_streamon() does not cancel the queue or clear q->error
when start_streaming() fails, the non-streaming queue stays wedged with
q->error set, causing later QBUF and DQBUF calls to fail with -EIO until
STREAMOFF or file close.  Videobuf2 requires drivers not to call
vb2_queue_error() before streaming has started.

[ ... ]

> +static int av1e_job_ready(void *priv)
> +{
> +	struct av1e_inst *inst =3D priv;
> +	unsigned long flags;
> +	int ready;
> +
> +	/*
> +	 * The core fence space is not checked here. A fence completes once
> +	 * the FW has read its submission, av1e_session_submit() waits briefly.
> +	 */
> +	spin_lock_irqsave(&inst->buf_lock, flags);
> +	ready =3D inst->started && !inst->error && !inst->closing &&
> +		inst->num_src_inflight < AV1E_MAX_INFLIGHT &&
> +		inst->num_dst_inflight < AV1E_MAX_INFLIGHT;
> +	spin_unlock_irqrestore(&inst->buf_lock, flags);
> +
> +	return ready;
> +}

[Severity: Low]
Is there a data race on inst->error?

av1e_session_err() writes inst->error with WRITE_ONCE() from the IRQ thread
under core->sess_lock without holding inst->buf_lock, and
av1e_start_streaming() also uses WRITE_ONCE() without inst->buf_lock.
Meanwhile av1e_job_ready() and av1e_device_run() read inst->error plainly
under inst->buf_lock, and av1e_stop_streaming() clears it with a plain
store.

Either all accesses to inst->error should take inst->buf_lock, or all
readers and writers should use READ_ONCE() and WRITE_ONCE() consistently to
avoid KCSAN data races.

[ ... ]

> +/* Session properties from the V4L2 state */
> +static void av1e_fill_session_prop(struct av1e_inst *inst)
> +{
> +	struct av1e_session_prop *p =3D &inst->sess.prop;
> +	const struct av1e_codec_caps *caps =3D &inst->core->caps;

[ ... ]

> +	p->frame_rate =3D av1e_fps_q16(&inst->timeperframe);
> +	if (caps->max_frame_rate)
> +		p->frame_rate =3D min(p->frame_rate, caps->max_frame_rate);

[ ... ]

> +	p->min_qp =3D caps->min_qp;
> +	p->max_qp =3D caps->max_qp;
> +	p->initial_qp =3D (caps->min_qp + caps->max_qp) / 2;
> +}

[Severity: Medium]
Can the lockless fast path in av1e_core_init() let av1e_fill_session_prop()
and av1e_session_start() read stale core->caps and core->boot_id values on
arm64?

CPU0                              CPU1
av1e_core_init()
  av1e_core_hwl_start()
    /* writes core->caps */
  WRITE_ONCE(core->boot_id, ...)
  core->state =3D AV1E_CORE_INIT
                                  av1e_start_streaming()
                                    av1e_core_init()
                                      READ_ONCE(core->state) =3D=3D INIT
                                    av1e_fill_session_prop()
                                      /* reads core->caps */  <-- stale
                                    av1e_session_start()
                                      READ_ONCE(core->boot_id) <-- stale

av1e_core_init() publishes AV1E_CORE_INIT with a plain store and checks it
with READ_ONCE(), with no acquire/release ordering.  A concurrent caller
taking the fast path can observe AV1E_CORE_INIT before the writes to
core->caps (including max_frame_rate, min_qp, and max_qp) and core->boot_id
are visible, configuring a session with zeroed capabilities or a stale
boot_id that makes av1e_session_alive() treat the session as dead.

av1e_core_deinit() also writes core->state =3D AV1E_CORE_DEINIT with a plain
store concurrently with READ_ONCE(core->state).  Later commit "media: qcom:
av1e: Recover from firmware exceptions" converts those plain stores to
WRITE_ONCE(), which resolves the plain-store data race but still leaves the
missing smp_store_release()/smp_load_acquire() pairing on core->state.

[ ... ]

> +static int av1e_start_streaming(struct vb2_queue *q, unsigned int count)
> +{
> +	struct av1e_inst *inst =3D vb2_get_drv_priv(q);
> +	struct v4l2_m2m_ctx *ctx =3D inst->fh.m2m_ctx;
> +	struct vb2_queue *other;
> +	unsigned long flags;
> +	int ret;
> +
> +	if (V4L2_TYPE_IS_OUTPUT(q->type)) {
> +		inst->sequence_out =3D 0;
> +		other =3D v4l2_m2m_get_dst_vq(ctx);
> +	} else {
> +		inst->sequence_cap =3D 0;
> +		other =3D v4l2_m2m_get_src_vq(ctx);
> +	}
> +
> +	if (!vb2_is_streaming(other))
> +		return 0;

[Severity: Medium]
Should av1e_start_streaming() check whether the peer queue is still in
error state before starting a new firmware session?

After a runtime session error, av1e_session_err() marks both queues with
vb2_queue_error().  If userspace calls VIDIOC_STREAMOFF on only one queue,
av1e_stop_streaming() clears inst->error and vb2 clears q->error on that
queue, while the peer queue keeps other->streaming and other->error set.

A subsequent VIDIOC_STREAMON on the stopped queue then sees
vb2_is_streaming(other) true and starts a new firmware session even though
the peer queue permanently rejects QBUF, PREPARE_BUF, and DQBUF with -EIO
until it is streamed off.  Returning -EIO when other->error is set would
prevent starting a session against a failed peer queue.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217184700.2460=
913-1-dipayaan.roy@oss.qualcomm.com?part=3D22
