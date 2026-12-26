Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798282309;
	b=aevDIx9OXfycsRW2PHJvo4lqv39Af0i6KNCCpWeIYWaFxJM4bf2xXqwxUx1uj2dK5gcu
	 N/ipKX1EKiwJROW4Hh/zo0JcdCwEIAr6lmts5iLuDEQMJ5WrAy/ksjFftFnb+g/9aF4fU
	 OIfWLxiVePEUZv5A0fEpZk/3wO8vKuxx3U0uNkXrMrWxfToJZkPsSRrCox939jWr/Fuf1
	 qMJ54UMZJUEMGWnN/eCn0tQthDiqiaq2gV6ljfb5uTPLA+WW2FAfiaVnUzv7kypgQR8AN
	 LgE5lJB7wTWphMQZlyGzjCT7k9UdqZ8Ll8rfW6wuvc7nLj5Bk6IjN3K84HQqfBC20eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798282309;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jh7YDy6xlwNjGkXFdJTEUdfRIBXy++8MxL27b0sCMD0=;
	b=mn24+tN0Y6yxwRqXMl6srVQXa42RVVmAutBzq+vFBzO+7R3yqJQxCNmcCg1HmRYh7Tbx
	 UlpB3m/q5+bQuHts/RXVN8c6rzYpfam0F0uobOfYp/dPw3YVyFHtFrZxK6vNa2iZ/jR2T
	 JhKW5lAhFVxD9HahfAnSr5ToYU7IAPYgDwLYBwY+hKZXtkFLZ3SXB7X8Guigx63Hugjbx
	 3VpmWfX+H3fQgSkJ4VwJuO9QN0044GTqZRcBvivajecw1geSwUNeG62EhIYBVVb/DEFhV
	 Yf/rElrL94PzGxwQ9rsmJ1AHb7+EdpaNPqdw/os2sMXKX5pY1eCHegLSRqBDtTiv+gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O/zif6mt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF21606A31A
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 10:51:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O/zif6mt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BED641F000D9;
	Sat, 26 Dec 2026 10:51:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798282309;
	bh=jh7YDy6xlwNjGkXFdJTEUdfRIBXy++8MxL27b0sCMD0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O/zif6mt8U1zkpWZ11bnFPm1G8UpAZn93XEE1QheEjOuNZpnUldoaFlBplPgBYhUU
	 Lty0Pdk5qflW6HliQl+XchxFmZFsoh0lJX0xhoca9NH+6c3mucXNQR3iIRbLf2kar3
	 MflWfL0EAkKT6VdWgMqMJhe+sqcOklaWX5etZGDjuducsXALt42VxAnlZTo3UlsEW0
	 KLR2uDT8LyyQzXUv1bOxye7s69G5BMCn2+EJnaXeXZhazIeWya6PGRUzH0wusdAJJj
	 xFwPn1FgeHQM1G3WsSSo0JaPLmXQihfLM7pQ3UaUI2cQboz9gYjbB4ZiFWzusDHtON
	 W77LBQ2PZBH8A==
Message-ID: <sashiko-outbox-288827@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] media: i2c: Add SK Hynix Hi-1337 image sensor
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nizat Mikayilli" <nacht@dxdmail.cc>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261226-hi1337-v1-2-0304832682ab@dxdmail.cc>
References: <20261226-hi1337-v1-0-0304832682ab@dxdmail.cc>
 <20261226-hi1337-v1-2-0304832682ab@dxdmail.cc>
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
Date: Sat, 26 Dec 2026 10:51:48 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] media: i2c: hi1337: NULL dereference of supplies in
  hi1337_power_on()
- [Medium] media: i2c: hi1337: unbalanced PM put in hi1337_set_ctrl() on
  -EINVAL
- [Medium] media: i2c: hi1337: double power-off on err_disable_rpm in
  hi1337_probe()
--

commit a2ad59b000e10df1a136d808d9e4181b0e3706c0
Author: Nizat Mikayilli <nacht@dxdmail.cc>

media: i2c: Add SK Hynix Hi-1337 image sensor driver

This commit adds a V4L2 I2C sensor driver for the SK Hynix Hi-1337 camera
sensor supporting a single 4000x3000 RAW10 mode over four CSI-2 data lanes.

> diff --git a/drivers/media/i2c/hi1337.c b/drivers/media/i2c/hi1337.c
> new file mode 100644
> index 0000000000000..f039764de5c0d
> --- /dev/null
> +++ b/drivers/media/i2c/hi1337.c

[ ... ]

> +static int hi1337_set_ctrl(struct v4l2_ctrl *ctrl)
> +{

[ ... ]

> +	if (!pm_runtime_get_if_active(dev))
> +		return 0;
> +
> +	switch (ctrl->id) {
> +	case V4L2_CID_VBLANK:
> +		cci_write(hi1337->regmap, HI1337_REG_FLL,
> +			  HI1337_HEIGHT + ctrl->val, &ret);
> +		break;
> +	case V4L2_CID_EXPOSURE:
> +		cci_write(hi1337->regmap, HI1337_REG_EXPOSURE, ctrl->val, &ret);
> +		break;
> +	case V4L2_CID_ANALOGUE_GAIN:
> +		cci_write(hi1337->regmap, HI1337_REG_ANALOG_GAIN, ctrl->val,
> +			  &ret);
> +		break;
> +	default:
> +		ret =3D -EINVAL;
> +		break;
> +	}
> +
> +	pm_runtime_put_autosuspend(dev);
> +
> +	return ret;
> +}

[Severity: Medium]
Can hi1337_set_ctrl() unbalance the runtime PM usage count when runtime PM
is disabled for the device?

With CONFIG_PM enabled and disable_depth > 0 (such as during suspend or
unbind), pm_runtime_get_if_active() returns -EINVAL without incrementing
usage_count.  Because -EINVAL is non-zero, this falls through to
cci_write() and pm_runtime_put_autosuspend(), underflowing usage_count.

[ ... ]

> +static int hi1337_power_on(struct device *dev)
> +{
> +	struct hi1337 *hi1337 =3D to_hi1337(dev_get_drvdata(dev));
> +	unsigned int i;
> +	int ret;
> +
> +	for (i =3D 0; i < ARRAY_SIZE(hi1337_supplies); i++) {
> +		ret =3D regulator_enable(hi1337->supplies[i].consumer);
> +		if (ret)
> +			goto err_disable_supplies;
> +		fsleep(USEC_PER_MSEC);
> +	}

[Severity: Medium]
Will hi1337_power_on() dereference a NULL pointer when CONFIG_REGULATOR is
disabled?

Neither VIDEO_HI1337 nor VIDEO_CAMERA_SENSOR depends on REGULATOR.  When
CONFIG_REGULATOR is disabled, the devm_regulator_bulk_get_const() stub
returns 0 without initializing hi1337->supplies, so evaluating
hi1337->supplies[i].consumer dereferences NULL during probe.

Depending on REGULATOR in Kconfig or guarding the loop on hi1337->supplies
would avoid this.

[ ... ]

> +	pm_runtime_set_active(dev);
> +	pm_runtime_enable(dev);
> +
> +	ret =3D v4l2_async_register_subdev_sensor(&hi1337->sd);
> +	if (ret)
> +		goto err_disable_rpm;
> +
> +	pm_runtime_set_autosuspend_delay(dev, 1000);
> +	pm_runtime_use_autosuspend(dev);
> +	pm_runtime_idle(dev);
> +
> +	return 0;
> +
> +err_disable_rpm:
> +	pm_runtime_disable(dev);
> +	pm_runtime_set_suspended(dev);
> +	v4l2_subdev_cleanup(&hi1337->sd);
> +
> +err_cleanup_entity:
> +	media_entity_cleanup(&hi1337->sd.entity);
> +
> +err_free_ctrls:
> +	v4l2_ctrl_handler_free(&hi1337->ctrl_handler);
> +
> +err_power_off:
> +	hi1337_power_off(dev);
> +
> +	return ret;

[Severity: Medium]
Could err_disable_rpm call hi1337_power_off() a second time if the sensor
was already runtime-suspended?

pm_runtime_enable() runs with usage_count =3D=3D 0 before
v4l2_async_register_subdev_sensor(), so runtime PM can suspend the device
and call hi1337_power_off() before registration fails.

Unlike hi1337_remove(), err_disable_rpm does not check
!pm_runtime_status_suspended(dev) before falling through to
hi1337_power_off(), which would cause unbalanced clk_disable_unprepare()
and regulator_bulk_disable() calls.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-hi1337-v1-=
0-0304832682ab@dxdmail.cc?part=3D2
