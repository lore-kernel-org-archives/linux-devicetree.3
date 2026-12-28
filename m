Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798445500;
	b=FrTmWNsl5REqmcEA/YuNCZZtwFLwN363dU3oQYavNnUbM1sXWo5+4A/mcBfwk6VJ0WY1
	 koMqGE+5R9gH3BGyII0TcS3TT+82M8GHF7M3nunJyxTABYu1bin4j1yIHoEV2psU6e+5G
	 E2r6V1mp2JL4TAORORvwUiirknjlcSe6OtRQ0fblxO5M88UkuVRCI6aPubMkI91/Fd2d0
	 IIFXyeZC+0wcEiabIwPI6KVq72Zit/XDIXHvx+kcbTtr4jw7tybl0cdJRFxNTzGKM6XjG
	 /+uRDpcbiOZgLfzvg4aJRlJWEgiFkFP33PiLChbaZ0WSxNNSxMArTM2AclxB7Ru/Z/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798445500;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Zok3I3ze8kYg8bT5dG7rPXg4KtWhZ45EFUWtWl9v55w=;
	b=B2dwIVEwcIUaWS5A5LpxwxPuI30c/muKIcpo7JhgXvB9X0EaBOps/2/PagQvBIeSHWxl
	 5ys50jORVXZCCBFI/CoCHswzrr18ZNuXfc5vfcncbg1JcPLp4cNrT9M1FUbvHh8qr+kyh
	 L4zGBqxmN5ZNuq8PekUW8DzKiVkt+q3K+eyZekXqiDtW9ijVkBEcntTJ4hedTPTQsm7Ep
	 Q7++5SoxYaIKAO/56DEr0bNZ9RdnHgXGUSC5+vdBbxwQlTOSBAZimAScu12RWpSv3Cy6c
	 07LPLgfhDRuezVSQ6aKWLPwcwscJz+8BtTIGzs+OvtF9h6Dj3sJ96Vg0t+OA2tMI5vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m1t7DQhu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45DD5606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 08:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m1t7DQhu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D33F1F000DA;
	Mon, 28 Dec 2026 08:11:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798445499;
	bh=Zok3I3ze8kYg8bT5dG7rPXg4KtWhZ45EFUWtWl9v55w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m1t7DQhuH3CIQNL3v+uBAfI+pF0eW1p/bxzHs5HNySnXxsD1OmLJHU67b7zw9i6vI
	 Py1bM4tEA7uQ0wxLVrKYr7BkasKXqJeA6xETKJ2ceCAlK64rSn2J53VBsVLy51pbsa
	 nrwQBnRAqcuc4i8JdLs2O8aQ4aLw75o0OSAi/LbET+TQEHWWM0KR+r67qr7ZjoCGvA
	 6XUQ40oTRfwptiyeG82M3ih0FaVAHLp29IcoVaA6E86UZNXyNk5U8Mf1psO8R9sEm1
	 o9seq4XnSt+6+iCq3m2Gl++Wh3LbDS0JPkwYuAGZAvV9qDwWjvB1M8I/OdfknmdHOD
	 PDOGBdf9oGp6g==
Message-ID: <sashiko-outbox-290147@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] media: i2c: add os05e10 image sensor driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bhavin Sharma" <bhavin.sharma@siliconsignals.io>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261228075155.26506-3-bhavin.sharma@siliconsignals.io>
References: <20261228075155.26506-1-bhavin.sharma@siliconsignals.io>
 <20261228075155.26506-3-bhavin.sharma@siliconsignals.io>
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
Date: Mon, 28 Dec 2026 08:11:39 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] media: i2c: os05e10: 32-bit unsigned long overflow in
  os05e10_pixel_rate()
- [Medium] media: os05e10: missing V4L2_CID_HBLANK in
  os05e10_init_controls()
- [Medium] media: os05e10: os05e10_disable_streams() desyncs V4L2 and PM
  state on error
- [Medium] media: os05e10: unbalanced pm_runtime_put() on -EINVAL in
  os05e10_set_ctrl()
- [Medium] media: os05e10: unconditional os05e10_power_off() on
  os05e10_probe() error
- [Medium] media: i2c: os05e10: binding lacks
  video-interface-devices.yaml ref
- [Low] media: os05e10: unsanitized ycbcr_enc and flags in
  os05e10_set_pad_format()
- [Low] media: os05e10: stray semicolon, unused code, and Kconfig
  indentation
--

commit 0cf331afa14b3b6acc77c0e89bdb4ec7aec503a1
Author: Bhavin Sharma <bhavin.sharma@siliconsignals.io>

media: i2c: add os05e10 image sensor driver

This commit adds a V4L2 subdevice driver for the OmniVision OS05E10 CMOS
image sensor supporting 2592x1944 SBGGR10 capture with manual exposure,
gain, and vertical blanking controls.

> diff --git a/drivers/media/i2c/os05e10.c b/drivers/media/i2c/os05e10.c
> new file mode 100644
> index 0000000000000..8324ab6b7d0b1
> --- /dev/null
> +++ b/drivers/media/i2c/os05e10.c

[ ... ]

> +static int os05e10_set_ctrl(struct v4l2_ctrl *ctrl)
> +{

[ ... ]

> +	if (pm_runtime_get_if_active(os05e10->dev) =3D=3D 0)
> +		return 0;
> +
> +	switch (ctrl->id) {

[ ... ]

> +	pm_runtime_put(os05e10->dev);
> +
> +	return ret;
> +}

[Severity: Medium]
Can this drop the runtime PM usage count without a matching increment
when pm_runtime_get_if_active() returns -EINVAL?

When runtime PM is disabled (dev->power.disable_depth > 0),
pm_runtime_get_if_active() returns -EINVAL without incrementing
usage_count, while pm_runtime_put() still calls rpm_drop_usage_count().
With DEFINE_RUNTIME_DEV_PM_OPS, a bridge driver restarting streaming
before os05e10 resumes can enter __v4l2_ctrl_handler_setup() while
runtime PM is disabled, underflowing usage_count on each control and
writing to a potentially powered-off sensor.  Saving the return value
and calling pm_runtime_put() only when it is positive avoids the
imbalance while keeping !CONFIG_PM working.

[ ... ]

> +static u64 os05e10_pixel_rate(const struct os05e10_mode *mode)
> +{
> +	/* pixel_rate =3D link_freq * 2 * nr_of_lanes / bits_per_sample */
> +	return div_u64(OS05E10_LINK_FREQ_720MHZ * 2 * OS05E10_DATA_LANES,
> +		       mode->bpp);
> +}

[Severity: Medium]
Does OS05E10_LINK_FREQ_720MHZ * 2 * OS05E10_DATA_LANES overflow 32-bit
unsigned long on 32-bit architectures?

HZ_PER_MHZ is 1000000UL, so the product 5,760,000,000 exceeds 32-bit
ULONG_MAX before promotion to u64, triggering a compile-time overflow
warning and wrapping V4L2_CID_PIXEL_RATE from 576,000,000 Hz down to
146,503,270 Hz.  Evaluating the product in 64-bit arithmetic (for
example using 2ULL or link_freq_menu_items[0]) avoids the wrap.

> +
> +static int os05e10_init_controls(struct os05e10 *os05e10)
> +{
> +	const struct os05e10_mode *mode =3D &supported_modes[0];
> +	struct v4l2_fwnode_device_properties props;
> +	struct v4l2_ctrl_handler *ctrl_hdlr;
> +	u64 vblank_def, exp_max, pixel_rate;
> +	struct v4l2_ctrl *link_freq;
> +	int ret;
> +
> +	ret =3D v4l2_fwnode_device_parse(os05e10->dev, &props);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Does the devicetree binding for ovti,os05e10 allow the orientation and
rotation properties that v4l2_fwnode_device_parse() reads here?

Documentation/devicetree/bindings/media/i2c/ovti,os05b10.yaml still has
additionalProperties: false without referencing
/schemas/media/video-interface-devices.yaml# (with
unevaluatedProperties: false), so any board DTS specifying orientation
or rotation for ovti,os05e10 will fail make dtbs_check.

> +
> +	ctrl_hdlr =3D &os05e10->handler;
> +	v4l2_ctrl_handler_init(ctrl_hdlr, 12);
> +
> +	pixel_rate =3D os05e10_pixel_rate(mode);
> +	v4l2_ctrl_new_std(ctrl_hdlr, &os05e10_ctrl_ops, V4L2_CID_PIXEL_RATE,
> +			  pixel_rate, pixel_rate, 1, pixel_rate);
> +
> +	link_freq =3D v4l2_ctrl_new_int_menu(ctrl_hdlr, &os05e10_ctrl_ops,
> +					   V4L2_CID_LINK_FREQ,
> +					   ARRAY_SIZE(link_freq_menu_items) - 1,
> +					   0, link_freq_menu_items);
> +
> +	vblank_def =3D mode->vts - mode->height;
> +	os05e10->vblank =3D v4l2_ctrl_new_std(ctrl_hdlr, &os05e10_ctrl_ops,
> +					    V4L2_CID_VBLANK,
> +					    OS05E10_VTS_BASE - mode->height,
> +					    OS05E10_VTS_BASE - mode->height +
> +					    OS05E10_VBLANK_MAX,
> +					    1, vblank_def);

[Severity: Medium]
Should os05e10_init_controls() also register V4L2_CID_HBLANK?

The raw camera sensor UAPI requires V4L2_CID_HBLANK alongside
V4L2_CID_VBLANK and V4L2_CID_PIXEL_RATE so userspace frameworks such as
libcamera can compute line length, exposure time, and frame interval.
OS05E10_REG_VTS and OS05E10_REG_HTS are also defined as unused macros
earlier in the file.

[ ... ]

> +static int os05e10_disable_streams(struct v4l2_subdev *sd,
> +				   struct v4l2_subdev_state *state, u32 pad,
> +				   u64 streams_mask)
> +{
> +	struct os05e10 *os05e10 =3D to_os05e10(sd);
> +	int ret;
> +
> +	ret =3D cci_write(os05e10->cci, OS05E10_REG_STREAM_CTRL,
> +			OS05E10_STREAM_CTRL_OFF, NULL);
> +	if (ret)
> +		dev_err(os05e10->dev, "Failed to stop stream\n");
> +
> +	pm_runtime_put(os05e10->dev);
> +
> +	return ret;
> +}

[Severity: Medium]
Does returning a non-zero error after pm_runtime_put() leave V4L2 stream
state out of sync with runtime PM?

When .disable_streams() returns an error, v4l2_subdev_disable_streams()
skips clearing the enabled stream state and disabling any privacy LED,
even though pm_runtime_put() has already released the power reference.
Subsequent enable calls then fail with -EALREADY, and a retry of
disable_streams() calls pm_runtime_put() a second time and underflows
usage_count.  Returning 0 after logging the write error and calling
pm_runtime_put() keeps both states aligned since powering off stops
streaming.

[ ... ]

> +static int os05e10_set_pad_format(struct v4l2_subdev *sd,
> +				  const struct v4l2_subdev_client_info *ci,
> +				  struct v4l2_subdev_state *sd_state,
> +				  struct v4l2_subdev_format *fmt)
> +{
> +	const struct os05e10_mode *mode =3D &supported_modes[0];
> +	struct v4l2_mbus_framefmt *format;
> +
> +	format =3D v4l2_subdev_state_get_format(sd_state, 0);
> +
> +	fmt->format.code =3D os05e10_mbus_codes[0];
> +	fmt->format.width =3D mode->width;
> +	fmt->format.height =3D mode->height;
> +	fmt->format.field =3D V4L2_FIELD_NONE;
> +	fmt->format.colorspace =3D V4L2_COLORSPACE_RAW;
> +	fmt->format.quantization =3D V4L2_QUANTIZATION_FULL_RANGE;
> +	fmt->format.xfer_func =3D V4L2_XFER_FUNC_NONE;
> +
> +	*format =3D fmt->format;

[Severity: Low]
Should os05e10_set_pad_format() also initialize fmt->format.ycbcr_enc
and clear fmt->format.flags?

subdev_do_ioctl() only zeroes the reserved fields before calling
set_fmt, so arbitrary userspace ycbcr_enc or flags values passed to
VIDIOC_SUBDEV_S_FMT are stored in the pad state and returned by
subsequent VIDIOC_SUBDEV_G_FMT calls.

[ ... ]

> +error_out:
> +	v4l2_fwnode_endpoint_free(&bus_cfg);
> +
> +	return ret;
> +};

[Severity: Low]
There is a stray semicolon after the closing brace of
os05e10_parse_endpoint().

A few other minor cleanups in this patch: struct os05e10's vblank field
is assigned in os05e10_init_controls() but never read, linux/bitops.h
and linux/cleanup.h are included without being used, and the
VIDEO_OS05E10 entry in drivers/media/i2c/Kconfig uses spaces instead of
tabs for indentation.

[ ... ]

> +	pm_runtime_set_active(os05e10->dev);
> +	pm_runtime_enable(os05e10->dev);
> +
> +	ret =3D v4l2_async_register_subdev_sensor(&os05e10->sd);
> +	if (ret) {
> +		dev_err_probe(os05e10->dev, ret,
> +			      "failed to register os05e10 sub-device\n");
> +		goto error_subdev_cleanup;
> +	}
> +
> +	pm_runtime_idle(os05e10->dev);
> +
> +	return 0;
> +
> +error_subdev_cleanup:
> +	v4l2_subdev_cleanup(&os05e10->sd);
> +	pm_runtime_disable(os05e10->dev);
> +	pm_runtime_set_suspended(os05e10->dev);
> +
> +error_media_entity:
> +	media_entity_cleanup(&os05e10->sd.entity);
> +
> +error_handler_free:
> +	v4l2_ctrl_handler_free(os05e10->sd.ctrl_handler);
> +
> +error_power_off:
> +	os05e10_power_off(os05e10->dev);
> +
> +	return ret;
> +}

[Severity: Medium]
Can error_subdev_cleanup call os05e10_power_off() a second time if the
sensor runtime-suspends before v4l2_async_register_subdev_sensor()
fails?

Runtime PM is enabled with usage_count at 0 before async registration:

CPU0                                  CPU1
os05e10_probe()
  pm_runtime_set_active()
  pm_runtime_enable()
  v4l2_async_register_subdev_sensor()
    ... notifier bound/complete ...
                                      os05e10_set_ctrl()
                                        pm_runtime_get_if_active()
                                        pm_runtime_put()
                                          -> os05e10_power_off()
    returns error
error_subdev_cleanup:
  pm_runtime_disable()
  pm_runtime_set_suspended()
error_power_off:
  os05e10_power_off()                 <-- double clk/regulator disable

Unlike os05e10_remove(), the error path does not check
!pm_runtime_status_suspended() before calling os05e10_power_off(), which
causes clock and regulator enable-count underflows and WARN() splats.
Holding pm_runtime_get_noresume() across registration, or checking
!pm_runtime_status_suspended() after pm_runtime_disable() before
powering off and setting suspended, prevents the double disable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228075155.2650=
6-1-bhavin.sharma@siliconsignals.io?part=3D2
