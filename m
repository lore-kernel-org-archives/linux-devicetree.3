Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673610;
	b=GtBamUbkUI++a3kOIxMiXy9J+nJqcd/oQcG0nQU5m+Fw0cUi4vwgfaS6kNzg+9kpCUcD
	 i6l7ejVmsDJKuLEUHs/uTvBdqKDwfA/hPiqGipOD8iXDJjIBdVHcVoK8aVZgmioD1HRto
	 JY8YcvQqwTORG9iX6GgzT7KsC0K4z5XWBNUi6b+rklcTuKIjWPZ9b8V82BANmHj6fNgGg
	 brS84sXHDbD0bBcYB/sx520mwUWvGvIfwrIGa4IclBV9rEVGE+aCXq59dcY9YRmTKvohe
	 Z8GjIr+G8H+V1WQcHqRGpqSmDDvoAW2B52ayAZvfAkcjLGAI/NubGEWWA2ml5JR411w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673610;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PuXRhMN7o5u4Uk2ctSoWdMporY8cBBDmWnhcZhU1s+s=;
	b=hYhEoZ7uDwqbNLviKjqHBjcBUPqrYreY2d7AH7qUNWQqr0480q2bfIN5rHqpuWeAwGq7
	 h6CIfRD8U+T0GqVnkTHWLEEgPBgr0mx27wQ+1VziFJ5EY4q5hGVcTe3eIUc+mGj22U+7+
	 C6THsljSCyHp9rMJpK1JiLj3bv16SgBwxp9Klq18f1f2i6FT7wxpf2mZpTjLUybvSDseX
	 +3P3wTYT2yBQ0QC7ganFSnL0pLcpovq2mVc3cZUHzNEbFXT0qBky5ILCtbEKSXQRLsT9o
	 LRZvQFjy9KdopLgBCnU+LzRjAnfXFW9n+nxDzu9Ayys18LWMZy03nlLygOrw9MDe5nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TOmN6P4O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87220606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 09:46:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TOmN6P4O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DCF01F000D9;
	Sat, 19 Dec 2026 09:46:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797673610;
	bh=PuXRhMN7o5u4Uk2ctSoWdMporY8cBBDmWnhcZhU1s+s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TOmN6P4ORxIrKufmRGWZgFu8xw1raYwaLsVCLYvG3wBjgkzBMi+ya4nnDGJafBz5b
	 1b1UgRmo0pBrbaAwQbAHK0kFbMPt9bBj3PgmMyunsxCSUc8uGoe95+ishSSGDtGXyC
	 inZTWMmZUWIh57fT9y68U5JnrR/dhm/AoGnbSOiPqg3o2H/hs6RYpuMLuYTQe14zyi
	 +iHwo4A7JfUhWc/oPhLo4EuFbtuxKeU0HLMRNwKal1j130gwPM5gl8OuPhTw7wBA+Y
	 0eiLccGw5MEZ0t6cZh1ucRMAXkEbnrUhLWyIMVBLl+iAlbUWu8ybheInB63TWvXsXj
	 SpJiofZ7SiCgw==
Message-ID: <sashiko-outbox-279291@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 07/14] media: mediatek: vcodec: send share memory
 address to vcp
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyrie Wu" <kyrie.wu@mediatek.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261219093423.2468448-8-kyrie.wu@mediatek.com>
References: <20261219093423.2468448-1-kyrie.wu@mediatek.com>
 <20261219093423.2468448-8-kyrie.wu@mediatek.com>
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
Date: Sat, 19 Dec 2026 09:46:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] media: mtk-vcodec: vpu_dec_init() bypasses opaque mtk_vcodec_fw
  API
--

commit 6233b9f887ff13eaf0cca53ddf00cab99d2d060a
Author: Kyrie Wu <kyrie.wu@mediatek.com>

media: mediatek: vcodec: send share memory address to vcp

This commit adds a shared_iova field to struct vdec_ap_ipi_init and sends
the VCP shared memory IOVA address during decoder initialization when using
the VCP firmware architecture.

> diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.c=
 b/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.c
> index cdb673e6b4770..50f1e1613b6b1 100644
> --- a/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.c
> +++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.c

[ ... ]

> @@ -236,10 +239,14 @@ int vpu_dec_init(struct vdec_vpu_inst *vpu)
>  	msg.msg_id =3D AP_IPIMSG_DEC_INIT;
>  	msg.ap_inst_addr =3D (unsigned long)vpu;
>  	msg.codec_type =3D vpu->codec_type;
> +	if (mtk_vcodec_fw_get_type(vpu->ctx->dev->fw_handler) =3D=3D VCP) {
> +		msg.shared_iova =3D vpu->ctx->dev->fw_handler->vcp->iova_addr;
> +		msg_size =3D sizeof(msg);
> +	}

[Severity: Low]
Should vpu_dec_init() retrieve the shared IOVA through an mtk_vcodec_fw
helper instead of dereferencing fw_handler->vcp->iova_addr directly?

common/mtk_vcodec_fw.h treats struct mtk_vcodec_fw as an opaque handle
accessed via exported helpers like mtk_vcodec_fw_get_type(), while
struct mtk_vcodec_fw and struct mtk_vcp are private to mtk-vcodec-common.
Reaching into fw_handler->vcp couples mtk-vcodec-dec to those layouts.

Adding an exported helper in common/mtk_vcodec_fw.c (or an
mtk_vcodec_fw_ops callback) would keep the firmware abstraction intact.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219093423.2468=
448-1-kyrie.wu@mediatek.com?part=3D7
