Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673739;
	b=FCU3LCk79LnnycuRsQBIKfTt4CwvkVs42cLH1bDhyHxrTA9sQBuxwLX68Bk5FCUYW28c
	 6VZ3gg0qESFaMKiM0+52YwlvqSdSu6VztrS4ob1+0sxPAhXuGbKY1MrbE7YMj+rYWe/IO
	 fx2t33jEMub+uI1FPziY2mzYtJnLoq66DoaBewqyZw1BZTpOlnX4VggPeETHYdilr+4KF
	 X2wvNZuUmrRnEtukcOTaJT3Ia+lGreILMLfigIpaBDravV18CohrYCrm8cSpv+3/K1/Vf
	 +Uze6ht/15zVMZ3jbi7bQgL7mL41C0Rr40bWSmBFoCEnuDQ6Dk9W+Ysmzn/m7tm96rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673739;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CeACwtcUeyaFjL+qIPHC35boSYQTdWCtTPNJjU+UKGY=;
	b=tOzfgNY46Q8YIN20W9+VmtOs5O3K154ZFUh2tH4r4AmeRH9H5xmvAX73DOJtdLgF3EAU
	 qQmB5mpisGOwZLc/vV5bb5Z9ALwRitZFMhU2me+K7c5prbhGl7ol4WOBCWbTISVodrCs3
	 TEBkpBfGwyuM4vswajch8Yosrop73XFImd3RSkgU9u0C9LbarSmPQIG3hPgAE+01tQhbK
	 DWWtIWVUR1mnHhZaMkEi/2XOeReUHKJPtnCvNvF3+ZXfZqEDIlSM96Ier28dG4JsjwYJI
	 YzhRR6gknmeehg3wYnXP3CkinvdNlcBV/dnd2X0819s0kye8/GqICPvazl8V9tXbQQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sm0MXf4K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D954606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 09:48:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sm0MXf4K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9E551F000D9;
	Sat, 19 Dec 2026 09:48:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797673739;
	bh=CeACwtcUeyaFjL+qIPHC35boSYQTdWCtTPNJjU+UKGY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Sm0MXf4KCQ6fTeRNBdLG7lZzxBQ9fv5qEmdyRpvE410I4+9fe59BohVjfKRE5RR6O
	 MaqlLYBXq/YK5vKOzYmUw4UxSZXMLNzacxWR/UynjghqNFMdRQEG1fyUkglILgoIMc
	 sNe7ePHGt8A3U50DHe0fw7Beqm3jBY7HMWPaH1hhp/Muu3ZOUb+d/uZALsA6Nr1Sir
	 74gVTz6WcgQWpOef9+mU6gweKTXEg6URdB6sB7NEXOER3f7D7rfd2ZIYS6zEzVMe3F
	 ui/vLaLaa1PLgdFy3LNEP1ClwpRg06I2Ms22sojsWDaDSYqLrltP3od5hnBPJKRhvF
	 T62IDKhUS0YVA==
Message-ID: <sashiko-outbox-279293@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 09/14] media: mediatek: vcodec: add decoder
 compatible to support mt8196
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyrie Wu" <kyrie.wu@mediatek.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261219093423.2468448-10-kyrie.wu@mediatek.com>
References: <20261219093423.2468448-1-kyrie.wu@mediatek.com>
 <20261219093423.2468448-10-kyrie.wu@mediatek.com>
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
Date: Sat, 19 Dec 2026 09:48:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] media: mediatek: vcodec: missing ordering and race on vcp
  msg_signaled
--

commit 9af8cca181f41d5a6b6e78473150fbefdcb90a8e
Author: Kyrie Wu <kyrie.wu@mediatek.com>

media: mediatek: vcodec: add decoder compatible to support mt8196

This commit adds the mediatek,mt8196-vcodec-dec compatible string and
MTK_VDEC_MT8196 chip identifier, using mtk_lat_sig_core_pdata for
platform data initialization.

> diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_de=
c_drv.c b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv=
.c
> index d4b3f5283f99f..25adf181c8af0 100644
> --- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c
> +++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c

[ ... ]

> @@ -562,6 +564,10 @@ static const struct of_device_id mtk_vcodec_match[] =
=3D {
>  		.compatible =3D "mediatek,mt8188-vcodec-dec",
>  		.data =3D &mtk_lat_sig_core_pdata,
>  	},
> +	{
> +		.compatible =3D "mediatek,mt8196-vcodec-dec",
> +		.data =3D &mtk_lat_sig_core_pdata,
> +	},
>  	{},
>  };

[Severity: High]
Does binding mediatek,mt8196-vcodec-dec expose missing memory ordering and
a data race on msg_signaled[] in the VCP firmware backend?

On ARM64, mtk_vcodec_vcp_msg_process_thread() publishes completion with a
plain store after mtk_vcodec_vcp_ipi_unlock(), and
mtk_vcodec_vcp_msg_ipi_send() checks *msg_signaled on the fast path of
wait_event_interruptible_timeout() without an acquire barrier:

drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw_vcp.c:
mtk_vcodec_vcp_msg_process_thread() {
	...
	handler(msg, obj->len, fw->vcp->ipi_desc[obj->id].priv);
	mtk_vcodec_vcp_ipi_unlock(fw->vcp, obj->id);

	fw->vcp->msg_signaled[obj->id] =3D true;
	wake_up(&fw->vcp->msg_wq[obj->id]);
	...
}

Because mutex_unlock() does not stop the following store from reordering
ahead of handler() writes, and the wait_event fast path does a plain load,
vcodec_vpu_send_msg() and vpu_dec_init() can read stale vpu->failure or a
stale NULL vpu->vsi and trigger a NULL pointer dereference.

In addition, mtk_vcodec_vcp_msg_process_thread() sets msg_signaled[]
without holding vcp->ipi_mutex.  After an IPI times out or exits on
-ERESTARTSYS, a delayed ACK can race with the next sender:

CPU0                              CPU1
mtk_vcodec_vcp_msg_ipi_send()     mtk_vcodec_vcp_msg_process_thread()
  mutex_lock(&vcp->ipi_mutex)
  *msg_signaled =3D false
  mtk_vcp_ipc_send(...)
                                    handler(...)  /* delayed ACK */
                                    msg_signaled[id] =3D true  <-- data race
  wait_event_interruptible_timeout(
    *msg_wq, *msg_signaled, ...)  <-- wakes early on stale ACK

Using struct completion or paired smp_store_release()/smp_load_acquire()
with transaction matching would close both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219093423.2468=
448-1-kyrie.wu@mediatek.com?part=3D9
