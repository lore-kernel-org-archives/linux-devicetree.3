Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798047917;
	b=ejFJ5H7zqnZQg9FeX0aKz5Vk+s+7d3QlBbXd9TkDFFp7Yt7f6XBa1F3DxCSv+tGrgwVj
	 Sv24N1e0u36my3meFWGMZVT1ImNJRLQM1GamplMuMrfY38RZjCIwB4ReSUXhLJ7pWeNjA
	 LNe/C7xbvvcyo/he0GXq+4Y/c0sDgpz51ouQT/+ndpket1AkR6+iaJ+vdvXoKX8f996xH
	 bYHE28oPCLeL72ZSg5qp4LXe/Cm/W+ycUm/n7VjbGOWJ365YIR40DM5Nxb4aE9FWFWIvP
	 dN1auEcbPVdGvIa2RkjfbgFfTk7L0xHkolGTNU5roOS/6vUNUdrDbkHCObyI/hOjbSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798047917;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DvSgCvm7z0Z2z4VMGO/P3U2FHyG0IYxkZJ563n8Wsf4=;
	b=j4jJSesVoswZESEZ/ssN5WzhafDt612ur56rdLls9K5XTL16+U5Uhl8jIP+afm2nTdRE
	 0jObofS9oaLjL8Rhyja91d4ctJCmaCOlvQVB3rD4eWz8koD2ipxwalXjGBGD3glzLnYnI
	 SHwNqE+djilOaxdpjSWxTBSvi+qdzukzH9cccvFkAkSWvVoC6WDy/GM/gmqSNrjvK62V4
	 FCQcL0mfferfoSRZdAvLQl2qKwG11yDvcxhYVWBY+oSc0qw16gJkC20cg2u63TbKz8zWJ
	 M79emcV8ZVR3edPT+ZZwom30shQvClKoWEkEAfq5asLUhKTE4dVIE5dKdf9MIDwlnpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JzgZ6ykE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B64C7606A333
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 17:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JzgZ6ykE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1543B1F000D9;
	Wed, 23 Dec 2026 17:45:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798047917;
	bh=DvSgCvm7z0Z2z4VMGO/P3U2FHyG0IYxkZJ563n8Wsf4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JzgZ6ykEs2k9jOn7zjBu5JqbfAyXfY/mq39WOLxqmZwmNHxgTNJzpb/LbaquvVMOK
	 2IEsx7ZwgsuZVkwAq7cqskiCMmieVRi0IV5nQeJk2Bjc83gIt/QJ5fhQ0g30LnRqxF
	 EJCj7wGAlpUPoOWk/ZRTW+YNqAfr6PdsPMPW9KB+g/FIh25Fof3tGWctnY2fgK4gSr
	 PKyY9Af8MoZ707A9x5v0f1H2K0EFbFHd+M17OLybP5+iObj9//DdfMFqelRTC5pmc2
	 WzH+WEERZkPVqyF9bqNUYt3sBEUEyPsGBxpJt3ibv3qyElW+TEbeud0uUsMOHU76Ry
	 EA9l50ttazv/w==
Message-ID: <sashiko-outbox-286504@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] media: i2c: Add OmniVision OV12A10 image sensor
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Franco Biasin" <franconbiasin@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261223173139.3673586-3-franconbiasin+kernel@gmail.com>
References: <20261223173139.3673586-1-franconbiasin+kernel@gmail.com>
 <20261223173139.3673586-3-franconbiasin+kernel@gmail.com>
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
Date: Wed, 23 Dec 2026 17:45:16 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] media: ov12a10: stale exposure range after mode switch in
  ov12a10_set_fmt()
- [Medium] media: ov12a10: possible double power-off on err_pm path in
  ov12a10_probe()
- [Low] media: ov12a10: partial state update on error in
  ov12a10_set_fmt()
--

commit e05c38d200bfe194b16e931ff515245acab16103
Author: Franco Biasin <franconbiasin@gmail.com>

media: i2c: Add OmniVision OV12A10 image sensor driver

This commit adds a V4L2 subdevice driver for the OmniVision OV12A10 12MP
MIPI CSI-2 camera sensor, supporting 4096x3072 and 2048x1536 modes using
the CCI register helpers, subdev active state, and runtime PM.

> diff --git a/drivers/media/i2c/ov12a10.c b/drivers/media/i2c/ov12a10.c
> new file mode 100644
> index 0000000000000..b9ec073b95f20
> --- /dev/null
> +++ b/drivers/media/i2c/ov12a10.c
> @@ -0,0 +1,612 @@

[ ... ]

> +static int ov12a10_set_fmt(struct v4l2_subdev *sd, const struct v4l2_sub=
dev_client_info *ci,
> +			   struct v4l2_subdev_state *state,
> +			   struct v4l2_subdev_format *fmt)
> +{

[ ... ]

> +	*v4l2_subdev_state_get_format(state, 0) =3D fmt->format;
> +
> +	if (fmt->which !=3D V4L2_SUBDEV_FORMAT_ACTIVE)
> +		return 0;
> +
> +	hblank =3D OV12A10_HTS - mode->width;
> +	ret =3D __v4l2_ctrl_modify_range(ov->hblank, hblank, hblank, 1, hblank);
> +	if (ret)
> +		return ret;
> +	vblank =3D mode->vts - mode->height;
> +	ret =3D __v4l2_ctrl_modify_range(ov->vblank, vblank,
> +				       OV12A10_VTS_MAX - mode->height, 1, vblank);
> +	if (ret)
> +		return ret;
> +	return __v4l2_ctrl_s_ctrl(ov->vblank, vblank);
> +}

[Severity: Medium]
Can switching active modes leave ov->exposure with a stale range?

If userspace sets V4L2_CID_VBLANK to 1810 in 4096x3072 mode (expanding
ov->exposure to [4, 4874]) and switches to 2048x1536, the new default
vblank is also 1810.  Since 1810 is valid and unchanged, neither
__v4l2_ctrl_modify_range() nor __v4l2_ctrl_s_ctrl() calls ov12a10_set_ctrl(=
).

V4L2_CID_EXPOSURE then keeps its stale maximum and value up to 4874 even
though 2048x1536 at vblank 1810 has a maximum valid exposure of 3338,
letting userspace program out-of-range exposure values.  Explicitly
updating ov->exposure with __v4l2_ctrl_modify_range() avoids this.

[Severity: Low]
Can an I2C failure during ov12a10_set_fmt() leave the active format and
controls partially updated?

When the sensor is active while not streaming (for example with CONFIG_PM
disabled, where pm_runtime_get_if_in_use() returns -EINVAL), updating
ov->vblank invokes ov12a10_set_ctrl() and writes OV12A10_REG_VTS.

If that write fails, ov12a10_set_fmt() returns the error after already
mutating the active pad format, ov->hblank, ov->exposure range, and
ov->vblank range, which can leave ov->vblank's current value outside its
new bounds.

[ ... ]

> +static int ov12a10_probe(struct i2c_client *client)
> +{

[ ... ]

> +	pm_runtime_set_active(dev);
> +	pm_runtime_enable(dev);
> +
> +	ret =3D v4l2_async_register_subdev_sensor(&ov->sd);
> +	if (ret) {
> +		dev_err_probe(dev, ret, "failed to register subdev\n");
> +		goto err_pm;
> +	}
> +
> +	pm_runtime_idle(dev);
> +	return 0;
> +
> +err_pm:
> +	pm_runtime_disable(dev);
> +	pm_runtime_set_suspended(dev);
> +	v4l2_subdev_cleanup(&ov->sd);
> +err_entity:
> +	media_entity_cleanup(&ov->sd.entity);
> +err_ctrls:
> +	v4l2_ctrl_handler_free(&ov->ctrls);
> +err_power:
> +	ov12a10_power_off(dev);
> +	return ret;
> +}

[Severity: Medium]
Can the err_pm path in ov12a10_probe() call ov12a10_power_off() twice?

Runtime PM is enabled with usage_count at zero because the driver core
does not hold a reference on dev during probe.  If an async notifier
exposes the subdev and a runtime PM get/put cycle suspends dev before
v4l2_async_register_subdev_sensor() fails, err_pm powers it off again.

That calls clk_disable_unprepare() and regulator_disable() a second time
on already-disabled resources, causing enable-count underflow warnings.
Checking !pm_runtime_status_suspended(dev) before pm_runtime_set_suspended()
as in ov12a10_remove() avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223173139.3673=
586-1-franconbiasin+kernel@gmail.com?part=3D2
