Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342659;
	b=YnzU1UzVOmphO6/Gp5ApTlnSmdu8iyfQvkwO9akQU4qJGoygxs7EdKKxR3wLmJHaXnIP
	 bFUedZE/cKhmr10mgVzsr8OWzBUWvE2gbBSktu9IkQdYEB5kCG1Q+I8TNEwQQ2bj99FG7
	 eXN6y2Kd1EszGxRX0aoi5hqdPbSKxiYZKO5iBqdh2XopQWorOCAWNRrkdgG4IdsJutDtN
	 0bf49oyhBSXa20QDherCghDY4h9Spl70J+PEkES9Y/pu6YVZwBxb0/nJ/KBbPu8b7HyH6
	 2rLZgLwSWQ35AsoTqtKU9sWzskgvEjW9C60efR/9goGyUVp+mRhylYQ0caFEMEQozIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342659;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+/Riv3Oyz7v3uLeCnrVSo9yo+/hujS+o7PceB9UvJ+g=;
	b=GM2G5SPZyNeOJc+pT+Vubzp4GFQ8vb9tedfoCdFkYN+E2QDM2r+nUPqQkL1zTFi6A5fu
	 ZPIjzRRQu45WRbSwTmMD9C+TbSl3OeeIqgyS2NAfoWVo5ylJvHFAEPRQPytIXBdlM0Dfd
	 OB42hxqkK8qpwYAhso0Dwg9+Lhe8flLiR1DiWhW5sIatJ22ID5KPQ+bxfJm0fMturnWgn
	 auEJ0cF8nrnHGhCfZJgHVws3es2Nzi2hIvzzFCl4/sgVuffIV/N3SLklTKTMMrQsBK3Sm
	 Zm7S1FdgA1ebwIqPgXpgslnDZN/ZMFsDnK/npyarmhvSYfQf8CbLlAHXsVzOpa5b61g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dDb2MbPz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 402E7606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:50:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dDb2MbPz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E04201F00936;
	Tue, 15 Dec 2026 13:50:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342659;
	bh=+/Riv3Oyz7v3uLeCnrVSo9yo+/hujS+o7PceB9UvJ+g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dDb2MbPzuFuojuer2eOrIY7JDXeh1/aPgGlIsNRVZo9Bl48wohgRGxDaNpktzJN3f
	 59OL4ZJcqIJmj/Sw0lG0b423d3eqW7zEXKRHlCFcFmJY2y9bSLc1ER9J1RdT/j9aPc
	 I7VpOFmoQhIpOVOlediCgV0Lo8/n8xSxCgRuyJoKuw4Ixhk0/8VB0Ud94ofhN7D3g/
	 CpmN3ubb6/d/7zQJuUeQ9SS3Bs/aF/MkwUMgrVCrB+Zab52OPtZHHpsdkMmXCcR74D
	 aS/kKZAmEEf4Flrj+w/B1YLGEUfUTPiR38mEGbL3IELjMzhCuWCx3IyaOhWzvqJBcQ
	 EAMYUgiay0btg==
Message-ID: <sashiko-outbox-270723@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 17/23] media: mali-c720: Add 3A statistics video node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anthony McGivern" <anthony.mcgivern@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261215-b4-initial-upstream-candidate-v2-17-b8bde344bd84@arm.com>
References: <20261215-b4-initial-upstream-candidate-v2-0-b8bde344bd84@arm.com>
 <20261215-b4-initial-upstream-candidate-v2-17-b8bde344bd84@arm.com>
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
Date: Tue, 15 Dec 2026 13:50:58 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] media: mali-c720: stats init trusts userspace-writable buffer
  header
- [High] media: mali-c720: unlinked stats streamon wedges pipeline on
  stop
- [Medium] media: mali-c720: data race on vb2_queue bitfields in
  mali_c720_stats helpers
- [Low] media: mali-c720: inconsistent errno in
  mali_c720_isp_enum_frame_size()
- [Low] media: mali-c720: mix guard and goto in
  mali_c720_stats_start_streaming()
--

commit 146978aa9a32b7050d604ba1790ccc4919cdfc0c
Author: Anthony McGivern <Anthony.McGivern@arm.com>

media: mali-c720: Add 3A statistics video node

This commit adds a metadata capture video node for Mali-C720 3A ISP
statistics, using the CDMA scatter-gather engine to transfer color
statistics and pixel intensity histograms into queued buffers and exposing
available blocks through a read-only capability control.

> diff --git a/drivers/media/platform/arm/mali-c720/mali-c720-isp.c b/drive=
rs/media/platform/arm/mali-c720/mali-c720-isp.c
> index b84a747ec261e..3bba8918a304d 100644
> --- a/drivers/media/platform/arm/mali-c720/mali-c720-isp.c
> +++ b/drivers/media/platform/arm/mali-c720/mali-c720-isp.c

[ ... ]

> @@ -89,6 +93,8 @@ static int mali_c720_isp_enum_frame_size(struct v4l2_su=
bdev *sd,
>  		if (!cfg || !mali_c720_validate_mbus_format_match(cfg, &match))
>  			return -EINVAL;
>  		break;
> +	case MALI_C720_ISP_PAD_SOURCE_STATS:
> +		return -ENOTTY;
>  	default:
>  		return -EINVAL;
>  	}

[Severity: Low]
Should the MALI_C720_ISP_PAD_SOURCE_STATS check happen before the
fse->index check?

mali_c720_isp_enum_frame_size() returns -EINVAL for any non-zero
fse->index before switching on fse->pad, so VIDIOC_SUBDEV_ENUM_FRAME_SIZE
on the metadata pad returns -ENOTTY for index 0 but -EINVAL for non-zero
indices.  Rejecting unsupported metadata pads before checking fse->index
would return -ENOTTY consistently.

> diff --git a/drivers/media/platform/arm/mali-c720/mali-c720-stats.c b/dri=
vers/media/platform/arm/mali-c720/mali-c720-stats.c
> new file mode 100644
> index 0000000000000..fdb31ef136c04
> --- /dev/null
> +++ b/drivers/media/platform/arm/mali-c720/mali-c720-stats.c

[ ... ]

> +static int mali_c720_stats_init_buffer(struct mali_c720_stats *stats, vo=
id *vaddr)
> +{
> +	struct mali_c720 *mali_c720 =3D stats->mali_c720;
> +	const unsigned int num_types =3D ARRAY_SIZE(mali_c720_stats_block_types=
_info);
> +	struct v4l2_isp_buffer *buffer =3D vaddr;
> +	struct v4l2_isp_block_header *header;
> +	size_t max_size =3D stats->buffer_size - sizeof(*buffer);
> +	unsigned int block_type;
> +
> +	memset(buffer, 0, stats->buffer_size);
> +	v4l2_isp_stats_init_buffer(buffer, V4L2_ISP_VERSION_V1);
> +
> +	header =3D v4l2_isp_stats_init_block(mali_c720->dev, buffer,
> +					   mali_c720_stats_block_types_info,
> +					   num_types, MALI_C720_STATS_NOOP, max_size);
> +	if (IS_ERR(header))
> +		return (int)PTR_ERR(header);
> +
> +	for (block_type =3D 0; block_type < MALI_C720_STATS_MAX; block_type++) {
> +		if (!stats->targets[block_type].present)
> +			continue;
> +
> +		header =3D v4l2_isp_stats_init_block(mali_c720->dev, buffer,
> +						   mali_c720_stats_block_types_info,
> +						   num_types, block_type, max_size);
> +		if (IS_ERR(header))
> +			return (int)PTR_ERR(header);
> +	}
> +
> +	return 0;
> +}

[Severity: High]
Can a concurrent userspace writer corrupt kernel memory by modifying
buffer->data_size while mali_c720_stats_init_buffer() runs?

mali_c720_stats_buf_prepare() passes the kernel mapping of a VB2_MMAP or
VB2_DMABUF buffer directly into mali_c720_stats_init_buffer().  Because
vb2_mmap() allows writable mappings on capture queues (and imported
dmabufs can be mapped writable), userspace can modify buffer->data_size
concurrently during VIDIOC_QBUF or VIDIOC_PREPARE_BUF while
v4l2_isp_stats_init_block() reads it back:

drivers/media/v4l2-core/v4l2-isp.c:v4l2_isp_stats_init_block() {
    ...
	used =3D buf->data_size;

	if (used + block_info->size > max_size) {
		dev_err(dev, "No space for stats block type %u of size %zu\n",
			block_type, block_info->size);
		return ERR_PTR(-ENOMEM);
	}

	buf->data_size +=3D block_info->size;

	header =3D (struct v4l2_isp_block_header *)&buf->data[used];
    ...
}

On 32-bit kernels (VIDEO_MALI_C720 has no 64BIT dependency), writing a
value near U32_MAX to buf->data_size wraps used + block_info->size past
the bounds check and writes the 8-byte header out of bounds before
buf->data.  On 64-bit kernels, reading buf->data_size without READ_ONCE()
still permits a double-fetch between the check and indexing, and allows
unratelimited dev_err() spam.  Tracking the current write offset in a
local variable (or building the layout in a kernel-private buffer) avoids
reading back from userspace-writable memory.

[ ... ]

> +bool mali_c720_stats_uses_requests(struct mali_c720_stats *stats)
> +{
> +	return video_is_registered(&stats->vdev) &&
> +	       vb2_is_streaming(&stats->queue) &&
> +	       stats->queue.uses_requests;
> +}

[Severity: Medium]
Is it safe to read stats->queue.streaming and stats->queue.uses_requests
without holding stats->lock?

mali_c720_stats_uses_requests(), mali_c720_stats_is_ready(),
mali_c720_stats_set_next_buffer(), and mali_c720_stats_buffer_done() are
called from mali_c720_try_schedule_frame() and
mali_c720_ctx_mgr_buffer_done() holding only ctx->state_lock and
ctx->req_lock, never stats->lock.  Because min_queued_buffers is 0,
STREAMON succeeds before any buffer is queued, so a concurrent stats
VIDIOC_QBUF or blocking VIDIOC_DQBUF mutates adjacent bitfields in the
same unsigned int words under stats->lock alone:

CPU0 (stats VIDIOC_QBUF)          CPU1 (IRQ / capture QBUF)
lock(&stats->lock)
vb2_core_qbuf()
                                  mali_c720_try_schedule_frame()
                                    lock(&ctx->state_lock)
                                    lock(&ctx->req_lock)
  q->uses_requests =3D 1;             mali_c720_stats_uses_requests()
                                      reads q->uses_requests  <-- data race
                                      reads q->streaming
  q->waiting_for_buffers =3D 0;

This causes a data race on the vb2_queue bitfield words (streaming shares
a word with waiting_for_buffers and waiting_in_dqbuf; uses_requests shares
a word with uses_qbuf) and can transiently report uses_requests as 0 on
the first request-mode QBUF after STREAMON.  Tracking driver-owned
streaming and request-mode state under stats->buffers.lock (or
ctx->state_lock) would avoid racing on vb2_queue internals.

[ ... ]

> +static int mali_c720_stats_start_streaming(struct vb2_queue *q,
> +					   unsigned int count)
> +{
> +	struct mali_c720_stats *stats =3D vb2_get_drv_priv(q);
> +	struct mali_c720 *mali_c720 =3D stats->mali_c720;
> +	struct mali_c720_context *ctx =3D mali_c720_get_active_context(mali_c72=
0);
> +	struct v4l2_subdev *isp_sd =3D &mali_c720->isp.mdev.sd;
> +	int ret;
> +
> +	guard(mutex) (&mali_c720->device_lock);
> +
> +	if (!media_devnode_is_registered(mali_c720->media_dev.devnode)) {
> +		ret =3D -ENODEV;
> +		goto err_return_buffers;
> +	}

[Severity: Low]
This isn't a runtime bug, but mali_c720_stats_start_streaming() mixes
guard(mutex) with goto-based error unwinding (err_free_context through
err_return_buffers).  Using explicit mutex_lock()/mutex_unlock() with the
existing goto labels would follow the cleanup API convention.

> +	ret =3D video_device_pipeline_start(&stats->vdev, &mali_c720->pipe);
> +	if (ret)
> +		goto err_pm_put;
> +
> +	ret =3D mali_c720_alloc_context(ctx);
> +	if (ret)
> +		goto err_stop_pipeline;
> +
> +	ret =3D mali_c720_pipeline_ready(mali_c720);
> +	if (ret && ret !=3D -EAGAIN)
> +		goto err_free_context;
> +
> +	if (!ret) {
> +		ret =3D v4l2_subdev_enable_streams(isp_sd,
> +						 MALI_C720_ISP_PAD_SOURCE_HV,
> +						 BIT(0));
> +		if (ret)
> +			goto err_free_context;
> +	}

[ ... ]

> +static void mali_c720_stats_stop_streaming(struct vb2_queue *q)
> +{
> +	struct mali_c720_stats *stats =3D vb2_get_drv_priv(q);
> +	struct mali_c720 *mali_c720 =3D stats->mali_c720;
> +	struct mali_c720_context *ctx =3D mali_c720_get_active_context(mali_c72=
0);
> +	struct mali_c720_isp *isp =3D &mali_c720->isp;
> +	struct v4l2_subdev *isp_sd =3D &isp->mdev.sd;
> +
> +	guard(mutex) (&mali_c720->device_lock);
> +
> +	v4l2_subdev_disable_streams(isp_sd, MALI_C720_ISP_PAD_SOURCE_HV,
> +				    BIT(0));
> +	mali_c720_stats_return_buffers(stats, VB2_BUF_STATE_ERROR);
> +
> +	mali_c720_free_context(ctx);
> +
> +	video_device_pipeline_stop(&stats->vdev);
> +
> +	pm_runtime_put_autosuspend(mali_c720->dev);
> +}

[Severity: High]
Can calling VIDIOC_STREAMON then VIDIOC_STREAMOFF on the stats node while
its media link is disabled wedge mali_c720->pipe?

mali_c720_create_3a_links() creates the 3A stats link disabled by default,
while fr0-rgb is enabled by default.  If fr0-rgb starts streaming first,
mali_c720->pipe.start_count becomes 1 while stats->pad.pipe stays NULL.

When userspace then calls VIDIOC_STREAMON on the unlinked stats node,
video_device_pipeline_start(&stats->vdev, &mali_c720->pipe) reaches
__media_pipeline_start(), which sees pipe->start_count !=3D 0, increments
start_count to 2, and returns 0 without validating MEDIA_PAD_FL_MUST_CONNECT
or setting stats->pad.pipe.  mali_c720_pipeline_ready() returns -EAGAIN,
which mali_c720_stats_start_streaming() ignores.

On VIDIOC_STREAMOFF, mali_c720_stats_stop_streaming() unconditionally calls
v4l2_subdev_disable_streams(isp_sd, MALI_C720_ISP_PAD_SOURCE_HV, BIT(0)),
stopping the active capture stream, and then calls
video_device_pipeline_stop(&stats->vdev).  Because stats->pad.pipe is NULL,
__media_pipeline_stop() hits WARN_ON(!pipe) and returns without
decrementing mali_c720->pipe.start_count, permanently leaking start_count
and wedging the pipeline until unbind or reboot.  Verifying that
stats->pad is linked (or checking stats->pad.pipe) before starting the
pipeline would prevent streaming on an unlinked stats node.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-initial=
-upstream-candidate-v2-0-b8bde344bd84@arm.com?part=3D17
