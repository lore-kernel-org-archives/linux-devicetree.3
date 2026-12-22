Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797926374;
	b=zHbN1wuIme5voHXCExbu+ZOQ7EHsxhC3dgBFEca5mON0PDoAvB01BvpSrk2W9tg1BqLp
	 9pB/zI2XnUt8T3+U+zdDWdOlSr+8ky98AYVpzmZ8p7ENucFa0r4TvqHBvr0mS+oKFch6Y
	 mzdFvJ/VEDgjMmVr9AntkejQYtXV04BjKWqV0Up+gSj/MyhLrxuQKAeIF7bW48yzob5sJ
	 yHzKhLYis1wqN/rOO2qwxLvnRcnD/b5VDC7uMXaFiuknUuWe7M+hWtj0bMar9p0cSwPKo
	 hiDJrrGJhj2oYr42GPBvDPDrRuuFTWl74+gcAL8UajNfd7ke+lXWzKh5fEutOZQ9DLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797926374;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oWyEhhCpbiONlkKjLXBoELv+Vx6Rt9H3ysy2tmAdmrA=;
	b=zvBfngFfOZzscpl3Bf4CQrTKXEK4RjaA+VkmACz75bBJ+mqpff6igDyUm5oTbAIuHuFI
	 gDCm4FVSVaKP6Npe4kp/ATpb9uRr7If6oI03leKp025/akqQM9LDV8U/TeWLF/s3qYL5M
	 JZXoWPfNubejH60BXbFJd8iZm8lcv1bdk92BZjEYnBhUebUcetMo8cK0GnJuBCNJZEhq3
	 pT0U7tSDEbh8vY1KZp28aARlZbC+dMbkviWEK12LIUDwICtwOBWOIKSYR5obMS1KIbH/m
	 cC5/6RLrmncX9X4811HX7Js7TYtKo7FRCRrMDAiDTL8D9s96kXuv6QIqKrGL3qpvjww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aPZUpCiJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0077F606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 07:59:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aPZUpCiJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F69A1F000D9;
	Tue, 22 Dec 2026 07:59:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797926373;
	bh=oWyEhhCpbiONlkKjLXBoELv+Vx6Rt9H3ysy2tmAdmrA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aPZUpCiJH8VIdleD7jvPJY7l615MaG/mCCcu5OFx5QuGFz/7mBZsYb1W/601j7+9c
	 vgjINdIkX4wNYCN10ZifNnSYHqlbspmy1XeXcc/Iw2T9BfwBb5OLg18fYOs3eIT5nR
	 dN5EyJb7h/cetnX0NVJgkKGvH4S4GF6qNI5qUxzB4E7ZyFOIgRg1Ng8pPPM5U7bF+c
	 sdTG1hBMdVLVu9asvtMj1w61hWrKkJMbagshtSXCCHxzfcRQgspxOdYigMHMDFN7fc
	 Y7Q9R6iu1JqG+mO+G/X/PMrhy7NC9bTC6TtWnQ5npdlTNi+Eqi6MtoyWhDvZqz2zen
	 9v5WuiCo4jBJQ==
Message-ID: <sashiko-outbox-283945@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v21 01/13] media: mediatek: jpeg: fix jpeg cores'
 amounts setting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyrie Wu" <kyrie.wu@mediatek.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261222074704.2813744-2-kyrie.wu@mediatek.com>
References: <20261222074704.2813744-1-kyrie.wu@mediatek.com>
 <20261222074704.2813744-2-kyrie.wu@mediatek.com>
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
Date: Tue, 22 Dec 2026 07:59:32 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] media: mediatek: jpeg: mtk_jpeg_probe() populates children
  before checks
- [High] media: mediatek: jpeg: NULL deref in get_hw() when max_hw_count
  > probed
- [High] media: mediatek: jpeg: missing child driver teardown for hw_rdy
  and slots
- [High] media: mediatek: jpeg: unsynchronized child probe race and NULL
  dereference
- [High] media: mediatek: jpeg: missing hw_wq wakeup, zero-core hang,
  and retry spin
- [Medium] media: mediatek: jpeg: missing num_child =3D=3D 0 check causes
  enc worker hang
- [Low] media: mediatek: jpeg: commit message omits hw_rdy behavioral
  change
--

commit 5a6a278a3639dd6973dabd07fe7f0a2a11ef316a
Author: Kyrie Wu <kyrie.wu@mediatek.com>

> media: mediatek: jpeg: fix jpeg cores' amounts setting
>
> Different ICs have different amounts of cores,
> use a variable to set the cores' amounts.
>
> Fixes: 934e8bccac95 ("mtk-jpegenc: support jpegenc multi-hardware")
> Fixes: 0fa49df4222f ("media: mtk-jpegdec: support jpegdec multi-hardware")
> Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
> Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collab=
ora.com>

[Severity: Low]
Should the commit message describe the hw_rdy accounting change?  Besides
introducing max_hw_count and rejecting num_child > hw_max, this patch
initializes jpeg->hw_rdy to 0 and increments it from each child core's
probe, changing runtime behavior when child probes defer or fail.

> diff --git a/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c b/drive=
rs/media/platform/mediatek/jpeg/mtk_jpeg_core.c
> index e01dd4d80722c..3caee184ff5ed 100644
> --- a/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c
> +++ b/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c

[ ... ]

> @@ -1325,7 +1327,14 @@ static int mtk_jpeg_probe(struct platform_device *=
pdev)
>  		for_each_child_of_node(pdev->dev.of_node, child)
>  			num_child++;
> =20
> -		atomic_set(&jpeg->hw_rdy, num_child);
> +		hw_max =3D jpeg->variant->cap_q_default_fourcc =3D=3D V4L2_PIX_FMT_JPE=
G ?
> +			 MTK_JPEGENC_HW_MAX : MTK_JPEGDEC_HW_MAX;
> +		if (num_child > hw_max)
> +			return dev_err_probe(jpeg->dev, -EINVAL,
> +					     "Too many JPEG cores: %d (max %d)\n",
> +					     num_child, hw_max);

[Severity: Medium]
Should this also reject num_child =3D=3D 0?

With zero DT child nodes, max_hw_count and hw_rdy stay 0 while /dev/videoX
is still registered.  An encode job then sleeps forever in
mtk_jpegenc_worker()'s timeout-less wait_event_interruptible(), which hangs
cancel_work_sync(&ctx->jpeg_work) in mtk_jpeg_release() on close.

> +
> +		jpeg->max_hw_count =3D num_child;
>  		atomic_set(&jpeg->hw_index, 0);

[Severity: High]
Does running devm_of_platform_populate() earlier in mtk_jpeg_probe() allow
out-of-bounds writes into struct mtk_jpeg_dev and corrupt hw_index?

When child drivers are already registered (as in modular builds),
devm_of_platform_populate() synchronously runs mtk_jpegdec_hw_probe() or
mtk_jpegenc_hw_probe(), which index dec_hw_dev[i] and enc_hw_dev[i] without
bounds checks before num_child > hw_max executes.  With more than hw_max DT
children, this writes past the array and corrupts adjacent fields including
hw_index and max_hw_count.

Even with a valid core count, if child 0 probes synchronously and child 1
defers, resetting hw_index to 0 here causes child 1 to overwrite slot 0 on
retry, leaving slot 1 NULL while inflating hw_rdy.  init_waitqueue_head()
on jpeg->hw_wq also runs after devm_of_platform_populate().

Moving multi-core validation and initialization before
devm_of_platform_populate(), and bounds-checking i in the child probes,
would avoid both issues.

[ ... ]

> @@ -1462,7 +1471,7 @@ static int mtk_jpegenc_get_hw(struct mtk_jpeg_ctx *=
ctx)
>  	int i;
> =20
>  	spin_lock_irqsave(&jpeg->hw_lock, flags);
> -	for (i =3D 0; i < MTK_JPEGENC_HW_MAX; i++) {
> +	for (i =3D 0; i < jpeg->max_hw_count; i++) {
>  		comp_jpeg =3D jpeg->enc_hw_dev[i];
>  		if (comp_jpeg->hw_state =3D=3D MTK_JPEG_HW_IDLE) {
>  			hw_id =3D i;

[Severity: High]
Can comp_jpeg->hw_state dereference a NULL pointer when fewer than
max_hw_count cores have probed?

for_each_child_of_node() counts disabled DT child nodes (skipped by
devm_of_platform_populate()) as well as deferred or unbound children into
max_hw_count, and /dev/videoX is registered without waiting for child
probes.  Both mtk_jpegenc_get_hw() and mtk_jpegdec_get_hw() are called
before checking hw_rdy > 0 and iterate up to max_hw_count without checking
comp_jpeg for NULL, crashing under jpeg->hw_lock.

In addition, mtk_jpegenc_worker() and mtk_jpegdec_worker() copy
jpeg->{enc,dec}_hw_dev[] into a local comp_jpeg[] array before retry_select,
so a core that probes while the worker waits remains NULL in
comp_jpeg[hw_id].

[ ... ]

> diff --git a/drivers/media/platform/mediatek/jpeg/mtk_jpeg_dec_hw.c b/dri=
vers/media/platform/mediatek/jpeg/mtk_jpeg_dec_hw.c
> index 74df7fbad257d..3c22417f4e7c4 100644
> --- a/drivers/media/platform/mediatek/jpeg/mtk_jpeg_dec_hw.c
> +++ b/drivers/media/platform/mediatek/jpeg/mtk_jpeg_dec_hw.c
> @@ -668,6 +668,8 @@ static int mtk_jpegdec_hw_probe(struct platform_devic=
e *pdev)
>  	platform_set_drvdata(pdev, dev);
>  	pm_runtime_enable(&pdev->dev);
> =20
> +	atomic_inc(&master_dev->hw_rdy);
> +
>  	return 0;
>  }

[Severity: High]
Can publishing master_dev->dec_hw_dev[i] before pm_runtime_enable() and
atomic_inc(&master_dev->hw_rdy) without holding master_dev->hw_lock race
with an active worker?

CPU0                              CPU1
mtk_jpegdec_hw_probe()
  master_dev->dec_hw_dev[i] =3D dev
                                  mtk_jpegdec_worker()
                                    mtk_jpegdec_get_hw()
                                      comp_jpeg->hw_state =3D BUSY
                                    atomic_dec(&jpeg->hw_rdy)
                                      <-- underflows below 0
                                    pm_runtime_resume_and_get(...)
                                      <-- fails with -EACCES
  pm_runtime_enable(&pdev->dev)
  atomic_inc(&master_dev->hw_rdy)

Both mtk_jpegdec_hw_probe() and mtk_jpegenc_hw_probe() publish the device
pointer without master_dev->hw_lock or a release barrier before finishing
device setup (dev->master_dev, platform_set_drvdata(), pm_runtime_enable(),
and atomic_inc(&master_dev->hw_rdy)).  On weakly ordered ARM64, a racing
worker can also observe uninitialized fields of dev.

[Severity: High]
Does unbinding a child device leave master_dev->hw_rdy inflated and
dec_hw_dev[i] dangling?

Neither mtk_jpegdec_hw_driver nor mtk_jpegenc_hw_driver defines a .remove
callback or sets suppress_bind_attrs.  Unbinding via sysfs frees dev
through devres without decrementing master_dev->hw_rdy, clearing
dec_hw_dev[i] / enc_hw_dev[i], canceling job_timeout_work, or calling
pm_runtime_disable(), causing use-after-free on subsequent jobs or timeouts
and out-of-bounds hw_index writes on rebind.

> diff --git a/drivers/media/platform/mediatek/jpeg/mtk_jpeg_enc_hw.c b/dri=
vers/media/platform/mediatek/jpeg/mtk_jpeg_enc_hw.c
> index cbea791e63268..708f3fbc6184a 100644
> --- a/drivers/media/platform/mediatek/jpeg/mtk_jpeg_enc_hw.c
> +++ b/drivers/media/platform/mediatek/jpeg/mtk_jpeg_enc_hw.c
> @@ -389,6 +389,8 @@ static int mtk_jpegenc_hw_probe(struct platform_devic=
e *pdev)
>  	platform_set_drvdata(pdev, dev);
>  	pm_runtime_enable(&pdev->dev);
> =20
> +	atomic_inc(&master_dev->hw_rdy);
> +
>  	return 0;
>  }

[Severity: High]
Does incrementing master_dev->hw_rdy without calling
wake_up(&master_dev->hw_wq) leave mtk_jpegenc_worker() blocked forever?

If a job reaches mtk_jpegenc_worker() before a deferred child core finishes
probing, the kworker sleeps in wait_event_interruptible() with no timeout
and ignores userspace signals.  Without a wake_up(&master_dev->hw_wq) here
(and in mtk_jpegdec_hw_probe()), jpeg->workqueue stalls permanently and
wedges cancel_work_sync() in mtk_jpeg_release().

In mtk_jpegdec_worker(), the retry guard
"if (!ret && i++ > MTK_JPEG_MAX_RETRY_TIME)" never increments i if hw_rdy
is positive while mtk_jpegdec_get_hw() returns -1 (for example after hw_rdy
drifts above usable slots), causing an infinite busy-spin loop.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222074704.2813=
744-1-kyrie.wu@mediatek.com?part=3D1
