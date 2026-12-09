Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796775531;
	b=l0xHybwi00pxXlAaSs1H4ht0XFxEkrhRdyqRQHxYu2BVu31vnyM8BI3fB8QdaWgcYLzW
	 PNhFXMzY3i6va67M4E0Cy4SHMLlt2rfBErI/QUbH//Ei7TeG3Ex+iGEDGo5Q5uNUXJyD1
	 E93WnAHA8dDrYQal1T4OjAlG/mDhI0bSlk2D3eTzFjTuxBwuqPZCM9vRd6v2tN/jtpwSz
	 DbZIXq6kgdb/+xMGfECklGOAdWZ2PLA+4WMrOtAdnCsyLDCx1iRIO2HJFFrNRPAW5KTtE
	 c6TrcDztujYMOx1jMgeJ3wMJ9XXM+G0BxBLiD44zv7SKeLl9Td/wyOy7+ko7FJ5wkoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796775531;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DkNImK7mux7Mqu1d3EvCy8aU9Pm9PvodoqGcyttlOgE=;
	b=KmQ0XRQaq/3EOcrpf+7eys/i7w9ZyzDatSVqAJMXUn2GFGHP+KhjBP0RJToQcCYiFEjW
	 1lVLQTzA/XyT4ujdMk/PbM/2+uaz7vGOQTEUVbjrvHKtAqz1Fa7Qx+IPkEuwVRcIlqtbN
	 T75B9rFG2Emr+o6xFmYA9zGzwyF9m6b5rukNYaN4LAfCIUkO7fnPkRxWyGtGW0JOt1Lbz
	 KR7EjagSb+F8ZAKOedJNnE0aSl8LGWN2rTVCB8nYm2pfIRV1kmy7dyME3izhz0kza6coN
	 vkt8PsBWJyOAw3uqj0As4D1jjH/owCVLzdB7kn2FsiyYBoWxzfPoiOAig1y/W6aNbQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f8RvzOP/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E894C606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 00:18:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f8RvzOP/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C2261F0092B;
	Wed,  9 Dec 2026 00:18:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796775530;
	bh=DkNImK7mux7Mqu1d3EvCy8aU9Pm9PvodoqGcyttlOgE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f8RvzOP/7Q574MnU4tWyI/8aLueXpGZsCLd/FFMD6oo2fFkT4bio+NpfxZmjUwGo9
	 WjdKW/7G4a0W0ujvZoPWRANriKikJBwYDHCDcpFRLiC+KEivZiQce6kyCfLQdjUXEv
	 KMa8Uz/ZyOwJZ5f7ktn42ojgJhRrnq9RUI6/yv66yTsdAegRd/r8xwOuKYCzSzybUU
	 v7j//7f67DgoZZQdx56t9Zeg9T4vWAQoWUWNe/5O0D9ObCb0PUiDRT+DhhLTR+VOwA
	 S1leOHYCd7HmX4+YR/F/Hk/hhsyRdGw8rXiFaJ9Cv/lkdR2eCo55ur/QRl4Qkh1F5k
	 1z3Mz+7cE/eHg==
Message-ID: <sashiko-outbox-257707@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 23/27] media: mali-vpu: add decoder EOS and DRC
 handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Charvi Mehta" <charvi.mehta@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261208175752.2626037-24-charvi.mehta@arm.com>
References: <20261208175752.2626037-1-charvi.mehta@arm.com>
 <20261208175752.2626037-24-charvi.mehta@arm.com>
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
Date: Wed, 09 Dec 2026 00:18:49 +0000

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] media: mali-vpu: mali_vpu_session_fw_send_eos() races with fw
  load and GO
- [High] media: mali-vpu: CAPTURE STREAMOFF skips fw flush during DRC
  causing UAF
- [High] media: mali-vpu: UAF in streamoff when inflight buffers remain
  tracked
- [Medium] media: mali-vpu: mali_vpu_fw_write_msg() syncs in_wpos before
  in_data
- [Medium] media: mali-vpu: unvalidated firmware dimensions in capture
  format update
- [Medium] media: mali-vpu: SEQUENCE_PARAMS flush fails to emit
  source-change event
- [Medium] media: mali-vpu: CAPTURE STREAMON clears DRC state before
  flush completes
- [Medium] media: mali-vpu: qbuf() marks CAPTURE buffer LAST before DRC
  flush ends
- [Medium] media: mali-vpu: mali_vpu_decoder_cmd() ignores fatal
  sess->error
- [Medium] media: mali-vpu: mali_vpu_session_prepare_streaming() clears
  DRC state early
- [Medium] media: mali-vpu: stale DRC check in
  mali_vpu_session_streamoff()
- [Low] media: mali-vpu: unmarked pending_response_count updates race
  with READ_ONCE()
--

commit 6b02429de3541b2a3ed49c16e3ff5f7709a76687
Author: Shobhit Pandey <shobhit.pandey@arm.com>

media: mali-vpu: add decoder EOS and DRC handling

This commit adds decoder START/STOP command handling, firmware EOS and
queue flush messages, dynamic resolution change handling, and V4L2 EOS
and source-change events.  It also snapshots CAPTURE format and buffer
requirements across REQBUFS and CREATE_BUFS.

[ ... ]

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-dec.c b/drivers=
/media/platform/arm/mali-vpu/mali-vpu-dec.c
> index 75f7372933653..2a77db023ce17 100644
> --- a/drivers/media/platform/arm/mali-vpu/mali-vpu-dec.c
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-dec.c

[ ... ]

> @@ -15,4 +17,35 @@ void mali_vpu_session_init_dec(struct mali_vpu_session=
 *sess)
>  	sess->dst_port.supported_fmts =3D &variant_fmts->dec_dst_fmts;
> =20
>  	sess->min_buffers_required =3D 3;	/* For CAPTURE/dst queue */
> +	sess->drc_pending	=3D false;
> +}
> +
> +int mali_vpu_decoder_cmd(struct file *filp, void *priv, struct v4l2_deco=
der_cmd *cmd)
> +{
> +	struct mali_vpu_session *sess =3D mali_vpu_get_session(filp);
> +	int ret;
> +
> +	ret =3D v4l2_m2m_ioctl_try_decoder_cmd(filp, priv, cmd);
> +	if (ret)
> +		return ret;
> +
> +	mutex_lock(&sess->vq_lock);
> +	mutex_lock(&sess->lock);
> +
> +	switch (cmd->cmd) {
> +	case V4L2_DEC_CMD_STOP:
> +		ret =3D mali_vpu_session_fw_send_eos(sess);
> +		break;
> +	case V4L2_DEC_CMD_START:
> +		vb2_clear_last_buffer_dequeued(v4l2_m2m_get_dst_vq(sess->m2m_ctx));
> +		ret =3D 0;
> +		break;
> +	default:
> +		ret =3D -EINVAL;
> +		break;
> +	}
> +
> +	mutex_unlock(&sess->lock);
> +	mutex_unlock(&sess->vq_lock);
> +	return ret;
>  }

[Severity: Medium]
Should mali_vpu_decoder_cmd() check sess->error right after acquiring
sess->lock?

After a fatal firmware error terminates the session in
mali_vpu_session_set_error(), only V4L2_DEC_CMD_STOP reaches the
sess->error check inside mali_vpu_session_fw_send_eos().
V4L2_DEC_CMD_START clears last_buffer_dequeued and returns 0 on the dead
session instead of returning the recorded error.

[ ... ]

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c b/dr=
ivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c
> index ed7d0bf45ab37..a7c715244f0a7 100644
> --- a/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c
> @@ -678,6 +678,43 @@ int mali_vpu_fw_send_state_change(struct mali_vpu_fw=
 *fw, enum mali_vpu_fw_state
>  	return ret;
>  }
> =20
> +int mali_vpu_fw_send_flush_src(struct mali_vpu_fw *fw)
> +{
> +	int ret;
> +
> +	ret =3D mali_vpu_fw_write_msg(fw, &fw->msg_host, &fw->msg_mve, MVE_REQU=
EST_CODE_INPUT_FLUSH,
> +				    NULL, 0);
> +	if (!ret)
> +		fw->pending_response_count++;
> +
> +	return ret;
> +}
> +
> +int mali_vpu_fw_send_flush_dst(struct mali_vpu_fw *fw)
> +{
> +	int ret;
> +
> +	ret =3D mali_vpu_fw_write_msg(fw, &fw->msg_host, &fw->msg_mve, MVE_REQU=
EST_CODE_OUTPUT_FLUSH,
> +				    NULL, 0);
> +	if (!ret)
> +		fw->pending_response_count++;
> +
> +	return ret;
> +}
> +
> +int mali_vpu_fw_send_eos(struct mali_vpu_fw *fw)
> +{
> +	struct mve_buffer_bitstream bs_buffer =3D {
> +		.host_handle        =3D 0,
> +		.bitstream_buf_addr =3D MVE_MEM_REGION_PROTECTED_ADDR_BEGIN,
> +		.bitstream_flags    =3D MVE_BUFFER_BITSTREAM_FLAG_EOS,
> +	};
> +
> +	return mali_vpu_fw_write_msg(fw, &fw->buf_in_host, &fw->buf_in_mve,
> +				     MVE_BUFFER_CODE_BITSTREAM, &bs_buffer,
> +				     sizeof(bs_buffer));
> +}

[Severity: Medium]
Can mali_vpu_fw_write_msg() publish host->in_wpos before host->in_data on
non-coherent DMA platforms when these flush and EOS senders run against
active firmware?

Protocol pages are mapped with streaming DMA (DMA_BIDIRECTIONAL), and
struct mve_comm_area_host places in_wpos at offset 2 ahead of in_data:

drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c:mali_vpu_fw_write_m=
sg() {
	...
	dma_wmb();
	WRITE_ONCE(host->in_wpos, wpos);

	dma_sync_single_for_device(fw->dev, host_page->dma, sizeof(*host), DMA_TO_=
DEVICE);
}

On non-coherent ARM platforms, dma_wmb() does not clean caches and
dma_sync_single_for_device() cleans in ascending address order from
offset 0, so firmware polling in_wpos can see the new producer index
before the payload cache lines reach RAM and read stale data.  Syncing
host->in_data before updating and syncing host->in_wpos preserves the
ordering.

[ ... ]

> @@ -913,6 +966,37 @@ int mali_vpu_fw_parse_msg(struct mali_vpu_fw *fw, st=
ruct mali_vpu_fw_msg *msg)

[ ... ]

> +	case MVE_RESPONSE_CODE_INPUT_FLUSHED:
> +		msg->code =3D MALI_VPU_FW_CODE_INPUT_FLUSH;
> +
> +		if (fw->pending_response_count =3D=3D 0)
> +			return -EPROTO;
> +
> +		fw->pending_response_count--;
> +		break;
> +	case MVE_RESPONSE_CODE_OUTPUT_FLUSHED:
> +		msg->code =3D MALI_VPU_FW_CODE_OUTPUT_FLUSH;
> +
> +		if (fw->pending_response_count =3D=3D 0)
> +			return -EPROTO;
> +
> +		fw->pending_response_count--;
> +		break;

[Severity: Low]
Do these unmarked updates to fw->pending_response_count (and the
increments in mali_vpu_fw_send_flush_src() / mali_vpu_fw_send_flush_dst())
cause a KCSAN data race with mali_vpu_session_wait_pending()?

mali_vpu_session_wait_pending() drops sess->lock and reads
sess->fw.pending_response_count locklessly via READ_ONCE() inside
wait_event_timeout(), while the IRQ worker modifies it under sess->lock.
Pairing the concurrent writes with WRITE_ONCE() would match the
READ_ONCE().

[ ... ]

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c b/dri=
vers/media/platform/arm/mali-vpu/mali-vpu-session.c
> index 71e560af88a52..9d4aada0f467e 100644
> --- a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c

[ ... ]

> +int mali_vpu_session_fw_send_eos(struct mali_vpu_session *sess)
> +{
> +	int ret;
> +
> +	if (sess->error)
> +		return sess->error;
> +
> +	if (!mali_vpu_both_queues_streaming(sess))
> +		return -EINVAL;
> +
> +	ret =3D mali_vpu_fw_send_eos(&sess->fw);
> +	if (ret)
> +		return ret;
> +
> +	mali_vpu_sched_send_irq(&sess->sched_sess, &sess->vpu_dev->sched);
> +	return 0;
> +}

[Severity: High]
Can mali_vpu_session_fw_send_eos() put the EOS marker ahead of queued
OUTPUT buffers when V4L2_DEC_CMD_STOP arrives before firmware confirms
RUNNING?

mali_vpu_session_fw_init() sends MVE_REQUEST_CODE_GO and returns
immediately while sess->fw_state is still MALI_VPU_FW_STATE_STOPPED.
Until MALI_VPU_FW_CODE_STATE_CHANGE(RUNNING) arrives,
mali_vpu_session_qbuf() marks OUTPUT buffers MALI_VPU_BUF_ATTR_DEFERRED:

CPU0 (userspace)                  CPU1 (irq_work)
VIDIOC_STREAMON(OUTPUT/CAPTURE)
  mali_vpu_session_fw_init()
    send GO (fw_state =3D STOPPED)
VIDIOC_QBUF(OUTPUT)
  vpu_buf->attr =3D DEFERRED
VIDIOC_DECODER_CMD(STOP)
  mali_vpu_fw_send_eos()
    write EOS to buf_in_host
                                  MALI_VPU_FW_CODE_STATE_CHANGE(RUNNING)
                                    mali_vpu_submit_deferred_bufs()
                                      write OUTPUT buf after EOS  <-- inver=
ted

Firmware then sees EOS before the deferred bitstream buffers and drops
those frames.

Additionally, if V4L2_DEC_CMD_STOP arrives while the firmware binary is
still loading asynchronously (MALI_VPU_SESSION_FW_BIN_LOADING), sess->fw
is not constructed yet and mali_vpu_fw_write_msg() fails spuriously with
-EINVAL because host and mve ring pointers are NULL.

[ ... ]

> +static int
> +mali_vpu_session_update_capture_format(struct mali_vpu_session *sess,
> +				       const struct mali_vpu_fw_alloc_param alloc_params)
> +{
> +	struct v4l2_pix_format_mplane *src =3D &sess->src_port.curr_fmt.fmt.pix=
_mp;
> +	struct v4l2_pix_format_mplane *dst =3D &sess->dst_port.curr_fmt.fmt.pix=
_mp;
> +	int ret =3D 0;
> +
> +	src->width =3D alloc_params.width;
> +	src->height =3D alloc_params.height;
> +
> +	ret =3D v4l2_fill_pixfmt_mp(dst, dst->pixelformat, alloc_params.width,
> +				  alloc_params.height);
> +	if (!ret)
> +		sess->capture_dims_parsed =3D true;
> +
> +	return ret;
> +}

[Severity: Medium]
Should mali_vpu_session_update_capture_format() validate
alloc_params.width and alloc_params.height against zero and
variant->frmsz_caps.stepwise?

v4l2_fill_pixfmt_mp() returns 0 for 0x0 dimensions (leaving sizeimage at
0 and breaking later REQBUFS with -EINVAL instead of rejecting the
firmware message with -EPROTO) and for u16 values up to 65535x65535.
Once capture_dims_parsed is set, mali_vpu_try_format_common() overrides
the stepwise-clamped dimensions with dst_port.curr_fmt, exposing
out-of-range sizes to userspace and vb2 allocation.

Also, src->width and src->height are overwritten before
v4l2_fill_pixfmt_mp(dst, ...) succeeds.

[ ... ]

> +	case MALI_VPU_FW_CODE_OUTPUT_FLUSH:
> +		dev_dbg(sess->vpu_dev->dev, "fw rsp: Dst queue flushed\n");
> +		if (sess->role =3D=3D MALI_VPU_DECODER && sess->drc_pending)
> +			return mali_vpu_session_send_drc_event(sess);
> +
> +		return 0;
> +	case MALI_VPU_FW_CODE_ALLOC_PARAM:
> +		ret =3D mali_vpu_session_update_capture_format(sess, fw_msg->data.allo=
c_params);
> +		if (!ret)
> +			sess->drc_pending =3D true;
> +
> +		return ret;
> +	case MALI_VPU_FW_CODE_SEQUENCE_PARAMS: {
> +		struct vb2_queue *dst_q;
> +		u32 buffers_min;
> +
> +		buffers_min =3D fw_msg->data.seq_params.planar.buffers_min;
> +		dst_q =3D v4l2_m2m_get_dst_vq(sess->m2m_ctx);
> +
> +		if (!buffers_min || buffers_min > dst_q->max_num_buffers) {
> +			dev_err(sess->vpu_dev->dev,
> +				"invalid minimum buffer count %u, max is %u\n",
> +				buffers_min, dst_q->max_num_buffers);
> +			return -EPROTO;
> +		}
> +
> +		sess->min_buffers_required =3D buffers_min;
> +
> +		return mali_vpu_session_fw_send_flush(sess, false);
> +	}

[Severity: Medium]
Does MALI_VPU_FW_CODE_SEQUENCE_PARAMS fail to queue
V4L2_EVENT_SOURCE_CHANGE when sequence parameters change without a
preceding MALI_VPU_FW_CODE_ALLOC_PARAM?

As documented on struct mve_response_sequence_parameters, a change in
num_buffers_planar or interlace mode at the same resolution triggers an
output flush on its own.  Because only MALI_VPU_FW_CODE_ALLOC_PARAM sets
sess->drc_pending, MALI_VPU_FW_CODE_OUTPUT_FLUSH skips
mali_vpu_session_send_drc_event() and userspace is never told to
reallocate CAPTURE buffers, stalling decoding (and any flushed buffer
carrying EOS emits a spurious V4L2_EVENT_EOS in
mali_vpu_session_buffer_done()).

[ ... ]

> @@ -641,6 +771,22 @@ int mali_vpu_session_qbuf(struct mali_vpu_session *s=
ess, struct vb2_buffer *vb2_
>  	if (sess->error)
>  		return sess->error;
> =20
> +	/*
> +	 * After SEQUENCE_PARAMS and DRC fw has flushed the destination queue,
> +	 * but userspace can briefly requeue one of the returned buffer before
> +	 * it tears down the old destination buffer allocation with REQBUF(0).
> +	 * Do not give the requeued buffer back to fw as it belongs to pre DRC
> +	 * allocation which will be unmapped immediately afterwards.
> +	 */
> +	if (sess->drc_pending && sess->role =3D=3D MALI_VPU_DECODER &&
> +	    mali_vpu_is_raw_q(sess, vb2_buf->type) &&
> +	    port->stream_requested) {
> +		v4l2_buf->flags |=3D V4L2_BUF_FLAG_LAST;
> +		mali_vpu_session_buffer_done(sess, vpu_buf, VB2_BUF_STATE_DONE);
> +
> +		return 0;
> +	}

[Severity: Medium]
Can this mark a requeued CAPTURE buffer V4L2_BUF_FLAG_LAST before
firmware finishes flushing the remaining pre-DRC frames?

sess->drc_pending is set as soon as MALI_VPU_FW_CODE_ALLOC_PARAM is
handled, before MALI_VPU_FW_CODE_OUTPUT_FLUSH confirms all in-flight
pre-DRC frames have been returned.  Because userspace does not receive
V4L2_EVENT_SOURCE_CHANGE until OUTPUT_FLUSHED, a buffer requeued in that
window passes mali_vpu_vb2_buffer_prepare() and is immediately completed
here with V4L2_BUF_FLAG_LAST ahead of still-in-flight frames.  Once
dequeued, vb2 sets last_buffer_dequeued and __vb2_wait_for_done_vb()
returns -EPIPE on later DQBUF calls, dropping the remaining pre-DRC
frames.

[ ... ]

> @@ -779,6 +925,9 @@ int mali_vpu_session_prepare_streaming(struct mali_vp=
u_session *sess,
>  		}
>  	}
> =20
> +	if (sess->role =3D=3D MALI_VPU_DECODER && mali_vpu_is_raw_q(sess, type))
> +		sess->drc_pending =3D false;
> +
>  	port->sequence =3D 0;

[Severity: Medium]
Can clearing sess->drc_pending here race with an in-flight DRC
OUTPUT_FLUSH?

When OUTPUT starts streaming first, firmware can send ALLOC_PARAM and
SEQUENCE_PARAMS (which sends MVE_REQUEST_CODE_OUTPUT_FLUSH).  If
VIDIOC_STREAMON(CAPTURE) runs before MVE_RESPONSE_CODE_OUTPUT_FLUSHED
arrives, mali_vpu_session_fw_init() returns 0 immediately because
fw_state is already MALI_VPU_FW_STATE_RUNNING, without waiting for
pending responses.  Clearing drc_pending then lets vb2_start_streaming()
submit CAPTURE buffers while OUTPUT_FLUSH is still in flight, violating
the firmware protocol, and causes MALI_VPU_FW_CODE_OUTPUT_FLUSH to drop
V4L2_EVENT_SOURCE_CHANGE.

[Severity: Medium]
Does clearing sess->drc_pending unconditionally on CAPTURE STREAMON also
break clients that pre-allocate and pre-queue CAPTURE buffers before
OUTPUT parses the bitstream?

If userspace allocates and queues default-size (e.g. 640x480) CAPTURE
buffers before STREAMON(CAPTURE), and OUTPUT then parses a larger stream
(updating dst_port.curr_fmt and setting drc_pending), clearing
drc_pending here causes vb2_start_streaming() to pass those already
prepared undersized buffers to mali_vpu_session_qbuf() without hitting
the drc_pending LAST-flagged return path.
mali_vpu_buffer_set_frame_layout() rejects them with -EINVAL, completing
every pre-queued buffer with VB2_BUF_STATE_ERROR and no
V4L2_BUF_FLAG_LAST while VIDIOC_STREAMON(CAPTURE) still returns 0.

[ ... ]

> @@ -809,7 +958,8 @@ int mali_vpu_session_streamoff(struct mali_vpu_sessio=
n *sess, enum v4l2_buf_type
>  	    !sess->sched_sess.lsid)
>  		return 0;
> =20
> -	if (mali_vpu_is_raw_q(sess, type)) {
> +	if (sess->drc_pending && sess->role =3D=3D MALI_VPU_DECODER &&
> +	    mali_vpu_is_raw_q(sess, type)) {
>  		ret =3D mali_vpu_session_wait_pending(sess);
>  		if (ret)
>  			goto err_session;

[Severity: High]
Can CAPTURE STREAMOFF skip stopping and flushing firmware during DRC and
cause a use-after-free on struct mali_vpu_buffer?

MALI_VPU_FW_CODE_ALLOC_PARAM sets sess->drc_pending =3D true before the
separate MALI_VPU_FW_CODE_SEQUENCE_PARAMS message sends OUTPUT_FLUSH and
increments pending_response_count:

CPU0 (userspace)                  CPU1 (irq_work)
                                  MALI_VPU_FW_CODE_ALLOC_PARAM
                                    sess->drc_pending =3D true
VIDIOC_STREAMOFF(CAPTURE)
  mali_vpu_session_streamoff()
    drc_pending =3D=3D true
    wait_pending() (count =3D=3D 0)
    return 0 (fw still running)
  mali_vpu_vb2_stop_streaming()
    return CAPTURE bufs to vb2
VIDIOC_REQBUFS(CAPTURE, 0)
  mali_vpu_vb2_buffer_cleanup()
  vb2 frees struct mali_vpu_buffer
                                  MVE_RESPONSE_CODE_OUTPUT
                                    mali_vpu_fw_resolve_returned_buffer()
                                      xa_load(&fw->inflight_buffers, id)
                                      vpu_buf->fw_buffer_id  <-- use-after-=
free

Because fw->inflight_buffers still holds the buffer pointers and hardware
still has the buffer mapped, firmware can also DMA into freed pages
before returning the handle.

> @@ -821,7 +971,15 @@ int mali_vpu_session_streamoff(struct mali_vpu_sessi=
on *sess, enum v4l2_buf_type
>  	if (ret)
>  		goto err_session;
> =20
> -	return mali_vpu_session_wait_pending(sess);
> +	ret =3D mali_vpu_session_fw_send_flush(sess, V4L2_TYPE_IS_OUTPUT(type));
> +	if (ret)
> +		goto err_session;
> +
> +	ret =3D mali_vpu_session_wait_pending(sess);
> +	if (ret)
> +		goto err_session;
> +
> +	return 0;

[Severity: High]
Does mali_vpu_session_streamoff() leave dangling pointers in
fw->inflight_buffers if any buffer of the stopped queue is still tracked
when streamoff returns 0?

Neither mali_vpu_session_streamoff() nor mali_vpu_vb2_stop_streaming()
verifies that every buffer being returned to vb2 has
vpu_buf->fw_buffer_id =3D=3D 0, and mali_vpu_vb2_buffer_cleanup() unmaps the
MMU pages without erasing fw_buffer_id from fw->inflight_buffers.  If
any buffer remains tracked when streamoff completes (whether via the DRC
early-return window above or a flush that did not return every buffer),
REQBUFS(0) frees struct mali_vpu_buffer while fw->inflight_buffers still
points to it, causing a use-after-free in
mali_vpu_fw_resolve_returned_buffer().

[Severity: Medium]
Can mali_vpu_session_streamoff() emit a duplicate
V4L2_EVENT_SOURCE_CHANGE if DRC arrives while mali_vpu_session_fw_stop()
is waiting?

mali_vpu_session_fw_stop() drops sess->lock inside
mali_vpu_session_wait_pending(), and streamoff does not recheck
sess->drc_pending before sending OUTPUT_FLUSH:

CPU0 (userspace)                  CPU1 (irq_work)
VIDIOC_STREAMOFF(CAPTURE)
  drc_pending =3D=3D false
  mali_vpu_session_fw_stop()
    send STOP, unlock(sess->lock)
                                  ALLOC_PARAM -> drc_pending =3D true
                                  SEQUENCE_PARAMS -> send OUTPUT_FLUSH #1
                                  OUTPUT_FLUSHED #1 -> queue SRC_CHANGE #1
                                  STATE_CHANGE(STOPPED) -> wake_up
    lock(sess->lock), return 0
  send OUTPUT_FLUSH #2
                                  OUTPUT_FLUSHED #2
                                    drc_pending still true
                                    queue SRC_CHANGE #2  <-- duplicate

Because mali_vpu_subscribe_event() subscribes V4L2_EVENT_SOURCE_CHANGE
with 2 queue slots and no merge ops, both events are delivered to
userspace, leaving the client with a spurious resolution-change event.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208175752.2626=
037-1-charvi.mehta@arm.com?part=3D23
