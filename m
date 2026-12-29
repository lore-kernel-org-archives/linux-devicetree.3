Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798555043;
	b=BgF2AP02XpMONWlgyt/Gudv8kbUY9ms/NkQqZq7LM9w8cgeAECxUw2Bv+f62Ktsbslwn
	 ku3sY0vOlXvY9OuCCVSfoN58CIW3neaZZ0XgeprkRkklo73si9cSFs7LqCgKUTKhTbVsk
	 KWhl6TlroHIIGN29yYuhjOdv4A7T9cCFuEyPUTi+HYBcJng3rOVis3VcEYVc57WY/0xRA
	 ybJYCR04kQqYohezZ7Cd5WBPWiW6kzkrHD+YGYX08ohB0dU+8khaYr4kOYYTEL8saKZzT
	 9ufmuidKjo31oyCn5Cyga1zLQCcMlGE9q7lTJ+ZNT0ahjSdNnar4UK8t5yye3Yx3aqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555043;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nGD7kRqeyYpBKUXsrWE81ALWAXwHjAarnBrpee0G9hg=;
	b=C0eQKyD+DYKTGYFMEWTI2AN9SBwGVzuBz+M+uG9FUhy7aazPHmVojC3+0Tcgv6w1SNil
	 GNIloOIJjXqXkqZjMux7HJvhCxJUsn2QmGYbpyr9IhjvM930fraNGtgmVp2zuaJDvpxee
	 12whtlLM6/FSWrB7lht36s7ru7ClEZzFsgjg5vAEIoLLMmNGZb6saNtI56U+mK+VWzN/N
	 5j+1Mr1OY7FIfUKGBTA2qMWXLO1ygBfpJzP6M8NG1yDCiQyYdPQGDRQvzZg/qm66OH8py
	 9+yQROt1ryzRflfRJwEvx6CxPpS/BSV2JXZ3d9YhjjQzqFt4sJRM+ZTLqzfA1sT9IVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AmQPRx/4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72703606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 14:37:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AmQPRx/4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7A811F000D9;
	Tue, 29 Dec 2026 14:37:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798555043;
	bh=nGD7kRqeyYpBKUXsrWE81ALWAXwHjAarnBrpee0G9hg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AmQPRx/4VImTe7Vvm3bqCttNBjOZpEOjLsPjDIYNj3aGsGWnRi57a15fo5kZu1dMI
	 iv5PaHFPDxpsp9ghCpJTnpkQ/5oLxW3FAGDPoEL9fTPvg1k6juZ1jz1SVDnZ3PB8AC
	 EfruUrC7iZMySme49Ea1jpXb2aa57wqFZgpRlT4a32TYT3oj4x4OavDaxzBiB8gkTf
	 k9aQuc/fMTXIlcEukecQJ1hUVmABsu0tTDUlvPJdHam6g1qCILuM0SIodVAVDgPSmY
	 Dy6YEQu3UiNh5gh3cukqmXSWeyHHvbjpsZV4jXuvHzNp2q5nOl0D374eIlMXy9Q+ls
	 xnAAQ8kejJH2A==
Message-ID: <sashiko-outbox-291659@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] media: i2c: ov13855: Add OmniVision OV13855 and
 OV13358 sensor driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathesh Velayudan" <123v.mathesh@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261229142530.553993-4-123v.mathesh@gmail.com>
References: <20261229091725.345469-1-123v.mathesh@gmail.com>
 <20261229142530.553993-1-123v.mathesh@gmail.com>
 <20261229142530.553993-4-123v.mathesh@gmail.com>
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
Date: Tue, 29 Dec 2026 14:37:22 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] media: ov13855: hardcoded HFLIP/VFLIP in 0x3820 without flip
  controls
- [Medium] media: ov13855: exposure->val passed as default to
  __v4l2_ctrl_modify_range()
- [Medium] media: ov13855: ov13855_disable_streams() desyncs stream
  state on I2C error
- [Medium] media: ov13855: ov13855_set_ctrl() skips all register writes
  under !CONFIG_PM
- [Low] media: ov13855: broken read-modify-write in
  ov13855_enable_test_pattern()
--

commit e45dba45bb9b0bfe4ad1e9b0f1daf8bd3b929592
Author: Mathesh Velayudan <123v.mathesh@gmail.com>

media: i2c: ov13855: Add OmniVision OV13855 and OV13358 sensor driver

This commit adds a V4L2 subdevice driver for the OmniVision OV13855
(color Bayer) and OV13358 (monochrome) 13-megapixel CMOS image sensors,
using V4L2 CCI helpers, active subdev state, and the
enable_streams/disable_streams API.

> diff --git a/drivers/media/i2c/ov13855.c b/drivers/media/i2c/ov13855.c
> new file mode 100644
> index 0000000000000..d1c9f79cd2e33
> --- /dev/null
> +++ b/drivers/media/i2c/ov13855.c
> @@ -0,0 +1,1049 @@

[ ... ]

> +static const struct cci_reg_sequence ov13855_common_regs[] =3D {

[ ... ]

> +	{ CCI_REG8(0x3820), 0xb0 },

[Severity: Medium]
Does writing 0xb0 to register 0x3820 unconditionally enable both vertical
and horizontal flips without exposing V4L2_CID_HFLIP or V4L2_CID_VFLIP?

On this 0xd855 sensor family (see OV13858_REG_FORMAT1 in
drivers/media/i2c/ov13858.c), BIT(4) is active-high VFLIP and BIT(3) is
active-low HFLIP_N, so unflipped readout uses 0xa8.

Hardcoding a 180-degree flip violates the camera sensor UAPI contract
(Documentation/userspace-api/media/drivers/camera-sensor.rst).  Standard
0-degree boards capture upside-down images, and boards with rotation =3D
<180> in DT get rotated twice in userspace stacks such as libcamera.

Should 0x3820 default to unflipped 0xa8, or should the driver register
V4L2_CID_HFLIP and V4L2_CID_VFLIP controls defaulting to 0?

[ ... ]

> +static int ov13855_enable_test_pattern(struct ov13855 *ov13855, u32 patt=
ern)
> +{
> +	u64 val;
> +	int ret;
> +
> +	ret =3D cci_read(ov13855->regmap, OV13855_REG_TEST_PATTERN, &val, NULL);
> +	if (ret)
> +		return ret;
> +
> +	if (pattern)
> +		val =3D ((pattern - 1) & ~OV13855_TEST_PATTERN_MASK) |
> +		      OV13855_TEST_PATTERN_ENABLE;
> +	else
> +		val &=3D ~OV13855_TEST_PATTERN_ENABLE;
> +
> +	return cci_write(ov13855->regmap, OV13855_REG_TEST_PATTERN, val, NULL);
> +}

[Severity: Low]
In the non-zero pattern branch, does assigning val directly discard the
value just read by cci_read() and clear bits [6:2] of
OV13855_REG_TEST_PATTERN?

Preserving (val & OV13855_TEST_PATTERN_MASK) before ORing in the pattern
and enable bits (or using cci_update_bits()) would avoid clobbering those
bits.

> +static int ov13855_set_ctrl(struct v4l2_ctrl *ctrl)
> +{
> +	struct ov13855 *ov13855 =3D container_of(ctrl->handler, struct ov13855,
> +					       ctrl_handler);
> +	s64 max;
> +	int ret =3D 0;
> +
> +	if (ctrl->id =3D=3D V4L2_CID_VBLANK) {
> +		max =3D ov13855->cur_mode->height + ctrl->val - 8;
> +		ret =3D __v4l2_ctrl_modify_range(ov13855->exposure,
> +					       ov13855->exposure->minimum,
> +					       max, ov13855->exposure->step,
> +					       min_t(s64,
> +						     ov13855->exposure->val,
> +						     max));
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Can passing ov13855->exposure->val as the def argument to
__v4l2_ctrl_modify_range() corrupt V4L2_CID_EXPOSURE's default_value?

__v4l2_ctrl_modify_range() writes def directly into ctrl->default_value
(visible via VIDIOC_QUERYCTRL and V4L2_CTRL_WHICH_DEF_VAL), while the
current value is already preserved and clamped by the V4L2 core.

Moreover, exposure->val is the p_new staging field that
VIDIOC_TRY_EXT_CTRLS writes without committing, so a merely tried exposure
value becomes the persistent default on the next V4L2_CID_VBLANK update.

ov13855_set_pad_format() repeats the same __v4l2_ctrl_modify_range() call
right after __v4l2_ctrl_s_ctrl(ov13855->vblank, vblank_def) has already
invoked ov13855_set_ctrl().  Passing min_t(s64, OV13855_EXPOSURE_DEFAULT,
max) as def keeps the default stable.

> +	if (pm_runtime_get_if_in_use(ov13855->dev) <=3D 0)
> +		return 0;

[Severity: Medium]
Does checking <=3D 0 here skip all control register writes when CONFIG_PM is
disabled?

Under !CONFIG_PM, pm_runtime_get_if_in_use() returns -EINVAL, so
ov13855_set_ctrl() returns 0 early without programming any sensor
registers during __v4l2_ctrl_handler_setup() in ov13855_enable_streams()
or on live userspace control updates.

Checking pm_runtime_get_if_in_use(ov13855->dev) =3D=3D 0 instead (matching
Documentation/driver-api/media/camera-sensor.rst) lets register writes
proceed when runtime PM is disabled.

[ ... ]

> +static int ov13855_disable_streams(struct v4l2_subdev *sd,
> +				   struct v4l2_subdev_state *state, u32 pad,
> +				   u64 streams_mask)
> +{
> +	struct ov13855 *ov13855 =3D to_ov13855(sd);
> +	int ret;
> +
> +	ret =3D cci_write(ov13855->regmap, OV13855_REG_MODE_SELECT,
> +			OV13855_MODE_STANDBY, NULL);
> +	pm_runtime_put(ov13855->dev);
> +
> +	return ret;
> +}

[Severity: Medium]
Can returning a non-zero error from cci_write() after pm_runtime_put()
leave V4L2 streaming state out of sync with the hardware?

On an I2C failure during standby, pm_runtime_put() still powers off the
sensor and drops the runtime PM reference, while
v4l2_subdev_disable_streams() skips clearing sd->enabled_pads on a
non-zero return.

That leaves v4l2_subdev_is_streaming(sd) stuck true while the sensor is
powered down, so later active set_fmt calls fail with -EBUSY,
enable_streams fails with -EALREADY, and retrying disable_streams drops
the runtime PM reference a second time.

Since pm_runtime_put() powers down the sensor regardless and cci_write()
already logs I2C errors, should this return 0?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229142530.5539=
93-1-123v.mathesh@gmail.com?part=3D4
