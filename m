Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756369;
	b=4C1Gfrr2CkYADvBuqPmcwH47S7U/xlp9VyBS4Ch9O87zO51+KVkzsBj6O5wMHSU9x4Yd
	 ZO/PrNGvUhWayGiU+55CP8tJXgwSRhIq0o17ZZDqLtaBROhLoJyWRnjY1E4RBATXJlWW6
	 wchvGLjsKUiYcZHMMVWeJCnAAOuElaFAlEttcFKqAzoziT5SFsSdxF+P5C8FqKYY2PYoo
	 MdaAEfPT/UEQpuByAdKf9g824a2j7C4wwk5KnDx8+Hz8zE1HOKGb/mLE+KN4SMmQ6D5Ze
	 zxm2pqeR7t+fiH6rT4BLH0BuILT1aJ824TVLnjwDVSllM4mATCq5izNe6/eniUUsCgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756369;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=m5g+KZNYrduCG7UfTEX86axLIdIcpxBVWCEkU/N4pOY=;
	b=qp8Hd3KRANQoBqDCKZshWWE/FXzet1EgGMhub9p0sW32K521dsN4ba/E69tHhbAQctIh
	 Yb5OAwzh6A1so5Fak1qp9d8zQiHGmfrVE85iEcSf0dFEtmkXrulX93VOLXColx3l40i3Q
	 JLiK7c3/Trrre2M0Gu6QncFtfKWYZIDkNHWLdAl+AGcgeTtwx2NFIYq3DcSp3w/unH+0f
	 d0aPZjVhYHY7+B8UtXajV3P9fNgQfKmsbsnkf5An+N9Z7uMw34dVDYbi8+V4AHYErB7aQ
	 RVnVp+KLv7S4lIvxDFgpO7Wu6IAk7/k9ua6I44zXxz3cru/aXGUWRwsq2SNVl9P575g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=crMH76yG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6308C606A32F
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 18:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=crMH76yG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFBD61F0092B;
	Tue,  8 Dec 2026 18:59:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756368;
	bh=m5g+KZNYrduCG7UfTEX86axLIdIcpxBVWCEkU/N4pOY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=crMH76yGzpPqLJ5OxwOdLHFNw+ifMkN2GgWgp/I9wYbN7OiuzHX3YbxyORHKesxr6
	 t1WdlZgSB5d+nSkeQj54BtpovdJYk93qjIv2K0XXJkI4YlIOHJwGES6rmbjX8KSJ4x
	 abtAUHMoawV//x4YofrfUfRyzlC/gOZgbjfidqRZIY0uZVpAKXSQU87FtcAahObBL4
	 irFA092H/e4IHsZYuLm7qyhgyvKQ2lG3BVu8KA6GY8yNA1moVZMZCpshgPmV1LUCeA
	 2wFXcTwXQCib9yoBZ/JvwhWbcLrdedwEPaeHekIA21nEo/wHNvhe9Xw0wPjIbhXCr2
	 kpyuv5zIuH0Zw==
Message-ID: <sashiko-outbox-257284@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 06/27] media: mali-vpu: implement format query ioctls
Reply-To: sashiko-reviews@lists.linux.dev
To: "Charvi Mehta" <charvi.mehta@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261208175752.2626037-7-charvi.mehta@arm.com>
References: <20261208175752.2626037-1-charvi.mehta@arm.com>
 <20261208175752.2626037-7-charvi.mehta@arm.com>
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
Date: Tue, 08 Dec 2026 18:59:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] media: mali-vpu: UAF of vpu_dev and m2m_dev on unbind with open
  fd
--

commit a771dac19feef28fdb8af8138ab223b116e89317
Author: Charvi Mehta <charvi.mehta@arm.com>

media: mali-vpu: implement format query ioctls

This commit adds VIDIOC_ENUM_FMT, VIDIOC_G_FMT, and VIDIOC_ENUM_FRAMESIZES
ioctl handlers for the Mali VPU decoder.

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c b/driver=
s/media/platform/arm/mali-vpu/mali-vpu-v4l2.c
> index b315c56638369..fff975381d45d 100644
> --- a/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c

[ ... ]

> +static int mali_vpu_enum_framesizes(struct file *filp, void *fh,
> +				    struct v4l2_frmsizeenum *fsize)
> +{
> +	struct mali_vpu_session *sess =3D mali_vpu_get_session(filp);
> +	const struct mali_vpu_framesize_caps *fmsz =3D &sess->vpu_dev->variant-=
>frmsz_caps;
> +	int ret;

[Severity: High]
Can this dereference a freed vpu_dev if the platform device is unbound while
an ioctl is in flight?

mali_vpu_probe() allocates vpu_dev with devm_kzalloc() and leaves
v4l2_dev.release unset, so mali_vpu_remove() frees m2m_dev and lets devres
free vpu_dev while file descriptors are still open.  Because vdev->lock is
NULL, mali_vpu_enum_framesizes() runs unlocked and can race with unbind:

CPU0                            CPU1
                                v4l2_ioctl()
                                  video_is_registered(vdev) (true)
mali_vpu_remove()
  video_unregister_device(...)
  v4l2_m2m_release(...)
  v4l2_device_unregister(...)
devres_release_all()
  kfree(vpu_dev)
                                  mali_vpu_enum_framesizes()
                                    sess->vpu_dev->variant
                                      <-- use-after-free

Closing an open file descriptor after unbind also triggers a deterministic
use-after-free on m2m_dev in mali_vpu_release() -> mali_vpu_session_cleanup=
()
-> v4l2_m2m_ctx_release() -> v4l2_m2m_cancel_job() and on vpu_dev in
v4l2_device_release().

Allocating vpu_dev with kzalloc(), moving v4l2_m2m_release() and
kfree(vpu_dev) into vpu_dev->v4l2_dev.release, and calling v4l2_device_put()
in mali_vpu_remove() would keep both alive until the last open file handle
closes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208175752.2626=
037-1-charvi.mehta@arm.com?part=3D6
