Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536752;
	b=JeR9uIPr3lGWAqS+GKy9P9OyFWK5C3MJm7Ipn6aFgrGnnJk31hF78Xny69z2pnRevrF4
	 5L4N8VSj7bjEQuhL2b5N5CaBmOri44v5K1cXVKECY61XlmiP5W/X82cfl9jHDllhZbXdr
	 56QZ4iVFhvmVa06UzZMQcwU7Yr93e8+ZgVPovAh+nUrrwNX4Yjy6pfJjyQWrlHJeHDdh/
	 Tn9e5eTnjcfOEODKAUojURcel1Yx9Bn4YgiJp8Z1lhBjtjrOVgs1kTymStcLqjpBZxeWE
	 LZy8D0YiNvxTbcnOWg81NNUAFV9rYhBud0UCuY36HVslDwOyDltv/blJeh37XERgzNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536752;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Bgk2GDCtpvE9Yv8tO7kYE6QzHxR3sOX9OqSprqdw7cQ=;
	b=jKPaLUo86CnPSRQ1R2j3rT4c2SMWlPYiSZImy3g+7GxfOhc2F5v38sdRAsT+fsuDpTrk
	 rHBQWndQu7oJdeZ+GrnpPZnasYeSa+oKcaw3344Rjv78CFKEAbMvRatNo4Pb8eSzEEpzr
	 O2LS6D4kkeHm53jfaDBC8trKaKzVrfcYLs4eTkbXOanwWpE428UF4QjbpEN+SwWtr4oW+
	 FjHoJUCKkc6N9ujnccS2SJAE6RrTKqr2S8E8nd0yRvZ4wT3mzwE6B58KErIuBDRaCPLrA
	 GqYEGpsCR7g+Ydv18UU8yeitNPL3Ie96OJ+yrD+PjnJg2XwtkRFeGr5IbX944XYCouQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFVwhu82;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0CD2606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:32:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFVwhu82
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67EAB1F000D9;
	Tue, 29 Dec 2026 09:32:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798536751;
	bh=Bgk2GDCtpvE9Yv8tO7kYE6QzHxR3sOX9OqSprqdw7cQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TFVwhu82POodZMfR6ZX4yCMAirZDf2r7P4wEZbUVegoHJdstmGAxLBQjgyid1zsfP
	 pw87DglCGOFSseEk6RyW3+qfUuRDALFkriwnrNkRJQl46IwrVrwLUEvTGMAQVbSftT
	 nwIBDIIIRnHOWEKbA/ckrPrK+4TQX6nrYHYY3Nl7ooWVuGvy9JhQ+1ncUna4aDyVVY
	 iTNVVPzeFW4zFxe6lUTV3XoPy128Jc73W9zVf8dYAUt6pv/AcuwosFItiIJoe+zd/G
	 HudNc4J/SbCrq3WZdBmW3Vj7hbX3IoqiCVGdoNo5P2FVrG13NXD806kVrdChpTGQ/z
	 qcmvb4Q3IY3Hw==
Message-ID: <sashiko-outbox-291327@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/6] media: i2c: ov13855: Add OmniVision OV13855 sensor
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathesh Velayudan" <123v.mathesh@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261229091725.345469-4-123v.mathesh@gmail.com>
References: <20261229091725.345469-1-123v.mathesh@gmail.com>
 <20261229091725.345469-4-123v.mathesh@gmail.com>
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
Date: Tue, 29 Dec 2026 09:32:31 +0000

Thank you for your contribution! Sashiko AI review found 19 potential
issues to consider:
- [High] media: i2c: ov13855: incompatible set_fmt signature breaks
  compilation
- [High] media: ov13855: PLL1 0x0303 mismatches 0x4837 and link_freq in
  5 modes
- [Medium] media: i2c: ov13855: SET_RUNTIME_PM_OPS and probe power-off
  break !CONFIG_PM
- [Medium] media: i2c: ov13855: ov13855_set_ctrl() mishandles -EINVAL
  from runtime PM
- [Medium] media: i2c: ov13855: ov13855_probe() registers subdev before
  runtime PM
- [Medium] media: i2c: ov13855: ov13855_remove() leaks active clock and
  regulators
- [Medium] media: i2c: ov13855: duplicate supported_modes make 60/120fps
  unreachable
- [Medium] media: i2c: ov13855: ov13855_probe() ignores DT data-lanes
  and link-freqs
- [Medium] media: i2c: ov13855: ov13855_probe() ignores DT
  clock-frequency on OF
- [Medium] media: i2c: ov13855: ov13855_set_pad_format() allows mode
  switch streaming
- [Medium] media: i2c: ov13855: stale exposure range on mode switch with
  same vblank
- [Medium] media: ov13855: ov13855_set_pad_format() allows active S_FMT
  while streaming
- [Medium] media: ov13855: read-only controls use ctrl_ops and set_fmt
  ignores errors
- [Medium] media: ov13855: missing colorspace fields in pad format
  helpers
- [Medium] media: ov13855: transposed 0x301b and 0x301f in
  mode_2112x1568_60fps_regs
- [Low] media: i2c: ov13855: ov13855_set_stream() ignores stop_streaming
  error
- [Low] media: ov13855: ov13855_write_reg() masks i2c_master_send()
  errnos as -EIO
- [Low] media: ov13855: uses deprecated s_stream and open-coded
  state/I2C helpers
- [Low] media: ov13855: duplicated 209-entry init prefix and redundant
  reg writes
--

commit 03f08c78517a5de09bb9558ff6a809285f771b96
Author: Mathesh Velayudan <123v.mathesh@gmail.com>

media: i2c: ov13855: Add OmniVision OV13855 sensor driver

This commit adds a V4L2 subdevice driver for the OmniVision OV13855 image
sensor along with its Kconfig and Makefile entries.

> diff --git a/drivers/media/i2c/ov13855.c b/drivers/media/i2c/ov13855.c
> new file mode 100644
> index 0000000000000..c3e658e57df1d
> --- /dev/null
> +++ b/drivers/media/i2c/ov13855.c

[ ... ]

> +static const struct ov13855_reg mode_4224x3136_regs[] =3D {
> +	{0x0103, 0x01},
> +	{0x0300, 0x06},

[ ... ]

> +	{0x3508, 0x07},
> +	{0x3509, 0x80},
> +	{0x3508, 0x02},
> +	{0x3509, 0x00},

[ ... ]

[Severity: Low]
Can the 209-entry initialization prefix shared across all seven mode tables
be factored into a common init array with per-mode delta tables?

Repeating it six more times adds 1,254 duplicated lines (~5 KB of .rodata),
and within each table 56 of the 57 trailing entries overwrite registers
already written in the prefix (along with the back-to-back writes to
0x3508/0x3509), causing roughly 60 redundant single-byte I2C transfers on
every stream start.

[ ... ]

> +static const struct ov13855_reg mode_2112x1568_60fps_regs[] =3D {

[ ... ]

> +	{0x301b, 0xd0},
> +	{0x301f, 0xf0},

[Severity: Medium]
Are the values for 0x301b and 0x301f transposed here?

Earlier in mode_2112x1568_60fps_regs, in all six other mode tables, and in
drivers/media/i2c/ov13858.c, this pair is written as {0x301b, 0xf0} and
{0x301f, 0xd0}.  Swapping them inverts bit 5 of both system clock/reset
gating registers in 2112x1568 60fps mode.

[ ... ]

> +static const struct ov13855_reg mode_1024x768_90fps_regs[] =3D {
> +	{0x0103, 0x01},
> +	{0x0300, 0x06},
> +	{0x0301, 0x02},
> +	{0x0302, 0x26},
> +	{0x0303, 0x00},

[ ... ]

> +	{0x4837, 0x1d},

[Severity: High]
Does PLL1 divider 0x0303 contradict 0x4837 and V4L2_CID_LINK_FREQ across
all five sub-sampled modes?

Every mode table programs 0x0303 =3D 0x00 (550 MHz DDR), yet the 1024x768
90fps and 120fps modes declare OV13855_LINK_FREQ_INDEX_1 (275 MHz) and set
0x4837 =3D 0x1d, while the three 2112x* modes declare 550 MHz with
0x0303 =3D 0x00 but also set 0x4837 =3D 0x1d instead of 0x0f.  In the sibli=
ng
ov13858 driver, halving the MIPI link rate sets 0x0303 =3D 0x01 alongside
doubling 0x4837; this mismatch breaks CSI-2 receiver settle timing and
frame capture on those five modes.

[ ... ]

> +	{
> +		.width =3D 2112,
> +		.height =3D 1568,
> +		.vts_def =3D OV13855_VTS_30FPS,
> +		.vts_min =3D OV13855_VTS_30FPS,
> +		.link_freq_index =3D OV13855_LINK_FREQ_INDEX_0,
> +		.reg_list =3D {
> +			.num_of_regs =3D ARRAY_SIZE(mode_2112x1568_regs),
> +			.regs =3D mode_2112x1568_regs,
> +		},
> +	},

[ ... ]

> +	{
> +		.width =3D 2112,
> +		.height =3D 1568,
> +		.vts_def =3D OV13855_VTS_60FPS,
> +		.vts_min =3D OV13855_VTS_60FPS,
> +		.link_freq_index =3D OV13855_LINK_FREQ_INDEX_0,
> +		.reg_list =3D {
> +			.num_of_regs =3D ARRAY_SIZE(mode_2112x1568_60fps_regs),
> +			.regs =3D mode_2112x1568_60fps_regs,
> +		},
> +	},
> +	{
> +		.width =3D 1024,
> +		.height =3D 768,
> +		.vts_def =3D OV13855_VTS_HFR_90,
> +		.vts_min =3D OV13855_VTS_HFR_90,
> +		.link_freq_index =3D OV13855_LINK_FREQ_INDEX_1,
> +		.reg_list =3D {
> +			.num_of_regs =3D ARRAY_SIZE(mode_1024x768_90fps_regs),
> +			.regs =3D mode_1024x768_90fps_regs,
> +		},
> +	},
> +	{
> +		.width =3D 1024,
> +		.height =3D 768,
> +		.vts_def =3D OV13855_VTS_HFR_120,
> +		.vts_min =3D OV13855_VTS_HFR_120,
> +		.link_freq_index =3D OV13855_LINK_FREQ_INDEX_1,
> +		.reg_list =3D {
> +			.num_of_regs =3D ARRAY_SIZE(mode_1024x768_120fps_regs),
> +			.regs =3D mode_1024x768_120fps_regs,
> +		},
> +	},

[Severity: Medium]
Are the 2112x1568 60fps and 1024x768 120fps modes unreachable on exact
format selection?

ov13855_set_pad_format() selects modes solely with v4l2_find_nearest_size()
on width and height, which stops at the first exact match, and vts_min
equals vts_def on the shadowing 30fps and 90fps entries so userspace cannot
reach 60fps or 120fps via V4L2_CID_VBLANK either.  ov13855_enum_frame_size()
also reports duplicate sizes, and slightly inexact dimensions silently jump
to the later higher-fps entries.

[ ... ]

> +	if (i2c_master_send(client, buf, len + 2) !=3D len + 2)
> +		return -EIO;

[Severity: Low]
Should ov13855_write_reg() preserve negative error codes returned by
i2c_master_send()?

Returning ret < 0 ? ret : -EIO, matching ov13855_read_reg(), avoids
masking bus errors such as -ETIMEDOUT or -ENXIO as -EIO.

[ ... ]

> +	if (!pm_runtime_get_if_in_use(ov13855->dev))
> +		return 0;

[Severity: Medium]
Does this check treat -EINVAL from pm_runtime_get_if_in_use() as active?

When runtime PM is disabled (or CONFIG_PM=3Dn), pm_runtime_get_if_in_use()
returns -EINVAL without incrementing usage_count.  Negating it falls
through to I2C writes on a powered-off sensor and an unbalanced
pm_runtime_put(), triggering a runtime PM usage count underflow warning;
this should check pm_runtime_get_if_in_use(ov13855->dev) <=3D 0.

[ ... ]

> +static void ov13855_update_pad_format(const struct ov13855_mode *mode,
> +				      struct v4l2_subdev_format *fmt)
> +{
> +	fmt->format.width =3D mode->width;
> +	fmt->format.height =3D mode->height;
> +	fmt->format.code =3D MEDIA_BUS_FMT_SBGGR10_1X10;
> +	fmt->format.field =3D V4L2_FIELD_NONE;
> +}

[Severity: Medium]
Should ov13855_update_pad_format() and ov13855_open() populate colorspace,
ycbcr_enc, quantization, and xfer_func?

VIDIOC_SUBDEV_G_FMT and VIDIOC_SUBDEV_S_FMT only zero the reserved fields
before calling the driver, so leaving these unset echoes arbitrary
userspace values back on active/try formats and leaves try_fmt at 0 on
open, violating the V4L2 subdev format ABI.

[ ... ]

> +static int ov13855_set_pad_format(struct v4l2_subdev *sd,
> +				struct v4l2_subdev_state *sd_state,
> +				struct v4l2_subdev_format *fmt)

[Severity: High]
Does ov13855_set_pad_format() omit the second parameter required by
v4l2_subdev_pad_ops.set_fmt?

In include/media/v4l2-subdev.h, set_fmt takes const struct
v4l2_subdev_client_info *ci as its second argument, so assigning
.set_fmt =3D ov13855_set_pad_format in ov13855_pad_ops fails compilation
with an incompatible pointer type error.

[ ... ]

> +	} else {
> +		ov13855->cur_mode =3D mode;
> +		__v4l2_ctrl_s_ctrl(ov13855->link_freq, mode->link_freq_index);
> +		link_freq =3D link_freq_menu_items[mode->link_freq_index];
> +		pixel_rate =3D ov13855_link_freq_to_pixel_rate(link_freq);
> +		__v4l2_ctrl_s_ctrl_int64(ov13855->pixel_rate, pixel_rate);

[Severity: Medium]
Can active VIDIOC_SUBDEV_S_FMT overwrite ov13855->cur_mode while the sensor
is streaming?

The V4L2 core does not block V4L2_SUBDEV_FORMAT_ACTIVE during streaming, so
changing the mode here desynchronizes cur_mode and controls from the
running hardware mode and pushes new VTS and exposure values to the live
sensor.  Active format changes while streaming should return -EBUSY.

[ ... ]

> +		__v4l2_ctrl_modify_range(
> +			ov13855->vblank, vblank_min,
> +			OV13855_VTS_MAX - ov13855->cur_mode->height, 1,
> +			vblank_def);
> +		__v4l2_ctrl_s_ctrl(ov13855->vblank, vblank_def);

[Severity: Medium]
Does calling __v4l2_ctrl_s_ctrl(ov13855->vblank, vblank_def) without a
streaming check corrupt live frame timing?

Because runtime PM is active during streaming, ov13855_set_ctrl() writes
ov13855->cur_mode->height + ctrl->val directly into OV13855_REG_VTS while
the sensor is still reading out the previous resolution (for example,
programming VTS =3D 1072 during a 3136-line active frame).  Returning -EBUSY
when streaming prevents this.

[Severity: Medium]
Can ov13855->exposure retain a stale maximum after a mode switch when the
previous V4L2_CID_VBLANK value equals the new mode's vblank_def?

ov13855_set_pad_format() relies on V4L2_CID_VBLANK changing value to invoke
ov13855_set_ctrl() and update ov13855->exposure.  If userspace sets vblank
to 304 in 4224x3136 mode (exposure max 3432) and switches to 1024x768
(vblank_def 304), try_or_set_cluster() skips s_ctrl because the value did
not change, leaving exposure max at 3432 instead of 1064 and allowing
out-of-range exposure to be written at stream start.

[ ... ]

> +	} else {
> +		ov13855_stop_streaming(ov13855);
> +		pm_runtime_put(ov13855->dev);
> +	}

[Severity: Low]
Should ov13855_set_stream() propagate the return value of
ov13855_stop_streaming()?

call_s_stream() checks for negative return values on stream disable to log
a warning before clearing ret to 0, so discarding it here silently swallows
I2C errors on stream stop.

[ ... ]

> +static const struct dev_pm_ops ov13855_pm_ops =3D {
> +	SET_RUNTIME_PM_OPS(ov13855_runtime_suspend, ov13855_runtime_resume, NUL=
L)
> +};

[Severity: Medium]
Does this driver break builds and streaming when CONFIG_PM is disabled?

SET_RUNTIME_PM_OPS() expands to empty under !CONFIG_PM, leaving
ov13855_runtime_suspend() and ov13855_runtime_resume() unused (causing
-Wunused-function warnings or -Werror failures), and .pm =3D &ov13855_pm_ops
should use RUNTIME_PM_OPS() / DEFINE_RUNTIME_DEV_PM_OPS() with pm_ptr().
In addition, ov13855_probe() unconditionally calls ov13855_power_off()
after checking the chip ID and relies solely on pm_runtime_resume_and_get()
in ov13855_set_stream(), which is a no-op under !CONFIG_PM, leaving the
sensor permanently powered off.

[ ... ]

> +static const struct v4l2_subdev_video_ops ov13855_video_ops =3D {
> +	.s_stream =3D ov13855_set_stream,
> +};

[Severity: Low]
Can this new driver use the non-deprecated streams API and V4L2_CCI_I2C?

v4l2_subdev_video_ops.s_stream is deprecated in favor of .enable_streams /
.disable_streams with v4l2_subdev_s_stream_helper and active state via
v4l2_subdev_init_finalize().  The driver also open-codes big-endian I2C
register accessors (ov13855_read_reg(), ov13855_write_reg(),
ov13855_write_regs()) that duplicate V4L2_CCI_I2C helpers.

[ ... ]

> +	ov13855->link_freq =3D v4l2_ctrl_new_int_menu(ctrl_hdlr,
> +				&ov13855_ctrl_ops,
> +				V4L2_CID_LINK_FREQ,
> +				OV13855_NUM_OF_LINK_FREQS - 1,
> +				0,
> +				link_freq_menu_items);

[Severity: Medium]
Should V4L2_CID_LINK_FREQ, V4L2_CID_PIXEL_RATE, and V4L2_CID_HBLANK pass
NULL instead of &ov13855_ctrl_ops?

Driver-internal updates in ov13855_set_pad_format() still invoke s_ctrl on
read-only controls, hitting the default branch in ov13855_set_ctrl() and
emitting unratelimited dev_info() logs whenever the sensor is active or
runtime PM is disabled.  Also, ov13855_set_pad_format() discards the return
values of all five __v4l2_ctrl_* calls and always returns 0, hiding control
or I2C write failures.

[ ... ]

> +static int ov13855_probe(struct i2c_client *client)

[Severity: Medium]
Should ov13855_probe() parse the fwnode endpoint to validate data-lanes and
link-frequencies?

Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml allows 1 to 4
data lanes and board-specific link-frequencies, and the V4L2 camera-sensor
contract requires using only firmware-specified link frequencies.  Hardcodi=
ng
4 lanes and exposing both 550 MHz and 275 MHz lets boards with fewer than 4
lanes probe and fail at stream time.

[ ... ]

> +	ov13855->clk =3D devm_v4l2_sensor_clk_get(ov13855->dev, NULL);
> +	if (IS_ERR(ov13855->clk))
> +		return dev_err_probe(ov13855->dev, PTR_ERR(ov13855->clk),
> +				     "failed to get clock\n");
> +
> +	freq =3D clk_get_rate(ov13855->clk);
> +	if (freq !=3D 24000000)
> +		return dev_err_probe(ov13855->dev, -EINVAL,
> +				     "external clock %lu is not supported\n",
> +				     freq);

[Severity: Medium]
Will ov13855_probe() fail with -EINVAL on OF boards following the companion
ovti,ov13855.yaml binding?

devm_v4l2_sensor_clk_get() skips clk_set_rate() on OF platforms when legacy
is false, ignoring the DT clock-frequency property.  On programmable MCLKs
such as MSM8953 GCC_CAMSS_MCLK2_CLK (whose default parent is 19.2 MHz xo),
clk_get_rate() will not return 24 MHz unless the binding uses
assigned-clocks/assigned-clock-rates or the driver sets the clock rate.

[ ... ]

> +	ret =3D v4l2_async_register_subdev_sensor(&ov13855->sd);
> +	if (ret < 0)
> +		goto error_media_entity;
> +
> +	/*
> +	 * The sensor is powered off after the identity check above,
> +	 * so start out in the suspended runtime PM state.
> +	 */
> +	pm_runtime_set_suspended(ov13855->dev);
> +	pm_runtime_enable(ov13855->dev);

[Severity: Medium]
Can an async notifier bind and start streaming before runtime PM is enabled
here?

CPU0                                CPU1
ov13855_probe()
  ov13855_power_off()
  v4l2_async_register_subdev_sensor()
                                    ov13855_set_stream(sd, 1)
                                      pm_runtime_resume_and_get()
                                        rpm_resume()  <-- -EACCES
  pm_runtime_set_suspended()
  pm_runtime_enable()

Because disable_depth is still 1 when the subdev is published, an early
stream start fails with -EACCES and an early control ioctl hits -EINVAL
from pm_runtime_get_if_in_use().  Runtime PM should be set suspended and
enabled before v4l2_async_register_subdev_sensor(), with
pm_runtime_disable() on the registration error path.

[ ... ]

> +	v4l2_async_unregister_subdev(sd);
> +	media_entity_cleanup(&sd->entity);
> +	ov13855_free_controls(ov13855);
> +
> +	pm_runtime_disable(ov13855->dev);
> +}

[Severity: Medium]
Does ov13855_remove() leak active clock and regulator enable counts if the
sensor is not yet suspended?

__pm_runtime_disable() cancels queued asynchronous suspend requests (such
as those from pm_runtime_put() on stream stop) without running
ov13855_runtime_suspend().  If the device is still active when devres frees
the supplies and clock, _regulator_put() hits WARN_ON(regulator->enable_cou=
nt)
and the enable counts leak; after pm_runtime_disable(), check
!pm_runtime_status_suspended(ov13855->dev) and call ov13855_power_off()
followed by pm_runtime_set_suspended().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229091725.3454=
69-1-123v.mathesh@gmail.com?part=3D4
