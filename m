Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485843;
	b=hD9BMnFTVE3JdTNBcCri7ofbsy+qg/wnSZqvWBtL0MQjI5OVatBpCV5dujNXanMFm5Bb
	 h2fvoux1kkKMTydd2YKkvjZ0CRcCW7ws/0AkPZhGP+pZBVEHO2mH62IdD1xDisk983OPv
	 Zxw159j0q+q29GUVSzf5Qaz3GFgO0qmnRIEIableeeoDTGXO7fEXEbL2X7iBDBWRvFD8s
	 fNVRgObzAZ2vbzGCcOppJh/X0bBeYfn6qJTw3bMjGneQ3IMdmrZKN/XgqjeyyIN/uCwUg
	 Jfp3aITgj9hFZIgUXJXswZrxiqGx97j3gbLaiq9B92myUNbeq/smgMGKwjKAnVRbJ/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485843;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Hshs17WkP/X63EdoHtyiec1iAckoRk3afw2/NIgUMMc=;
	b=EUg+d0JLmVpJJMwDost8pt+WrUdFzlrZLqCC3m/Isxi01d1pguveSKEr7jQ/BM4ONRws
	 FlEI4JHAv8ardpTy7oxPJ0l6Gba9h47sPTwMC464cYhtYnZPmf9LcE7MBpylQWuFlF+ti
	 3GbtbYnNwMfjyLSw6whc+WeLNuMnVKdWsBNEX4jr+gUMAqlWwO2ruuZ502AmDrWzjwTq2
	 5HjdSSIw7JBlIw/xaMLDj2SYIF6eDsOi9wMYRcNCvl+m0G2TwEsf3CFie6LY1OZP76WxM
	 VeYevwXr7row3B3JF0Xylxq3FVky4oPMuiUOKwVixfFJ1PcGQYFZPWohqxYxMGnvNvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qux9u0Y2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A550606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 19:24:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qux9u0Y2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3DFA1F000D9;
	Mon, 28 Dec 2026 19:24:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798485843;
	bh=Hshs17WkP/X63EdoHtyiec1iAckoRk3afw2/NIgUMMc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qux9u0Y2K4FR0pWiI7pQzd3H7k7BYxb+5HDgLUg07xzKhghB1qUhnNc1etrH0rlNa
	 pQVZBDQJOshU2fk8XwoBbsQBgUzNcnXUAh2/id/aNliwAv8yNJDt+aggzMzHSVX13P
	 KiVZsdEixjc9U/MNRGRm9ZwBcVkyhXYDP01ze4BEpPMoP0ZYC34iA64Nix+S5+4Pd/
	 LTDRoZHfhvT9Dw9Aq8TIY3pvPxKRoGwapwQLIeZvjPldtkLDFMVW5NfJUoio8IRRiS
	 Z9a5Lg5LvPqloWNb0Nbo38qkEBaPnv8xZhV8q2h/U+PNSlfSOEP63+tKJ+rAFCwaSA
	 odlkhY9uh4+3Q==
Message-ID: <sashiko-outbox-290774@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] media: i2c: Add SmartSens SC2336 image sensor
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Suraj Sonawane" <surajsonawane0215@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261228191001.19030-4-surajsonawane0215@gmail.com>
References: <20261228191001.19030-1-surajsonawane0215@gmail.com>
 <20261228191001.19030-4-surajsonawane0215@gmail.com>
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
Date: Mon, 28 Dec 2026 19:24:02 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] media: i2c: sc2336: double sc2336_power_off() on
  sc2336_probe() error path
- [Medium] media: i2c: sc2336: sc2336_disable_streams() error desyncs
  stream and PM state
- [Medium] media: i2c: sc2336: sc2336_set_fmt() allows live blanking
  reset while streaming
- [Low] media: i2c: sc2336: unused SC2336_REG_DIG_GAIN register macro
  definition
--

commit bb97953200b0e63ba68f429f16d234ef3b7b7965
Author: Suraj Sonawane <surajsonawane0215@gmail.com>

media: i2c: Add SmartSens SC2336 image sensor driver

This commit adds a V4L2 subdevice driver for the SmartSens SC2336 2MP
MIPI CSI-2 image sensor, along with Kconfig, Makefile, and MAINTAINERS
entries.

> diff --git a/drivers/media/i2c/sc2336.c b/drivers/media/i2c/sc2336.c
> new file mode 100644
> index 0000000000000..6accd41bb0d11
> --- /dev/null
> +++ b/drivers/media/i2c/sc2336.c
> @@ -0,0 +1,901 @@

[ ... ]

> +#define SC2336_REG_DIG_GAIN		CCI_REG8(0x3e06)
> +#define SC2336_REG_DIG_FINE_GAIN	CCI_REG8(0x3e07)
> +#define SC2336_REG_ANA_GAIN		CCI_REG8(0x3e09)

[Severity: Low]
SC2336_REG_DIG_GAIN is defined here but never referenced anywhere in the
driver; V4L2_CID_DIGITAL_GAIN only writes SC2336_REG_DIG_FINE_GAIN.  Can
this unused macro be removed?

[ ... ]

> +static int sc2336_disable_streams(struct v4l2_subdev *sd,
> +				  struct v4l2_subdev_state *state, u32 pad,
> +				  u64 streams_mask)
> +{
> +	struct sc2336 *sc2336 =3D to_sc2336(sd);
> +	int ret;
> +
> +	ret =3D cci_write(sc2336->regmap, SC2336_REG_MODE_SELECT,
> +			SC2336_MODE_STANDBY, NULL);
> +	if (ret)
> +		dev_err(sc2336->dev, "failed to stop streaming: %d\n", ret);
> +
> +	pm_runtime_put_autosuspend(sc2336->dev);
> +
> +	return ret;
> +}

[Severity: Medium]
Can returning a non-zero error from sc2336_disable_streams() after
calling pm_runtime_put_autosuspend() desynchronize V4L2 stream state
from runtime PM?

When cci_write() fails over I2C, v4l2_subdev_disable_streams() skips
v4l2_subdev_set_streams_enabled(..., false) on a non-zero return, so
pad 0 stays marked streaming even though the runtime PM reference has
been dropped.  Subsequent stream starts then fail with -EALREADY, and a
retry of stream disable underflows the runtime PM usage count.  Since
dropping the runtime PM reference powers the sensor off regardless,
returning 0 after logging the error avoids the desync.

> +static int sc2336_set_fmt(struct v4l2_subdev *sd,
> +			  const struct v4l2_subdev_client_info *ci,
> +			  struct v4l2_subdev_state *state,
> +			  struct v4l2_subdev_format *fmt)
> +{
> +	struct sc2336 *sc2336 =3D to_sc2336(sd);
> +	const struct sc2336_mode *mode;
> +	s64 hblank, vblank_def;
> +	int ret;
> +
> +	mode =3D sc2336_find_mode(&fmt->format);
> +	sc2336_update_pad_format(mode, &fmt->format);
> +	*v4l2_subdev_state_get_format(state, fmt->pad) =3D fmt->format;
> +
> +	if (fmt->which =3D=3D V4L2_SUBDEV_FORMAT_TRY)
> +		return 0;
> +
> +	hblank =3D mode->hts - mode->width;
> +	ret =3D __v4l2_ctrl_modify_range(sc2336->hblank, hblank, hblank, 1,
> +				       hblank);
> +	if (ret)
> +		return ret;
> +
> +	vblank_def =3D mode->vts - mode->height;
> +	ret =3D __v4l2_ctrl_modify_range(sc2336->vblank, vblank_def,
> +				       SC2336_VTS_MAX - mode->height, 1,
> +				       vblank_def);
> +	if (ret)
> +		return ret;
> +
> +	return __v4l2_ctrl_s_ctrl(sc2336->vblank, vblank_def);
> +}

[Severity: Medium]
Should sc2336_set_fmt() return -EBUSY when called for
V4L2_SUBDEV_FORMAT_ACTIVE while streaming?

The V4L2 subdev core does not block VIDIOC_SUBDEV_S_FMT while streaming,
so without a v4l2_subdev_is_streaming(sd) check, __v4l2_ctrl_s_ctrl()
resets V4L2_CID_VBLANK to its default and writes SC2336_REG_VTS (and
clamps SC2336_REG_EXPOSURE) directly to the live sensor.

[ ... ]

> +	pm_runtime_set_active(dev);
> +	pm_runtime_enable(dev);
> +	pm_runtime_set_autosuspend_delay(dev, 1000);
> +	pm_runtime_use_autosuspend(dev);
> +
> +	ret =3D v4l2_async_register_subdev_sensor(&sc2336->sd);
> +	if (ret) {
> +		dev_err_probe(dev, ret, "failed to register subdev\n");
> +		goto err_rpm;
> +	}
> +
> +	pm_runtime_idle(dev);
> +
> +	return 0;
> +
> +err_rpm:
> +	pm_runtime_dont_use_autosuspend(dev);
> +	pm_runtime_disable(dev);
> +	pm_runtime_set_suspended(dev);
> +	v4l2_subdev_cleanup(&sc2336->sd);
> +err_entity_cleanup:
> +	media_entity_cleanup(&sc2336->sd.entity);
> +err_ctrl_free:
> +	v4l2_ctrl_handler_free(&sc2336->ctrl_handler);
> +err_power_off:
> +	sc2336_power_off(dev);
> +	return ret;
> +}

[Severity: Medium]
Does this runtime PM sequence power the sensor off twice if
v4l2_async_register_subdev_sensor() fails?

Because pm_runtime_enable() runs while usage_count is 0 and before
pm_runtime_use_autosuspend(), pm_runtime_set_autosuspend_delay() calls
update_autosuspend() -> rpm_idle() -> rpm_suspend(), which synchronously
runs sc2336_power_off() instead of arming the 1000 ms delay.  On the
err_rpm path, pm_runtime_dont_use_autosuspend() also runs before
pm_runtime_disable(), and err_rpm unconditionally falls through to
sc2336_power_off() without checking !pm_runtime_status_suspended(dev).

That calls clk_disable_unprepare() and regulator_bulk_disable() twice
for a single sc2336_power_on(), causing clock and regulator refcount
underflows.  Configuring autosuspend before pm_runtime_enable() and
checking !pm_runtime_status_suspended(dev) after pm_runtime_disable()
avoids both the premature suspend and the double power-off.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228191001.1903=
0-1-surajsonawane0215@gmail.com?part=3D3
