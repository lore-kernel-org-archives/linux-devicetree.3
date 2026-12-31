Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798736111;
	b=rkJxEi2ijwoQwlzWjd153/XZvHvDfq+UDzj6aCbxgOUoRLJ/sKptyIbQxmxFDPO5XXeK
	 gaWjfqbvdkQmOVEGDArjN7NB4z/6zde5d4n2xHH/TyjIilOD8c4jzkQ/ra2ZzfsxMgpTi
	 dWOAorUiFVNPLYKMHbJZ542hiY92meEq4NdOpWGTEUgumMO4GL+H1Zw8n3w9Ju4xYnVln
	 z+JzKNCcCvEpTGNHnNm2N9lvIbP5fRSaKisBC0m0GxmG8eft4IMfhB2ipkjLogeJWSRaR
	 IS9e2D2lwnm7E+Z94pOJo0ujvQdGEPuEszvdFZzY8ByZj52d4zDhq9EX2duooe4E+9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798736111;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Mf5EnEoEt4DZboBOxyKVswHsYCqrUzsOmOeMVCj0Bs8=;
	b=dmxT4SPRx6LZO5o0XMa2mEVXHnTjEvuASCxEb5Pw4GGZ6M7czyy8aRUQZcYq0nB+jz36
	 x/c9tJST8QmFnrgq3i7w9066/Wz75Bc1QCZZqKZwvn62uPYed2mWkVNwOlm0viEB3kdE4
	 AHiFkcPjImFWAt6JMRpXh3vl2t3kDwbrRXGv5HFYdnhZrm8AdRpjiPxX5m4TItYN1ahbd
	 gy+mk49sd7R8wdk8nEov3WyPodpU7JqC4lsX+NoVQR3/66eDd/K2dmSTiCgFxsj1iRQRY
	 OJSPleHqgnkT5LMgZXWQz1ZvL9htP0Y5lZcDe9Yt9O4DX72cHCu2LoFwEbkUUX46W8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EFzGxLUw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E46606A31F
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 16:55:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EFzGxLUw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40EE41F000C4;
	Thu, 31 Dec 2026 16:55:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798736110;
	bh=Mf5EnEoEt4DZboBOxyKVswHsYCqrUzsOmOeMVCj0Bs8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EFzGxLUwRms3AmYwM7pAZ8PUHHrX5OdM9yk9w8ld/OIAft5m+sFtFhPRgZws5/Mhi
	 /I6ZFYLqOnsvhf/1xvuY2maYhny4BPLBD+9d/qMtQDO7ZHo3V1OO16B32XNd27DY3d
	 sZXyllAm1pZnrTatT8e6c9GbNQnO+wDsl1N0po4nmwunqHQ6GqXTJZR9lBkAKNFrqB
	 4jUimLmB0B0k3XJB1LIquQw6ulrwKQ5n+mYmkQ89isuPRLYlEayhV+/x2V1WVHecUo
	 voSAx/U1XCuLAtyveUXMqisRdj6jpqtkyHHAFrDe5WyqVwcQVLfvH4YlhBA06P4/0C
	 784tTVrchl5Qg==
Message-ID: <sashiko-outbox-294104@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] media: i2c: Add OmniVision OV12A10 image sensor
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Franco Biasin" <franconbiasin@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261231163418.609454-3-franconbiasin@gmail.com>
References: <20261231163418.609454-1-franconbiasin@gmail.com>
 <20261231163418.609454-3-franconbiasin@gmail.com>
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
Date: Thu, 31 Dec 2026 16:55:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] media: ov12a10: transient exposure clamp in ov12a10_set_fmt()
- [Medium] media: ov12a10: system sleep PM ops via
  DEFINE_RUNTIME_DEV_PM_OPS
--

commit 44e0329dbfe1f86d691f2607af5d8e96d88c6ad1
Author: Franco Biasin <franconbiasin@gmail.com>

media: i2c: Add OmniVision OV12A10 image sensor driver

This commit adds a V4L2 subdevice driver for the OmniVision OV12A10 12MP
MIPI CSI-2 image sensor, supporting five 10-bit Bayer modes, exposure,
gain, blanking and test pattern controls, CCI register access, and runtime
PM.

> diff --git a/drivers/media/i2c/ov12a10.c b/drivers/media/i2c/ov12a10.c
> new file mode 100644
> index 0000000000000..11213825f25d4
> --- /dev/null
> +++ b/drivers/media/i2c/ov12a10.c

[ ... ]

> +static int ov12a10_set_ctrl_limits(struct ov12a10 *ov, const struct ov12=
a10_mode *mode)
> +{
> +	u32 hblank =3D OV12A10_HTS - mode->width;
> +	u32 exp_max;
> +	int ret;
> +
> +	ret =3D __v4l2_ctrl_modify_range(ov->hblank, hblank, hblank, 1, hblank);
> +	if (ret)
> +		return ret;
> +	ret =3D __v4l2_ctrl_modify_range(ov->vblank, mode->vts_min - mode->heig=
ht,
> +				       OV12A10_VTS_MAX - mode->height, 1,
> +				       mode->vts - mode->height);
> +	if (ret)
> +		return ret;
> +
> +	exp_max =3D mode->height + ov->vblank->cur.val - OV12A10_EXPOSURE_MARGI=
N;
> +	return __v4l2_ctrl_modify_range(ov->exposure, OV12A10_EXPOSURE_MIN,
> +					exp_max, 1, exp_max);
> +}

[ ... ]

> +	/*
> +	 * The limits are set even if vblank keeps its value, as s_ctrl() does
> +	 * not run then and the exposure range must follow the new height.
> +	 */
> +	ret =3D ov12a10_set_ctrl_limits(ov, mode);
> +	if (!ret)
> +		ret =3D __v4l2_ctrl_s_ctrl(ov->vblank, mode->vts - mode->height);
> +	if (ret) {
> +		/*
> +		 * A register write failed. The control it was for kept its
> +		 * value, which fits the old mode, so put the old format and
> +		 * limits back.
> +		 */
> +		*format =3D old_format;
> +		*crop =3D old_crop;
> +		ov12a10_set_ctrl_limits(ov, ov12a10_find_mode(old_format.width,
> +							      old_format.height));
> +	}

[Severity: Medium]
Can calling ov12a10_set_ctrl_limits() before __v4l2_ctrl_s_ctrl(ov->vblank,
...) transiently clamp and clobber ov->exposure?

__v4l2_ctrl_modify_range() preserves ov->vblank->cur.val whenever the
previous mode's vblank still fits in the new range.  When switching from
4096x3072 (vblank 274, exposure 3338) to 2048x1536 (vblank range 154..31223,
default 1810), ov->vblank->cur.val stays at 274, so exp_max is computed as
1536 + 274 - 8 =3D 1802 and ov->exposure is clamped down to 1802.

The subsequent __v4l2_ctrl_s_ctrl(ov->vblank, 1810) then widens the exposure
range back to 4..3338, leaving ov->exposure permanently clobbered at 1802
even though 3338 is valid in both modes.  If that __v4l2_ctrl_s_ctrl() call
fails, the rollback also leaves the clobbered exposure value behind.

Updating the hblank and vblank ranges, setting ov->vblank via
__v4l2_ctrl_s_ctrl() first, and then updating ov->exposure's range against
the new vblank avoids the mismatch.

[ ... ]

> +static DEFINE_RUNTIME_DEV_PM_OPS(ov12a10_pm_ops, ov12a10_power_off, ov12=
a10_power_on, NULL);

[Severity: Medium]
Should ov12a10_pm_ops use RUNTIME_PM_OPS() instead of
DEFINE_RUNTIME_DEV_PM_OPS() to avoid installing system sleep callbacks?

DEFINE_RUNTIME_DEV_PM_OPS() wires pm_runtime_force_suspend() and
pm_runtime_force_resume() as system sleep handlers, whereas
Documentation/driver-api/media/camera-sensor.rst states that bridge drivers
coordinate stopping and restarting streaming across suspend/resume and
camera sensor drivers should not implement system PM handlers.

With bridges that do not stop streaming on suspend (such as qcom-camss),
pm_runtime_force_suspend() powers off the streaming sensor and wipes its
register state, while pm_runtime_force_resume() only runs
ov12a10_power_on(), leaving the sensor in uninitialized standby with
v4l2_subdev_is_streaming() still true.

With bridges that do call disable_streams() and enable_streams() in system
PM callbacks, if the I2C sensor suspends before the bridge,
pm_runtime_force_suspend() powers it off and disables runtime PM first, so
disable_streams() writes over I2C to a powered-off sensor and
enable_streams() on resume runs before pm_runtime_force_resume() with
runtime PM disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231163418.6094=
54-1-franconbiasin@gmail.com?part=3D2
