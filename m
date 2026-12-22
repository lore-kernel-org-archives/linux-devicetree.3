Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797926551;
	b=kJ+5erdgnPwYy56JAjfe+IUGUyehNIGpgxI0caZNryEKHjX3UuBrqasuma54xb4HdLi5
	 akYjcE6s7lsFzP0SmtHd3ngSW1wWuAtRdnk4jxjGHeIW9u73L/mY1HNmupnkfZxrjd2zh
	 HeaLWZSN1s4yI9eqw3KVPAYdhVc4zuF2Wx2axUBVFAJS3UV90e1VLEJm6q3XGq/cY9fdU
	 3MrbAtHf4wWs0Mls+oGbEBOIwwaUtHijmt7TIOeBtpp9gQToyZChHqTYHxv/KLKSS+yVp
	 tZDbo1hRhIqaFR8C6fVHWzcZ+tmA7njbpsszx/BWPcKhJzsOqVDheUaILmhIRKgrc3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797926551;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=85LmieebuNTq7lhpUcH+AbUzLCKanR9u2FQYxx1vG7E=;
	b=2STHug2vY+MP+6xBWW5ImWy9+CXQsgh1llUE0vyCvzedBsuNyI5H1XriDwP0DY/7HOX9
	 Ed1iuTZ/p+RByKjoaqICZNOoHICuEnSSz8++NLZu/RX/078DWTdxpwm6HQdkxwMkA8hlQ
	 p+lVdFynNILfLUW5S4G1qbYGIqgJQ5qtRrlscdiR60eblaYrkAd/l9dpbfxhSBqtxnqaD
	 6DCNoHR84szZx1M5KHfAODFx//L7OW22vpHrPrDR4sMJZt4wMhxzwG9IaoOW2AMPPKcOD
	 2Q951ipU73lktCJbDjfkNsNwFdB3fwLmf0VtjWk+OCr3pfDWUIsQV+6I4P13oxnJC1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=To6RPTUG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C25E2606A333
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:02:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=To6RPTUG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A7141F000D9;
	Tue, 22 Dec 2026 08:02:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797926551;
	bh=85LmieebuNTq7lhpUcH+AbUzLCKanR9u2FQYxx1vG7E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=To6RPTUGQ18I718bQX1mZfc8PhTCTcuxNT6UllZT9EkTp1jNggcREslmHNKvA1Idy
	 QbVgXwwyZjarSxk5yO/s0fiPboht2Ugj7lJZTau6gmPGLQ1QAjPaHzL6A/mIDRLCRm
	 r9LmuFPFUI6L0DpJ1eSQcuh6HEWWGr8e82MmG+o8o9BdX7SnsHG9CNySzGYkwfSX+i
	 6Wfl1vzz8ZTxroa3JsQzOaW3KUdG+SlWumuyJCbfMQeBGbdcG/I7uKNPy40zigsYXL
	 RYcvmhKDauYsXEb4pLBaNn1+0YWGqNbUrNwtv7lKcgQ10DNsVx4d0jf2rnEKlW+meM
	 i85elEeZ6bHZg==
Message-ID: <sashiko-outbox-283952@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v21 04/13] media: mediatek: jpeg: Fix buffer completion
 on multi-core streaming stop
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyrie Wu" <kyrie.wu@mediatek.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261222074704.2813744-5-kyrie.wu@mediatek.com>
References: <20261222074704.2813744-1-kyrie.wu@mediatek.com>
 <20261222074704.2813744-5-kyrie.wu@mediatek.com>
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
Date: Tue, 22 Dec 2026 08:02:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] media: mtk-jpeg: early HW release in timeout_work hangs
  stop_streaming()
- [Medium] media: mtk-jpeg: jpeg->lock held across
  vb2_wait_for_all_buffers()
--

commit 14b5db1b20aa4e6a87a1d464ce90aac9a25bcde3
Author: Kyrie Wu <kyrie.wu@mediatek.com>

media: mediatek: jpeg: Fix buffer completion on multi-core streaming stop

This commit adds vb2_wait_for_all_buffers() calls in
mtk_jpeg_enc_stop_streaming() and mtk_jpeg_dec_stop_streaming() for
multi-core variants, and moves the buffer removal loop earlier in
mtk_jpeg_dec_stop_streaming().

> diff --git a/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c b/drive=
rs/media/platform/mediatek/jpeg/mtk_jpeg_core.c
> index 16798b2c7ea13..6386f90042864 100644
> --- a/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c
> +++ b/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c
> @@ -850,22 +850,33 @@ static struct vb2_v4l2_buffer *mtk_jpeg_buf_remove(=
struct mtk_jpeg_ctx *ctx,
>  static void mtk_jpeg_enc_stop_streaming(struct vb2_queue *q)
>  {
>  	struct mtk_jpeg_ctx *ctx =3D vb2_get_drv_priv(q);
> +	struct mtk_jpeg_dev *jpeg =3D ctx->jpeg;
>  	struct vb2_v4l2_buffer *vb;
> =20
>  	while ((vb =3D mtk_jpeg_buf_remove(ctx, q->type)))
>  		v4l2_m2m_buf_done(vb, VB2_BUF_STATE_ERROR);
> +
> +	if (jpeg->variant->multi_core)
> +		vb2_wait_for_all_buffers(q);
>  }

[Severity: Medium]
Does calling vb2_wait_for_all_buffers() here (and in
mtk_jpeg_dec_stop_streaming() below) stall every other context sharing
the multi-core JPEG device?

mtk_jpeg_queue_init() binds every context's queues to the device-wide
&jpeg->lock mutex, which __video_do_ioctl() and mtk_jpeg_release() hold
across stop_streaming().  vb2_wait_for_all_buffers() sleeps in
wait_event() without dropping q->lock.

While one context waits on VIDIOC_STREAMOFF or close() for in-flight
frames (up to MTK_JPEG_HW_TIMEOUT_MSEC), all other contexts are blocked
from issuing V4L2 ioctls, open(), or close(), starving idle cores.

Using a per-context queue mutex instead of the device-wide jpeg->lock
would avoid stalling unrelated contexts.

> =20
>  static void mtk_jpeg_dec_stop_streaming(struct vb2_queue *q)
>  {
>  	struct mtk_jpeg_ctx *ctx =3D vb2_get_drv_priv(q);
> +	struct mtk_jpeg_dev *jpeg =3D ctx->jpeg;
>  	struct vb2_v4l2_buffer *vb;
> =20
> +	while ((vb =3D mtk_jpeg_buf_remove(ctx, q->type)))
> +		v4l2_m2m_buf_done(vb, VB2_BUF_STATE_ERROR);
> +
>  	/*
>  	 * STREAMOFF is an acknowledgment for source change event.
>  	 * Before STREAMOFF, we still have to return the old resolution and
>  	 * subsampling. Update capture queue when the stream is off.
>  	 */
> +	if (jpeg->variant->multi_core)
> +		vb2_wait_for_all_buffers(q);

[Severity: High]
Can vb2_wait_for_all_buffers() here (and in
mtk_jpeg_enc_stop_streaming() above) hang forever and deadlock the
entire video device after a hardware timeout?

In both mtk_jpegdec_timeout_work() (mtk_jpeg_dec_hw.c) and
mtk_jpegenc_timeout_work() (mtk_jpeg_enc_hw.c), the core is marked
MTK_JPEG_HW_IDLE (without master_jpeg->hw_lock) and master_jpeg->hw_wq
is woken before mtk_jpegdec_put_buf() / mtk_jpegenc_put_buf() reads
cjpeg->hw_param:

CPU0                                 CPU1
mtk_jpegdec_timeout_work()
  cjpeg->hw_state =3D MTK_JPEG_HW_IDLE
  atomic_inc(&master_jpeg->hw_rdy)
  wake_up(&master_jpeg->hw_wq)
                                     mtk_jpegdec_worker()
                                       mtk_jpegdec_get_hw()
                                       mtk_jpegdec_set_hw_param()
                                         /* overwrites cjpeg->hw_param */
  v4l2_m2m_buf_done(src_buf, ...)
  mtk_jpegdec_put_buf(cjpeg)         <-- reads ctx2's hw_param

CPU0 then completes ctx2's active capture buffer while DMA is still
writing to it, and never calls v4l2_m2m_buf_done() on ctx1's timed-out
dst_buffer.

Because ctx1's owned_by_drv_count never drops to zero, this new
uninterruptible wait_event() in vb2_wait_for_all_buffers() blocks
forever while holding device-wide &jpeg->lock, permanently wedging the
device for all users.

Completing the buffer before releasing the core and waking hw_wq in
mtk_jpegdec_timeout_work() and mtk_jpegenc_timeout_work() would prevent
the lost buffer and hang.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222074704.2813=
744-1-kyrie.wu@mediatek.com?part=3D4
