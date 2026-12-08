Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773201;
	b=fB9HYg649R8gHtuS4Or8AJTTekKTS08heOggfTBNBifg+K0DkEnXiU2M8J+CBqofwvfn
	 dH00BOGO5iPuJM7mrEcxnoSOnSkA8nyhSA1gjAyalK1+626wX8EpHB5eanT6DnxZwSoIq
	 PdgA8m4MMb3zj3Aqbs32xrgVKJqExCb2Uh6zXo7HcBqQauIOU//He6ZcXks7bTJJ2Hjex
	 /51rzmphvzXjagDkth4XVW6fUdZ860TgoX2YqyeWUhCn0jliv42s7Xbt/wjF3jMQJL7xa
	 TwKUWLuuVhmA4WS63lRuotAUINXP4oKwlGkxyYSm01uCU0rUxUBOzroOr2vOuM5qU9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773201;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g1icNU3MlHZ2KYiT1DXjE6+HA1FqpcFoLXKfSYemMgk=;
	b=fLO8kuw3xRyM4hisjz7b7C5Ni2S0G3PofljI9szAsPoaA+heDp4t3pIFD/+Vr1FByIMK
	 8d1QumLauZzkDyVOeYaxAfNS8itYN6/idAnipycaGdCYiEaCFdGwgafu00z/QFqmswkZ6
	 uVMnzDuoUge+Vafm8l+uewuOrB7kKVaSz4ZMNxmhdxJyzG0lFGK186csBHE556EepbZ07
	 a8DcrvadMGUe0iCBWQhc5pba9q/wcxEDe7ftyX6Dimi0JQKEnx+vxqjUXkgikiid6pPPE
	 OGQwrSsdk3O2ogQeeDd1YE5wgMoUAzjegLKaOin9/FYK6O8c3mRWFgEdrglHNRwykHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNrec+Op;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C783606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 23:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNrec+Op
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FDA91F0092B;
	Tue,  8 Dec 2026 23:40:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796773200;
	bh=g1icNU3MlHZ2KYiT1DXjE6+HA1FqpcFoLXKfSYemMgk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QNrec+OpSlslGqseaXnAxac2XHmJbKqlQpWJSzzO8YTnaaVJj9TvcJ1/Lfva6LNn+
	 ZtpfqBu6OXei5lBQBBSskc8uFpZJkAab5aLjWD1wKiSum1RqDgc0CRyEZKZfQ5xEep
	 oYZEvcrfZyWV6CdCYW+gZVCN2w+Xw+thI8dPSBARfAoN0jCtCcv85A07n15jGlndgz
	 uoK0gQ7uKWN8+9GqAbKzMH2NzDvDw9HIo3K9eN1qXc0N7oDFf3Bhb6A1aqWyOKikbJ
	 JG3Xhz10xS7lcPpxmXHTNw4gkALgyr8VlJ3sjUut8SqTaZLu7g9iX5j9VqnJS0Rux9
	 ghXZ0PD1q9Lwg==
Message-ID: <sashiko-outbox-257675@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 21/27] media: mali-vpu: handle fatal firmware error
Reply-To: sashiko-reviews@lists.linux.dev
To: "Charvi Mehta" <charvi.mehta@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261208175752.2626037-22-charvi.mehta@arm.com>
References: <20261208175752.2626037-1-charvi.mehta@arm.com>
 <20261208175752.2626037-22-charvi.mehta@arm.com>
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
Date: Tue, 08 Dec 2026 23:39:58 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] media: mali-vpu: mali_vpu_session_qbuf() misses set_error on
  -EPROTO
- [Medium] media: mali-vpu: treat transient EBUSY in fw_init() as fatal
  session error
- [Low] media: mali-vpu: unmarked sess->error write races with
  wait_pending()
- [Low] media: mali-vpu: unmarked pending_response_count-- races with
  wait
--

commit 3317e90fc1ba09168f161c5ecb3d429fd7ccf6d7
Author: Rath Sankaralingam <rath.sankaralingam@arm.com>

media: mali-vpu: handle fatal firmware error

This commit records the first fatal firmware error on a session, terminates
the scheduled session, marks both vb2 queues as failed, and rejects
subsequent buffer and streaming operations with that error.

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c b/dri=
vers/media/platform/arm/mali-vpu/mali-vpu-session.c
> index b0516a5e37cba..986f5300b8e85 100644
> --- a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c

[ ... ]

> @@ -290,6 +299,31 @@ static void mali_vpu_session_buffer_done(struct mali=
_vpu_session *sess,
>  	v4l2_m2m_buf_done(vbuf, state);
>  }
> =20
> +static void mali_vpu_session_set_error(struct mali_vpu_session *sess, in=
t error)
> +{
> +	struct vb2_queue *src_q;
> +	struct vb2_queue *dst_q;
> +
> +	lockdep_assert_held(&sess->lock);
> +
> +	if (sess->error)
> +		return;
> +
> +	sess->error =3D error;
> +	sess->fw_requested_state =3D MALI_VPU_FW_STATE_STOPPED;
> +	sess->fw_state =3D MALI_VPU_FW_STATE_STOPPED;
> +
> +	mali_vpu_sched_session_terminate(&sess->sched_sess, &sess->vpu_dev->sch=
ed);
> +
> +	src_q =3D v4l2_m2m_get_src_vq(sess->m2m_ctx);
> +	dst_q =3D v4l2_m2m_get_dst_vq(sess->m2m_ctx);
> +
> +	vb2_queue_error(src_q);
> +	vb2_queue_error(dst_q);
> +
> +	wake_up(&sess->fw_waitq);
> +}

[Severity: Low]
Should this store use WRITE_ONCE(sess->error, error)?

mali_vpu_session_wait_pending() drops sess->lock and reads sess->error
locklessly with READ_ONCE() inside wait_event_timeout().  When
mali_vpu_session_irq() concurrently calls mali_vpu_session_set_error(),
this plain write is a data race under KCSAN.

[ ... ]

> @@ -362,6 +397,7 @@ static int mali_vpu_session_wait_pending(struct mali_=
vpu_session *sess)
>  		mutex_unlock(&sess->lock);
> =20
>  		timeout =3D wait_event_timeout(sess->fw_waitq,
> +					     READ_ONCE(sess->error) ||
>  					     READ_ONCE(sess->fw_bin_state) !=3D
>  					     MALI_VPU_SESSION_FW_BIN_READY ||
>  					     !READ_ONCE(sess->fw.pending_response_count),

[Severity: Low]
Does the plain decrement of fw->pending_response_count in
mali_vpu_fw_parse_msg() race with this lockless READ_ONCE()?

While a waiter sleeps here without sess->lock, mali_vpu_session_irq() calls
mali_vpu_fw_parse_msg() under sess->lock and updates the counter with
fw->pending_response_count--.  Under KCSAN this is a data race; using
WRITE_ONCE() on the writer would pair with the READ_ONCE() here.

[ ... ]

> @@ -533,6 +573,9 @@ int mali_vpu_session_qbuf(struct mali_vpu_session *se=
ss, struct vb2_buffer *vb2_
>  			mali_vpu_session_get_port(sess, vb2_buf->type);
>  	int ret;
> =20
> +	if (sess->error)
> +		return sess->error;
> +
>  	if (!port->stream_requested ||
>  	    !mali_vpu_session_can_stream(sess) ||
>  	    sess->fw_state !=3D MALI_VPU_FW_STATE_RUNNING) {

[Severity: Medium]
Should mali_vpu_session_qbuf() call mali_vpu_session_set_error() when
mali_vpu_queue_buffer() returns -EPROTO?

mali_vpu_submit_deferred_bufs() treats -EPROTO from mali_vpu_queue_buffer()
as a fatal session error, but later in mali_vpu_session_qbuf() the direct
submission path returns ret without calling mali_vpu_session_set_error().
Its caller mali_vpu_vb2_buffer_queue() only marks that single buffer
VB2_BUF_STATE_ERROR.

If firmware corrupts the shared ring index during steady-state streaming,
sess->error stays 0, the LSID is not terminated, neither vb2 queue is
marked in error, and subsequent operations continue on an unusable ring.

[ ... ]

> @@ -655,8 +701,10 @@ int mali_vpu_session_prepare_streaming(struct mali_v=
pu_session *sess,
>  	if (sess->fw_bin_state =3D=3D MALI_VPU_SESSION_FW_BIN_READY &&
>  	    mali_vpu_session_can_stream(sess)) {
>  		ret =3D mali_vpu_session_fw_init(sess);
> -		if (ret)
> +		if (ret) {
> +			mali_vpu_session_set_error(sess, ret);
>  			goto err_rollback;
> +		}
>  	}

[Severity: Medium]
Can calling mali_vpu_session_set_error() unconditionally here permanently
poison a session on transient -EBUSY and violate the vb2_queue_error()
contract?

When another open session already owns LSID 0, mali_vpu_session_fw_init()
returns -EBUSY via mali_vpu_sched_switch_in().  Recording that in
sess->error (here and in mali_vpu_session_fw_bin_ready()) prevents the
contending session from retrying VIDIOC_STREAMON even after the active
session closes.

In addition, mali_vpu_session_set_error() calls vb2_queue_error() on both
queues before streaming has started.  Because vb2 only clears q->error in
vb2_streamoff() or on queue release, leaving it set here causes subsequent
QBUF/PREPARE_BUF calls to fail with -EIO until STREAMOFF or close.

Note that mali_vpu_session_fw_init() also enqueues MVE_REQUEST_CODE_JOB
before mali_vpu_session_sched_activate() checks LSID ownership, so making
-EBUSY retryable would also need LSID acquisition before sending the job
(or resetting firmware state on -EBUSY), and mali_vpu_session_set_error()
should only call vb2_queue_error() on queues that are streaming.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208175752.2626=
037-1-charvi.mehta@arm.com?part=3D21
