Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796774222;
	b=TDEntACyMaeiYhC1djXxlGVC/g6yc5mJm41vQsebj6iusZFHFRIzBKPoZ6Hpr4cJXgJt
	 gxTxYS1JHi9hNiKHaP6+D6/G3fmtJ+qydGUNIg79WjpxLGdhg1dB9WKwznkeNlidxEYJn
	 vo7yJY7uOYCJDMPmn5LNSLcVj5FXYUT12ELbt6cGXy2LiFQxAWKfwC3INnrM4H9L5KI6F
	 NuS+hWZ5V89CkEDgONdn5tm5ln0ju/gA9z8p8kv//Idw9sH5Mgddlp0ux6NxmjLhYu+Bc
	 l3KIVDsvhuQ3CQ6A6nIS0UpWBFOQBvb8JZdxZsEzL29ng6BJTjPlTwIf2F+XkK5aHkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774222;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ia9UzVtb9GhSR8WV3fEX3hVrz/nlYhWTGj+VM14Hh3g=;
	b=ER/KG1J9LpNPDSDraxFUaXcVYSN2f3DbJB3S5AC2rMDpTWIkhRPPCDmpTJoq3O5qErEN
	 4dacwFqtoDH35gYyp1iSOzfPVTaOFNhdWer0C+XdVoPdMrhDLMQrIOhZIbo9EYcSBRQ8B
	 J7pWxvGY1LEWFthW+pRN3MA8ZGzPFEZTrwaq+XXmTVLA1eKNR7Ob/auDcE+TyJfRIl6Yp
	 KGMst9jFHcc8ZtdDc84X+vOCXSKPSXQIDvBbzRZNFI0dlksYncMBZk6RTCQkws7CGo40G
	 UEQuNtVQi/czUHSvgF0cpxeHNv3Pw6TpX+SjbLNvl4oA2cnkiprWDaUjLkboaCS6hJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oekWqWjE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01CDC606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 23:57:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oekWqWjE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DA5C1F00936;
	Tue,  8 Dec 2026 23:57:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796774221;
	bh=Ia9UzVtb9GhSR8WV3fEX3hVrz/nlYhWTGj+VM14Hh3g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oekWqWjEJYnRAy7+iJ2bVWlOEbaMVXxsfyfaKDLvgGSWCLKeceF+LPpRk2OyNe2Sy
	 F5iGe+kJFbGXulxAvCZPlW+QjmlqbDtqWofQqSxZqmmYGrRkFb4TlTy3P2zm9cqxRL
	 0zyv96TDrL0AHzDHm4yGJi7x8igRKhC3/sVuQebUst6+NdUNZMKC2LMNkhvpNxjhAc
	 BWbd5TjmR0Wm/0DlSRTvsD9n/4PwuDBfeJawZdPGrhIGph1vbUm1DtNKc0a11Ibr6f
	 y+LSH9JN7d6sKGkBr/aTXPx+7AXNqsun4U3IJevlWmXpBqpTuDXGuCen4xTI99tns5
	 mUyEzEmqhGMPg==
Message-ID: <sashiko-outbox-257695@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 22/27] media: mali-vpu: propagate buffer metadata
Reply-To: sashiko-reviews@lists.linux.dev
To: "Charvi Mehta" <charvi.mehta@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261208175752.2626037-23-charvi.mehta@arm.com>
References: <20261208175752.2626037-1-charvi.mehta@arm.com>
 <20261208175752.2626037-23-charvi.mehta@arm.com>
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
Date: Tue, 08 Dec 2026 23:57:01 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] media: mali-vpu: vb2_buf state race in
  mali_vpu_session_buffer_done()
- [Medium] media: mali-vpu: stale ts_metadata entries shadow newer
  OUTPUT metadata
- [Medium] media: mali-vpu: fixed 32-slot ts_metadata ring drops
  in-flight metadata
- [Low] media: mali-vpu: deferred OUTPUT buffers pollute ts_metadata
  before queuing
- [Low] media: mali-vpu: duplicate port and stream-state helpers in
  session and vb2
--

commit 631269f5d1feccef29f2b0548ee93ff12ce61fd3
Author: Charvi Mehta <charvi.mehta@arm.com>

media: mali-vpu: propagate buffer metadata

This commit caches OUTPUT timestamp-source flags and timecodes across
firmware processing to restore them on matching CAPTURE buffers, reports
the returned field layout on CAPTURE buffers, and tracks independent
sequence counters for the OUTPUT and CAPTURE queues.

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c b/dri=
vers/media/platform/arm/mali-vpu/mali-vpu-session.c
> index 986f5300b8e85..71e560af88a52 100644
> --- a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c

[ ... ]

> @@ -277,12 +281,65 @@ static int mali_vpu_session_sched_activate(struct m=
ali_vpu_session *sess)
>  	return mali_vpu_sched_switch_in(&sess->sched_sess, &sess->vpu_dev->sche=
d);
>  }
> =20
> +static void mali_vpu_session_store_ts_metadata(struct mali_vpu_session *=
sess,
> +					       const struct vb2_v4l2_buffer *vbuf)
> +{
> +	struct mali_vpu_ts_metadata *metadata;
> +
> +	if (sess->ts_metadata_idx >=3D ARRAY_SIZE(sess->ts_metadata))
> +		sess->ts_metadata_idx =3D 0;
> +
> +	metadata =3D &sess->ts_metadata[sess->ts_metadata_idx++];
> +	metadata->timestamp =3D vbuf->vb2_buf.timestamp;
> +	metadata->flags =3D vbuf->flags & MALI_VPU_TS_METADATA_FLAGS;
> +	metadata->valid =3D true;
> +	metadata->timecode =3D vbuf->timecode;
> +}
> +
> +static void mali_vpu_session_restore_ts_metadata(struct mali_vpu_session=
 *sess,
> +						 struct vb2_v4l2_buffer *vbuf)
> +{
> +	u64 timestamp =3D vbuf->vb2_buf.timestamp;
> +	u32 i;
> +
> +	/*
> +	 * Matching the auxiliary metadata by timestamp is ambiguous when
> +	 * OUTPUT buffers have duplicate timestamps: timecode and timestamp-
> +	 * source flags may be restored from a different OUTPUT buffer.
> +	 *
> +	 * The timestamp itself is returned independently through firmware.
> +	 * Unique association tags require reliable metadata lifetime tracking.
> +	 */
> +
> +	vbuf->flags &=3D ~MALI_VPU_TS_METADATA_FLAGS;
> +
> +	for (i =3D 0; i < ARRAY_SIZE(sess->ts_metadata); i++) {
> +		struct mali_vpu_ts_metadata *metadata =3D &sess->ts_metadata[i];
> +
> +		if (!metadata->valid || metadata->timestamp !=3D timestamp)
> +			continue;
> +
> +		vbuf->flags |=3D metadata->flags;
> +		if (metadata->flags & V4L2_BUF_FLAG_TIMECODE)
> +			vbuf->timecode =3D metadata->timecode;
> +
> +		return;
> +	}
> +}

[Severity: Medium]
Can stale entries in ts_metadata shadow newer OUTPUT metadata?

mali_vpu_session_store_ts_metadata() always appends to the next slot without
updating an existing entry for the same timestamp, and
mali_vpu_session_restore_ts_metadata() scans from index 0 without
invalidating consumed entries.  During a decoder seek (OUTPUT streamoff and
streamon while CAPTURE stays streaming), mali_vpu_vb2_unprepare_streaming()
does not reset ts_metadata because dst_port.stream_requested is still true.
Post-seek OUTPUT buffers that reuse timestamps with new timecode or
timestamp-source flags are written to higher indices, so lookups keep
returning the stale pre-seek entry until ts_metadata_idx wraps around.

Lookup precedence also flips between oldest-first and newest-first once
ts_metadata_idx wraps past 0, and multi-slice OUTPUT buffers sharing a
timestamp consume multiple cache slots instead of updating in place.

[ ... ]

>  static void mali_vpu_session_buffer_done(struct mali_vpu_session *sess,
>  					 struct mali_vpu_buffer *vpu_buf,
>  					 enum vb2_buffer_state state)
>  {
>  	struct vb2_v4l2_buffer *vbuf =3D &vpu_buf->m2m_buf.vb;
>  	struct vb2_buffer *vb2_buf =3D &vbuf->vb2_buf;
> +	struct mali_vpu_port *port;
> =20
>  	if (vb2_buf->state !=3D VB2_BUF_STATE_ACTIVE) {
>  		dev_dbg(sess->vpu_dev->dev,
> @@ -291,6 +348,14 @@ static void mali_vpu_session_buffer_done(struct mali=
_vpu_session *sess,
>  		return;
>  	}
> =20
> +	port =3D V4L2_TYPE_IS_OUTPUT(vpu_buf->type) ? &sess->src_port : &sess->=
dst_port;
> +
> +	vbuf->sequence =3D port->sequence++;
> +	if (V4L2_TYPE_IS_CAPTURE(vpu_buf->type)) {
> +		vbuf->field =3D vpu_buf->field;
> +		mali_vpu_session_restore_ts_metadata(sess, vbuf);
> +	}
> +
>  	if (V4L2_TYPE_IS_OUTPUT(vpu_buf->type))
>  		v4l2_m2m_src_buf_remove_by_buf(sess->m2m_ctx, vbuf);
>  	else

[Severity: High]
Can mali_vpu_session_buffer_done() race with a buffer being requeued after
CAPTURE streamoff?

mali_vpu_session_streamoff() returns without stopping or flushing firmware
for the CAPTURE queue, while mali_vpu_vb2_stop_streaming() removes the
buffers from sess->m2m_ctx and completes them.  When userspace requeues one
of those buffers and restarts CAPTURE streaming, __enqueue_in_driver() sets
vb->state to VB2_BUF_STATE_ACTIVE under sess->vq_lock before
mali_vpu_vb2_buffer_queue() acquires sess->lock and re-adds it to m2m_ctx:

CPU0 (VIDIOC_STREAMON)            CPU1 (IRQ worker)
----------------------            -----------------
__enqueue_in_driver()             mali_vpu_session_irq()
  /* holds sess->vq_lock */         mutex_lock(&sess->lock)
  vb->state =3D VB2_BUF_STATE_ACTIVE
  mali_vpu_vb2_buffer_queue()
    mutex_lock(&sess->lock)         mali_vpu_session_handle_fw_msg()
      /* blocks */                    mali_vpu_buffer_update_info_to_v4l2()
                                      mali_vpu_session_buffer_done()
                                        /* sees VB2_BUF_STATE_ACTIVE */
                                        v4l2_m2m_dst_buf_remove_by_buf()
                                          list_del(&b->list) <-- LIST_POISON

Because mali_vpu_session_irq() never holds sess->vq_lock, the check against
VB2_BUF_STATE_ACTIVE observes the requeued buffer before it is on m2m_ctx,
writes the new sequence/field/timestamp metadata, and calls list_del() on
the entry already removed in stop_streaming(), crashing on LIST_POISON and
underflowing q_ctx->num_rdy.  mali_vpu_buffer_update_info_to_v4l2() also
mutates vb2_buf timestamp, plane payload info, and flags before the state
check.

[ ... ]

> @@ -580,6 +645,10 @@ int mali_vpu_session_qbuf(struct mali_vpu_session *s=
ess, struct vb2_buffer *vb2_
>  	    !mali_vpu_session_can_stream(sess) ||
>  	    sess->fw_state !=3D MALI_VPU_FW_STATE_RUNNING) {
>  		vpu_buf->attr =3D MALI_VPU_BUF_ATTR_DEFERRED;
> +
> +		if (V4L2_TYPE_IS_OUTPUT(vb2_buf->type))
> +			mali_vpu_session_store_ts_metadata(sess, v4l2_buf);
> +
>  		return 0;
>  	}

[Severity: Low]
Should deferred OUTPUT buffers store ts_metadata before
mali_vpu_queue_buffer() succeeds?

If mali_vpu_submit_deferred_bufs_for_queue() later fails to queue the buffer
and completes it with VB2_BUF_STATE_ERROR, its unused metadata remains in
sess->ts_metadata and advances ts_metadata_idx, which can evict live entries
or shadow future buffers with the same timestamp.  Storing metadata only
after mali_vpu_queue_buffer() succeeds would handle both the immediate and
deferred paths and remove the duplicate call here.

[ ... ]

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h b/dri=
vers/media/platform/arm/mali-vpu/mali-vpu-session.h
> index 2392f26837191..7cb59c3a61cae 100644
> --- a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h

[ ... ]

> @@ -116,6 +134,8 @@ struct mali_vpu_session {
>  	struct mutex			vq_lock;	/* Serialise queue ioctls */
>  	struct mutex			lock;		/* Protects session state */
>  	u32				min_buffers_required;
> +	struct mali_vpu_ts_metadata	ts_metadata[VIDEO_MAX_FRAME];
> +	u32				ts_metadata_idx;

[Severity: Medium]
Can a fixed VIDEO_MAX_FRAME ring overwrite metadata for frames still in
flight?

Because firmware returns OUTPUT buffers before producing decoded CAPTURE
frames and mali_vpu_session_can_stream() allows decoder OUTPUT streaming
before CAPTURE starts, userspace can dequeue and recycle more than 32 OUTPUT
buffers while earlier frames remain buffered in firmware.  When those
CAPTURE frames eventually complete, mali_vpu_session_restore_ts_metadata()
clears MALI_VPU_TS_METADATA_FLAGS, finds no match, and silently drops the
timecode and timestamp-source flags.

[ ... ]

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-vb2.c b/drivers=
/media/platform/arm/mali-vpu/mali-vpu-vb2.c
> index 610da79f4ff45..935493e095170 100644
> --- a/drivers/media/platform/arm/mali-vpu/mali-vpu-vb2.c
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-vb2.c
> @@ -152,6 +152,9 @@ static void mali_vpu_vb2_unprepare_streaming(struct v=
b2_queue *q)
> =20
>  	if (!vb2_start_streaming_called(q))
>  		v4l2_m2m_update_stop_streaming_state(sess->m2m_ctx, q);
> +
> +	if (!sess->src_port.stream_requested && !sess->dst_port.stream_requeste=
d)
> +		mali_vpu_session_reset_ts_metadata(sess);
>  }

[Severity: Low]
Could this reset live inside mali-vpu-session.c using
mali_vpu_both_ports_unrequested() instead of checking port state here and
exporting mali_vpu_session_reset_ts_metadata()?  Similarly,
mali_vpu_session_buffer_done() open-codes mali_vpu_session_get_port().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208175752.2626=
037-1-charvi.mehta@arm.com?part=3D22
