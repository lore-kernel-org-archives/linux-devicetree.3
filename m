Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418896;
	b=dqd/KzHuw8gabai/vmCn1JWMS69/uXEnBVEbT3QWPAVlMUyHeL2KNLVJh8DfhFnYMnwG
	 U+uFftFwQNm5pLeG7WQJnK5JHRWdTUT8eX1fmQmBt37SCw1H9EX7THTaDuQWnkcF6hpbu
	 NxDCVVWGVhFupNYWFvzu/iIhXa5hCKZhS+3WjYx9VCE1KtORZ6NeLWVWPlAfG6Y6c92sM
	 sWdBObb2Q85n+0mLB6S0ct3n2+0GJYDRIvtTjEll7MNacUz2n9Fpt68KXkya0SivdZCr5
	 v+le/F1y5vTB/tkZ46x9A1gvU3p4kFxRfoxQBxqQVDuKkEorfi5UKhCFFQksA0c3Nww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418896;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ecn8NIYFRcf/O66os0lGRccwVQ74hb3acorzVT34Ot0=;
	b=hNhfNv9+ugP+6/paS8wmsnyULDOmVeUhORggfNw0Spcq36FDGDiT8lp1FZZsPHq6FNFs
	 +eJUtM1tnX3niwWSVvSpGNTkgNikUQG0W7ynRajmWp9GP04B/zT6ZLZgtSf0ycZO/FeCO
	 g+/4EohZqTOgdy9LtZ4Yy5YthqjBpAxfzouZtQiPJqeVWzyZgZROf+MI2imbwyXZogweX
	 +pqAQ6u2mBCNa9TFxmzzkIA8zrbyu8qdHz/yw0WRRA2hjuGC7I78Lb6wNONPCIziycEoa
	 9ABgE1SzkZyVtIVZ38YATmCvNGiD3LfUG6TAuIHfmr/nrXb14dlgwQg4eZGJSQxLDtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lLZQ0BCb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64A90606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lLZQ0BCb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B27C81F00936;
	Wed, 16 Dec 2026 11:01:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797418896;
	bh=Ecn8NIYFRcf/O66os0lGRccwVQ74hb3acorzVT34Ot0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lLZQ0BCbr1TFRhFVdLz3/m1qMKig2HkiuShzaG69kTDEnL0DX23f/ROGDW/4DRGGM
	 RJUZOOeC5RKuepoyV5AOJ/YP6ffIcxcTtl55O1AyFPFWDVfPQf+7ckNAzfHMqZARjO
	 hur2EXRJj5/XjcXKlQCVdiLI2gbD2UK7uX2sP2XcgptNVj1oAWzYJju/AX9JJ6NfFu
	 h9tyaI3u0PSjCRfrptwoIztGINciAY7ZODIgmRpZoT4lTDheVFA27O4xC44UpgutCa
	 YSzEKw2llP0SgQEbwvqXonxKslGAuR+vFWh1iOIyySzRE+5XmJbAD7/CeFvcyMKb2f
	 VyQ2G3WnjHOuQ==
Message-ID: <sashiko-outbox-272824@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 3/5] media: platform: mediatek: Add MT8188 AIE face
 attribute support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Justin Yeh" <justin.yeh@mediatek.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261216103924.1202381-4-justin.yeh@mediatek.com>
References: <20261216103924.1202381-1-justin.yeh@mediatek.com>
 <20261216103924.1202381-4-justin.yeh@mediatek.com>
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
Date: Wed, 16 Dec 2026 11:01:35 +0000

Thank you for your contribution! Sashiko AI review found 19 potential
issues to consider:
- [High] media: mtk-aie: aie_prepare() truncates 34-bit attribute DMA
  addresses to u32
- [High] media: mtk-aie: aie_config_attr_network() hardcodes 0x02 DMA
  MSB registers
- [High] media: mtk-aie: duplicate devm_request_irq() before ioremap in
  mtk_aie_probe()
- [High] media: mtk-aie: blocking wait and unlocked fd_state read in
  mtk_vfd_fop_poll()
- [High] media: mtk-aie: YUV420 ROI UV offset misaligned on odd y1 in
  aie_config_y2r()
- [High] media: mtk-aie: late job ownership check in
  mtk_aie_frame_done_worker()
- [High] media: mtk-aie: OOB DMA reads from unvalidated user params and
  YUV420 wrap
- [Medium] media: mtk-aie: 0xFFFF0FFF mask clobbers FD_INPUT_ROTATE bits
  in attr mode
- [Medium] media: mtk-aie: aie_reset_output_buf() zeroes full FD buffer
  in attr mode
- [Medium] media: mtk-aie: unused 10x attribute DMA slots inflate
  fd_cfg_data order
- [Medium] media: mtk-aie: unbounded FDMODE scaling ratio overflows
  fdrz_x_mag/y_mag
- [Medium] media: mtk-aie: wasted DMA slots and extra firmware loads in
  aie_init()
- [Medium] media: mtk-aie: missing job_timeout_work cancel before
  aie_uninit()
- [Medium] media: mtk-aie: v4l2_m2m_job_finish() races
  complete_all(fd_job_finished)
- [Medium] media: mtk-aie: start_streaming() error strands active
  capture buffers
- [Medium] media: mtk-aie: inverted STATE_INIT|STATE_OPEN check in
  mtk_aie_device_run()
- [Low] media: mtk-aie: aie_config_attr_network() bypasses struct
  aie_fd_config
- [Low] media: mtk-aie: unsynchronized access to
  fd->tr_info.trigger_dump
- [Low] media: mtk-aie: debugfs files created before tr_info lock and
  buffer init
--

commit 0b39437e241be9ee92229e338069ae2a8f437d72
Author: Justin Yeh <justin.yeh@mediatek.com>

media: platform: mediatek: Add MT8188 AIE face attribute support

This commit adds face attribute analysis mode (age, gender, race, and "is
indian") to the MT8188 AIE driver along with its DMA descriptor tables,
kernel/result buffers, and firmware loading.

> diff --git a/drivers/media/platform/mediatek/aie/mtk_aie.h b/drivers/medi=
a/platform/mediatek/aie/mtk_aie.h
> index 7fd403208d57b..8e495f0e71ae3 100644
> --- a/drivers/media/platform/mediatek/aie/mtk_aie.h
> +++ b/drivers/media/platform/mediatek/aie/mtk_aie.h
> @@ -150,13 +150,23 @@
>  #define PYM1_START_LOOP 29
>  #define PYM2_START_LOOP 0
> =20
> +#define ATTR_LOOP_NUM 26
> +#define AGE_OUT_RGS 17
> +#define GENDER_OUT_RGS 20
> +#define INDIAN_OUT_RGS 22
> +#define RACE_OUT_RGS 25
> +
>  #define INPUT_WDMA_WRA_NUM 4
>  #define OUTPUT_WDMA_WRA_NUM 4
>  #define KERNEL_RDMA_RA_NUM 2
> =20
> +#define MAX_ENQUE_FRAME_NUM 10

[Severity: Medium]
Does the driver ever use slots 1..9 of the MAX_ENQUE_FRAME_NUM attribute
arrays?

Because the M2M driver runs one hardware job at a time, every consumer
(aie_config_y2r(), aie_config_attr_network() with uidx =3D 0, aie_prepare(),
aie_get_attr_result(), and aie_dumpinfo()) hardcodes index 0.  Allocating
10 copies in aie_alloc_dram_buf() wastes 54,792 bytes of coherent DMA memory
and bumps fd_cfg_data from 25,312 bytes (order 3) to 77,728 bytes (order 5,
above PAGE_ALLOC_COSTLY_ORDER), increasing contiguous allocation failure ri=
sk
under fragmentation.  Allocating single buffers as in FDMODE avoids the
order jump and the dead arrays.

[ ... ]

> @@ -628,12 +639,18 @@ struct aie_para {
>  	struct aie_rs_config *fd_rs_cfg_va;
>  	struct aie_yuv2rgb_config *fd_yuv2rgb_cfg_va;
> =20
> +	void *attr_fd_cfg_va[MAX_ENQUE_FRAME_NUM];
> +	struct aie_yuv2rgb_config *attr_yuv2rgb_cfg_va[MAX_ENQUE_FRAME_NUM];

[Severity: Low]
Can attr_fd_cfg_va be typed as struct aie_fd_config * instead of void *?

Every word offset programmed by aie_config_attr_network() maps 1-to-1 to the
named fields of struct aie_fd_config.  Using struct aie_fd_config * aligns
it with aie_config_network(), lets the driver drop set_cmb_cfg() and the
legacy FD_* word-offset macros, and avoids manual bitmask errors like the
FD_INPUT_ROTATE mask bug below.

> diff --git a/drivers/media/platform/mediatek/aie/mtk_aie_drv.c b/drivers/=
media/platform/mediatek/aie/mtk_aie_drv.c
> index 596a5609edcc7..4038fefa875ad 100644
> --- a/drivers/media/platform/mediatek/aie/mtk_aie_drv.c
> +++ b/drivers/media/platform/mediatek/aie/mtk_aie_drv.c

[ ... ]

> @@ -1392,6 +1662,38 @@ static int aie_load_fw(struct mtk_aie_dev *fd)
>  	if (ret)
>  		return ret;
> =20
> +	ret =3D sprintf(name, "%s/config/aie_attr_fd_config.bin", sel_folder);
> +	if (ret < 0)
> +		return ret;

[ ... ]

> +	for (i =3D 1; i < MAX_ENQUE_FRAME_NUM; i++) {
> +		memcpy(fd->base_para->attr_fd_cfg_va[i],
> +		       fd->base_para->attr_fd_cfg_va[0], fd->attr_fd_cfg_size);
> +		memcpy(fd->base_para->attr_yuv2rgb_cfg_va[i],
> +		       fd->base_para->attr_yuv2rgb_cfg_va[0],
> +		       fd->attr_yuv2rgb_cfg_size);
> +	}

[ ... ]

> @@ -1415,6 +1717,27 @@ static int aie_load_fw(struct mtk_aie_dev *fd)
>  		}
>  	}
> =20
> +	for (i =3D 0; i < ATTR_LOOP_NUM; i++) {
> +		for (j =3D 0; j < KERNEL_RDMA_RA_NUM; j++) {
> +			ret =3D sprintf(name,
> +				      "%s/kernel/aie_attr_kernel_bias_loop%02d_%d.bin",
> +				      sel_folder,
> +				      i,
> +				      j
> +				);
> +			if (ret < 0)
> +				return ret;
> +
> +			ret =3D aie_copy_fw(fd,
> +					  name,
> +					  fd->dma_para->attr_kernel_va[i][j],
> +					  attr_ker_rdma_size[i][j]
> +				);
> +			if (ret)
> +				return ret;
> +		}
> +	}

[Severity: Medium]
Should aie_init() avoid paying 54 extra synchronous request_firmware() calls
and ~436 KiB of coherent DMA allocations on every VIDIOC_STREAMON?

Because mtk_aie_vb2_stop_streaming() tears everything down via aie_uninit(),
every new streaming session calls aie_init() under fd->vfd_lock and reloads
all 54 attribute firmware blobs (plus 18 redundant memcpy() calls into the
unused coherent DMA slots 1..9) even for FD-only sessions.

> @@ -1434,6 +1757,13 @@ static void aie_reset_output_buf(struct mtk_aie_de=
v *fd,
>  		       RESULT_SIZE);
>  		memset(fd->dma_para->fd_out_hw_va[RPN2_LOOP_NUM][0], 0,
>  		       RESULT_SIZE);
> +	} else if (aie_cfg->sel_mode =3D=3D ATTRIBUTEMODE) {
> +		memset(fd->base_para->rs_pym_rst_va[0][0], 0,
> +		       fd->rs_pym_out_size[0]);
> +		memset(fd->base_para->rs_pym_rst_va[0][1], 0,
> +		       fd->rs_pym_out_size[0]);
> +		memset(fd->base_para->rs_pym_rst_va[0][2], 0,
> +		       fd->rs_pym_out_size[0]);
>  	}
>  }

[Severity: Medium]
Does ATTRIBUTEMODE need to zero the entire FD-sized fd->rs_pym_out_size[0]
across all three coherent DMA planes on every job?

aie_check_cfg() fixes the attribute pyramid width to ATTR_MODE_PYRAMID_WIDTH
(128) and caps the height at 128, so ATTRIBUTEMODE only uses at most 16 KiB
per plane (48 KiB total).  Zeroing fd->rs_pym_out_size[0] (up to 12.57 MB
total for 2047x2047) synchronously in mtk_aie_device_run() while holding
fd->fd_lock burns DRAM bandwidth and lock hold time on every face.  Bounding
the clear to ATTR_MODE_PYRAMID_WIDTH * pym_h avoids the excess zeroing.

[ ... ]

> @@ -1545,6 +1892,11 @@ static int aie_config_y2r(struct mtk_aie_dev *fd, =
struct aie_enq_info *aie_cfg,
>  		sr_crp_h =3D fd->base_para->crop_height;
>  		cfg =3D fd->base_para->fd_yuv2rgb_cfg_va;
>  		pym0_out_w =3D fd->base_para->pyramid_width;
> +	} else if (mode =3D=3D ATTRIBUTEMODE) {
> +		sr_crp_w =3D fd->attr_para->crop_width;
> +		sr_crp_h =3D fd->attr_para->crop_height;
> +		cfg =3D fd->base_para->attr_yuv2rgb_cfg_va[0];
> +		pym0_out_w =3D ATTR_MODE_PYRAMID_WIDTH;
>  	}
> =20
>  	pym0_out_h =3D pym0_out_w * sr_crp_h / sr_crp_w;

[Severity: High]
Can YUV420 ROIs with an odd src_roi.y1 misalign the UV plane address earlier
in aie_config_y2r()?

drivers/media/platform/mediatek/aie/mtk_aie_drv.c:aie_config_y2r() {
    ...
		case FMT_YUV420_2P:
		case FMT_YUV420_1P:
			y1_stride =3D aie_cfg->src_img_stride * aie_cfg->src_roi.y1;
			img_off =3D y1_stride + aie_cfg->src_roi.x1;
			img_off_uv =3D y1_stride / 2 + aie_cfg->src_roi.x1;
			break;
    ...
}

aie_check_cfg() permits odd src_roi.y1 values, which occur routinely for
face bounding boxes in ATTRIBUTEMODE.  Dividing y1_stride by 2 instead of
computing (aie_cfg->src_roi.y1 / 2) * aie_cfg->src_img_stride adds half a
scanline (src_img_stride / 2 bytes) to img_off_uv whenever y1 is odd,
corrupting chroma input and pushing the UV start past the end of the UV
plane when y1 =3D=3D src_img_height - 1 and x1 >=3D src_img_stride / 2.

[ ... ]

> @@ -1989,6 +2347,151 @@ static int aie_config_network(struct mtk_aie_dev =
*fd,
>  	return 0;
>  }
> =20
> +static int aie_config_attr_network(struct mtk_aie_dev *fd,
> +				   struct aie_enq_info *aie_cfg)
> +{

[ ... ]

> +	for (i =3D 0; i < ATTR_LOOP_NUM; i++) {
> +		fd_cur_cfg =3D (u32 *)fd_cfg + fd->variant->fd_cfg_size * i;
> +		fd_cur_cfg[FD_INPUT_ROTATE] =3D
> +			(fd_cur_cfg[FD_INPUT_ROTATE] & 0xFFFF0FFF) |
> +			((aie_cfg->rotate_degree << 12) & 0x3000);

[Severity: Medium]
Does the 0xFFFF0FFF clear mask clobber bits 14..15 of FD_INPUT_ROTATE?

In struct aie_fd_config, input_rotate is a 2-bit field at bits 12..13
(mask 0x3000) and bits 14..31 are preserved firmware fields.  Clearing with
0xFFFF0FFF zeroes bits 14..15 loaded from aie_attr_fd_config.bin on every
ATTRIBUTEMODE job; the mask should be 0xFFFFCFFF (or updated through struct
aie_fd_config).

[ ... ]

> +		if (fd->variant->hw_version =3D=3D 31) {
> +			fd_cur_cfg[FD_CON_IN_BA_MSB] =3D (u32)0x02020202;
> +			fd_cur_cfg[FD_CON_OUT_BA_MSB] =3D (u32)0x02020202;
> +			fd_cur_cfg[FD_CON_KERNEL_BA_MSB] =3D (u32)0x00000202;
> +		}

[Severity: High]
Can hardcoding 0x02 into the DMA MSB descriptor fields cause DMA faults or
memory corruption when attribute buffers are not in the 8..12 GiB window?

mtk_aie_probe() sets a 34-bit DMA mask, and the in-tree mt8188.dtsi node
aie@15310000 has no iommus property (and the binding leaves iommus
optional), so coherent DMA addresses are not guaranteed to have upper bits
equal to 0x02.  Each MSB byte should be populated from upper_32_bits() of
the corresponding channel dma_addr_t.

[ ... ]

> @@ -2166,7 +2691,9 @@ static int aie_check_cfg(struct mtk_aie_dev *fd, co=
nst struct aie_enq_info *cfg)
>  	    crop_h > MTK_FD_OUTPUT_MAX_HEIGHT)
>  		return -EINVAL;
> =20
> -	if (cfg->pyramid_base_width)
> +	if (cfg->sel_mode =3D=3D ATTRIBUTEMODE)
> +		pym_w =3D ATTR_MODE_PYRAMID_WIDTH;
> +	else if (cfg->pyramid_base_width)
>  		pym_w =3D cfg->pyramid_base_width;
>  	else
>  		pym_w =3D fd->base_para->max_pyramid_width;
> @@ -2180,6 +2707,13 @@ static int aie_check_cfg(struct mtk_aie_dev *fd, c=
onst struct aie_enq_info *cfg)
>  	if (pym_h > fd->base_para->max_pyramid_height ||
>  	    (u32)pym_w * pym_h > fd->rs_pym_out_size[0])
>  		return -EINVAL;
> +	/*
> +	 * The attribute network writes into DMA buffers sized for a 128x128
> +	 * pyramid level, so a taller level would overrun them.
> +	 */
> +	if (cfg->sel_mode =3D=3D ATTRIBUTEMODE &&
> +	    pym_h > ATTR_MODE_PYRAMID_WIDTH)
> +		return -EINVAL;

[Severity: Medium]
Can an FDMODE request with a high downscale ratio overflow fdrz_x_mag and
fdrz_y_mag in aie_config_y2r()?

aie_check_cfg() allows crop_w up to 2047 with pym_w as small as 2, so
xmag_0 =3D 512 * sr_crp_w / pym0_out_w can reach 16384 or more (for example,
crop_w =3D 1024 and pyramid_base_width =3D 32), wrapping the 14-bit fdrz_x_=
mag
and fdrz_y_mag fields in struct aie_yuv2rgb_config (and u16 xmag_0 for
ratios >=3D 128x) and misprogramming the hardware downscaler.

[Severity: High]
Can unvalidated V4L2_CID_MTK_AIE_PARAM overrides cause out-of-bounds DMA
reads past the queued source buffer?

mtk_aie_prepare_job() accepts non-zero param.src_img_fmt, src_img_width,
src_img_height, and src_img_stride without checking them against the
allocated vb2 plane sizes or sfmt->num_planes, and aie_check_cfg() never
validates src_img_stride or src_img_fmt.  An unprivileged user can submit a
small single-plane buffer with large dimensions and an arbitrary 32-bit
src_img_stride (wrapping src_img_stride * src_roi.y1 in aie_config_y2r()) to
read past the buffer.

Three related gaps exist on the same path:
- Passing a two-plane src_img_fmt on a single-plane buffer leaves
  cfg->src_img_addr_uv at 0 while aie_config_y2r() enables RDMA channel 1.
- In ATTRIBUTEMODE, crop_w =3D 1 and crop_h =3D 1 pass aie_check_cfg() beca=
use
  pym_w =3D 128 gives pym_h =3D 128, causing co2 ? sr_crp_h / 2 - 1 : ... in
  aie_config_y2r() to underflow to 0xFFFF and read 65536 UV rows.
- When en_roi =3D=3D 0 and en_padding !=3D 0, aie_config_y2r() programs
  in0/in1_xsize and ysize from the padded crop_width/crop_height instead of
  the unpadded source buffer dimensions.

[ ... ]

> @@ -2278,6 +2812,11 @@ int aie_prepare(struct mtk_aie_dev *fd, struct aie=
_enq_info *aie_cfg)
>  							 FD_LOOP_NUM / 3 *
>  							 (3 - aie_cfg->number_of_pyramid);
> =20
> +	} else if (aie_cfg->sel_mode =3D=3D ATTRIBUTEMODE) {
> +		fd->reg_cfg.yuv2rgb_adr =3D
> +			(u32)fd->base_para->attr_yuv2rgb_cfg_pa[0];
> +		fd->reg_cfg.fd_adr =3D
> +			(u32)fd->base_para->attr_fd_cfg_pa[0];
>  	} else {

[Severity: High]
Do the (u32) casts here truncate 34-bit attribute DMA addresses?

mtk_aie_probe() sets a 34-bit DMA mask, so attr_yuv2rgb_cfg_pa[0] and
attr_fd_cfg_pa[0] have non-zero bits 33:32 for allocations at or above
4 GiB (including MT8188 IOMMU Region2 starting at 0x200000000).  Casting to
u32 strips the upper bits before aie_execute_face_attr() writes
fd->reg_cfg.{yuv2rgb,fd}_adr >> 32 into the MSB base address registers,
always programming 0 and causing IOMMU faults or DMA reads from the wrong
address window.  Removing the (u32) casts matches the FDMODE branch above.

> diff --git a/drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c b/drivers=
/media/platform/mediatek/aie/mtk_aie_v4l2.c
> index cd66f3a545b06..c7f8dbefd7e35 100644
> --- a/drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c
> +++ b/drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c

[ ... ]

> @@ -317,27 +317,9 @@ static int mtk_aie_vb2_queue_setup(struct vb2_queue =
*vq,

[ ... ]

> -/* Return every buffer queued before streaming could start. */
>  static void mtk_aie_return_all_buffers(struct mtk_aie_ctx *ctx,
>  				       enum vb2_buffer_state state)

[Severity: Medium]
Does mtk_aie_vb2_start_streaming() strand active META_CAPTURE buffers when
mtk_aie_hw_connect() fails?

When VIDEO_OUTPUT_MPLANE start_streaming fails after META_CAPTURE is already
streaming, mtk_aie_return_all_buffers(ctx, VB2_BUF_STATE_QUEUED) drains both
src and dst queues and calls vb2_buffer_done(..., VB2_BUF_STATE_QUEUED) on
the capture buffers.  Because META_CAPTURE is already streaming, vb2 never
re-queues them and does not put them on done_list, leaving them stranded
until VIDIOC_STREAMOFF on META_CAPTURE.  Only the failing output queue's
buffers should be returned.

[ ... ]

> @@ -510,8 +515,7 @@ static void mtk_aie_vb2_stop_streaming(struct vb2_que=
ue *vq)
>  	if (vq->type =3D=3D V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE) {
>  		fd->fd_stream_count--;
>  		if (fd->fd_stream_count > 0)
> -			dev_dbg(fd->dev, "stop: fd_stream_count =3D %d\n",
> -				fd->fd_stream_count);
> +			dev_info(fd->dev, "stop: fd_stream_count =3D %d\n", fd->fd_stream_cou=
nt);
>  		else
>  			mtk_aie_hw_disconnect(fd);
>  	}

[Severity: Medium]
Can mtk_aie_job_timeout_work() race with aie_uninit() here and dereference
freed fd->base_para or DMA buffers in aie_dumpinfo()?

mtk_aie_vb2_stop_streaming() drains fd->frame_done_wq, but never calls
cancel_delayed_work_sync(&fd->job_timeout_work) before aie_uninit().  In the
debugfs trigger_dump path of mtk_aie_frame_done_worker(), non-synchronous
cancel_delayed_work() ignores a false return value and finishes the job,
allowing stop_streaming to free fd->base_para while job_timeout_work is
running:

CPU0                              CPU1
mtk_aie_frame_done_worker()
  cancel_delayed_work(...)        mtk_aie_job_timeout_work()
  mtk_aie_hw_job_finish(...)        ...
mtk_aie_vb2_stop_streaming()
  drain_workqueue(frame_done_wq)
  aie_uninit()
    kfree(fd->base_para)
    fd->base_para =3D NULL
                                    aie_dumpinfo()
                                      fd->base_para->...  <-- NULL deref

Canceling fd->job_timeout_work synchronously in mtk_aie_vb2_stop_streaming()
before mtk_aie_hw_disconnect() closes this teardown race.

[Severity: Medium]
Can v4l2_m2m_job_finish() in mtk_aie_hw_job_finish() race with
complete_all(&fd->fd_job_finished)?

drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c:mtk_aie_hw_job_finish() {
    ...
		if (src_vbuf && dst_vbuf)
			v4l2_m2m_job_finish(fd->m2m_dev, ctx->fh.m2m_ctx);
	}
	complete_all(&fd->fd_job_finished);
}

v4l2_m2m_job_finish() schedules the next queued job before Job N signals
completion:

CPU0                              CPU1
mtk_aie_hw_job_finish() (Job N)
  v4l2_m2m_job_finish(...)
                                  mtk_aie_device_run() (Job N+1)
                                    reinit_completion(&fd_job_finished)
                                    aie_execute()
  complete_all(&fd_job_finished)  <-- signals done while Job N+1 runs

Waiters in mtk_aie_job_wait_finish() can return early while Job N+1 is still
running on hardware.  Calling complete_all(&fd->fd_job_finished) before
v4l2_m2m_job_finish() prevents this race.

[ ... ]

> @@ -901,10 +905,18 @@ static int mtk_vfd_release(struct file *filp)
> =20
>  static __poll_t mtk_vfd_fop_poll(struct file *file, poll_table *wait)
>  {
> -	/*
> -	 * poll() must not sleep; completion is reported through the queue's
> -	 * own wait queue by v4l2_m2m_fop_poll().
> -	 */
> +	struct mtk_aie_ctx *ctx =3D
> +		container_of(file->private_data, struct mtk_aie_ctx, fh);
> +
> +	struct mtk_aie_dev *fd =3D ctx->fd_dev;
> +
> +	if (fd->fd_state & STATE_INIT) {
> +		if (!mtk_aie_job_wait_finish(ctx->fd_dev)) {
> +			dev_info(ctx->dev, "wait job finish timeout from poll\n");
> +			return EPOLLERR;
> +		}
> +	}
> +
>  	return v4l2_m2m_fop_poll(file, wait);
>  }

[Severity: High]
Does reintroducing mtk_aie_job_wait_finish() in mtk_vfd_fop_poll() regress
the VFS poll() contract?

mtk_aie_job_wait_finish() sleeps uninterruptibly for up to 1000 ms while a
job is active, which breaks non-blocking poll(timeout=3D0), stalls epoll_ct=
l()
under ep->mtx, and returns EPOLLERR without registering on vb2 wait queues
for valid jobs taking between 1000 ms and the 2000 ms hardware timeout.
In addition, fd->fd_state is read here without any lock, while open/release
update it under fd->dev_lock and aie_init()/aie_uninit() update it under
fd->vfd_lock.  This poll() regression is later reverted in commit "media:
platform: mediatek: Add MT8188 AIE facial landmark support", but breaks
bisectability here and should be dropped from this patch.

[Severity: Medium]
Is the STATE_INIT | STATE_OPEN guard in mtk_aie_device_run() inverted?

drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c:mtk_aie_device_run() {
    ...
	if (!(fd->fd_state & (STATE_INIT | STATE_OPEN))) {
    ...
}

This condition only aborts when both bits are clear.  In mtk_vfd_release(),
STATE_OPEN is cleared before v4l2_m2m_ctx_release() cancels pending jobs
while STATE_INIT is still set, so a queued job can pass this check and start
hardware execution during release; checking
(fd->fd_state & (STATE_INIT | STATE_OPEN)) !=3D (STATE_INIT | STATE_OPEN)
requires both bits to be set.

[ ... ]

> @@ -1217,6 +1229,9 @@ static void mtk_aie_frame_done_worker(struct work_s=
truct *work)
>  	case FDMODE:
>  		aie_get_fd_result(fd, fd->aie_cfg, fd->result);
>  		break;
> +	case ATTRIBUTEMODE:
> +		aie_get_attr_result(fd, fd->result);
> +		break;
>  	default:
>  		dev_dbg(fd->dev, "Wrong sel_mode\n");
>  		break;

[Severity: High]
Can a late completion IRQ racing with mtk_aie_job_timeout_work() corrupt and
prematurely finish the next pipelined job?

mtk_aie_frame_done_worker() reads MMIO registers and writes results into
fd->result via aie_get_fd_result() or aie_get_attr_result() before checking
cancel_delayed_work(&fd->job_timeout_work) and
atomic_dec_if_positive(&fd->num_composing), and mtk_aie_job_timeout_work()
does not flush fd->req_work.work before finishing the timed-out job:

CPU0                              CPU1
mtk_aie_irq() (late IRQ, Job 1)   mtk_aie_job_timeout_work() (Job 1)
  queue_work(req_work)              mtk_aie_hw_job_finish(ERROR)
                                    mtk_aie_device_run() (Job 2)
                                      fd->result =3D job2_dst
                                      aie_execute() (Job 2 active)
mtk_aie_frame_done_worker()
  aie_get_attr_result(fd->result) <-- overwrites Job 2's result
  cancel_delayed_work(...)        <-- cancels Job 2's timeout
  mtk_aie_hw_job_finish(DONE)     <-- finishes Job 2 while DMA runs

This allows stale results to overwrite Job 2's buffer (or an already
returned buffer) and lets Job 2's buffers be released or runtime PM dropped
while hardware DMA is still active.

[ ... ]

> @@ -1303,7 +1324,7 @@ static ssize_t aie_dbg_trigger_read(struct file *fi=
le, char __user *buf,
> =20
>  static const struct file_operations aie_debug_trigger_fops =3D {
>  	.owner =3D THIS_MODULE,
> -	.open =3D simple_open,
> +	.open =3D aie_dbg_trigger_open,
>  	.write =3D aie_dbg_trigger_write,
>  	.read =3D aie_dbg_trigger_read,
>  };

[Severity: Low]
Is there a data race on fd->tr_info.trigger_dump?

aie_dbg_trigger_write() and aie_dbg_trigger_read() access
fd->tr_info.trigger_dump without holding fd->tr_info.lock, while
mtk_aie_frame_done_worker() concurrently reads and resets
fd->tr_info.trigger_dump[0] without locking, which can cause torn accesses
or lost dump triggers.

[Severity: Low]
Can debugfs readers access fd->tr_info.lock before it is initialized in
mtk_aie_debugfs_init()?

drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c:mtk_aie_debugfs_init() {
    ...
	debugfs_create_file("dumpinfo", 0444, aie_debugfs_root, fd,
			    &aie_debug_dump_fops);
	debugfs_create_file("trigger_dump", 0444, aie_debugfs_root, fd,
			    &aie_debug_trigger_fops);
    ...
	mutex_init(&fd->tr_info.lock);
	fd->tr_info.dump_buffer =3D kvmalloc(fd->tr_info.dump_size, GFP_KERNEL);
    ...
}

Opening and reading dumpinfo immediately after debugfs_create_file() runs
mutex_lock(&fd->tr_info.lock) before mutex_init() and before dump_buffer is
allocated.  Initializing fd->tr_info before creating the debugfs entries
avoids this probe-time race.

[ ... ]

> @@ -1461,6 +1482,23 @@ static int mtk_aie_probe(struct platform_device *p=
dev)
>  	dev_set_drvdata(dev, fd);
>  	fd->dev =3D dev;
> =20
> +	irq =3D platform_get_irq(pdev, 0);
> +	if (irq < 0)
> +		return irq;
> +
> +	ret =3D devm_request_irq(dev,
> +			       irq,
> +			       mtk_aie_irq,
> +			       IRQF_SHARED,
> +			       dev_driver_string(dev),
> +			       fd
> +		);
> +	if (ret) {
> +		dev_err(dev, "Failed to request irq\n");
> +		return ret;
> +	}
> +	fd->irq =3D irq;
> +
>  	fd->fd_base =3D devm_platform_ioremap_resource(pdev, 0);
>  	if (IS_ERR(fd->fd_base)) {
>  		dev_err(dev, "Failed to get fd reg base\n");

[Severity: High]
Is this early devm_request_irq() an accidental duplicate of the registration
later in mtk_aie_probe()?

mtk_aie_probe() already requests the same IRQF_SHARED handler after
devm_platform_ioremap_resource() and mtk_aie_resource_init().  Registering
it here attaches two identical mtk_aie_irq() handlers on every probe,
causes a hardirq NULL pointer dereference of fd->fd_base or
fd->frame_done_wq if a shared IRQ or CONFIG_DEBUG_SHIRQ fires before those
are initialized, and reverses devres LIFO teardown so fd->fd_base is
unmapped before the first IRQ is freed.  This regression is later reverted
in commit "media: platform: mediatek: Add MT8188 AIE facial landmark
support", but breaks bisectability here and should be removed from this
patch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216103924.1202=
381-1-justin.yeh@mediatek.com?part=3D3
