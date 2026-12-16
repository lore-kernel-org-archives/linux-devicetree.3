Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419223;
	b=mzOnka+LkUIreJwhu+kkadwDXPUNetdwrwBLjNlZ8bHIfSRNEc59IcmKVgvh4QKwoCNA
	 6sPlw7dRsSliVfKh+VdrKz25d5SujqHO2hqYogXbxVeOZeFMOmWos77jw1uzTIh2MYS2H
	 c8ORpPkGU6jBgaamqvkMXaGd44eOO7ShZxx7fJlJFYzOc/c6A16gWRPXhfoxmBNV5TCyb
	 Q3WWCTtvmrUpZ8n5cjBNpwvnaeQgkmR5VE2F6XHdTw1+JW1+owAAAYmqlyE2xBhI7dpJR
	 wRtZN3Wv0RnPDXAtz1PDfmvFaCAPePAHPFSxft2iUwtmXGLU7z0JCzka0i/5Uy/NRuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419223;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tjaLEbS4is0WpgguvvFikTf9eC+LMkKJFrwcp8q70k4=;
	b=PE/ZOHrfs02mqh4+eKrZaW1HbrHM6ZiYvSBth1nMEvEsnudOFGQVFsqjhkiOBzs6w6mR
	 ZpvAbbdg6JzHpRR7zgtezSLO0YxnndvO1Um3H+ddAXDesJxIwHCRiICpubRgTWPI6WO6D
	 OlPXzeKM5hoXmqNXd5Yb0pD3Q+mkcPRys4cpVNH743k4N0Bhwu69KlZC84d9xWG0qRedR
	 P60ZizN/S7/1x6Uk6MI4tbgjUnKMwikFXGxPsm4l87bDAbMqGQ7Ux35rODW6CZ0dbaD7h
	 1iIdXe2bQRTw9+dJh9osiZQFAgTFEt1v+0ILS9zbbQQO0tvxBRpDXInIOAPklwyBISg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V8KkQMJd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7CED606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:07:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V8KkQMJd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AFE31F00936;
	Wed, 16 Dec 2026 11:07:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797419223;
	bh=tjaLEbS4is0WpgguvvFikTf9eC+LMkKJFrwcp8q70k4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V8KkQMJdCu1Dw2VFWmoTZ1t5BbDFz1JoJ1InkUTlI57/R8s8E+7aEI5s9EgkDMyxi
	 oXqsA2rWKgKR/PUtvR0FRhDodoK7RSRQM2ZuNOm4nCyPPpeR9XLNGGxtCvk74GAoYO
	 l6xy1zNS1iIhpc9KCS2FE/DVANkmy9Py2NH1kWwKW1v5XYqx22MJ6RBoVdGQTAirlj
	 Nf309LSoBHcQBgsGYlLVsbNz2tUvf93j4fCcIjsAvM9ejUZFbQRNAcdduQPNR0cND/
	 IGuBdxtXXHH3h2rPiJFlPqqiHWuhiOPSyb/OxIWVjl6HnieoEy2mv2ng8PI/xY8ca+
	 bLt2IUSNPPROw==
Message-ID: <sashiko-outbox-272846@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 2/5] media: platform: mediatek: Add MT8188 AIE face
 detection driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Justin Yeh" <justin.yeh@mediatek.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261216103924.1202381-3-justin.yeh@mediatek.com>
References: <20261216103924.1202381-1-justin.yeh@mediatek.com>
 <20261216103924.1202381-3-justin.yeh@mediatek.com>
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
Date: Wed, 16 Dec 2026 11:07:02 +0000

Thank you for your contribution! Sashiko AI review found 37 potential
issues to consider:
- [Critical] media: mtk-aie: 34-bit DMA truncation, hardcoded 0x02 MSBs,
  missing iommus
- [Critical] media: mtk-aie: divide-by-zero and underflows on small
  pyramids and 1-line YUV420
- [Critical] media: mtk-aie: unaligned rs_output_hw sizing causes OOB
  DMA writes
- [High] media: mtk-aie: OOB RDMA sizes, YUV420 underflow, unchecked fmt
  in y2r
- [High] media: mtk-aie: stale st_info and dma_para when
  pyramid_base_width resets to 0
- [High] media: mtk-aie: odd ROI y1/x1 miscalculates YUV420 UV offset in
  aie_config_y2r()
- [High] media: mtk-aie: unvalidated V4L2_CID_MTK_AIE_PARAM overrides
  allow OOB DMA reads
- [High] media: mtk-aie: half-sized buffers for packed YUV 4:2:2 and
  odd-height NV12 truncation
- [High] media: mtk-aie: broken teardown order, shared IRQ disable, and
  UAF in remove()
- [High] media: mtk-aie: race between frame_done_worker() and
  job_timeout_work()
- [High] media: mtk-aie: suspend/resume races with m2m job_work and
  runtime PM
- [High] media: mtk-aie: IRQF_SHARED handler reads AIE_INT_REG with
  clocks/domain off
- [Medium] MAINTAINERS: unintended deletion and reversion of eight
  unrelated entries
- [Medium] media: mtk-aie: missing HAS_DMA, PM, FW_LOADER, and arch
  Kconfig depends
- [Medium] media: mtk-aie: host-endian DMA bitfields and unswapped DMA
  result reads
- [Medium] media: mtk-aie: undefined 32-bit right-shift on dma_addr_t
- [Medium] media: mtk-aie: mismatched pyramid row strides in
  aie_config_rs()
- [Medium] media: mtk-aie: aie_config_network() subtracts padding when
  disabled
- [Medium] media: mtk-aie: unbounded downscale ratios overflow
  descriptor bitfields
- [Medium] media: mtk-aie: 171 sync request_firmware() calls under
  vfd_lock on STREAMON
- [Medium] media: mtk-aie: per-frame uncached DMA RMW/memset and pyramid
  over-allocation
- [Medium] media: mtk-aie: wrong buffer/completion order and conditional
  job finish in mtk_aie_hw_job_finish()
- [Medium] media: mtk-aie: broken state check and skipped request
  complete in device_run()
- [Medium] media: mtk-aie: missing autosuspend teardown and clock leak
  on remove/probe error
- [Medium] media: mtk-aie: probe() error path destroys workqueue before
  devm IRQ is freed
- [Medium] media: mtk-aie: debugfs init race, read-only trigger, and
  mutable globals
- [Medium] media: mtk-aie: start_streaming() error strands
  already-streaming capture buffers
- [Medium] media: mtk-aie: control request TOCTOU race and disjoint
  fd_state locking
- [Medium] media: mtk-aie: CPU-only meta queue uses dma_contig with
  double uncached memset
- [Medium] media: mtk-aie: inconsistent and incomplete V4L2 control UAPI
  ABI
- [Medium] media: mtk-aie: missing IRQ and timeout sync in
  mtk_aie_vb2_stop_streaming()
- [Low] arm64: dts: mediatek: mt8188: use generic DT node name instead
  of aie
- [Low] media: mtk-aie: mtk_aie_hw_connect() masks real aie_init()
  errors with -EINVAL
- [Low] media: mtk-aie: debugfs trigger_dump is read-only 0444 and
  aie_dumpinfo() passes NULL to memcpy()
- [Low] media: mtk-aie: unsynchronized trigger_dump race and mutable
  static globals
- [Low] media: mtk-aie: debugfs wastes 1.6 MiB RAM and fails probe on
  debug alloc OOM
- [Low] media: V4L2_META_FMT_MTFD_RESULT missing from v4l_fill_fmtdesc()
--

commit c406324a138db05a4ef02f9a2a2ff92d82c3738b
Author: Justin Yeh <justin.yeh@mediatek.com>

media: platform: mediatek: Add MT8188 AIE face detection driver

This commit adds the MediaTek MT8188 AI Engine (AIE) V4L2 memory-to-memory
face detection driver, its UAPI control and metadata format definitions,
and the MT8188 devicetree node.

> diff --git a/MAINTAINERS b/MAINTAINERS
> index 3166920e959cc..8d16bcbe207f5 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -188,16 +188,6 @@ W:	http://www.adaptec.com/
>  F:	Documentation/scsi/aacraid.rst
>  F:	drivers/scsi/aacraid/
> =20
> -AAEON SRG-IMX8P CONTROLLER MFD DRIVER
> -M:	Thomas Perrot <thomas.perrot@bootlin.com>
> -R:	J=C3=A9r=C3=A9mie Dautheribes <jeremie.dautheribes@bootlin.com>
> -S:	Maintained
> -F:	Documentation/devicetree/bindings/mfd/aaeon,srg-imx8p-mcu.yaml
> -F:	drivers/gpio/gpio-aaeon-mcu.c
> -F:	drivers/mfd/aaeon-mcu.c
> -F:	drivers/watchdog/aaeon_mcu_wdt.c
> -F:	include/linux/mfd/aaeon-mcu.h
> -

[Severity: Medium]
Are these deletions and reversions in MAINTAINERS accidental rebase
artifacts?  Outside the new MEDIATEK MT8188 AIE DRIVER entry, this patch
removes AAEON SRG-IMX8P CONTROLLER MFD DRIVER and RICHTEK RTQ2886B
HARDWARE MONITOR DRIVER and reverts unrelated entries for memcg, Qualcomm
Adreno GPUs, objpool, devicetree, Exynos850, and serdev, breaking
get_maintainer.pl routing for those subsystems.

> diff --git a/arch/arm64/boot/dts/mediatek/mt8188.dtsi b/arch/arm64/boot/d=
ts/mediatek/mt8188.dtsi
> index d7ab1ab562866..69b45f5d09004 100644
> --- a/arch/arm64/boot/dts/mediatek/mt8188.dtsi
> +++ b/arch/arm64/boot/dts/mediatek/mt8188.dtsi
> @@ -2697,6 +2697,19 @@ imgsys_wpe1: clock-controller@15220000 {
>  			#reset-cells =3D <1>;
>  		};
> =20
> +		aie@15310000 {
> +			compatible =3D "mediatek,mt8188-aie";

[Severity: Low]
Should this node use a generic device-class name instead of the
vendor-specific acronym aie?  Devicetree convention expects generic node
names matching sibling nodes in mt8188.dtsi.

> diff --git a/drivers/media/platform/mediatek/aie/Kconfig b/drivers/media/=
platform/mediatek/aie/Kconfig
> new file mode 100644
> index 0000000000000..ffe7510197220
> --- /dev/null
> +++ b/drivers/media/platform/mediatek/aie/Kconfig
> @@ -0,0 +1,20 @@
> +config VIDEO_MTK_AIE
> +	tristate "MediaTek AI Engine (AIE) driver"
> +	depends on VIDEO_DEV
> +	depends on OF
> +	select V4L2_MEM2MEM_DEV
> +	select VIDEOBUF2_DMA_CONTIG
> +	select MEDIA_CONTROLLER

[Severity: Medium]
Is VIDEO_MTK_AIE missing dependencies on HAS_DMA, PM, FW_LOADER,
V4L_MEM2MEM_DRIVERS, and ARCH_MEDIATEK || COMPILE_TEST?

Selecting VIDEOBUF2_DMA_CONTIG and calling dma_alloc_coherent() without
HAS_DMA breaks builds where OF=3Dy and HAS_DMA=3Dn (such as ARCH=3Dum).  Cl=
ocks
are only enabled in mtk_aie_runtime_resume(), so building with CONFIG_PM=3Dn
leaves all four clocks disabled during MMIO access.  aie_load_fw() also
requires FW_LOADER at STREAMON, and sibling MediaTek M2M drivers depend on
V4L_MEM2MEM_DRIVERS and ARCH_MEDIATEK || COMPILE_TEST.

> diff --git a/drivers/media/platform/mediatek/aie/mtk_aie.h b/drivers/medi=
a/platform/mediatek/aie/mtk_aie.h
> new file mode 100644
> index 0000000000000..7fd403208d57b
> --- /dev/null
> +++ b/drivers/media/platform/mediatek/aie/mtk_aie.h

[ ... ]

> +	u32 src_img_addr;
> +	u32 src_img_addr_uv;
> +};

[Severity: Critical]
Does storing 34-bit DMA addresses in u32 fields and hardcoding the DMA
MSB words to 0x02 corrupt physical memory on every MT8188 job?

mtk_aie_probe() sets a 34-bit DMA mask, but struct aie_enq_info and
struct aie_para truncate src_img_addr and src_img_addr_uv to u32.  At the
same time, aie_config_y2r(), aie_config_rs(), and aie_config_network()
hardcode all hw_version =3D=3D 31 MSB descriptor words to 0x02020202 or
0x00000202 (MT8188 vpp_iommu Region 2, 8..12 GiB).

Because aie@15310000 in mt8188.dtsi has no iommus property, all buffers
live in physical DRAM starting at 0x0_4000_0000 (MSB 0x00), so every
hardware DMA read and write targets 0x2_xxxx_xxxx, overwriting unrelated
physical RAM on 8 GiB+ systems or faulting on smaller ones.  Store
dma_addr_t everywhere, program the actual upper_32_bits() into each MSB
field, and wire the LARB 12 iommus property in mt8188.dtsi.

[ ... ]

> +struct aie_fd_config {
> +	/* word 0 */
> +	u32 reserved_00;
> +	/* word 1 */
> +	u32:12;
> +	u32 input_rotate:2;
> +	u32:18;

[Severity: Medium]
Do these DMA descriptor structs break on big-endian kernels?

struct aie_fd_config, struct aie_yuv2rgb_config, and struct aie_rs_config
overlay host-endian C bitfields directly onto little-endian DMA memory,
and aie_get_fd_result() reads DMA output words without le32_to_cpu().
Because Kconfig permits big-endian builds (including arm64 with
CONFIG_CPU_BIG_ENDIAN=3Dy), bitfield order and byte order will be reversed;
use __le32 words with explicit masks and FIELD_PREP/le32_replace_bits.

> diff --git a/drivers/media/platform/mediatek/aie/mtk_aie_drv.c b/drivers/=
media/platform/mediatek/aie/mtk_aie_drv.c
> new file mode 100644
> index 0000000000000..596a5609edcc7
> --- /dev/null
> +++ b/drivers/media/platform/mediatek/aie/mtk_aie_drv.c

[ ... ]

> +	pstv[PYM2_START_LOOP].img_width =3D pym_width / 4;
> +	pstv[PYM2_START_LOOP].img_height =3D pym_height / 4;

[ ... ]

> +		} else {
> +			pstv[i].out_width =3D
> +				(pstv[i].img_width - 1) /
> +					(fd_stride[i] + 2 * fd_maxpool[i]) + 1;
> +			pstv[i].out_height =3D
> +				(pstv[i].img_height - 1) /
> +					(fd_stride[i] + 2 * fd_maxpool[i]) + 1;
> +		}

[Severity: Critical]
Can userspace trigger integer underflows to 0xFFFF, zero-byte DMA
allocations, and a kernel divide-by-zero with small pyramid dimensions or
a 1-line YUV420 image?

aie_init() accepts pyramid_width/pyramid_height of 1..3 and
aie_check_cfg() allows pym_w or pym_h of 2..3, even though pyramid level
2 divides both by 4:

- In aie_init_table() and aie_update_table(), img_width/img_height become
  0U, so (0U - 1) / 2 + 1 underflows to 0x80000000U and multiplying by
  16-byte-aligned out_stride wraps fd_wdma_size[] to 0, allocating zero
  bytes for PYM2 loops in fd_dma_hw.
- In aie_config_rs(), pym_out_w[2] and pym_out_h[2] become 0, dividing by
  zero at 512 * pym_out_w[i] / pym_out_w[i + 1] and underflowing
  out[k].size.xsize/ysize to 0xFFFF (65,536-row DMA writes past
  rs_output_hw).
- In aie_config_network(), pyramid2_out_h =3D=3D 0 underflows PYM2 input and
  output ysize fields to 0xFFFF.
- In aie_config_y2r(), aie_check_cfg() permits crop_h =3D=3D 1 (upscaled to
  pym_h >=3D 2), so sr_crp_h / 2 - 1 underflows cfg->in1_ysize to 0xFFFF
  for FMT_YUV420_1P/2P.

Enforce minimum pyramid dimensions of at least 4 in aie_init() and
aie_check_cfg(), and require crop_h >=3D 2 for 4:2:0 formats.

[ ... ]

> +	/* HW Output Buffer Size */
> +	fd->rs_pym_out_size[0] =3D fd->base_para->max_pyramid_width *
> +				 fd->base_para->max_pyramid_height;
> +	fd->rs_pym_out_size[1] =3D fd->rs_pym_out_size[0] / 2;
> +	fd->rs_pym_out_size[2] =3D fd->rs_pym_out_size[0] / 4;

[Severity: Critical]
Does sizing rs_output_hw from unaligned max_pyramid_width cause
out-of-bounds DMA writes?

aie_config_y2r() writes pyramid level 0 with round_up(pym0_out_w, 8)
stride and aie_config_rs() writes level 2 with round_up(pym_out_w[2], 8)
stride, while aie_check_cfg() checks unaligned pym_w * pym_h.  With
max_pyramid_width =3D 4 and max_pyramid_height =3D 2047, the final plane
rs_pym_rst_pa[2][2] is allocated 2047 bytes at the end of rs_output_hw,
but RS writes 511 rows at stride 8 (4081 bytes), overflowing 2034 bytes
past the coherent DMA buffer into adjacent memory (and any non-multiple-
of-8 width overflows adjacent color planes).  aie_config_rs() also leaves
level 0 input and level 1 output strides unaligned, mismatching Y2R and
FD.

[ ... ]

> +	for (i =3D 0; i < FD_LOOP_NUM; i++) {
> +		for (j =3D 0; j < KERNEL_RDMA_RA_NUM; j++) {
> +			if (fd_ker_rdma_size[i][j]) {
> +				ret =3D sprintf(name,
> +					      "%s/kernel/aie_fd_kernel_bias_loop%02d_%d.bin",
> +					      sel_folder,
> +					      i,
> +					      j
> +					);
> +				if (ret < 0)
> +					return ret;
> +
> +				ret =3D aie_copy_fw(fd,
> +						  name,
> +						  fd->dma_para->fd_kernel_va[i][j],
> +						  fd_ker_rdma_size[i][j]
> +					);

[Severity: Medium]
Does calling request_firmware() 171 times synchronously under fd->vfd_lock
on every VIDIOC_STREAMON cause severe latency spikes and ioctl stalls?

mtk_aie_vb2_start_streaming() holds fd->vfd_lock while aie_init()
allocates large contiguous DMA buffers and runs 171 sequential
request_firmware() calls, and mtk_aie_vb2_stop_streaming() frees the
static kernel weights on every STREAMOFF even though they do not depend
on user_init.  The top-level firmware paths aie_mp_fw/ and aie_mp_fw31/
are also unnamespaced and lack MODULE_FIRMWARE() declarations.

[ ... ]

> +	if (aie_cfg->sel_mode =3D=3D FDMODE) {
> +		/* Only the three planes of level 0 are written by this mode. */
> +		for (i =3D 0; i < COLOR_NUM; i++)
> +			memset(fd->base_para->rs_pym_rst_va[0][i], 0,
> +			       fd->rs_pym_out_size[0]);
> +		memset(fd->dma_para->fd_out_hw_va[RPN0_LOOP_NUM][0], 0,
> +		       RESULT_SIZE);
> +		memset(fd->dma_para->fd_out_hw_va[RPN1_LOOP_NUM][0], 0,
> +		       RESULT_SIZE);
> +		memset(fd->dma_para->fd_out_hw_va[RPN2_LOOP_NUM][0], 0,
> +		       RESULT_SIZE);
> +	}

[Severity: Medium]
Is this per-frame memset of non-cacheable DMA memory necessary under
fd->fd_lock?

On arm64 without dma-coherent, dma_alloc_coherent() maps these buffers as
MT_NORMAL_NC, so this synchronously zeroes up to 12.7 MiB of uncached
memory per frame even though the CPU never reads rs_pym_rst_va and
aie_get_fd_result() only reads hardware-reported entries (the comment is
also inaccurate, since aie_config_rs() writes levels 1 and 2).

Likewise, aie_config_network() performs sub-word bitfield
read-modify-writes directly on uncached MT_NORMAL_NC descriptor memory
across all 87 loops every frame instead of updating a small cached shadow
copy, and aie_update_buf_params() sizes 2D-halved pyramid levels 1 and 2
as /2 and /4 instead of stride-aligned 1/4 and 1/16, over-allocating
rs_output_hw by ~33%.

[ ... ]

> +		case FMT_YUV420_2P:
> +		case FMT_YUV420_1P:
> +			y1_stride =3D aie_cfg->src_img_stride * aie_cfg->src_roi.y1;
> +			img_off =3D y1_stride + aie_cfg->src_roi.x1;
> +			img_off_uv =3D y1_stride / 2 + aie_cfg->src_roi.x1;
> +			break;

[Severity: High]
Does dividing y1_stride by 2 miscalculate the UV plane offset whenever
src_roi.y1 is odd?

For 4:2:0 formats, luma row y1 maps to chroma row y1 / 2 at byte offset
src_img_stride * (src_roi.y1 / 2) + (src_roi.x1 & ~1).  Computing
(src_img_stride * y1) / 2 shifts the UV DMA base address by half a
scanline on any odd y1 (and reads up to half a line past the UV plane
when y1 is the last odd row), while odd src_roi.x1 swaps U/V byte pairs.

[ ... ]

> +	if (pym0_out_w !=3D 0) {
> +		xmag_0 =3D 512 * sr_crp_w / pym0_out_w;
> +		ymag_0 =3D xmag_0;
> +	}

[Severity: Medium]
Can large downscale ratios overflow xmag_0 and silently truncate the
descriptor bitfields?

aie_check_cfg() places no upper bound on sr_crp_w / pym0_out_w.  For a
valid 1920x1080 input with pyramid_width =3D 60, xmag_0 is 16384, which
silently wraps to 0 in the 14-bit cfg->fdrz_x_mag and cfg->fdrz_y_mag
fields (and overflows u16 at >=3D 128x).  Similarly, in aie_config_network(=
),
cal_y truncates in the 15-bit image_coord_scale field whenever
sr_crp_w / pyramid_width >=3D 16 for RPN2 (or >=3D 32 for RPN1, >=3D 64 for
RPN0).

[ ... ]

> +	} else {
> +		cfg->in0_xsize =3D sr_crp_w - 1;
> +		cfg->in0_ysize =3D sr_crp_h - 1;
> +		cfg->in1_xsize =3D sr_crp_w - 1;
> +		cfg->in1_ysize =3D co2 ? sr_crp_h / 2 - 1 : sr_crp_h - 1;
> +	}

[Severity: High]
Does this branch program Y2R RDMA to read past the source buffer when
en_padding is enabled without en_roi?

aie_update_cfg() adds src_padding to crop_width and crop_height, which
aie_config_y2r() loads into sr_crp_w and sr_crp_h, so in0_xsize/in0_ysize
and in1_xsize/in1_ysize tell RDMA to read up to 1022 extra pixels per
line and 1022 extra rows beyond the source VB2 buffer instead of using
src_img_width and src_img_height.

In addition, when co2 is true and sr_crp_h =3D=3D 1, sr_crp_h / 2 - 1
underflows cfg->in1_ysize to 0xFFFF; and when en_roi is 0, src_img_fmt is
never validated, leaving ra_0_en, ra_1_en, in0_bus_size, and in1_bus_size
stale on an invalid format code.

[ ... ]

> +			rs_tbl[i]->in[k].stride.stride =3D pym_out_w[i];
> +		}
> +
> +		if (i =3D=3D 0)
> +			round_w =3D pym_out_w[i + 1];
> +		else
> +			round_w =3D round_up(pym_out_w[i + 1], 8);
> +
> +		for (k =3D 0; k < 3; k++)
> +			rs_tbl[i]->out[k].stride.stride =3D round_w;

[Severity: Medium]
Do the unaligned strides in aie_config_rs() mismatch Y2R and FD whenever
pyramid_width is not a multiple of 16?

aie_config_y2r() writes pyramid level 0 with round_up(pym0_out_w, 8)
stride, and FD loop 29 reads pyramid level 1 with
round_up(pym_width / 2, 8) stride from aie_init_table().  Because stage 0
(i =3D=3D 0) here uses unaligned pym_out_w[0] for input and unaligned
pym_out_w[1] for output, every row after the first is skewed on common
widths like 360 or 600, corrupting face detection results and
over-reading past the written lines.

[ ... ]

> +			if (aie_cfg->en_roi) {
> +				fd_cur_cfg->image_coord_x_ofst =3D
> +					aie_cfg->src_roi.x1 -
> +					aie_cfg->src_padding.left;
> +				fd_cur_cfg->image_coord_y_ofst =3D
> +					aie_cfg->src_roi.y1 -
> +					aie_cfg->src_padding.up;
> +			}

[Severity: Medium]
Should src_padding.left and src_padding.up only be subtracted when
aie_cfg->en_padding is also set?  Here (and in the RPN1 and RPN2 branches
below), unvalidated src_padding values are subtracted whenever en_roi is
enabled even if en_padding is 0, corrupting the face bounding-box offsets.

[ ... ]

> +	if (aie_cfg->pyramid_base_width =3D=3D 0) {
> +		fd->base_para->pyramid_width =3D fd->base_para->max_pyramid_width;
> +		fd->base_para->pyramid_height =3D
> +			fd->base_para->max_pyramid_height;
> +		fd->base_para->number_of_pyramid =3D 3;
> +		/* The rest of the path reads this field, keep them in step. */
> +		aie_cfg->number_of_pyramid =3D 3;
> +	} else {

[Severity: High]
Does resetting pyramid_base_width to 0 leave fd->st_info and fd->dma_para
stale after a smaller pyramid_base_width was used?

If frame 1 uses pyramid_base_width =3D 320 and frame 2 sets
pyramid_base_width =3D 0 (to select max_pyramid_width, say 640), this
branch updates fd->base_para->pyramid_width to 640 without calling
aie_update_table() or aie_update_fddma_buf().  aie_config_network() then
programs width-320 layer dimensions and DMA offsets onto 640-wide pyramids,
and even a later request with explicit pyramid_base_width =3D 640 stays
stuck because pyramid_width already equals 640.

[ ... ]

> +		writel((u32)(fd->reg_cfg.yuv2rgb_adr >> 32),
> +		       fd->fd_base + AIE_YUV2RGB_CON_BASE_ADR_MSB);
> +		writel((u32)(fd->reg_cfg.rs_adr >> 32),
> +		       fd->fd_base + AIE_RS_CON_BASE_ADR_MSB);
> +		writel((u32)(fd->reg_cfg.fd_adr >> 32),
> +		       fd->fd_base + AIE_FD_CON_BASE_ADR_MSB);

[Severity: Medium]
Should these use upper_32_bits() instead of shifting dma_addr_t by 32?
On configurations with CONFIG_ARCH_DMA_ADDR_T_64BIT=3Dn, right-shifting a
32-bit dma_addr_t by 32 is undefined behavior and triggers
-Wshift-count-overflow build failures under CONFIG_WERROR=3Dy.

> diff --git a/drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c b/drivers=
/media/platform/mediatek/aie/mtk_aie_v4l2.c
> new file mode 100644
> index 0000000000000..cd66f3a545b06
> --- /dev/null
> +++ b/drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c

[ ... ]

> +static struct clk_bulk_data aie_clks[] =3D {
> +	{ .id =3D "img-ipe" },
> +	{ .id =3D "ipe-fdvt" },
> +	{ .id =3D "ipe-smi-larb12" },
> +	{ .id =3D "ipe-top" },
> +};

[Severity: Low]
Should aie_clks[] be allocated per device instead of stored in a mutable
file-scope global?  mtk_aie_probe() passes this static array directly to
devm_clk_bulk_get(), and aie_debugfs_root, srcrawdata[], dstrawdata[],
srcdata, and dstdata are likewise globals, so probing a second instance
would overwrite the first device's handles.  In addition,
fd->tr_info.trigger_dump is read and written without locking or
READ_ONCE()/WRITE_ONCE() across aie_dbg_trigger_write(),
aie_dbg_trigger_read(), and mtk_aie_frame_done_worker().

> +
> +#ifdef CONFIG_DEBUG_FS
> +#define AIE_DUMP_BUFFER_SIZE (1 * 1024 * 1024)
> +#define AIE_DEBUG_RAW_DATA_SIZE (1 * 640 * 480)
> +static unsigned char srcrawdata[AIE_DEBUG_RAW_DATA_SIZE];
> +static unsigned char dstrawdata[AIE_DEBUG_RAW_DATA_SIZE];

[Severity: Low]
Why permanently reserve 600 KiB in .bss for srcrawdata and dstrawdata
when fd->tr_info.srcdata_buf and dstdata_buf are never initialized?
mtk_aie_debugfs_init() also unconditionally kvmalloc()s 1 MiB at probe
time and fails the entire device probe with -ENOMEM if that optional
debug allocation fails.

[ ... ]

> +	ctx =3D v4l2_m2m_get_curr_priv(fd->m2m_dev);
> +	if (!ctx) {
> +		dev_err(fd->dev, "Failed to do v4l2_m2m_get_curr_priv!\n");
> +	} else {
> +		src_vbuf =3D v4l2_m2m_src_buf_remove(ctx->fh.m2m_ctx);
> +		dst_vbuf =3D v4l2_m2m_dst_buf_remove(ctx->fh.m2m_ctx);
> +		if (src_vbuf && dst_vbuf)
> +			v4l2_m2m_buf_copy_metadata(src_vbuf, dst_vbuf);
> +		if (src_vbuf)
> +			v4l2_m2m_buf_done(src_vbuf, vb_state);
> +		if (dst_vbuf)
> +			v4l2_m2m_buf_done(dst_vbuf, vb_state);
> +		if (src_vbuf && dst_vbuf)
> +			v4l2_m2m_job_finish(fd->m2m_dev, ctx->fh.m2m_ctx);
> +	}
> +	complete_all(&fd->fd_job_finished);

[Severity: Medium]
Can completing src_vbuf before dst_vbuf, gating v4l2_m2m_job_finish(),
and calling complete_all() afterward break Request API users and M2M
state?

Because src_vq sets supports_requests =3D true, calling
v4l2_m2m_buf_done(src_vbuf, ...) first (here and in mtk_aie_device_run()
err_job_finish) signals the media request fd before dst_vbuf is marked
done, causing spurious -EAGAIN on non-blocking DQBUF.  Guarding
v4l2_m2m_job_finish() on (src_vbuf && dst_vbuf) also leaves TRANS_RUNNING
set permanently if either buffer is absent, hanging v4l2_m2m_cancel_job()
on STREAMOFF or close.  Finally, calling complete_all(&fd->fd_job_finished)
after v4l2_m2m_job_finish() races with the next job's reinit_completion()
on job_work, prematurely completing the new job's completion.

> +static int mtk_aie_hw_connect(struct mtk_aie_dev *fd)
> +{
> +	if (mtk_aie_hw_enable(fd))
> +		return -EINVAL;
> +
> +	return 0;
> +}

[Severity: Low]
Should mtk_aie_hw_connect() propagate the return value of
mtk_aie_hw_enable()?  Returning -EINVAL masks real -ENOMEM and
request_firmware() error codes such as -ENOENT from VIDIOC_STREAMON.

[ ... ]

> +	ret =3D mtk_aie_hw_connect(fd);
> +	if (ret) {
> +		fd->fd_stream_count--;
> +		mtk_aie_return_all_buffers(ctx, VB2_BUF_STATE_QUEUED);
> +	}

[Severity: Medium]
Does mtk_aie_return_all_buffers() strand already-streaming capture
buffers when output start_streaming() fails?

mtk_aie_return_all_buffers() drains both src and dst buffers and calls
v4l2_m2m_buf_done(..., VB2_BUF_STATE_QUEUED).  If V4L2_BUF_TYPE_META_CAPTURE
is already streaming, vb2_buffer_done() with VB2_BUF_STATE_QUEUED does
not add dst buffers to done_list or wake waiters, permanently stranding
them until capture STREAMOFF; only src buffers from the failing output
queue should be returned.

[ ... ]

> +	if (fd->tr_info.srcdata_size <=3D AIE_DEBUG_RAW_DATA_SIZE)
> +		memcpy(srcrawdata, fd->tr_info.srcdata_buf, fd->tr_info.srcdata_size);
> +
> +	if (fd->tr_info.dstdata_size <=3D AIE_DEBUG_RAW_DATA_SIZE)
> +		memcpy(dstrawdata, fd->tr_info.dstdata_buf, fd->tr_info.dstdata_size);

[Severity: Low]
Because srcdata_buf and dstdata_buf are never set (always NULL with size
0), does aie_dumpinfo() invoke memcpy() with NULL source pointers?  In
addition, mtk_aie_debugfs_init() creates trigger_dump with mode 0444
making aie_dbg_trigger_write() unreachable, and aie_dbg_trigger_write()
stores simple_write_to_buffer()'s signed ssize_t return in an unsigned
size_t variable.

[ ... ]

> +	if (!mtk_aie_job_wait_finish(fd))
> +		dev_warn(fd->dev, "job still running on stream off\n");
> +
> +	/* The completion worker must be done before the buffers are freed. */
> +	if (fd->frame_done_wq)
> +		drain_workqueue(fd->frame_done_wq);
> +
> +	if (vq->type =3D=3D V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE) {
> +		fd->fd_stream_count--;
> +		if (fd->fd_stream_count > 0)
> +			dev_dbg(fd->dev, "stop: fd_stream_count =3D %d\n",
> +				fd->fd_stream_count);
> +		else
> +			mtk_aie_hw_disconnect(fd);
> +	}

[Severity: Medium]
Can an in-flight IRQ or running job_timeout_work dereference freed
dma_para, base_para, or capture buffers after mtk_aie_vb2_stop_streaming()
calls aie_uninit()?

mtk_aie_vb2_stop_streaming() drains frame_done_wq without calling
synchronize_irq(fd->irq) or cancel_delayed_work_sync(&fd->job_timeout_work):

CPU0 (IRQ)                   CPU1 (timeout)               CPU2 (close)
mtk_aie_irq()
  readl(AIE_INT_REG) !=3D 0
  aie_irqhandle(fd)
                             mtk_aie_job_timeout_work()
                               mtk_aie_hw_job_finish()
                                                          stop_streaming()
                                                            drain_workqueue=
()
                                                            aie_uninit()
                                                              kfree(dma_par=
a)
  queue_work(frame_done_wq)
mtk_aie_frame_done_worker()
  aie_get_fd_result()  <-- use-after-free / NULL deref

Because mtk_aie_frame_done_worker() calls aie_get_fd_result() before
checking cancel_delayed_work() or num_composing, the late worker writes
into the freed capture buffer fd->result or dereferences NULL
fd->dma_para (or hits WARN_ONCE in __queue_work() if queued during
drain_workqueue()).  Similarly, on the trigger_dump path,
cancel_delayed_work() is non-synchronous, so an already-running
mtk_aie_job_timeout_work() can still dereference fd->base_para in
aie_dumpinfo() after aie_uninit().

[ ... ]

> +	dfmt->plane_fmt[0].bytesperline =3D ALIGN(dfmt->width, 16);
> +	dfmt->plane_fmt[1].bytesperline =3D ALIGN(dfmt->width, 16);
> +
> +	if (sfmt->num_planes =3D=3D 2) {
> +		dfmt->plane_fmt[0].sizeimage =3D
> +			dfmt->height * dfmt->plane_fmt[0].bytesperline;
> +		if (sfmt->pixelformat =3D=3D V4L2_PIX_FMT_NV12M)
> +			dfmt->plane_fmt[1].sizeimage =3D
> +				dfmt->height * dfmt->plane_fmt[1].bytesperline /
> +				2;
> +		else
> +			dfmt->plane_fmt[1].sizeimage =3D
> +				dfmt->height * dfmt->plane_fmt[1].bytesperline;
> +	} else {
> +		if (sfmt->pixelformat =3D=3D V4L2_PIX_FMT_NV12)
> +			dfmt->plane_fmt[0].sizeimage =3D
> +				dfmt->height * dfmt->plane_fmt[0].bytesperline *
> +				3 / 2;
> +		else
> +			dfmt->plane_fmt[0].sizeimage =3D
> +				dfmt->height * dfmt->plane_fmt[0].bytesperline;
> +	}

[Severity: High]
Does mtk_aie_fill_pixfmt_mp() allocate half-sized buffers for packed
16-bpp YUV 4:2:2 formats?

V4L2_PIX_FMT_YUYV, YVYU, UYVY, and VYUY need 2 bytes per pixel, yet
bytesperline is set to ALIGN(dfmt->width, 16) and sizeimage to
height * bytesperline.  aie_config_y2r() then programs
in0_xsize =3D 2 * sr_crp_w - 1 with in0_stride =3D bytesperline, causing
overlapping row reads and out-of-bounds DMA reads past the VB2 buffer on
every frame.

In addition, odd heights (such as the default 2047) truncate NV12/NV12M
chroma sizeimage when divided by 2, and plane_fmt[1].bytesperline is
written even for single-plane formats.

[ ... ]

> +	dst_vq->type =3D V4L2_BUF_TYPE_META_CAPTURE;
> +	dst_vq->io_modes =3D VB2_MMAP | VB2_DMABUF;
> +	dst_vq->drv_priv =3D ctx;
> +	dst_vq->ops =3D &mtk_aie_vb2_ops;
> +	dst_vq->mem_ops =3D &vb2_dma_contig_memops;

[Severity: Medium]
Should the CPU-only metadata capture queue use vb2_vmalloc_memops instead
of vb2_dma_contig_memops?

AIE hardware never DMAs to dst_buf; the CPU fills it via
vb2_plane_vaddr().  Using vb2_dma_contig_memops forces order-5 (128 KiB)
physically contiguous allocations per buffer and non-cacheable
MT_NORMAL_NC mappings on arm64, turning the 104,456-byte memset() in
mtk_aie_prepare_job() (and the redundant second memset() in
aie_get_fd_result() when fd_total_num =3D=3D 0) into uncached writes under
fd->fd_lock.

[ ... ]

> +	cfg->src_img_fmt =3D param.src_img_fmt ? param.src_img_fmt : hw_fmt;
> +	cfg->src_img_width =3D param.src_img_width ? param.src_img_width :
> +						   sfmt->width;
> +	cfg->src_img_height =3D param.src_img_height ? param.src_img_height :
> +						     sfmt->height;
> +	cfg->src_img_stride =3D param.src_img_stride ? param.src_img_stride :
> +						     sfmt->plane_fmt[0].bytesperline;

[Severity: High]
Can userspace trigger out-of-bounds hardware DMA reads by overriding
format, dimensions, and stride through V4L2_CID_MTK_AIE_PARAM?

Non-zero param.src_img_fmt, src_img_width, src_img_height, and
src_img_stride override ctx->src_fmt without being validated against
sfmt->num_planes or vb2_plane_size(&src_buf->vb2_buf, ...).  A user who
negotiates a 16x16 single-plane GREY buffer (256 bytes, src_img_addr_uv =3D
0) can pass src_img_width =3D 2047, src_img_height =3D 2047, and
src_img_stride =3D 65535 (or a 2-plane format enabling ra_1_en with base
address 0), or wrap 32-bit y1_stride + x1 in aie_config_y2r() to read
arbitrary 32-bit physical addresses since aie@15310000 has no IOMMU.

[ ... ]

> +	if (!(fd->fd_state & (STATE_INIT | STATE_OPEN))) {
> +		dev_err(fd->dev, "%s fd state fail: %d\n", __func__,
> +			fd->fd_state);
> +		goto err_job_finish;
> +	}

[Severity: Medium]
Is this state check inverted, and does its early jump leak the media
request?

Because STATE_INIT is 0x1 and STATE_OPEN is 0x2,
!(fd->fd_state & (STATE_INIT | STATE_OPEN)) only fails when both bits are
0, allowing jobs to run when only one bit is set (such as after
mtk_vfd_release() clears STATE_OPEN).  When the jump to err_job_finish is
taken, it skips v4l2_ctrl_request_complete(), and vb2_buffer_done() only
unbinds the buffer object, leaving the media request permanently stuck in
MEDIA_REQUEST_STATE_QUEUED.

> +	src_vbuf =3D v4l2_m2m_next_src_buf(ctx->fh.m2m_ctx);
> +
> +	/* Apply the controls of the request this job belongs to */
> +	v4l2_ctrl_request_setup(src_vbuf->vb2_buf.req_obj.req, &ctx->hdl);
> +
> +	mutex_lock(&fd->fd_lock);
> +	ret =3D mtk_aie_prepare_job(ctx, src_vbuf, &fd->result);
> +	mutex_unlock(&fd->fd_lock);

[Severity: Medium]
Can a concurrent VIDIOC_S_EXT_CTRLS overwrite V4L2_CID_MTK_AIE_PARAM
between v4l2_ctrl_request_setup() and mtk_aie_prepare_job()?

v4l2_ctrl_request_setup() releases ctx->hdl.lock before returning, and
mtk_aie_device_run() does not hold fd->vfd_lock, so a concurrent
VIDIOC_S_EXT_CTRLS can clobber ctrl->p_cur before
mtk_aie_fill_user_param() reads it.

Also, fd->fd_state is updated under dev_lock in open/release, updated
under vfd_lock in aie_init()/aie_uninit(), and read locklessly here; and
fd->ctx is never cleared on mtk_vfd_open() failure or in
mtk_vfd_release() after kfree(ctx).

[ ... ]

> +	if (fd->reg_cfg.fd_mode =3D=3D FDMODE) {
> +		fd->reg_cfg.hw_result =3D readl(fd->fd_base + AIE_RESULT_0_REG);
> +		fd->reg_cfg.hw_result1 =3D readl(fd->fd_base + AIE_RESULT_1_REG);
> +	}
> +
> +	mutex_lock(&fd->fd_lock);
> +
> +	switch (fd->aie_cfg->sel_mode) {
> +	case FDMODE:
> +		aie_get_fd_result(fd, fd->aie_cfg, fd->result);
> +		break;
> +	default:
> +		dev_dbg(fd->dev, "Wrong sel_mode\n");
> +		break;
> +	}
> +
> +	mutex_unlock(&fd->fd_lock);
> +
> +#ifdef CONFIG_DEBUG_FS
> +	if (fd->tr_info.trigger_dump[0] !=3D '0') {
> +		cancel_delayed_work(&fd->job_timeout_work);
> +		aie_irqhandle(fd);
> +		aie_reset(fd);
> +		if (atomic_dec_if_positive(&fd->num_composing) < 0)
> +			return;
> +		/* Dump while the hardware is still powered. */
> +		aie_dumpinfo(fd);
> +		fd->tr_info.trigger_dump[0] =3D '0';
> +		mtk_aie_hw_job_finish(fd, VB2_BUF_STATE_ERROR);
> +		wake_up(&fd->flushing_waitq);
> +		return;
> +	}
> +#endif
> +	if (!cancel_delayed_work(&fd->job_timeout_work))
> +		return;
> +
> +	/*
> +	 * The timeout work may have won the race before the cancel above
> +	 * took effect; only the first of the two may finish the job.
> +	 */
> +	if (atomic_dec_if_positive(&fd->num_composing) < 0)
> +		return;
> +
> +	mtk_aie_hw_job_finish(fd, VB2_BUF_STATE_DONE);

[Severity: High]
Can mtk_aie_frame_done_worker() and mtk_aie_job_timeout_work() race to
finish Job N+1 mid-DMA or write to Job N's already-returned result
buffer?

Neither worker claims exclusive ownership of the current job before
touching MMIO registers, fd->result, or hardware reset, and neither
tracks a job generation token:

CPU0 (frame_done_wq)                 CPU1 (system_wq)
mtk_aie_frame_done_worker() [Job N]
  readl(AIE_RESULT_0/1_REG)
  aie_get_fd_result(fd->result)
                                     mtk_aie_job_timeout_work() [Job N]
                                       aie_reset(fd)
                                       atomic_dec_if_positive() -> 0
                                       mtk_aie_hw_job_finish()
                                       mtk_aie_device_run() [Job N+1]
                                         atomic_inc(&num_composing) -> 1
                                         schedule_delayed_work(timeout)
                                         aie_execute() [Job N+1 DMA]
  cancel_delayed_work() -> true
  atomic_dec_if_positive() -> 0
  mtk_aie_hw_job_finish(DONE)  <-- returns Job N+1 buffers mid-DMA

In the reverse order, a delayed Job N timeout worker resets hardware
mid-Job N+1.  On the trigger_dump branch, decrementing num_composing
before aie_dumpinfo() also allows mtk_aie_suspend() to gate clocks during
the MMIO register dump.

[ ... ]

> +	debugfs_create_file("dumpinfo", 0444, aie_debugfs_root, fd,
> +			    &aie_debug_dump_fops);
> +
> +	debugfs_create_file("trigger_dump", 0444, aie_debugfs_root, fd,
> +			    &aie_debug_trigger_fops);

[ ... ]

> +	fd->tr_info.dump_size =3D AIE_DUMP_BUFFER_SIZE;
> +	mutex_init(&fd->tr_info.lock);
> +	fd->tr_info.dump_buffer =3D kvmalloc(fd->tr_info.dump_size, GFP_KERNEL);
> +	if (!fd->tr_info.dump_buffer) {
> +		debugfs_remove_recursive(aie_debugfs_root);
> +		aie_debugfs_root =3D NULL;
> +		return -ENOMEM;
> +	}

[Severity: Medium]
Does mtk_aie_debugfs_init() expose dumpinfo before initializing
fd->tr_info.lock and dump_buffer?

A concurrent reader opening dumpinfo right after debugfs_create_file()
calls mutex_lock(&fd->tr_info.lock) on an uninitialized mutex.  The
kvmalloc() failure path also omits mutex_destroy(&fd->tr_info.lock).

[ ... ]

> +	status =3D readl(fd->fd_base + AIE_INT_REG);
> +	if (!status)
> +		return IRQ_NONE;
> +
> +	aie_irqhandle(fd);
> +
> +	queue_work(fd->frame_done_wq, &fd->req_work.work);

[Severity: High]
Can mtk_aie_irq() read AIE_INT_REG while the IPE power domain and clocks
are off?

mtk_aie_probe() registers this handler with IRQF_SHARED while
MT8188_POWER_DOMAIN_IPE (MTK_SCPD_KEEP_DEFAULT_OFF) and all four AIE
clocks are off, and clocks are also off whenever the device is
runtime-suspended.  Under CONFIG_DEBUG_SHIRQ or when a shared interrupt
fires while suspended, reading fd->fd_base + AIE_INT_REG in hardirq
context accesses an unclocked/unpowered register block, risking an ARM64
SError or bus hang.

[ ... ]

> +	ret =3D devm_request_irq(dev, irq, mtk_aie_irq, IRQF_SHARED,
> +			       dev_driver_string(dev), fd);

[ ... ]

> +err_pm_disable:
> +	pm_runtime_disable(&pdev->dev);
> +	goto err_resource_free;
> +err_resource_free:
> +	mtk_aie_resource_free(pdev);
> +	goto err_debugfs_free;

[Severity: Medium]
Does the probe error path destroy fd->frame_done_wq before devres frees
the shared IRQ?

If mtk_aie_dev_v4l2_init() fails, mtk_aie_resource_free() destroys and
NULLs fd->frame_done_wq while mtk_aie_irq() is still registered until
devres unwinds after mtk_aie_probe() returns.  A shared/spurious IRQ or
CONFIG_DEBUG_SHIRQ in that window invokes mtk_aie_irq() and dereferences
NULL fd->frame_done_wq in queue_work().

> +static void mtk_aie_remove(struct platform_device *pdev)
> +{
> +	struct mtk_aie_dev *fd =3D dev_get_drvdata(&pdev->dev);
> +
> +	disable_irq(fd->irq);
> +	cancel_delayed_work_sync(&fd->job_timeout_work);
> +	if (fd->frame_done_wq)
> +		drain_workqueue(fd->frame_done_wq);
> +	mtk_aie_video_device_unregister(fd);

[Severity: High]
Does mtk_aie_remove() cause use-after-free on open file descriptors and
break shared IRQ and async teardown ordering?

fd is allocated with devm_kzalloc() and sets
vfd->release =3D video_device_release_empty, yet mtk_aie_remove()
immediately tears down fd->mdev, fd->m2m_dev, mutexes, and
fd->frame_done_wq.  Because video_unregister_device() does not wait for
open handles, a later close() runs v4l2_release() on freed
mdev->req_queue_mutex, freed fd->dev_lock, freed fd->m2m_dev, and freed
fd->vfd.

In addition, calling disable_irq() without matching enable_irq() on an
IRQF_SHARED line disables the IRQ for sharing devices, canceling work
before video_unregister_device() lets open fds schedule new
job_timeout_work after cancellation, and canceling job_timeout_work
before draining frame_done_wq causes a queued completion worker to return
early and leak runtime PM usage_count.  Freeing the IRQ via devm also
leaves mtk_aie_irq() registered after frame_done_wq is destroyed under
CONFIG_DEBUG_SHIRQ.

> +	pm_runtime_disable(&pdev->dev);

[Severity: Medium]
Does this leak runtime PM usage_count and clock prepare/enable refcounts
on remove and probe error?

Neither err_pm_disable in mtk_aie_probe() nor mtk_aie_remove() calls
pm_runtime_dont_use_autosuspend(), which leaks dev->power.usage_count if
userspace configured a negative autosuspend delay.  In mtk_aie_remove(),
calling pm_runtime_disable() during the 100 ms autosuspend window cancels
autosuspend without running mtk_aie_runtime_suspend(), leaking all four
bulk clock refcounts unless !pm_runtime_status_suspended() is handled
explicitly.

[ ... ]

> +	if (pm_runtime_suspended(dev))
> +		return 0;
> +
> +	num =3D atomic_read(&fd->num_composing);
> +	dev_info(dev, "%s: suspend aie job start, num(%d)\n", __func__, num);
> +
> +	ret =3D wait_event_timeout(fd->flushing_waitq,
> +				 !(num =3D atomic_read(&fd->num_composing)),
> +				 msecs_to_jiffies(MTK_FD_HW_TIMEOUT_IN_MSEC)
> +		);

[ ... ]

> +	ret =3D pm_runtime_force_suspend(dev);

[Severity: High]
Can mtk_aie_suspend() gate clocks mid-DMA or unbalance pm_runtime_enable()
on resume?

mtk_aie_suspend() never pauses M2M scheduling with v4l2_m2m_suspend(),
and v4l2_m2m_job_finish() schedules the next job on the non-freezable
system_wq after num_composing has already dropped to 0:

CPU0 (frame_done_wq / job_work)      CPU1 (suspend)
mtk_aie_frame_done_worker()
  atomic_dec_if_positive() -> 0
                                     mtk_aie_suspend()
                                       wait_event_timeout() returns
  mtk_aie_hw_job_finish()
    v4l2_m2m_job_finish()
mtk_aie_device_run() [Frame 2]
  pm_runtime_get_sync()
  aie_execute() [DMA active]
                                       pm_runtime_force_suspend()
                                         clk_bulk_disable_unprepare()
                                           <-- clocks gated mid-DMA

Similarly, if mtk_aie_suspend() returns early on lockless
pm_runtime_suspended(dev) and job_work then activates the device,
mtk_aie_resume() calls pm_runtime_force_resume() without a matching
pm_runtime_force_suspend(), unbalancing pm_runtime_enable().  Also,
mtk_aie_device_run() decrements num_composing on mtk_aie_hw_job_exec()
failure without calling wake_up(&fd->flushing_waitq), stalling suspend
for 2000 ms.

> diff --git a/include/uapi/linux/mtk_aie_v4l2_controls.h b/include/uapi/li=
nux/mtk_aie_v4l2_controls.h
> new file mode 100644
> index 0000000000000..5d8e7e4b4ecd0
> --- /dev/null
> +++ b/include/uapi/linux/mtk_aie_v4l2_controls.h

[ ... ]

> + * @pyramid_width:	Upper bound for the width of the first (largest) pyra=
mid
> + * 			level, in pixels. Internal buffers are sized from this
> + * 			value, so it trades memory for the largest usable
> + * 			pyramid. Must be in the range 1 to 4096.
> + * @pyramid_height:	Upper bound for the height of the first pyramid leve=
l,
> + * 			in pixels. Must be in the range 1 to 4096.

[Severity: Medium]
Is this UAPI header ready to be frozen as permanent ABI?

The kernel-doc states pyramid and output-queue limits of 4096x4096,
contradicting MTK_FD_OUTPUT_MAX_WIDTH/HEIGHT (2047U) enforced by the
driver.  The header also retains ten unresolved TODO(owner) markers for
core semantics (rotation direction, threshold range, coordinate units,
format mapping), exposes unexported private enum aie_format codes in
v4l2_mtk_aie_param.src_img_fmt alongside fields that override
VIDIOC_S_FMT geometry, and tunnels heterogeneous C structs with signed
fields over untyped 1D V4L2_CTRL_TYPE_U32 arrays without control ops.

> diff --git a/include/uapi/linux/videodev2.h b/include/uapi/linux/videodev=
2.h
> index 5373dba640fae..2bb93e890a3a8 100644
> --- a/include/uapi/linux/videodev2.h
> +++ b/include/uapi/linux/videodev2.h
> @@ -907,6 +907,9 @@ struct v4l2_pix_format {
>  #define V4L2_META_FMT_GENERIC_CSI2_24	v4l2_fourcc('M', 'C', '1', 'O') /*=
 24-bit CSI-2 packed 8-bit metadata */
>  #endif
> =20
> +/* MediaTek face detection result, a plain metadata buffer for userspace=
. */
> +#define V4L2_META_FMT_MTFD_RESULT	v4l2_fourcc('M', 'T', 'f', 'd') /* MTK=
 face detection */

[Severity: Low]
Should V4L2_META_FMT_MTFD_RESULT be registered in v4l_fill_fmtdesc() in
drivers/media/v4l2-core/v4l2-ioctl.c instead of populating f->description
manually in mtk_aie_enum_fmt_meta_cap()?  The early return on non-empty
fmt->description[0] in v4l_fill_fmtdesc() is for staging drivers and
bypasses core V4L2_BUF_TYPE_META_CAPTURE flag handling, and leaving the
fourcc unregistered would trigger WARN() if enumerated without a manual
description.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216103924.1202=
381-1-justin.yeh@mediatek.com?part=3D2
