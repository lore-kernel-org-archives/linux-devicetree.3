Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754450;
	b=yIFuKN9qM77Etgh/EBFKlmFmodhrcIgvuxG9Ef7/ZjMdlZpMOMTR1xOnqq1eOMTuq88/
	 cLd6b/mLDVAR6WRlfVZ14TZYOqBvCUib7aSDC4UQ1k7vJHDzJAaf9MeAE1cYYfIiQ5Ou6
	 G3ZqIMJQ/aQq+v3CjhFiQigT6HAs61gFACNhYDPe4cuXGOhzJ4sVDBjp2ttMcGKGDcDSe
	 yjfmZtUJQf3fWr3LhyLuViYAc4GhqviC5qe4YyiH6pKeyQE6oPQM7uS5VEeNk6l3JcxjQ
	 U8pD/gQlZd5+jBoJHnbGRXRR6nK4Ksb1HJY6V6Ok7V8KwUrWu80mMENYc2Z9TK2cEow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754450;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iuVCYpXBpw8jvlv10nEOq4/nw6HPrvmKXqeC0Wq1U4A=;
	b=JoYHWjMpL/ykC27Q+daIpL/5337odL4Kx3v/wIgR16e304ERQK/QI1eM1GXSFUN28r5z
	 vvWRwx+B5vu6/dFEweG8mlD/dd8iJWMBCX6v4a6M/Gf0l8af+nwi7A3P77zrs4gA2HBNP
	 n1d+Q6zieO6CcJ1sXcyFhbOD8zyORDVVSkntLeqm2xQREPiVuFb/kcbXE6kYG4lKF1yUb
	 UxaSbb4OsxLiG+btCnZuweGjCUNvDgf8VFJRRCyql8xGYY7EBEjVNOVafksSpOhOCVxwo
	 RvCTj/K1IIIzhvtO2BIXCa9ptoUa88TEdTSd0b76GZyRTdxbC25fPnpdT4t5OlpGtjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMCvBXnX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D01FC606A684
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 18:27:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMCvBXnX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4547F1F0092B;
	Tue,  8 Dec 2026 18:27:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796754450;
	bh=iuVCYpXBpw8jvlv10nEOq4/nw6HPrvmKXqeC0Wq1U4A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FMCvBXnXy2fQeFMuDpt/YTRbN/k/7z1OkjdtvdO/kTdJVGSSFy5UFUl3y317Drny8
	 dBX71EBg8H3mnbZsOAq0VpTjQtbYmaf9usCVUEDP1fL4cpJYsMqVh+dxOqHBt+4TZ0
	 TVky0jEO9OWsYqhgkW9JBVPrkPpiEe3eOgyx9Cz0dWNzqWMan2sjdEnu9VaGFu2/7n
	 gclpkA87rQCqNfyhzy/5YNddtrC/DZX6kNzuyYGpnhvW4wyrNKf1mVqTi1LccCcoE4
	 QMTt4TNlAAO2EqoL70hufPTrZbwbiDTH8Y5sgOwIzL/iRvyNLXwBAUw9ePFM37KIU4
	 aYyY4m5MkopxA==
Message-ID: <sashiko-outbox-257251@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 03/27] media: mali-vpu: register V4L2 decoder device
 and add querycap ioctl
Reply-To: sashiko-reviews@lists.linux.dev
To: "Charvi Mehta" <charvi.mehta@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261208175752.2626037-4-charvi.mehta@arm.com>
References: <20261208175752.2626037-1-charvi.mehta@arm.com>
 <20261208175752.2626037-4-charvi.mehta@arm.com>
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
Date: Tue, 08 Dec 2026 18:27:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] media: mali-vpu: use-after-free of devm-allocated mali_vpu_dev
  on unbind
--

commit 76a7cf03f0277a7851ffc03d74509b81d249f0b8
Author: Charvi Mehta <charvi.mehta@arm.com>

media: mali-vpu: register V4L2 decoder device and add querycap ioctl

This commit registers a V4L2 M2M decoder video device for the Mali VPU,
adds open and release file operations for per-file sessions, and
implements VIDIOC_QUERYCAP.

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-probe.c b/drive=
rs/media/platform/arm/mali-vpu/mali-vpu-probe.c
> index 940011c773c7f..0914bbc677355 100644
> --- a/drivers/media/platform/arm/mali-vpu/mali-vpu-probe.c
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-probe.c

[ ... ]

> @@ -175,6 +229,9 @@ static void mali_vpu_remove(struct platform_device *p=
dev)
>  {
>  	struct mali_vpu_dev *vpu_dev =3D platform_get_drvdata(pdev);
> =20
> +	video_unregister_device(vpu_dev->vdev_dec);
> +	v4l2_device_unregister(&vpu_dev->v4l2_dev);
> +
>  	mali_vpu_assert_reset(vpu_dev);
>  	clk_bulk_disable_unprepare(vpu_dev->clk_count, vpu_dev->clk_list);

[Severity: High]
Can this trigger a use-after-free of vpu_dev if the platform device is
unbound while a video device file descriptor is open?

mali_vpu_probe() allocates vpu_dev with devm_kzalloc() and embeds v4l2_dev
in it without a release callback.  When unbound with an open fd,
video_unregister_device() keeps vdev_dec alive until close, while devres
frees vpu_dev as soon as mali_vpu_remove() returns.

When userspace later closes that fd, mali_vpu_release() -> v4l2_fh_del()
-> v4l2_prio_close() writes to the freed vpu_dev->v4l2_dev.prio via
atomic_dec(), and v4l2_release() -> v4l2_device_release() reads freed
v4l2_dev fields.

Allocating vpu_dev with kzalloc_obj(), freeing it from a v4l2_dev.release
callback, and calling v4l2_device_put() in mali_vpu_remove() and on
post-registration probe error paths would keep vpu_dev alive until the
last reference drops.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208175752.2626=
037-1-charvi.mehta@arm.com?part=3D3
