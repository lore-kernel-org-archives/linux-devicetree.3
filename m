Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246423;
	b=AhUSogNVFMb8kK1715V3WZnBaPlvRLytXIicljhHD7DNAvI2bgo1wLNAOha2MLzQ/P+h
	 GJho7WXCOxlGVCRAZy4ln85TAqEwiB6P6Gu29m1fOC61baDkbps4eNA6gwSbZ60FVZfMr
	 Si0OgppaE5peeV+BxO+HWLcWewhWDN4s3LVckigktGjTMSqLxWdXYFRjB6YFBleSb2tYK
	 JRQDlY0NJSqynzkcAnWGkWu8EdwUdaEk5d0qVrXdO+87kMBaFIH8ofCrppXSb+4tDvsmk
	 VQv8kxgoENvz5VxI9T7WIMFibd5nwi0fc3NZ4/F9B1VjaVgg1MT6jXzhHIVsEhYNL2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246423;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9ymHJG9JPqs7WAL3/9PyM9PLwCzedEt4bCvX4GwlUT4=;
	b=pctJRr1qgCnw7iFIolWaT9auaBGJy0EjZJdjJH7FQhTrcRY/xvlM/3zepkL2mQjT2sUj
	 a6sH7IJ1UOh4gTl+6BQJuX6HV3oj83ludiJcE9PvjBod1gAc28/k3xDut0NkVjH2k6YWq
	 0sBpIzIbLnI124vKu2+aVtLonTiTCP6DUDYUHZr1x1TfoA0csod1FSG7fo6kB+l5cYs5z
	 tFyZRlogkc3S17tMfgwfUACOnB1eG0jFscwFB+ZzJ2oULsgbavE43xfKr0r+ldSU7FUNZ
	 ik/SqmdlUocSIk1IcFoxZScaiutIQhkyd5XjvsZGS8dBhliR9jRHcqn2e8KCsvEiqDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sfiep2UF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1833D606A329
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:07:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sfiep2UF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70EC61F00936;
	Mon, 14 Dec 2026 11:07:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797246422;
	bh=9ymHJG9JPqs7WAL3/9PyM9PLwCzedEt4bCvX4GwlUT4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Sfiep2UFhxOA1YggzWKJAeLL43Dpm9uoRVTmmXbv5PlfGe2aTpubBAJx9rHk/1BzF
	 2LgN8gzGyHjG10OSSQjWUsuQc093grsefQNJo2BuHgb4Duz9OicJHMg1PdqEYQjQ8I
	 YvLqUr6hgSHHxReT8cPUSD3ir3glWYbnihKbPDzRlqzwqsZCx9OmaeGJpuOQaBUX52
	 qM6pOIncv3K2X1w5clOakbx/c9lDU0ILgD7Wp1zSmPsfZ54t0/IqWhWx5eAkCnQkFi
	 yHSWv1SJNC9QslKt5oTlJ+XWeTPMOUsPheBST5ZQZ/mpp0n7wRb1giNHweKJA5vGLs
	 gRAc2g6AzRZmA==
Message-ID: <sashiko-outbox-268383@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] media: i2c: add os05e10 image sensor driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bhavin Sharma" <bhavin.sharma@siliconsignals.io>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261214105015.77205-3-bhavin.sharma@siliconsignals.io>
References: <20261214105015.77205-1-bhavin.sharma@siliconsignals.io>
 <20261214105015.77205-3-bhavin.sharma@siliconsignals.io>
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
Date: Mon, 14 Dec 2026 11:07:02 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] media: i2c: os05e10: Bayer format mismatch between commit
  message and driver
- [Medium] media: i2c: os05e10: missing V4L2_CID_HBLANK control in
  os05e10_init_controls()
- [Medium] media: i2c: os05e10: 32-bit unsigned long overflow in
  os05e10_pixel_rate()
- [Medium] media: i2c: os05e10: os05e10_disable_streams() desyncs stream
  state on I2C error
- [Medium] media: os05e10: unconditional os05e10_power_off() on probe
  error
- [Low] media: i2c: os05e10: os05e10_set_pad_format() leaves ycbcr_enc
  and flags unset
- [Low] media: os05e10: stray semicolon, unused code, and Kconfig
  indentation
--

commit e553a0570add2c15b18b3f01d15ab277ff7e0550
Author: Bhavin Sharma <bhavin.sharma@siliconsignals.io>

media: i2c: add os05e10 image sensor driver

This commit adds a V4L2 subdevice driver for the OmniVision OS05E10
2592x1944 CMOS image sensor, along with Kconfig, Makefile, and
MAINTAINERS entries.

> - Supported resolution: 2592 x 1944 @ 60fps (SBGGR10)

[Severity: Medium]
Does the sensor actually output SBGGR10 or SRGGB10?

The commit message documents SBGGR10, while os05e10_mbus_codes[]
advertises MEDIA_BUS_FMT_SRGGB10_1X10.  If the register sequence outputs
SBGGR10, reporting SRGGB10 swaps the red and blue channels during
debayering; otherwise the commit message needs to match the code.

> diff --git a/drivers/media/i2c/os05e10.c b/drivers/media/i2c/os05e10.c
> new file mode 100644
> index 0000000000000..daf5297a6fad5
> --- /dev/null
> +++ b/drivers/media/i2c/os05e10.c

[ ... ]

> +static u64 os05e10_pixel_rate(const struct os05e10_mode *mode)
> +{
> +	/* pixel_rate =3D link_freq * 2 * nr_of_lanes / bits_per_sample */
> +	return div_u64(OS05E10_LINK_FREQ_720MHZ * 2 * OS05E10_DATA_LANES,
> +		       mode->bpp);
> +}

[Severity: Medium]
Can this multiplication overflow on 32-bit architectures?

HZ_PER_MHZ is 1000000UL, so OS05E10_LINK_FREQ_720MHZ * 2 *
OS05E10_DATA_LANES is evaluated in 32-bit unsigned long before widening to
u64.  The product 5,760,000,000 exceeds ULONG_MAX and wraps to
1,465,032,704, producing a compile-time overflow warning and reporting
146,503,270 Hz instead of 576,000,000 Hz for V4L2_CID_PIXEL_RATE.
Evaluating the product in 64-bit arithmetic (for example with 2ULL or
link_freq_menu_items[0]) avoids the wrap.

[ ... ]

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

The V4L2 raw camera sensor UAPI requires V4L2_CID_HBLANK (at least
read-only) alongside V4L2_CID_VBLANK and V4L2_CID_PIXEL_RATE so userspace
stacks like libcamera can compute line length, exposure duration, and
frame interval.  OS05E10_REG_VTS and OS05E10_REG_HTS are defined earlier
in the file, though neither is currently used.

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
Will returning a non-zero ret after pm_runtime_put() desynchronize V4L2
stream state from runtime PM?

When .disable_streams() returns an error, v4l2_subdev_disable_streams()
skips v4l2_subdev_set_streams_enabled(..., false) and
v4l2_subdev_disable_privacy_led().  Because pm_runtime_put() already
dropped the reference and allowed the sensor to power down, a subsequent
enable fails with -EALREADY and a retry of disable calls
pm_runtime_put() a second time.  Returning 0 after logging the I2C error
keeps the stream state and PM refcount in sync.

[ ... ]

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
Should os05e10_set_pad_format() also initialize fmt->format.ycbcr_enc and
clear fmt->format.flags?

subdev_do_ioctl() only zeroes the reserved fields before calling
.set_fmt(), so arbitrary userspace values for ycbcr_enc and flags get
stored in the pad state and echoed back on VIDIOC_SUBDEV_G_FMT.

[ ... ]

> +error_out:
> +	v4l2_fwnode_endpoint_free(&bus_cfg);
> +
> +	return ret;
> +};

[Severity: Low]
There is a stray semicolon after the closing brace of
os05e10_parse_endpoint().

A few other minor cleanups: struct os05e10 has a write-only vblank
pointer that is never read, linux/bitops.h and linux/cleanup.h are
included without being used, and the VIDEO_OS05E10 entry in
drivers/media/i2c/Kconfig is indented with spaces instead of tabs.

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

[Severity: Medium]
Can this error path call os05e10_power_off() twice if runtime PM suspends
the device before v4l2_async_register_subdev_sensor() fails?

Runtime PM is enabled with usage_count at 0 before async registration.
If a notifier exposes the subdev node and a concurrent control ioctl
triggers a runtime PM get/put cycle before a later registration step
fails, the device is already suspended when error_subdev_cleanup runs:

CPU0                                 CPU1
os05e10_probe()
  os05e10_power_on()
  pm_runtime_set_active()
  pm_runtime_enable()
  v4l2_async_register_subdev_sensor()
    ... exposes subdev node ...
                                     os05e10_set_ctrl()
                                       pm_runtime_get_if_active()
                                       ...
                                       pm_runtime_put()
                                         os05e10_power_off()
    ... later step fails ...
  error_subdev_cleanup:
  pm_runtime_disable()
  pm_runtime_set_suspended()
  os05e10_power_off()  <-- double disable of xclk and supplies

The second os05e10_power_off() causes unbalanced clk_disable_unprepare()
and regulator_bulk_disable() calls.  Holding a reference with
pm_runtime_get_noresume() across v4l2_async_register_subdev_sensor() (or
checking !pm_runtime_status_suspended() after pm_runtime_disable(), as in
os05e10_remove()) avoids the double power-off.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214105015.7720=
5-1-bhavin.sharma@siliconsignals.io?part=3D2
