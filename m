Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419271;
	b=WFrXTcnNpxkeuOX5idX3VTPMSLiu8q9/+bIx68YA967ZVzBpav57r26CdvSsVdlSV+80
	 nmE/6q8TPPUnxD3zz7Lp/xXojPagW9vKSJ1TPV1WND0gannhBoojwjUW9p6LZWppewrzF
	 lJ3n3jo39ipwIjyZ7VikgqA/lMDKyvC4wqh7D+dK1+ZczyAe5CCKZnkClFDxJcxmBXEF0
	 toEgsLQe5/SJeXGnSs3/7fTc6nK3fkuh42zC4k3pSbk5soXoKiFW+Id5Ew9hnhfU084UG
	 lWiWjP+Ez5hWBounR9jVrZ49imahWveFXDJgpvu4E06X2cv+fkmEAZcuYu34NYy1dlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419271;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CJo35rlcmXgsd/AEcsBreZHaBCRYXptAjeWsoXFQbAA=;
	b=TkE+NMWZgPB8ZmIhWQmXwfg9CUMKEQN7cNf2f0JHyxd9RuCynv/x+FtgXGOYd0FYwM76
	 PYTcSyQ8InUATIAD9Qjq8uhBwXX5vKUl2qtp6+h4MPiLi8Hy0qEYb6Go2oPfAgbNJ4mzU
	 OTSKnAidu64+Mo6wNwxlXQSiP6tLuoPgMyfpEVMHvD0lQODHlKfAa9ZsowgJLpVYqAQRQ
	 b3Qon3HIGyh1v8+d4P4omJSPeG4FDbNd7/q6fTvI/59ZhlD9MOL3II3SFBnH2jhsZUtpL
	 WMOJMl87yRKJcFCrXNi8TVD9c377AvS81M6b4a+p9ZsT7TlZE4wwsO/bnWq0JwPCoNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KqdyZgT5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 147DF606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KqdyZgT5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 521CF1F00936;
	Wed, 16 Dec 2026 11:07:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797419270;
	bh=CJo35rlcmXgsd/AEcsBreZHaBCRYXptAjeWsoXFQbAA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KqdyZgT5y6SE+EVLcOqJKTPshqT2oNhXJsNQg7jkj8e7dpTwwh+vEDZaWALx8/4rL
	 8mYz/+gxnZpnMA6Op8fhS7hL4TSMIU9LGWrw46FXGX2anSIvnQhQBKdkyLukz7wes3
	 kPfFlvfyEo5RUZGjTT3MKSV0wi+fby4GrAmE1tmZMhEy7EbfJW4X0/JFSM/w3shDxv
	 fUz7d0LyqBNdAKpOcLbwPhFfbjf38UjsIgleIJM2ta/dXvx5EUoHewmKEq4IOy49xZ
	 e9InOKjTL6KKs0VuEr9zLDxm+zgS1PXGJfxuOFCbDIGpJjIzm3YGxYy2mYBmSbCBi6
	 iObkq4y43apyg==
Message-ID: <sashiko-outbox-272849@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 4/5] media: platform: mediatek: Add MT8188 AIE facial
 landmark support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Justin Yeh" <justin.yeh@mediatek.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261216103924.1202381-5-justin.yeh@mediatek.com>
References: <20261216103924.1202381-1-justin.yeh@mediatek.com>
 <20261216103924.1202381-5-justin.yeh@mediatek.com>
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
Date: Wed, 16 Dec 2026 11:07:49 +0000

Thank you for your contribution! Sashiko AI review found 24 potential
issues to consider:
- [High] media: mtk-aie: broken optional FLD firmware error handling in
  aie_init()
- [High] media: mtk-aie: leak of FLD DMA buffers when aie_load_fw()
  disables FLD
- [High] media: mtk-aie: unvalidated FLD dimensions, crops, and angles
  in DMA regs
- [High] media: mtk-aie: hardcoded 0x2 DMA MSBs and u32 truncation in
  FLD mode
- [High] media: mtk-aie: u32 cast in aie_prepare() truncates 34-bit ATTR
  DMA addresses
- [High] media: mtk-aie: unsafe IRQ and workqueue teardown in
  mtk_aie_remove()
- [High] media: mtk-aie: stop_streaming frees buffers while job or
  timeout runs
- [High] media: mtk-aie: race between frame_done_worker and
  job_timeout_work
- [High] media: mtk-aie: OOB read/write via timeout race in
  aie_get_fld_result()
- [High] media: mtk-aie: completion race in mtk_aie_hw_job_finish()
- [High] media: mtk-aie: unvalidated V4L2 param overrides allow OOB DMA
  reads
- [Medium] media: mtk-aie: FLD early return in aie_prepare() skips reset
  and mode set
- [Medium] media: mtk-aie: 32-bit dma_addr_t shift overflow and missed
  check in rs
- [Medium] media: mtk-aie: raw right-shift by 32 on dma_addr_t without
  upper_32_bits()
- [Medium] media: mtk-aie: request_firmware() used for optional FLD
  blobs in STREAMON
- [Medium] media: mtk-aie: unconditional 4.7 MiB FLD DMA alloc and 76 fw
  loads per STREAMON
- [Medium] media: mtk-aie: probe error path destroys workqueue while IRQ
  is active
- [Medium] media: mtk-aie: shared IRQ handler reads MMIO while clocks
  are off
- [Medium] media: mtk-aie: debugfs files exposed before tr_info.lock
  initialization
- [Medium] media: mtk-aie: mtk_aie_return_all_buffers() strands capture
  buffers
- [Medium] media: mtk-aie: broken state bitmask check in
  mtk_aie_device_run()
- [Low] media: mtk-aie: undisclosed unrelated fixes and author removal
  in patch
- [Low] media: mtk-aie: duplicated FLD loops/writes, unused macros,
  misplaced comment
- [Low] media: mtk-aie: unsynchronized access to debugfs trigger_dump
--

commit 434fb1fc16986fc378f1d4b9888401383769edae
Author: Justin Yeh <justin.yeh@mediatek.com>

> media: platform: mediatek: Add MT8188 AIE facial landmark support
>
> Add the facial landmark detection (FLD) mode to the MT8188 AIE driver.
>
> This mode takes the face boxes found by a previous face detection run and
> locates eleven landmarks per face, plus a blink score and a confidence
> value. It is a separate hardware path: the driver loads a different set
> of firmware blobs, programs a different register window and uses its own
> step and output DMA buffers, so the mode is only enabled for variants
> that advertise it.
>
> The step buffers are allocated one by one rather than as a single block,
> because together they are larger than the maximum contiguous allocation
> the page allocator serves. Several of them are unused and have a size of
> zero; those are skipped.
>
> The landmark blobs are optional: when they are not present on the device
> only this mode is turned off, face detection and the attribute engine
> keep working.
>
> Up to V4L2_MTK_AIE_FLD_MAX_FACES faces are processed per frame.
>
> Signed-off-by: Justin Yeh <justin.yeh@mediatek.com>

[Severity: Low]
The commit message describes only FLD support, but this patch also bundles
several unrelated fixes and changes: removing the blocking wait in
mtk_vfd_fop_poll(), adding VIDIOC_CREATE_BUFS size validation in
mtk_aie_vb2_queue_setup(), adding the missing mutex_unlock() in
aie_dumpinfo(), removing a duplicate IRQ request in mtk_aie_probe(),
switching aie_debug_trigger_fops to simple_open, and deleting the original
Author header lines and MODULE_AUTHOR("Fish Wu <fish.wu@mediatek.com>").

Should the unrelated fixes be folded into the earlier patches in the series
that introduced them, and the author attribution either kept or explained?

> diff --git a/drivers/media/platform/mediatek/aie/mtk_aie_drv.c b/drivers/=
media/platform/mediatek/aie/mtk_aie_drv.c
> index 4038fefa875ad..817491971f30b 100644
> --- a/drivers/media/platform/mediatek/aie/mtk_aie_drv.c
> +++ b/drivers/media/platform/mediatek/aie/mtk_aie_drv.c

[ ... ]

> @@ -1599,10 +1718,15 @@ static int aie_copy_fw(struct mtk_aie_dev *fd, co=
nst char *name, void *buf,
>
>  	ret =3D request_firmware(&fw, name, fd->dev);
>  	if (ret =3D=3D 0) {
> -		if (size >=3D fw->size)
> +		if (size >=3D fw->size) {
>  			memcpy(buf, fw->data, fw->size);
> -		else
> +		} else {
> +			dev_dbg(fd->dev, "%s: buffer %u < fw %zu\n",
> +				name, size, fw->size);
>  			ret =3D -EINVAL;
> +		}
> +	} else {
> +		dev_dbg(fd->dev, "%s: request_firmware %d\n", name, ret);
>  	}

[Severity: Medium]
Should the optional FLD blobs use request_firmware_direct() instead of
request_firmware()?

When FLD firmware is absent and sysfs/usermode-helper fallback is enabled,
request_firmware() stalls VIDIOC_STREAMON for up to 60 seconds while holding
fd->vfd_lock on every stream start, and emits missing-firmware warnings even
when fallback is disabled.

[ ... ]

> @@ -2117,6 +2343,16 @@ static int aie_config_rs(struct mtk_aie_dev *fd, s=
truct aie_enq_info *aie_cfg)
>  		rs_tbl[i]->fdrz_y_mag =3D ymag_0;
>
>  		if (fd->variant->hw_version =3D=3D 31) {
> +			/*
> +			 * The base address registers in this table only carry
> +			 * the low 32 bits; the high bits of every address are
> +			 * expected to be 2, which is where the IOMMU puts the
> +			 * image buffers. Warn if a buffer lands elsewhere
> +			 * instead of programming a wrong address.
> +			 */
> +			for (k =3D 0; k < 3; k++)
> +				WARN_ON_ONCE(fd->base_para->rs_pym_rst_pa[i][k] >> 32
> +					     !=3D 2);
>  			rs_tbl[i]->reserved[0] =3D 0x02020202;
>  			rs_tbl[i]->reserved[1] =3D 0x02020202;
>  		}

[Severity: Medium]
Will shifting dma_addr_t directly by 32 trigger -Wshift-count-overflow on
32-bit builds where ARCH_DMA_ADDR_T_64BIT is not set?  VIDEO_MTK_AIE only
depends on VIDEO_DEV and OF, so this should use upper_32_bits().

This check also misses rs_pym_rst_pa[i + 1][k] (pyramid level 2 when i =3D=
=3D 1),
even though rs_tbl[1] programs those output addresses with the same hardcod=
ed
0x02020202 MSBs.

[ ... ]

> @@ -2596,15 +2840,32 @@ int aie_init(struct mtk_aie_dev *fd, struct v4l2_=
mtk_aie_init *user_init)
>  	if (ret)
>  		goto free_all;
>
> +	if (fd->fld_available) {
> +		ret =3D aie_alloc_fld_buf(fd);
> +		if (ret)
> +			goto free_all;
> +	}

[Severity: Medium]
Does every VIDIOC_STREAMON on MT8188 need to allocate all 77 coherent FLD D=
MA
buffers (~4.73 MiB, including fifteen 307,200-byte allocations) and read 76
firmware blobs (~4.95 MiB) even when FLDMODE is never used or FLD firmware =
is
absent?

If any FLD allocation fails under memory pressure, goto free_all also aborts
STREAMON for face detection and attribute modes.  Allocating and loading FLD
lazily (or keeping it cached across sessions) would avoid this overhead.

>  	aie_arrange_fddma_buf(fd);
>  	aie_arrange_kernel_buf(fd);
>  	aie_arrange_attrdma_buf(fd);
>  	aie_arrange_result_dma_buf(fd);
>
> +	if (fd->fld_available)
> +		aie_arrange_fld_buf(fd);
> +
>  	ret =3D aie_load_fw(fd);
>  	if (ret) {
> -		dev_err(fd->dev, "Failed to load aie fw\n");
> -		goto free_all;
> +		dev_err(fd->dev, "aie_load_fw failed: %d\n", ret);
> +		if (!fd->variant->fld_enable)
> +			goto free_all;
> +		/*
> +		 * The FLD blobs are optional: without them only landmark
> +		 * detection is unavailable, face detection and the attribute
> +		 * engine still work.
> +		 */
> +		dev_warn(fd->dev, "FLD firmware missing, disabling landmark mode\n");
> +		fd->fld_available =3D false;
>  	}
>
>  	fd->fd_state |=3D STATE_INIT;

[Severity: High]
Can optional FLD fallback work here when ret is never reset to 0 before
returning from aie_init()?

When FLD firmware is missing on MT8188, aie_init() still returns the non-ze=
ro
ret, so mtk_aie_vb2_start_streaming() fails VIDIOC_STREAMON and breaks FD a=
nd
attribute modes.  Because start_streaming() failed, stop_streaming() and
aie_uninit() never run, leaking every slab and coherent DMA allocation made
during aie_init().

In addition, aie_load_fw() loads mandatory FD/ATTR blobs and optional FLD
blobs under the same return value, so any mandatory FD/ATTR firmware failure
on MT8188 is misclassified as missing FLD firmware and leaves STATE_INIT se=
t;
a retried VIDIOC_STREAMON then hits "if (fd->fd_state & STATE_INIT) return =
0"
and runs hardware with unpopulated DMA buffers.  Loading optional FLD blobs
in a separate helper would keep the two failure paths distinct.

[ ... ]

> @@ -2639,12 +2904,17 @@ void aie_uninit(struct mtk_aie_dev *fd)
>  	aie_free_output_buf(fd);
>  	aie_free_fddma_buf(fd);
>
> +	if (fd->fld_available)
> +		aie_free_fld_buf(fd);

[Severity: High]
Does this leak all 77 coherent FLD DMA buffers (~4.73 MiB) whenever
aie_load_fw() disables FLD?

aie_init() allocates those buffers while fd->fld_available is true, then se=
ts
fd->fld_available =3D false on firmware load failure without calling
aie_free_fld_buf().  aie_uninit() then skips aie_free_fld_buf(), and the ne=
xt
STREAMON overwrites fd_fld_step_data and fd_fld_out_hw with fresh coherent
allocations.  Calling aie_free_fld_buf() when disabling FLD (and
unconditionally in aie_uninit(), since aie_imem_free() checks bufinfo->va)
avoids the leak.

[ ... ]

> @@ -2653,9 +2923,19 @@ static int aie_check_cfg(struct mtk_aie_dev *fd, c=
onst struct aie_enq_info *cfg)
>  	const struct v4l2_mtk_aie_roi *roi =3D &cfg->src_roi;
>  	u32 crop_w, crop_h, pym_w, pym_h;
>
> -	if (cfg->sel_mode !=3D FDMODE && cfg->sel_mode !=3D ATTRIBUTEMODE)
> +	if (cfg->sel_mode !=3D FDMODE && cfg->sel_mode !=3D ATTRIBUTEMODE &&
> +	    cfg->sel_mode !=3D FLDMODE)
>  		return -EINVAL;
>
> +	if (cfg->sel_mode =3D=3D FLDMODE) {
> +		if (!fd->fld_available)
> +			return -EINVAL;
> +		if (cfg->fld_face_num =3D=3D 0 ||
> +		    cfg->fld_face_num > FLD_MAX_FRAME)
> +			return -EINVAL;
> +		return 0;
> +	}

[Severity: High]
Should aie_check_cfg() validate src_img_width, src_img_height, the queued
source buffer size, fld_input[] crop bounds, and rip/rop for FLDMODE?

aie_execute() packs those 32-bit userspace values unmasked into
FLD_SRC_WD_HT and fld_face_info_{0,1,2}.  Userspace can queue a tiny source
buffer while passing oversized dimensions or out-of-bounds crops to trigger
out-of-bounds FLD DMA reads, and oversized lower fields (such as rop > 0xf =
or
crop_y1 > 0xffff) overflow into adjacent bitfields in the same register.

[ ... ]

> @@ -2727,6 +3007,13 @@ int aie_prepare(struct mtk_aie_dev *fd, struct aie=
_enq_info *aie_cfg)
>  		return ret;
>  	}
>
> +	if (fd->fld_available) {
> +		if (aie_cfg->sel_mode =3D=3D FLDMODE) { /* FLD don't need to prepare b=
uf */
> +			dev_dbg(fd->dev, "FLD, Mode: %d", aie_cfg->sel_mode);
> +			return 0;
> +		}
> +	}

[Severity: Medium]
Does returning early here for FLDMODE skip aie_reset_output_buf(), leaving
the new FLDMODE branch in aie_reset_output_buf() unreachable and keeping
stale output bytes in fd->fld_para->fld_output_va between runs?

It also skips resetting fd->reg_cfg, checking max_img_width/height, and
setting fd->reg_cfg.fd_mode =3D FLDMODE, so mtk_aie_frame_done_worker() see=
s a
stale FDMODE value and spuriously reads AIE_RESULT_0_REG and AIE_RESULT_1_R=
EG
on every FLD completion.

[ ... ]

> @@ -2852,12 +3139,13 @@ static void aie_execute_face_attr(struct mtk_aie_=
dev *fd, u32 nr_pyramid)
>  		writel(0x00001A00, fd->fd_base + AIE_LOOP_REG);
>  	}
>  	writel(0x1, fd->fd_base + AIE_INT_EN_REG);
> -	writel((u32)fd->reg_cfg.rs_adr, fd->fd_base + AIE_RS_CON_BASE_ADR_REG);
> -	writel((u32)fd->reg_cfg.fd_adr, fd->fd_base + AIE_FD_CON_BASE_ADR_REG);
> -	writel((u32)fd->reg_cfg.yuv2rgb_adr,
> +	writel(fd->reg_cfg.rs_adr, fd->fd_base + AIE_RS_CON_BASE_ADR_REG);
> +	writel(fd->reg_cfg.fd_adr, fd->fd_base + AIE_FD_CON_BASE_ADR_REG);
> +	writel(fd->reg_cfg.yuv2rgb_adr,
>  	       fd->fd_base + AIE_YUV2RGB_CON_BASE_ADR_REG);
>
>  	if (fd->variant->hw_version =3D=3D 31) {
> +		/* The base address registers only hold the low 32 bits. */
>  		writel((u32)(fd->reg_cfg.yuv2rgb_adr >> 32),
>  		       fd->fd_base + AIE_YUV2RGB_CON_BASE_ADR_MSB);

[Severity: High]
Are AIE_YUV2RGB_CON_BASE_ADR_MSB and AIE_FD_CON_BASE_ADR_MSB always
programmed as 0 in ATTRIBUTEMODE?

In aie_prepare(), the ATTRIBUTEMODE branch casts both dma_addr_t addresses =
to
u32 before storing them into fd->reg_cfg:

drivers/media/platform/mediatek/aie/mtk_aie_drv.c:aie_prepare() {
	...
	} else if (aie_cfg->sel_mode =3D=3D ATTRIBUTEMODE) {
		fd->reg_cfg.yuv2rgb_adr =3D
			(u32)fd->base_para->attr_yuv2rgb_cfg_pa[0];
		fd->reg_cfg.fd_adr =3D
			(u32)fd->base_para->attr_fd_cfg_pa[0];
	}
	...
}

Whenever coherent buffers sit above 4 GiB on MT8188 (which uses a 34-bit DMA
mask), ATTRIBUTEMODE fetches its configuration tables from the wrong 34-bit
DMA address.

[Severity: Medium]
Can the raw ">> 32" shifts on dma_addr_t fields yuv2rgb_adr, rs_adr, and
fd_adr here trigger -Wshift-count-overflow on 32-bit builds without
CONFIG_ARCH_DMA_ADDR_T_64BIT?

Using upper_32_bits() here (and in aie_config_rs()) avoids undefined behavi=
or
and build failures under CONFIG_WERROR=3Dy.

[ ... ]

> +			/* 6 steps */
> +			writel(fd->fld_para->fld_step_pa[FLD_STEP_BLINK][14],
> +			       fd->fd_base + FLD_BS_IN_BASE_ADDR_14);
> +
> +			writel(fd->fld_para->fld_step_pa[FLD_STEP_CV][0],
> +			       fd->fd_base + FLD_PL_IN_BASE_ADDR_2_0);
> +			writel(fd->fld_para->fld_step_pa[FLD_STEP_CV][1],
> +			       fd->fd_base + FLD_PL_IN_BASE_ADDR_2_1);

[Severity: Low]
Can these 75 unrolled writel() calls across five contiguous 4-byte-strided
register banks be collapsed into a single 15-iteration loop?

Similarly, aie_load_fw() repeats five nearly identical FLD_MAX_FRAME loops
that differ only in filename pattern and step index.  In mtk_aie.h, the six
new FLD_*_SIZE macros (FLD_BLINK_WEIGHT_FOREST14_SIZE through
FLD_TREE_KM13_SIZE) are unused, and the "/* AIE 3.X FLD firmware buffer */"
comment sits above struct media_device mdev instead of fd_fld_step_data.

[ ... ]

> +			/* */
> +			writel(0x22222222,
> +			       fd->fd_base + FLD_PL_IN_BASE_ADDR_0_0_7_MSB);
> +			writel(0x02222222,
> +			       fd->fd_base + FLD_PL_IN_BASE_ADDR_0_8_15_MSB);
> +
> +			writel(0x22222222,
> +			       fd->fd_base + FLD_PL_IN_BASE_ADDR_1_0_7_MSB);
> +			writel(0x02222222,
> +			       fd->fd_base + FLD_PL_IN_BASE_ADDR_1_8_15_MSB);
> +
> +			writel(0x22222222,
> +			       fd->fd_base + FLD_PL_IN_BASE_ADDR_2_0_7_MSB);
> +			writel(0x02222222,
> +			       fd->fd_base + FLD_PL_IN_BASE_ADDR_2_8_15_MSB);
> +
> +			writel(0x22222222,
> +			       fd->fd_base + FLD_PL_IN_BASE_ADDR_3_0_7_MSB);
> +			writel(0x02222222,
> +			       fd->fd_base + FLD_PL_IN_BASE_ADDR_3_8_15_MSB);
> +
> +			writel(0x22222222,
> +			       fd->fd_base + FLD_SH_IN_BASE_ADDR_0_7_MSB);
> +			writel(0x02222222,
> +			       fd->fd_base + FLD_SH_IN_BASE_ADDR_8_15_MSB);
> +
> +			writel(0x02000000,
> +			       fd->fd_base + FLD_BS_IN_BASE_ADDR_8_15_MSB);
> +
> +			writel(0x22222222,
> +			       fd->fd_base + FLD_BASE_ADDR_FACE_0_7_MSB);
> +			writel(0x02222222,
> +			       fd->fd_base + FLD_BASE_ADDR_FACE_8_14_MSB);
> +			writel(0x00000002,
> +			       fd->fd_base + FLD_TR_OUT_BASE_ADDR_0_MSB);
> +			writel(0x00000002,
> +			       fd->fd_base + FLD_PP_OUT_BASE_ADDR_0_MSB);

[Severity: High]
Will hardcoding nibble 0x2 into all 15 FLD_*_MSB registers break FLD DMA
whenever any buffer is not mapped at 0x2_0000_0000?

The in-tree aie@15310000 node in arch/arm64/boot/dts/mediatek/mt8188.dtsi h=
as
no iommus property, so DMA uses physical DRAM with upper bits 0 or 1 rather
than 2.  Directing FLD output DMA writes to 0x2_0000_0000 | low32 causes bus
faults or corrupts unrelated RAM on systems with more than 8 GiB.

In addition, struct aie_enq_info stores src_img_addr as u32 instead of
dma_addr_t, discarding bits 33:32 before aie_execute() can program
FLD_BASE_ADDR_FACE_*_MSB from upper_32_bits().

[ ... ]

> @@ -3043,3 +3610,39 @@ void aie_get_attr_result(struct mtk_aie_dev *fd,
>  	out->race[2] =3D aie_get_lo16(*(attr_race_result + 1));
>  }
>
> +void aie_get_fld_result(struct mtk_aie_dev *fd, struct aie_enq_info *aie=
_cfg,
> +			struct v4l2_mtk_aie_result *res)
> +{
> +	const u8 *fld_rlt =3D fd->fld_para->fld_output_va;
> +	int i =3D 0, j =3D 0;
> +	u16 *out_parsing =3D NULL;
> +
> +	/*
> +	 * Parse in place: copying the whole result block to the stack would
> +	 * put 1680 bytes of frame on this path.
> +	 */
> +	for (j =3D 0; j < aie_cfg->fld_face_num; j++) {

[Severity: High]
Can a timeout race cause aie_get_fld_result() to read past fld_output_va and
write past fd->result using an unvalidated userspace fld_face_num?

mtk_aie_prepare_job() writes userspace param.fld_face_num into shared fd->c=
fg
before aie_prepare() rejects values above FLD_MAX_FRAME (15).  If Job 1's
timeout wins and schedules Job 2 while Job 1's completion worker is queued:

system_wq (Job 1 timeout)          frame_done_wq (Job 1)
mtk_aie_job_timeout_work()
  mtk_aie_hw_job_finish()
    v4l2_m2m_job_finish()
      mtk_aie_device_run() (Job 2)
        mutex_lock(&fd->fd_lock)
        mtk_aie_prepare_job()
          cfg->fld_face_num =3D bad
          aie_prepare() -> -EINVAL
        mutex_unlock(&fd->fd_lock)
                                   mtk_aie_frame_done_worker()
                                     mutex_lock(&fd->fd_lock)
                                     aie_get_fld_result()
                                       for (j < bad)  <-- OOB read/write

Because mtk_aie_frame_done_worker() checks cancel_delayed_work() and
num_composing only after aie_get_fld_result() returns, clamping fld_face_num
to FLD_MAX_FRAME and validating into a local copy before updating fd->cfg
would prevent this.

> diff --git a/drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c b/drivers=
/media/platform/mediatek/aie/mtk_aie_v4l2.c
> index c7f8dbefd7e35..d52591faa3364 100644
> --- a/drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c
> +++ b/drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c

[ ... ]

> @@ -317,9 +316,27 @@ static int mtk_aie_vb2_queue_setup(struct vb2_queue =
*vq,
>  		return 0;
>  	}
>
> +	/*
> +	 * VIDIOC_CREATE_BUFS passes the plane count it intends to use, so the
> +	 * sizes have to be checked against the negotiated format here too.
> +	 */
> +	if (vq->type =3D=3D V4L2_BUF_TYPE_META_CAPTURE) {
> +		if (*num_planes !=3D 1 || sizes[0] < ctx->dst_fmt.buffersize)
> +			return -EINVAL;
> +		return 0;
> +	}
> +
> +	if (*num_planes !=3D ctx->src_fmt.num_planes)
> +		return -EINVAL;
> +	for (plane =3D 0; plane < *num_planes; plane++) {
> +		if (sizes[plane] < ctx->src_fmt.plane_fmt[plane].sizeimage)
> +			return -EINVAL;
> +	}
> +
>  	return 0;
>  }
>
> +/* Return every buffer that was queued before streaming could be started=
. */
>  static void mtk_aie_return_all_buffers(struct mtk_aie_ctx *ctx,
>  				       enum vb2_buffer_state state)

[Severity: Medium]
Does mtk_aie_return_all_buffers() strand already-queued META_CAPTURE buffers
when VIDEO_OUTPUT_MPLANE start_streaming() fails?

mtk_aie_vb2_start_streaming() calls mtk_aie_return_all_buffers(ctx,
VB2_BUF_STATE_QUEUED) on an OUTPUT queue failure, which removes both src and
dst buffers and passes VB2_BUF_STATE_QUEUED to vb2_buffer_done().  When
META_CAPTURE is already streaming, those dst buffers are removed from
rdy_queue without being placed on done_list, leaving them stranded until
STREAMOFF.  Only the failing OUTPUT queue's buffers should be returned.

[ ... ]

> @@ -515,7 +534,8 @@ static void mtk_aie_vb2_stop_streaming(struct vb2_que=
ue *vq)
>  	if (vq->type =3D=3D V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE) {
>  		fd->fd_stream_count--;
>  		if (fd->fd_stream_count > 0)
> -			dev_info(fd->dev, "stop: fd_stream_count =3D %d\n", fd->fd_stream_cou=
nt);
> +			dev_dbg(fd->dev, "stop: fd_stream_count =3D %d\n",
> +				fd->fd_stream_count);
>  		else
>  			mtk_aie_hw_disconnect(fd);
>  	}

[Severity: High]
Can mtk_aie_vb2_stop_streaming() free DMA and parameter buffers while a
hardware job or its timeout work is still running?

mtk_aie_job_wait_finish() waits only 1000 ms while job_timeout_work is armed
for 2000 ms, and VIDIOC_REQBUFS(count=3D0) enters stop_streaming() without
calling v4l2_m2m_cancel_job().  If the 1000 ms wait times out:

CPU0 (stop_streaming)              CPU1 (system_wq / hardirq)
mtk_aie_job_wait_finish() -> 0
drain_workqueue(frame_done_wq)
mtk_aie_hw_disconnect()
  aie_uninit()
    dma_free_coherent(...)
    kfree(fd->base_para); =3D NULL
                                   mtk_aie_job_timeout_work()
                                     aie_dumpinfo(fd)  <-- NULL deref / UAF

Because stop_streaming() neither resets hardware, syncs the IRQ, nor calls
cancel_delayed_work_sync(&fd->job_timeout_work), DMA continues into freed
buffers and the late IRQ or timeout handler dereferences freed/NULL pointer=
s.

[Severity: High]
Can mtk_aie_hw_job_finish() signal fd_job_finished after the next M2M job h=
as
already started, causing mtk_aie_vb2_stop_streaming() to return without
waiting for that job?

mtk_aie_hw_job_finish() calls v4l2_m2m_job_finish() before
complete_all(&fd->fd_job_finished), allowing job_work on another CPU to sta=
rt
Job 2 first:

CPU0 (Job 1 finish)                CPU1 (m2m job_work)
mtk_aie_hw_job_finish()
  v4l2_m2m_job_finish()
    schedule_work(&m2m->job_work)
                                   mtk_aie_device_run() (Job 2)
                                     mtk_aie_hw_job_exec()
                                       reinit_completion(&fd_job_finished)
                                       aie_execute()
  complete_all(&fd_job_finished)  <-- marks Job 2 done early

A subsequent stop_streaming() sees fd_job_finished already complete and fre=
es
DMA buffers in aie_uninit() while Job 2 is still active.  Calling
complete_all(&fd->fd_job_finished) before v4l2_m2m_job_finish() fixes the
ordering.

[ ... ]

> @@ -905,18 +925,10 @@ static int mtk_vfd_release(struct file *filp)
>
>  static __poll_t mtk_vfd_fop_poll(struct file *file, poll_table *wait)
>  {
> -	struct mtk_aie_ctx *ctx =3D
> -		container_of(file->private_data, struct mtk_aie_ctx, fh);
> -
> -	struct mtk_aie_dev *fd =3D ctx->fd_dev;
> -
> -	if (fd->fd_state & STATE_INIT) {
> -		if (!mtk_aie_job_wait_finish(ctx->fd_dev)) {
> -			dev_info(ctx->dev, "wait job finish timeout from poll\n");
> -			return EPOLLERR;
> -		}
> -	}
> -
> +	/*
> +	 * poll() must not sleep; completion is reported through the queue's
> +	 * own wait queue by v4l2_m2m_fop_poll().
> +	 */
>  	return v4l2_m2m_fop_poll(file, wait);
>  }

[Severity: Medium]
Does mtk_aie_device_run() check the state bitmask backwards?

mtk_aie_device_run() checks "!(fd->fd_state & (STATE_INIT | STATE_OPEN))",
which passes whenever either flag is set instead of requiring both.  Because
mtk_vfd_release() clears STATE_OPEN while STATE_INIT is still set before
v4l2_m2m_ctx_release(), a racing mtk_aie_device_run() bypasses the guard and
starts a new job during close.  Checking
"(fd->fd_state & (STATE_INIT | STATE_OPEN)) !=3D (STATE_INIT | STATE_OPEN)"
enforces both flags.

[ ... ]

> @@ -1031,6 +1043,8 @@ static int mtk_aie_prepare_job(struct mtk_aie_ctx *=
ctx,
>  	cfg->en_padding =3D param.en_padding;
>  	cfg->src_padding =3D param.src_padding;
>  	cfg->freq_level =3D param.freq_level;
> +	cfg->fld_face_num =3D param.fld_face_num;
> +	memcpy(cfg->fld_input, param.fld_input, sizeof(cfg->fld_input));

[Severity: High]
Can userspace override src_img_fmt, src_img_width, src_img_height, and
src_img_stride via V4L2_CID_MTK_AIE_PARAM to trigger out-of-bounds DMA reads
or program an arbitrary UV DMA base address?

mtk_aie_prepare_job() accepts non-zero param values without checking them
against the negotiated format's plane count or the queued vb2 plane sizes.
With a 1-plane buffer (where cfg->src_img_addr_uv stays 0), setting
param.src_img_fmt =3D FMT_YUV_2P, en_roi =3D 1, src_roi.y1 =3D 1, and an ar=
bitrary
32-bit param.src_img_stride causes aie_config_y2r() to compute
img_addr_UV =3D 0 + src_img_stride * 1 + x1 and program that attacker-chosen
32-bit address into cfg->in_fm_base_adr[1] with ra_1_en =3D 1.

[ ... ]

> @@ -1232,6 +1246,10 @@ static void mtk_aie_frame_done_worker(struct work_=
struct *work)
>  	case ATTRIBUTEMODE:
>  		aie_get_attr_result(fd, fd->result);
>  		break;
> +	case FLDMODE:
> +		if (fd->fld_available)
> +			aie_get_fld_result(fd, fd->aie_cfg, fd->result);
> +		break;
>  	default:
>  		dev_dbg(fd->dev, "Wrong sel_mode\n");
>  		break;

[Severity: High]
Can a race between mtk_aie_frame_done_worker() and mtk_aie_job_timeout_work=
()
finish Job 2 prematurely while its DMA is still running?

mtk_aie_frame_done_worker() reads result registers and writes fd->result
before claiming job ownership via cancel_delayed_work() and num_composing,
and mtk_aie_job_timeout_work() finishes Job 1 without flushing req_work:

system_wq (Job 1 timeout)          frame_done_wq (Job 1)
mtk_aie_job_timeout_work()
  atomic_dec_if_positive() -> 0
  mtk_aie_hw_job_finish()
    v4l2_m2m_job_finish()
      mtk_aie_device_run() (Job 2)
        num_composing =3D 1
        schedule_delayed_work()
        aie_execute() (Job 2 DMA)
                                   mtk_aie_frame_done_worker()
                                     aie_get_*_result() -> Job 2 res
                                     cancel_delayed_work() -> true
                                     atomic_dec_if_positive() -> 0
                                     mtk_aie_hw_job_finish()  <-- early

In addition, mtk_aie_job_timeout_work() reads MMIO, calls aie_dumpinfo(), a=
nd
calls aie_reset() before checking num_composing, so a late timeout can reset
hardware in the middle of Job 2 or dereference NULL fd->base_para after
aie_uninit().

[ ... ]

> @@ -1324,7 +1336,7 @@ static ssize_t aie_dbg_trigger_read(struct file *fi=
le, char __user *buf,
>
>  static const struct file_operations aie_debug_trigger_fops =3D {
>  	.owner =3D THIS_MODULE,
> -	.open =3D aie_dbg_trigger_open,
> +	.open =3D simple_open,
>  	.write =3D aie_dbg_trigger_write,
>  	.read =3D aie_dbg_trigger_read,
>  };

[Severity: Low]
Is access to fd->tr_info.trigger_dump synchronized between debugfs and
mtk_aie_frame_done_worker()?

aie_dbg_trigger_write() and aie_dbg_trigger_read() access
fd->tr_info.trigger_dump without holding fd->tr_info.lock, racing with
mtk_aie_frame_done_worker() reading and resetting trigger_dump[0].

> @@ -1358,8 +1370,8 @@ static int mtk_aie_debugfs_init(struct mtk_aie_dev =
*fd)
>
>  	debugfs_create_blob("dstdata.raw", 0444, aie_debugfs_root, &dstdata);
>
> -	fd->tr_info.dump_size =3D AIE_DUMP_BUFFER_SIZE;
>  	mutex_init(&fd->tr_info.lock);
> +	fd->tr_info.dump_size =3D AIE_DUMP_BUFFER_SIZE;
>  	fd->tr_info.dump_buffer =3D kvmalloc(fd->tr_info.dump_size, GFP_KERNEL);
>  	if (!fd->tr_info.dump_buffer) {
>  		debugfs_remove_recursive(aie_debugfs_root);

[Severity: Medium]
Can userspace open and read debugfs "dumpinfo" before mutex_init() and
kvmalloc() complete?

debugfs_create_file("dumpinfo", ...) publishes the file earlier in
mtk_aie_debugfs_init(), so a concurrent reader in aie_dbg_dump_read() can
call mutex_lock(&fd->tr_info.lock) on an uninitialized mutex.  On kvmalloc()
failure, mtk_aie_debugfs_init() also returns -ENOMEM without calling
mutex_destroy(&fd->tr_info.lock).

[ ... ]

> @@ -1482,23 +1494,6 @@ static int mtk_aie_probe(struct platform_device *p=
dev)
>  	dev_set_drvdata(dev, fd);
>  	fd->dev =3D dev;
>
> -	irq =3D platform_get_irq(pdev, 0);
> -	if (irq < 0)
> -		return irq;
> -
> -	ret =3D devm_request_irq(dev,
> -			       irq,
> -			       mtk_aie_irq,
> -			       IRQF_SHARED,
> -			       dev_driver_string(dev),
> -			       fd
> -		);
> -	if (ret) {
> -		dev_err(dev, "Failed to request irq\n");
> -		return ret;
> -	}
> -	fd->irq =3D irq;
> -
>  	fd->fd_base =3D devm_platform_ioremap_resource(pdev, 0);
>  	if (IS_ERR(fd->fd_base)) {
>  		dev_err(dev, "Failed to get fd reg base\n");

[Severity: Medium]
Does the probe error path in mtk_aie_probe() destroy fd->frame_done_wq and
disable runtime PM while the devm_request_irq() handler is still active?

If mtk_aie_dev_v4l2_init() fails, err_pm_disable disables runtime PM and
mtk_aie_resource_free() destroys and NULLs fd->frame_done_wq before devres
frees the IRQF_SHARED handler.  A shared interrupt (or __free_irq() under
CONFIG_DEBUG_SHIRQ) then invokes mtk_aie_irq() with clocks off and a NULL
workqueue.

[Severity: Medium]
Can mtk_aie_irq() read AIE_INT_REG while clocks and the IPE power domain are
off?

mtk_aie_probe() requests the IRQ with IRQF_SHARED without enabling clocks,
and mtk_aie_runtime_suspend() gates all clocks 100 ms after job completion.
mtk_aie_irq() unconditionally reads AIE_INT_REG without checking whether the
device is powered, which can trigger an SError or bus hang on a spurious or
shared interrupt (or under CONFIG_DEBUG_SHIRQ on unbind).

[Severity: High]
Can mtk_aie_remove() trigger a use-after-free of fd and permanently disable=
 a
shared IRQ line?

mtk_aie_remove() calls disable_irq(fd->irq) without a matching enable_irq()
on an IRQF_SHARED line (leaving other sharers disabled), and cancels
job_timeout_work before calling mtk_aie_video_device_unregister():

CPU0 (remove)                      CPU1 (streaming userspace)
mtk_aie_remove()
  disable_irq(fd->irq)
  cancel_delayed_work_sync(...)
  drain_workqueue(frame_done_wq)
                                   mtk_aie_device_run()
                                     mtk_aie_hw_job_exec()
                                       schedule_delayed_work(...)
  mtk_aie_video_device_unregister()
  pm_runtime_disable()
  mtk_aie_debugfs_free()
  mtk_aie_resource_free()
  devres frees fd and fd_base
                                   mtk_aie_job_timeout_work()
                                     readl(fd->fd_base...)  <-- UAF

Because the IRQ is devm-managed, devres also frees it after
pm_runtime_disable() and mtk_aie_resource_free(), invoking mtk_aie_irq()
against a destroyed workqueue under CONFIG_DEBUG_SHIRQ.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216103924.1202=
381-1-justin.yeh@mediatek.com?part=3D4
