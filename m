Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956443;
	b=H/9WA5+h55AsyDAsy4MlRb9+8mCLG2k0O7lILE3LA7X89B3xw4ZHXH6me2r+fOS2sFcF
	 CdH/rBySK3FXofek6MJ6oM6kJX9qe69pO11CfxZH1Ha4lgkaKWksPpv9MVVUf1UM/w7LA
	 Fsedzj0zTUMoQBjVTUxO7H//ATA4vRT/YX4UQoxCxJbNgE3e28YHrtLQxGqV5p8/zt8QG
	 tl2h+G/Rq4e74BjuT6PTixVNmlf9uZkEyd7bwhJ+Fa8ZuWtykD0wXM7ZX3Ye+xcLe4Xsl
	 69+6VO7efk8BcAaf9JPNe3I0c95EmYTxxv12I2XA1SJIaQ77mAXtoElXqK8aTS1gY+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956443;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=skHk0CNcT0i1z4KdBSLvAsO7MMYv6/ZhFvQ7mytyT/U=;
	b=N6QsWb+zEFOf3k6VunZCeqKY2PwYEHm/cKfARZWSWjsNWUNc7QkCDTsGtY/FGAsM6ZSq
	 5kygYy5Zfu5XuuawBpd+UUB+hizVnK3IZjYifquou0IqeOFglmCYQ7cdYCKO8xHRNtM+3
	 ppXGbNKetB2CrQTL1biqQIqyM/WaNrRLm/fYyYmh2dXoM6pdlhw0vjG5UrqOf7/IFNNJZ
	 afUEaZj7Av1aQAtqwM8cnjfEvuSem9T9Un3MJDGr58SOX6ZWbH6LPhlMa80sJcYvqHCV0
	 2mbY5pMjdQH6Tsvro0xUndKAvNsMhv87Wl4a2nC4FRcJ/THbcqB0U/PQPcPUNXxlvSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iN4ovm8a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B100E606A339;
	Tue, 22 Dec 2026 16:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iN4ovm8a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25F5E1F000D9;
	Tue, 22 Dec 2026 16:20:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797956443;
	bh=skHk0CNcT0i1z4KdBSLvAsO7MMYv6/ZhFvQ7mytyT/U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iN4ovm8aYmGkzqMMqfmoTx1PtRseIumKNChpGOI4CEJ2j6xriMVIsc/sQDTQ79tap
	 lIOx0fqAd5KeRQpqHFrjvMmsEDyqkD21PhFAW2JR7UcvKK1Fq/mZgTxEuyH7K69KFD
	 5VfqS+oUBeDFcLMvXakrGlrY8Z0YttrH8IxuxXV6qEsOouy1lCRVYVEs1uidcmPYeh
	 1BZ1Ui6n72O2zguAob+s142xM0oYJqvGP1MD2V7mPytreM1srQdu8oCjIgIIc1fDOb
	 Oviq6dQqf2g5lGzjAh+eBODaO2F796r2HUgFoJn7gsK7/KTKZiunE8nZlXQrtnwDWj
	 O7DENN2s3c8+w==
Message-ID: <sashiko-outbox-284583@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 5/8] media: qcom: camss: Add CAMSS Offline
 Processing Engine driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Loic Poulain" <loic.poulain@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261222-camss-isp-ope-v15-5-ad8c9aa52cef@oss.qualcomm.com>
References: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
 <20261222-camss-isp-ope-v15-5-ad8c9aa52cef@oss.qualcomm.com>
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
Date: Tue, 22 Dec 2026 16:20:42 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [Medium] media: qcom: camss: ope: destroying shared_ctx on close wipes
  V4L2 state
- [Medium] media: qcom: camss: ope: ope_probe() exposes video nodes
  before ready
- [Medium] media: qcom: camss: ope: zero-pixel trailing stripe fails
  with -ERANGE
- [Medium] media: qcom: camss: ope: ope_proc_adjust_src_compose() breaks
  OPE_MIN_W
- [Medium] media: qcom: camss: ope: ope_start_streaming() races with
  ope_run_work()
- [Medium] media: qcom: camss: ope: ope_unregister() races on vb2_queue
  bitfields
- [Medium] media: qcom: camss: ope: missing ISP params UAPI block
  validation
- [Low] media: qcom: camss: ope: ope_state_is_busy() reads vb2_queue
  unlocked
- [Low] media: qcom: camss: ope: data race on hw_ctx and GLUT cache vs
  suspend
- [Low] media: qcom: camss: camss_isp_params_copy_block() disagrees with
  UAPI docs
- [Low] media: qcom: camss: missing Assisted-by trailer requested by
  maintainer
--

commit badcd6ad6e5f2e7afca8c99448f93114ffcb0cf2
Author: Loic Poulain <loic.poulain@oss.qualcomm.com>

> media: qcom: camss: Add CAMSS Offline Processing Engine driver
>
> Add an image processing driver for the Qualcomm Offline Processing Engine
> (OPE). OPE is a memory-to-memory ISP block that converts raw Bayer
> frames to YUV, performing white balance, demosaic, chroma enhancement,
> color correction and downscaling.
>
> The hardware architecture consists of Fetch Engines and Write Engines,
> connected through intermediate pipeline modules for pix processing.
>
> The driver exposes three video nodes per pipeline instance:
>   - ope_input: Bayer RAW input (V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE)
>   - ope_disp_output: YUV output     (V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE)
>   - ope_params: ISP parameters (V4L2_BUF_TYPE_META_OUTPUT)
>
> Hardware features:
>   - Stripe-based processing (up to 336 pixels wide per stripe)
>   - White balance (CLC_WB)
>   - Demosaic / Bayer-to-RGB (CLC_DEMO)
>   - Color correction matrix (CLC_CC)
>   - Gamma LUT (CLC_GAMMA)
>   - RGB-to-YUV conversion (CLC_CHROMA_ENHAN)
>   - MN downscaler for chroma and luma planes
>
> Default configuration values are based on public standards such as BT.601.
>
> Processing Model:
> OPE processes frames in stripes of up to 336 pixels. Therefore, frames
> must be split into stripes for processing. Each stripe is configured after
> the previous one has been acquired (double buffered registers). To minimi=
ze
> inter-stripe latency, stripe configurations are generated ahead of time.
>
> The driver is split into three source files under the ope/ directory:
>
>   - core.c: the OPE m2m driver itself: probe, power management, V4L2/media
>     device setup, format handling, stripe generation and hardware
>     programming.
>
>   - pipeline.c/.h: a small declarative media-controller topology builder.
>     Drivers describe their entire media graph, entities (video devices,
>     subdevs, or base entities), their pads, and the links between them, in
>     a static descriptor table. The builder validates the table, allocates
>     and registers all entities, and creates all MC pad links. It is kept
>     generic but currently only used by OPE.
>
>   - params.c/.h: V4L2 ISP parameter buffer validation and dispatch. It
>     wraps the extensible V4L2 ISP parameters buffer format, validating
>     the buffer size and each per-block header before forwarding every
>     block to its driver-supplied handler.
>
> A userspace libcamera support can be found at:
> https://github.com/jwrdegoede/libcamera/tree/master
>
> A test tool, camss-isp-m2m, can be found at:
> https://github.com/loicpoulain/camss-isp-m2m-test
>
> Co-developed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
> Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
> Co-developed-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> Link: https://github.com/jwrdegoede/libcamera/tree/master
> Link: https://github.com/loicpoulain/camss-isp-m2m-test
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

[Severity: Low]
As reported by Bryan O'Donoghue on v7 [1], this commit message is still
missing an Assisted-by trailer disclosing tool-assisted work.
Documentation/process/generated-content.rst expects that disclosure in the
changelog as well as the cover letter, and it was agreed to add it on v7.

> diff --git a/drivers/media/platform/qcom/camss/ope/core.c b/drivers/media=
/platform/qcom/camss/ope/core.c
> new file mode 100644
> index 0000000000000..768c774083285
> --- /dev/null
> +++ b/drivers/media/platform/qcom/camss/ope/core.c
> @@ -0,0 +1,4395 @@

[ ... ]

> +		s =3D clamp(s, OPE_STRIPE_MIN_W, last_sw);
> +		tw +=3D DS_OUTPUT_PIX(s, 0, hs);
> +		tc +=3D DS_OUTPUT_PIX(s / c_hsub, 0, hs);
> +
> +		if (tw =3D=3D dst && tc * c_hsub =3D=3D dst)
> +			return hs;

[Severity: Medium]
Can ope_calc_h_scale() and ope_hsplit_output() accept a scale factor whose
trailing stripe produces zero output pixels, causing ope_gen_stripes() to
fail every frame with -ERANGE?

Neither function clamps each stripe's output width to at least 1 pixel, but
ope_gen_stripe_dsc() does:

drivers/media/platform/qcom/camss/ope/core.c:ope_gen_stripe_dsc() {
	...
	dsc_y->output_width  =3D max_t(unsigned int, dsc_y->output_width, 1);
	dsc_y->output_height =3D max_t(unsigned int, dsc_y->output_height, 1);
	dsc_c->output_width  =3D max_t(unsigned int, dsc_c->output_width, 1);
	dsc_c->output_height =3D max_t(unsigned int, dsc_c->output_height, 1);
	...
}

For example, scaling a 1920-pixel 10-bit Bayer input (6 stripes of 320
pixels) down to 50 pixels in NV12 selects denom =3D 60 (hs =3D 32 << 21), w=
here
the first 5 stripes already emit all 50 Y and 25 C pixels and the trailing
16-pixel stripe yields 0.  ope_hsplit_valid() accepts that compose width,
but at runtime ope_gen_stripe_dsc() clamps the trailing stripe to 1 pixel,
so ope_gen_stripes() accumulates 51 Y and 26 C pixels and rejects every
queued frame with -ERANGE.

[ ... ]

> +static const struct v4l2_isp_params_block_type_info ope_params_type_info=
[] =3D {
> +	[CAMSS_PARAMS_WB_GAIN_V1_4]       =3D { sizeof(struct camss_params_wb_g=
ain_v1_4) },
> +	[CAMSS_PARAMS_CHROMA_ENHAN_V1_2]  =3D { sizeof(struct camss_params_chro=
ma_enhan_v1_2) },
> +	[CAMSS_PARAMS_COLOR_CORRECT_V1_3] =3D { sizeof(struct camss_params_colo=
r_correct_v1_3) },
> +	[CAMSS_PARAMS_GLUT_V1_5]          =3D { sizeof(struct camss_params_glut=
_v1_5) },
> +};

[Severity: Medium]
Should ope_params_type_info[] supply .block_validate callbacks for these
parameter blocks?

v4l2_isp_params_validate_buffer() only checks block types, sizes, and
conflicting enable/disable flags.  Without per-block validation, non-zero
_pad fields (which camss-config.h requires to be zero) and out-of-range
coefficients or qfactor values are accepted and silently truncated or
sign-wrapped by FIELD_PREP() instead of returning -EINVAL.

In addition, camss_isp_params_copy_block() copies block->header.flags
verbatim without rejecting or masking bits outside
V4L2_ISP_PARAMS_FL_BLOCK_ENABLE and V4L2_ISP_PARAMS_FL_BLOCK_DISABLE, so
userspace can pass reserved or driver-private flag bits.

[ ... ]

> +	/* From here on a job is allowed to consume this queue's buffers */
> +	scoped_guard(spinlock_irqsave, &ctx->queues_lock)
> +		ctx->queues[idx].streaming =3D true;
> +
> +	if (idx =3D=3D OPE_QUEUE_FRAME_IN) {
> +		ctx->fmt_in.sequence =3D 0;
> +		ope_adjust_power(ctx->ope);
> +	} else if (idx =3D=3D OPE_QUEUE_DISP_OUT) {
> +		ctx->fmt_out.sequence =3D 0;
> +	}
> +
> +	ope_try_schedule(ctx);

[Severity: Medium]
Can ope_run_work() pick up this context before sequence counters are reset
and before ope_adjust_power() updates the OPP and interconnect votes?

ope_sched_resume() unconditionally queues ope->run_work (for example at the
end of a prior ope_stop_streaming() or system resume), and ope_run_work()
does not hold ctx->vbq_lock:

CPU0 (STREAMON)                     kworker (ope_run_work)
ope_start_streaming()
  queues[idx].streaming =3D true
                                    ope_sched_next() -> ope_job_ready()
                                    ope_run_job()
                                      ope_start()  <-- before power votes
  ctx->fmt_in.sequence =3D 0            ope_job_finish()
  ope_adjust_power()                    fmt_in.sequence++  <-- data race

This races on fmt_in.sequence / fmt_out.sequence and can start DMA while
interconnect bandwidth and OPP votes are still at their stopped values.
Resetting the sequence counter before setting streaming =3D true and
serializing ope_adjust_power() against ope_run_work() would avoid both
races.

[ ... ]

> +	min =3D (struct v4l2_rect){
> +		.width  =3D ALIGN(DS_MIN_OUTPUT(sink_crop->width), halign),
> +		.height =3D ALIGN(DS_MIN_OUTPUT(sink_crop->height), valign),
> +	};
> +
> +	/* Keep the downscaling ratio within the phase step range */
> +	v4l2_rect_set_min_size(compose, &min);
> +	ope_sd_adjust_crop_rect(compose, &bounds, halign, valign);
> +
> +	/* Round down to a width the stripe split can produce exactly */
> +	if (!in_fmt)
> +		return;
> +
> +	while (compose->width > min.width &&
> +	       !ope_hsplit_valid(sink_crop->width, compose->width, in_fmt->alig=
n, halign))
> +		compose->width -=3D halign;

[Severity: Medium]
Can this loop shrink compose->width below OPE_MIN_W and still leave it on
an invalid width?

Since DS_MAX_RATIO is 512 and OPE_MAX_W is 5376, min.width is at most 12,
which is always below OPE_MIN_W (24).  For a 5376-pixel 10-bit input with
NV12 output, ope_hsplit_valid() is false for every even width in 12..28, so
requesting a compose width in 24..28 drives compose->width down to 12.
ope_disp_set_fmt() clamps width to OPE_MIN_W, so the ope_proc -> ope_disp
link can no longer validate and fails with -EPIPE.

Enforcing OPE_MIN_W as the lower bound and searching upward when no smaller
valid width exists would keep the negotiated width valid for both subdevs.

[ ... ]

> +static bool ope_state_is_busy(struct v4l2_subdev *sd, struct v4l2_subdev=
_state *state)
> +{
> +	struct ope_dev *ope =3D ope_from_subdev(sd);
> +	struct ope_ctx *ctx;
> +	bool busy =3D false;
> +
> +	if (!ope || state !=3D sd->active_state)
> +		return false;
> +
> +	scoped_guard(spinlock, &ope->ctx_lock)
> +		list_for_each_entry(ctx, &ope->ctx_list, list)
> +			busy |=3D ope_ctx_is_busy(ctx);
> +
> +	return busy;
> +}

[Severity: Low]
Is there a data race here when ope_ctx_is_busy() reads
vb2_start_streaming_called() without holding ctx->vbq_lock?

In struct vb2_queue, start_streaming_called shares a 32-bit bitfield word
with sibling flags such as streaming, waiting_in_dqbuf, and is_busy, which
video-node ioctls update non-atomically under ctx->vbq_lock.  Calling
ope_state_is_busy() from subdev format or selection ioctls while a video
node ioctl runs triggers a read-write data race on that bitfield word.

[ ... ]

> +	/* Let a job of this context complete */
> +	ope_sched_pause(ctx->ope);
> +
> +	for (unsigned int i =3D 0; i < OPE_QUEUE_COUNT; i++)
> +		ope_deinit_vq(ctx, i);
> +
> +	/* Do not leave the hardware state pointing at a context about to be fr=
eed */
> +	if (ctx->ope->hw_ctx =3D=3D ctx)
> +		ctx->ope->hw_ctx =3D NULL;
> +	ope_glut_cache_invalidate(ctx->ope);

[Severity: Low]
Can ope_ctx_destroy() race with ope_runtime_suspend() on ope->hw_ctx and
the GLUT cache fields?

When the autosuspend timer expires on pm_wq, ope_runtime_suspend() clears
ope->hw_ctx and calls ope_glut_cache_invalidate() without holding
ope->mutex or synchronizing with ope_sched_pause():

CPU0 (close)                        pm_wq (autosuspend)
ope_ctx_put()
  mutex_lock(&ope->mutex)
  ope_ctx_destroy()
    ope_sched_pause()               ope_runtime_suspend()
    if (ope->hw_ctx =3D=3D ctx)           ope->hw_ctx =3D NULL;  <-- data r=
ace
      ope->hw_ctx =3D NULL;
    ope_glut_cache_invalidate()       ope_glut_cache_invalidate()

Both sides write the same invalidation values, so this does not corrupt
hardware state, but it is an unsynchronized data race on those fields.

[ ... ]

> +	if (!ope->shared_ctx) {
> +		struct ope_ctx *ctx =3D ope_ctx_create(ope);
> +
> +		if (IS_ERR(ctx)) {
> +			ret =3D PTR_ERR(ctx);
> +			goto err_fh_del;
> +		}
> +	}
> +
> +	ope->open_count++;

[ ... ]

> +static void ope_ctx_put(struct ope_ctx *ctx)
> +{
> +	struct ope_dev *ope =3D ctx->ope;
> +
> +	guard(mutex)(&ope->mutex);
> +
> +	if (--ope->open_count !=3D 0)
> +		return;
> +
> +	ope->shared_ctx =3D NULL;
> +	scoped_guard(spinlock, &ope->ctx_lock)
> +		list_del(&ctx->list);
> +	ope_ctx_destroy(ctx);
> +}

[Severity: Medium]
Does destroying ope->shared_ctx when the last file descriptor closes wipe
configured V4L2 video-node state?

These are MC-centric video nodes rather than a per-fd M2M device, so
closing and reopening a node must not reset its configuration
(Documentation/userspace-api/media/v4l/open.rst).  Because ope_ctx_put()
destroys shared_ctx when open_count reaches zero, the next open recreates
it with default formats (24x16 SBGGR10P/NV24), framerate, and ISP params,
while ope_proc and ope_disp keep their subdev active states.  Separate
v4l2-ctl or v4l2-compliance calls then lose their format settings and hit
-EPIPE during link validation.

Keeping the single device-wide context alive for the lifetime of the device
(or preserving format and parameter state across close/open) would keep
video-node and subdev state in sync.

[ ... ]

> +	scoped_guard(spinlock, &ope->ctx_lock) {
> +		list_for_each_entry(ctx, &ope->ctx_list, list) {
> +			for (unsigned int i =3D 0; i < OPE_QUEUE_COUNT; i++)
> +				vb2_queue_error(&ctx->queues[i].vq);
> +		}
> +	}

[Severity: Medium]
Can calling vb2_queue_error() here without ctx->vbq_lock race with open
file handles modifying sibling bitfields in struct vb2_queue?

vb2_queue_error() performs a non-atomic q->error =3D 1 write on the 32-bit
bitfield word that also holds streaming, waiting_in_dqbuf, and is_busy,
which are serialized by q->lock (ctx->vbq_lock):

CPU0 (unbind)                       CPU1 (open fd)
ope_unregister()
  ope_stop_all_streams()            ope_release()
  ...                                 mutex_lock(&ctx->vbq_lock)
  spin_lock(&ope->ctx_lock)           vb2_queue_release()
  vb2_queue_error(vq)                   ... (writes sibling bitfields)
    q->error =3D 1  <-- RMW data race

A concurrent read-modify-write can lose updates to sibling bitfields or
drop q->error =3D 1.  Pinning shared_ctx and calling vb2_queue_error() under
ctx->vbq_lock (as ope_stop_all_streams() does) would serialize it properly.

[ ... ]

> +	ret =3D ope_v4l2_register(ope);
> +	if (ret) {
> +		platform_set_drvdata(pdev, NULL);
> +		return dev_err_probe(dev, ret, "V4L2 registration failed\n");
> +	}
> +
> +	/* Everything @ope_irq() touches is in place, let interrupts in */
> +	enable_irq(ope->irq);
> +
> +	/* Only now let userspace use the already visible video nodes */
> +	scoped_guard(mutex, &ope->mutex)
> +		WRITE_ONCE(ope->ready, true);

[Severity: Medium]
Can userspace openers such as udev's v4l_id fail with -ENODEV during
probe?

ope_v4l2_register() calls video_register_device() for all three video nodes
before registering subdevs, creating links, registering the media device,
and calling enable_irq(), while ope->ready is still false and ope->mutex is
not held.  Any open() triggered by the device add uevent before
WRITE_ONCE(ope->ready, true) hits if (!ope_hw_ready(ope)) in ope_open() and
fails with -ENODEV, causing udev to miss V4L2 capability properties.

Holding ope->mutex across registration (or enabling the IRQ and setting
ope->ready before exposing the video nodes) would avoid failing early
openers.

> diff --git a/drivers/media/platform/qcom/camss/ope/params.h b/drivers/med=
ia/platform/qcom/camss/ope/params.h
> new file mode 100644
> index 0000000000000..e525e8798c82d
> --- /dev/null
> +++ b/drivers/media/platform/qcom/camss/ope/params.h
> @@ -0,0 +1,98 @@

[ ... ]

> +	/* Neither flag: update the parameters, keep the module enabled or disa=
bled */
> +	if (!(block->header.flags & state_mask))
> +		hdr->flags =3D (hdr->flags & ~state_mask) | state;

[Severity: Low]
Does this handling of flags =3D=3D 0 contradict the prose in
Documentation/userspace-api/media/v4l/metafmt-qcom-isp.rst?

metafmt-qcom-isp.rst states that a block carrying
V4L2_ISP_PARAMS_FL_BLOCK_DISABLE bypasses the module and any other block
updates its configuration and leaves it enabled.  Here, when neither flag
is set, camss_isp_params_copy_block() preserves the prior disable state (as
in generic v4l2-isp.rst), so submitting color_correct or glut (which start
disabled in ope_default_config) with flags =3D=3D 0 leaves the module bypas=
sed.

[1] https://lore.kernel.org/r/b0bab6df-a9e0-46c9-8a41-7ff22dd8f7f9@linaro.o=
rg

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-camss-isp-=
ope-v15-0-ad8c9aa52cef@oss.qualcomm.com?part=3D5
