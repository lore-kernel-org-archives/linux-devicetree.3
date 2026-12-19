Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673611;
	b=5EtP43zDAoBNwa+504ydOlbecmkrYUmNwxovBc1Vs8bGgvx/U41Fl57+p7Vb+1tjxsFg
	 +JAKJ5sbf698JvZtm3vj+XsBgpnu8TI4p5GLJEkg14IKVjVNdqXwEIpDIZgsCbC3oPFGd
	 hje6rwA64jYylqc0EllzE3k4qRT+deIBXETqieQO8eGOOI84+7VE5z675YJxQFtm04CrN
	 xefrRQF5a8s4KcbagjpPoy7NHuiTDqYo+jZx1P/Nf9roLfi/G/cRY4FvEyY6AB2SCDahK
	 lNFF55diIeqFmkZqHX/8SL+MI8DPCAV0uH0xNcbSUgZMOgOk3Xc4V/KtQwPnuVxdVcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673611;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qYaA+jqPa17xK2BAV9zcIBpcWJ8G6WjWNqaG/VtttMQ=;
	b=S4UqpZpxVw2iPG0i+z6ibxIcfUUPQQhueoGcFcg8VhvDCAkEZb+R+oBeFeVDNERhyoG4
	 CaoTWs9TD5hGmJ8waKngAJ3qtv5s/a8rAOPWp67ikb9HfvbQoNEsOe5jqbX1wo/3fSonJ
	 TKycWtJUPn7/QQ15VpO0h4yjCQ/RvAIoYU+Fro7a/wJrUKYdF88K0nm+zQzfmohyTCzjB
	 jeeiC6ZQDVGQ+McFc/2s7Ob7XeoZCsqS//b5xCkVP9uLK/eDKG/mu4UreV5axG1RkggdC
	 XneHHMpHqGBsthixFybEF0adH88lJIRUbwAPeQ9nJwZh7c5fJr5GGrPZR4s0SV6bULA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FKvUdJ1N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8038F606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 09:46:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FKvUdJ1N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD3AA1F000DA;
	Sat, 19 Dec 2026 09:46:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797673611;
	bh=qYaA+jqPa17xK2BAV9zcIBpcWJ8G6WjWNqaG/VtttMQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FKvUdJ1N454BQ+m1EWJtfwwhtP35GDDJdj3P4golhKLWU/9IHTaDWH+avwKZd6EA0
	 z6j5jlXYEjCbtJ6dB3ovDOPemgzAdY9ND9BvAjFPwoDuIht0NYHlT90S7GSp+6v+ot
	 JQz6Ul5sEkxb7S2JQHz/yUs1bInvElE/0blv1LM193xvhVhEiD/T3kXAMFNbsSeL6x
	 hXek9HVs1ka1iyWGAg2nYVHr+fpnVt1Uos/QX6RIdUgLMsbul8F/P88TVGkBnEOr3e
	 11hfjI8nxapHUCAdUzMyjzSCOQIXa8vD+uofxeL9Ot192wxPOKKaTwoH0LAoJ8nLBl
	 MZcV/JEN5EAdQ==
Message-ID: <sashiko-outbox-279292@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 06/14] media: mediatek: vcodec: add debug
 information
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyrie Wu" <kyrie.wu@mediatek.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261219093423.2468448-7-kyrie.wu@mediatek.com>
References: <20261219093423.2468448-1-kyrie.wu@mediatek.com>
 <20261219093423.2468448-7-kyrie.wu@mediatek.com>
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
Date: Sat, 19 Dec 2026 09:46:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] media: mtk-vcodec: unsynchronized read of
  ctx->is_10bit_bitstream in dbgfs
--

commit 585361c90e2f70d3154d5bfbd7252e9cbbf07838
Author: Kyrie Wu <kyrie.wu@mediatek.com>

media: mediatek: vcodec: add debug information

This commit adds HEVC, AV1, and 10-bit capture format strings to the vcodec
debugfs output, and prints ctx->is_10bit_bitstream alongside the picture
info.

> diff --git a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbg=
fs.c b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c
> index 8528534e41ef4..86a1406a650f0 100644
> --- a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c
> +++ b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c

[ ... ]

> @@ -125,9 +141,10 @@ static ssize_t mtk_vdec_dbgfs_read(struct file *filp=
, char __user *ubuf,
> =20
>  		if (dbgfs_index[MTK_VDEC_DBGFS_PICINFO]) {
>  			curr_len =3D snprintf(buf + used_len, total_len - used_len,
> -					    "\treal(%dx%d)=3D>align(%dx%d)\n",
> +					    "\treal(%dx%d)=3D>align(%dx%d) 10bit(%d)\n",
>  					    ctx->picinfo.pic_w, ctx->picinfo.pic_h,
> -					    ctx->picinfo.buf_w, ctx->picinfo.buf_h);
> +					    ctx->picinfo.buf_w, ctx->picinfo.buf_h,
> +					    ctx->is_10bit_bitstream);
>  			used_len +=3D curr_len;
>  		}

[Severity: Low]
Can this read of ctx->is_10bit_bitstream race with mtk_vdec_s_ctrl()?

mtk_vdec_s_ctrl() sets ctx->is_10bit_bitstream under ctx->ctrl_hdl.lock
without taking dbgfs->dbgfs_lock, while mtk_vdec_dbgfs_read() holds only
dbgfs->dbgfs_lock:

CPU0                              CPU1
mtk_vdec_s_ctrl()
  (holds ctx->ctrl_hdl.lock)
  ctx->is_10bit_bitstream =3D true
                                  mtk_vdec_dbgfs_read()
                                    mutex_lock(&dbgfs->dbgfs_lock)
                                    snprintf(..., ctx->picinfo...,
                                             ctx->is_10bit_bitstream)
                                      <-- data race
  mtk_vcodec_get_pic_info(ctx)

A concurrent debugfs read during stateless header setup causes a data race
(KCSAN) and can print 10bit(1) alongside stale 8-bit picinfo before
mtk_vcodec_get_pic_info() updates it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219093423.2468=
448-1-kyrie.wu@mediatek.com?part=3D6
