Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755879;
	b=tkHOtGm2sbDCI/tj+1iB2FAqzsiIR3ESdWaZHp6SE7MVS/qAGtrBXtjzzr6zICf02amy
	 krfCjbw02L5O+58UlaDSfpgqDsBLjW+YNCB3nuRhyKZ0hNWSwWbG+Wdyw5HVrVQZx/rAZ
	 8fPBa0Gc9xFoYqo62xlbShjLzagQRCCbcaw/oXjvXJeSh2u6gy0kkiuGzz037t2Sf16JK
	 yZTbbOQBoQMrOzC8PKqOfEma4FiL+DsIthJDcA6TrFlNiJqHIxgyQHP5pAnq2MvJnuySB
	 vsznDHkINAo4wPSYiUS7GdrirNEGoEEiamYl1Qq2xKrhLBaIaS990/evNbocOyFB+Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755879;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0XpTJqOARxI60k5utjVpoPiTAOIdEiN2kNZ9wZxs1zc=;
	b=Vd8+pn/BmHeAufvUyX+3F7YTjbd8cEyZlwTsPQM1/utcTsP6nmFVZbH9GFSy+USbUp2G
	 10uJ6TOvBSHfHgj6d3Nt+xxHBN4ClQwwywGAxn0N42Qu22CkBox5NwtjlzNXVFRdOf3St
	 U2CUOQOqf6ZJUdSLeKxccEkxab44tIPATFp2FaiHrZkeeOysp/y8ijfVxU1zNe8wMcmO4
	 oBNmPUjzFVEFvzJ1NiUBAKYjlDxQK5o7XP32/D3rR8lQuIk9ntHcsYg4GUSyvsSkzA6sP
	 fMLbdtf9Z5F4SeZwR3BAhAllxOt+qYc3B4G4lmiAzblilVKAqyrJZs3ZAmQuDr4O6KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K2KqUSDE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A098B606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 18:51:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K2KqUSDE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BE9A1F00936;
	Tue,  8 Dec 2026 18:51:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796755879;
	bh=0XpTJqOARxI60k5utjVpoPiTAOIdEiN2kNZ9wZxs1zc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K2KqUSDEj8l3NXZarZBjiBggz+nrQ8HoyRUazHXhlaDlUJYC98gC4rBOYrXDWqvFT
	 SVl3GWMVyiVph+OFda+efU4oCD7cDPvD13Yr0nnoP1AultOwTOgiGdRCivax9uTfTm
	 V1T4ub7lwDg6j6eUU6hOR5ljKAGj8kGDu7wLC82+vmmJm4zrIES3CMX7mjIMzIytLA
	 CAX9fA6WS5HH58ExyYOP5GB/Yhp08r7mYbmI5xMcFGQSr4gPOiJHyezbqK9EmNnA5F
	 bQATFSKo+5OGMWM1X+jBq3kUQvUk+B9zXbehYNG3Bzc19F1mP5lS9SRFS9e2Rjpvxh
	 4brT5oRL9QFqA==
Message-ID: <sashiko-outbox-257273@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 05/27] media: mali-vpu: add V4L2 mem2mem and VB2
 queue support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Charvi Mehta" <charvi.mehta@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261208175752.2626037-6-charvi.mehta@arm.com>
References: <20261208175752.2626037-1-charvi.mehta@arm.com>
 <20261208175752.2626037-6-charvi.mehta@arm.com>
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
Date: Tue, 08 Dec 2026 18:51:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] media: mali-vpu: UAF of m2m_dev in mali_vpu_remove() while fds
  are open
- [High] media: mali-vpu: UAF of devm-allocated vpu_dev on unbind with
  open fds
--

commit db5ce375eb0420d252755c2f7b6d81144a4d7fbc
Author: Charvi Mehta <charvi.mehta@arm.com>

media: mali-vpu: add V4L2 mem2mem and VB2 queue support

This commit initializes a V4L2 mem2mem device and per-session mem2mem
contexts, adds VB2 queue and buffer operations using the DMA scatter-gather
allocator, and wires up the standard mem2mem buffer ioctls along with poll
and mmap.

[ ... ]

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.c b/driv=
ers/media/platform/arm/mali-vpu/mali-vpu-buffer.c
> new file mode 100644
> index 0000000000000..52491c0721d2c
> --- /dev/null
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.c
> @@ -0,0 +1,54 @@

[ ... ]

> +int mali_vpu_vb2_buffer_init(struct vb2_buffer *vb2_buf)
> +{
> +	struct mali_vpu_session *sess =3D vb2_get_drv_priv(vb2_buf->vb2_queue);
> +
> +	if (vb2_buf->num_planes > MALI_VPU_BUFFER_MAX_PLANES) {
> +		dev_err(sess->vpu_dev->dev,
> +			"buffer has too many planes: %u\n",
> +			vb2_buf->num_planes);
> +		return -EINVAL;
> +	}
> +
> +	return 0;
> +}

[Severity: High]
Can sess->vpu_dev be used after free if the platform device is unbound while
a video file descriptor is open?

mali_vpu_probe() allocates vpu_dev (which embeds v4l2_dev) with
devm_kzalloc() and leaves v4l2_dev.release unset.  When the device is unbou=
nd
while an fd is still open, mali_vpu_remove() calls video_unregister_device()
and returns without waiting for open file handles to close, so devres frees
vpu_dev immediately.

In-flight callbacks such as mali_vpu_vb2_buffer_init() can then dereference
the freed sess->vpu_dev, and when the fd later closes, v4l2_release() and
v4l2_device_release() dereference vdev->v4l2_dev inside the freed vpu_dev.
Allocating vpu_dev with kzalloc() and freeing it from a v4l2_dev.release
callback, paired with v4l2_device_put() in mali_vpu_remove(), would keep it
alive until the last V4L2 reference is dropped.

[ ... ]

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-probe.c b/drive=
rs/media/platform/arm/mali-vpu/mali-vpu-probe.c
> index 0914bbc677355..01d30f31c0301 100644
> --- a/drivers/media/platform/arm/mali-vpu/mali-vpu-probe.c
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-probe.c

[ ... ]

> @@ -230,6 +239,7 @@ static void mali_vpu_remove(struct platform_device *p=
dev)
>  	struct mali_vpu_dev *vpu_dev =3D platform_get_drvdata(pdev);
> =20
>  	video_unregister_device(vpu_dev->vdev_dec);
> +	v4l2_m2m_release(vpu_dev->m2m_dev);
>  	v4l2_device_unregister(&vpu_dev->v4l2_dev);

[Severity: High]
Does this free vpu_dev->m2m_dev while open sessions still reference it?

video_unregister_device() does not wait for open file descriptors to close,
and v4l2_m2m_release() unconditionally calls kfree(m2m_dev).  Because
v4l2_m2m_ctx_init() stores a raw pointer to m2m_dev without taking a
reference, closing an open fd after unbind runs mali_vpu_release() ->
mali_vpu_session_cleanup() -> v4l2_m2m_ctx_release() -> v4l2_m2m_cancel_job=
(),
which locks m2m_dev->job_spinlock in freed memory.

Taking a reference per session with v4l2_m2m_get() and releasing it with
v4l2_m2m_put() (using v4l2_m2m_put() here instead of v4l2_m2m_release())
would prevent this use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208175752.2626=
037-1-charvi.mehta@arm.com?part=3D5
