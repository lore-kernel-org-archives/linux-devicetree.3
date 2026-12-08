Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755025;
	b=pWxJNxPySpWZi0dHoHHtP1lW/OoAokz2a/2ustumIqVoukbxmGtr1o4P4NADm6wIUdNr
	 bzCo7mjk7D0530U7dkLEQ0FXsvDTTCV2DnEMeQxPTwMGONEgHDUqfq05oScL9772EfAz2
	 BXkpOr9ExFTCskVvzLPIFoUtrblCk0vOitmlVLVw0GAEkKJ3VuPNmfwY8/VpKjoHIu4xb
	 RhOHUMGZgSg5mg7gckhKey+BimcZVQ4cEBSEamFdfzo/eq7OIizI2CBdgB/xG0Eh7nC2N
	 L+DgK/UslspOEuAB9EFNj3+fsgAKnVbbpQbIY0qCdryXXBAjv6aTJjfVXJ4uhUUOczQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755025;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+iTzqHKRVEB9lDCHzkeLEUQaO5cy1FjABopmVL8GVpc=;
	b=QfxjiPMcpGYJ8YjEdvVBpvyEMyPnnTDpKQzgrel27jikXcVA0m0RNGUdrtnEyJuWoi5v
	 Vc+vzy6iFLhl4PtjoVQtbymheRcwvyiWpj8q7PCmPQ+si7VUJlTR8JNW3P9E6TChrwCP9
	 MOidJaZg3u07SGwDzOYc5WtuZ0u3UsykNoV+JKpPCqtr7KmIyqkLZ/311LRSAMEC1yylC
	 O9Rm3ZTeu/RjjMkvbqyCdOEvKUlDxXwf5m+0JwwTIv7GNnxGg8ZRv3E1BcAPmzvf1tvJX
	 vDBIdvoDIZgFRMLYgel2idS5AgB7o6ysfs4kYqmbLpMbsll+RBVjuEXKj1Rv9/rOrAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RPiPXkvJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9EC9606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 18:37:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RPiPXkvJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22AD61F0092B;
	Tue,  8 Dec 2026 18:37:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796755025;
	bh=+iTzqHKRVEB9lDCHzkeLEUQaO5cy1FjABopmVL8GVpc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RPiPXkvJ+U0PWw9fvnCwzR6VX8Q7AX2VuVm9dn6UZddFKWIOPqaekOWoIVEIamtUr
	 F4cDBZb4pTK/yQtQ3eWP+0Fb1JMDTMQFi6A3jSVN996tUhWDjEri0EJrf/ph686ety
	 6DytY3OmvtWGJasZmKloCE5edW4tSN+YmfKvonhlOf9dWYsJQrKXOPs7JRo64ylXKb
	 DDp19+ZvLaDE6DXrMWjYj6v+M+xjCn2pGOA8GW4qF60bj+QjbqMPuj1HrHpVLnh9Xk
	 oQqVs/lrw0EYqBb7Iwkyja+tpMnps0FxNx/n0NiyjdgBePNgK1eOA88MSq9myXb0Dc
	 msClsv36zVjfw==
Message-ID: <sashiko-outbox-257262@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 04/27] media: mali-vpu: initialize decoder format
 state
Reply-To: sashiko-reviews@lists.linux.dev
To: "Charvi Mehta" <charvi.mehta@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261208175752.2626037-5-charvi.mehta@arm.com>
References: <20261208175752.2626037-1-charvi.mehta@arm.com>
 <20261208175752.2626037-5-charvi.mehta@arm.com>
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
Date: Tue, 08 Dec 2026 18:37:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] media: mali-vpu: UAF of devm-allocated vpu_dev on unbind with
  open fd
--

commit 88e5f20e15dfb752a6bfee2b0f4c36723f0a50f9
Author: Charvi Mehta <charvi.mehta@arm.com>

media: mali-vpu: initialize decoder format state

This commit defines the Mali-V76 H.264 output and YUV420M, NV12M, and
NV21M capture format descriptors and frame-size limits, adds source and
destination port format state to each decoder session, and initializes
those defaults in mali_vpu_open().

[ ... ]

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c b/driver=
s/media/platform/arm/mali-vpu/mali-vpu-v4l2.c
> index 14be64d977a38..a5e5ff030eab7 100644
> --- a/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c
> @@ -37,8 +37,15 @@ static int mali_vpu_open(struct file *filp)
>  	v4l2_fh_init(&sess->fh, vdev);
>  	v4l2_fh_add(&sess->fh, filp);
> =20
> +	ret =3D mali_vpu_session_init(sess);
> +	if (ret)
> +		goto err_v4l2_fh_deinit;
> +
>  	return 0;
> =20
> +err_v4l2_fh_deinit:
> +	v4l2_fh_del(&sess->fh, filp);
> +	v4l2_fh_exit(&sess->fh);
>  err_free_sess:
>  	kfree(sess);
>  	return ret;

[Severity: High]
Can mali_vpu_session_init() dereference a freed vpu_dev if the platform
device is unbound concurrently?

mali_vpu_probe() allocates vpu_dev with devm_kzalloc() and leaves
vpu_dev->v4l2_dev.release unset.  v4l2_open() pins vdev with
video_get(vdev) and drops videodev_lock before calling mali_vpu_open(),
but nothing pins vpu_dev across mali_vpu_remove():

CPU0                                 CPU1
v4l2_open()
  video_get(vdev)
  mutex_unlock(&videodev_lock)
  mali_vpu_open()
                                     mali_vpu_remove()
                                       video_unregister_device(...)
                                       v4l2_device_unregister(...)
                                     devres_release_all()
                                       kfree(vpu_dev)
    mali_vpu_session_init(sess)
      mali_vpu_session_init_dec()
        sess->vpu_dev->variant       <-- use-after-free

Even without racing open(), closing an already-open fd after sysfs unbind
hits the same use-after-free in v4l2_release() and mali_vpu_release() ->
v4l2_fh_del() -> v4l2_prio_close(), which atomically writes to freed
vpu_dev->v4l2_dev.prio and can cause slab corruption or a kernel oops.

Allocating vpu_dev with kzalloc(), freeing it from a v4l2_dev.release
callback, and calling v4l2_device_put(&vpu_dev->v4l2_dev) in
mali_vpu_remove() and probe error paths would keep vpu_dev alive until
the last video_device reference is dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208175752.2626=
037-1-charvi.mehta@arm.com?part=3D4
