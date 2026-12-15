Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342816;
	b=mdGUDsznNSC6Je6hlj2LbbZYWqnZjiTCxncZ7AsABzBKCvnIFGQZaamoDeeuOFwHPN+1
	 g/XCVCf2yqMRPqNhoY/1Sou3b1XFim1B1XF/kEK4RRdEq9xBTaw0iFak3q7wFcrwyh2/F
	 GfuelRq6hVk1LVvq74EA1v8Vi20hTFd12pmTtiH/hTwDilrHfLN7I5k8ru7HUwbWcZ4sl
	 i/0UwwGN15IxkaaaxYbiY+EYQvDWIBSa7V97Z5Vp4wP0HpH0tHqxs9W+07bFcyZz/GLUd
	 sELwZjFjsI9D+ob4XnBZ4azkvtvc/vO5+WioZJwUXhNkA98tl9PEYt8od2Ufwgg4PgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342816;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DMhTu33tw1D7pRdBMBlADIGgQfHTQz3vMpJ4OsjBQvM=;
	b=s6jpmxMnm73/aF553ZmdVH302Y36kiIOcpiNpwJjHYLylo4BblftX+C2SgwZwZcjfLVN
	 pkFbnnbdkS4XxBU2qFJpn1dmrGCQ+EQqQeDJL0XejsuKQiFjjvubRgRn+kZc35300xP/8
	 v8FEorODt1vCGb/zqfTHThsYW95msbU8tk3fSnwJEOM4NvCbsI8zKUai7VlP5dCCi4w95
	 sm0yOQQzgk5N/SzAgfv7sEh+AsL0H4GKrOSGbbzji7HTExZSleicqE2BEmu1XgcEKgAmz
	 WK5vScx6urM5YqTue9dSkkK2jhivX3tRlUXP768BPJVCgA+55LF/MQ09uau3ex4T00Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EM7s+KEE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAEB2606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EM7s+KEE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B5701F00936;
	Tue, 15 Dec 2026 13:53:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342816;
	bh=DMhTu33tw1D7pRdBMBlADIGgQfHTQz3vMpJ4OsjBQvM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EM7s+KEEjj/ex0F3ndinh/nfZsm7G+SUtkesP4QXA8yp6huKz6wJPShWeo6HaQeyZ
	 ujnJKixBB7lqlRl6tlVRlsugqYin+A0uwJmK++XzPBQTwrE5ecS7oZwHSxEyveyjyM
	 YzjZFJJwYBmB9fzhXPzHzjxWdP0gu8BZAz19XE8DvUgR2y5/x+KsMnj9TvYkF/6BWz
	 gpHswBVbbP3zhSHR6n4d2swQkt+ciMJLz7uh3cUGs6htWiAYk+BU4v5LbfLbA78EZV
	 iYT6mlKZ10CRXqDgDQ7HH3GwHNVzdDmXRCRCJF62rgzwlPxAlC0Q+ZK3k5nLO94+eg
	 gBaVQAQylAAYA==
Message-ID: <sashiko-outbox-270729@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 11/23] media: mali-c720: Add video capture nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anthony McGivern" <anthony.mcgivern@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261215-b4-initial-upstream-candidate-v2-11-b8bde344bd84@arm.com>
References: <20261215-b4-initial-upstream-candidate-v2-0-b8bde344bd84@arm.com>
 <20261215-b4-initial-upstream-candidate-v2-11-b8bde344bd84@arm.com>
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
Date: Tue, 15 Dec 2026 13:53:35 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] media: mali-c720: mali_c720_try_fmt() leaves pix_mp->flags
  uncleared
- [Medium] media: mali-c720: mali_c720_try_fmt() populates plane_fmt[1]
  with num_planes=3D1
- [Medium] media: mali-c720: release of buffer pool before q->streaming
  cleared
- [Medium] media: mali-c720: race between s_fmt and
  mali_c720_link_validate()
- [Medium] media: mali-c720: IRQ-off atomic MMIO polling in
  cap_dev_buffer_done()
- [Low] media: mali-c720: mali_c720_vb2_start_streaming() mixes guard()
  and goto
- [Low] media: mali-c720: redundant pm_runtime_mark_last_busy() call
--

commit b6aae4d3295a829108f4f21ba9abea97f2693c50
Author: Anthony McGivern <Anthony.McGivern@arm.com>

media: mali-c720: Add video capture nodes

This commit adds RGB and YUV video capture device nodes for the Mali-C720
FR0 output subdevice and wires per-capture-device buffer completion into
the context manager.

> diff --git a/drivers/media/platform/arm/mali-c720/mali-c720-capture.c b/d=
rivers/media/platform/arm/mali-c720/mali-c720-capture.c
> new file mode 100644
> index 0000000000000..f356c1127f4ed
> --- /dev/null
> +++ b/drivers/media/platform/arm/mali-c720/mali-c720-capture.c

[ ... ]

> +static int mali_c720_vb2_start_streaming(struct vb2_queue *q, unsigned i=
nt count)
> +{
> +	struct mali_c720_cap_dev *cap_dev =3D q->drv_priv;
> +	struct mali_c720 *mali_c720 =3D cap_dev->mali_c720;
> +	struct mali_c720_context *ctx =3D mali_c720_get_active_context(mali_c72=
0);
> +	int ret;
> +
> +	guard(mutex)(&mali_c720->device_lock);
> +
> +	if (!media_devnode_is_registered(mali_c720->media_dev.devnode)) {
> +		ret =3D -ENODEV;
> +		goto err_return_buffers;
> +	}

[Severity: Low]
This isn't a bug, but mali_c720_vb2_start_streaming() mixes guard(mutex)
with goto-based error unwinding.  The cleanup API convention is to either
use explicit mutex_lock()/mutex_unlock() with the goto labels or use
scope-based cleanup consistently within a function.

[ ... ]

> +static void mali_c720_vb2_stop_streaming(struct vb2_queue *q)
> +{
> +	struct mali_c720_cap_dev *cap_dev =3D q->drv_priv;
> +	struct mali_c720 *mali_c720 =3D cap_dev->mali_c720;
> +	struct mali_c720_context *ctx =3D mali_c720_get_active_context(mali_c72=
0);
> +	struct mali_c720_isp *isp =3D &mali_c720->isp;
> +	struct v4l2_subdev *isp_sd =3D &isp->mdev.sd;
> +
> +	guard(mutex)(&mali_c720->device_lock);
> +
> +	v4l2_subdev_disable_streams(isp_sd, MALI_C720_ISP_PAD_SOURCE_HV,
> +				    BIT(0));
> +	v4l2_subdev_disable_streams(cap_dev->src_sd, cap_dev->src_pad,
> +				    BIT(0));
> +	mali_c720_cap_dev_release_buffer_pool(cap_dev);
> +	mali_c720_cap_dev_return_buffers(cap_dev, VB2_BUF_STATE_ERROR);
> +
> +	mali_c720_free_context(ctx);
> +
> +	video_device_pipeline_stop(&cap_dev->vdev);

[Severity: Medium]
Can mali_c720_cap_dev_set_next_buffer() overwrite a sibling capture node's
live hardware buffer descriptor here?

__vb2_queue_cancel() clears q->streaming only after ops->stop_streaming()
returns.  In the window after mali_c720_vb2_stop_streaming() releases
pool->pool_id and drops mali_c720->device_lock, another thread can start
streaming on the sibling node and reuse that descriptor index:

CPU0 (stop FR0_YUV)                 CPU1 (start FR0_RGB)
__vb2_queue_cancel()
  mali_c720_vb2_stop_streaming()
    release_buffer_pool() (id 0)
    video_device_pipeline_stop()
    unlock(device_lock)
                                    reconfigure links, VIDIOC_STREAMON
                                    mali_c720_vb2_start_streaming()
                                      alloc buffer pool -> reuses id 0
                                      mali_c720_try_schedule_frame()
                                        set_next_buffer(FR0_RGB) -> id 0
                                        set_next_buffer(FR0_YUV)
                                          vb2_is_streaming() =3D=3D true
                                          update_buffer(NULL)
                                            <-- clears live id 0 desc
  q->streaming =3D 0

Because cap_dev->buffers.pool still holds the released pool_id and the
input list is empty, mali_c720_cap_dev_set_next_buffer() falls through to
mali_c720_ctx_mgr_update_buffer(ctx, pool, NULL, 0), zeroing the base
address of FR0_RGB's active descriptor.  Tracking a driver-owned streaming
flag under cap_dev->buffers.lock and clearing it before releasing the
buffer pool would close this window.

> +
> +	pm_runtime_put_autosuspend(mali_c720->dev);
> +	pm_runtime_mark_last_busy(mali_c720->dev);
> +}

[Severity: Low]
Is this pm_runtime_mark_last_busy() call redundant?

pm_runtime_put_autosuspend() already calls pm_runtime_mark_last_busy()
before dropping the runtime PM usage count, so calling it again afterwards
is unnecessary and happens after the reference has already been released.

[ ... ]

> +static void mali_c720_try_fmt(struct mali_c720_cap_dev *cap_dev,
> +			      struct v4l2_pix_format_mplane *pix_mp)
> +{

[ ... ]

> +	pix_mp->field =3D V4L2_FIELD_NONE;
> +	if (cfg->type & (MALI_C720_FORMAT_RGB | MALI_C720_FORMAT_YUV))
> +		pix_mp->colorspace =3D V4L2_COLORSPACE_SRGB;
> +	else
> +		pix_mp->colorspace =3D V4L2_COLORSPACE_RAW;

[Severity: Medium]
Should mali_c720_try_fmt() clear pix_mp->flags?

The V4L2 core only zeroes bytes after fmt.pix_mp.xfer_func in v4l_try_fmt()
and v4l_s_fmt(), leaving pix_mp->flags untouched for drivers to validate or
clear.  Without pix_mp->flags =3D 0, arbitrary or unsupported flag bits
passed by userspace are echoed back as accepted and persisted into
cap_dev->format.pix_mp by mali_c720_set_format().

[ ... ]

> +	/* Only contiguous multi-planar formats are supported. */
> +	pix_mp->num_planes =3D 1;
> +	memset(pix_mp->plane_fmt, 0, sizeof(pix_mp->plane_fmt));
> +
> +	y_plane =3D &pix_mp->plane_fmt[0];
> +	y_plane->bytesperline =3D clamp(requested_stride,
> +				      DIV_ROUND_UP(info->bpp[0] * pix_mp->width, 8),
> +				      65504U);
> +	y_plane->bytesperline =3D ALIGN(y_plane->bytesperline, 32);
> +	y_plane->sizeimage =3D y_plane->bytesperline * pix_mp->height;
> +
> +	for (i =3D 1; i < info->comp_planes; i++) {
> +		plane =3D &pix_mp->plane_fmt[i];
> +
> +		plane->bytesperline =3D y_plane->bytesperline;
> +		plane->sizeimage =3D DIV_ROUND_UP(plane->bytesperline * pix_mp->height,
> +						info->vdiv);
> +
> +		y_plane->sizeimage +=3D plane->sizeimage;
> +	}
> +}

[Severity: Medium]
Does this loop violate the V4L2 multi-planar UAPI by populating
pix_mp->plane_fmt[1] while pix_mp->num_planes is 1?

For contiguous multi-component formats such as V4L2_PIX_FMT_NV12 (the
fr0-yuv default), num_planes is 1 and only plane_fmt[0] is valid;
plane_fmt[1..] should remain zeroed as in v4l2_fill_pixfmt_mp_aligned().
Computing the extra component-plane sizes in local variables here and
deriving req->line_offset[i] and req->plane_size[i] from info in
mali_c720_set_format() would avoid leaking non-zero plane_fmt[1] values to
userspace.

[ ... ]

> +static int mali_c720_s_fmt_vid_cap_mplane(struct file *file, void *fh,
> +					  struct v4l2_format *f)
> +{
> +	struct mali_c720_cap_dev *cap_dev =3D video_drvdata(file);
> +
> +	if (media_entity_is_streaming(&cap_dev->vdev.entity))
> +		return -EBUSY;
> +
> +	if (vb2_is_busy(&cap_dev->queue))
> +		return -EBUSY;
> +
> +	mali_c720_set_format(cap_dev, &f->fmt.pix_mp);
> +	return 0;
> +}

[Severity: Medium]
Can mali_c720_s_fmt_vid_cap_mplane() race with mali_c720_link_validate() on
a sibling capture node?

When both FR0 capture links are enabled, starting the pipeline on one node
calls mali_c720_link_validate() on the sibling before setting pad->pipe and
without holding the sibling's cap_dev->lock:

CPU0 (VIDIOC_STREAMON FR0_RGB)      CPU1 (VIDIOC_S_FMT FR0_YUV)
lock(FR0_RGB->lock)                 lock(FR0_YUV->lock)
lock(device_lock)
video_device_pipeline_start()       media_entity_is_streaming() =3D=3D false
  __media_pipeline_start()          vb2_is_busy() =3D=3D false
    mali_c720_link_validate(FR0_YUV)
      reads FR0_YUV->format         mali_c720_set_format(FR0_YUV)
    pad->pipe =3D pipe                  overwrites FR0_YUV->format
                                        <-- data race & validation bypass

This creates both a data race on cap_dev->format and a TOCTOU bypass: if
CPU1 overwrites FR0_YUV's format after link validation passes, a subsequent
VIDIOC_STREAMON on FR0_YUV sees pipe->start_count !=3D 0 in
__media_pipeline_start(), skips re-validation, and programs hardware output
descriptors for the mismatched format.  Holding mali_c720->device_lock in
mali_c720_s_fmt_vid_cap_mplane() would serialize both paths.

[ ... ]

> diff --git a/drivers/media/platform/arm/mali-c720/mali-c720-ctx-mgr.c b/d=
rivers/media/platform/arm/mali-c720/mali-c720-ctx-mgr.c
> index 8b305ee2437e1..e0b92d9d15f9f 100644
> --- a/drivers/media/platform/arm/mali-c720/mali-c720-ctx-mgr.c
> +++ b/drivers/media/platform/arm/mali-c720/mali-c720-ctx-mgr.c
> @@ -1265,7 +1265,13 @@ void mali_c720_ctx_mgr_prepare_frame(struct mali_c=
720_context *ctx)
> =20
>  void mali_c720_ctx_mgr_buffer_done(struct mali_c720_context *ctx, bool s=
uccess)
>  {
> +	struct mali_c720 *mali_c720 =3D ctx->mali_c720;
> +	unsigned int i;
> +
>  	lockdep_assert_held(&ctx->state_lock);
> +
> +	for (i =3D 0; i < MALI_C720_MAX_NUM_CAP_DEVS; i++)
> +		mali_c720_cap_dev_buffer_done(&mali_c720->cap_devs[i], success);
>  }

[Severity: Medium]
Can this loop busy-poll MMIO for up to 1 ms per capture device with local
interrupts disabled?

mali_c720_ctx_mgr_stop_context() calls mali_c720_ctx_mgr_buffer_done()
under spinlock_irq on ctx->state_lock.  When an in-flight output buffer is
not in MALI_C720_BUFFER_STATE_SW_FULL, mali_c720_cap_dev_buffer_done()
calls mali_c720_ctx_mgr_check_output_buffer_status() ->
mali_c720_ctx_mgr_buffer_request(), which runs poll_timeout_us_atomic() for
up to 1000 us per device while both ctx->state_lock (IRQs off) and
cap_dev->buffers.lock are held, causing hard-IRQ and scheduling latency
spikes.

In addition, mali_c720_cap_dev_buffer_done() holds cap_dev->buffers.lock
across vb2_buffer_done(); detaching the buffer from
cap_dev->buffers.processing first avoids holding the spinlock during buffer
completion.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-initial=
-upstream-candidate-v2-0-b8bde344bd84@arm.com?part=3D11
