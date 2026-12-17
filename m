Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534705;
	b=msx9v1ebJNBlUeNJBY3Hzfe6D88esiY54pGrfwwoaazB2Mk0RrJE+Z5KVaIbDsVhBLXf
	 0+6Gperk1jLssHw7y1x+8lMlJ0K2lyKA+0sPXbSXHNGKNrMp74i7AzOahyECE814RVr+f
	 MUrftUsROOmOhOwPhJ54w6e+5ZgIo/xpDvUgIJB1WALpthVxX+mTXKU9mu8maE3R6j0o9
	 Us5jaCkYoyNIYmzn2gG7SGNNNuRXSJy5tVGwd7/YN3UPQz4y2M0rDZqPdnq/i1hoNgbhQ
	 6AfQl4/z2gvOLiS6JPw86uM/rpMmfFYYyUhFp0NW/ohjwWt3EJ1eGDRPRIquPz3cw0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534705;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=G1rqyfGDvM+Uao2nlCS9tDmTacwNBV0+H05uuR4uji8=;
	b=m8fKhnumMqRm1YRzyPZ5oL5rLAhGBCy15nDAuocDWb63KEJilBiJEIsztnSpbB2yXTny
	 0sLa13YIuFILRgiRwx8EoyBEnyYfBukZ+HoopW7FdgCDQxkrE4he5i0Mpcuzoo5lOaun3
	 alcwSFkaEcRgUaCRGrpIiqAx33GdXN5A7qJ/ZYgbIuvc7kgjReDPCDjwaSpGSYdn3blmp
	 wKF7ZXXsGQlZidjWtvplPzmRjA5LAumLJY4BAgI7SwfoVkjdTMfsgp2U0M6wFkbzv+H2l
	 R/VZHyaJv9j/mdzOxUwfjbgWrNlF9jiIwLef2aGxKzx7DOmCfqBs3ir8RdgGlLw7G6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aYeJP8Ag;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECFC6606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aYeJP8Ag
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A1F71F000D9;
	Thu, 17 Dec 2026 19:11:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797534704;
	bh=G1rqyfGDvM+Uao2nlCS9tDmTacwNBV0+H05uuR4uji8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aYeJP8AgV0t/tEwnjrd+bmy0/hpt9Sz6j6m90qRz6sVjk5lBUG3f83pNzCNwxNFj+
	 M4W8ExkBLWwexivB2mGjKkpr4FKvdyNhOJeljNiw3U29Kpfy4ps5TaDgKfx6gUF9kq
	 uEhiQ1L+rjjRVw4bY37gqAOvW/EQvdrdyJccG1azvv+VNhQeQProHF1SwU96E3ShTR
	 T4EkZCdbSzVKVmd1wJHprUr2Fb/gMMr7nImyTREr8rQbexjO/QT/DMt0EM0fIckwMt
	 sToih9nX5uZgCBCWI4k+vMCk3i7QW9bIPuBKRzRDtRnI6yFegwZ7+l43US37zNGwYs
	 Z3goERo4dnuuA==
Message-ID: <sashiko-outbox-276011@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/36] media: qcom: av1e: Load the firmware
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dipayaan Roy" <dipayaan.roy@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261217184700.2460913-10-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-10-dipayaan.roy@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 19:11:44 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] media: qcom: av1e: use-after-free of core->dev in unlocked
  av1e_fw_request()
- [High] media: qcom: av1e: premature qcom_pas_metadata_release() before
  auth/shutdown
- [Medium] media: qcom: av1e: missing acquire/release ordering on
  lockless core->state
--

commit c14a6fe1ee3669820dff6fc1af1d2f15c6602390
Author: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>

media: qcom: av1e: Load the firmware

This patch requests the AV1E firmware image at first open outside the core
lock, loads and authenticates it through TZ PAS (mapping the carveout in
the firmware IOMMU domain when running at EL2), and shuts it down on
remove.

> diff --git a/drivers/media/platform/qcom/av1e/av1e_core.c b/drivers/media=
/platform/qcom/av1e/av1e_core.c
> index 576a48c0553a6..c8824edab0820 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_core.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_core.c

[ ... ]

> @@ -42,7 +61,18 @@ static void av1e_core_power_off(struct av1e_core *core)
>   */
>  int av1e_core_init(struct av1e_core *core)
>  {
> -	int ret =3D 0;
> +	const struct firmware *fw =3D NULL;
> +	int ret;
> +
> +	if (READ_ONCE(core->state) =3D=3D AV1E_CORE_INIT)
> +		return 0;

[Severity: Medium]
Does the lockless check of core->state need acquire/release ordering?

On ARM64, READ_ONCE(core->state) provides no memory ordering against the
state initialized under core->lock before core->state =3D AV1E_CORE_INIT
(such as core->powered and core->vpu_info.hw_version), so a concurrent
av1e_core_init() taking the fast path can return 0 before those stores are
visible.

The plain writes to core->state in av1e_core_init() and av1e_core_deinit()
also race with READ_ONCE(core->state).

Pairing smp_store_release(&core->state, AV1E_CORE_INIT) with
smp_load_acquire(&core->state) =3D=3D AV1E_CORE_INIT, and using WRITE_ONCE()
when resetting core->state to AV1E_CORE_DEINIT, would address both.

> +
> +	/* Not under @lock, a missing image can take the loader timeout */
> +	ret =3D av1e_fw_request(core, &fw);
> +	if (ret) {
> +		dev_err(core->dev, "firmware request failed %d\n", ret);
> +		return ret;
> +	}

[Severity: High]
Can av1e_fw_request() use core->dev after it is freed?

av1e_probe() stores core->dev without taking a device reference, and
av1e_core_init() calls av1e_fw_request() and dev_err(core->dev, ...)
outside core->lock.  Because request_firmware() can block waiting for the
firmware loader, av1e_remove() can run to completion in the meantime:

CPU0 (av1e_open)                  CPU1 (platform_device_unregister)
av1e_core_init()
  av1e_fw_request()
    request_firmware(...)
                                  av1e_remove()
                                    video_unregister_device()
                                    av1e_core_deinit()
                                    v4l2_device_unregister()
                                    av1e_fw_deinit()
                                  devres_release_all(core->dev)
                                  platform_device_put() /* frees dev */
    /* accesses core->dev */  <-- use-after-free

Even on a plain driver unbind where core->dev is not freed, a completing
request_firmware() can attach a devres entry via fw_add_devm_name() after
devres_release_all(core->dev) has already run.  request_firmware() also
requires its caller to hold a reference on the device argument.

[ ... ]

> diff --git a/drivers/media/platform/qcom/av1e/av1e_firmware.c b/drivers/m=
edia/platform/qcom/av1e/av1e_firmware.c
> index 7fec5f6ad1ac2..fc2c4e53af054 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_firmware.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_firmware.c

[ ... ]

> +static int av1e_load_fw_to_memory(struct av1e_core *core, const struct f=
irmware *firmware)
> +{
> +	struct qcom_pas_context *ctx =3D core->pas_ctx;
> +	ssize_t fw_size;
> +	int ret;
> +
> +	fw_size =3D qcom_mdt_get_size(firmware);
> +	if (fw_size < 0 || ctx->mem_size < (size_t)fw_size)
> +		return -EINVAL;
> +
> +	ret =3D qcom_mdt_pas_load(ctx, firmware, av1e_fw_name(core), NULL);
> +	qcom_pas_metadata_release(ctx);
> +	/* TZ may have taken the image before the load failed */
> +	if (ret)
> +		qcom_pas_shutdown(ctx->pas_id);
> +
> +	return ret;
> +}

[Severity: High]
Is qcom_pas_metadata_release() called too early here?

qcom_mdt_pas_load() allocates the PAS metadata buffer for TrustZone, which
must remain valid and protected until qcom_pas_prepare_and_auth_reset()
completes (as in drivers/remoteproc/qcom_q6v5_pas.c:qcom_pas_start()).

Releasing it here returns the pages to the allocator before av1e_fw_load()
authenticates the image, and before qcom_pas_shutdown() on error.  If
another consumer reuses those pages in the meantime, authentication can
fail or trigger a hardware memory-protection fault.

Moving qcom_pas_metadata_release() into av1e_fw_load() after
qcom_pas_prepare_and_auth_reset() succeeds, and after qcom_pas_shutdown()
on error paths, would keep the metadata alive for the full PAS sequence.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217184700.2460=
913-1-dipayaan.roy@oss.qualcomm.com?part=3D9
