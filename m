Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797926567;
	b=ZPSzQld7ElbjNhWW1hvsWnYX5hpGC4EnYhoYEUJ7/Zri36YlTWLLfUv/WhGWZXUcMCoG
	 TeaWHfRdzTnJBfEa64522y6K9HBPlFEuaeuoeRUtOUSvu63Bm1w6ncEHGnrhbBWKn9eX7
	 rBjjOyc3UCCbH3zEysVhqZ+fmo7cuOnJNjxwNcbJEX27w9tOh4oCLr//1YTI9GbPAwH/w
	 JIvrVxRyLjTXtIBet0Ajkr/bF4PDwIebjylpgVOVP6ar7H2C+ufam5aoMvYIX3GNLwpDr
	 1EOyaGa53sDeJ9yqHINn9TXtRChqf1nAju6HzLhNr00Xj9ak9e1MhejQKj9QNuoQ6KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797926567;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kphS5dDWfXb5+2VnTCjCzaEPzwuWQ5lkmMLkbVIpUb4=;
	b=UhZcZj0L9WX4l3CCYc4mfiVAMu5Fkq5fIS82RzqZtf4HOV0DO4a2hojfAOZQsuILTztP
	 HT8J5I2pdUt4uyFQsOti6EKdseave7FkTXSAnorazxrr5eOPCm30QTFAcLIz3TG+sMPb2
	 9IPMSkrocnYZbJaX54eihz8PyhC2SVmPexPvAowz4SssR3i5TumZKK+XReXFJTmKeubml
	 jROjDPOP8eS2ThTh4Si1739r/j9eZSldqNhdA7NzeBdv1I14ABGl63Bp5vz35FwfTOhgY
	 JCmdiZ6gGhBbTDWmWvcvxqbMu18iCSOZE89+aumK9dQpL11uvuu1AFUv8pcV+jfdtvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M7aMAiQR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E82606A333
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:02:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M7aMAiQR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9C681F000D9;
	Tue, 22 Dec 2026 08:02:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797926567;
	bh=kphS5dDWfXb5+2VnTCjCzaEPzwuWQ5lkmMLkbVIpUb4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M7aMAiQReFFMJcpwbPDDoUnQ0vtq0etWCR5wyMspdGe5x/afGFulmT5EOfgM6I3uX
	 fRYvshiHaMZiMJiTvkWn5uFLcdXRkMTLj9jRrtWMRtebUOii8/3RCS8b9UqvoO+vfA
	 AAIIEtOGpIQyVdmBcgGavq1Aa2JgxHypjrDNHHHxqDxfXSozut0hYwoA2EH1KM/ioH
	 7oQtihsNhwBg5X9KKTXwowskIuwkD2Lxcfan1e0ZHiVkreFha7eC7sbm30dYENmsKx
	 dkvo785HJbu4UFGAocq4/YfUDgZzYoRyNLWQt1Yhnk7ewM6hke9tux3RTIPRN+w7x8
	 m2BE2z+ss6otQ==
Message-ID: <sashiko-outbox-283953@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v21 07/13] media: mediatek: jpeg: fix resolution change
 event handling in decoder
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyrie Wu" <kyrie.wu@mediatek.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261222074704.2813744-8-kyrie.wu@mediatek.com>
References: <20261222074704.2813744-1-kyrie.wu@mediatek.com>
 <20261222074704.2813744-8-kyrie.wu@mediatek.com>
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
Date: Tue, 22 Dec 2026 08:02:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] media: mediatek: jpeg: infinite workqueue spin loop in
  mtk_jpegdec_worker()
--

commit 62a3b54301bd499b191c865be0cbf7b3c15f7642
Author: Kyrie Wu <kyrie.wu@mediatek.com>

media: mediatek: jpeg: fix resolution change event handling in decoder

This commit checks for MTK_JPEG_SOURCE_CHANGE before comparing resolutions
in mtk_jpegdec_worker() and updates ctx->state before queuing the source
change event.

> diff --git a/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c b/drive=
rs/media/platform/mediatek/jpeg/mtk_jpeg_core.c
> index bcf8745ca1d81..199d158285d4e 100644
> --- a/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c
> +++ b/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c
> @@ -1750,10 +1750,13 @@ static void mtk_jpegdec_worker(struct work_struct=
 *work)
>  	v4l2_m2m_buf_copy_metadata(src_buf, dst_buf);
>  	jpeg_src_buf =3D mtk_jpeg_vb2_to_srcbuf(&src_buf->vb2_buf);
> =20
> +	if (ctx->state =3D=3D MTK_JPEG_SOURCE_CHANGE)
> +		goto getbuf_fail;
> +
>  	if (mtk_jpeg_check_resolution_change(ctx,
>  					     &jpeg_src_buf->dec_param)) {
> -		mtk_jpeg_queue_src_chg_event(ctx);
>  		ctx->state =3D MTK_JPEG_SOURCE_CHANGE;
> +		mtk_jpeg_queue_src_chg_event(ctx);
>  		goto getbuf_fail;
>  	}

[Severity: High]
Can jumping to getbuf_fail here put mtk_jpegdec_worker() into an infinite
spin loop?

At getbuf_fail, src_buf and dst_buf remain on the M2M ready queues when
v4l2_m2m_job_finish() runs.  Because mtk_jpeg_multicore_dec_m2m_ops omits
.job_ready, __v4l2_m2m_try_queue() immediately re-queues the context and
reschedules ctx->jpeg_work.

The new MTK_JPEG_SOURCE_CHANGE check also introduces this regression on the
first frame when the capture queue is already streaming, because
mtk_jpeg_dec_buf_queue() sets MTK_JPEG_SOURCE_CHANGE after updating the
queue format.

The worker then spins until VIDIOC_STREAMOFF or close, starving other
contexts sharing the ordered jpeg->workqueue.  Wiring .job_ready to
mtk_jpeg_dec_job_ready in mtk_jpeg_multicore_dec_m2m_ops would pause
scheduling whenever ctx->state is not MTK_JPEG_RUNNING.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222074704.2813=
744-1-kyrie.wu@mediatek.com?part=3D7
