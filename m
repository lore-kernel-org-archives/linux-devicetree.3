Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758184;
	b=mW85DZt8JTGvVbYfydTHn1E5xeHJnCE0G+O21RG28436A4sVgXCiaaUZwD3QqUbF+qpH
	 r/JiKK02XyBm1OPpBHpuGOo0K0mv0GOJY0XUFFX8Ty/dgJKO2rN2u0QJLPsYBbD5/ASfM
	 pbPNclNy6Qu9uxDmQVK44UsHap5tzfPNrlRGW5ZdiAsKsK1B/3bvsQjwQqE0fsxV5C4z7
	 4T1ETzgViV9ca0K6Kx3axVCx9TvvN1Ioaf8YjPe84hIY/2hT/TTeJLnnhnkVKYcyqrYb/
	 mG6uUow/LfQcm4l4InQDMe2vlP2/n0nUE9hIbI3Ws8zQeo67fOC9kEDKWhqU9qefSuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758184;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VBtY9OZr1RfhDcnYkH1tSJ0q/jIH+ZWXsGYtceydtw4=;
	b=yt4LkBBkB7yzLYWZCCH6DdnyAqagz8hp8n34ewZzZqq+d6bNfcBJW3CwgtMTmFpgo/NT
	 f329936DwTBQqcOLCzI+hFNjLqwMT6HywoFUwGPVM/uXPW5biHZ8TnSNLrStU7SrjkvHI
	 ZNA+neO78vjlYJS2VVp6jaf8UwwaFLawMfqDo4WLszEDegqHF7MViGIFIGcOfOnf4tyCu
	 LFZ00vtl3t4TQbKzDy27r4QQ6yVtqEL029d4S2voF8GYo8d4HtSMJoMk5x8bwe9sSuM10
	 NqMC/9zbYirKYpiS3OxYQMqU1EPtr1dGWvpGYVsBcGTz8i0wgq6JTdFXdPQoQ+k9UgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HTksM6Y+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF5A5606A333
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 19:29:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HTksM6Y+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 594361F00A04;
	Tue,  8 Dec 2026 19:29:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796758184;
	bh=VBtY9OZr1RfhDcnYkH1tSJ0q/jIH+ZWXsGYtceydtw4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HTksM6Y+IoYBtSh8vKTYa8RqCpK8cpqwJWXajW7K/C9e4LTVtvhRSZSOlq0WZ64PP
	 65sf6ozEKKEUmxC3VteL8oeSQCfoCu6cEvRNI+6jFbzKa3Md9GujGvpvvJNvP6/HAQ
	 Bjf7DBuBaqG3YI2S3c0ZpClYUbWBD3oYQzhbkHN4r5J2uAi0saCMmvGIz9+usp/CZY
	 NSnYE2kQpC2e4Q4cqs9qvSQ8kVPjLJt7VwEI6Ul5FKrS/yuhmsprHjEPOJ2ARq1rqP
	 mWozqUpIKCjcV2FvD1eMrVT3uEzTZBrXsEd2oDjUjLVgb2pqCJEjZniXcmqVaVmNbd
	 tZAMhxVdFlKSg==
Message-ID: <sashiko-outbox-257330@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 08/27] media: mali-vpu: register decoder
 minimum-buffer control
Reply-To: sashiko-reviews@lists.linux.dev
To: "Charvi Mehta" <charvi.mehta@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261208175752.2626037-9-charvi.mehta@arm.com>
References: <20261208175752.2626037-1-charvi.mehta@arm.com>
 <20261208175752.2626037-9-charvi.mehta@arm.com>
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
Date: Tue, 08 Dec 2026 19:29:43 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] media: mali-vpu: volatile V4L2_CID_MIN_BUFFERS_FOR_CAPTURE
  default mismatch
- [Medium] media: mali-vpu: raw v4l2_event_subscribe() used for
  V4L2_EVENT_SOURCE_CHANGE
- [Medium] media: mali-vpu: unvalidated sub->id in
  mali_vpu_subscribe_event()
--

commit ddbdd882f054f764dd0164194d58e2b07a216ef7
Author: Charvi Mehta <charvi.mehta@arm.com>

media: mali-vpu: register decoder minimum-buffer control

This commit registers a per-session V4L2 control handler for Mali VPU
decoder sessions to expose V4L2_CID_MIN_BUFFERS_FOR_CAPTURE as a volatile
read-only control, and adds event subscription handling for control,
end-of-stream, and source-change events.

[ ... ]

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-controls.c b/dr=
ivers/media/platform/arm/mali-vpu/mali-vpu-controls.c
> new file mode 100644
> index 0000000000000..4aaa6b523c27b
> --- /dev/null
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-controls.c
> @@ -0,0 +1,67 @@

[ ... ]

> +int mali_vpu_ctrls_init(struct mali_vpu_session *sess)
> +{
> +	struct v4l2_ctrl *ctrl;
> +	int ret;
> +
> +	if (sess->role !=3D MALI_VPU_DECODER)
> +		return -EINVAL;
> +
> +	ret =3D v4l2_ctrl_handler_init(&sess->ctrl_handler, 1);
> +	if (ret)
> +		return ret;
> +
> +	sess->ctrl_handler.lock =3D &sess->lock;
> +
> +	ctrl =3D v4l2_ctrl_new_std(&sess->ctrl_handler, &mali_vpu_ctrl_ops,
> +				 V4L2_CID_MIN_BUFFERS_FOR_CAPTURE, 1, 32, 1, 1);
> +	if (!ctrl || sess->ctrl_handler.error) {
> +		ret =3D sess->ctrl_handler.error ? sess->ctrl_handler.error : -EINVAL;
> +		v4l2_ctrl_handler_free(&sess->ctrl_handler);
> +		return ret;
> +	}
> +
> +	ctrl->flags |=3D V4L2_CTRL_FLAG_VOLATILE | V4L2_CTRL_FLAG_READ_ONLY;

[Severity: Medium]
Does initializing V4L2_CID_MIN_BUFFERS_FOR_CAPTURE with default 1 and
V4L2_CTRL_FLAG_VOLATILE create a mismatch with sess->min_buffers_required?

mali_vpu_session_init_dec() sets sess->min_buffers_required to 3 before
mali_vpu_ctrls_init() runs.  VIDIOC_G_CTRL returns 3, whereas
VIDIOC_QUERYCTRL and V4L2_EVENT_SUB_FL_SEND_INITIAL (which reads
ctrl->p_cur in fill_event()) report 1.

V4L2_CTRL_FLAG_VOLATILE also makes cluster_changed() suppress
V4L2_EVENT_CTRL_CH_VALUE notifications.  Passing
sess->min_buffers_required as the default, or dropping the volatile flag
and updating via __v4l2_ctrl_s_ctrl(), would keep them consistent.

[ ... ]

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c b/driver=
s/media/platform/arm/mali-vpu/mali-vpu-v4l2.c
> index 5cc44890c9528..2f3f39c500218 100644
> --- a/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c

[ ... ]

> @@ -337,6 +339,21 @@ static int mali_vpu_enum_framesizes(struct file *fil=
p, void *fh,
>  	return 0;
>  }
> =20
> +static int mali_vpu_subscribe_event(struct v4l2_fh *fh, const struct v4l=
2_event_subscription *sub)
> +{
> +	switch (sub->type) {
> +	case V4L2_EVENT_CTRL:
> +		return v4l2_ctrl_subscribe_event(fh, sub);
> +	case V4L2_EVENT_EOS:
> +		return v4l2_event_subscribe(fh, sub, 2, NULL);
> +	case V4L2_EVENT_SOURCE_CHANGE:
> +		return v4l2_event_subscribe(fh, sub, 2, NULL);

[Severity: Medium]
Should V4L2_EVENT_SOURCE_CHANGE use v4l2_src_change_event_subscribe()
instead of v4l2_event_subscribe(fh, sub, 2, NULL)?

With NULL ops, __v4l2_event_queue_fh() drops the oldest event on queue
overflow instead of merging its u.src_change.changes bitmask through
v4l2_event_src_ch_ops, so change flags can be lost if userspace falls
behind.

[Severity: Medium]
Can a local user exhaust kernel memory by calling VIDIOC_SUBSCRIBE_EVENT
with arbitrary non-zero sub->id values for V4L2_EVENT_EOS or
V4L2_EVENT_SOURCE_CHANGE?

Neither case rejects non-zero sub->id values, so each distinct id
allocates an unaccounted GFP_KERNEL subscription via kvzalloc_flex() and
appends it to fh->subscribed.  Until close, this allows unbounded memory
growth and O(N) scans under spin_lock_irqsave(&fh->vdev->fh_lock).

Rejecting sub->id !=3D 0 with -EINVAL for both events would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208175752.2626=
037-1-charvi.mehta@arm.com?part=3D8
