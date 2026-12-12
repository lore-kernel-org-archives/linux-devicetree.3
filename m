Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797106541;
	b=rAdEFgmP5wsXd59kUMNwZp8rqsKMPfQX/Qif4WoNTWBs7SbZtU69SSymNTLF3dd/7Xkl
	 01dBPfQ+rFJLBGqV6ojpI+Jhk7AL38/IWmPYR4Rfmt9NaDBcHHFVWUmlPP6LkmWXIc8qX
	 iTnPOXhlOiIDT2Rp0Cxqjo0e7AISi/6cfdhr2Cb2oml5UmFz/lhy//2aNxMpBBAXLeWn3
	 mRoBA9daOfVDOS8Q5P391SKWn+J8o8GAlUACG+734U1+YXrAadzxTqBOGu9DoCPY3DLzq
	 C/E8KAwzXf2t5hVggYOcJNHrh+0PL7K80Z8jlnSpdacqcI4Es6uJuUFy5AQj5V+/vzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797106541;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5NH7a35Na4XqJX4mA0FKfnQctJCHsLRmoHyzZkCJBek=;
	b=wnOQoBhMMkhrDfeTlK5GxVF5PGYnLJ4n4qoLU0E3oa/tRF3eARgmPhi3CGvbz41v6+Wq
	 1QsZTFuEv8UvylIL4B5RFOyBvdoMcoYQDehqioHZw8zSNdZXVPfq6sGIZApr52Szt08Ww
	 W9VtoHEsU5MqjSVkc15urJC8yvs4TPYRo53f4O1aPL7qHtSuvxmcqs2NMzowLvlwNH0BI
	 gaLMFQJGQyPnHBj6eWlJ06Z4wWLsE9TpJcKs/0H/S3InQgGe6hRXK9xPb/9SnQqtZgJRs
	 RrRAc56mbzsCOB3gS06+S7JrGMH4oJakwX/MlizI/yEoJQkcVTQoPCavMg3awMvvXLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GPQCUc1y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7944B606A325
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 20:15:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GPQCUc1y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB5041F00936;
	Sat, 12 Dec 2026 20:15:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797106541;
	bh=5NH7a35Na4XqJX4mA0FKfnQctJCHsLRmoHyzZkCJBek=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GPQCUc1y2hgWR/ina3Ewc3JLQz48vF7ESBEdtV6R8kLfLyAflhnClgsoXxWS7udKp
	 p1Qjhje3ftcNCRZrKL09LO8BVSNEY4Pt5MBhqEM2Xoeo72Mw1EVvUX2++ZRyypqPO0
	 TzpD6ObiPf/vZI2+8VsKZNTpJcJzq2aRODCI6QVI6aQ0Cnn2ips3EMkjtIqaaYsfSd
	 aV12VjBm9ocHXAU43XIpwhpV+f0cXFIZjmqEcnXR1qNbGC99PpL+kadKtoIrIQr7Ze
	 m2D6K3xCQM+UzSmbWnPdWN271m9gXISTfT5a+xXGyQ29hj5Tkxr5a/6hXONWqsKlWA
	 WhmHYLby4pUZQ==
Message-ID: <sashiko-outbox-265982@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] media: i2c: Add driver for LC89821x VCM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vasiliy Doylov" <neko@altlinux.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261212-lc89821x-v1-2-6cf5f1e1f5e0@altlinux.org>
References: <20261212-lc89821x-v1-0-6cf5f1e1f5e0@altlinux.org>
 <20261212-lc89821x-v1-2-6cf5f1e1f5e0@altlinux.org>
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
Date: Sat, 12 Dec 2026 20:15:40 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] media: i2c: lc89821x_set_ctrl() lacks runtime PM guard and
  races CCI regmap
- [Medium] media: i2c: lc89821x_remove() frees controls before
  pm_runtime_disable()
- [Medium] media: i2c: lc89821x_probe() error path leaks power if
  resumed during register
--

commit c9cd7852fc3c2da3788c34dc5beac1f6f9d40ebb
Author: Vasiliy Doylov <neko@altlinux.org>

media: i2c: Add driver for LC89821x VCM

This commit adds a V4L2 subdevice driver for the ON Semiconductor LC898217XC
and LC898219XI closed-loop autofocus voice coil motor controllers using the
CCI regmap framework and runtime PM.

> diff --git a/drivers/media/i2c/lc89821x.c b/drivers/media/i2c/lc89821x.c
> new file mode 100644
> index 0000000000000..f82e7b27521b0
> --- /dev/null
> +++ b/drivers/media/i2c/lc89821x.c

[ ... ]

> +static int lc89821x_runtime_resume(struct device *dev)
> +{
> +	struct v4l2_subdev *sd =3D dev_get_drvdata(dev);
> +	struct lc89821x *lc89821x =3D sd_to_lc89821x(sd);
> +	int ret;
> +
> +	ret =3D lc89821x_power_on(lc89821x);
> +	if (ret < 0)
> +		return ret;
> +
> +	ret =3D v4l2_ctrl_handler_setup(&lc89821x->ctrls);
> +	if (ret < 0)
> +		lc89821x_power_off(lc89821x);
> +
> +	return ret;
> +}
> +
> +static int lc89821x_set_ctrl(struct v4l2_ctrl *ctrl)
> +{
> +	struct lc89821x *lc89821x =3D
> +		container_of(ctrl->handler, struct lc89821x, ctrls);
> +
> +	switch (ctrl->id) {
> +	case V4L2_CID_FOCUS_ABSOLUTE:
> +		return lc89821x_set_dac(lc89821x, ctrl->val);
> +	default:
> +		return -EINVAL;
> +	}
> +}

[Severity: Medium]
Can lc89821x_set_ctrl() write to the DAC while the device is powered off or
race with lc89821x_wakeup() on the CCI regmap?

When a bridge driver's v4l2_dev->ctrl_handler inherits sd->ctrl_handler in
v4l2_device_register_subdev(), userspace can set V4L2_CID_FOCUS_ABSOLUTE on
the video node without opening the lens subdev.  Because lc89821x_set_ctrl()
does not check or pin runtime PM, it issues an I2C write while vdd is off.

In addition, devm_cci_regmap_init_i2c() creates a regmap with
disable_locking =3D true, so a concurrent lc89821x_open() running
lc89821x_wakeup() without ctrls._lock races with lc89821x_set_ctrl() on the
shared regmap->work_buf:

CPU0                              CPU1
lc89821x_open()
  lc89821x_runtime_resume()
    lc89821x_wakeup()
      cci_read()
        format_reg(work_buf)
                                  lc89821x_set_ctrl()
                                    lc89821x_set_dac()
                                      cci_write()
                                        format_reg(work_buf)  <-- data race

This can corrupt I2C register addresses and values on the bus during
calibration download.

Also, lc89821x_runtime_resume() calls v4l2_ctrl_handler_setup() while the
device is still in RPM_RESUMING, which Documentation/driver-api/media/
camera-sensor.rst disallows because pm_runtime_get_if_active() returns 0
there.  Guarding hardware access in lc89821x_set_ctrl() with
pm_runtime_get_if_in_use() and pm_runtime_put(), and applying the cached
focus value directly with lc89821x_set_dac() in lc89821x_runtime_resume()
(as in drivers/media/i2c/dw9719.c), would avoid both issues.

[ ... ]

> +	pm_runtime_set_autosuspend_delay(lc89821x->dev, 1000);
> +	pm_runtime_use_autosuspend(lc89821x->dev);
> +	pm_runtime_enable(lc89821x->dev);
> +
> +	if (!IS_ENABLED(CONFIG_PM)) {
> +		ret =3D lc89821x_power_on(lc89821x);
> +		if (ret)
> +			goto err_pm;
> +
> +		ret =3D v4l2_ctrl_handler_setup(&lc89821x->ctrls);
> +		if (ret)
> +			goto err_power_off;
> +	}
> +
> +	ret =3D v4l2_async_register_subdev(&lc89821x->sd);
> +	if (ret < 0) {
> +		dev_err_probe(lc89821x->dev, ret,
> +			      "failed to register V4L2 subdev\n");
> +		goto err_power_off;
> +	}
> +
> +	return 0;
> +
> +err_power_off:
> +	if (!IS_ENABLED(CONFIG_PM))
> +		lc89821x_power_off(lc89821x);
> +err_pm:
> +	pm_runtime_disable(lc89821x->dev);
> +	pm_runtime_dont_use_autosuspend(lc89821x->dev);
> +	media_entity_cleanup(&lc89821x->sd.entity);
> +err_free_handler:
> +	v4l2_ctrl_handler_free(&lc89821x->ctrls);
> +
> +	return ret;
> +}

[Severity: Medium]
Does this error path leak the vdd regulator enable count if the device is
runtime-resumed during v4l2_async_register_subdev()?

__v4l2_async_register_subdev() can bind the subdev and run the notifier's
complete callback before a later step fails and unbinds it.  If a runtime
resume happened during that window under CONFIG_PM=3Dy, err_power_off skips
lc89821x_power_off() and pm_runtime_disable() cancels the autosuspend timer
without suspending the device.

That leaves vdd enabled when devres releases the regulator and leaves
runtime_status stuck in RPM_ACTIVE across re-probes.  Disabling runtime PM
first and checking !pm_runtime_status_suspended() before calling
lc89821x_power_off() and pm_runtime_set_suspended(), matching
lc89821x_remove(), would cover both CONFIG_PM=3Dy and CONFIG_PM=3Dn.

> +
> +static void lc89821x_remove(struct i2c_client *client)
> +{
> +	struct v4l2_subdev *sd =3D i2c_get_clientdata(client);
> +	struct lc89821x *lc89821x =3D sd_to_lc89821x(sd);
> +	struct device *dev =3D &client->dev;
> +
> +	v4l2_async_unregister_subdev(&lc89821x->sd);
> +	v4l2_ctrl_handler_free(&lc89821x->ctrls);
> +	media_entity_cleanup(&lc89821x->sd.entity);
> +
> +	/*
> +	 * Disable runtime PM. In case runtime PM is disabled in the kernel,
> +	 * make sure to turn power off manually.
> +	 */
> +	pm_runtime_disable(dev);
> +	pm_runtime_dont_use_autosuspend(dev);
> +	if (!pm_runtime_status_suspended(dev))
> +		lc89821x_power_off(lc89821x);
> +	pm_runtime_set_suspended(dev);
> +}

[Severity: Medium]
Should runtime PM be disabled before v4l2_ctrl_handler_free() here?

v4l2_async_unregister_subdev() does not wait for an in-flight v4l2_open() to
finish, and pm_runtime_disable() synchronously flushes any pending
RPM_REQ_RESUME into lc89821x_runtime_resume().  Because
v4l2_ctrl_handler_free() runs first and calls mutex_destroy(&ctrls._lock), a
concurrent or flushed resume can lock the destroyed mutex:

CPU0                              CPU1
v4l2_open()
  lc89821x_open()
    pm_runtime_resume_and_get()
      lc89821x_runtime_resume()
        lc89821x_power_on()
                                  lc89821x_remove()
                                    v4l2_async_unregister_subdev()
                                    v4l2_ctrl_handler_free(&ctrls)
                                      mutex_destroy(&ctrls._lock)
        v4l2_ctrl_handler_setup()
          mutex_lock(&ctrls._lock)  <-- use-after-free
                                    pm_runtime_disable(dev)

This accesses freed control state and a destroyed mutex during teardown.
Disabling runtime PM and powering off before v4l2_ctrl_handler_free() avoids
the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-lc89821x-v=
1-0-6cf5f1e1f5e0@altlinux.org?part=3D2
