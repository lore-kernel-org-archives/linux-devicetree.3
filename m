Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342817;
	b=QwdPemDx8Jjh6E04fpjNvXBesApNE1z0/g7zluW+nbQ+cgJGHjP8DckOZC6pR1osZL3K
	 G5YniirTrcFDjOor3AX4kRcOsFhyr+5GXJkOrj91gvyaDe2HudttNXpVLMcqZXfp1bDUu
	 EIoaw0kL+KcDBTm/hBQAA8uptpFuBPzhGfoJdEyiVN+8Pj0wiWrm0S30SfDNoFK5T86co
	 CRlR6Hlp9xAN4G/mgvdgCSvqcckQwXLMlYVCe756DL2NthJgw8cfZv3aWp7blK4xSpFLG
	 C/K+1PnUnOVKGJSHOKlq0VDg1IKaUG8G0Blu5JfXb6ABMAJe3rgaFEH3LBsHsai7o3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342817;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8OxgI7VldEhzrqzfs71/cKdOSNzUH6RRnSQX9/yMk/0=;
	b=pXIX2xuGq/wlCjdllIij9EqS3zQWfSgwYRYNExQcaWTJIloJITWjPHuRpMnl1XuPJwVH
	 7zYr7ozi9KWC0sOeu3KDjAQvGDbKxiiIQ00TrO0Jgm+qAN4iqaKDEPVWnnzZIQBiAHqjL
	 MLWiY8XCHoRd/S//Bg+S3BGknaAqO4Bxoiz3ZmqK3rWBMTf3krHGnE6q6qj9NGNB2wr95
	 /OVpRKk5qwwwKYu4S4aatnTkhkYHQGmsH2ZPz+54g7rx0oINlRJIagAZOh/RNHKgxdQwd
	 WDc2TyrCMrRywaEGC4K+FB15THTxGW0lvtPhPZzBNuatQvxuYGoPGhl8jkfRafmxq6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hM0sscUE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F2B4606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hM0sscUE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D57C21F01564;
	Tue, 15 Dec 2026 13:53:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342817;
	bh=8OxgI7VldEhzrqzfs71/cKdOSNzUH6RRnSQX9/yMk/0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hM0sscUEJkrCF/RdTZwUpvrXF8bbRwRMe1VraL4rN6yyQVScNb/fEOT9jbJZvrPxG
	 9y4hL17O72sfT+HnxRBAD07IXHluG/2mtDLgqt3+7v8SJNsWyiFH1J6Aa8EWKHJ7E0
	 qNCHG5bCGrntlLIJ/7C9VizQ9tXCg0tIGPLt1ObGZtZDo3Q02eb/o0XQW4q5gMjfiW
	 3jMHhSudB+kKk/bLAt7ONlU2hg6FKdY0Rr0EBWk5PzadyPVddhZwlBx0LnZCof3FbX
	 QL/S5zAXLICmYS5jfU8XmEjpa8KFyRjdBUuir84+dtrMxxSPjocl6RwyteblgCoaMu
	 cVcKbbyhx5w1Q==
Message-ID: <sashiko-outbox-270730@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 12/23] media: mali-c720: Add Mali-C720 ISP driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anthony McGivern" <anthony.mcgivern@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261215-b4-initial-upstream-candidate-v2-12-b8bde344bd84@arm.com>
References: <20261215-b4-initial-upstream-candidate-v2-0-b8bde344bd84@arm.com>
 <20261215-b4-initial-upstream-candidate-v2-12-b8bde344bd84@arm.com>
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
Date: Tue, 15 Dec 2026 13:53:36 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] media: mali-c720: UAF of mali_c720 via open media_request or
  media fds
- [High] media: mali-c720: premature of_reserved_mem_device_release() in
  remove
- [Medium] media: mali-c720: race on capture format in
  mali_c720_s_fmt_vid_cap_mplane()
- [Medium] media: mali-c720: sibling VIDIOC_STREAMON race in
  mali_c720_streamon()
- [Medium] media: mali-c720: unbalanced mali_c720_power_off() on probe
  error path
- [Medium] media: mali-c720: unlocked uses_requests read races with
  vb2_core_qbuf()
- [Medium] media: mali-c720: missing refclk acquisition and enablement
  from DT binding
- [Medium] media: mali-c720: premature upstream disable in fr_pipe
  disable_streams()
- [Medium] media: mali-c720: unlocked streaming TOCTOU in fr_pipe
  selection ops
- [Low] media: mali-c720: of_reserved_mem_device_init() precedes 48-bit
  DMA mask
- [Low] media: mali-c720: wrong unwind label on stream enable error in
  input
--

commit 194e5e1ee430133f33bcf02ee1013395d7aafd2c
Author: Anthony McGivern <Anthony.McGivern@arm.com>

media: mali-c720: Add Mali-C720 ISP driver

This commit integrates the Mali-C720 ISP components into a platform driver
with device probing, power management, media graph registration, frame
scheduling, and Kconfig/Makefile build integration.

[ ... ]

> diff --git a/drivers/media/platform/arm/mali-c720/mali-c720-capture.c b/d=
rivers/media/platform/arm/mali-c720/mali-c720-capture.c
> index f356c1127f4ed..9cf0cbe00b5b8 100644
> --- a/drivers/media/platform/arm/mali-c720/mali-c720-capture.c
> +++ b/drivers/media/platform/arm/mali-c720/mali-c720-capture.c

[ ... ]

> @@ -328,8 +334,30 @@ static int mali_c720_vb2_start_streaming(struct vb2_=
queue *q, unsigned int count
>  		goto err_release_buffer_pool;
>  	}
> =20
> +	/*
> +	 * All ISP source pads use the same start process, so the HV pad can
> +	 * represent the ISP when starting the pipeline.
> +	 */
> +	ret =3D mali_c720_pipeline_ready(mali_c720);
> +	if (ret && ret !=3D -EAGAIN)
> +		goto err_disable_src;
> +
> +	if (!ret) {
> +		ret =3D v4l2_subdev_enable_streams(isp_sd,
> +						 MALI_C720_ISP_PAD_SOURCE_HV,
> +						 BIT(0));
> +		if (ret) {
> +			dev_err(mali_c720->dev, "%s failed to start ISP subdevice\n",
> +				cap_dev->vdev.name);
> +			goto err_disable_src;
> +		}
> +	}

[Severity: Low]
Does the error path in mali_c720_input_enable_streams() jump to the wrong
label when enabling the upstream source fails?

Starting the ISP subdevice calls mali_c720_isp_start() ->
mali_c720_input_enable_streams():

drivers/media/platform/arm/mali-c720/mali-c720-input.c:mali_c720_input_enab=
le_streams() {
    ...
	ret =3D v4l2_subdev_enable_streams(src_sd, slot_input->src_pad->index,
					 BIT(slot_input->stream));
	if (ret && ret !=3D -EALREADY) {
		dev_err(mali_c720->dev, "Failed to start input source\n");
		goto err_stop_sources;
	}
    ...
err_stop_sources:
	mali_c720_stop_inputs(slot_input);
err_free_input_ports:
	mali_c720_free_input_ports(input);
    ...
}

Jumping to err_stop_sources issues an unbalanced
v4l2_subdev_disable_streams() call on a stream that failed to enable,
instead of jumping to err_free_input_ports.

> +
>  	return 0;
> =20
> +err_disable_src:
> +	v4l2_subdev_disable_streams(cap_dev->src_sd, cap_dev->src_pad,
> +				    BIT(0));

[Severity: Medium]
Can disabling one FR pipe source pad here prematurely disable the shared
upstream vision_pipe stream while the sibling FR output is still streaming?

Both FR0_RGB and FR0_YUV connect to the same mali_c720_fr_pipe subdevice,
which shares one upstream vision_pipe connection.  If starting the second
capture device fails and hits err_disable_src (or when stopping one capture
device before the other), mali_c720_fr_pipe_disable_streams() disables
pipe->remote_src unconditionally:

drivers/media/platform/arm/mali-c720/mali-c720-fr-pipe.c:mali_c720_fr_pipe_=
disable_streams() {
    ...
	if (pipe->remote_src) {
		src_sd =3D media_entity_to_v4l2_subdev(pipe->remote_src->entity);
		v4l2_subdev_disable_streams(src_sd, pipe->remote_src->index,
					    BIT(0));
	}
	pipe->remote_src =3D NULL;

	guard(spinlock)(&pipe->resizer_lock);
	pipe->enabled_crops &=3D ~BIT(pad);
    ...
}

Because pipe->enabled_crops is not checked before calling
v4l2_subdev_disable_streams() and clearing pipe->remote_src, the upstream
vision_pipe streaming state is torn down while the sibling FR source pad
remains active.

[ ... ]

> @@ -574,7 +602,7 @@ static const struct v4l2_ioctl_ops mali_c720_v4l2_ioc=
tl_ops =3D {
>  	.vidioc_expbuf =3D vb2_ioctl_expbuf,
>  	.vidioc_dqbuf =3D vb2_ioctl_dqbuf,
>  	.vidioc_prepare_buf =3D vb2_ioctl_prepare_buf,
> -	.vidioc_streamon =3D vb2_ioctl_streamon,
> +	.vidioc_streamon =3D mali_c720_streamon,
>  	.vidioc_streamoff =3D vb2_ioctl_streamoff,
>  	.vidioc_try_fmt_vid_cap_mplane =3D mali_c720_try_fmt_vid_cap_mplane,
>  	.vidioc_s_fmt_vid_cap_mplane =3D mali_c720_s_fmt_vid_cap_mplane,

[Severity: Medium]
Can concurrent VIDIOC_S_FMT on one capture device race with VIDIOC_STREAMON
on a linked sibling capture device and bypass link validation?

Each capture device has its own cap_dev->lock, while
mali_c720_s_fmt_vid_cap_mplane() does not take mali_c720->device_lock or
media_dev.graph_mutex:

CPU0 (cap_devs[0] STREAMON)       CPU1 (cap_devs[1] S_FMT)
mali_c720_vb2_start_streaming()
  lock(&mali_c720->device_lock)
  video_device_pipeline_start()
    lock(&mdev->graph_mutex)
    mali_c720_link_validate()
      reads cap_devs[1].format
                                  mali_c720_s_fmt_vid_cap_mplane()
                                    media_entity_is_streaming() -> false
                                    mali_c720_set_format()
                                      mutates cap_devs[1].format  <-- race
    pad->pipe =3D pipe

Because __media_pipeline_start() validates links before setting pad->pipe
and skips validation on subsequent STREAMON calls once pipe->start_count is
non-zero, cap_devs[1] can later start streaming with a format and buffer
pool configuration that does not match the upstream FR pipe pad.

[ ... ]

> diff --git a/drivers/media/platform/arm/mali-c720/mali-c720-core.c b/driv=
ers/media/platform/arm/mali-c720/mali-c720-core.c
> new file mode 100644
> index 0000000000000..483d983fa16f4
> --- /dev/null
> +++ b/drivers/media/platform/arm/mali-c720/mali-c720-core.c

[ ... ]

> +	ret =3D mali_c720_register_fr_pipe(mali_c720);
> +	if (ret)
> +		goto err_unregister_entities;

[Severity: Medium]
Can concurrent VIDIOC_SUBDEV_S_SELECTION on the FR pipe race with
VIDIOC_STREAMON on a capture device and leave the active FR pipe state
inconsistent?

mali_c720_fr_pipe_set_crop() and mali_c720_fr_pipe_set_compose() hold only
sd.active_state->lock and call media_entity_is_streaming() more than once,
while __media_pipeline_start() sets pad->pipe under mdev->graph_mutex:

CPU0 (fr_pipe S_SELECTION)        CPU1 (capture STREAMON)
mali_c720_fr_pipe_set_crop()
  media_entity_is_streaming()
    -> false, resizes crop
                                  __media_pipeline_start()
                                    pad->pipe =3D pipe
  media_entity_is_streaming()
    -> true, skips src_fmt update  <-- crop/src_fmt mismatch

mali_c720_fr_pipe_set_compose() has the same repeated check and can leave
crop larger than compose or skip updating src_fmt.  When the FR pipe stream
then starts, the resizer is programmed with dimensions that do not match
the capture buffer pool.

[ ... ]

> +int mali_c720_streamon(struct file *file, void *priv, enum v4l2_buf_type=
 type)
> +{
> +	struct video_device *vdev =3D video_devdata(file);
> +	struct mali_c720 *mali_c720 =3D container_of(vdev->v4l2_dev, struct mal=
i_c720, v4l2_dev);
> +	struct mali_c720_context *ctx =3D mali_c720_get_active_context(mali_c72=
0);
> +	int ret;
> +
> +	ret =3D vb2_ioctl_streamon(file, priv, type);
> +	if (ret)
> +		return ret;
> +
> +	guard(mutex)(&mali_c720->device_lock);
> +
> +	/*
> +	 * The final STREAMON prepares the context and starts its inputs. Wait
> +	 * until VB2 marks that queue streaming before starting the context
> +	 * and allowing scheduling to take place.
> +	 */
> +	scoped_guard(spinlock, &ctx->state_lock) {
> +		if (ctx->state !=3D MALI_C720_SLOT_STATE_PREPARED)
> +			return 0;
> +
> +		mali_c720_ctx_mgr_start_context(ctx);
> +	}
> +
> +	mali_c720_try_schedule_frame(ctx);
> +
> +	return 0;
> +}

[Severity: Medium]
Can a redundant VIDIOC_STREAMON on an already-streaming sibling capture
device start the context before vb2 marks the final capture queue as
streaming?

CPU0 (cap_devs[1] final STREAMON) CPU1 (cap_devs[0] repeat STREAMON)
vb2_core_streamon()
  vb2_start_streaming()
    mali_c720_vb2_start_streaming()
      ctx->state =3D PREPARED
      unlock(&mali_c720->device_lock)
                                  vb2_core_streamon()
                                    if (q->streaming) return 0
                                  lock(&mali_c720->device_lock)
                                  mali_c720_ctx_mgr_start_context()
                                  mali_c720_try_schedule_frame()
                                    cap_devs[1] not streaming  <-- skipped
  q->streaming =3D 1

Because mali_c720_cap_dev_uses_requests(), mali_c720_cap_dev_get_request(),
and mali_c720_cap_dev_set_next_buffer() all check vb2_is_streaming(), frame
0 skips cap_devs[1] and desynchronizes multi-output request scheduling.

[ ... ]

> +static bool mali_c720_uses_requests(struct mali_c720 *mali_c720)
> +{
> +	unsigned int i;
> +
> +	for (i =3D 0; i < MALI_C720_MAX_NUM_CAP_DEVS; i++) {
> +		if (mali_c720_cap_dev_uses_requests(&mali_c720->cap_devs[i]))
> +			return true;
> +	}
> +
> +	return false;
> +}

[Severity: Medium]
Is reading cap_dev->queue.uses_requests here a data race with
vb2_core_qbuf()?

With min_queued_buffers =3D 0, both capture devices can start streaming
before any buffer is queued.  vb2_core_qbuf() writes the bitfields
q->uses_requests and q->uses_qbuf under cap_dev->lock only, while
mali_c720_try_schedule_frame() calls mali_c720_uses_requests() under
ctx->state_lock and ctx->req_lock without cap_dev->lock:

CPU0 (cap_devs[1] QBUF)           CPU1 (frame-end IRQ / sibling QBUF)
vb2_core_qbuf()
  q->uses_requests =3D 1            mali_c720_try_schedule_frame()
                                    mali_c720_uses_requests()
                                      reads q->uses_requests  <-- data race

In addition, if cap_devs[0] is already running in free-running mode and a
request-bound VIDIOC_QBUF targets streaming cap_devs[1] (even one that
fails after vb2_core_qbuf() sets q->uses_requests =3D 1),
mali_c720_uses_requests() flips to true mid-stream and stalls free-running
capture waiting for a submitted media_request.

[ ... ]

> +	mali_c720->clk =3D devm_clk_get(dev, "vclk");
> +	ret =3D PTR_ERR_OR_ZERO(mali_c720->clk);
> +	if (ret) {
> +		dev_err_probe(dev, ret, "failed to acquire clock\n");
> +		goto err_free;
> +	}

[Severity: Medium]
Should probe also acquire and enable refclk?

Documentation/devicetree/bindings/media/arm,mali-c720.yaml requires both
vclk and refclk, but mali_c720_probe() only requests vclk and
mali_c720_power_on()/mali_c720_power_off() only toggle that single clock.
On platforms with a gateable timestamp reference clock, refclk is left
disabled or gated off by clk_disable_unused.

[ ... ]

> +	ret =3D of_reserved_mem_device_init(dev);
> +	if (ret && ret !=3D -ENODEV) {
> +		dev_err_probe(dev, ret, "failed to initialize reserved memory\n");
> +		goto err_free;
> +	}
> +
> +	ret =3D vb2_dma_contig_set_max_seg_size(dev, UINT_MAX);
> +	if (ret)
> +		goto err_release_mem;
> +
> +	ret =3D dma_set_mask_and_coherent(dev, DMA_BIT_MASK(48));

[Severity: Low]
Should dma_set_mask_and_coherent() run before
of_reserved_mem_device_init()?

rmem_dma_device_init() validates the reserved memory range against
dev->coherent_dma_mask, which is still the default 32-bit mask here, so
any reserved memory region above 4 GiB emits a spurious warning during
probe.

[ ... ]

> +	pm_runtime_set_autosuspend_delay(&pdev->dev, 2000);
> +	pm_runtime_use_autosuspend(&pdev->dev);
> +	pm_runtime_set_active(&pdev->dev);
> +	pm_runtime_enable(&pdev->dev);

[ ... ]

> +err_pm_runtime_disable:
> +	pm_runtime_disable(&pdev->dev);
> +	pm_runtime_set_suspended(&pdev->dev);
> +err_power_off:
> +	mali_c720_power_off(mali_c720);

[Severity: Medium]
Can this error path call mali_c720_power_off() twice if the device runtime
suspends before a later probe step fails?

pm_runtime_enable() is called with usage_count =3D=3D 0 before IRQ setup and
mali_c720_media_frameworks_init(), so mali_c720_runtime_suspend() can run
mali_c720_power_off() during probe.  Unlike mali_c720_remove(), the error
path does not check !pm_runtime_status_suspended(&pdev->dev) before falling
through to err_power_off, which would run a second clk_disable_unprepare()
and reset_control_assert() on the shared reset.

[ ... ]

> +	of_reserved_mem_device_release(&pdev->dev);

[Severity: High]
Can calling of_reserved_mem_device_release() here corrupt memory when
exported dma-buf fds or mmapped VMAs outlive device removal?

vb2_video_unregister_device() defers dma_free_attrs() whenever userspace
still holds an mmap VMA or an exported dma-buf fd from a vb2_dma_contig
capture buffer.  of_reserved_mem_device_release() clears dev->dma_mem to
NULL via rmem_dma_device_release(), so when those buffers are later freed,
dma_release_from_dev_coherent() returns 0 (leaking the reserved-pool bitmap
entry) and dma_free_attrs() falls through to dma_direct_free() or
iommu_dma_free() with the reserved-pool address.

> +	platform_set_drvdata(pdev, NULL);
> +	v4l2_device_put(&mali_c720->v4l2_dev);
> +}

[Severity: High]
Can dropping the final v4l2_dev reference here cause a use-after-free when
a media_request fd or /dev/media* fd is still open?

struct mali_c720 embeds media_dev, and mali_c720_release() calls
media_device_cleanup(&mali_c720->media_dev) and kvfree(mali_c720) as soon
as v4l2_dev's refcount reaches zero.  Neither media_request_alloc() nor
mali_c720_req_alloc() takes a v4l2_device_get() reference or pins the
module, and media_device_unregister() does not revoke open request fds:

CPU0 (unbind / rmmod)             CPU1 (open media_request fd)
mali_c720_remove()
  media_device_unregister()
  v4l2_device_put()
    mali_c720_release()
      media_device_cleanup()
      kvfree(mali_c720)
                                  close(req_fd)
                                    media_request_release()
                                      mdev->ops->req_free()  <-- UAF
                                      atomic_dec(&mdev->num_requests)

Any MEDIA_REQUEST_IOC_QUEUE, MEDIA_REQUEST_IOC_REINIT, or close() on the
request fd dereferences the freed media_dev and invokes mdev->ops pointers
(which may also point into unmapped module text after rmmod).  An in-flight
/dev/media* ioctl has the same lifetime gap because media_open() does not
hold a v4l2_dev reference and __media_ioctl() does not synchronize against
media_device_unregister().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-initial=
-upstream-candidate-v2-0-b8bde344bd84@arm.com?part=3D12
