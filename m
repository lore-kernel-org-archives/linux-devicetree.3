Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602868;
	b=MM+TQ87WJxZlANTPQQwDUdO+ptq7WiWcZKiGmnlstvU8KVCrSiE4Xpic+CeQaMTvAqvY
	 WxjfbVyRMXegAOt+CL3q2WwV4rExRatFmQsy8+wd+IG/gev9TW7NHME4UMnf9MouaIPaI
	 qNiE6iJ59O7xBwiOtckMQl+695+9YvLScTFT6PSVnBz74GDHlkApC6wk/WtLzo352a4EH
	 NJaXEN1M6B5Mkgy5IXswOhMIWfVTryeEfyPxk+bKQFn6rFoxoDdsa3vYhEvm5DVJ+As0l
	 6o/yThAE34G/8w4y+tWIZLif8ioSK7godeID3OHqpPOD9IDTVKWlguVzn33rAJL6TWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602868;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UMvnUkScgmnkq7/sECM+my1EO1ypOCwF/YZwGkZW6pc=;
	b=ymmb0t0hAvrwMQDoTHUkMYexuXP4jlupPJm+hmMBC8CqzRblnuIxIf6hRFnp5BmGJSdk
	 bJAqYVPu/WGuAkZbyV3f9G/fIl1WsEmX1o6QECK8C2dXIVJ0xTs0T+CgvvDFkYsIPj5hC
	 mg2M8U2cnEMHDg3zb0VC0udCIcyNPrV7TJ+iASHdzP4av1Vi/LNqnPoHUliZqbP5hHZDx
	 xqaiXJBCDsGTwRm9Aru+1nMzAXooG5wVcrt8xAuvgP46fxGu6kBASZsbNHlP5V1deF0n/
	 Z8ui8A8yf/38bpnAIypbm1W9udFmVCleKTTHNiPo/38W2A+/iRwEYX00loBrdrJAqIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LsNstufd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDFCF606A336
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:07:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LsNstufd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CE711F000DB;
	Fri, 18 Dec 2026 14:07:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797602868;
	bh=UMvnUkScgmnkq7/sECM+my1EO1ypOCwF/YZwGkZW6pc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LsNstufduU2eHHsxdrS+4LyszBP5wcmLiMRAZ1978sr7L0ftQI1M1QhEAxsUZ0oEa
	 XaMlfu8RUGxs5oCirOx6YLtpB8Xs8HeJ6lNq2ZX1MtSz53Wb+NNqFIfcaPSlL3m5CJ
	 zYSNNRzkn2sJmU3ZzlsbapsGqypdMB/MJagMbTUPx8B8TyZSogBLdFAHBUn6XfnqKU
	 K0BEZB3U5d4xe4l5nu7nytG8WvoRmsDp8/h6G35RKY4YKp3kjAeIUUJfbCVGYBGV6W
	 rylNa5oP/qifReO3/Q6sUHhX90NraTO3p18f5xTp3CWEb7FD6cZVo1b2RXEl3m+MoC
	 OzvrjiHe5q9AA==
Message-ID: <sashiko-outbox-277860@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 14/20] drm/meson: add video MIF block
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ao Xu" <ao.xu@amlogic.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261218-meson-vpu-pipeline-v1-14-f693ed1dc1d9@amlogic.com>
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
 <20261218-meson-vpu-pipeline-v1-14-f693ed1dc1d9@amlogic.com>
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
Date: Fri, 18 Dec 2026 14:07:47 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/meson: meson_vd_mif_enable() sets VD_ENABLE for Amlogic FBC
  framebuffers
- [Medium] drm/meson: meson_vd_mif_setup() omits VD1 field-1 canvas and
  repeat registers
- [Medium] drm/meson: front_idx and canvas LUT updates race with busy
  RDMA commits
- [Medium] drm/meson: VD canvases freed before RDMA stop in
  meson_vpu_pipeline_destroy()
- [Low] drm/meson: meson_vd_mif_setup() programs canvases and clears
  AFBC on FBC
--

commit 5bd9504abca1ea1a4424853dc546d0fbe1d7c0aa
Author: Ao Xu <ao.xu@amlogic.com>

drm/meson: add video MIF block

This commit adds the video memory interface (MIF) VPU pipeline block,
implementing canvas allocation and teardown, enable/disable, and per-frame
register setup operations.

> diff --git a/drivers/gpu/drm/meson/blocks/meson_video_mif.c b/drivers/gpu=
/drm/meson/blocks/meson_video_mif.c
> new file mode 100644
> index 0000000000000..6543e3a923687
> --- /dev/null
> +++ b/drivers/gpu/drm/meson/blocks/meson_video_mif.c
> @@ -0,0 +1,233 @@

[ ... ]

> +static void meson_vd_mif_fini(struct meson_vpu_block *block)
> +{
> +	struct meson_vpu_pipeline *pipe =3D block->pipeline;
> +
> +	meson_free_canvases(pipe->canvas, pipe->canvas_vd, VD_CANVAS_NUM);
> +}

[Severity: Medium]
Can meson_vd_mif_fini() free the video canvases while an RDMA commit still
references them?

In meson_vpu_pipeline_destroy(), all fini_block() callbacks run before
meson_rdma_channel_unregister(), which is where meson_rdma_channel_stop()
and synchronize_irq() are called.  During driver unbind,
drm_atomic_helper_shutdown() can leave an RDMA transfer armed on VSYNC, so
returning pipe->canvas_vd to the shared canvas pool early lets another
consumer such as meson-vdec reallocate and reprogram those canvas LUT
entries before RDMA stops.  Unregistering the RDMA channel before calling
fini_block() would avoid this teardown ordering issue.

> +
> +static void meson_vd_mif_enable(struct meson_vpu_block *block,
> +				struct meson_vpu_pipeline_state *pipe_st)
> +{
> +	struct meson_rdma_channel *channel =3D pipe_st->pipeline->rdma_handle;
> +	u32 reg =3D block->variant->reg_offset + VD1_IF0_GEN_REG;
> +
> +	meson_rdma_write_register_bits(channel, VD_ENABLE, VD_ENABLE, reg);
> +}

[Severity: High]
Does meson_vd_mif_enable() turn on linear VD1 MIF DMA for Amlogic FBC
framebuffers?

In meson_vd_mif_setup(), when fb->modifier matches
DRM_FORMAT_MOD_AMLOGIC_FBC(0, 0), gen_reg and canvas0 are intentionally
left at 0 so the linear MIF stays disabled while the AFBC decoder runs.
On a disabled-to-enabled plane transition, meson_vpu_pipeline_atomic_commit=
()
calls enable_block() right after setup_block() in the same RDMA batch, so
meson_vd_mif_enable() overwrites VD1_IF0_GEN_REG to set VD_ENABLE.  That
runs linear VD1 MIF DMA concurrently with AFBC while pointing at unowned
hardware canvas index 0.

Skipping the VD_ENABLE write here when the framebuffer uses
DRM_FORMAT_MOD_AMLOGIC_FBC would match meson_vd_mif_setup().

[ ... ]

> +	memcpy(canvas_id, &pipe->canvas_vd[pipe->front_idx * 3],
> +	       sizeof(canvas_id));
> +	pipe->front_idx ^=3D 1;

[Severity: Medium]
Can pipe->front_idx get out of sync with the hardware canvas bank when RDMA
is still busy?

meson_crtc_irq() completes flip_done independently of meson_rdma_irq(),
which transitions ch->state from RDMA_RUNNING back to RDMA_IDLE.  If the
next commit enters meson_vpu_pipeline_atomic_commit() while ch->state is
still RDMA_RUNNING, both meson_rdma_start() and
meson_rdma_channel_config() return -EBUSY, which is ignored:

CPU0 (commit N+1)                   <hardirq> (meson_rdma_irq)
meson_vpu_pipeline_atomic_commit()
  meson_rdma_start() -> -EBUSY
  meson_vd_mif_setup()
    pipe->front_idx ^=3D 1
    meson_canvas_config(...)
  meson_rdma_channel_config()
    -> -EBUSY (bank switch dropped)
                                    ch->state =3D RDMA_IDLE
(commit N+2)
  meson_vd_mif_setup()
    meson_canvas_config(bank 0)     <-- overwrites live scanout bank

Because the VD1_IF0_CANVAS0 bank switch was dropped while pipe->front_idx
still flipped, the next commit writes directly to the DMC canvas LUT of the
bank VD1 is actively scanning out, causing dropped frames and mid-frame
scanout corruption.

[ ... ]

> +	switch (fb->format->num_planes) {

[ ... ]

> +	case 1:
> +		gem =3D drm_fb_dma_get_gem_obj(fb, 0);
> +		vd_addr =3D gem->dma_addr + fb->offsets[0];
> +		vd_stride =3D fb->pitches[0];
> +		vd_height =3D drm_format_info_plane_height(fb->format,
> +						     fb->height, 0);
> +		DRM_DEBUG("plane 0 addr 0x%x stride %d height %d\n",
> +			 vd_addr,
> +			 vd_stride,
> +			 vd_height);
> +		meson_canvas_config(pipe->canvas, canvas_id[0], vd_addr,
> +				    vd_stride, vd_height,
> +				    MESON_CANVAS_WRAP_NONE,
> +				    MESON_CANVAS_BLKMODE_LINEAR,
> +				    MESON_CANVAS_ENDIAN_SWAP64);
> +	}
> +
> +	meson_rdma_write_register(rdma_channel, AFBC_ENABLE, 0);

[Severity: Low]
Should the canvas configuration, pipe->front_idx flip, and AFBC_ENABLE
clear be guarded by if (!vd1_afbc)?

For Amlogic FBC framebuffers (which have num_planes =3D=3D 1), AFBC bypasses
linear canvases and leaves canvas0 at 0.  Running this path unconditionally
performs unnecessary per-frame DMC canvas LUT MMIO writes and a read-back
flush under canvas->lock, and relies on the MESON_VD_AFBC block running
later in the pipeline order to overwrite AFBC_ENABLE.

[ ... ]

> +	meson_rdma_write_register(rdma_channel, reg_offset + VD1_IF0_CANVAS0, c=
anvas0);
> +
> +	meson_rdma_write_register(rdma_channel, reg_offset + VD1_IF0_RPT_LOOP, =
0);
> +	meson_rdma_write_register(rdma_channel, reg_offset + VD1_IF0_LUMA0_RPT_=
PAT,
> +				  info->interlace ? 8 : 0);
> +	meson_rdma_write_register(rdma_channel, reg_offset + VD1_IF0_CHROMA0_RP=
T_PAT,
> +				  info->interlace ? 8 : 0);

[Severity: Medium]
Why are VD1_IF0_CANVAS1, VD1_IF0_LUMA1_RPT_PAT, and
VD1_IF0_CHROMA1_RPT_PAT no longer programmed here?

In the existing meson_crtc_irq() path, all three field-1 registers are
written with the same values as their bank-0 counterparts on every VD1
update.  Omitting them leaves the field-1 canvas selection and repeat
patterns at stale or reset values, which can break interlaced scanout now
that canvas IDs rotate between banks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-meson-vpu-=
pipeline-v1-0-f693ed1dc1d9@amlogic.com?part=3D14
