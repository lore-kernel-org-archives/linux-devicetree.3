Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153549;
	b=x8kGa3dfBS5NGkSj2p08o5j53AVZ0Y+HWfVaM6dEYn981bpXEqjBb9u04VjoEzMHPc7l
	 AB6wy5Yeh6zIE6LIYM3l7mtF2oiQrHOa0BlGIRe50g/2n9AgqhHK9yexy07mcIsckGCMu
	 LFv/z2YgiJx9IXde8jfT3hkYAAAcfvb3PvokQf+H97oUMRLT4vC0+MPZAHqNnOrrjh6l/
	 ASOtQ1GaK3HrGbP5VANDQnTLZbgdlspm87T1TNZgpqjYi5cP9sNMUCgwWeFnLXLJevYs9
	 2Rl1UpQ29Y5KuqFnzGwcszplZ3ojge3kudzg2cR6r7cCnmuQ/FnFTiBjFG6OW1QSp8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153549;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OTwhmPQ/UNZgw7cAij5VPaCpvq5dqVzOcx9nsVXnyh0=;
	b=OYUyIWpVupbEnbXIOxWMapT348tyBVbLxVIxotsntIp6a3yNGjG9CZxjoFeroq5VvY4n
	 vSsyf/XSW1BMtwT3WKK75MbQyl+Lmq2PECQhvtit8t02mfVtD3IAMf+9MeH5buTgNKR5Y
	 B4v7l/Zh/GQY6XVcX8jCgmb3a9FKlb1Ww1sCnnFgcQOCIoO0gAxo+QFTOxg9MCQdvlRo5
	 /VV4TVDYuBKiqb++WJLeVLL4jeuJV/cljeDQvvbPBZmAffR5cwO/eGZytQy/fdCxmKvsn
	 5yvgNZ93+rPwSZAAnsWSki7+Tx2BI9HdwVbBQGMuSJ36ksRxVGf9Hdemy7YuTdJGoVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B5Mr2+JL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38817606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 09:19:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B5Mr2+JL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE7631F00936;
	Sun, 13 Dec 2026 09:19:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797153549;
	bh=OTwhmPQ/UNZgw7cAij5VPaCpvq5dqVzOcx9nsVXnyh0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B5Mr2+JLwsTt9Ylw6IWFVseEyTzfkLcTJS8eptqqizJ/R4EOgBy/dqjXQH8lnerfM
	 a/vTWE3QUyJKnLjTj9m2JvmM7qL05gS7U4B0stTxMRQ9XDyTEBoTiGBuZK0xb53TwF
	 QfB68mH+YI37swbhHfo4zm13Oyei4apUyUR7baobyDVrACaI+u4WX9teEWFWFDLKHV
	 veRewNzys2C8fZvwYUB4WmKPGDThd3v4WGSkap4uNJZPu4g1SFIN4kFvKjrPQzUEmr
	 ybutr2ZP/03K654/ISWux3DRoWShAATw3RmHAKXrdv2NQalTevNVp4vU3aCSkLKMyQ
	 p48uBvh7ncdzA==
Message-ID: <sashiko-outbox-266533@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] memory: mtk-smi: Add MT6983 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-aries-iommu-v1-3-707362ad3b10@yahoo.com>
References: <20261213-aries-iommu-v1-0-707362ad3b10@yahoo.com>
 <20261213-aries-iommu-v1-3-707362ad3b10@yahoo.com>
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
Date: Sun, 13 Dec 2026 09:19:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] memory: mtk-smi: MT6983 sub-common omits required gals1 clock
--

commit 1d41c32d6609f6c923f1c224411d02a2531347ff
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

memory: mtk-smi: Add MT6983 support

This commit adds MT6983 (Dimensity 9000) SMI LARB, common, and sub-common
platform data and OF match table entries to mtk-smi.

> diff --git a/drivers/memory/mtk-smi.c b/drivers/memory/mtk-smi.c
> index 5b3c6ecb27ae6..f006d40711700 100644
> --- a/drivers/memory/mtk-smi.c
> +++ b/drivers/memory/mtk-smi.c

[ ... ]

> @@ -1047,6 +1073,10 @@ static const struct of_device_id mtk_smi_common_of=
_ids[] =3D {
>  	{.compatible =3D "mediatek,mt6795-smi-common", .data =3D &mtk_smi_commo=
n_mt6795},
>  	{.compatible =3D "mediatek,mt6797-smi-common", .data =3D &mtk_smi_commo=
n_mt6797},
>  	{.compatible =3D "mediatek,mt6893-smi-common", .data =3D &mtk_smi_commo=
n_mt6893},
> +	{.compatible =3D "mediatek,mt6983-smi-common", .data =3D &mtk_smi_commo=
n_gen2},
> +	{.compatible =3D "mediatek,mt6983-smi-common-disp", .data =3D &mtk_smi_=
common_mt6983_disp},
> +	{.compatible =3D "mediatek,mt6983-smi-common-mdp", .data =3D &mtk_smi_c=
ommon_mt6983_mdp},
> +	{.compatible =3D "mediatek,mt6983-smi-sub-common", .data =3D &mtk_smi_s=
ub_common_mt8195},

[Severity: High]
Does reusing mtk_smi_sub_common_mt8195 omit the required gals1 clock for
mediatek,mt6983-smi-sub-common?

Commit "dt-bindings: memory: mediatek: smi: Add MT6983" requires four clocks
(apb, smi, gals0, gals1) for mediatek,mt6983-smi-sub-common.  With
MTK_SMI_GEN2_SUB_COMM and has_gals =3D true, mtk_smi_common_probe() only
requests MTK_SMI_SUB_COM_GALS_REQ_CLK_NR (3) clocks and zero optional clock=
s.

As a result, gals1 is never acquired or enabled in mtk_smi_common_resume(),
allowing it to remain disabled or be gated by clk_disable_unused() and
stalling transfers through the sub-common.

Conversely, if MT6983 sub-commons have no GALS clocks as the binding commit
message suggests, reusing mtk_smi_sub_common_mt8195 with has_gals =3D true
will fail mtk_smi_common_probe() with -ENOENT when requesting gals0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-iomm=
u-v1-0-707362ad3b10@yahoo.com?part=3D3
