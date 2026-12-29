Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536997;
	b=P/uWPREnRvv8DhrSqlgU574njHBI9MrDaj1GxTHXEO+d9QofRll8Oq9ordWtaJNEPQT/
	 4l9CMJmd8zEzbRg2rbXm/p5fIEep3Lfk1GJYIQ7DNIlvm8h1CbCll/fRbafhXooCNwjHO
	 LUuPws1DMMGw3igwfs2rwtIHbgJ1yRGbmAsav7LuzKmrbU6TspYCHNQyEMfSe1xhQEQBb
	 3PnTiQYJtOAnVXeGN8spGay+LXgF8piAuILRSJGIMvEAfjhAMpqOwffk+fanKayopPoss
	 nudd5hdlqEgMHqWpW96fMKdilRSk1pAZ7P+DPiEmx8cnxKct+NCwRLTX2GwGr1yV9qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536997;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c9eCWl7X9z5SPNm9dRgjSxEpX+1UMmneTZIU09Jn/hY=;
	b=PoH5HeVnuJ3jSS2ON/QfABPgOJde33Uf0mkBv63xFKqZQbI3NEjiH1+vtYlMKCY1BxZ+
	 SV844cBzkFKE3253xPVBdtZBccyNp0gtyPf0D9YUfw7QWFmjh6lW4Kl0jJlB3KXasbQKK
	 kvo2Xk+eYDmkmrLkSmlew/umhgMYMnng10SCFglsr2cO8iSLnqxwZp+2UfIzEudTvAXhy
	 EcC1ZHzFi2UrdC5NKAmgusPOAtuyCYIegDKHLNAmCTlST8lrLH15I0N2/lGUKmbp78aW1
	 HYte+uEWE4XaRBv9pRzFJ03j/jR7gKfMn+f3t65u2AhzPuO34RIujGRGVEY8DvSW5cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l75aZdyb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54856606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:36:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l75aZdyb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0E7B1F000D9;
	Tue, 29 Dec 2026 09:36:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798536996;
	bh=c9eCWl7X9z5SPNm9dRgjSxEpX+1UMmneTZIU09Jn/hY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l75aZdyblwhWPAyitBUTXFQnhFv5kUIUzPslJ/W6OtGNUehd9YobUAToqFrL6WHa7
	 UEgd1xKgSJdBG1xDJ3PAIGkyZtfC4brzbm38UJ1YcydNIZ1fcnx1AIXICoywG2Ow14
	 moj3bhYcrfIE0Tzfz08TbL5lYY2pURE3GvBclhrHJ2y8dl2gg84BBi2e5wOCG7+gaw
	 HpxPjpg8c0GoH4uBdRA9xyQvRS8uTuklGsrlWA/3kF2rS79zCIUwiAZvH77dawu8Rb
	 7rP1v9jzorclP/Ny/1Zm1zTxhM/9VhxVsNPbwdSHcNnnHnQhXTvLmQzLAwBQ6FTc76
	 0NH1lY6nTqtVw==
Message-ID: <sashiko-outbox-291329@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/6] media: i2c: ov13358: Add OmniVision OV13358 sensor
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathesh Velayudan" <123v.mathesh@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261229091725.345469-6-123v.mathesh@gmail.com>
References: <20261229091725.345469-1-123v.mathesh@gmail.com>
 <20261229091725.345469-6-123v.mathesh@gmail.com>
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
Date: Tue, 29 Dec 2026 09:36:36 +0000

Thank you for your contribution! Sashiko AI review found 14 potential
issues to consider:
- [High] media: ov13358: ov13358_set_pad_format() omits ci parameter of
  set_fmt
- [Medium] media: ov13358: ov13358_set_ctrl() treats -EINVAL from RPM
  get as active
- [Medium] media: ov13358: ov13358_probe() registers subdev before
  pm_runtime_enable()
- [Medium] media: ov13358: ov13358_remove() leaks clock and regulators
  if active
- [Medium] media: ov13358: unused PM callbacks and missing pm_ptr()
  under CONFIG_PM=3Dn
- [Medium] media: ov13358: sensor remains powered off during streaming
  if CONFIG_PM=3Dn
- [Medium] media: ov13358: ov13358_set_pad_format() allows format change
  while streaming
- [Medium] media: ov13358: stale exposure range on mode switch with
  unchanged vblank
- [Medium] media: ov13358: duplicate mode sizes shadow 60 fps and 120
  fps modes
- [Medium] media: ov13358: inconsistent PLL1 divider, 0x4837, and
  link_freq_index
- [Medium] media: ov13358: ov13358_probe() ignores DT clock-frequency
  before rate check
- [Medium] media: ov13358: ov13358_probe() omits fwnode endpoint
  validation
- [Low] media: ov13358: uses deprecated s_stream instead of
  enable_streams API
- [Low] media: ov13358: duplicates ov13855.c and repeats 215-reg init 7
  times
--

commit 0ebe84fad2090a90244579751bc6a95686e0ef2c
Author: Mathesh Velayudan <123v.mathesh@gmail.com>

media: i2c: ov13358: Add OmniVision OV13358 sensor driver

This commit adds a V4L2 subdevice driver for the OmniVision OV13358
monochrome camera sensor with Kconfig and Makefile entries.

> diff --git a/drivers/media/i2c/ov13358.c b/drivers/media/i2c/ov13358.c
> new file mode 100644
> index 0000000000000..ac5ecc0c04f6b
> --- /dev/null
> +++ b/drivers/media/i2c/ov13358.c
> @@ -0,0 +1,3030 @@

[ ... ]

> +#define OV13358_REG_CHIP_ID		0x300b
> +#define OV13358_CHIP_ID			0xd855
> +#define OV13358_REG_VALUE_CHIP_ID	2

[ ... ]

> +static const struct ov13358_reg mode_4160x3120_regs[] =3D {
> +	{0x0103, 0x01},
> +	{0x0300, 0x06},

[ ... ]

[Severity: Low]
Can ovti,ov13358 be supported via of_device_id match data in a single
shared driver with ov13855 instead of duplicating ov13855.c?  Both drivers
probe the same 0xd855 chip ID at 0x300b, use the same link frequencies and
pixels_per_line values, and duplicate roughly 900 lines of I2C, power,
control, and subdev code from commit "media: i2c: ov13855: Add OmniVision
OV13855 sensor driver", differing only in symbol prefix and media bus
format (MEDIA_BUS_FMT_Y10_1X10 vs MEDIA_BUS_FMT_SBGGR10_1X10).

Within ov13358.c itself, all seven mode register tables repeat the same
~215-register initialization prefix verbatim instead of factoring out a
shared init array followed by per-mode delta tables.

[ ... ]

> +static const struct ov13358_reg mode_1024x768_90fps_regs[] =3D {
> +	{0x0103, 0x01},
> +	{0x0300, 0x06},
> +	{0x0301, 0x02},
> +	{0x0302, 0x26},
> +	{0x0303, 0x00},

[ ... ]

> +	{0x4837, 0x1e},

[ ... ]

[Severity: Medium]
Does leaving PLL1 divider 0x0303 at 0x00 in the 1024x768 modes mismatch
their declared 275 MHz link frequency and 0x4837 MIPI PCLK period?

All seven mode tables program identical PLL1 settings (0x0303 =3D 0x00), so
the sensor always runs the MIPI link at 550 MHz, unlike ov13858.c which
sets 0x0303 to 0x01 for half-rate link frequencies.  Yet the two 1024x768
modes report OV13358_LINK_FREQ_INDEX_1 (275 MHz) to the CSI-2 host and
write 0x4837 =3D 0x1e (double the 0x0f period used at 550 MHz), causing
D-PHY settle-time misconfiguration or link failure.

The three 2112x* modes also write 0x4837 =3D 0x1e while running at 550 MHz
with 0x0303 =3D 0x00 and OV13358_LINK_FREQ_INDEX_0.

[ ... ]

> +	{
> +		.width =3D 2112,
> +		.height =3D 1568,
> +		.vts_def =3D OV13358_VTS_30FPS,
> +		.vts_min =3D OV13358_VTS_30FPS,
> +		.link_freq_index =3D OV13358_LINK_FREQ_INDEX_0,
> +		.reg_list =3D {
> +			.num_of_regs =3D ARRAY_SIZE(mode_2112x1568_regs),
> +			.regs =3D mode_2112x1568_regs,
> +		},
> +	},
> +	{
> +		.width =3D 2112,
> +		.height =3D 1188,
> +		.vts_def =3D OV13358_VTS_30FPS,
> +		.vts_min =3D OV13358_VTS_30FPS,
> +		.link_freq_index =3D OV13358_LINK_FREQ_INDEX_0,
> +		.reg_list =3D {
> +			.num_of_regs =3D ARRAY_SIZE(mode_2112x1188_regs),
> +			.regs =3D mode_2112x1188_regs,
> +		},
> +	},
> +	{
> +		.width =3D 2112,
> +		.height =3D 1568,
> +		.vts_def =3D OV13358_VTS_60FPS,
> +		.vts_min =3D OV13358_VTS_60FPS,
> +		.link_freq_index =3D OV13358_LINK_FREQ_INDEX_0,
> +		.reg_list =3D {
> +			.num_of_regs =3D ARRAY_SIZE(mode_2112x1568_60fps_regs),
> +			.regs =3D mode_2112x1568_60fps_regs,
> +		},
> +	},
> +	{
> +		.width =3D 1024,
> +		.height =3D 768,
> +		.vts_def =3D OV13358_VTS_HFR_90,
> +		.vts_min =3D OV13358_VTS_HFR_90,
> +		.link_freq_index =3D OV13358_LINK_FREQ_INDEX_1,
> +		.reg_list =3D {
> +			.num_of_regs =3D ARRAY_SIZE(mode_1024x768_90fps_regs),
> +			.regs =3D mode_1024x768_90fps_regs,
> +		},
> +	},
> +	{
> +		.width =3D 1024,
> +		.height =3D 768,
> +		.vts_def =3D OV13358_VTS_HFR_120,
> +		.vts_min =3D OV13358_VTS_HFR_120,
> +		.link_freq_index =3D OV13358_LINK_FREQ_INDEX_1,
> +		.reg_list =3D {
> +			.num_of_regs =3D ARRAY_SIZE(mode_1024x768_120fps_regs),
> +			.regs =3D mode_1024x768_120fps_regs,
> +		},
> +	},

[Severity: Medium]
Do the duplicate 2112x1568 and 1024x768 entries in supported_modes[] make
the 60 fps and 120 fps modes unreachable on exact size requests?

ov13358_set_pad_format() selects a mode using only v4l2_find_nearest_size()
by width and height, with no frame-interval ops.  Because
__v4l2_find_nearest_size_conditional() breaks on the first exact match,
requesting 2112x1568 or 1024x768 always picks the 30 fps or 90 fps entry,
whereas an off-by-one request such as 2113x1568 overwrites best on the
non-zero tie and jumps to the 60 fps entry.  ov13358_enum_frame_size()
also advertises duplicate sizes.  Frame rate for a resolution should be
controlled via V4L2_CID_VBLANK using the minimum VTS as vts_min.

[ ... ]

> +	/*
> +	 * Applying V4L2 control value only happens
> +	 * when power is up for streaming
> +	 */
> +	if (!pm_runtime_get_if_in_use(ov13358->dev))
> +		return 0;

[ ... ]

> +	pm_runtime_put(ov13358->dev);

[Severity: Medium]
Can ov13358_set_ctrl() access a powered-off sensor and underflow runtime
PM usage_count when pm_runtime_get_if_in_use() returns -EINVAL?

When runtime PM is disabled (dev->power.disable_depth > 0, or
unconditionally when CONFIG_PM is disabled), pm_runtime_get_if_in_use()
returns -EINVAL without incrementing usage_count.  Because !(-EINVAL) is
false, execution falls through to issue I2C transfers against a powered-off
sensor and then calls an unbalanced pm_runtime_put().  Checking
pm_runtime_get_if_in_use(ov13358->dev) <=3D 0 avoids this.

[ ... ]

> +static int ov13358_set_pad_format(struct v4l2_subdev *sd,
> +				struct v4l2_subdev_state *sd_state,
> +				struct v4l2_subdev_format *fmt)

[Severity: High]
Does ov13358_set_pad_format() omit the const struct
v4l2_subdev_client_info *ci second parameter required by
v4l2_subdev_pad_ops.set_fmt?

Assigning it to .set_fmt in ov13358_pad_ops fails compilation under
-Werror=3Dincompatible-pointer-types because v4l2_subdev_pad_ops.set_fmt
takes four arguments (sd, ci, state, format).

[ ... ]

> +	if (fmt->which =3D=3D V4L2_SUBDEV_FORMAT_TRY) {
> +		framefmt =3D v4l2_subdev_state_get_format(sd_state, fmt->pad);
> +		*framefmt =3D fmt->format;
> +	} else {
> +		ov13358->cur_mode =3D mode;
> +		__v4l2_ctrl_s_ctrl(ov13358->link_freq, mode->link_freq_index);
> +		link_freq =3D link_freq_menu_items[mode->link_freq_index];
> +		pixel_rate =3D ov13358_link_freq_to_pixel_rate(link_freq);
> +		__v4l2_ctrl_s_ctrl_int64(ov13358->pixel_rate, pixel_rate);
> +
> +		/* Update limits and set FPS to default */
> +		vblank_def =3D ov13358->cur_mode->vts_def -
> +			     ov13358->cur_mode->height;
> +		vblank_min =3D ov13358->cur_mode->vts_min -
> +			     ov13358->cur_mode->height;
> +		__v4l2_ctrl_modify_range(
> +			ov13358->vblank, vblank_min,
> +			OV13358_VTS_MAX - ov13358->cur_mode->height, 1,
> +			vblank_def);
> +		__v4l2_ctrl_s_ctrl(ov13358->vblank, vblank_def);

[Severity: Medium]
Should ov13358_set_pad_format() return -EBUSY when an active format change
is requested while streaming?

The V4L2 subdev core does not block VIDIOC_SUBDEV_S_FMT on an active
stream.  Calling it while streaming overwrites ov13358->cur_mode and
writes the new mode's VTS and exposure registers into the live sensor
while it continues streaming the old resolution and PLL configuration.

[Severity: Medium]
Can switching modes leave ov13358->exposure with a stale maximum range
when V4L2_CID_VBLANK already equals the new mode's vblank_def?

ov13358_set_pad_format() relies solely on ov13358_set_ctrl() for
V4L2_CID_VBLANK to update ov13358->exposure.  If userspace sets vblank to
304 in 4160x3120 mode and then switches to 1024x768 (where vblank_def is
also 304), both __v4l2_ctrl_modify_range() and __v4l2_ctrl_s_ctrl() see
no value change and skip s_ctrl.  ov13358->exposure keeps the old maximum
(3416 instead of 1064), allowing an exposure larger than VTS - 8 to be
programmed on stream start.  ov13358_set_pad_format() should update
ov13358->exposure directly via __v4l2_ctrl_modify_range().

[ ... ]

> +static const struct dev_pm_ops ov13358_pm_ops =3D {
> +	SET_RUNTIME_PM_OPS(ov13358_runtime_suspend, ov13358_runtime_resume, NUL=
L)
> +};

[Severity: Medium]
Does SET_RUNTIME_PM_OPS() cause -Wunused-function build failures for
ov13358_runtime_suspend() and ov13358_runtime_resume() when CONFIG_PM is
disabled?

VIDEO_OV13358 does not depend on PM, and SET_RUNTIME_PM_OPS() expands to
nothing under CONFIG_PM=3Dn.  Using RUNTIME_PM_OPS() (or
DEFINE_RUNTIME_DEV_PM_OPS()) together with .pm =3D pm_ptr(&ov13358_pm_ops)
in ov13358_i2c_driver avoids the unused-function error and lets the PM
ops be dropped when PM is disabled.

> +static const struct v4l2_subdev_video_ops ov13358_video_ops =3D {
> +	.s_stream =3D ov13358_set_stream,
> +};

[Severity: Low]
Can this new driver implement v4l2_subdev_pad_ops.enable_streams and
disable_streams with v4l2_subdev_s_stream_helper for .s_stream instead of
the deprecated .s_stream callback?  Using active subdev state
(v4l2_subdev_init_finalize() and v4l2_subdev_cleanup()) and
internal_ops.init_state instead of internal_ops.open would also match
current V4L2 subdev conventions.

[ ... ]

> +static int ov13358_probe(struct i2c_client *client)

[Severity: Medium]
Should ov13358_probe() parse and validate the fwnode graph endpoint for
bus type, data-lanes, and link-frequencies?

ov13358_link_freq_to_pixel_rate() and the mode register tables hardcode
4 MIPI CSI-2 data lanes and unconditionally expose both 550 MHz and
275 MHz, even though Documentation/devicetree/bindings/media/i2c/ovti,ov133=
58.yaml
allows 1 to 4 data-lanes and board-specified link-frequencies.  On a board
wired with fewer lanes or restricted frequencies, the driver silently
configures an unsupported bus setup instead of rejecting it.

> +{
> +	struct ov13358 *ov13358;
> +	unsigned long freq;
> +	int ret;
> +
> +	ov13358 =3D devm_kzalloc(&client->dev, sizeof(*ov13358), GFP_KERNEL);
> +	if (!ov13358)
> +		return -ENOMEM;
> +
> +	ov13358->dev =3D &client->dev;
> +
> +	ov13358->clk =3D devm_v4l2_sensor_clk_get(ov13358->dev, NULL);
> +	if (IS_ERR(ov13358->clk))
> +		return dev_err_probe(ov13358->dev, PTR_ERR(ov13358->clk),
> +				     "failed to get clock\n");
> +
> +	freq =3D clk_get_rate(ov13358->clk);
> +	if (freq !=3D 24000000)
> +		return dev_err_probe(ov13358->dev, -EINVAL,
> +				     "external clock %lu is not supported\n",
> +				     freq);

[Severity: Medium]
Will ov13358_probe() fail with -EINVAL on Device Tree boards following
the ovti,ov13358.yaml binding when the programmable MCLK is not already
at 24 MHz?

devm_v4l2_sensor_clk_get() skips clk_set_rate() on OF platforms (legacy
is false in __devm_v4l2_sensor_clk_get()), ignoring clock-frequency.
However, the companion DT binding specifies clock-frequency =3D <24000000>
without assigned-clock-rates for the programmable MSM8953 MCLK0 clock, so
either the driver needs to set the clock rate or the binding should use
assigned-clock-rates.

[ ... ]

> +	/* Check module identity (needs a short power-up) */
> +	ret =3D ov13358_power_on(ov13358);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D ov13358_identify_module(ov13358);
> +
> +	ov13358_power_off(ov13358);

[Severity: Medium]
Does powering the sensor off here leave it permanently powered off during
streaming when CONFIG_PM is disabled?

ov13358_set_stream() relies solely on pm_runtime_resume_and_get() to
power the sensor back on, which is a no-op stub returning 0 under
CONFIG_PM=3Dn without calling ov13358_power_on().  Every streaming attempt
then writes mode registers to a powered-off sensor and fails.  Keeping the
sensor powered on through probe and calling pm_runtime_set_active(),
pm_runtime_enable(), and pm_runtime_idle() avoids this.

[ ... ]

> +	ret =3D v4l2_async_register_subdev_sensor(&ov13358->sd);
> +	if (ret < 0)
> +		goto error_media_entity;
> +
> +	/*
> +	 * The sensor is powered off after the identity check above,
> +	 * so start out in the suspended runtime PM state.
> +	 */
> +	pm_runtime_set_suspended(ov13358->dev);
> +	pm_runtime_enable(ov13358->dev);

[Severity: Medium]
Can registering the subdev before pm_runtime_enable() cause concurrent
stream-on or control writes to fail while runtime PM is still disabled?

CPU0                              CPU1
ov13358_probe()
  ov13358_power_off()
  v4l2_async_register_subdev_sensor()
                                  ov13358_set_stream(sd, 1)
                                    pm_runtime_resume_and_get()
                                      rpm_resume()  <-- returns -EACCES
  pm_runtime_set_suspended()
  pm_runtime_enable()

Because the subdev is published while disable_depth > 0 and runtime_status
is RPM_SUSPENDED, a host async notifier that binds synchronously can start
streaming and fail with -EACCES (or call ov13358_set_ctrl() and receive
-EINVAL).  Enabling runtime PM before v4l2_async_register_subdev_sensor(),
with pm_runtime_disable() on the error path, closes this window.

[ ... ]

> +static void ov13358_remove(struct i2c_client *client)
> +{
> +	struct v4l2_subdev *sd =3D i2c_get_clientdata(client);
> +	struct ov13358 *ov13358 =3D to_ov13358(sd);
> +
> +	v4l2_async_unregister_subdev(sd);
> +	media_entity_cleanup(&sd->entity);
> +	ov13358_free_controls(ov13358);
> +
> +	pm_runtime_disable(ov13358->dev);
> +}

[Severity: Medium]
Does ov13358_remove() leak regulator and clock enable counts if the sensor
is still active when unbound?

ov13358_set_stream(sd, 0) uses asynchronous pm_runtime_put(), and
pm_runtime_disable() cancels any pending async suspend work without
running ov13358_runtime_suspend() (and also leaves the sensor active if
power/control is set to on).  Devres then releases the still-enabled
regulators and xvclk, triggering WARN_ON(regulator->enable_count) in
_regulator_put().  Checking !pm_runtime_status_suspended(ov13358->dev) to
call ov13358_power_off(ov13358) and pm_runtime_set_suspended(ov13358->dev)
after pm_runtime_disable() avoids the leak.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229091725.3454=
69-1-123v.mathesh@gmail.com?part=3D6
