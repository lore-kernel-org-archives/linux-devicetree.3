Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778323;
	b=YcG3C5o/Hv14+yTnZUUjbbP/GmdeZjMRU4qzbMPBVHfAJwqdmO4mlOkNq8Xk9Y2o1V1N
	 p0BEaWXiqzT/2h9N+ryf7Z5CAvvX7ZHO41rVW9GWD3BPBwlSP2U3XK0S0NQrsUN9nv3rv
	 iPs+A3jtBcBPRAjqHPU0RyEDW4YeVQh7Au2Wrd9CfBdnnW3Mj7yTFKOc3PfmT94CZTBPP
	 5V+7lqpYTQ9LnJozax0sxtUCL8qxK+y+XooCMGRX38AOxxGnz4XXTjK9kZGKfI8tEhull
	 thxIH84iZ2REC0z6gmxG8Zeg6QQA3vzpPlqd71GSaEwWGKKIsPeC5N8XQush5iTZhEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778323;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AKDcjQVAxr8Tte4cwGJRoCij4XWWXDnlGbV0eqmQ8xI=;
	b=NhFIfgXPAvxBhpJcqvhs0bogW5DccukG71igP3h8ubR5XyfGEN6Uvqr+ZQ82NWxmULIH
	 QyVFBiCs83UiqT8z38mm/EDqzD/AclkONBRCQN9EwiDLFH8Z0Bk1xcf7OGfc8vnp/F1pr
	 JWhPKMrdxitfH3/LEQ+IjjdzqOXwbaZdaWDH4BnRBps2vH824Svrl54YXqb346U/upzVU
	 x8HxT82hYJA/GRthn4E4u2rxQj4xyHYt1jjqwOWKe5AfXZB9O7wrC+oS09NXvgVfECT+i
	 MC8IKgCXH5vAQybY8p20QpzjepLZIRDx42KMXmmlDLI5wbgRmVxAolXRa/K5rKxrj5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gMhZWx66;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2279606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 01:05:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gMhZWx66
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DC701F0092B;
	Wed,  9 Dec 2026 01:05:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778323;
	bh=AKDcjQVAxr8Tte4cwGJRoCij4XWWXDnlGbV0eqmQ8xI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gMhZWx664m9IvJZheqdSEWXRMhwkZIDepk8VciWeibX4QXK8eLj5JLJ7KPmqi/ynZ
	 lt6ghVt6wbaYHB++dRsVOmEMDEx484UlwoYRITiAJvaC2tlNDVbjPNBW1m9PTEiMHU
	 22Y64/t4OwdQC/YGMbo/Rx6BXD8l0jFj+Xexq2LM2vF5ovG2Vc0uRz4xE3W3zLIhjd
	 n3zYSopfw4OmkiA+SoQmaKaRwgeneJ2IMlRfOO12duNTrtj2jc5Eyvs1WYABKIPI6A
	 l41ptQhZB+G6DOQIrbayo9+stKmgkIE8yiiisFMDcZsKyXsv3RgsyA3P2vA08mGuXE
	 4cy6FBzKpDRbw==
Message-ID: <sashiko-outbox-257751@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 26/27] media: mali-vpu: add stateful decoder state
 machine
Reply-To: sashiko-reviews@lists.linux.dev
To: "Charvi Mehta" <charvi.mehta@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261208175752.2626037-27-charvi.mehta@arm.com>
References: <20261208175752.2626037-1-charvi.mehta@arm.com>
 <20261208175752.2626037-27-charvi.mehta@arm.com>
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
Date: Wed, 09 Dec 2026 01:05:22 +0000

Thank you for your contribution! Sashiko AI review found 15 potential
issues to consider:
- [Critical] media: mali-vpu: UAF on CAPTURE STREAMOFF before DRC
  SEQUENCE_PARAMS
- [High] media: mali-vpu: post-drain OUTPUT streamoff moves STOPPED to
  INITIALIZATION
- [High] media: mali-vpu: OUTPUT streamoff in FIRST_SOURCE_CHANGE
  transitions to RESET
- [High] media: mali-vpu: mali_vpu_session_qbuf() submits OUTPUT buffers
  in STOPPED
- [High] media: mali-vpu: CMD_STOP and OUTPUT EOS ignored during DRC
- [High] media: mali-vpu: defer OUTPUT buffers in post-drain and
  drain-DRC STOPPED
- [Medium] media: mali-vpu: CMD_START accepted before LAST CAPTURE
  buffer is dequeued
- [Medium] media: mali-vpu: mali_vpu_decoder_cmd() ignores fatal
  sess->error
- [Medium] media: mali-vpu: CMD_START exits DRC before OUTPUT_FLUSH
  completes
- [Medium] media: mali-vpu: guard deferred OUTPUT submit during DRAIN
  and pending GO
- [Medium] media: mali-vpu: check sess->error and state before START
  deferred submit
- [Medium] media: mali-vpu: drain-DRC substate leaked on second
  ALLOC_PARAM in STOPPED
- [Medium] media: mali-vpu: implicit EOS ignored outside STREAMING and
  DRAIN states
- [Medium] media: mali-vpu: premature state update before wait_pending()
  in streamoff
- [Medium] media: mali-vpu: v4l2_m2m_buf_done() before EOS event races
  with DQEVENT
--

commit 1688cd2ff204c59c3bbf66ea72701d62fe1c3ac7
Author: Shobhit Pandey <shobhit.pandey@arm.com>

media: mali-vpu: add stateful decoder state machine

This commit replaces the decoder drc_pending flag with an explicit session
state machine covering queue STREAMON/STREAMOFF, decoder START/STOP
commands, EOS draining, and dynamic resolution changes.

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-dec.c b/drivers=
/media/platform/arm/mali-vpu/mali-vpu-dec.c
> index 2a77db023ce17..80009f6e205e5 100644
> --- a/drivers/media/platform/arm/mali-vpu/mali-vpu-dec.c
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-dec.c

[ ... ]

> @@ -34,11 +38,37 @@ int mali_vpu_decoder_cmd(struct file *filp, void *pri=
v, struct v4l2_decoder_cmd
> =20
>  	switch (cmd->cmd) {
>  	case V4L2_DEC_CMD_STOP:
> -		ret =3D mali_vpu_session_fw_send_eos(sess);
> +		if (sess->sess_state.state =3D=3D MALI_VPU_STATE_DRAIN ||
> +		    (sess->sess_state.sub_state & MALI_VPU_DEC_SUB_DRAIN_DRC)) {
> +			ret =3D -EBUSY;
> +			break;
> +		} else if (sess->sess_state.state =3D=3D MALI_VPU_STATE_STREAMING) {
> +			ret =3D mali_vpu_session_fw_send_eos(sess);
> +			if (!ret)
> +				ret =3D mali_vpu_dec_update_state(sess, MALI_VPU_STATE_DRAIN);
> +		}
>  		break;

[Severity: Medium]
Should mali_vpu_decoder_cmd() check sess->error after taking sess->lock?

mali_vpu_session_set_error() terminates the LSID and sets sess->error
without clearing vb2 q->streaming or changing sess->sess_state.state.
Without an early sess->error check, V4L2_DEC_CMD_STOP on a failed session
returns -EBUSY or 0 outside STREAMING, and V4L2_DEC_CMD_START returns 0
while still calling mali_vpu_submit_deferred_bufs() (which calls
mali_vpu_sched_send_irq() on the terminated session) and mutating state.

[Severity: High]
Does V4L2_DEC_CMD_STOP silently drop drain requests during a mid-stream
dynamic resolution change?

When firmware sends MALI_VPU_FW_CODE_ALLOC_PARAM and moves the session to
MALI_VPU_DEC_STATE_DYNAMIC_RESOLUTION_CHANGE, neither branch in
V4L2_DEC_CMD_STOP matches, so ret stays 0 without sending EOS or recording
a pending drain.  Userspace sees STOP succeed, reconfigures CAPTURE, and
then blocks indefinitely waiting for an EOS that will never arrive.

Likewise, mali_vpu_session_handle_fw_msg() only handles implicit
MALI_VPU_BUFFER_EOS on OUTPUT buffers in MALI_VPU_STATE_STREAMING, dropping
implicit EOS tracking during MALI_VPU_DEC_STATE_DYNAMIC_RESOLUTION_CHANGE.

>  	case V4L2_DEC_CMD_START:
> -		vb2_clear_last_buffer_dequeued(v4l2_m2m_get_dst_vq(sess->m2m_ctx));
> -		ret =3D 0;
> +		if (sess->sess_state.state =3D=3D MALI_VPU_STATE_DRAIN ||
> +		    (sess->sess_state.sub_state & MALI_VPU_DEC_SUB_DRAIN_DRC)) {
> +			ret =3D -EBUSY;
> +			break;
> +		}
> +
> +		if (!vb2_is_streaming(src_q) || !vb2_is_streaming(dst_q)) {
> +			ret =3D -EINVAL;
> +			break;
> +		}
> +
> +		ret =3D mali_vpu_submit_deferred_bufs(sess);
> +		if (ret)
> +			break;
> +
> +		ret =3D mali_vpu_dec_update_state(sess, MALI_VPU_STATE_STREAMING);
> +		if (ret)
> +			break;
> +
> +		vb2_clear_last_buffer_dequeued(dst_q);
>  		break;

[Severity: Medium]
Can V4L2_DEC_CMD_START clear dst_q->last_buffer_dequeued before userspace
dequeues the V4L2_BUF_FLAG_LAST CAPTURE buffer?

mali_vpu_session_handle_fw_msg() moves DRAIN to STOPPED as soon as firmware
returns the EOS CAPTURE buffer, before VIDIOC_DQBUF runs.  If userspace
issues V4L2_DEC_CMD_START in that window, vb2_clear_last_buffer_dequeued()
runs while the flag is still false; when userspace then dequeues the LAST
buffer, vb2_dqbuf() sets last_buffer_dequeued =3D true and subsequent
VIDIOC_DQBUF calls on the resumed stream fail with -EPIPE.

[Severity: Medium]
Can V4L2_DEC_CMD_START exit MALI_VPU_DEC_STATE_DYNAMIC_RESOLUTION_CHANGE
before MALI_VPU_FW_CODE_OUTPUT_FLUSH completes?

Because mali_vpu_dec_allow_state_change() permits
DYNAMIC_RESOLUTION_CHANGE -> STREAMING, a START command between
MALI_VPU_FW_CODE_ALLOC_PARAM and MALI_VPU_FW_CODE_OUTPUT_FLUSH moves the
state back to STREAMING.  When OUTPUT_FLUSH then arrives, is_drc is false
so V4L2_EVENT_SOURCE_CHANGE is dropped, and new CAPTURE buffers can be
submitted to firmware before OUTPUT_FLUSHED in violation of the MVE v3
protocol.

[Severity: Medium]
Should V4L2_DEC_CMD_START validate sess->error and the state transition
before calling mali_vpu_submit_deferred_bufs()?

Calling mali_vpu_submit_deferred_bufs() first submits deferred buffers and
unconditionally invokes mali_vpu_sched_send_irq() before
mali_vpu_dec_update_state() confirms that transitioning to STREAMING is
allowed, and without checking sess->error on a terminated session.

[ ... ]

> +int mali_vpu_dec_state_change_streamoff(struct mali_vpu_session *sess, e=
num v4l2_buf_type type)
> +{
> +	enum mali_vpu_sess_state new_state;
> +
> +	if (V4L2_TYPE_IS_OUTPUT(type)) {
> +		switch (sess->sess_state.state) {
> +		case MALI_VPU_STATE_STOPPED:
> +			new_state =3D MALI_VPU_STATE_INITIALIZATION;
> +			break;

[Severity: High]
Does OUTPUT STREAMOFF in MALI_VPU_STATE_STOPPED miss the post-drain case
where CAPTURE is still streaming?

After drain completion, the session is in MALI_VPU_STATE_STOPPED with
sess->dst_port.stream_requested still true, and mali-vpu-state.h documents
STOPPED -> RESET for OUTPUT STREAMOFF in that state.  Transitioning to
INITIALIZATION instead causes the next OUTPUT STREAMON to enter STOPPED
rather than STREAMING while both queues are active, so later
V4L2_DEC_CMD_STOP calls silently return 0 and mid-stream ALLOC_PARAM enters
FIRST_SOURCE_CHANGE.

> +		case MALI_VPU_STATE_STREAMING:
> +		case MALI_VPU_STATE_DRAIN:
> +			new_state =3D MALI_VPU_STATE_RESET;
> +			break;
> +		case MALI_VPU_DEC_STATE_DYNAMIC_RESOLUTION_CHANGE:
> +		case MALI_VPU_DEC_STATE_FIRST_SOURCE_CHANGE:
> +			new_state =3D MALI_VPU_STATE_RESET;
> +			break;

[Severity: High]
Should OUTPUT STREAMOFF in MALI_VPU_DEC_STATE_FIRST_SOURCE_CHANGE return to
MALI_VPU_STATE_INITIALIZATION instead of MALI_VPU_STATE_RESET?

CAPTURE is not streaming in FIRST_SOURCE_CHANGE, so neither queue is
streaming after OUTPUT STREAMOFF (mali_vpu_dec_allow_state_change() also
omits INITIALIZATION as a target from FIRST_SOURCE_CHANGE).  Moving to
RESET causes a subsequent OUTPUT STREAMON to jump directly to STREAMING,
turning the next ALLOC_PARAM into DYNAMIC_RESOLUTION_CHANGE where CAPTURE
STREAMON leaves the session stuck bouncing every CAPTURE buffer back with
V4L2_BUF_FLAG_LAST.

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c b/dri=
vers/media/platform/arm/mali-vpu/mali-vpu-session.c
> index 86f89e78bcf40..269c35059126a 100644
> --- a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
> @@ -317,7 +317,7 @@ static int mali_vpu_submit_deferred_bufs_for_queue(st=
ruct mali_vpu_session *sess
>  	return 0;
>  }
> =20
> -static int mali_vpu_submit_deferred_bufs(struct mali_vpu_session *sess)
> +int mali_vpu_submit_deferred_bufs(struct mali_vpu_session *sess)

[Severity: Medium]
Can mali_vpu_submit_deferred_bufs() submit deferred OUTPUT buffers during
MALI_VPU_STATE_DRAIN when firmware confirms RUNNING?

If V4L2_DEC_CMD_STOP arrives after mali_vpu_session_fw_init() requests
RUNNING but before MALI_VPU_FW_CODE_STATE_CHANGE(RUNNING) returns,
mali_vpu_session_fw_send_eos() writes the EOS marker into fw->buf_in_host
ahead of already-deferred OUTPUT buffers and enters DRAIN.  When RUNNING
confirmation then arrives, mali_vpu_submit_deferred_bufs_for_queue() lacks
the MALI_VPU_STATE_DRAIN guard for OUTPUT buffers, submitting both pre-EOS
and post-EOS deferred buffers after the EOS marker.

[ ... ]

> @@ -435,10 +435,13 @@ static void mali_vpu_session_buffer_done(struct mal=
i_vpu_session *sess,
>  	else
>  		v4l2_m2m_dst_buf_remove_by_buf(sess->m2m_ctx, vbuf);
> =20
> -	/* Queue EOS before making the final CAPTURE buffer readable. */
> +	/* Check LAST before giving the buffer back to vb2. */
>  	notify_eos =3D V4L2_TYPE_IS_CAPTURE(vpu_buf->type) &&
>  		     (vbuf->flags & V4L2_BUF_FLAG_LAST) &&
> -		     !sess->drc_pending;
> +		     sess->sess_state.state !=3D MALI_VPU_DEC_STATE_DYNAMIC_RESOLUTION=
_CHANGE &&
> +		     !(sess->sess_state.sub_state & MALI_VPU_DEC_SUB_DRAIN_DRC);
> +
> +	v4l2_m2m_buf_done(vbuf, state);
> =20
>  	if (notify_eos) {
>  		const struct v4l2_event event =3D {
> @@ -447,8 +450,6 @@ static void mali_vpu_session_buffer_done(struct mali_=
vpu_session *sess,
> =20
>  		v4l2_event_queue_fh(&sess->fh, &event);
>  	}
> -
> -	v4l2_m2m_buf_done(vbuf, state);
>  }

[Severity: Medium]
Does moving v4l2_m2m_buf_done() ahead of v4l2_event_queue_fh() introduce a
race with VIDIOC_DQEVENT?

This reverses the ordering from commit "media: mali-vpu: add decoder EOS
and DRC handling".  Because video_device::lock is unset, VIDIOC_DQBUF and
VIDIOC_DQEVENT do not acquire sess->lock:

CPU0 (irq work)                   CPU1 (userspace)
mali_vpu_session_buffer_done()
  v4l2_m2m_buf_done(vbuf, state)
    wake_up(&dst_q->done_wq)
                                  VIDIOC_DQBUF -> gets LAST buffer
                                  VIDIOC_DQEVENT (non-blocking)
                                    returns -ENOENT  <-- EOS not queued yet
  v4l2_event_queue_fh(EOS)

Userspace woken by the V4L2_BUF_FLAG_LAST buffer can observe -ENOENT from
VIDIOC_DQEVENT and fail to identify the EOS sequence.

[ ... ]

> @@ -504,7 +506,20 @@ static int mali_vpu_session_handle_fw_msg(struct mal=
i_vpu_session *sess,
>  		state =3D mali_vpu_buffer_update_info_to_v4l2(vpu_buf);
> =20
>  		mali_vpu_session_buffer_done(sess, vpu_buf, state);
> -
> +		if (vpu_buf->flags & MALI_VPU_BUFFER_EOS) {
> +			if (V4L2_TYPE_IS_OUTPUT(vpu_buf->type) &&
> +			    sess->sess_state.state =3D=3D MALI_VPU_STATE_STREAMING) {
> +				ret =3D mali_vpu_dec_update_state(sess, MALI_VPU_STATE_DRAIN);
> +				if (ret)
> +					return ret;
> +			} else if (V4L2_TYPE_IS_CAPTURE(vpu_buf->type) &&
> +				   sess->sess_state.state =3D=3D MALI_VPU_STATE_DRAIN &&
> +				   !(sess->sess_state.sub_state & MALI_VPU_DEC_SUB_DRAIN_DRC)) {
> +				ret =3D mali_vpu_dec_update_state(sess, MALI_VPU_STATE_STOPPED);
> +				if (ret)
> +					return ret;
> +			}
> +		}
>  		return 0;
>  	}

[Severity: Medium]
Can an implicit MALI_VPU_BUFFER_EOS leave sess->sess_state.state stuck in
MALI_VPU_STATE_STREAMING after V4L2_EVENT_EOS is delivered?

If an OUTPUT buffer with EOS is returned while CAPTURE is not yet streaming
(STOPPED or FIRST_SOURCE_CHANGE) or during DYNAMIC_RESOLUTION_CHANGE, the
OUTPUT EOS branch is skipped.  Once CAPTURE streams in STREAMING, the final
CAPTURE buffer with MALI_VPU_BUFFER_EOS emits V4L2_BUF_FLAG_LAST and
V4L2_EVENT_EOS, but the CAPTURE branch requires MALI_VPU_STATE_DRAIN and
never moves the session to MALI_VPU_STATE_STOPPED.

[ ... ]

> @@ -547,16 +562,41 @@ static int mali_vpu_session_handle_fw_msg(struct ma=
li_vpu_session *sess,

[ ... ]

>  	case MALI_VPU_FW_CODE_ALLOC_PARAM:
>  		ret =3D mali_vpu_session_update_capture_format(sess, fw_msg->data.allo=
c_params);
> -		if (!ret)
> -			sess->drc_pending =3D true;
> +		if (ret)
> +			return ret;
> +
> +		switch (sess->sess_state.state) {
> +		case MALI_VPU_STATE_STREAMING:
> +			ret =3D
> +			mali_vpu_dec_update_state(sess,
> +						  MALI_VPU_DEC_STATE_DYNAMIC_RESOLUTION_CHANGE);
> +			break;
> +		case MALI_VPU_STATE_STOPPED:
> +			ret =3D mali_vpu_dec_update_state(sess,
> +							MALI_VPU_DEC_STATE_FIRST_SOURCE_CHANGE);
> +			break;

[Severity: Medium]
Can a second MALI_VPU_FW_CODE_ALLOC_PARAM during a drain-time DRC leak
MALI_VPU_DEC_SUB_DRAIN_DRC_MASK into MALI_VPU_STATE_STREAMING?

After CAPTURE STREAMOFF during a drain-time DRC, the session is in
MALI_VPU_STATE_STOPPED with MALI_VPU_DEC_SUB_DRAIN_DRC_MASK preserved and
firmware still running.  If another ALLOC_PARAM arrives before CAPTURE
STREAMON, this moves state to FIRST_SOURCE_CHANGE; CAPTURE STREAMON then
transitions to STREAMING instead of DRAIN, and
mali_vpu_session_prepare_streaming() skips mali_vpu_dec_reset_sub_state(),
causing subsequent CMD_STOP/CMD_START calls to fail with -EBUSY and
suppressing V4L2_EVENT_EOS.

[ ... ]

> @@ -821,7 +863,9 @@ int mali_vpu_session_qbuf(struct mali_vpu_session *se=
ss, struct vb2_buffer *vb2_
> =20
>  	if (!port->stream_requested ||
>  	    !mali_vpu_session_can_stream(sess) ||
> -	    sess->fw_state !=3D MALI_VPU_FW_STATE_RUNNING) {
> +	    sess->fw_state !=3D MALI_VPU_FW_STATE_RUNNING ||
> +	    (V4L2_TYPE_IS_OUTPUT(vb2_buf->type) &&
> +	    sess->sess_state.state =3D=3D MALI_VPU_STATE_DRAIN)) {
>  		vpu_buf->attr =3D MALI_VPU_BUF_ATTR_DEFERRED;

[Severity: High]
Does mali_vpu_session_qbuf() submit OUTPUT buffers immediately in
post-drain MALI_VPU_STATE_STOPPED before V4L2_DEC_CMD_START?

Once firmware returns the final CAPTURE buffer with MALI_VPU_BUFFER_EOS,
state moves from DRAIN to STOPPED while both ports remain streaming and
fw_state stays RUNNING.  An OUTPUT buffer queued before V4L2_DEC_CMD_START
then bypasses this deferral check and is sent to firmware immediately,
resuming decoding prematurely and overtaking earlier buffers deferred
during DRAIN.

[Severity: High]
Should OUTPUT buffers also be deferred in post-drain and drain-DRC
MALI_VPU_STATE_STOPPED?

CAPTURE STREAMOFF during a drain-time DRC also enters STOPPED while
firmware stays RUNNING and MALI_VPU_DEC_SUB_DRAIN_DRC_MASK is set.
Submitting newly queued OUTPUT buffers immediately in that state overtakes
deferred buffers and, if firmware reports an ALLOC_PARAM from that data
while in STOPPED, mali_vpu_session_handle_fw_msg() wrongly enters
MALI_VPU_DEC_STATE_FIRST_SOURCE_CHANGE even when CAPTURE is streaming or a
drain-DRC is active.

[ ... ]

> @@ -986,16 +1048,30 @@ int mali_vpu_session_streamoff(struct mali_vpu_ses=
sion *sess, enum v4l2_buf_type
>  	if (sess->error)
>  		return 0;
> =20
> +	drain_drc_capture =3D mali_vpu_is_raw_q(sess, type) &&
> +			    sess->sess_state.state =3D=3D MALI_VPU_STATE_DRAIN &&
> +			    (sess->sess_state.sub_state & MALI_VPU_DEC_SUB_DRAIN_DRC_MASK) =
=3D=3D
> +			     MALI_VPU_DEC_SUB_DRAIN_DRC_MASK;
> +
> +	drc_capture =3D ((sess->sess_state.state =3D=3D MALI_VPU_DEC_STATE_DYNA=
MIC_RESOLUTION_CHANGE) ||
> +			drain_drc_capture) && mali_vpu_is_raw_q(sess, type);
> +
> +	ret =3D mali_vpu_dec_state_change_streamoff(sess, type);
> +	if (ret)
> +		goto err_session;
> +
>  	if (sess->fw_bin_state !=3D MALI_VPU_SESSION_FW_BIN_READY ||
> -	    !sess->sched_sess.lsid)
> +	    !sess->sched_sess.lsid) {
> +		/* When STREAMOFF occurs but there is no active FW session to stop or =
flush */
> +		if (!drc_capture)
> +			mali_vpu_dec_reset_sub_state(sess);
>  		return 0;
> +	}
> =20
> -	if (sess->drc_pending && sess->role =3D=3D MALI_VPU_DECODER &&
> -	    mali_vpu_is_raw_q(sess, type)) {
> +	if (drc_capture) {
>  		ret =3D mali_vpu_session_wait_pending(sess);
>  		if (ret)
>  			goto err_session;
> -
>  		return 0;
>  	}

[Severity: Critical]
Can CAPTURE STREAMOFF between MALI_VPU_FW_CODE_ALLOC_PARAM and
MALI_VPU_FW_CODE_SEQUENCE_PARAMS cause a use-after-free of struct
mali_vpu_buffer?

Unlike drain_drc_capture, drc_capture is set as soon as state is
MALI_VPU_DEC_STATE_DYNAMIC_RESOLUTION_CHANGE, without checking that
OUTPUT_FLUSH has been sent or completed.  Because ALLOC_PARAM transitions
to DYNAMIC_RESOLUTION_CHANGE before SEQUENCE_PARAMS sends OUTPUT_FLUSH,
pending_response_count can be 0:

CPU0 (irq work)                   CPU1 (userspace)
MALI_VPU_FW_CODE_ALLOC_PARAM
  state =3D DYNAMIC_RESOLUTION_CHANGE
                                  VIDIOC_STREAMOFF(CAPTURE)
                                    mali_vpu_session_streamoff()
                                      drc_capture =3D true
                                      wait_pending() -> 0 (count =3D=3D 0)
                                      return 0 (fw still RUNNING)
                                    mali_vpu_vb2_stop_streaming()
                                      v4l2_m2m_buf_done()
                                  VIDIOC_REQBUFS(CAPTURE, 0)
                                    kfree(vpu_buf)
MALI_VPU_FW_CODE_BUFFER
  mali_vpu_fw_resolve_returned_buffer()
    vpu_buf =3D xa_load(...)
    vpu_buf->fw_buffer_id         <-- use-after-free

The firmware can also continue DMA to unmapped CAPTURE pages while raw
pointers remain in fw->inflight_buffers.  Requiring OUTPUT_FLUSH to have
completed before setting drc_capture (as drain_drc_capture does) would
avoid skipping the firmware stop and flush.

[Severity: Medium]
Can calling mali_vpu_dec_state_change_streamoff() before
mali_vpu_session_wait_pending() and mali_vpu_session_fw_stop() corrupt
events and state for in-flight firmware messages?

mali_vpu_session_wait_pending() drops sess->lock while waiting, letting
mali_vpu_session_irq() process pre-STREAMOFF responses against the already
updated state:

CPU0 (userspace)                  CPU1 (irq work)
mali_vpu_session_streamoff()
  state =3D STOPPED (from DRC)
  mali_vpu_session_wait_pending()
    mutex_unlock(&sess->lock)
                                  mali_vpu_session_irq()
                                    mutex_lock(&sess->lock)
                                    MALI_VPU_FW_CODE_BUFFER (LAST)
                                      state !=3D DRC -> queues spurious EOS
                                    MALI_VPU_FW_CODE_OUTPUT_FLUSH
                                      is_drc =3D=3D false -> drops DRC event

On a normal CAPTURE STREAMOFF from STREAMING, an in-flight ALLOC_PARAM can
similarly see STOPPED, overwrite it to FIRST_SOURCE_CHANGE, and emit a
spurious V4L2_EVENT_SOURCE_CHANGE when OUTPUT_FLUSH returns.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208175752.2626=
037-1-charvi.mehta@arm.com?part=3D26
