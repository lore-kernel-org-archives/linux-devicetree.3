Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822412;
	b=gio+lNcTX7C0MwYq1Npy2NP0i6lASiDLFeKDaVxDL/H3y42YQI2sbPwFlNGqi+7wQqf2
	 co42FZ5ICBkxRC5qqhofLDtq1ImD4cwEGe3nXAQiAWlYtBNqZoqEmbexDbtGK09s6ZztJ
	 zE+GImqZxWHTUsl8eCGRfYuYl9waMQLPldt71Uhh3xkEh4pcCn7naXe5d1sTceCNKLINn
	 EVCwAQPy7mPuWxNA83Qu2kPRzFgdEcBKTB7BmeJa/b6r9u4WGK/c1ieZ0THCd3HRdzXAo
	 dzzz95S9fWc5eXrp55hY4HNXUq+YCiqmw4Kh1Pm2zUIwzAkh/Ci6F87/zApZ+B9rZUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822412;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ueF9dW2lzBgtEesvbGz+8Y7pLETbEsx9ORuf+whvn/A=;
	b=JAoP9Uma/bJZnKO03ud0cs5tZdFqljrTo1gJrL7rdlfCTIQOjbiwpdfS9n/VjjL9q0tz
	 Az+Bc24DE+ZzzmIk1Fb5SKfVBPyrMcB5IIAogMFoN2Fxeok0f7UrJIRrQ+GIqgrUCijYI
	 6wGCSyRZyLcnTAooVmhRRnKHal/v7rOJqDMCQQ1tMPpkfk461H2Xc/Y0jRRONW8MjxSm/
	 QIRMv6301fcRo7n8ea4hCUrbhlvqiLXDQJaN/YoUl7f1YMs9DlxLIg8k2bVfFObDyfYTG
	 K01KADbR9uU3FM9laupJO1fsEH/GjL4yNVaUEz2TFb/X3mXX7M1UkHN+nFSE3ijJUWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hlgzEQQT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E630606A69E
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 13:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hlgzEQQT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C31011F0092B;
	Wed,  9 Dec 2026 13:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796822412;
	bh=ueF9dW2lzBgtEesvbGz+8Y7pLETbEsx9ORuf+whvn/A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hlgzEQQTBDdmzIcFoVmJh1mIBg13tD+7EWDzfyRwYAYJixFWzXFwxaXi8WkQsOJqV
	 QYL3uIankUhhW0hBCmd7UXJMzyGbxwQm0TfXfjAIqt7XvdJTc1a0ewqe8h3EsPNwUf
	 9gIK/oCCtic+dl95Zex4ZEPRXxXFZdfa6G6S/rEEtqtHaLuMg96mEaA9KpfYUI2lLV
	 W4GlYQ/wnuTPlsMWNYZrSAzYsRQZ8IcfDxYpyhC2hD0LcCEbP/vVuxckp3+vpi6GpL
	 IImCcNlPkyfZ4GDs0YjT9TBLFbbTqylnEVfBhOtas2fOlmxgq+NLy06ORzPy/CfTj1
	 KYADsBfx5SyCQ==
Message-ID: <sashiko-outbox-258797@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 4/5] media: platform: mediatek: Add MT8188 AIE facial
 landmark support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Justin Yeh" <justin.yeh@mediatek.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261209130227.1089985-5-justin.yeh@mediatek.com>
References: <20261209130227.1089985-1-justin.yeh@mediatek.com>
 <20261209130227.1089985-5-justin.yeh@mediatek.com>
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
Date: Wed, 09 Dec 2026 13:20:11 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] media: mtk-aie: missing validation of FLD dimensions, crops,
  and angles
- [High] media: mtk-aie: double-free and UAF of fd->fld_para in
  aie_init()/aie_uninit()
- [High] media: mtk-aie: 4.73 MiB contiguous FLD DMA alloc exceeds
  MAX_PAGE_ORDER
- [High] media: mtk-aie: leaked fd_stream_count and broken STATE_INIT
  check
- [High] media: mtk-aie: race between frame_done_worker, timeout, and
  stop_streaming
- [High] media: mtk-aie: hardcoded 0x2 DMA MSB registers in
  aie_execute() FLD mode
- [Medium] media: mtk-aie: oversized unaligned stack buffer in
  aie_get_fld_result()
- [Medium] media: mtk-aie: FLD early return in aie_prepare() skips reset
  and mode update
- [Medium] media: mtk-aie: unconditional FLD firmware load breaks
  FD/ATTR and slows start
- [Medium] media: mtk-aie: unlocked read of ctrl->p_cur in
  mtk_aie_fill_user_param()
- [Low] media: mtk-aie: duplicated FLD loops/writes, unused macros,
  misplaced comment
--

commit d8e4ce9244d9045498d2ab1b47346417a7a2f501
Author: Justin Yeh <justin.yeh@mediatek.com>

media: platform: mediatek: Add MT8188 AIE facial landmark support

This commit adds facial landmark detection (FLD) mode to the MT8188 AIE
driver, including FLD firmware loading, DMA buffer allocation, register
programming, and result parsing for up to V4L2_MTK_AIE_FLD_MAX_FACES
faces per frame.

> diff --git a/drivers/media/platform/mediatek/aie/mtk_aie_drv.c b/drivers/=
media/platform/mediatek/aie/mtk_aie_drv.c
> index b3520056e8a95..ab6796a791f22 100644
> --- a/drivers/media/platform/mediatek/aie/mtk_aie_drv.c
> +++ b/drivers/media/platform/mediatek/aie/mtk_aie_drv.c

[ ... ]

> @@ -900,6 +948,30 @@ static int aie_alloc_fddma_buf(struct mtk_aie_dev *f=
d)
>  	return ret;
>  }
> =20
> +static int aie_alloc_fld_buf(struct mtk_aie_dev *fd)
> +{
> +	int ret =3D -EINVAL;
> +	u32 alloc_size =3D 0;
> +
> +	alloc_size =3D fd->fld_step_size;
> +	dev_dbg(fd->dev, "FLD STEP:");
> +	ret =3D aie_imem_alloc(fd, alloc_size, &fd->fd_fld_step_data);
> +	if (ret)
> +		return ret;

[Severity: High]
Does this single dma_alloc_coherent() call exceed MAX_PAGE_ORDER?

aie_update_buf_params() sums all 76 entries of fld_step_align_size into
fd->fld_step_size, totaling 4,956,544 bytes (order 11 on 4 KiB pages,
above MAX_PAGE_ORDER of 10).  The MT8188 aie@15310000 DT node has no
iommus property, so without sufficient CMA, dma_direct_alloc() falls back
to alloc_pages_exact_nid() and fails VIDIOC_STREAMON with -ENOMEM for all
AIE modes.

Because aie_execute() programs a separate base-address register for each
step and forest buffer (the largest being 300 KiB), allocating per-step or
per-forest buffers would avoid exceeding MAX_PAGE_ORDER.

[ ... ]

> @@ -1753,6 +1850,108 @@ static int aie_load_fw(struct mtk_aie_dev *fd)
>  		}
>  	}
> =20
> +	if (fd->variant->fld_enable) {
> +		ret =3D sprintf(name, "%s/config/aie_fld_blink_weight_forest14.bin", s=
el_folder);
> +		if (ret < 0)
> +			return ret;
> +
> +		ret =3D aie_copy_fw(fd,
> +				  name,
> +				  fd->fld_para->fld_step_va[FLD_STEP_BLINK][14],
> +				  fld_step_align_size[FLD_STEP_BLINK][14]
> +			);
> +		if (ret)
> +			return ret;

[Severity: Medium]
Should missing FLD firmware or unused FLD mode break FD and attribute
streams on MT8188?

aie_31_drvdata sets fld_enable =3D 1 unconditionally, so every
VIDIOC_STREAMON synchronously runs 76 request_firmware() calls (~4.73 MiB)
under vfd_lock and discards the buffers on VIDIOC_STREAMOFF.  If any FLD
blob is absent, aie_init() fails and prevents FDMODE and ATTRIBUTEMODE
from starting, while normal FD/ATTR stream starts pay the latency of
reloading all 76 files every time.

Loading the FLD firmware lazily on first FLDMODE use (or disabling only
FLDMODE when the blobs are missing) would avoid both issues.

[ ... ]

> @@ -2571,6 +2774,12 @@ int aie_init(struct mtk_aie_dev *fd, struct v4l2_m=
tk_aie_init *user_init)
>  	if (!fd->dma_para)
>  		goto kmalloc_fail;
> =20
> +	if (fd->variant->fld_enable) {
> +		fd->fld_para =3D kmalloc_obj(*fd->fld_para);
> +		if (!fd->fld_para)
> +			goto kmalloc_fail;
> +	}

[ ... ]

> @@ -2628,11 +2846,14 @@ int aie_init(struct mtk_aie_dev *fd, struct v4l2_=
mtk_aie_init *user_init)
>  	aie_free_dram_buf(fd);
>  	aie_free_output_buf(fd);
>  	aie_free_fddma_buf(fd);
> +	if (fd->variant->fld_enable)
> +		aie_free_fld_buf(fd);
> =20
>  kmalloc_fail:
>  	kfree(fd->base_para);
>  	kfree(fd->attr_para);
>  	kfree(fd->dma_para);
> +	kfree(fd->fld_para);
> =20
>  	dev_err(fd->dev, "Failed to init aie\n");
> =20
> @@ -2647,9 +2868,13 @@ void aie_uninit(struct mtk_aie_dev *fd)
>  	aie_free_output_buf(fd);
>  	aie_free_fddma_buf(fd);
> =20
> +	if (fd->variant->fld_enable)
> +		aie_free_fld_buf(fd);
> +
>  	kfree(fd->base_para);
>  	kfree(fd->attr_para);
>  	kfree(fd->dma_para);
> +	kfree(fd->fld_para);
>  }

[Severity: High]
Can kfree(fd->fld_para) double free a stale pointer across STREAMOFF and
a later failed aie_init()?

Neither kmalloc_fail nor aie_uninit() resets fd->fld_para (or base_para,
attr_para, dma_para) to NULL after kfree().  After a normal STREAMOFF or
failed aie_init(), if a subsequent aie_init() fails an earlier
kmalloc_obj() call, it jumps to kmalloc_fail and frees fd->fld_para a
second time.

Clearing all four pointers to NULL after kfree() in both aie_init() and
aie_uninit() prevents the double free and dangling pointer.

>  /* Validate everything user space controls before it is used as an index=
. */
> @@ -2658,9 +2883,19 @@ static int aie_check_cfg(struct mtk_aie_dev *fd, c=
onst struct aie_enq_info *cfg)
>  	const struct v4l2_mtk_aie_roi *roi =3D &cfg->src_roi;
>  	u32 crop_w, crop_h, pym_w, pym_h;
> =20
> -	if (cfg->sel_mode !=3D FDMODE && cfg->sel_mode !=3D ATTRIBUTEMODE)
> +	if (cfg->sel_mode !=3D FDMODE && cfg->sel_mode !=3D ATTRIBUTEMODE &&
> +	    cfg->sel_mode !=3D FLDMODE)
>  		return -EINVAL;
> =20
> +	if (cfg->sel_mode =3D=3D FLDMODE) {
> +		if (!fd->variant->fld_enable)
> +			return -EINVAL;
> +		if (cfg->fld_face_num =3D=3D 0 ||
> +		    cfg->fld_face_num > FLD_MAX_FRAME)
> +			return -EINVAL;
> +		return 0;
> +	}

[Severity: High]
Does FLDMODE skip validation of src_img_width, src_img_height,
fld_input[].crop_*, and fld_input[].rip/rop?

V4L2_CID_MTK_AIE_PARAM is a raw U32 array with no framework clamping, and
the early return in aie_prepare() also bypasses the max_img_width and
max_img_height check.  aie_execute() then shifts and ORs these unvalidated
values directly into FLD_SRC_WD_HT and fld_face_info_{0,1,2}[].

A user with access to the video device can queue a small source buffer
with oversized dimensions or out-of-bounds crop boxes, causing out-of-bounds
DMA reads or silently corrupting adjacent packed register fields.

[ ... ]

> @@ -2724,6 +2959,13 @@ int aie_prepare(struct mtk_aie_dev *fd, struct aie=
_enq_info *aie_cfg)
>  		return ret;
>  	}
> =20
> +	if (fd->variant->fld_enable) {
> +		if (aie_cfg->sel_mode =3D=3D FLDMODE) { /* FLD don't need to prepare b=
uf */
> +			dev_dbg(fd->dev, "FLD, Mode: %d", aie_cfg->sel_mode);
> +			return 0;
> +		}
> +	}

[Severity: Medium]
Does returning early here skip aie_reset_output_buf() and leave
fd->reg_cfg.fd_mode stale?

aie_prepare() is the only caller of aie_reset_output_buf(), so the new
FLDMODE memset in aie_reset_output_buf() is dead code and stale landmark
output remains in fd->fld_para->fld_output_va across jobs.  In addition,
fd->reg_cfg.fd_mode stays 0 (FDMODE), causing mtk_aie_frame_done_worker()
to spuriously read AIE_RESULT_0_REG and AIE_RESULT_1_REG on every FLD
completion.

[ ... ]

> @@ -2855,10 +3097,285 @@ static void aie_execute_face_attr(struct mtk_aie=
_dev *fd, u32 nr_pyramid)

[ ... ]

> +			writel(fd->fld_para->fld_step_pa[FLD_STEP_CV][0],
> +			       fd->fd_base + FLD_PL_IN_BASE_ADDR_2_0);
> +			writel(fd->fld_para->fld_step_pa[FLD_STEP_CV][1],
> +			       fd->fd_base + FLD_PL_IN_BASE_ADDR_2_1);

[Severity: Low]
These 75 unrolled writel() calls across five contiguous 4-byte-strided
register banks can be collapsed into a single 15-iteration loop.

Similarly, the five identical loops in aie_load_fw() differ only in format
string and step index, the six FLD_*_SIZE macros in mtk_aie.h are unused,
and the "AIE 3.X FLD firmware buffer" comment in struct mtk_aie_dev sits
above struct media_device mdev instead of fd_fld_step_data.

[ ... ]

> +			/* */
> +			writel(0x22222222,
> +			       fd->fd_base + FLD_PL_IN_BASE_ADDR_0_0_7_MSB);
> +			writel(0x02222222,
> +			       fd->fd_base + FLD_PL_IN_BASE_ADDR_0_8_15_MSB);

[ ... ]

> +			writel(0x22222222,
> +			       fd->fd_base + FLD_BASE_ADDR_FACE_0_7_MSB);
> +			writel(0x02222222,
> +			       fd->fd_base + FLD_BASE_ADDR_FACE_8_14_MSB);
> +			writel(0x00000002,
> +			       fd->fd_base + FLD_TR_OUT_BASE_ADDR_0_MSB);
> +			writel(0x00000002,
> +			       fd->fd_base + FLD_PP_OUT_BASE_ADDR_0_MSB);

[Severity: High]
Can hardcoding 0x2 in all FLD MSB address registers direct hardware DMA to
the wrong 34-bit addresses?

mtk_aie_probe() sets a 34-bit DMA mask, and the in-tree MT8188
aie@15310000 node has no iommus property, so DMA allocations use physical
DRAM addresses (starting at 0x40000000, upper bits 0 or 1 rather than 2).
In addition, aie_enq_info.src_img_addr is a u32 and truncates
vb2_dma_contig_plane_dma_addr().

When upper_32_bits() is not 2, FLD DMA reads and output writes target
bogus addresses (0x2_0000_0000 | lower_32_bits(addr)), causing DMA faults
or corrupting unrelated memory on boards with RAM mapped above 8 GiB.
Deriving the MSB registers from upper_32_bits() of each dma_addr_t and
storing src_img_addr as dma_addr_t would fix this.

[ ... ]

> @@ -3028,3 +3545,37 @@ void aie_get_attr_result(struct mtk_aie_dev *fd,
>  	out->race[2] =3D aie_get_lo16(*(attr_race_result + 1));
>  }
> =20
> +void aie_get_fld_result(struct mtk_aie_dev *fd, struct aie_enq_info *aie=
_cfg,
> +			struct v4l2_mtk_aie_result *res)
> +{
> +	int i =3D 0, j =3D 0;
> +	u16 *out_parsing =3D NULL;
> +	u8 fld_rlt[FLD_MAX_FRAME][FLD_OUTPUT_SIZE];
> +
> +	memcpy(fld_rlt, fd->fld_para->fld_output_va, sizeof(fld_rlt));
> +
> +	for (j =3D 0; j < aie_cfg->fld_face_num; j++) {
> +		out_parsing =3D (unsigned short *)&fld_rlt[j][0];

[Severity: Medium]
Does the 1680-byte local fld_rlt array exceed CONFIG_FRAME_WARN on 32-bit
builds?

VIDEO_MTK_AIE has no 64BIT dependency, and the default FRAME_WARN on
32-bit builds is 1280 bytes, so this fails the build with WERROR=3Dy.
Casting the 1-byte-aligned u8 array to unsigned short * also risks
unaligned 16-bit accesses, omits le16_to_cpu() conversion, and copies all
15 frames from coherent DMA memory even when fld_face_num is smaller.

Reading directly from fd->fld_para->fld_output_va (or a single 112-byte
__le16 buffer per face) avoids the large stack frame and alignment issues.

> diff --git a/drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c b/drivers=
/media/platform/mediatek/aie/mtk_aie_v4l2.c
> index ab3a612900f06..99605c2e52950 100644
> --- a/drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c
> +++ b/drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c
> @@ -986,6 +986,8 @@ static int mtk_aie_prepare_job(struct mtk_aie_ctx *ct=
x,
>  	cfg->en_padding =3D param.en_padding;
>  	cfg->src_padding =3D param.src_padding;
>  	cfg->freq_level =3D param.freq_level;
> +	cfg->fld_face_num =3D param.fld_face_num;
> +	memcpy(cfg->fld_input, param.fld_input, sizeof(cfg->fld_input));

[Severity: Medium]
Can mtk_aie_fill_user_param() read ctrl->p_cur.p_u32 without holding
v4l2_ctrl_lock(ctrl)?

mtk_aie_device_run() can run asynchronously from v4l2_m2m_device_run_work()
holding only fd->fd_lock, and v4l2_ctrl_find() drops hdl->lock before
returning:

drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c:mtk_aie_fill_user_param(=
) {
	...
	ctrl =3D v4l2_ctrl_find(hdl, V4L2_CID_MTK_AIE_PARAM);
	if (!ctrl) {
		dev_err(fd->dev, "NO V4L2_CID_MTK_AIE_PARAM!\n");
		return -EINVAL;
	}

	memcpy(user_param, ctrl->p_cur.p_u32, sizeof(*user_param));
	...
}

A concurrent VIDIOC_S_EXT_CTRLS ioctl updating V4L2_CID_MTK_AIE_PARAM can
cause a data race and torn read of mode, fld_face_num, and fld_input[].

[Severity: High]
Can a failed aie_init() leak fd->fd_stream_count and let a later job
dereference NULL or freed fd->fld_para?

mtk_aie_vb2_start_streaming() increments fd->fd_stream_count before
calling mtk_aie_hw_connect() and does not decrement it on failure, while
mtk_aie_device_run() checks the wrong bitmask condition:

drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c:mtk_aie_vb2_start_stream=
ing() {
	...
	if (vq->type =3D=3D V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE) {
		fd->fd_stream_count++;
		if (fd->fd_stream_count =3D=3D 1)
			return mtk_aie_hw_connect(ctx->fd_dev);
	}
	...
}

drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c:mtk_aie_device_run() {
	...
	if (!(fd->fd_state & (STATE_INIT | STATE_OPEN))) {
		dev_err(fd->dev, "%s fd state fail: %d\n", __func__,
			fd->fd_state);
		goto err_job_finish;
	}
	...
}

If aie_init() fails (for example due to a missing FLD firmware blob), a
second VIDIOC_STREAMON increments fd_stream_count to 2 and returns 0
without initializing hardware.  Because STATE_OPEN is still set, the
bitwise AND in mtk_aie_device_run() passes even with STATE_INIT clear,
allowing aie_execute() to dereference NULL or freed fd->fld_para.

[ ... ]

> @@ -1186,6 +1188,10 @@ static void mtk_aie_frame_done_worker(struct work_=
struct *work)
>  	case ATTRIBUTEMODE:
>  		aie_get_attr_result(fd, fd->result);
>  		break;
> +	case FLDMODE:
> +		if (fd->variant->fld_enable)
> +			aie_get_fld_result(fd, fd->aie_cfg, fd->result);
> +		break;

[Severity: High]
Can mtk_aie_frame_done_worker() race with mtk_aie_job_timeout_work() and
mtk_aie_vb2_stop_streaming() to cause a use-after-free on fd->fld_para?

mtk_aie_frame_done_worker() reads AIE_RESULT_* registers and calls
aie_get_fld_result() before checking cancel_delayed_work(&fd->job_timeout_w=
ork),
while mtk_aie_job_timeout_work() completes the job without cancelling
fd->req_work.work and mtk_aie_vb2_stop_streaming() runs aie_uninit()
without flushing fd->frame_done_wq:

CPU0 (mtk_aie_job_timeout_work)   CPU1 (mtk_aie_frame_done_worker)
mtk_aie_hw_job_finish()
  pm_runtime_put()
  v4l2_m2m_job_finish()
  complete_all(&fd_job_finished)
                                  readl(AIE_RESULT_0_REG)  <-- unclocked MM=
IO
mtk_aie_vb2_stop_streaming()
  mtk_aie_job_wait_finish()
  aie_uninit()
    aie_free_fld_buf()
    kfree(fd->fld_para)
                                  aie_get_fld_result()
                                    fd->fld_para->...  <-- use-after-free

If another job starts immediately after the timeout instead of STREAMOFF,
the late frame_done_worker also overwrites the new job's fd->result and
cancels the new job's job_timeout_work, finishing it while hardware DMA is
still running.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209130227.1089=
985-1-justin.yeh@mediatek.com?part=3D4
