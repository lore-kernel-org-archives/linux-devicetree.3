Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797926813;
	b=eFFXiVTFC/E8ZsaFRK7JpnU0QFRN8WTOVydi3EW6GpHDCI7bKuFqE+t5Gu1FxTcFA8Dp
	 jYwU7CyGNkneiFAOq2dzSjjqM9lpbPcHIHlLwAxoqlI67OQbtgBDxh0BM3mK3T+zAsoGf
	 fbsW/QorPNQk7vhLch9BWqhAMtKtqGWllFgX9b8zr7CHu/2a35E/nNxd8YNJX0IXGyOaB
	 1eyWo2ClGyt63eurvrO1fmD5aDpFpWThSumOtNbu2gbZgunRw6mPLrUJfgwdemxrCg0VS
	 N+CTgNQwilmuhrG9hS7zUCK5Bn3AzSlS7Dh9OULt5tGXB4mbIEPoqvpaqD0MgCyxtTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797926813;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HmA6NilFy6clpWbcEYRylNPt+ouV2zJKgActtX1FkXI=;
	b=ggq80SySeyFSh/3gxQrtc+cDDuYmrqK+Ttf9ja9lmMiUqgydfQmWMsbofY+VzymrmJE/
	 XM5yCN/jla7t5vlhEV3cmmgPpGT4gBC9feB870aZoeFy9u5X3EJoIbQoUrvCJqfsDs8NA
	 UhDIhOJuXK/rmfbmIpXOYF9Ep+uGVeTkMIC5UerYwNc13bwa2seI1D/g+Qcn6Um2wr4ZG
	 lebxzwqyo/AMzQ4VIYnd6gj27zZshidW5f26jHQNxBYndmsZW6nZ2sUv3mZyZzRrBSBEs
	 tdXn5zIHJgAnFzhOOWMEqWZtwk25IQH8rHCVWuxpejC+upht8+9wx33abrVVB0BHIaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iqkSYXbt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9724606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iqkSYXbt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D76E1F000DB;
	Tue, 22 Dec 2026 08:06:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797926813;
	bh=HmA6NilFy6clpWbcEYRylNPt+ouV2zJKgActtX1FkXI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iqkSYXbtWOug1G3nXpLdpS/BTphHvPR/KfVcUdSS0fBjXiGLr8gOJoI1x9lv9sXBv
	 CJHnkGv2U6dKa07tzWRUygXtjvDA4Qm8wPe5WSWnKDex9TisOQz2qQtkPCaT8Yh9l9
	 hdc7RvFa6vUEzraav0V6ldvPsaPBO8IkoFf+JqQ+g7YsjPT9GED9BAPG8jRCi2+gPL
	 /5FAn41KwaXzoNwnOLakP/zQUlQxbK6eTkq8val5rWheYBQ0x/r4wilI1HDTEu7Mka
	 6KWwPk7BmZruXu8e4z7vBMMQFBpSqaIu+S40EjUcf8Wb+PLA6h4XpQ/Pp+8YKUvgQg
	 QKUNN33luK+Xw==
Message-ID: <sashiko-outbox-283958@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v21 05/13] media: mediatek: jpeg: Fix multi-core clk
 suspend and resume setting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyrie Wu" <kyrie.wu@mediatek.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261222074704.2813744-6-kyrie.wu@mediatek.com>
References: <20261222074704.2813744-1-kyrie.wu@mediatek.com>
 <20261222074704.2813744-6-kyrie.wu@mediatek.com>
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
Date: Tue, 22 Dec 2026 08:06:52 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] media: mediatek: jpeg: system suspend deadlock in
  v4l2_m2m_suspend()
- [Medium] media: mediatek: jpeg: uncoordinated v4l2_m2m_resume() on
  shared m2m_dev
- [Medium] media: mediatek: jpeg: missing PM disable on unbind risks UAF
  and clk leak
- [Low] media: mediatek: jpeg: multi-core clocks never enabled with
  CONFIG_PM=3Dn
--

commit e98bc5b08ef8307534dc6d0bf0c187af78e44982
Author: Kyrie Wu <kyrie.wu@mediatek.com>

media: mediatek: jpeg: Fix multi-core clk suspend and resume setting

This commit moves multi-core JPEG clock management into component runtime PM
callbacks and adds system sleep callbacks to the component drivers using
v4l2_m2m_suspend() and pm_runtime_force_suspend().  Single-core clock
handling remains on the master device.

> diff --git a/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c b/drive=
rs/media/platform/mediatek/jpeg/mtk_jpeg_core.c
> index 6386f90042864..649b9d9523158 100644
> --- a/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c
> +++ b/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c

[ ... ]

> @@ -1656,14 +1662,6 @@ static void mtk_jpegenc_worker(struct work_struct =
*work)
>  		goto enc_end;
>  	}
> =20
> -	ret =3D clk_prepare_enable(comp_jpeg[hw_id]->venc_clk.clks->clk);
> -	if (ret) {
> -		dev_err(jpeg->dev, "%s : %d, jpegenc clk_prepare_enable fail\n",
> -			__func__, __LINE__);
> -		pm_runtime_put(comp_jpeg[hw_id]->dev);
> -		goto enc_end;
> -	}
> -
>  	v4l2_m2m_src_buf_remove(ctx->fh.m2m_ctx);
>  	v4l2_m2m_dst_buf_remove(ctx->fh.m2m_ctx);

[Severity: Low]
Can multi-core encode and decode now touch hardware registers with clocks
disabled when CONFIG_PM=3Dn?

Removing clk_prepare_enable() from mtk_jpegenc_worker() and
mtk_jpegdec_worker() leaves pm_runtime_resume_and_get() as the only path
that enables component clocks.  Because VIDEO_MEDIATEK_JPEG in
drivers/media/platform/mediatek/jpeg/Kconfig does not depend on PM, pm_ptr()
evaluates to NULL under CONFIG_PM=3Dn and the runtime PM callbacks never ru=
n.
Adding depends on PM to VIDEO_MEDIATEK_JPEG would avoid this.

[ ... ]

> diff --git a/drivers/media/platform/mediatek/jpeg/mtk_jpeg_dec_hw.c b/dri=
vers/media/platform/mediatek/jpeg/mtk_jpeg_dec_hw.c
> index 3c22417f4e7c4..b9ba37a880b2d 100644
> --- a/drivers/media/platform/mediatek/jpeg/mtk_jpeg_dec_hw.c
> +++ b/drivers/media/platform/mediatek/jpeg/mtk_jpeg_dec_hw.c

[ ... ]

> @@ -673,11 +669,67 @@ static int mtk_jpegdec_hw_probe(struct platform_dev=
ice *pdev)
>  	return 0;
>  }
> =20
> +static int mtk_jpegdec_pm_suspend(struct device *dev)
> +{
> +	struct mtk_jpegdec_comp_dev *jpeg =3D dev_get_drvdata(dev);
> +
> +	clk_bulk_disable_unprepare(jpeg->jdec_clk.clk_num,
> +				   jpeg->jdec_clk.clks);
> +
> +	return 0;
> +}
> +
> +static int mtk_jpegdec_pm_resume(struct device *dev)
> +{
> +	struct mtk_jpegdec_comp_dev *jpeg =3D dev_get_drvdata(dev);
> +
> +	return clk_bulk_prepare_enable(jpeg->jdec_clk.clk_num,
> +				       jpeg->jdec_clk.clks);
> +}
> +
> +static int mtk_jpegdec_suspend(struct device *dev)
> +{
> +	struct mtk_jpegdec_comp_dev *jpeg =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	/* Stop new submissions before checking hardware activity. */
> +	v4l2_m2m_suspend(jpeg->master_dev->m2m_dev);
> +
> +	if (READ_ONCE(jpeg->hw_state) !=3D MTK_JPEG_HW_IDLE)
> +		ret =3D -EBUSY;
> +	else
> +		ret =3D pm_runtime_force_suspend(dev);
> +	if (ret)
> +		v4l2_m2m_resume(jpeg->master_dev->m2m_dev);
> +
> +	return ret;
> +}

[Severity: High]
Can v4l2_m2m_suspend() deadlock permanently here (and in
mtk_jpegenc_suspend()) when a job is queued onto the frozen
jpeg->workqueue?

mtk_jpeg_probe() allocates jpeg->workqueue with WQ_FREEZABLE, while
v4l2_m2m_schedule_next_job() schedules v4l2_m2m_device_run_work() on the
non-freezable system_percpu_wq:

CPU0 (suspend)                    CPU1 (kworker)
freeze_workqueues_begin()
  jpeg->workqueue frozen
                                  mtk_jpegdec_worker()
                                    v4l2_m2m_job_finish()
                                      schedule_work(&m2m_dev->job_work)
                                  v4l2_m2m_device_run_work()
                                    v4l2_m2m_try_run()
                                      curr_ctx->job_flags |=3D TRANS_RUNNING
                                      queue_work(jpeg->workqueue, ...)
dpm_suspend()
  mtk_jpegdec_suspend()
    v4l2_m2m_suspend()
      wait_event(..., !TRANS_RUNNING)  <-- deadlocks forever

Because jpeg->workqueue is frozen with no active items,
freeze_workqueues_busy() completes while ctx->jpeg_work sits inactive.
TRANS_RUNNING cannot clear until thaw_workqueues() runs after dpm_suspend(),
so v4l2_m2m_suspend() hangs uninterruptibly.

> +
> +static int mtk_jpegdec_resume(struct device *dev)
> +{
> +	struct mtk_jpegdec_comp_dev *jpeg =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	ret =3D pm_runtime_force_resume(dev);
> +	if (ret < 0)
> +		return ret;
> +
> +	v4l2_m2m_resume(jpeg->master_dev->m2m_dev);
> +
> +	return 0;
> +}

[Severity: Medium]
Does calling v4l2_m2m_resume() independently from each component resume and
suspend error path unpause the shared m2m_dev while sibling cores are still
suspended?

QUEUE_PAUSED in v4l2_m2m_dev is a single non-refcounted bit, and
v4l2_m2m_resume() clears it and immediately invokes v4l2_m2m_try_run().
During dpm_resume(), the parent mtk_jpeg_resume() runs before any child and
clears QUEUE_PAUSED while all component cores are still force-suspended; the
same happens when one child returns -EBUSY on suspend and calls
v4l2_m2m_resume() while an already-suspended sibling still has
hw_state =3D=3D MTK_JPEG_HW_IDLE.

Workers that pick a still-suspended core then fail
pm_runtime_resume_and_get() with -EACCES and abort queued buffers with
VB2_BUF_STATE_ERROR.  The same issue applies to mtk_jpegenc_suspend() and
mtk_jpegenc_resume().

> +
> +static const struct dev_pm_ops mtk_jpegdec_pm_ops =3D {
> +	SYSTEM_SLEEP_PM_OPS(mtk_jpegdec_suspend, mtk_jpegdec_resume)
> +	RUNTIME_PM_OPS(mtk_jpegdec_pm_suspend, mtk_jpegdec_pm_resume, NULL)
> +};
> +
>  static struct platform_driver mtk_jpegdec_hw_driver =3D {
>  	.probe =3D mtk_jpegdec_hw_probe,
>  	.driver =3D {
>  		.name =3D "mtk-jpegdec-hw",
>  		.of_match_table =3D mtk_jpegdec_hw_ids,
> +		.pm             =3D pm_ptr(&mtk_jpegdec_pm_ops),
>  	},
>  };

[Severity: Medium]
Could wiring runtime PM callbacks without disabling runtime PM on unbind
cause a use-after-free and leak clock references on both component drivers?

mtk_jpegdec_hw_probe() and mtk_jpegenc_hw_probe() allocate comp_dev and the
clock bulk array with devm and call raw pm_runtime_enable(), with no .remove
callback.  On unbind, device_unbind_cleanup() runs devres_release_all()
before clearing dev->driver and drvdata while runtime PM is still enabled,
so an async pm_runtime_work() or sysfs runtime PM call can run
mtk_jpegdec_pm_suspend() or mtk_jpegdec_pm_resume() against freed comp_dev
and clks.

If the device is unbound while active (for example with an in-flight job or
power/control set to on), clocks remain prepared and enabled when devres
frees the clock array, leaking their refcounts.  pm_runtime_reinit() also
returns early when runtime PM is still enabled, leaving disable_depth
unbalanced on rebind.  Switching probe to devm_pm_runtime_enable() or adding
a .remove callback to disable runtime PM and clocks would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222074704.2813=
744-1-kyrie.wu@mediatek.com?part=3D5
