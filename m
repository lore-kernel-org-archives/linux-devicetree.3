Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771912;
	b=5OvBbNHD8NaBDSBJuPwk+JXm3ii6NxcCyYA8Hu3zttEsFOX6KnxpEz27ed21JYwobsBT
	 BqMnE+tzkanex6lO/IO4U86cFAnRgEa4wgucwhAJbgouX9i9BCheQSaKkUN3FNQWN80gv
	 g8HJgSLJX+Qv5rLiYH81x6uPqcdLMVj+CZPxCUzdRStFWWLle9Sl6OHR1vSv5HpaQTJdb
	 EPXF7HrhPrHlaUcuXJq+i9/BQ08gFJJRZtnSYKr9U1OFVJbGzqxeo4fbpVSbaLq/mef1Y
	 bEKnetGU832y6WOTQMQ56Ze57CzGqJCxABQTSxK45fGCFaA4O9DWNimr6N0AmJtazJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771912;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TnT990xS3WiCqIugaKFFzOGhDg+NNwqrIe9/rPOH0Pc=;
	b=IrDqWgEGy9jXqJnPw/Lre8Js+5AqkR15TxTKAFK+czMChr3ycC/ATZdNsWjSSr/lwYwf
	 f8OFGPdgqsdauSMmHNklYQ7bOi3OhXxZGZn9OpRFp5IHeHEx6AK0Xj6VbF9RGGrJc414z
	 ei+yG0USJ5uWblVkFBBNj3tpAQ3INakOcYihHrkHHAdYR+kWeMvRz7NczobJUQc4LeLTm
	 bE2n3woH4umTAQONFPwNzj7myapGimFu/Qxu/ToXnxL7DccNlLbWcViKCIVEfxSHWdvuJ
	 MlETFSFF4YfKJK0i/eH1mZbbtR2+Tz7oz/+eu7hSniaKXHQoZPMS/R5OenEe74A7Zow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JOa0KZ3c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E281606A33A
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 23:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JOa0KZ3c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B42CC1F0092B;
	Tue,  8 Dec 2026 23:18:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796771912;
	bh=TnT990xS3WiCqIugaKFFzOGhDg+NNwqrIe9/rPOH0Pc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JOa0KZ3czRqs+DT8F5qs8goSAYFCt7V+pbl2YdRM7CucNLlfPwXl7G9EVoC8W8SK7
	 3eiGynQCjduVA4iFPzEPFZEqwJhgLqO5lcKQedOM6SQb7gBFrZOTnmPSUIg+tHLGW4
	 g2+uWoKkMA9WAcgM0ZyT69psvDQMopCUnxSakYsNQwhiJOL9c1Dz0rRFg0udmHsPww
	 ITf5VZoUsKMPkFggz33Egs9jSmd8tvgW1QoPweQUvni1YsnqHIQebPj1L7Yc07VS8K
	 wTWiwvDvij+D8Jy/9tXmT1xIGT7PMAWmJA6BOHMt6TTXLVXv4/IcPgjI1awZzEj8yI
	 uivix+k1qRhwg==
Message-ID: <sashiko-outbox-257653@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 20/27] media: mali-vpu: handle firmware buffer
 exchange
Reply-To: sashiko-reviews@lists.linux.dev
To: "Charvi Mehta" <charvi.mehta@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261208175752.2626037-21-charvi.mehta@arm.com>
References: <20261208175752.2626037-1-charvi.mehta@arm.com>
 <20261208175752.2626037-21-charvi.mehta@arm.com>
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
Date: Tue, 08 Dec 2026 23:18:31 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] media: mali-vpu: in-flight buffers not untracked on streamoff
  or cleanup
- [High] media: mali-vpu: host->in_wpos published before syncing payload
  in mali_vpu_fw_write_msg()
- [High] media: mali-vpu: stale inflight buffer tracking across
  STREAMOFF
- [High] media: mali-vpu: mali_vpu_session_streamoff() skips fw flush on
  CAPTURE
- [High] media: mali-vpu: missing buffer untrack in
  mali_vpu_vb2_buffer_cleanup()
- [Medium] media: mali-vpu: update vb2 metadata before
  VB2_BUF_STATE_ACTIVE check
- [Low] media: mali-vpu: V4L2_BUF_FLAG_LAST set unconditionally on
  OUTPUT buffers
- [Low] media: mali-vpu: direct access to private vb2_buffer planes and
  state fields
- [Low] media: mali-vpu: unchecked buffer code direction in
  mali_vpu_fw_get_buffer()
--

commit af5cd2624078e337a7f780e60e85a5bbe6b17a01
Author: Rath Sankaralingam <rath.sankaralingam@arm.com>

media: mali-vpu: handle firmware buffer exchange

This commit implements submitting queued bitstream and frame buffers to
the VPU firmware using the v3 buffer protocol and completing vb2 buffers
when firmware returns them.

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.c b/driv=
ers/media/platform/arm/mali-vpu/mali-vpu-buffer.c
> index be5cb438e6713..15298e5a933b7 100644
> --- a/drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.c
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.c
[ ... ]
> @@ -76,6 +78,40 @@ bool mali_vpu_is_buffer_mapped(struct mali_vpu_buffer =
*vpu_buf)
>  	return (vpu_buf->planes[0].pages &&  vpu_buf->planes[0].pages->va);
>  }
[ ... ]
> +static int mali_vpu_buffer_update_bytesused_to_v4l2(struct mali_vpu_buff=
er *vpu_buf)
> +{
> +	struct vb2_buffer *vb2_buf =3D &vpu_buf->m2m_buf.vb.vb2_buf;
> +	u32 i;
[ ... ]
> +	for (i =3D 0; i < vpu_buf->nplanes; i++) {
> +		vb2_buf->planes[i].bytesused =3D
> +			vpu_buf->planes[i].payload_size + vpu_buf->planes[i].offset;
> +		vb2_buf->planes[i].data_offset =3D vpu_buf->planes[i].offset;
> +	}
> +
> +	return 0;
> +}

[Severity: Low]
Should this use vb2_set_plane_payload() instead of writing to the private
vb2_buf->planes[i].bytesused field directly?

mali_vpu_buffer_clear_bytesused() just above uses vb2_set_plane_payload(),
which checks and clamps against plane length.  Similarly,
mali_vpu_session_buffer_done() reads the private vb2_buf->state field
directly instead of relying on driver-owned buffer tracking.

> @@ -87,6 +123,25 @@ static void mali_vpu_buffer_update_flags_from_v4l2(st=
ruct vb2_buffer *vb2_buf)
>  		vpu_buf->flags |=3D MALI_VPU_BUFFER_EOS;
>  }
> =20
> +static void mali_vpu_buffer_update_flags_to_v4l2(struct mali_vpu_buffer =
*vpu_buf)
> +{
> +	struct vb2_v4l2_buffer *v4l2_buf =3D &vpu_buf->m2m_buf.vb;
> +
> +	v4l2_buf->flags &=3D ~(V4L2_BUF_FLAG_ERROR |
> +			     V4L2_BUF_FLAG_KEYFRAME |
> +			     V4L2_BUF_FLAG_LAST);
> +
> +	if (vpu_buf->flags & MALI_VPU_BUFFER_EOS)
> +		v4l2_buf->flags |=3D V4L2_BUF_FLAG_LAST;

[Severity: Low]
Should V4L2_BUF_FLAG_LAST be gated on V4L2_TYPE_IS_CAPTURE(vpu_buf->type)?

mali_vpu_convert_buffer_bitstream() sets MALI_VPU_BUFFER_EOS on returned
output buffers when MVE_BUFFER_BITSTREAM_FLAG_EOS is set, which leaks
V4L2_BUF_FLAG_LAST onto dequeued output buffers even though the V4L2
mem2mem codec specification defines it only for the capture queue.

[ ... ]

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c b/dr=
ivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c
> index 38f644054cb7f..ed7d0bf45ab37 100644
> --- a/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c
[ ... ]
> @@ -673,6 +678,166 @@ int mali_vpu_fw_send_state_change(struct mali_vpu_f=
w *fw, enum mali_vpu_fw_state
>  	return ret;
>  }
> =20
> +static struct mali_vpu_buffer *
> +mali_vpu_fw_resolve_returned_buffer(struct mali_vpu_fw *fw,
> +				    u64 host_handle,
> +				    enum v4l2_buf_type expected_type)
> +{
> +	struct mali_vpu_buffer *vpu_buf;
> +	u32 id;
> +
> +	if (!host_handle || host_handle > UINT_MAX)
> +		return ERR_PTR(-EPROTO);
> +
> +	id =3D host_handle;
> +
> +	vpu_buf =3D xa_load(&fw->inflight_buffers, id);
> +	if (!vpu_buf)
> +		return ERR_PTR(-EPROTO);
> +
> +	if (vpu_buf->fw_buffer_id !=3D id ||
> +	    vpu_buf->type !=3D expected_type ||
> +	    vpu_buf->attr !=3D MALI_VPU_BUF_ATTR_QUEUED)
> +		return ERR_PTR(-EPROTO);

[Severity: High]
Can fw->inflight_buffers retain dangling struct mali_vpu_buffer pointers
after VIDIOC_STREAMOFF?

mali_vpu_session_streamoff() returns without flushing queued buffers from
firmware, and mali_vpu_vb2_stop_streaming() completes them back to vb2
without removing them from fw->inflight_buffers or clearing fw_buffer_id
and attr.  If userspace then calls VIDIOC_REQBUFS(0) or VIDIOC_REMOVE_BUFS,
vb2 frees the buffer while firmware still holds it, causing a kernel heap
use-after-free when firmware later returns that host_handle.

If userspace instead re-queues the same buffers after VIDIOC_STREAMON,
mali_vpu_fw_track_buffer() rejects them with -EBUSY because fw_buffer_id
is still non-zero.  Even after later patches in this series add flush
handling on streamoff, the same window remains open if capture streamoff
runs during dynamic resolution change before sequence parameters trigger
the output flush.

[ ... ]

> +	switch (code) {
> +	case MVE_BUFFER_CODE_FRAME:
> +		if (size !=3D sizeof(fw_msg.frame) ||
> +		    (!fw_msg.frame.host_handle &&
> +		     !(fw_msg.frame.frame_flags & MVE_BUFFER_FRAME_FLAG_EOS)))
> +			return -EPROTO;
> +
> +		ret =3D mali_vpu_convert_buffer_frame(fw, msg, buf_type, &fw_msg.frame=
);
> +		if (ret)
> +			return ret;
> +		break;
> +	case MVE_BUFFER_CODE_BITSTREAM:
> +		if (size !=3D sizeof(fw_msg.bitstream) ||
> +		    (!fw_msg.bitstream.host_handle &&
> +		     !(fw_msg.bitstream.bitstream_flags & MVE_BUFFER_BITSTREAM_FLAG_EO=
S)))
> +			return -EPROTO;
> +
> +		ret =3D mali_vpu_convert_buffer_bitstream(fw, msg, buf_type,
> +							&fw_msg.bitstream);
> +		if (ret)
> +			return ret;
> +		break;

[Severity: Low]
Should mali_vpu_fw_get_buffer() verify that code matches buf_type?

mali_vpu_fw_send_buffer() pairs output buffers with
MVE_BUFFER_CODE_BITSTREAM and capture buffers with MVE_BUFFER_CODE_FRAME,
but on return either code is accepted for either ring as long as
host_handle resolves to expected_type.  A mismatched descriptor on the
output ring would be parsed as a bitstream buffer and return corrupted
capture metadata and flags instead of -EPROTO.

[ ... ]

> @@ -791,6 +972,131 @@ int mali_vpu_fw_parse_msg(struct mali_vpu_fw *fw, s=
truct mali_vpu_fw_msg *msg)
>  	return ret;
>  }
[ ... ]
> +static void mali_vpu_fw_untrack_buffer(struct mali_vpu_fw *fw,
> +				       struct mali_vpu_buffer *vpu_buf)
> +{
> +	void *entry;
> +
> +	if (!vpu_buf->fw_buffer_id)
> +		return;
> +
> +	entry =3D xa_erase(&fw->inflight_buffers, vpu_buf->fw_buffer_id);
> +	WARN_ON_ONCE(entry && entry !=3D vpu_buf);
> +
> +	vpu_buf->fw_buffer_id =3D 0;
> +}

[Severity: High]
Does mali_vpu_vb2_buffer_cleanup() need to untrack vpu_buf from
sess->fw.inflight_buffers before vb2 frees it?

mali_vpu_fw_untrack_buffer() is only called on write failure in
mali_vpu_fw_send_buffer(), so any buffer still tracked when
__vb2_queue_free() runs on VIDIOC_REQBUFS(0) or VIDIOC_REMOVE_BUFS leaves
a dangling pointer in fw->inflight_buffers and causes a slab
use-after-free if firmware later returns that buffer ID.  Untracking in
mali_vpu_vb2_buffer_cleanup() (guarded against file-close teardown where
sess->fw has already been destroyed) would ensure late firmware responses
safely fail with -EPROTO.

[ ... ]

> +	return mali_vpu_fw_write_msg(fw, host_page, mve_page, MVE_BUFFER_CODE_F=
RAME,
> +				     &mve_frame_buf, sizeof(mve_frame_buf));
> +}

[Severity: High]
Can non-coherent VPU hardware observe the updated host->in_wpos before
the frame or bitstream descriptor payload reaches DRAM?

mali_vpu_fw_write_msg() writes host->in_wpos before calling
dma_sync_single_for_device():

drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c:mali_vpu_fw_write_m=
sg() {
	...
	wpos =3D mali_vpu_fw_write32n(host->in_data, wpos, (const u32 *)&hdr, size=
of(hdr));
	wpos =3D mali_vpu_fw_write32n(host->in_data, wpos, (const u32 *)payload, s=
ize);

	dma_wmb();
	WRITE_ONCE(host->in_wpos, wpos);

	dma_sync_single_for_device(fw->dev, host_page->dma, sizeof(*host), DMA_TO_=
DEVICE);
}

Because host->in_wpos sits in cache line 0 ahead of host->in_data in
struct mve_comm_area_host, cleaning the page from low to high addresses
flushes in_wpos to DRAM before the descriptor payload in higher cache
lines.  Running firmware can then read stale or partial descriptors,
corrupting buffer addresses or sizes.  Syncing host->in_data before
writing and syncing host->in_wpos would close this window.

[ ... ]

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c b/dri=
vers/media/platform/arm/mali-vpu/mali-vpu-session.c
> index bfa2390c73ad4..b0516a5e37cba 100644
> --- a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
[ ... ]
> @@ -181,6 +182,13 @@ static int mali_vpu_queue_buffer(struct mali_vpu_ses=
sion *sess, struct mali_vpu_
>  			return ret;
>  	}
> =20
> +	/* put buf to fw q */
> +	fw_msg.code =3D MALI_VPU_FW_CODE_BUFFER;
> +	fw_msg.data.vpu_buf =3D vpu_buf;
> +	ret =3D mali_vpu_fw_send_buffer(&sess->fw, &fw_msg);
> +	if (ret)
> +		return ret;
> +
>  	return 0;
>  }

[Severity: High]
Can capture buffers handed to firmware here suffer DMA use-after-free on
VIDIOC_STREAMOFF followed by VIDIOC_REQBUFS(0)?

mali_vpu_session_streamoff() returns after mali_vpu_session_wait_pending()
on the raw capture queue without stopping firmware or flushing active
capture buffers, and mali_vpu_vb2_stop_streaming() immediately returns
them to vb2.  When VIDIOC_REQBUFS(0) then runs
mali_vpu_vb2_buffer_cleanup(), mali_vpu_lsid_flush_mmu() only issues an
unsynchronized write to MALI_VPU_REG_LSID_FLUSH_ALL before vb2 frees the
backing pages, allowing running VPU hardware to keep DMA-writing into
freed memory.

Later patches in this series add stop and flush for normal capture
streamoff, but the same early return without flush remains reachable
during dynamic resolution change between MALI_VPU_FW_CODE_ALLOC_PARAM and
MALI_VPU_FW_CODE_SEQUENCE_PARAMS.

[ ... ]

> @@ -256,6 +268,28 @@ static int mali_vpu_session_sched_activate(struct ma=
li_vpu_session *sess)
>  	return mali_vpu_sched_switch_in(&sess->sched_sess, &sess->vpu_dev->sche=
d);
>  }
> =20
> +static void mali_vpu_session_buffer_done(struct mali_vpu_session *sess,
> +					 struct mali_vpu_buffer *vpu_buf,
> +					 enum vb2_buffer_state state)
> +{
> +	struct vb2_v4l2_buffer *vbuf =3D &vpu_buf->m2m_buf.vb;
> +	struct vb2_buffer *vb2_buf =3D &vbuf->vb2_buf;
> +
> +	if (vb2_buf->state !=3D VB2_BUF_STATE_ACTIVE) {
> +		dev_dbg(sess->vpu_dev->dev,
> +			"ignore returned buffer. type=3D%u index=3D%u vb2_state=3D%u\n",
> +			vpu_buf->type, vb2_buf->index, vb2_buf->state);
> +		return;
> +	}
> +
> +	if (V4L2_TYPE_IS_OUTPUT(vpu_buf->type))
> +		v4l2_m2m_src_buf_remove_by_buf(sess->m2m_ctx, vbuf);
> +	else
> +		v4l2_m2m_dst_buf_remove_by_buf(sess->m2m_ctx, vbuf);
> +
> +	v4l2_m2m_buf_done(vbuf, state);
> +}

[Severity: High]
Can the vb2_buf->state check here race with __enqueue_in_driver() after
VIDIOC_STREAMOFF leaves a buffer tracked in fw->inflight_buffers?

mali_vpu_vb2_stop_streaming() removes buffers from rdy_queue (poisoning
m2m_buf.list) without untracking them from fw->inflight_buffers.  When
userspace later re-queues a buffer, __enqueue_in_driver() sets
VB2_BUF_STATE_ACTIVE under sess->vq_lock before
mali_vpu_vb2_buffer_queue() acquires sess->lock and re-links the buffer:

CPU0 (QBUF after STREAMON)        CPU1 (mali_vpu_session_irq)
lock(&sess->vq_lock)              lock(&sess->lock)
__enqueue_in_driver()
  vb->state =3D VB2_BUF_STATE_ACTIVE
                                  mali_vpu_fw_resolve_returned_buffer()
                                  mali_vpu_session_buffer_done()
                                    vb2_buf->state =3D=3D VB2_BUF_STATE_ACT=
IVE
                                    v4l2_m2m_dst_buf_remove_by_buf()
                                      list_del(&b->list) <-- poisoned list
  mali_vpu_vb2_buffer_queue()
    lock(&sess->lock)

Removing the unlinked buffer crashes on the poisoned list_head and
underflows q_ctx->num_rdy.  Even if CPU0 wins the race, stale
fw_buffer_id or attr causes -EBUSY or -EPROTO errors.

> @@ -270,6 +304,22 @@ static int mali_vpu_session_handle_fw_msg(struct mal=
i_vpu_session *sess,
>  		 * switch-out scheduling.
>  		 */
>  		return 0;
> +	case MALI_VPU_FW_CODE_BUFFER: {
> +		struct mali_vpu_buffer *vpu_buf =3D fw_msg->data.vpu_buf;
> +		enum vb2_buffer_state state;
> +
> +		dev_dbg(sess->vpu_dev->dev,
> +			"firmware rsp: Buffer. type=3D%u, len=3D[%u, %u, %u], flags=3D0x%08x,=
 eos=3D%u",
> +			vpu_buf->type, vpu_buf->planes[0].payload_size,
> +			vpu_buf->planes[1].payload_size, vpu_buf->planes[2].payload_size,
> +			vpu_buf->flags, (vpu_buf->flags & MALI_VPU_BUFFER_EOS) !=3D 0);
> +
> +		state =3D mali_vpu_buffer_update_info_to_v4l2(vpu_buf);
> +
> +		mali_vpu_session_buffer_done(sess, vpu_buf, state);
> +
> +		return 0;
> +	}

[Severity: Medium]
Does calling mali_vpu_buffer_update_info_to_v4l2() before
mali_vpu_session_buffer_done() mutate non-active vb2 buffers?

If firmware returns a buffer after mali_vpu_vb2_stop_streaming() has
already completed it back to vb2, mali_vpu_buffer_update_info_to_v4l2()
overwrites timestamp, bytesused, data_offset, and flags while holding only
sess->lock (not sess->vq_lock), before mali_vpu_session_buffer_done()
checks vb2_buf->state !=3D VB2_BUF_STATE_ACTIVE and ignores the buffer.
This data-races with concurrent vb2 ioctls and corrupts buffer metadata;
checking the buffer state before updating V4L2 fields (or moving the
update into mali_vpu_session_buffer_done() after the check) would avoid it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208175752.2626=
037-1-charvi.mehta@arm.com?part=3D20
