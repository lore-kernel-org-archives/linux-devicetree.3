Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673920;
	b=TyL6QlIjg3bC53fvL8gqV/fD1CKvC/NBMDis1ThQ09RusaJYlXl5HcDvjtnbMPRmoEre
	 +oSZ/xHtR/qg4okzSlf1BT4LDzCdGKoFhgbEehXQwyQGWXZP0XxCNYObhffXZ64S31pxf
	 3h6hR7++1PSy+B1/f4mzkQyf4+gqO9ZSyLgp0Czd2/50q3Fxv5bPIRkMFguDhxvB0bHvq
	 557j6wM3m2sYMBmirEe5Jw2uw9bR1L4yrP99hdSsgT7hIo5KOcUWVggTA/INWfO/1srjh
	 HpJdNbOo4KDi2+eE6ouqVRQmJF6TyzoyFLQrWwgvzsmd1iw3JuaLo2Yhw7eGq2cfbsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673920;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=boGJUDZiuuAUa7fFlAJCqEx1O297MBYOuuvbjqczuL8=;
	b=oSK26n+KHspL2ggWTONe+ARMvJqFmbyIed5uImf61UYFQu0u4T3BIjuYl70hHzgY6Il/
	 oO01u/whoi0slX8HaGFoB2OdgWoJ6DHVJ85S3zl1YdKzjWmJwaaTvqFeS+o694qBtRane
	 GNukh0asGZr3VOKpmHwOub2D4tLCQ0ZIz85WLDR0caqF6B8vlU4BLgVt9NY7/ZO6uSs/5
	 KvJ9IPnWvaCh96Qryq8CJGZ7Wd09nIDkTXtfFAGAj2h42YsgogbBiP+aKB440kxxGY0aG
	 lXtgVlPTzUaVHYWJQ2OqzYDl6lDPpqbnk9gZcIGmL0QPHiJ5yXJObY4dzrGTN/RG2Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HeC69zXk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13813606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 09:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HeC69zXk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86D061F000D9;
	Sat, 19 Dec 2026 09:51:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797673919;
	bh=boGJUDZiuuAUa7fFlAJCqEx1O297MBYOuuvbjqczuL8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HeC69zXkzb1aqd33SlD5t2aSAFZKnJM++6JVZx7mbjhZpGzyeuwkwpueyvhyfQj2S
	 3/mCjmVX+3tR84nshsfpzIZ93fAVKI9UoaJI0EZffHdncOopswyKdExlZbBAR6ACLx
	 +S4lPc6fmyiV3kYZbNj9s1L2gGwLR28F4Spo7LQr28o5ITdM3lgXJQbGl5UHAsqGwK
	 3EkSx4KshdeLV9ANtxXoluELeAgeH+vuJaA0T+kmAriQNSiwSffiXHkEsarb8Q0UsH
	 El/ijDAeHk4ZDKt+K9c9GuiPAZoOXyNVdYsukxFff3hxW2zNB7QPibPLI4KiZrcZwM
	 ZkgIzFZ8ii7SQ==
Message-ID: <sashiko-outbox-279294@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 05/14] media: mediatek: vcodec: get share memory
 address
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyrie Wu" <kyrie.wu@mediatek.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261219093423.2468448-6-kyrie.wu@mediatek.com>
References: <20261219093423.2468448-1-kyrie.wu@mediatek.com>
 <20261219093423.2468448-6-kyrie.wu@mediatek.com>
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
Date: Sat, 19 Dec 2026 09:51:59 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] media: mediatek: vcodec: shared VCP VSI causes cross-context
  corruption
- [Medium] media: mediatek: vcodec: broken map_dm_addr() NULL/ERR_PTR
  error handling
- [Medium] media: mediatek: vcodec: unchecked NULL pointer arithmetic
  and vsi_size bounds
- [Low] media: mediatek: vcodec: map_dm_addr() overloaded with
  VCP-private enum
- [Low] media: mediatek: vcodec: undisclosed
  mtk_vcodec_vcp_get_venc_capa() addition
--

commit 01195a479d49f4898c8ea2bf3bd9348b9ded9928
Author: Kyrie Wu <kyrie.wu@mediatek.com>

media: mediatek: vcodec: get share memory address

This commit implements mtk_vcodec_vcp_dm_addr() to partition the VCP shared
memory into fixed sub-regions and updates the decoder drivers to pass VCP
memory type identifiers to map_dm_addr().

> diff --git a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw_=
vcp.c b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw_vcp.c
> index 5ec7a67b51b67..49ba897630a54 100644
> --- a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw_vcp.c
> +++ b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw_vcp.c
> @@ -483,8 +483,31 @@ static unsigned int mtk_vcodec_vcp_get_vdec_capa(str=
uct mtk_vcodec_fw *fw)
>  	       MTK_VDEC_IS_SUPPORT_10BIT | MTK_VDEC_IS_SUPPORT_EXT;
>  }
> =20
> -static void *mtk_vcodec_vcp_dm_addr(struct mtk_vcodec_fw *fw, u32 dtcm_d=
mem_addr)
> +static unsigned int mtk_vcodec_vcp_get_venc_capa(struct mtk_vcodec_fw *f=
w)
>  {
> +	return 0;
> +}

[Severity: Low]
Should mtk_vcodec_vcp_get_venc_capa() and wiring .get_venc_capa in
mtk_vcodec_vcp_msg be split into the VCP encoder commit or mentioned in the
commit message?

It is unrelated to shared memory address mapping, and returning 0 leaves
MTK_VENC_4K_CAPABILITY_ENABLE disabled once VCP encoder support is enabled.

> +
> +static void *mtk_vcodec_vcp_dm_addr(struct mtk_vcodec_fw *fw, u32 mem_ty=
pe)

[Severity: Low]
Does overloading mtk_vcodec_fw_ops.map_dm_addr() to take an enum
mtk_vcp_mem_type selector break the firmware abstraction?

VPU and SCP backends expect a firmware DMEM address, so reinterpreting that
argument forces five decoder files to branch on mtk_vcodec_fw_get_type() =
=3D=3D
VCP and leak VCP-private enum values from mtk_vcodec_fw_vcp.h.  Encoder
callers in venc_vpu_if.c still pass raw firmware addresses despite
ENCODER_MEM being handled here, which will fail or alias enum values once V=
CP
encoder support is enabled.  A dedicated firmware op taking a logical memory
region would keep VCP layout details encapsulated.

> +{
> +	unsigned char *vsi_core =3D fw->vcp->vsi_core_addr;
> +
> +	switch (mem_type) {
> +	case ENCODER_MEM:
> +	case VCODEC_LAT_MEM:
> +		return fw->vcp->vsi_addr;
> +	case VCODEC_CORE_MEM:
> +		return vsi_core;

[Severity: High]
Can sharing a single device-wide vsi_addr and vsi_core_addr across all open
decoder contexts corrupt active VSI state?

Unlike VPU and SCP, which return per-instance zero-initialized VSI buffers,
VCP maps every decoder context to the same buffers.  On an AV1 core decode
timeout, vdec_av1_slice_core_decode() writes to instance->vsi
(VCODEC_LAT_MEM) while holding only dev->dec_mutex[MTK_VDEC_CORE]:

CPU0 (LAT0)                     CPU1 (CORE)
lock(&dev->dec_mutex[LAT0])
                                lock(&dev->dec_mutex[CORE])
vdec_*_lat_decode()
  uses fw->vcp->vsi_addr
                                vdec_av1_slice_core_decode()
                                  /* on core timeout */
                                  WRITE_ONCE(instance->vsi->state.timeout, =
1)
                                  <-- overwrites CPU0's active LAT VSI

In addition, vdec_h264_slice_lat_decode_ext(), vdec_hevc_slice_lat_decode(),
and their core decode counterparts never zero the shared VSI before writing
only a subset of fields, leaving stale DMA addresses and parameters from
prior contexts when passed to VCP firmware.

> +	case VP9_FRAME_MEM:
> +		return vsi_core + VCODEC_VSI_LEN;
> +	case AV1_CDF_MEM:
> +		return vsi_core + VCODEC_VSI_LEN + VP9_FRAME_SIZE;
> +	case AV1_IQ_MEM:
> +		return vsi_core + VCODEC_VSI_LEN + VP9_FRAME_SIZE + AV1_CDF_SIZE;

[Severity: Medium]
Could adding offsets to vsi_core here produce non-NULL invalid pointers or
point past the mapped VCP shared memory?

mtk_vcodec_vcp_load_firmware() does not check whether get_mem_virt() returns
NULL before computing vsi_core_addr =3D fw->vcp->vsi_addr + VCODEC_VSI_LEN,
and never validates fw->vcp->vsi_size against the 0x27080 bytes required by
these sub-regions.  If get_mem_virt() fails (or on the encoder path where
vsi_core_addr stays NULL), adding these offsets returns low non-NULL
addresses that bypass caller checks and fault on dereference; if vsi_size is
smaller than 0x27080, callers access out-of-bounds memory.

> +	default:
> +		break;
> +	}
> +
>  	return NULL;
>  }

[Severity: Medium]
Is returning NULL here consistent with the other map_dm_addr() backends and
callers?

scp_mapping_dm_addr() and vpu_mapping_dm_addr() return ERR_PTR(-EINVAL) on
failure, never NULL.  Returning NULL here causes
vdec_av1_slice_init_cdf_table() and vdec_av1_slice_init_iq_table(), which
only check IS_ERR(), to pass NULL into memcpy().

Conversely, vdec_av1_slice_init(), vdec_vp9_slice_init_default_frame_ctx(),
and vdec_vp9_slice_init() only check !ptr instead of IS_ERR_OR_NULL(), so an
ERR_PTR() return bypasses the check and crashes in kmemdup() or core decode.
The new VCP branches in vdec_h264_slice_init() and vdec_hevc_slice_init() do
not check the return value at all before dereferencing vsi_core_ext or
vsi_core during core decode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219093423.2468=
448-1-kyrie.wu@mediatek.com?part=3D5
