Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760472;
	b=nIABK7Hs7433bYJOH2ixDvh0QWS7NThPZEh1wZmmLhq9XOTptN75Ytzt/kZ//l4tXfes
	 jxszIliLXPcDFwp2IRxAS9nMTSGPyiViJK9q8cj4IbD3zjGlVhNhsvL6YXRJZCj0BXHZO
	 ZwVAtvBJ7KmJmGWw8X+pKdSwnY9B0o/tMG+0BJx2MCdNyQljE/3orua1fh3pTg4d8JY2k
	 1oIqpDof+BYA3+RWYPXwsA4WBylYbN13xZe8a+F0liHhPr7Zj+29WuztyGNiRj61UntbU
	 KgN9GdCUSjEBk3JQGTUoSdJbQK97QrXwGj2kryjJKN+fjnrZjnYiSWe8GsbK4yDyoAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760472;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lXXbMMmD/nK5AKSYP5TwR8t6pU19nvzRrOtNuX1kplc=;
	b=pxJEcKtHm2HltQGvJgMxDHe50TrnjQYLVE2jJBRkW10I0scoybdAOWU3Wnn9rumZJ2pr
	 BcFNWYRIcf74rY6ohD5Ie3tNTM0xISDqk5j1SuUUDCjNnjlUS4ZT+W4PUpQNjPrtVqveh
	 bBvPD59Qz1lVozpTL0oO1i7P5msOGK0qbUnpHFU3pKlCIdWZWLbzxhasrEeCCPJa3F0EP
	 UBX/6J9GVkeVomAw5UU9dxbEDSqGMK4+GAsSJJqDqYfWLqfr1DSa7TL/52HBp555PSKwc
	 nFYYAM6FFCoap/evdxg94Qr3zCkN/B6F3xIOFZPehkVYOgF9qcpXasPBGchZDLsyMqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KXOuLgFs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63ED4606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 20:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KXOuLgFs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFC4B1F00A04;
	Tue,  8 Dec 2026 20:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796760472;
	bh=lXXbMMmD/nK5AKSYP5TwR8t6pU19nvzRrOtNuX1kplc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KXOuLgFs95CCz449BSXpc08MUVDRcCbmNwVtJhj5V0ApXsFtscmJi17Mhp80Rjv5G
	 QLe2RmRJl9Oo6WTYWaS9QC26LOaIOkO8LrLeDcFFTTmyCyfWqP0tQCrnSmfGXf0hSq
	 07kQk4XPILnWLcS0Y4PawF01dK+Agfx+fdgZWHamEjZod+ByiYhSfZWGzH4wDLClnF
	 NdguGHYzminlN9+2vf39//1T8qS5D9sQP6dFWAMwshIfPxLGX288AguP0/WLxt4N/O
	 0+v3vWhStupbPCJELqtHfzT+XgkPS5jcFv85ZVPlbFbNe2hrsPTazMhxJWoZrpWIsr
	 CQfarS3thHtfw==
Message-ID: <sashiko-outbox-257385@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/27] media: mali-vpu: add firmware cache
 infrastructure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Charvi Mehta" <charvi.mehta@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261208175752.2626037-11-charvi.mehta@arm.com>
References: <20261208175752.2626037-1-charvi.mehta@arm.com>
 <20261208175752.2626037-11-charvi.mehta@arm.com>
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
Date: Tue, 08 Dec 2026 20:07:51 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] media: mali-vpu: UAF on vpu_dev and m2m_dev after unbind with
  open fds
- [Medium] media: mali-vpu: UAF on devm-freed fw_cache during unbind
  with open fds
- [Low] media: mali-vpu: unconditional kthread wakes idle CPUs every 30s
  when empty
- [Low] media: mali-vpu: redundant bin->lock and unreachable branch in
  fw cache
- [Low] media: mali-vpu: missing mutex_destroy() for cache->lock and
  bin->lock
--

commit 26af65818983622a9b2c131371038d6df302b36e
Author: Charvi Mehta <charvi.mehta@arm.com>

media: mali-vpu: add firmware cache infrastructure

This commit adds a per-device firmware cache for Mali VPU that loads
firmware binaries asynchronously, parses their headers, notifies waiting
callers, and periodically prunes unused entries from a background thread.

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware-cache.=
c b/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware-cache.c
> new file mode 100644
> index 0000000000000..d8c1ba168a6a4
> --- /dev/null
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware-cache.c
> @@ -0,0 +1,475 @@

[ ... ]

> +static void mali_vpu_fw_bin_release(struct kref *ref)
> +{
> +	struct mali_vpu_fw_bin *bin =3D container_of(ref, struct mali_vpu_fw_bi=
n, refcount);
> +
> +	/* cache_link must already be detached before final put */
> +	WARN_ON_ONCE(!list_empty(&bin->cache_link));
> +
> +	if (bin->fw)
> +		release_firmware(bin->fw);
> +
> +	kfree(bin);
> +}

[Severity: Low]
Should mali_vpu_fw_bin_release() call mutex_destroy(&bin->lock) before
freeing bin (if bin->lock is kept)?

Similarly, mutex_init(&cache->lock) in mali_vpu_fw_cache_init() is not
paired with mutex_destroy(&cache->lock) on the kthread_run() error path or
in mali_vpu_fw_cache_cleanup().  Without mutex_destroy(),
CONFIG_DEBUG_MUTEXES skips its locked-at-destroy check and poisoning.

[ ... ]

> +	/*
> +	 * Serialise adding event to the event_list and firmware load completio=
n.
> +	 * For fast callback where firmware load is completed before this threa=
d can
> +	 * queue the event to the event_list for notification.
> +	 */
> +	mutex_lock(&vpu_fw_bin->lock);
> +	if (vpu_fw_bin->state =3D=3D MALI_VPU_FW_BIN_LOADING)
> +		list_add(&event->link, &vpu_fw_bin->event_list);
> +	else
> +		*call_now =3D true;
> +	mutex_unlock(&vpu_fw_bin->lock);

[Severity: Low]
Is vpu_fw_bin->lock redundant here, making the else branch unreachable?

Every acquisition of bin->lock in mali_vpu_fw_request_done(),
mali_vpu_fw_bin_create(), and mali_vpu_fw_cache_get() occurs while
cache->lock is already held.

Because cache->lock is held across request_firmware_nowait(),
mali_vpu_fw_request_done() cannot update state before this check.  The
else branch is unreachable dead code and the comment above it is
inaccurate.

Either drop vpu_fw_bin->lock and queue the event before calling
request_firmware_nowait(), or release cache->lock before
request_firmware_nowait() and header parsing if per-binary locking was
intended.

[ ... ]

> +static int mali_vpu_fw_cache_thread_fn(void *data)
> +{
> +	struct mali_vpu_fw_cache *cache =3D data;
> +
> +	while (!kthread_should_stop()) {
> +		mali_vpu_fw_cache_prune(cache);
> +		msleep_interruptible(MALI_VPU_FW_CACHE_CLEANUP_INTERVAL_MS);
> +	}
> +
> +	return 0;
> +}
> +
> +int mali_vpu_fw_cache_init(struct mali_vpu_fw_cache *cache, struct mali_=
vpu_dev *vpu_dev)
> +{
> +	int ret;
> +
> +	cache->dev =3D vpu_dev->dev;
> +	cache->fw_subdir =3D vpu_dev->variant->fw_subdir;
> +	mutex_init(&cache->lock);
> +	INIT_LIST_HEAD(&cache->fw_bins);
> +	cache->shutting_down =3D false;
> +	refcount_set(&cache->pending_loads, 1);
> +	init_completion(&cache->all_loads_done);
> +
> +	cache->cache_thread =3D kthread_run(mali_vpu_fw_cache_thread_fn, cache,=
 "mali_vpu_fw_cache");

[Severity: Low]
Can this use a deferrable delayed_work instead of a permanent kthread?

mali_vpu_fw_cache_init() spawns a per-device kthread during probe even if
no V4L2 session is ever opened.  msleep_interruptible() uses a
non-deferrable timer, so each probed device wakes an idle CPU every 30
seconds even when cache->fw_bins is empty, hurting idle power residency.

Using INIT_DEFERRABLE_WORK() on system_power_efficient_wq, armed only
while cache->fw_bins is non-empty and cancelled via
cancel_delayed_work_sync() in mali_vpu_fw_cache_cleanup(), keeps the same
eviction policy without the dedicated kthread stack or idle wakeups.

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-probe.c b/drive=
rs/media/platform/arm/mali-vpu/mali-vpu-probe.c
> index 5c61edebd69fc..3a9db89ffe1c2 100644
> --- a/drivers/media/platform/arm/mali-vpu/mali-vpu-probe.c
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-probe.c
> @@ -221,14 +222,26 @@ static int mali_vpu_probe(struct platform_device *p=
dev)
>  		goto err_unreg_v4l2;
>  	}
> =20
> -	ret =3D mali_vpu_register_video_device(vpu_dev, MALI_VPU_DECODER);
> +	vpu_dev->fw_cache =3D devm_kzalloc(&pdev->dev, sizeof(*vpu_dev->fw_cach=
e), GFP_KERNEL);
> +	if (!vpu_dev->fw_cache) {
> +		ret =3D -ENOMEM;
> +		goto err_release_m2m;
> +	}
> +
> +	ret =3D mali_vpu_fw_cache_init(vpu_dev->fw_cache, vpu_dev);
>  	if (ret)
>  		goto err_release_m2m;
> =20
> +	ret =3D mali_vpu_register_video_device(vpu_dev, MALI_VPU_DECODER);
> +	if (ret)
> +		goto err_cleanup_fw_cache;

[Severity: Medium]
Can allocating fw_cache with devm_kzalloc() cause a use-after-free when
the device is unbound while a V4L2 file handle is open?

video_unregister_device() in mali_vpu_remove() does not wait for open file
handles or in-flight ioctls to finish.  Once mali_vpu_remove() returns,
devres frees vpu_dev->fw_cache even though an active session may still
call mali_vpu_fw_cache_get():

CPU0                              CPU1
                                  v4l2_ioctl()
                                    video_is_registered(vdev) /* true */
mali_vpu_remove()
  video_unregister_device(...)
  mali_vpu_fw_cache_cleanup(...)
devres_release_all()
  kfree(vpu_dev->fw_cache)
                                    mali_vpu_fw_cache_get(cache, ...)
                                      mutex_lock(&cache->lock)
                                        <-- use-after-free

This defeats the cache->shutting_down guard and also leaves any retained
mali_vpu_fw_bin with a dangling bin->cache pointer.

[ ... ]

> @@ -246,6 +259,7 @@ static void mali_vpu_remove(struct platform_device *p=
dev)
>  	struct mali_vpu_dev *vpu_dev =3D platform_get_drvdata(pdev);
> =20
>  	video_unregister_device(vpu_dev->vdev_dec);
> +	mali_vpu_fw_cache_cleanup(vpu_dev->fw_cache);
>  	v4l2_m2m_release(vpu_dev->m2m_dev);
>  	v4l2_device_unregister(&vpu_dev->v4l2_dev);

[Severity: High]
Does mali_vpu_remove() cause a deterministic use-after-free on vpu_dev and
m2m_dev when an open /dev/videoN file descriptor is closed after unbind?

mali_vpu_probe() allocates vpu_dev with devm_kzalloc() and sets no
v4l2_device.release callback.  Since video_unregister_device() does not
wait for open fds, mali_vpu_remove() immediately frees m2m_dev via
v4l2_m2m_release() and devres frees vpu_dev while an fd is still open.

When that fd is later closed, v4l2_release() dereferences the freed
vdev->v4l2_dev, and mali_vpu_release() -> mali_vpu_session_cleanup() ->
v4l2_m2m_ctx_release() -> v4l2_m2m_cancel_job() locks job_spinlock on the
already-freed m2m_dev.

Tie the lifetime of vpu_dev, m2m_dev, and fw_cache to v4l2_device.release
so they are freed only after the last video_device reference is dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208175752.2626=
037-1-charvi.mehta@arm.com?part=3D10
