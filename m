Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673981;
	b=Xq/X0ER9vQC0PBTx+wjDY0ZFgqgPpIAjsvpX0pwV4Vfi1ZaBalhFloE7nhLFkNIqXRtV
	 r9rL+7TFqMjCqjY+2hzTPntZtt3uiXun2sDSJxOMYe5+nhT0uPDt7KzUHqQPkR5nA05u2
	 Ddzk2mapDinRjF+OYhhQ9XOdKxZPAodOgEkTt4FTKpduhS3VoncEcm2nePlfEQIfvacWt
	 iu4UneXS8c5U6rYczcnG0vpLDFP1cKGwzTNR2lRGUW4aGxERGVsZiBV8en1yA0QRsp13D
	 3QosBvkKdbLM04H0ynttBGrzGMo4XYu1uF2EBpaPKz8wNd+UnYjNcwv5FVsNwHPxMfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673981;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cu3rDXFXmUdXv0LyVVn2JqfimHbvERE61+D8E4ZSq5c=;
	b=SFrVk7RMabl8E5Ua+QlEyvtzrWcHEXULMewJphbVurmk1cNKhy75HoxV75DyRHlNnFxI
	 M19SIGnLM1lyDhWYzXVbLZ3dOZyVt4GXvP7D/BkaQXAkbv5UxvNNvGilgcnoc/E8bQn5k
	 OGkeIkdvije0fLu3jM7O/wqaJugc+nh8yPPVSZihZhWLA0jgWsdhYB2YBMFTiP//bL2KT
	 YbhKyl8XENWscdYm7jK9T8hX0RvmOg04/1gjJjzLrdlEWASZcEcwL+Xka9PmcGOjw9oZ/
	 PH9r/iAnMdCKzESJ8RtjwlCYfkS4SmCCExZNi0pgeLku5Vo8eu8g6fns36ojW0M20tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvzVjbOi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE07606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 09:53:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvzVjbOi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1115A1F000D9;
	Sat, 19 Dec 2026 09:53:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797673981;
	bh=cu3rDXFXmUdXv0LyVVn2JqfimHbvERE61+D8E4ZSq5c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YvzVjbOiS9RLIcek12eetcpA+1eoeYbmAx3XFXxSAq3ftOnw3TnGqjqINSvO6y2WA
	 vXjmOLv+aJ7BHMAwqwGJMcL7V1xAl5htaKZTewUG3cxsJfybpdqAIjkD0S6JC/MG/y
	 Vqd5w9FgeXjaixY4rDkJ+cx0Kky9K5C1W9RQMwZSFtZ3XOnxYzH8z/v5nCHaaovolh
	 plwJl9tYqYCHMMFb1l1WS0EAnA3FJaWuSjjijphE1HOtqCJ6d1qu9JHPa1eqU4f8Bf
	 suZrOTlxUWLvxykdUvawThD3srwf1WvDReExLWVNTpJuralPxDOIJLT9hMC4MhWmLv
	 PYkhjOtABZ48w==
Message-ID: <sashiko-outbox-279295@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 04/14] media: mediatek: vcodec: get different
 firmware ipi id
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyrie Wu" <kyrie.wu@mediatek.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261219093423.2468448-5-kyrie.wu@mediatek.com>
References: <20261219093423.2468448-1-kyrie.wu@mediatek.com>
 <20261219093423.2468448-5-kyrie.wu@mediatek.com>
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
Date: Sat, 19 Dec 2026 09:53:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] media: mediatek: vcodec: missing ordering and race on
  vcp->msg_signaled
- [Low] media: mediatek: vcodec: inconsistent mtk_vcodec_fw_get_ipi()
  API design
--

commit 2084a09d46eae24110d22b7b5711727761811f95
Author: Kyrie Wu <kyrie.wu@mediatek.com>

media: mediatek: vcodec: get different firmware ipi id

This commit adds mtk_vcodec_fw_get_ipi() to select SCP or VCP IPI IDs
based on firmware type and hardware index, and updates the stateless
AV1, H.264, HEVC, VP8, and VP9 decoder init functions to use it.

> diff --git a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw.=
c b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw.c
> index 552d0d8a84444..8630e871d78e2 100644
> --- a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw.c
> +++ b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw.c
> @@ -3,6 +3,20 @@
>  #include "../decoder/mtk_vcodec_dec_drv.h"
>  #include "../encoder/mtk_vcodec_enc_drv.h"
>  #include "mtk_vcodec_fw_priv.h"
> +#include "mtk_vcodec_fw_vcp.h"
> +
> +int mtk_vcodec_fw_get_ipi(enum mtk_vcodec_fw_type type, int hw_id)
> +{
> +	switch (type) {
> +	case SCP:
> +		return hw_id =3D=3D MTK_VDEC_LAT0 ? SCP_IPI_VDEC_LAT : SCP_IPI_VDEC_CO=
RE;
> +	case VCP:
> +		return hw_id =3D=3D MTK_VDEC_LAT0 ? VCP_IPI_LAT_DECODER : VCP_IPI_CORE=
_DECODER;
> +	default:
> +		return -EINVAL;
> +	}
> +}
> +EXPORT_SYMBOL_GPL(mtk_vcodec_fw_get_ipi);

[Severity: Low]
Should mtk_vcodec_fw_get_ipi() take struct mtk_vcodec_fw *fw and dispatch
through fw->ops like every other mtk_vcodec_fw_* API?

Passing enum mtk_vcodec_fw_type instead forces all five decoder init
callers to repeat the mtk_vcodec_fw_get_type() lookup, hardcodes SCP and
VCP decoder constants in generic mtk_vcodec_fw.c (with a redundant
include of mtk_vcodec_fw_vcp.h, already included by mtk_vcodec_fw_priv.h),
and prevents inspecting fw->fw_use for VCP_IPI_ENCODER added in commit
"media: mediatek: vcodec: add driver to support vcp encoder".

In addition, hw_id is typed as int rather than enum mtk_vdec_hw_id, and
the ternary silently maps any value other than MTK_VDEC_LAT0 to core
instead of matching MTK_VDEC_CORE and returning -EINVAL for unsupported
IDs.  None of the five callers check for a negative return before storing
it into vpu.id and vpu.core_id.

[ ... ]

> diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_av1=
_req_lat_if.c b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_av=
1_req_lat_if.c
> index 49d9b4a72387e..154abb42b7999 100644
> --- a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_av1_req_la=
t_if.c
> +++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_av1_req_la=
t_if.c
> @@ -1878,6 +1878,7 @@ static int vdec_av1_slice_init(struct mtk_vcodec_de=
c_ctx *ctx)
>  {
>  	struct vdec_av1_slice_instance *instance;
>  	struct vdec_av1_slice_init_vsi *vsi;
> +	enum mtk_vcodec_fw_type fw_type =3D mtk_vcodec_fw_get_type(ctx->dev->fw=
_handler);
>  	int ret;
> =20
>  	instance =3D kzalloc_obj(*instance);
> @@ -1885,8 +1886,8 @@ static int vdec_av1_slice_init(struct mtk_vcodec_de=
c_ctx *ctx)
>  		return -ENOMEM;
> =20
>  	instance->ctx =3D ctx;
> -	instance->vpu.id =3D SCP_IPI_VDEC_LAT;
> -	instance->vpu.core_id =3D SCP_IPI_VDEC_CORE;
> +	instance->vpu.id =3D mtk_vcodec_fw_get_ipi(fw_type, MTK_VDEC_LAT0);
> +	instance->vpu.core_id =3D mtk_vcodec_fw_get_ipi(fw_type, MTK_VDEC_CORE);
>  	instance->vpu.ctx =3D ctx;
>  	instance->vpu.codec_type =3D ctx->current_codec;

[Severity: Medium]
Can wiring the stateless decoders to VCP expose missing memory ordering
and a data race on vcp->msg_signaled[] in mtk_vcodec_fw_vcp.c?

In commit "media: mediatek: vcodec: add driver to support vcp",
mtk_vcodec_vcp_msg_process_thread() publishes ACK completion with a plain
store to fw->vcp->msg_signaled[obj->id] outside vcp->ipi_mutex, and
mtk_vcodec_vcp_msg_ipi_send() checks *msg_signaled with a plain load on
the fast path of wait_event_interruptible_timeout():

CPU0 (sender)                       CPU1 (vcp_msg_process_thread)
vpu_dec_init()
  vcodec_vpu_send_msg()
    mtk_vcodec_vcp_msg_ipi_send()
      *msg_signaled =3D false;
      mtk_vcp_ipc_send(...)
                                    handler()  /* writes vpu->vsi */
                                    mtk_vcodec_vcp_ipi_unlock(...)
                                    msg_signaled[id] =3D true;
      wait_event_interruptible_timeout(
        *msg_wq, *msg_signaled, ...)
      mutex_unlock(&vcp->ipi_mutex);
  reads vpu->vsi  <-- may see stale NULL

On weakly ordered arm64 SoCs, neither the unlock after handler() nor the
unlock before returning from mtk_vcodec_vcp_msg_ipi_send() provides a
release-acquire pair on msg_signaled, so vpu_dec_init() and
vcodec_vpu_send_msg() can read stale vpu->vsi or vpu->failure.

In addition, if wait_event_interruptible_timeout() times out or aborts
after its five -ERESTARTSYS retries on a pending signal, a late ACK's
plain write to msg_signaled[obj->id] races with the next sender's
*msg_signaled =3D false and can prematurely wake the next request.  Using
smp_store_release() and smp_load_acquire() (or a completion/per-request
synchronization primitive) would order the handler writes and prevent
late ACKs from colliding with subsequent sends.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219093423.2468=
448-1-kyrie.wu@mediatek.com?part=3D4
