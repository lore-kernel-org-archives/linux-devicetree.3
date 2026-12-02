Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206088;
	b=PXHUNuekA5tlkA+8O9lOOf7XAMQLjXXXpvLzUTlrVeCr19omFsWO215iZNF2tohabRGM
	 POODWZmK0Ew/L3Spo8HJyfwxm8duaZUP9tWu/O6237jT4W70aVwRyFR/xZVBMOKJVh+kb
	 A0jDNWdfaeYCQPCw1nxWYe/evDatjDjIUHj2UP0vDUucwDJ2PEMzNuWW/285coelHIrBI
	 7TBO+dRDhsuxVToDMjrQh3OAWF3kMgblQunG4xmrHUocM767vFEz6ph9rAJC9HtmPgQAG
	 lyrfuJEQLdp4gGhd0FkQPg0CVHqcO1rxPvRNKWiDGQMG5wIRomKbM6A+Qf4Cm48aR/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206088;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=drnZesHsgtB1VhZUWFpddLqIES7QD8IvD84W65XU1uk=;
	b=p+Is6VEvkwP+CQFtYRYCU8Thf1Fu5IaTMpodzG2EvrXPf6v0nXQHR04FZZzE8n+YcWpF
	 iYvYKOS8Qsj6iFnp0Xv7Q6AhOzV75tanPXOG5JUcG/EUbBOR58x5oct1RMs8Aks8X3mcS
	 2R8dxr4IGpuQgv+eSpLeP4TVwKJIMWtaq/NEAIP2OVmOIA+2c7CwZFDoSBNPjaW7AWWzn
	 arxG7mRgHO4uQ+dfkahgWPJ59kqecmGNpzjNEp9jIqnsAq+qJhH0umck/UdQfFNS8S6zF
	 IazxAnn68Q46ADORSFLGvGKeHYf28dtSRzSEWODR2fPYWRH8QSF+7qGtR0s1CAG2nuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eoevQcTc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C714606A327
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eoevQcTc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 821E21F00893;
	Wed,  2 Dec 2026 10:08:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796206087;
	bh=drnZesHsgtB1VhZUWFpddLqIES7QD8IvD84W65XU1uk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eoevQcTcZQfoSBftn91a+Cb+euo2eJBRUFOy1YMBTRQrr11ZSKbzvSzCXsbR1hl1u
	 edniIkmikxQuf+m/ZN+R0U8qTQtjU9j9w0CvyNnGKqFjlYgvXqWrXrJ8Kh+bo+MPKI
	 ZDp1Ibea5xuVV6uyDmU4EZnCOltqaEV5gaNGTJp8xEPEDti5Dj7IYmgKfmtegHk7T7
	 DHE9oxRSAm8d69TPXd+49e4+GURlZPGtGnihABfI4M05oORNBc25AVs6bWRK4kHZsa
	 qnIFj2KIGFrUley11h0JfeLihY7f+EKqxg/vh9xTYyXG5RsVb9EKkvAcWnczj097WF
	 nlPN/OdCuVWaQ==
Message-ID: <sashiko-outbox-245388@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] media: iris: add firmware loading in EL2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261202-topic-sm8650-el2-iris-v1-1-18a504583922@linaro.org>
References: <20261202-topic-sm8650-el2-iris-v1-0-18a504583922@linaro.org>
 <20261202-topic-sm8650-el2-iris-v1-1-18a504583922@linaro.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 10:08:07 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] media: iris: double unregister of cb devices via
  iris_deinit_cb_devs()
- [Medium] media: iris: wrong pointer checked on error path in
  iris_init_cb_devs()
- [Medium] media: iris: unclocked MMIO write in iris_fw_unload_no_tz()
  on PM error
--

commit d845ca11020d998847969f004d5e9f1153fc246c
Author: Stephan Gerhold <stephan.gerhold@linaro.org>

media: iris: add firmware loading in EL2

This commit adds support for loading video firmware on platforms running in
EL2 without TrustZone PAS support by using a dedicated video-firmware
context bank device and direct register resets.

> diff --git a/drivers/media/platform/qcom/iris/iris_firmware.c b/drivers/m=
edia/platform/qcom/iris/iris_firmware.c
> index 21f57d37da187..7c6278b7a8b68 100644
> --- a/drivers/media/platform/qcom/iris/iris_firmware.c
> +++ b/drivers/media/platform/qcom/iris/iris_firmware.c

[ ... ]

> @@ -171,6 +187,72 @@ static void iris_detect_firmware(struct iris_core *c=
ore, const char *fw_name,
>  	core->iris_firmware_desc =3D desc;
>  }
> =20

[ ... ]

> +static int iris_fw_unload_no_tz(struct iris_core *core)
> +{
> +	struct iommu_domain *domain =3D iommu_get_domain_for_dev(core->fw_dev);
> +	struct iris_firmware_state *state =3D dev_get_drvdata(core->fw_dev);
> +	size_t ret;
> +
> +	writel(WRAPPER_XTSS_SW_RESET_BIT, core->reg_base + WRAPPER_TZ_XTSS_SW_R=
ESET);

[Severity: Medium]
Can this writel() access unclocked VPU registers if runtime PM resume fails
during core deinitialization?

In iris_core_deinit(), iris_fw_unload() is called even when
pm_runtime_resume_and_get() returns an error:

drivers/media/platform/qcom/iris/iris_core.c:iris_core_deinit() {
    ...
	ret =3D pm_runtime_resume_and_get(core->dev);

	mutex_lock(&core->lock);
	if (core->state !=3D IRIS_CORE_DEINIT) {
		iris_fw_unload(core);

		if (!ret)
			iris_vpu_power_off(core);
    ...
}

Unlike qcom_pas_shutdown(), iris_fw_unload_no_tz() performs a direct MMIO
write to WRAPPER_TZ_XTSS_SW_RESET, which will trigger a synchronous
external abort if the VPU power domain and clocks are still off.

[ ... ]

> diff --git a/drivers/media/platform/qcom/iris/iris_probe.c b/drivers/medi=
a/platform/qcom/iris/iris_probe.c
> index 3c6c170a3d75f..d03d19cb7edb2 100644
> --- a/drivers/media/platform/qcom/iris/iris_probe.c
> +++ b/drivers/media/platform/qcom/iris/iris_probe.c
> @@ -257,9 +258,17 @@ static int iris_init_cb_devs(struct iris_core *core)
> =20
>  	core->p_dev =3D dev;
> =20
> +	dev =3D iris_create_cb_dev(core, "video-firmware");
> +	if (IS_ERR(dev))
> +		goto unreg_np_dev;
> +
> +	core->fw_dev =3D dev;
> +
>  	return 0;
> =20
>  unreg_np_dev:
> +	if (core->fw_dev)
> +		platform_device_unregister(to_platform_device(core->fw_dev));
>  	if (core->np_dev)
>  		platform_device_unregister(to_platform_device(core->np_dev));
>  	core->np_dev =3D NULL;

[Severity: Medium]
Should the unreg_np_dev error path check and clear core->p_dev instead of
core->fw_dev?

When iris_create_cb_dev(core, "video-firmware") fails, core->fw_dev is
still NULL while core->p_dev has already been registered and assigned, so
core->p_dev is left registered on failure.

> @@ -273,6 +282,8 @@ static void iris_deinit_cb_devs(struct iris_core *cor=
e)
>  		platform_device_unregister(to_platform_device(core->p_dev));
>  	if (core->np_dev)
>  		platform_device_unregister(to_platform_device(core->np_dev));
> +	if (core->fw_dev)
> +		platform_device_unregister(to_platform_device(core->fw_dev));
>  }
> =20
>  static int iris_register_video_device(struct iris_core *core, enum domai=
n_type type)
> @@ -376,6 +387,8 @@ static void iris_remove(struct platform_device *pdev)
>  	v4l2_device_unregister(&core->v4l2_dev);
> =20
>  	iris_unreserve_iova_region(core->dev, core->iova_state);
> +
> +	iris_deinit_cb_devs(core);
>  }
> =20
>  static void iris_sys_error_handler(struct work_struct *work)
> @@ -454,9 +467,13 @@ static int iris_probe(struct platform_device *pdev)
>  	if (ret)
>  		goto err_unresv_iova_region;
> =20
> +	ret =3D iris_fw_init(core);
> +	if (ret)
> +		goto err_destroy_cb_devs;
> +
>  	ret =3D v4l2_device_register(dev, &core->v4l2_dev);
>  	if (ret)
> -		goto err_unresv_iova_region;
> +		goto err_destroy_cb_devs;
> =20
>  	ret =3D iris_register_video_device(core, DECODER);
>  	if (ret)
> @@ -491,6 +508,8 @@ static int iris_probe(struct platform_device *pdev)
>  	video_unregister_device(core->vdev_dec);
>  err_v4l2_unreg:
>  	v4l2_device_unregister(&core->v4l2_dev);
> +err_destroy_cb_devs:
> +	iris_deinit_cb_devs(core);
>  err_unresv_iova_region:
>  	iris_unreserve_iova_region(dev, core->iova_state);

[Severity: High]
Won't calling iris_deinit_cb_devs() in iris_remove() and at
err_destroy_cb_devs unregister core->p_dev, core->np_dev, and core->fw_dev
twice?

iris_probe() registers a devm action for iris_core_put(), which invokes
iris_core_release() when the v4l2_dev refcount drops to zero:

drivers/media/platform/qcom/iris/iris_probe.c:iris_core_release() {
	struct iris_core *core =3D container_of(v4l2_dev, struct iris_core, v4l2_d=
ev);

	iris_deinit_cb_devs(core);
	mutex_destroy(&core->lock);
	put_device(core->dev);
	kfree(core);
}

Because iris_deinit_cb_devs() does not clear the device pointers, calling
it in iris_remove() or on the probe failure path unregisters and frees the
child platform devices, and iris_core_release() then calls
platform_device_unregister() on the freed pointers a second time.
Unregistering the context-bank devices in iris_remove() also destroys
core->p_dev and core->np_dev before open V4L2 sessions finish releasing
their DMA buffers on close.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-topic-sm86=
50-el2-iris-v1-0-18a504583922@linaro.org?part=3D1
