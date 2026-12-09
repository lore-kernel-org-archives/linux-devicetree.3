Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823348;
	b=5DCmHaz7WZnoK7EQ9XCaJ/N/HSGjhYlIH0qXDr9kmXBg8RD6LlRrFqajMrW/BtUDKrf1
	 IxsSbyWxlbHKebtUMWmDQH6dg5jMrIPxmX3a+hlM382kqqMyMiI9/LkVP5uxO+OXqQsej
	 nRrZnfggbT6KMzi25MykUzLI0+bid7iNkfGJsc2SY01gu1/M6f9w5BFKmxsmxCqkJ1n5Y
	 yGm3umowO+COsAA5HJU9b9ind1zuurrkxdRasdWMuDo3cmaf51vQYsbcbG4h90RuP3I29
	 hrUCPQjbDmyy/UlLV8VqQFAwOKzHGkKeIGfXwvG1V7uV92+mgRG3uqWtTTHUEx6eOPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823348;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xMuD6s2fT3Cd1VvL3ap2KVOu1nE8z/alExd9DpPQKX0=;
	b=tTpH12CHERU3jOf/mEhroFpQdUDPXriv5tMWHCEnlW0gHFYqFzYXfqpvK8mlZ9UoAgqI
	 up3LxD7v5gpYczlAYNkqR/axiNTiuP09cnIYH8FRRc8zNZgXQUMJBBas5ZnIBlSjj34Zt
	 TFSf7ERSFdtl+cOflrUEnoWih1PHKdQGpOcDHcK3cvbQqnXGPzOBU/Frw625twXJEstCj
	 zPR0WELa54nHvnKjxaMBgOQW/etukhqMQH5S6CMir3wkYeBH9GHGakPEulqXw0vratIiK
	 vG15SyGQreb0fEpjpmZas8AsrmCujUwumnu9iKUcrVnZ7rfJ67Z0SqPJS09a8E9SsGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcUo5mOY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2981606A682
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 13:35:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcUo5mOY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EA471F00A06;
	Wed,  9 Dec 2026 13:35:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796823348;
	bh=xMuD6s2fT3Cd1VvL3ap2KVOu1nE8z/alExd9DpPQKX0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PcUo5mOYHYFm3mn4WWt6HwWstAog6bV82UHCDCLgQwvzwJLxd2iZAX1smDH0C4jJd
	 9aitWWYTLMVUPKwtpxOK7nZz0J10UJs0r8lCSGO7gYdxrny3oz1+A2w7YlLpYvVttq
	 p+z+HCXXiwK37sa5bABfUkXYQxZpsbleE4gE7IwGXbBOUJW1mVW47henHIVo+ADybe
	 tkeb68oHZrspdNGgXpimOwuJbQOu9Eq8Rjc3Lr/MM6IL2rcpcjbCcsJuf8NIarbha1
	 Xi4+N+7yoTqnsHTp3gysLoLDfPAPripIWczzmBtTVWam3WYp1v7OstPMOjqSk2okJ4
	 ktMscvB59/p9g==
Message-ID: <sashiko-outbox-258813@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/5] media: platform: mediatek: Add MT8188 AIE face
 detection driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Justin Yeh" <justin.yeh@mediatek.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261209130227.1089985-3-justin.yeh@mediatek.com>
References: <20261209130227.1089985-1-justin.yeh@mediatek.com>
 <20261209130227.1089985-3-justin.yeh@mediatek.com>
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
Date: Wed, 09 Dec 2026 13:35:47 +0000

Thank you for your contribution! Sashiko AI review found 45 potential
issues to consider:
- [Critical] media: mtk-aie: 34-bit DMA truncation, hardcoded 0x02 MSBs,
  missing iommus
- [Critical] media: mtk-aie: unvalidated number_of_pyramid when
  pyramid_base_width is 0
- [Critical] media: mtk-aie: hardware DMA buffer overflow on
  rs_output_hw and fd_dma_hw
- [Critical] media: mtk-aie: start_streaming() error leads to UAF,
  double-free, and crash
- [Critical] media: mtk-aie: broken start_streaming() unwind and
  STATE_INIT check cause UAF
- [Critical] media: mtk-aie: s_fmt_out_mp() allows format change after
  REQBUFS, NULL deref
- [High] media: mtk-aie: 11-bit and 16-bit field truncation for valid
  image sizes
- [High] media: mtk-aie: OOB RDMA sizes on padding and height-1
  underflow in y2r
- [High] media: mtk-aie: u16 y1_stride overflow and odd-row UV offset
  bug in y2r
- [High] media: mtk-aie: stale st_info/dma_para when pyramid_base_width
  resets to 0
- [High] media: mtk-aie: divide-by-zero and underflow on small or
  overflowing pyramids
- [High] media: mtk-aie: unbounded max_img_width causes crop_width wrap
  and div-by-zero
- [High] media: mtk-aie: double free of fd->dma_para in aie_init() error
  path
- [High] media: mtk-aie: leaked fd_stream_count and buffers on
  start_streaming failure
- [High] media: mtk-aie: half-size buffers for packed 16-bpp YUV 4:2:2
  formats
- [High] media: mtk-aie: unvalidated user param overrides allow OOB DMA
  reads
- [High] media: mtk-aie: IRQF_SHARED registered before ioremap and
  workqueue init
- [High] media: mtk-aie: missing media_device_unregister() on driver
  removal
- [High] media: mtk-aie: broken teardown order and UAF in
  mtk_aie_remove()
- [High] media: mtk-aie: stop_streaming() timeout frees active DMA
  buffers
- [High] media: mtk-aie: race between frame_done_worker() and
  job_timeout_work()
- [High] media: mtk-aie: frame_done_worker() races with timeout work
  causing UAF
- [High] media: mtk-aie: mtk_vfd_fop_poll() blocks up to 1s inside
  f_op->poll()
- [High] media: mtk-aie: WQ_FREEZABLE frame_done_wq deadlocks
  mtk_aie_suspend()
- [High] media: uapi: V4L2_META_FMT_MTFD_RESULT defined inside #ifdef
  __KERNEL__
- [High] media: mtk-aie: missing workqueue drain in
  mtk_aie_vb2_stop_streaming()
- [Medium] media: mtk-aie: missing HAS_DMA, PM, FW_LOADER, and arch
  Kconfig depends
- [Medium] media: mtk-aie: host-endian bitfields and unswapped DMA reads
- [Medium] media: mtk-aie: 11-bit config bitfields truncate dimensions
  >=3D 2048
- [Medium] media: mtk-aie: 171 synchronous request_firmware() calls on
  every STREAMON
- [Medium] media: mtk-aie: debugfs leak on probe error and UAF on remove
- [Medium] media: mtk-aie: clock prepare/enable leak on remove during
  async pm_runtime_put
- [Medium] media: mtk-aie: missing CREATE_BUFS validation and
  vb2_is_busy() check
- [Medium] media: mtk-aie: wrong buffer completion and complete_all()
  order in job finish
- [Medium] media: mtk-aie: queue_setup() skips CREATE_BUFS check and
  buf_prepare() bug
- [Medium] media: mtk-aie: debugfs UAF, probe leak, order-8 kmalloc, and
  global state
- [Medium] media: mtk-aie: unlocked ctrl->p_cur read in
  mtk_aie_fill_user_param()
- [Medium] media: mtk-aie: aie_dumpinfo() reads MMIO after
  pm_runtime_put()
- [Medium] media: mtk-aie: per-frame uncached memset of oversized
  rs_output_hw
- [Medium] media: mtk-aie: missing PM autosuspend thrashes clocks and
  power per job
- [Medium] media: mtk-aie: flawed V4L2 UAPI control ABI and unregistered
  CID base
- [Medium] media: mtk-aie: unguarded plane 1 payload set in
  mtk_aie_vb2_buf_prepare()
- [Low] media: mtk-aie: aie_imem_alloc() rejects valid dma_handle =3D=3D 0
  and leaks va
- [Low] media: mtk-aie: aie_imem_alloc() rejects dma_handle =3D=3D 0 and
  leaks buffer
- [Low] media: mtk-aie: dead code in unused aie_cmb_stride() and
  set_cmbst_cfg()
--

commit 7c4f6ad064f7652d3e220e77b09ae3293f014756
Author: Justin Yeh <justin.yeh@mediatek.com>

media: platform: mediatek: Add MT8188 AIE face detection driver

This commit adds the MediaTek MT8188 AI Engine (AIE) V4L2 memory-to-memory
driver with initial support for face detection, along with its device tree
node, UAPI control header, and metadata format definition.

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
> +			reg =3D <0 0x15310000 0 0x1000>;
> +			interrupts =3D <GIC_SPI 787 IRQ_TYPE_LEVEL_HIGH 0>;
> +			clocks =3D <&imgsys CLK_IMGSYS_MAIN_IPE>,
> +				 <&ipesys CLK_IPE_FDVT>,
> +				 <&ipesys CLK_IPE_SMI_LARB12>,
> +				 <&ipesys CLK_IPESYS_TOP>;
> +			clock-names =3D "img-ipe", "ipe-fdvt",
> +				      "ipe-smi-larb12", "ipe-top";
> +			power-domains =3D <&spm MT8188_POWER_DOMAIN_IPE>;
> +		};

[Severity: Critical]
Does omitting the iommus property while hardcoding all DMA base-address MSBs
to 0x02 corrupt physical memory on every face detection job?

mtk_aie_probe() sets a 34-bit DMA mask, but struct aie_enq_info, struct
aie_reg_cfg, and struct aie_para truncate 64-bit dma_addr_t values to u32.
For hw_version =3D=3D 31, aie_config_y2r(), aie_config_rs(), aie_config_net=
work(),
and aie_execute_face_attr() hardcode every upper-address field and MSB
register to 0x2 instead of computing upper_32_bits() of each DMA address.

Because aie@15310000 has no iommus property, DMA uses direct physical DRAM
starting at 0x40000000 (MSB 0x0), so every hardware read and write targets
0x2_xxxx_xxxx instead of the allocated buffer, overwriting unrelated physic=
al
RAM or causing bus faults and timeouts.  Without an IOMMU, dma_alloc_cohere=
nt()
also requires large physically contiguous allocations.

[ ... ]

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

Selecting VIDEOBUF2_DMA_CONTIG and calling dma_alloc_coherent() fails to
build when HAS_DMA=3Dn (such as ARCH=3Dum).  In addition, clocks are only e=
nabled
in mtk_aie_runtime_resume() (leaving hardware unclocked when CONFIG_PM=3Dn),
and aie_load_fw() unconditionally requires request_firmware().

[ ... ]

> diff --git a/drivers/media/platform/mediatek/aie/mtk_aie.h b/drivers/medi=
a/platform/mediatek/aie/mtk_aie.h
> new file mode 100644
> index 0000000000000..5b0a4aad1c534
> --- /dev/null
> +++ b/drivers/media/platform/mediatek/aie/mtk_aie.h
> @@ -0,0 +1,786 @@

[ ... ]

> +struct aie_fd_config {
> +	/* word 0 */
> +	u32 reserved_00;
> +	/* word 1 */
> +	u32:12;
> +	u32 input_rotate:2;
> +	u32:18;

[Severity: Medium]
Can host-endian C bitfields in struct aie_fd_config, struct
aie_yuv2rgb_config, and struct aie_rs_config break on big-endian kernels?

These structures map directly onto little-endian hardware DMA descriptor
tables, and aie_get_fd_result() similarly reads little-endian DMA output
words through unsigned int * without le32_to_cpu().  Using __le32 words with
explicit bitmasks and FIELD_PREP/le32_replace_bits() would avoid endianness
breakage.

[ ... ]

> +struct aie_yuv2rgb_config {
> +	/* word 0: source/destination pixel format */
> +	u32 src_format:3;
> +	u32:3;
> +	u32 dst_format:3;
> +	u32:23;
> +	/* word 1: input image size */
> +	u32 input_img_ht:11;
> +	u32:5;
> +	u32 input_img_wd:11;
> +	u32:5;
> +	/* word 2: output image size */
> +	u32 output_img_ht:11;
> +	u32:5;
> +	u32 output_img_wd:11;
> +	u32:5;

[Severity: High]
Do these 11-bit dimension fields silently truncate valid image and pyramid
sizes of 2048 pixels and above?

MTK_FD_OUTPUT_MAX_WIDTH and MTK_FD_OUTPUT_MAX_HEIGHT are 4096U (and
init_ctx_fmt() defaults to 4096x4096), yet 11-bit fields wrap modulo 2048
(turning 2048 and 4096 into 0) in both aie_config_y2r() and aie_config_rs().
In addition, aie_config_network() overflows u16 fd_xsize[3] and 16-bit stri=
de
fields for RPN0 when pyramid_width > 3264, and large scale ratios overflow
14-bit fdrz_x_mag/fdrz_y_mag and 15-bit image_coord_scale.

[ ... ]

> +struct aie_rs_config {

[ ... ]

> +	/* word 7 */
> +	u32 input_img_ht:11;
> +	u32:5;
> +	u32 input_img_wd:11;
> +	u32:5;
> +	/* word 8 */
> +	u32 output_img_ht:11;
> +	u32:5;
> +	u32 output_img_wd:11;
> +	u32:5;

[Severity: Medium]
Can struct aie_rs_config silently truncate pyramid dimensions >=3D 2048 mod=
ulo
2048?

aie_init() and aie_check_cfg() allow pyramid dimensions up to 4096x4096, so
either these bitfields are narrower than the hardware register width or the
driver needs to reject dimensions above 2047.

[ ... ]

> diff --git a/drivers/media/platform/mediatek/aie/mtk_aie_drv.c b/drivers/=
media/platform/mediatek/aie/mtk_aie_drv.c
> new file mode 100644
> index 0000000000000..a836e6645db2b
> --- /dev/null
> +++ b/drivers/media/platform/mediatek/aie/mtk_aie_drv.c
> @@ -0,0 +1,2465 @@

[ ... ]

> +static u32 aie_cmb_stride(u16 low, u16 high)
> +{
> +	return ((u32)high << 16) | (low & 0x000F);
> +}
> +
> +static inline u16 dif_x(const struct aie_enq_info *aie_cfg)
> +{
> +	return (u16)(aie_cfg->src_roi.x2 - aie_cfg->src_roi.x1);
> +}
> +
> +static inline u16 dif_y(const struct aie_enq_info *aie_cfg)
> +{
> +	return (u16)(aie_cfg->src_roi.y2 - aie_cfg->src_roi.y1);
> +}
> +
> +static inline void set_cmb_cfg(u32 *tbl, u16 index, u16 stride)
> +{
> +	if (tbl)
> +		tbl[index] =3D aie_cmb_u16(tbl[index], stride);
> +}
> +
> +static inline void set_cmbst_cfg(u32 *tbl, u16 index, u16 stride)
> +{
> +	if (tbl)
> +		tbl[index] =3D aie_cmb_stride(tbl[index], stride);
> +}

[Severity: Low]
Are aie_cmb_stride() and set_cmbst_cfg() dead code?

set_cmbst_cfg() has no callers in this patch or in the follow-up attribute
and landmark patches, and its static inline definition hides
aie_cmb_stride() from -Wunused-function.  (aie_cmb_u16() and set_cmb_cfg()
are also unused here, though they are used later in commit "media: platform:
mediatek: Add MT8188 AIE face attribute support".)

[ ... ]

> +	va =3D dma_alloc_coherent(dev, size, &dma_handle, GFP_KERNEL);
> +	if (!va || dma_handle =3D=3D 0)
> +		return -ENOMEM;

[Severity: Low]
Does aie_imem_alloc() reject a valid dma_handle =3D=3D 0 and leak va?

dma_alloc_coherent() signals failure solely by returning NULL; if it ever
returns a non-NULL va with dma_handle =3D=3D 0, this returns -ENOMEM without
calling dma_free_coherent() and leaves fd->fd_mem_size incremented.

[Severity: Low]
Should this check only test !va?

Treating dma_handle =3D=3D 0 as an error sentinel violates the DMA API cont=
ract
and permanently leaks the coherent allocation when va is non-NULL.

[ ... ]

> +	/* HW Output Buffer Size */
> +	fd->rs_pym_out_size[0] =3D fd->base_para->max_pyramid_width *
> +				 fd->base_para->max_pyramid_height;
> +	fd->rs_pym_out_size[1] =3D fd->rs_pym_out_size[0] / 2;
> +	fd->rs_pym_out_size[2] =3D fd->rs_pym_out_size[0] / 4;

[Severity: Critical]
Can non-8-byte-aligned pyramid widths and unchecked pyramid heights cause
hardware WDMA buffer overflows on rs_output_hw and fd_dma_hw?

aie_update_buf_params() computes rs_pym_out_size[] without rounding widths =
up
to 8 bytes, while aie_config_y2r() sets out0/1/2_stride to
round_up(pym0_out_w, 8) and aie_config_rs() sets level-2 output stride to
round_up(pym_out_w[2], 8).  With max_pyramid_width =3D 4 and
max_pyramid_height =3D 4096, the final plane at the end of rs_output_hw is
allocated 4096 bytes, yet RS writes 1024 rows at stride 8 (8185 bytes),
overflowing past the end of rs_output_hw.

In addition, aie_check_cfg() never bounds pym_h against
fd->base_para->max_pyramid_height, so a narrow tall crop (such as 128x128
init with pym_w =3D 4, pym_h =3D 4096) causes aie_config_network() to progr=
am FD
WDMA heights larger than the per-layer slices allocated in fd_dma_hw.
aie_config_rs() also uses unaligned input and level-1 output strides that
disagree with Y2R output and FD input strides.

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
> +				if (ret)
> +					return ret;
> +			}
> +		}
> +	}

[Severity: Medium]
Does calling request_firmware() 171 times synchronously on every
VIDIOC_STREAMON cause severe stream-start latency under fd->vfd_lock?

aie_uninit() frees fd_kernel_hw on every VIDIOC_STREAMOFF, forcing all 3
config binaries and 168 kernel binaries to be reloaded from disk on every
stream restart while holding vfd_lock.  The firmware paths (aie_mp_fw31/...)
also lack a vendor/SoC prefix (such as mediatek/mt8188/) and MODULE_FIRMWAR=
E()
declarations.

[ ... ]

> +static void aie_reset_output_buf(struct mtk_aie_dev *fd,
> +				 struct aie_enq_info *aie_cfg)
> +{
> +	if (aie_cfg->sel_mode =3D=3D FDMODE) {
> +		memset(fd->rs_output_hw.va, 0, fd->rs_output_hw.size);
> +		memset(fd->dma_para->fd_out_hw_va[RPN0_LOOP_NUM][0], 0,
> +		       RESULT_SIZE);
> +		memset(fd->dma_para->fd_out_hw_va[RPN1_LOOP_NUM][0], 0,
> +		       RESULT_SIZE);
> +		memset(fd->dma_para->fd_out_hw_va[RPN2_LOOP_NUM][0], 0,
> +		       RESULT_SIZE);
> +	}
> +}

[Severity: Medium]
Does zeroing the entire non-cacheable rs_output_hw buffer on every frame
under fd->fd_lock waste significant CPU time and DRAM bandwidth?

Because aie@15310000 is not dma-coherent, rs_output_hw is mapped
non-cacheable on arm64 and is never read by the CPU; at 4096x4096 this writ=
es
up to 84 MiB per frame.  In addition, aie_update_buf_params() sizes the
2D-halved pyramid levels 1 and 2 as /2 and /4 of level 0 instead of /4 and
/16 (with 8-byte stride alignment), inflating rs_output_hw by about 33%.

[ ... ]

> +	u16 y1_stride =3D 0;
> +	bool co2 =3D false;
> +
> +	if (!aie_cfg->en_roi) {
> +		img_off =3D 0;
> +		img_off_uv =3D 0;
> +	} else {
> +		switch (aie_cfg->src_img_fmt) {
> +		case FMT_MONO:
> +		case FMT_YUV_2P:
> +		case FMT_YVU_2P:
> +			y1_stride =3D aie_cfg->src_img_stride * aie_cfg->src_roi.y1;
> +			img_off =3D y1_stride + aie_cfg->src_roi.x1;
> +			img_off_uv =3D img_off;
> +			break;
> +		case FMT_YUV420_2P:
> +		case FMT_YUV420_1P:
> +			y1_stride =3D aie_cfg->src_img_stride * aie_cfg->src_roi.y1;
> +			img_off =3D y1_stride + aie_cfg->src_roi.x1;
> +			img_off_uv =3D y1_stride / 2 + aie_cfg->src_roi.x1;
> +			break;

[Severity: High]
Does u16 y1_stride overflow on normal image strides and ROI coordinates?

At a 640-byte stride, any src_roi.y1 >=3D 103 makes src_img_stride * src_ro=
i.y1
exceed 65535, wrapping y1_stride and reading the wrong rows from the source
buffer.  For FMT_YUV420_2P and FMT_YUV420_1P, y1_stride / 2 also shifts the
UV pointer by half a scanline whenever src_roi.y1 is odd instead of using
(src_roi.y1 / 2) * src_img_stride.

[ ... ]

> +	} else {
> +		cfg->in0_xsize =3D sr_crp_w - 1;
> +		cfg->in0_ysize =3D sr_crp_h - 1;
> +		cfg->in1_xsize =3D sr_crp_w - 1;
> +		cfg->in1_ysize =3D co2 ? sr_crp_h / 2 - 1 : sr_crp_h - 1;
> +	}

[Severity: High]
Can this else branch program out-of-bounds Y2R RDMA reads when padding is
enabled without ROI, or underflow cfg->in1_ysize to 0xFFFF?

When en_roi =3D=3D 0 and en_padding !=3D 0, aie_update_cfg() adds src_paddi=
ng to
crop_width and crop_height, so using sr_crp_w and sr_crp_h here tells RDMA =
to
read up to 1022 extra pixels/rows past the unpadded source buffer.  Also, if
userspace sets src_img_height =3D 1 with FMT_YUV420_1P/2P (co2 =3D=3D true),
sr_crp_h / 2 - 1 underflows the 16-bit unsigned field cfg->in1_ysize to
0xFFFF.

[ ... ]

> +	aie_update_buf_params(fd,
> +			      user_init->max_img_width ?: MTK_FD_OUTPUT_MAX_WIDTH,
> +			      user_init->max_img_height ?: MTK_FD_OUTPUT_MAX_HEIGHT);

[Severity: High]
Can an unbounded user_init->max_img_width cause a divide-by-zero in
aie_config_y2r(), aie_config_rs(), and aie_config_network()?

aie_init() does not bound user_init->max_img_width against
MTK_FD_OUTPUT_MAX_WIDTH.  If userspace sets max_img_width =3D 65535 and then
queues a request with src_img_width =3D 65535, en_padding =3D 1, and
src_padding.left =3D 1, aie_check_cfg() passes with u32 crop_w =3D 65536, b=
ut
aie_update_cfg() truncates crop_width to 0 when storing into u16
fd->base_para->crop_width, causing division by sr_crp_w =3D=3D 0.

[ ... ]

> +kmalloc_fail:
> +	kfree(fd->base_para);
> +	kfree(fd->dma_para);
> +
> +	dev_err(fd->dev, "Failed to init aie\n");
> +
> +	return ret;
> +}
> +
> +void aie_uninit(struct mtk_aie_dev *fd)
> +{
> +	fd->fd_state &=3D ~STATE_INIT;
> +
> +	aie_free_dram_buf(fd);
> +	aie_free_output_buf(fd);
> +	aie_free_fddma_buf(fd);
> +
> +	kfree(fd->base_para);
> +	kfree(fd->dma_para);
> +}

[Severity: High]
Does failing the fd->base_para allocation in aie_init() double free
fd->dma_para?

Neither aie_uninit() nor the kmalloc_fail path sets fd->base_para and
fd->dma_para to NULL after kfree().  On a subsequent VIDIOC_STREAMON, if
allocating fd->base_para fails, jumping to kmalloc_fail calls kfree() on the
stale already-freed fd->dma_para pointer.

[ ... ]

> +	if (pym_w < 2 || pym_h < 2)
> +		return -EINVAL;
> +	/*
> +	 * The whole pyramid level is written into the first RS buffer, so it
> +	 * has to fit there. A narrow but tall crop makes it much taller.
> +	 */
> +	if ((u32)pym_w * pym_h > fd->rs_pym_out_size[0])
> +		return -EINVAL;

[Severity: High]
Can small or overflowing pyramid dimensions trigger divide-by-zero and
unsigned underflow in aie_init_table(), aie_config_rs(), and
aie_config_y2r()?

Allowing pyramid dimensions of 1..3 makes pym_width / 4 equal 0 in
aie_init_table() (underflowing img_width - 1 to 0xFFFFFFFFU) and makes
pym_out_w[2] =3D=3D 0 in aie_config_rs(), dividing by zero in
512 * pym_out_w[i] / pym_out_w[i + 1].  In addition, (u32)pym_w * pym_h wra=
ps
in 32-bit arithmetic (e.g., pym_w =3D 1024, crop_w =3D 1, crop_h =3D 4096 g=
ives
product 0), and pym_h =3D 65537 passes the check then truncates to u16
pym0_out_h =3D 1 in aie_config_y2r(), dividing by pym0_out_h - 1 =3D=3D 0.

[ ... ]

> +	if (aie_cfg->pyramid_base_width =3D=3D 0) {
> +		fd->base_para->pyramid_width =3D fd->base_para->max_pyramid_width;
> +		fd->base_para->pyramid_height =3D
> +			fd->base_para->max_pyramid_height;
> +		fd->base_para->number_of_pyramid =3D 3;
> +	} else {

[Severity: High]
Does resetting pyramid_width to max_pyramid_width here leave fd->st_info and
fd->dma_para stale?

When a request with pyramid_base_width =3D=3D 0 follows a request that used=
 a
smaller non-zero pyramid_base_width, this branch restores
fd->base_para->pyramid_width without calling aie_update_table() or
aie_update_fddma_buf(), so aie_config_network() programs all 87 FD loops wi=
th
the previous smaller dimensions and buffer offsets.

[ ... ]

> +		fd->reg_cfg.fd_adr =3D (u32)fd->base_para->fd_fd_cfg_pa +
> +							 fd->variant->fd_cfg_size * 4 *
> +							 FD_LOOP_NUM / 3 *
> +							 (3 - aie_cfg->number_of_pyramid);

[Severity: Critical]
Does using unvalidated aie_cfg->number_of_pyramid when
pyramid_base_width =3D=3D 0 allow arbitrary DMA descriptor redirection and =
break
the default 3-pyramid mode?

When pyramid_base_width =3D=3D 0, aie_prepare() sets
fd->base_para->number_of_pyramid =3D 3 and skips validating
aie_cfg->number_of_pyramid, yet fd->base_para->number_of_pyramid is never
read anywhere.  Instead, aie_prepare(), aie_execute(), and
aie_get_fd_result() all use aie_cfg->number_of_pyramid: passing 0 aims fd_a=
dr
past fd_cfg_data and selects attribute mode in aie_execute_face_attr(), whi=
le
passing > 3 underflows (3 - aie_cfg->number_of_pyramid) in unsigned 32-bit
arithmetic so userspace can steer AIE_FD_CON_BASE_ADR_REG to forged
descriptors in an mmap-controlled buffer.

[ ... ]

> diff --git a/drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c b/drivers=
/media/platform/mediatek/aie/mtk_aie_v4l2.c
> new file mode 100644
> index 0000000000000..697f97a233e45
> --- /dev/null
> +++ b/drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c
> @@ -0,0 +1,1601 @@

[ ... ]

> +		if (src_vbuf)
> +			v4l2_m2m_buf_done(src_vbuf, vb_state);
> +		if (dst_vbuf)
> +			v4l2_m2m_buf_done(dst_vbuf, vb_state);
> +		if (src_vbuf && dst_vbuf)
> +			v4l2_m2m_job_finish(fd->m2m_dev, ctx->fh.m2m_ctx);
> +	}
> +	complete_all(&fd->fd_job_finished);
> +}

[Severity: Medium]
Does calling v4l2_m2m_buf_done(src_vbuf, ...) before dst_vbuf wake userspace
waiting on the media request before the capture buffer is ready?

Because src_vq->supports_requests is true, completing src_vbuf first (here
and in mtk_aie_device_run()'s err_job_finish path) signals the request fd
before dst_vbuf is marked done, causing spurious -EAGAIN on non-blocking
DQBUF.  In addition, guarding v4l2_m2m_job_finish() with if (src_vbuf &&
dst_vbuf) can leave m2m_dev->curr_ctx stuck forever, and calling
complete_all(&fd->fd_job_finished) after v4l2_m2m_job_finish() can
prematurely complete the next job after it calls reinit_completion().

[ ... ]

> +static int mtk_aie_hw_job_exec(struct mtk_aie_dev *fd)
> +{
> +	int ret;
> +
> +	ret =3D pm_runtime_get_sync(fd->dev);

[Severity: Medium]
Does calling pm_runtime_get_sync() and pm_runtime_put() per job without
runtime PM autosuspend thrash clocks and the IPE power domain on every fram=
e?

mtk_aie_probe() enables runtime PM without pm_runtime_set_autosuspend_delay=
()
or pm_runtime_use_autosuspend(), and mtk_aie_hw_job_finish() calls
pm_runtime_put() before v4l2_m2m_job_finish().  Because aie@15310000 is the
sole consumer of MT8188_POWER_DOMAIN_IPE, pm_wq can disable all four clocks
and power off the domain between back-to-back jobs; enabling autosuspend or
holding runtime PM across streaming would avoid this overhead.

[ ... ]

> +		if (pixfmt->num_planes =3D=3D 2 &&
> +		    vb2_plane_size(vb, 1) < pixfmt->plane_fmt[1].sizeimage) {
> +			dev_dbg(dev,
> +				"plane 1 %lu is too small than %x\n",
> +				vb2_plane_size(vb, 1),
> +				pixfmt->plane_fmt[1].sizeimage
> +			);
> +			ret =3D -EINVAL;
> +		} else {
> +			vb2_set_plane_payload(vb, 1, pixfmt->plane_fmt[1].sizeimage);
> +		}

[Severity: Medium]
Can the else branch call vb2_set_plane_payload(vb, 1, ...) for 1-plane
formats and trigger WARN_ON_ONCE in vb2_set_plane_payload()?

When pixfmt->num_planes =3D=3D 1, the if condition is false so the else bra=
nch
always runs with the untouched user-supplied plane_fmt[1].sizeimage (which
mtk_aie_fill_pixfmt_mp() never zeroes for 1-plane formats).  If a 2-plane
buffer was allocated via VIDIOC_CREATE_BUFS or before switching to a 1-plane
format via VIDIOC_S_FMT, vb2_set_plane_payload() hits
WARN_ON_ONCE(size > vb->planes[plane_no].length).

[ ... ]

> +	if (*num_planes =3D=3D 0) {
> +		if (vq->type =3D=3D V4L2_BUF_TYPE_META_CAPTURE) {
> +			sizes[0] =3D ctx->dst_fmt.buffersize;
> +			*num_planes =3D 1;
> +			return 0;
> +		}
> +
> +		*num_planes =3D ctx->src_fmt.num_planes;
> +		if (*num_planes > 2)
> +			return -EINVAL;
> +		for (plane =3D 0; plane < *num_planes; plane++)
> +			sizes[plane] =3D ctx->src_fmt.plane_fmt[plane].sizeimage;
> +
> +		return 0;
> +	}
> +
> +	return 0;

[Severity: Medium]
Does mtk_aie_vb2_queue_setup() skip validating *num_planes and sizes[] when
*num_planes !=3D 0 on VIDIOC_CREATE_BUFS?

When called via VIDIOC_CREATE_BUFS, this returns 0 without checking that
*num_planes matches the configured format or that each sizes[i] is large
enough.  mtk_aie_s_fmt_out_mp() also checks vb2_is_streaming() instead of
vb2_is_busy(), allowing format changes after buffers are allocated.

[Severity: Medium]
Does this VIDIOC_CREATE_BUFS gap combine with mtk_aie_vb2_buf_prepare() to
allow mismatched plane counts and undersized buffers on both queues?

Validating *num_planes and sizes[] in the *num_planes !=3D 0 branch and
guarding the entire plane-1 block in mtk_aie_vb2_buf_prepare() with
if (pixfmt->num_planes =3D=3D 2) would enforce the vb2 contract.

[ ... ]

> +	if (vq->type =3D=3D V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE) {
> +		fd->fd_stream_count++;
> +		if (fd->fd_stream_count =3D=3D 1)
> +			return mtk_aie_hw_connect(ctx->fd_dev);
> +	}

[Severity: High]
Does a failure in mtk_aie_hw_connect() leak fd->fd_stream_count and fail to
return queued buffers to vb2?

When start_streaming fails, vb2 does not call stop_streaming, so
fd->fd_stream_count stays at 1 and every later VIDIOC_STREAMON skips
mtk_aie_hw_connect() while leaving STATE_INIT unset.  Failing to return
already-queued buffers via v4l2_m2m_buf_done(vb, VB2_BUF_STATE_QUEUED) also
triggers WARN_ON(atomic_read(&q->owned_by_drv_count)) in
vb2_start_streaming() and leaves stale entries on out_q_ctx.rdy_queue.

[Severity: Critical]
Can a failed VIDIOC_STREAMON followed by a second VIDIOC_STREAMON cause a
NULL pointer dereference or heap use-after-free in mtk_aie_device_run()?

Because V4L2_CID_MTK_AIE_INIT defaults to all zeros, the first STREAMON fai=
ls
in aie_init() and leaves fd->fd_stream_count =3D=3D 1.  The second STREAMON
increments fd_stream_count to 2, skips aie_init(), and succeeds with
STATE_INIT clear; mtk_aie_device_run() then checks
if (!(fd->fd_state & (STATE_INIT | STATE_OPEN))), which passes because
STATE_OPEN is set, and dereferences NULL or freed fd->base_para and
fd->dma_para.

[ ... ]

> +	if (!mtk_aie_job_wait_finish(fd))
> +		dev_info(fd->dev, "wait job finish timeout\n");
> +
> +	if (vq->type =3D=3D V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE) {
> +		fd->fd_stream_count--;
> +		if (fd->fd_stream_count > 0)
> +			dev_info(fd->dev, "stop: fd_stream_count =3D %d\n", fd->fd_stream_cou=
nt);
> +		else
> +			mtk_aie_hw_disconnect(fd);
> +	}

[Severity: High]
Can mtk_aie_vb2_stop_streaming() free active DMA buffers and vb2 buffers
while the hardware is still running?

mtk_aie_job_wait_finish() waits only 1000 ms (half of
MTK_FD_HW_TIMEOUT_IN_MSEC), and on timeout stop_streaming() logs a message
and proceeds straight to mtk_aie_hw_disconnect() -> aie_uninit() and
v4l2_m2m_buf_done() without resetting hardware or canceling
job_timeout_work and frame_done_wq.

[Severity: High]
Can a late completion IRQ racing with job_timeout_work during STREAMOFF or
close() cause a use-after-free in mtk_aie_frame_done_worker()?

CPU0 (STREAMOFF/close)            CPU1 (system_wq)           CPU2 (frame_do=
ne_wq)
v4l2_m2m_cancel_job()
                                  <hardirq> mtk_aie_irq()
                                    queue_work(frame_done_wq)
                                  mtk_aie_job_timeout_work()
                                    mtk_aie_hw_job_finish()
                                      v4l2_m2m_job_finish()
                                      complete_all(...)
mtk_aie_vb2_stop_streaming()
  mtk_aie_hw_disconnect()
    aie_uninit()  (frees dma_para,
                   DMA buffers)
                                                             mtk_aie_frame_=
done_worker()
                                                               aie_get_fd_r=
esult()
                                                                 <-- use-af=
ter-free

v4l2_m2m_cancel_job() only waits for TRANS_RUNNING to clear and does not
drain fd->frame_done_wq or fd->job_timeout_work.  mtk_aie_vb2_stop_streamin=
g()
should call cancel_delayed_work_sync(&fd->job_timeout_work) and
flush_workqueue(fd->frame_done_wq) before aie_uninit().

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
Does mtk_aie_fill_pixfmt_mp() under-allocate buffers by half for packed
16-bpp YUV 4:2:2 formats (YUYV, YVYU, UYVY, VYUY)?

plane_fmt[0].bytesperline is set to ALIGN(dfmt->width, 16) (1 byte per pixe=
l)
and sizeimage to height * bytesperline, yet aie_config_y2r() programs
cfg->in0_xsize =3D 2 * sr_crp_w - 1 (2 bytes per pixel), causing out-of-bou=
nds
Y2R RDMA reads past the end of every queued source buffer.

[ ... ]

> +	/* Change not allowed if queue is streaming. */
> +	if (vb2_is_streaming(vq))
> +		return -EBUSY;

[Severity: Critical]
Can checking vb2_is_streaming() instead of vb2_is_busy() trigger a NULL
pointer dereference in mtk_aie_prepare_job()?

If userspace allocates and prepares a 1-plane buffer (V4L2_PIX_FMT_GREY) via
VIDIOC_REQBUFS and VIDIOC_PREPARE_BUF (setting vb->prepared =3D 1), then ca=
lls
VIDIOC_S_FMT to switch to a 2-plane format (V4L2_PIX_FMT_NV12M) before
VIDIOC_STREAMON, vb2 skips re-preparing the buffer and mtk_aie_prepare_job()
calls vb2_dma_contig_plane_dma_addr(&src_buf->vb2_buf, 1).  Because
vb->num_planes is 1, vb2_plane_cookie() returns NULL and
vb2_dma_contig_plane_dma_addr() immediately dereferences it.

[ ... ]

> +	if (fd->fd_state & STATE_INIT) {
> +		if (!mtk_aie_job_wait_finish(ctx->fd_dev)) {
> +			dev_info(ctx->dev, "wait job finish timeout from poll\n");
> +			return EPOLLERR;
> +		}
> +	}
> +
> +	return v4l2_m2m_fop_poll(file, wait);

[Severity: High]
Should mtk_vfd_fop_poll() ever sleep waiting for job completion inside
f_op->poll()?

Blocking for up to 1000 ms in wait_for_completion_timeout() breaks
non-blocking poll(timeout=3D0), stalls epoll_ctl(EPOLL_CTL_ADD) while holdi=
ng
ep->mtx, and spuriously returns EPOLLERR without registering poll_wait() for
valid jobs taking between 1000 ms and the 2000 ms hardware timeout.
v4l2_m2m_fop_poll() already provides readiness notification via vb2.

[ ... ]

> +	ctrl =3D v4l2_ctrl_find(hdl, V4L2_CID_MTK_AIE_PARAM);
> +	if (!ctrl) {
> +		dev_err(fd->dev, "NO V4L2_CID_MTK_AIE_PARAM!\n");
> +		return -EINVAL;
> +	}
> +
> +	memcpy(user_param, ctrl->p_cur.p_u32, sizeof(*user_param));

[Severity: Medium]
Is this memcpy() from ctrl->p_cur.p_u32 racing with concurrent
VIDIOC_S_EXT_CTRLS ioctls?

CPU0 (mtk_aie_device_run)         CPU1 (VIDIOC_S_EXT_CTRLS)
mutex_lock(&fd->fd_lock)          mutex_lock(&fd->vfd_lock)
mtk_aie_fill_user_param()         v4l2_ctrl_lock(ctrl)
  v4l2_ctrl_find()  (unlocks hdl)   writes ctrl->p_cur.p_u32
  memcpy(user_param,
         ctrl->p_cur.p_u32, ...)  <-- data race / torn read

v4l2_ctrl_find() releases hdl->lock before returning, and mtk_aie_device_ru=
n()
only holds fd->fd_lock, which control ioctls do not take.  Acquiring
v4l2_ctrl_lock(ctrl) around the memcpy() would serialize the read.

[ ... ]

> +	cfg->src_img_fmt =3D param.src_img_fmt ? param.src_img_fmt : hw_fmt;
> +	cfg->src_img_width =3D param.src_img_width ? param.src_img_width :
> +						   sfmt->width;
> +	cfg->src_img_height =3D param.src_img_height ? param.src_img_height :
> +						     sfmt->height;
> +	cfg->src_img_stride =3D param.src_img_stride ? param.src_img_stride :
> +						     sfmt->plane_fmt[0].bytesperline;

[Severity: High]
Can userspace override source format and geometry here to cause out-of-boun=
ds
DMA reads or DMA from address 0?

param.src_img_fmt, src_img_width, src_img_height, and src_img_stride overri=
de
ctx->src_fmt without checking that the format matches sfmt->num_planes or
that the resulting DMA region fits in the queued vb2 buffer (for instance,
queuing a 16x16 GREY buffer and requesting 4096x4096 or a 2-plane format th=
at
enables ra_1_en with src_img_addr_uv =3D=3D 0).  In addition, aie_config_y2=
r()
only validates src_img_fmt when en_roi !=3D 0, and aie_config_network()
subtracts src_padding.left/up even when en_padding =3D=3D 0.

[ ... ]

> +	if (!(fd->fd_state & (STATE_INIT | STATE_OPEN))) {
> +		dev_err(fd->dev, "%s fd state fail: %d\n", __func__,
> +			fd->fd_state);
> +		goto err_job_finish;
> +	}

[Severity: Critical]
Does this bitwise test allow jobs to run when STATE_INIT is clear, and does
err_job_finish leave the media request incomplete?

Because STATE_OPEN is set by mtk_vfd_open(), !(fd->fd_state & (STATE_INIT |
STATE_OPEN)) is false even when STATE_INIT is clear, allowing
mtk_aie_prepare_job() to dereference NULL or freed fd->base_para and
fd->dma_para after a failed start_streaming().  Also, jumping to
err_job_finish before v4l2_ctrl_request_complete() leaves the media request
control object permanently incomplete, and fd->fd_state is modified under
vfd_lock in aie_init()/aie_uninit(), modified under dev_lock in open/releas=
e,
and read locklessly here.

[ ... ]

> +static void mtk_aie_video_device_unregister(struct mtk_aie_dev *fd)
> +{
> +#ifdef CONFIG_MEDIA_CONTROLLER
> +	v4l2_m2m_unregister_media_controller(fd->m2m_dev);
> +#endif
> +	video_unregister_device(&fd->vfd);
> +#ifdef CONFIG_MEDIA_CONTROLLER
> +	media_device_cleanup(&fd->mdev);
> +#endif
> +	v4l2_m2m_release(fd->m2m_dev);
> +	v4l2_device_unregister(&fd->v4l2_dev);
> +}

[Severity: High]
Is media_device_unregister(&fd->mdev) missing before
media_device_cleanup(&fd->mdev)?

mtk_aie_dev_v4l2_init() registers &fd->mdev via media_device_register(), but
media_device_cleanup() only destroys internal mutexes and IDA without
unregistering /dev/mediaX.  After driver removal, devres frees fd while
/dev/mediaX remains live pointing to freed memory.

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
> +		atomic_dec(&fd->num_composing);
> +		mtk_aie_hw_job_finish(fd, VB2_BUF_STATE_ERROR);
> +		wake_up(&fd->flushing_waitq);
> +		aie_dumpinfo(fd);
> +		fd->tr_info.trigger_dump[0] =3D '0';
> +		return;
> +	}
> +#endif
> +	if (!cancel_delayed_work(&fd->job_timeout_work))
> +		return;

[Severity: High]
Can mtk_aie_frame_done_worker() race with mtk_aie_job_timeout_work() and
access unclocked MMIO registers or freed buffers before checking
cancel_delayed_work()?

CPU0 (frame_done_wq)              CPU1 (system_wq)
                                  mtk_aie_job_timeout_work()
                                    aie_reset(fd)
                                    mtk_aie_hw_job_finish()
                                      pm_runtime_put(fd->dev)
                                      v4l2_m2m_buf_done(dst_vbuf, ...)
                                      v4l2_m2m_job_finish(...)
mtk_aie_frame_done_worker()
  readl(fd_base + AIE_RESULT_0)   <-- unclocked MMIO read
  aie_get_fd_result(..., result)  <-- use-after-free on result/dma_para
  cancel_delayed_work(...)

Claiming job ownership (e.g., canceling job_timeout_work first under a shar=
ed
lock) before reading registers and writing fd->result would close this race.

[Severity: High]
Can this race also cancel a subsequent job's timeout work, or double-finish=
 a
job on the trigger_dump path?

If mtk_aie_job_timeout_work() finishes Job 1 and v4l2_m2m_job_finish() star=
ts
Job 2 before mtk_aie_frame_done_worker() reaches cancel_delayed_work(), the
stale worker cancels Job 2's newly armed timeout and finishes Job 2 while
hardware is still running.  In the trigger_dump branch, ignoring the return
value of cancel_delayed_work() also allows both workers to call
mtk_aie_hw_job_finish() and atomic_dec(&fd->num_composing), causing a double
pm_runtime_put() and num_composing underflow.

[Severity: Medium]
Does the trigger_dump branch call aie_dumpinfo(fd) after
mtk_aie_hw_job_finish() has already dropped runtime PM and unblocked
teardown?

mtk_aie_hw_job_finish() calls pm_runtime_put(fd->dev) and
complete_all(&fd->fd_job_finished), allowing clocks/IPE power to turn off a=
nd
aie_uninit() to free fd->base_para before aie_dumpinfo() reads MMIO registe=
rs
and config buffers.

[ ... ]

> +	aie_debugfs_trigger =3D debugfs_create_file("trigger_dump", 0444,
> +						  aie_debugfs_root, fd,
> +						  &aie_debug_trigger_fops);
> +
> +	srcdata.data =3D (void *)srcrawdata;
> +	srcdata.size =3D AIE_DEBUG_RAW_DATA_SIZE;
> +
> +	aie_debugfs_srcdata =3D debugfs_create_blob("srcdata.raw", 0444,
> +						  aie_debugfs_root, &srcdata);
> +
> +	dstdata.data =3D (void *)dstrawdata;
> +	dstdata.size =3D AIE_DEBUG_RAW_DATA_SIZE;
> +
> +	aie_debugfs_dstdata =3D debugfs_create_blob("dstdata.raw", 0444,
> +						  aie_debugfs_root, &dstdata);
> +
> +	fd->tr_info.dump_size =3D AIE_DUMP_BUFFER_SIZE;
> +	fd->tr_info.dump_buffer =3D
> +		kmalloc(fd->tr_info.dump_size, GFP_KERNEL);
> +	if (!fd->tr_info.dump_buffer)
> +		return -ENOMEM;

[Severity: Medium]
Does mtk_aie_debugfs_init() leak live debugfs entries pointing to freed fd =
on
kmalloc() failure, and does it need an order-8 physically contiguous kmallo=
c()
for a CPU-only text buffer?

If kmalloc(1 MiB) fails, mtk_aie_probe() returns without removing
aie_debugfs_root, leaving debugfs files with dangling fd pointers.  In
addition, trigger_dump is created read-only (0444) despite providing .write,
srcrawdata/dstrawdata waste 600 KiB of static .bss while never being
populated, aie_clks[] and the debugfs dentries are shared mutable globals
that break multiple instances, and debugfs reads/writes lack locking.

[ ... ]

> +static void mtk_aie_debugfs_free(struct platform_device *pdev)
> +{
> +	struct mtk_aie_dev *fd =3D dev_get_drvdata(&pdev->dev);
> +
> +	kfree(fd->tr_info.dump_buffer);
> +	fd->tr_info.dump_buffer =3D NULL;
> +
> +	debugfs_remove_recursive(aie_debugfs_root);
> +	aie_debugfs_root =3D NULL;
> +}

[Severity: Medium]
Can freeing fd->tr_info.dump_buffer before debugfs_remove_recursive() cause=
 a
use-after-free or NULL dereference in aie_dbg_dump_read()?

debugfs only waits for active file readers inside debugfs_remove_recursive(=
),
so removing the directory first is needed before freeing dump_buffer.

[ ... ]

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
> +	fd->fd_base =3D devm_platform_ioremap_resource(pdev, 0);

[Severity: High]
Can registering an IRQF_SHARED handler before mapping fd->fd_base, acquiring
clocks, and initializing fd->frame_done_wq crash in mtk_aie_irq()?

mtk_aie_irq() unconditionally calls readl(fd->fd_base + AIE_INT_REG) and
queue_work(fd->frame_done_wq, ...).  Under CONFIG_DEBUG_SHIRQ or a shared
interrupt during probe (or while runtime-suspended with clocks and
MT8188_POWER_DOMAIN_IPE off), this dereferences NULL/ERR_PTR fd_base, reads
unclocked MMIO registers, or queues work on an uninitialized workqueue.

[ ... ]

> +static void mtk_aie_remove(struct platform_device *pdev)
> +{
> +	struct mtk_aie_dev *fd =3D dev_get_drvdata(&pdev->dev);
> +
> +	disable_irq(fd->irq);
> +	cancel_delayed_work_sync(&fd->job_timeout_work);
> +	if (fd->frame_done_wq)
> +		drain_workqueue(fd->frame_done_wq);
> +	mtk_aie_video_device_unregister(fd);
> +	pm_runtime_disable(&pdev->dev);
> +	mtk_aie_debugfs_free(pdev);
> +	mtk_aie_resource_free(pdev);
> +}

[Severity: High]
Does mtk_aie_remove() leave a shared IRQ disabled and allow use-after-free =
on
teardown?

Calling disable_irq(fd->irq) on an IRQF_SHARED line without a matching
enable_irq() disables the interrupt for all other sharing devices, while
devm_free_irq() only runs after mtk_aie_resource_free() has already destroy=
ed
frame_done_wq.  Draining work before mtk_aie_video_device_unregister() also
allows a new job to re-arm job_timeout_work while /dev/videoN is still acti=
ve,
and setting vfd->release =3D video_device_release_empty lets an open file h=
andle
run mtk_vfd_release() against freed fd, m2m_dev, and destroyed mutexes.

[Severity: Medium]
Can pm_runtime_disable(&pdev->dev) leak clock prepare/enable counts if an
asynchronous pm_runtime_put() from mtk_aie_hw_job_finish() is still pending?

Disabling runtime PM cancels queued RPM_REQ_IDLE work without running
mtk_aie_runtime_suspend(), leaving all four bulk clocks prepared and enabled
when devres releases them.

[ ... ]

> +static int mtk_aie_suspend(struct device *dev)
> +{
> +	struct mtk_aie_dev *fd =3D dev_get_drvdata(dev);
> +	int ret =3D -EINVAL, num =3D 0;
> +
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

[Severity: High]
Does allocating fd->frame_done_wq with WQ_FREEZABLE deadlock
mtk_aie_suspend() whenever a job is in flight?

CPU0 (suspend)                    CPU1 (frame_done_wq)
freeze_workqueues_begin()         (frozen)
mtk_aie_suspend()
  wait_event_timeout(
    flushing_waitq,
    !num_composing, 2000ms)       <hardirq> mtk_aie_irq()
                                    queue_work(frame_done_wq) (blocked)
  <-- stalls 2000ms, returns -EBUSY (or job_timeout_work aborts job)

Because freezable workqueues are frozen before dpm_suspend() runs,
mtk_aie_frame_done_worker() cannot run to decrement num_composing.  In
addition, mtk_aie_suspend() never calls v4l2_m2m_suspend() and checks
pm_runtime_suspended(dev) locklessly before skipping
pm_runtime_force_suspend(), so a concurrent M2M job waking the device causes
mtk_aie_resume() to call an unbalanced pm_runtime_force_resume().
mtk_aie_device_run() also omits wake_up(&fd->flushing_waitq) when
mtk_aie_hw_job_exec() fails.

[ ... ]

> diff --git a/include/uapi/linux/mtk_aie_v4l2_controls.h b/include/uapi/li=
nux/mtk_aie_v4l2_controls.h
> new file mode 100644
> index 0000000000000..4bbc5050e5faa
> --- /dev/null
> +++ b/include/uapi/linux/mtk_aie_v4l2_controls.h
> @@ -0,0 +1,312 @@

[ ... ]

> +#define V4L2_CID_USER_MTK_FD_BASE	(V4L2_CID_USER_BASE + 0x1fd0)

[Severity: Medium]
Should V4L2_CID_USER_MTK_FD_BASE be reserved in include/uapi/linux/v4l2-con=
trols.h
and the UAPI controls cleaned up before freezing this ABI?

All other V4L2_CID_USER_*_BASE ranges are centrally registered in
v4l2-controls.h to prevent collisions.  In addition, struct v4l2_mtk_aie_pa=
ram
exposes unexported driver-private enum aie_format codes in src_img_fmt and
duplicates VIDIOC_S_FMT geometry, both controls tunnel mixed-type structs
through untyped V4L2_CTRL_TYPE_U32 arrays without control ops, and this UAPI
header still contains 10 unresolved TODO(owner) placeholders for core ABI
semantics.

[ ... ]

> diff --git a/include/uapi/linux/videodev2.h b/include/uapi/linux/videodev=
2.h
> index 5373dba640fae..6c638924b8148 100644
> --- a/include/uapi/linux/videodev2.h
> +++ b/include/uapi/linux/videodev2.h
> @@ -905,6 +905,7 @@ struct v4l2_pix_format {
>  #define V4L2_META_FMT_GENERIC_CSI2_16	v4l2_fourcc('M', 'C', '1', 'G') /*=
 16-bit CSI-2 packed 8-bit metadata */
>  #define V4L2_META_FMT_GENERIC_CSI2_20	v4l2_fourcc('M', 'C', '1', 'K') /*=
 20-bit CSI-2 packed 8-bit metadata */
>  #define V4L2_META_FMT_GENERIC_CSI2_24	v4l2_fourcc('M', 'C', '1', 'O') /*=
 24-bit CSI-2 packed 8-bit metadata */
> +#define V4L2_META_FMT_MTFD_RESULT	v4l2_fourcc('M', 'T', 'f', 'd') /* MTK=
 face detection */
>  #endif

[Severity: High]
Is V4L2_META_FMT_MTFD_RESULT unintentionally placed inside #ifdef __KERNEL_=
_?

make headers_install strips everything inside #ifdef __KERNEL__, so userspa=
ce
applications including linux/videodev2.h will not see
V4L2_META_FMT_MTFD_RESULT.  Moving it above the #ifdef __KERNEL__ block
alongside the other vendor metadata formats exposes it to userspace.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209130227.1089=
985-1-justin.yeh@mediatek.com?part=3D2
