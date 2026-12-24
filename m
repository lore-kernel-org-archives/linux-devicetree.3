Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798084269;
	b=Y8nAhw+9lZaLyk361Xlivyiexri5bIbX2fI9YHqfXQn2sDswiqcw58WU7tnSAkfDKnPo
	 EXLMY1W+rAMDxwUyP/+df0QQIPXojt8o1cenBlzbJdYNVXZavi+BFPFv4sZ6HnuJRwfvB
	 Au7HHWScgqNiljb/5rjEqV3XvKGRu/sHNgXaEcBpU3HZPhB7j4fIa5QN6KoNBmfvALmng
	 4Zmeg85w8rOTrldRcbXOxkMX/Wsan+C6sCwXSHNpbLrKbgtugQitUO8wt/cbxQhNM6gLW
	 D6LMOStsgjZYm/qhdhIBmFrZ20+foz0w5BRvtpMAyfwEeYVnZo3glb69xtjWZc2lg0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798084269;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=irOqePnAee14Ep+DbXniloI0A5XU8xD9ih7gnz3wQ3c=;
	b=UK+QClZHSrlOgPyryEj2pV9qmx371kam5cSezTSAXY7K+tf298NP5aGobjTxntLdImLV
	 6tly/mQiAriuOo5dFjUn0gMqLJIeZ6IokLRluN2EdJiP/BB7egECWI+W4jFiSm8TDS9Vz
	 aMs25g/PxyvR1/8/7YXd6QH+0o7ZIdw7rKE6DmU5YgpYKZ2nwJwwdp/whqx2YKu6YcKic
	 7O+JGBWLMicudS7wZ/3FrPmrasnn2BVt9bpbEr7awLavuaLslT+eVIlR9ZHQ5Ax8+YbJ2
	 SFbjF1VS+589ePw79EnT62fkd9HsZTt57DZqqlu3hVTABaVCEwJ41WiaWQGJBe9aocA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZHY/wLCQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D7D606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 03:51:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHY/wLCQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D3331F000D9;
	Thu, 24 Dec 2026 03:51:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798084268;
	bh=irOqePnAee14Ep+DbXniloI0A5XU8xD9ih7gnz3wQ3c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZHY/wLCQ1b3iFH14UnSWMTYZfcgYyI9FPMNWu74Kf+cL7+noDL7X2+VhxiWetkkwr
	 9jTx6rAzPPAc35BMnlLQxxWzfn2KcmmoTROKBVXwvvc3rA6NEg0TUd1oJLZbdDIgVU
	 ypjgAbOvcwRwkYYD81nojcVL1BhVHtDnSMLbe7ycmnjrpWXvWc2U4dSRP4wO7rX6BO
	 0VPPVatbkjxvfAA+g0tWcLZDUicCaWWpSQO5yugvYh3a5otawrSwcn7nMe4lTPt6wn
	 H44GwGBUD4sceAlh5SoX+sHNXBMUVOlB3YkSxio7o+armOTuacjyPJZNXV6M0WrNNA
	 AA3UI+A7Bb7WQ==
Message-ID: <sashiko-outbox-286836@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] media: i2c: dw9807-vcm: Power up in probe
 without runtime PM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erik Peterson" <emcp@enser.io>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261224-b4-dw9808-v2-2-bd526d8a1176@enser.io>
References: <20261224-b4-dw9808-v2-0-bd526d8a1176@enser.io>
 <20261224-b4-dw9808-v2-2-bd526d8a1176@enser.io>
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
Date: Thu, 24 Dec 2026 03:51:08 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] media: dw9807-vcm: missing I2C_DRV_ACPI_WAIVE_D0_PROBE flag
- [Medium] media: i2c: dw9807_probe() err_power_off checks stale
  full_power state
- [Medium] media: i2c: race on current_val between dw9807_set_ctrl() and
  PM callbacks
- [Low] media: dw9807-vcm: missing Fixes tag for pre-existing bugs
- [Low] media: i2c: dw9807_set_ctrl() ignores -EINVAL from
  pm_runtime_get_if_in_use()
- [Low] media: dw9807-vcm: dw9807_full_power() skips non-OF devices
  without PM
--

commit 81aeaad96f9b00908eea39aa63d33f8b5ea4c843
Author: Erik Peterson <emcp@enser.io>

> media: i2c: dw9807-vcm: Power up in probe without runtime PM
>
> The driver powers the lens only through its runtime PM callbacks. Probe
> marks the device active and lets runtime PM suspend it, and remove only
> disables runtime PM. That has three problems:
>
>  - Without CONFIG_PM the callbacks never run, so the lens is never
>    powered up by the driver.
>  - Remove disables runtime PM before it unregisters the subdev, and it
>    leaves a device that is still on (an open subdev, or no runtime PM)
>    powered.
>  - A focus control written while the device is runtime-suspended goes
>    to the bus anyway.
>
> Do what dw9768 does. Probe powers the device up only if firmware left an
> ACPI device in D0 or there is no runtime PM; otherwise the device starts
> suspended, and probe does no bus traffic. Remove unregisters the subdev
> first and then powers down a device that is still on. A focus control
> written while suspended is only stored, and resume moves the lens to it.
>
> Also use DEFINE_RUNTIME_DEV_PM_OPS() and pm_ptr() instead of the
> __maybe_unused callbacks. System sleep now goes through
> pm_runtime_force_suspend() and pm_runtime_force_resume(), so a suspended
> lens is not written during system suspend.
>
> Signed-off-by: Erik Peterson <emcp@enser.io>

[Severity: Low]
This fixes three pre-existing bugs in the initial driver.  Should this
include:

  Fixes: 5b0a20546657 ("media: dw9807: Add dw9807 vcm driver")

> diff --git a/drivers/media/i2c/dw9807-vcm.c b/drivers/media/i2c/dw9807-vc=
m.c
> index d119d7100e2e0..840f08d698d26 100644
> --- a/drivers/media/i2c/dw9807-vcm.c
> +++ b/drivers/media/i2c/dw9807-vcm.c
> @@ -116,9 +116,21 @@ static int dw9807_set_ctrl(struct v4l2_ctrl *ctrl)
> =20
>  	if (ctrl->id =3D=3D V4L2_CID_FOCUS_ABSOLUTE) {
>  		struct i2c_client *client =3D v4l2_get_subdevdata(&dev_vcm->sd);
> +		int pm, ret;
> =20
>  		dev_vcm->current_val =3D ctrl->val;
> -		return dw9807_set_dac(client, ctrl->val);
> +
> +		/* Powered down: resume moves the lens to current_val */
> +		pm =3D pm_runtime_get_if_in_use(&client->dev);
> +		if (!pm)
> +			return 0;

[Severity: Medium]
Can dw9807_set_ctrl() race on current_val with dw9807_vcm_resume() and
drop focus updates or wrap the DAC position?

__v4l2_device_register_subdev() merges sd->ctrl_handler into the parent
v4l2_dev, so VIDIOC_S_CTRL on /dev/videoX can run concurrently with
dw9807_open() on /dev/v4l-subdevX.  Because rpm_resume() keeps
runtime_status at RPM_RESUMING until dw9807_vcm_resume() returns,
pm_runtime_get_if_in_use() returns 0 across the entire resume loop:

CPU0                                 CPU1
dw9807_open()
  pm_runtime_resume_and_get()
    rpm_resume()
      runtime_status =3D RPM_RESUMING
      dw9807_vcm_resume()
        /* finishes stepping loop */
                                     VIDIOC_S_CTRL
                                       dw9807_set_ctrl()
                                         current_val =3D ctrl->val
                                         pm_runtime_get_if_in_use() -> 0
                                         return 0  <-- update dropped
      runtime_status =3D RPM_ACTIVE

When the control write lands after the stepping loop finishes, the DAC
update is silently lost and hardware stays out of sync with the control.

If current_val changes mid-loop instead (for example from 10 to 1023
across the 1 ms sleeps), dw9807_vcm_resume() re-reads current_val on each
iteration without holding ctrls_vcm._lock and can step past 1023, which
dw9807_set_dac() wraps to 10 bits and snaps the lens back near zero.
dw9807_vcm_suspend() also reads current_val unlocked while RPM_SUSPENDING.

> +
> +		ret =3D dw9807_set_dac(client, ctrl->val);
> +
> +		if (pm > 0)
> +			pm_runtime_put(&client->dev);
> +
> +		return ret;
>  	}

[Severity: Low]
What happens here if pm_runtime_get_if_in_use() returns -EINVAL?

Under CONFIG_PM=3Dy, pm_runtime_get_if_in_use() returns -EINVAL whenever
runtime PM is disabled, such as after pm_runtime_force_suspend() during
system sleep.  Because !pm is false for -EINVAL, dw9807_set_ctrl() falls
through to dw9807_set_dac() against a powered-down VCM.

Since the !CONFIG_PM stub returns 1, returning 0 on pm <=3D 0 preserves the
!CONFIG_PM path and lets pm_runtime_put() run unconditionally.

[ ... ]

> +/*
> + * Whether probe powers the device up and remove powers it down: an ACPI
> + * device that firmware left in D0, or a DT system without runtime PM.
> + * Otherwise the device starts suspended and runtime PM powers it while =
the
> + * subdev is open.
> + */
> +static bool dw9807_full_power(struct device *dev)
> +{
> +	return (is_acpi_node(dev_fwnode(dev)) && acpi_dev_state_d0(dev)) ||
> +	       (is_of_node(dev_fwnode(dev)) && !IS_ENABLED(CONFIG_PM));
> +}

[Severity: Low]
Does dw9807_full_power() leave non-OF, non-ACPI devices unpowered when
CONFIG_PM is disabled?

With CONFIG_OF=3Dy, an I2C client created without an OF or ACPI fwnode (for
example via sysfs new_device) still matches dw9807_of_table through
i2c_of_match_device_sysfs().  dw9807_full_power() returns false for it, so
dw9807_probe() skips dw9807_vcm_resume() and leaves the VCM unpowered
while dw9807_set_ctrl() still issues I2C writes.

Checking is_acpi_node(dev_fwnode(dev)) ? acpi_dev_state_d0(dev) :
!IS_ENABLED(CONFIG_PM) would cover all non-ACPI devices.

[ ... ]

> +	pm_runtime_enable(&client->dev);
> +
> +	rval =3D v4l2_async_register_subdev(&dw9807_dev->sd);
> +	if (rval < 0)
> +		goto err_power_off;
> +
> +	pm_runtime_idle(&client->dev);
> +
> +	return 0;
> +
> +err_power_off:
> +	pm_runtime_disable(&client->dev);
> +	if (full_power) {
> +		dw9807_vcm_suspend(&client->dev);
> +		pm_runtime_set_suspended(&client->dev);
> +	}

[Severity: Medium]
Can err_power_off act on stale full_power state when
v4l2_async_register_subdev() fails?

Because pm_runtime_enable() runs first, a bridge notifier complete()
callback that registers subdev nodes via v4l2_device_register_subdev_nodes()
and later returns an error allows userspace to open or close the subdev
before err_power_off runs.  Checking the probe-entry full_power boolean
can then leave the VCM powered on in RPM_ACTIVE (if full_power was false)
or call dw9807_vcm_suspend() twice on an already-suspended device (if
full_power was true).

Using the same !pm_runtime_status_suspended() check as dw9807_remove()
under CONFIG_PM would match the actual device state.

[ ... ]

>  static struct i2c_driver dw9807_i2c_driver =3D {
>  	.driver =3D {
>  		.name =3D "dw9807",
> -		.pm =3D &dw9807_pm_ops,
> +		.pm =3D pm_ptr(&dw9807_pm_ops),
>  		.of_match_table =3D dw9807_of_table,
>  	},
>  	.probe =3D dw9807_probe,

[Severity: Medium]
Does dw9807_i2c_driver need .flags =3D I2C_DRV_ACPI_WAIVE_D0_PROBE?

Before calling dw9807_probe(), i2c_device_probe() passes
PD_FLAG_ATTACH_POWER_ON to dev_pm_domain_attach() unless
i2c_acpi_waive_d0_probe() returns true, which requires
I2C_DRV_ACPI_WAIVE_D0_PROBE in driver->flags.  Without it,
acpi_dev_pm_attach() always transitions ACPI devices into D0 before probe,
so acpi_dev_state_d0() is always true and the non-D0 ACPI probe path never
runs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-b4-dw9808-=
v2-0-bd526d8a1176@enser.io?part=3D2
