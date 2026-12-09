Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823049;
	b=OD1ar8IPFm2da1Bqk7vq8npGQV0scquJzexA4MzsEGzc8/EKr9bLBi2LMdSANxVXr+Kd
	 TJdQ8RFKiRJ6LFMDkwY2eZk2BnOSrHAR6nvAIOvtFcZMy1iPrqG7KGo/8J7i3lP6PWjqT
	 jzP9en1qBVe/w2tNX5Teh0gn7PLuWRehttZoBcgqlPYQN7Lz1hFFz5WeV4rDfqtJHJwna
	 szfXuUZ1HwVieT5xhHCCufECjpATfqXPGcbyCrXzL4flVkL+XJ1+gs6B46/pvaFXtBykT
	 RX5wUnb/aheoM/cq1LVitawXSU0gZm/YoVpcdRla82KsdPtwYIvzJHUTgZYH2ydS+HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823049;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gq7JMM1PNjqPcCo1MAHlqbNVhC3NStkv37VJZKOowVo=;
	b=BVbsbM7RcgsItiduzwTHyLkmRJNETEm4N6P/qP+iwqQo8WP3nWZuJMRxVFstDpiAu4WL
	 WqWcSD78PmSBQ/F5+eVo6M0jCdVJw8P0RkYP1GSQio5zxYzQNy86+be+rfzp/iEgAXTuy
	 GgKJfreyHP72nHVPjUiCx871TCUja4tOy7X61Fy8aiEXnsIva8XPQUaUr32hGSWQKMYFL
	 e/FH7VZeDk8O+cMp/Vs7WpcKWy4tTjDT9E9/0OvfR/Pte9xbJy7/gaCMClcAmfonNr3MY
	 WGnA4WWhZNooq8Bdw/gI25ZM3QV9nJtX9QowFUJ7FfCGVmQZnAvnCSgACFSIgE+wg1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TcfMjRPa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F06ED606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 13:30:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TcfMjRPa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79CE21F0092B;
	Wed,  9 Dec 2026 13:30:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796823048;
	bh=gq7JMM1PNjqPcCo1MAHlqbNVhC3NStkv37VJZKOowVo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TcfMjRPa1iCXsMc2t+c5t4ivNuT/4UbN4e7eqEm9qOLeRKkK8UKXFiA7xKWCtE8nw
	 RacdMVMeK6zynJy5VtQtQBW7ldyhf1inQ2zHTQcW+7pOlJBaTbxEgkapRUItBIvQap
	 GL9lXt8FzIl3g6RHBKkofcTZ6PyTwARtO0iv9FipvTeISpNGIUknE0+6o8lHOWoQ3a
	 HJ0FTj0Tdsb2+jUuzikGEdC3NWbr5UhUpIVoK0IxB+bmdGfuJYTnSdZPjo3a3ZHMwy
	 DsMIB6Cc3jj4aUpqwuF1n9KfbL49vOAcxq6JwfDfSG7UBJvBv4XHBMQP49gBGfPQoD
	 zTMGKpy/2O/hw==
Message-ID: <sashiko-outbox-258808@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 3/5] media: platform: mediatek: Add MT8188 AIE face
 attribute support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Justin Yeh" <justin.yeh@mediatek.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261209130227.1089985-4-justin.yeh@mediatek.com>
References: <20261209130227.1089985-1-justin.yeh@mediatek.com>
 <20261209130227.1089985-4-justin.yeh@mediatek.com>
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
Date: Wed, 09 Dec 2026 13:30:48 +0000

Thank you for your contribution! Sashiko AI review found 19 potential
issues to consider:
- [Critical] media: mtk-aie: u16 crop truncation causes divide-by-zero
  and DMA overrun
- [High] media: mtk-aie: double-free of dangling para pointers in
  aie_init()
- [High] media: mtk-aie: aie_prepare() mutates FD pyramid state in
  ATTRIBUTEMODE
- [High] media: mtk-aie: hardcoded 0x02 DMA MSB truncates 34-bit
  attribute addresses
- [High] media: mtk-aie: u16 y1_stride overflows on ROI offsets in
  aie_config_y2r()
- [High] media: mtk-aie: unvalidated number_of_pyramid in FDMODE
  aie_prepare()
- [High] media: mtk-aie: UAF/NULL deref from leaked fd_stream_count and
  state check
- [High] media: mtk-aie: UAF race between frame_done_worker and
  job_timeout_work
- [High] media: mtk-aie: OOB DMA read from unvalidated user geometry in
  prepare_job
- [High] media: mtk-aie: u16 crop truncation in aie_update_cfg()
  bypasses bounds
- [Medium] media: mtk-aie: 4-bit mask clobbers FD_INPUT_ROTATE bits in
  attr network
- [Medium] media: mtk-aie: crop and scaling ratio overflow
  yuv2rgb_config bitfields
- [Medium] media: mtk-aie: unused 10x attribute DMA slots inflate
  fd_cfg_data order
- [Medium] media: mtk-aie: aie_reset_output_buf() zeroes full FD buffer
  in attribute mode
- [Medium] media: mtk-aie: UAF and unclocked MMIO in aie_dumpinfo()
  after job finish
- [Medium] media: mtk-aie: missing work flush in
  mtk_aie_vb2_stop_streaming()
- [Low] media: mtk-aie: dead ATTRIBUTEMODE branches in
  aie_config_rs()/network()
- [Low] media: mtk-aie: data race on debugfs tr_info between workers and
  debugfs
- [Low] media: mtk-aie: allocate 9 unused attribute DMA buffer slots per
  stream
--

commit 8354a9a0b1c4b199e2b144c9f6581da13e9f5f58
Author: Justin Yeh <justin.yeh@mediatek.com>

media: platform: mediatek: Add MT8188 AIE face attribute support

This commit adds face attribute analysis mode (ATTRIBUTEMODE) to the MT8188
AIE driver, allocating additional DMA descriptor and result buffers and
wiring up firmware loading, hardware configuration, and result extraction
for age, gender, race, and is_indian outputs.

> diff --git a/drivers/media/platform/mediatek/aie/mtk_aie.h b/drivers/medi=
a/platform/mediatek/aie/mtk_aie.h
> index 5b0a4aad1c534..fa3819f8e9588 100644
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
Does MAX_ENQUE_FRAME_NUM inflate the fd_cfg_data coherent DMA allocation
unnecessarily?

Because the V4L2 M2M driver executes one hardware job at a time, every
consumer of the attribute descriptor and result buffers only ever indexes
slot 0 (and aie_config_attr_network() hardcodes uidx =3D 0).  Multiplying
by 10 grows fd_cfg_data from 25,312 bytes (order 3) to 77,728 bytes
(order 5, above PAGE_ALLOC_COSTLY_ORDER) and adds 53,640 bytes of unused
copies on every VIDIOC_STREAMON.

[ ... ]

> @@ -651,13 +668,38 @@ struct aie_para {
>  	u32 src_img_addr_uv;
>  };
> =20
> +struct aie_attr_para {
> +	u32 sel_mode;
> +	u16 img_width;
> +	u16 img_height;
> +	u16 crop_width;
> +	u16 crop_height;
> +	u32 src_img_fmt;
> +	u32 rotate_degree;
> +	u32 src_img_addr;
> +	u32 src_img_addr_uv;
> +};

[Severity: Critical]
Can storing crop_width and crop_height as u16 in struct aie_attr_para
trigger a divide-by-zero or DMA buffer overrun from userspace?

aie_init() does not cap user_init->max_img_width or max_img_height
against MTK_FD_OUTPUT_MAX_WIDTH/HEIGHT, so userspace can pass 65535
along with en_padding =3D 1 and src_padding.left =3D 1 or 2.  aie_check_cfg=
()
validates the 32-bit padded crop_w (65536 or 65537), which passes with
pym_h =3D 127 <=3D 128, and aie_update_cfg() then truncates crop_width into
u16 fd->attr_para->crop_width as 0 or 1.

When crop_width wraps to 0, aie_config_y2r() and aie_config_attr_network()
divide by sr_crp_w =3D=3D 0; when it wraps to 1, both compute an oversized
pyramid height and program Y2R and attribute WDMA writes past
rs_output_hw and fd_attr_dma_hw.

[ ... ]

> diff --git a/drivers/media/platform/mediatek/aie/mtk_aie_drv.c b/drivers/=
media/platform/mediatek/aie/mtk_aie_drv.c
> index a836e6645db2b..b3520056e8a95 100644
> --- a/drivers/media/platform/mediatek/aie/mtk_aie_drv.c
> +++ b/drivers/media/platform/mediatek/aie/mtk_aie_drv.c

[ ... ]

> @@ -612,7 +748,8 @@ static int aie_alloc_dram_buf(struct mtk_aie_dev *fd)
>  	fd->base_para->fd_rs_cfg_va =3D fd->rs_cfg_data.va;
> =20
>  	/* FD DRAM */
> -	alloc_size =3D fd->fd_fd_cfg_size;
> +	alloc_size =3D
> +		fd->fd_fd_cfg_size + fd->attr_fd_cfg_size * MAX_ENQUE_FRAME_NUM;

[Severity: Low]
Why allocate 10 slots of attr_fd_cfg, attr_yuv2rgb_cfg, and the four
attribute result buffers per stream when slots 1..9 are never read or
written?

aie_load_fw() copies 53,640 bytes into slots 1..9 on every
VIDIOC_STREAMON and aie_arrange_result_dma_buf() comments that 10 result
buffers are needed, yet every runtime path only uses index 0.  Dropping
the 10x arrays would save ~54.8 KiB of coherent DMA memory per stream
and remove the redundant firmware copies.

[ ... ]

> @@ -1444,6 +1767,13 @@ static void aie_reset_output_buf(struct mtk_aie_de=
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
Does aie_reset_output_buf() need to zero the full FD-sized
rs_pym_out_size[0] across all three planes on every ATTRIBUTEMODE job?

aie_check_cfg() bounds ATTRIBUTEMODE to a 128x128 pyramid level (at most
16 KiB per plane), whereas rs_pym_out_size[0] is sized for the full FD
pyramid (up to 16 MiB per plane, 48 MiB total) in coherent DMA memory.
Zeroing the entire FD buffer synchronously under fd->fd_lock on every
per-face attribute job wastes DMA memory bandwidth and adds submission
latency.

> @@ -1482,6 +1812,23 @@ static int aie_update_cfg(struct mtk_aie_dev *fd, =
struct aie_enq_info *aie_cfg)
>  		fd->base_para->img_height =3D aie_cfg->src_img_height;
>  		fd->base_para->src_img_fmt =3D aie_cfg->src_img_fmt;
>  		fd->base_para->rotate_degree =3D aie_cfg->rotate_degree;
> +	} else if (aie_cfg->sel_mode =3D=3D ATTRIBUTEMODE) {
> +		fd->attr_para->sel_mode =3D
> +			aie_cfg->sel_mode;
> +		fd->attr_para->crop_width =3D crop_width;
> +		fd->attr_para->crop_height =3D crop_height;

[Severity: High]
Does assigning int crop_width and crop_height into u16 fields in
aie_update_cfg() bypass the checks in aie_check_cfg()?

With user_init->max_img_width/height uncapped and src_padding adding up
to 1022, aie_check_cfg() accepts padded crop_w or crop_h up to 66557 as
u32 before aie_update_cfg() truncates them modulo 65536.  Wrapping
crop_height to 0 causes aie_config_y2r() and aie_config_attr_network()
to program 0xFFFF output heights, while wrapping crop_width to 0 or 1
causes division by zero or DMA writes past rs_output_hw and
fd_attr_dma_hw.

[ ... ]

> @@ -1555,6 +1902,11 @@ static int aie_config_y2r(struct mtk_aie_dev *fd, =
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

[Severity: High]
Can the u16 y1_stride calculation earlier in aie_config_y2r() overflow
on normal face-attribute ROI crops?

y1_stride =3D aie_cfg->src_img_stride * aie_cfg->src_roi.y1 truncates
modulo 65536 as soon as the vertical byte offset reaches 64 KiB (for
example, y1 >=3D 35 on a 1920x1080 frame or y1 >=3D 103 on a 640x480 NV12
frame), causing Y2R to read from the wrong rows of the image.  In
addition, computing img_off_uv =3D y1_stride / 2 + aie_cfg->src_roi.x1
for FMT_YUV420_2P/1P shifts the UV plane by half a line whenever
src_roi.y1 is odd, rather than multiplying (src_roi.y1 / 2) by
src_img_stride.

[Severity: Medium]
Can crop dimensions and scaling ratios in aie_config_y2r() overflow the
bitfields of struct aie_yuv2rgb_config?

input_img_wd and input_img_ht are 11-bit fields (max 2047) and
fdrz_x_mag and fdrz_y_mag are 14-bit fields (max 16383), while the
driver allows source frames up to 4096x4096 plus padding.  In
ATTRIBUTEMODE with pym0_out_w =3D 128, a 4096-wide input gives
xmag_0 =3D 16384, which wraps to 0 in cfg->fdrz_x_mag/y_mag, and any crop
dimension >=3D 2048 wraps in cfg->input_img_wd/ht.

[Severity: High]
Can userspace trigger out-of-bounds DMA reads in aie_config_y2r() via
unvalidated image geometry in V4L2_CID_MTK_AIE_PARAM?

In mtk_aie_prepare_job(), non-zero param.src_img_fmt, src_img_width,
src_img_height, and src_img_stride override the format negotiated on the
output queue without checking them against vb2_plane_size() or
sfmt->num_planes:

drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c:mtk_aie_prepare_job() {
	...
	cfg->src_img_fmt =3D param.src_img_fmt ? param.src_img_fmt : hw_fmt;
	cfg->src_img_width =3D param.src_img_width ? param.src_img_width :
						   sfmt->width;
	cfg->src_img_height =3D param.src_img_height ? param.src_img_height :
						     sfmt->height;
	cfg->src_img_stride =3D param.src_img_stride ? param.src_img_stride :
						     sfmt->plane_fmt[0].bytesperline;
	...
}

A caller can queue a small single-plane buffer (e.g. 16x16 GREY, where
src_img_addr_uv remains 0) while supplying a 4096x4096 stride/size or a
two-plane src_img_fmt, causing Y2R to DMA-read past the queued vb2
buffer or from address 0.

> @@ -1722,6 +2074,9 @@ static int aie_config_rs(struct mtk_aie_dev *fd, st=
ruct aie_enq_info *aie_cfg)
>  	if (aie_cfg->sel_mode =3D=3D FDMODE) {
>  		sr_crp_w =3D fd->base_para->crop_width;
>  		sr_crp_h =3D fd->base_para->crop_height;
> +	} else if (aie_cfg->sel_mode =3D=3D ATTRIBUTEMODE) {
> +		sr_crp_w =3D fd->attr_para->crop_width;
> +		sr_crp_h =3D fd->attr_para->crop_height;
>  	}
> =20
>  	pym_out_w[0] =3D fd->base_para->pyramid_width;
> @@ -1809,6 +2164,9 @@ static int aie_config_network(struct mtk_aie_dev *f=
d,
>  	if (aie_cfg->sel_mode =3D=3D FDMODE) {
>  		sr_crp_w =3D fd->base_para->crop_width;
>  		sr_crp_h =3D fd->base_para->crop_height;
> +	} else if (aie_cfg->sel_mode =3D=3D ATTRIBUTEMODE) {
> +		sr_crp_w =3D fd->attr_para->crop_width;
> +		sr_crp_h =3D fd->attr_para->crop_height;
>  	}

[Severity: Low]
Are these ATTRIBUTEMODE branches in aie_config_rs() and
aie_config_network() unreachable dead code?

aie_config_dram() only calls aie_config_rs() and aie_config_network()
when aie_cfg->sel_mode =3D=3D FDMODE.  Also, 7 of the 9 fields populated in
struct aie_attr_para by aie_update_cfg() (everything except crop_width
and crop_height) are never read anywhere.

> @@ -1999,6 +2357,151 @@ static int aie_config_network(struct mtk_aie_dev =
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
Does the 0xFFFF0FFF mask clobber bits 14..15 of FD_INPUT_ROTATE loaded
from aie_attr_fd_config.bin?

In struct aie_fd_config, input_rotate is only 2 bits (bits 12..13, mask
0x3000), and bits 14..31 are firmware-managed fields.  Using struct
aie_fd_config * like aie_config_network() does (or masking with
0xFFFFCFFF) would avoid clearing bits 14..15.

[ ... ]

> +		if (fd->variant->hw_version =3D=3D 31) {
> +			fd_cur_cfg[FD_CON_IN_BA_MSB] =3D (u32)0x02020202;
> +			fd_cur_cfg[FD_CON_OUT_BA_MSB] =3D (u32)0x02020202;
> +			fd_cur_cfg[FD_CON_KERNEL_BA_MSB] =3D (u32)0x00000202;
> +		}
> +	}
> +	return 0;
> +}

[Severity: High]
Does hardcoding 0x02 for the DMA MSB fields break 34-bit attribute DMA
addressing?

mtk_aie_probe() sets DMA_BIT_MASK(34), so coherent and vb2 DMA addresses
can lie in any 4 GiB bank (upper bits 0..3), especially when iommus is
absent as in mt8188.dtsi.  Casting each dma_addr_t to (u32) while
hardcoding 0x02 in FD_CON_*_BA_MSB (and in aie_execute_face_attr() for
AIE_YUV2RGB_CON_BASE_ADR_MSB and AIE_FD_CON_BASE_ADR_MSB) directs the
hardware to the wrong 34-bit address; each channel's MSB should come
from upper_32_bits() of the corresponding dma_addr_t.

[ ... ]

> @@ -2051,6 +2563,10 @@ int aie_init(struct mtk_aie_dev *fd, struct v4l2_m=
tk_aie_init *user_init)
>  	if (!fd->base_para)
>  		goto kmalloc_fail;
> =20
> +	fd->attr_para =3D kmalloc_obj(*fd->attr_para);
> +	if (!fd->attr_para)
> +		goto kmalloc_fail;
> +
>  	fd->dma_para =3D kmalloc_obj(*fd->dma_para);
>  	if (!fd->dma_para)
>  		goto kmalloc_fail;

[ ... ]

> @@ -2110,6 +2631,7 @@ int aie_init(struct mtk_aie_dev *fd, struct v4l2_mt=
k_aie_init *user_init)
> =20
>  kmalloc_fail:
>  	kfree(fd->base_para);
> +	kfree(fd->attr_para);
>  	kfree(fd->dma_para);

[Severity: High]
Can a failed allocation in aie_init() double free fd->attr_para or
fd->dma_para?

Neither aie_uninit() nor kmalloc_fail clears fd->base_para,
fd->attr_para, or fd->dma_para to NULL after kfree().  On a subsequent
VIDIOC_STREAMON, if kmalloc_obj(*fd->base_para) or
kmalloc_obj(*fd->attr_para) fails, kmalloc_fail frees the stale
already-freed pointers still stored on struct mtk_aie_dev.

> @@ -2126,6 +2648,7 @@ void aie_uninit(struct mtk_aie_dev *fd)
>  	aie_free_fddma_buf(fd);
> =20
>  	kfree(fd->base_para);
> +	kfree(fd->attr_para);
>  	kfree(fd->dma_para);
>  }

[Severity: High]
Can a failed aie_init() lead to a NULL pointer dereference or
use-after-free on fd->base_para, fd->attr_para, and fd->dma_para?

In mtk_aie_vb2_start_streaming(), fd->fd_stream_count is incremented
before calling mtk_aie_hw_connect() -> aie_init(), and is not
decremented on error (such as invalid pyramid dimensions or a missing
attribute firmware file).  A second VIDIOC_STREAMON then increments
fd_stream_count to 2, skips aie_init(), and succeeds while STATE_INIT is
clear.

When a job runs, mtk_aie_device_run() checks
!(fd->fd_state & (STATE_INIT | STATE_OPEN)), which passes because
STATE_OPEN is set, and proceeds into aie_prepare() to dereference NULL
or freed para pointers.

[Severity: Medium]
Can mtk_aie_vb2_stop_streaming() call aie_uninit() while
mtk_aie_frame_done_worker() is still pending or running on
fd->frame_done_wq?

mtk_aie_vb2_stop_streaming() calls mtk_aie_hw_disconnect() ->
aie_uninit() without calling cancel_delayed_work_sync(&fd->job_timeout_work)
or flush_workqueue(fd->frame_done_wq):

CPU0 (STREAMOFF/close)            CPU1 (timeout / IRQ)
                                  mtk_aie_irq()
                                    queue_work(frame_done_wq, ...)
                                  mtk_aie_job_timeout_work()
                                    mtk_aie_hw_job_finish()
mtk_aie_vb2_stop_streaming()
  aie_uninit()
    aie_free_fddma_buf(fd)
    kfree(fd->dma_para)
                                  mtk_aie_frame_done_worker()
                                    aie_get_attr_result(fd, fd->result)
                                      fd->dma_para->age_out_hw_va[0]
                                      <-- use-after-free

The same race also allows aie_uninit() to free fd->base_para and the
attribute config buffers while aie_dumpinfo() is running in the
trigger_dump path after mtk_aie_hw_job_finish().

[ ... ]

> @@ -2166,7 +2689,9 @@ static int aie_check_cfg(struct mtk_aie_dev *fd, co=
nst struct aie_enq_info *cfg)
>  	if (!crop_w || !crop_h)
>  		return -EINVAL;
> =20
> -	if (cfg->pyramid_base_width)
> +	if (cfg->sel_mode =3D=3D ATTRIBUTEMODE)
> +		pym_w =3D ATTR_MODE_PYRAMID_WIDTH;
> +	else if (cfg->pyramid_base_width)
>  		pym_w =3D cfg->pyramid_base_width;
>  	else
>  		pym_w =3D fd->base_para->max_pyramid_width;

[Severity: High]
Should aie_prepare() skip the FD pyramid validation and state updates
when sel_mode =3D=3D ATTRIBUTEMODE?

The UAPI header documents pyramid_base_width, pyramid_base_height, and
number_of_pyramid as face detection mode only, and aie_check_cfg()
ignores them in ATTRIBUTEMODE, yet aie_prepare() still runs the
pyramid_base_width check unconditionally.  An ATTRIBUTEMODE request with
pyramid_base_width =3D=3D 0 overwrites fd->base_para->pyramid_width with
max_pyramid_width without refreshing fd->st_info or fd_out_hw_pa, so a
subsequent FDMODE job at max_pyramid_width uses DMA tables sized for a
previous smaller width.

In addition, ATTRIBUTEMODE requests carrying non-zero FD pyramid fields
can be rejected with -EINVAL, or a pyramid_base_width < 4 (not checked
by aie_check_cfg() in ATTRIBUTEMODE) can underflow
(pstv[i].img_width - 1) in aie_update_table().

[ ... ]

> @@ -2267,6 +2799,11 @@ int aie_prepare(struct mtk_aie_dev *fd, struct aie=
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
>  		dev_err(fd->dev, "AIE error, Mode: %d", aie_cfg->sel_mode);
>  		return ret;
> @@ -2320,6 +2857,8 @@ void aie_execute(struct mtk_aie_dev *fd, struct aie=
_enq_info *aie_cfg)
>  {
>  	if (aie_cfg->sel_mode =3D=3D FDMODE) {
>  		aie_execute_face_attr(fd, aie_cfg->number_of_pyramid);
> +	} else if (aie_cfg->sel_mode =3D=3D ATTRIBUTEMODE) {
> +		aie_execute_face_attr(fd, 0);
>  	}
>  }

[Severity: High]
Can an FDMODE request with pyramid_base_width =3D=3D 0 use an unvalidated
aie_cfg->number_of_pyramid in aie_prepare() and aie_execute()?

When pyramid_base_width =3D=3D 0, aie_prepare() sets
fd->base_para->number_of_pyramid =3D 3 without updating or checking
aie_cfg->number_of_pyramid, then still uses aie_cfg->number_of_pyramid
for fd_adr and passes it to aie_execute_face_attr().  If userspace
leaves number_of_pyramid =3D=3D 0 (per the UAPI), fd_adr advances past the
FD table into attr_fd_cfg_pa[0] and aie_execute_face_attr() launches
ATTRIBUTEMODE hardware registers for an FDMODE job; if
number_of_pyramid > 3, (3 - aie_cfg->number_of_pyramid) underflows
unsigned arithmetic to an out-of-bounds DMA address.

[ ... ]

> diff --git a/drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c b/drivers=
/media/platform/mediatek/aie/mtk_aie_v4l2.c
> index 697f97a233e45..ab3a612900f06 100644
> --- a/drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c
> +++ b/drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c
> @@ -393,6 +393,29 @@ static void aie_dumpinfo(struct mtk_aie_dev *fd)
>  		}
>  	}
> =20
> +	if (fd->aie_cfg->sel_mode =3D=3D ATTRIBUTEMODE) {
> +		cfg_value =3D (u32 *)fd->base_para->attr_yuv2rgb_cfg_va[0];
> +		for (i =3D 0; i < fd->attr_yuv2rgb_cfg_size / 4; i++) {
> +			fd->tr_info.dump_offset +=3D
> +				scnprintf(fd->tr_info.dump_buffer + fd->tr_info.dump_offset,
> +					  fd->tr_info.dump_size - fd->tr_info.dump_offset,
> +					  "YUV config: %x, %x\n",
> +					  i,
> +					  cfg_value[i]
> +				);
> +		}
> +		cfg_value =3D (u32 *)fd->base_para->attr_fd_cfg_va[0];
> +		for (i =3D 0; i < fd->attr_fd_cfg_size / 4; i++) {
> +			fd->tr_info.dump_offset +=3D
> +				scnprintf(fd->tr_info.dump_buffer + fd->tr_info.dump_offset,
> +					  fd->tr_info.dump_size - fd->tr_info.dump_offset,
> +					  "FD config: %x, %x\n",
> +					  i,
> +					  cfg_value[i]
> +				);
> +		}
> +	}

[Severity: Medium]
Can aie_dumpinfo() dereference freed fd->base_para and attribute config
buffers or read unclocked MMIO registers when invoked from
mtk_aie_frame_done_worker()?

In the trigger_dump path, mtk_aie_frame_done_worker() calls
mtk_aie_hw_job_finish() before aie_dumpinfo(fd), which puts runtime PM
(allowing clocks to gate) and completes fd->fd_job_finished:

CPU0 (frame_done_worker)          CPU1 (STREAMOFF/close)
mtk_aie_hw_job_finish()
  pm_runtime_put(fd->dev)
  complete_all(&fd->fd_job_finished)
                                  mtk_aie_vb2_stop_streaming()
                                    aie_uninit()
                                      aie_free_dram_buf(fd)
                                      kfree(fd->base_para)
aie_dumpinfo(fd)
  readl(fd->fd_base + ...)        <-- unclocked MMIO
  fd->base_para->attr_fd_cfg_va[0] <-- use-after-free

Calling aie_dumpinfo() before aie_reset() and mtk_aie_hw_job_finish()
(as mtk_aie_job_timeout_work() does) would keep clocks and buffers
alive during the dump.

[Severity: Low]
Is there a data race on fd->tr_info between aie_dumpinfo() and the
debugfs file operations?

aie_dumpinfo() updates fd->tr_info.dump_buffer and dump_offset without
any lock while aie_dbg_dump_read() reads them locklessly via
simple_read_from_buffer().  Similarly, aie_dbg_trigger_write() and
mtk_aie_frame_done_worker() access fd->tr_info.trigger_dump without
synchronization.

> @@ -1160,6 +1183,9 @@ static void mtk_aie_frame_done_worker(struct work_s=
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
Can mtk_aie_frame_done_worker() race with mtk_aie_job_timeout_work() and
use-after-free fd->dma_para and fd->fd_dma_result_hw inside
aie_get_attr_result()?

mtk_aie_frame_done_worker() reads MMIO registers and calls
aie_get_attr_result() before checking
cancel_delayed_work(&fd->job_timeout_work).  If the timeout fires
concurrently with the completion IRQ, mtk_aie_job_timeout_work()
completes the job and unblocks STREAMOFF/close before the worker runs:

CPU0 (frame_done_worker)          CPU1 (job_timeout_work / STREAMOFF)
                                  mtk_aie_job_timeout_work()
                                    mtk_aie_hw_job_finish()
                                  mtk_aie_vb2_stop_streaming()
                                    aie_uninit()
                                      aie_free_fddma_buf(fd)
                                      kfree(fd->dma_para)
aie_get_attr_result(fd, ...)
  fd->dma_para->age_out_hw_va[0]  <-- use-after-free
if (!cancel_delayed_work(...))
  return;

Even without STREAMOFF, a new job can start and overwrite fd->result
while aie_get_attr_result() is writing into it.  In addition, the
trigger_dump branch ignores the return value of cancel_delayed_work(),
allowing both workers to call mtk_aie_hw_job_finish() and aie_dumpinfo()
concurrently.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209130227.1089=
985-1-justin.yeh@mediatek.com?part=3D3
