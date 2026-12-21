Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840702;
	b=TasTWlgDhw0RYiq8FtM40PDAnObo2CVRS3Xo2GgUiG6tey7H7BPLa4e3M7LrF2aVmehB
	 Kne446yaPo0GQQNvxsBypDFX2bB0IDphWaGD7EJ8XtgA6QdC5LPUQr3ipSzqVEDKu8zld
	 1vG74ffKYfiBlKu84mVeRB6xUPFKiGs66dSWm/+IgLVd3hSCn3LHjb97KdbbDj6iwXddW
	 QxMPwSsLGCOS94rjYmiWnFgw4LX51b0yYBMdjYpHGuzd+oJrGbqYcxb410YSEKwwrInrx
	 M2pTFjnU2Fz3euJ7PuHykKZczzZyWgAB1L0Op9Dkz8EtcQ4jePZIv1zRsZ4RNr3F0Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840702;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l++umTJRaimmQ674IzI8KPrNdV6ie9PHOXI7+Qm29uk=;
	b=UO74NcNcsuI67zACVZ0aOhSFlFQ7X4RXEGk3rfSM2TaLTeneA246FlbHcYWKVf/RmfOf
	 yYu89IrFfmH2msKFnDW7mKuGiYBTSzBYlRJ41TI/8SI4M3b/zu1Qf5coh3bH3kmOfiVQO
	 M+WDfLMrcpEZZaDbtC/GgfMhk3ni1qVSzhAZ+t3siPvkGkFKT6+yJ8lHRAMg3P9PIeaOs
	 Zaai+HFiWnrGm9aIgern19fOBjPWwQrnJukaKgCOnftVWPTs8NFYQgABqzghbqUeDnYw9
	 8Cy7LcrQMF9abV82ybj8aquRuSc8fw7ZwmpXeOzAMB6VUqLLCnOdEt+EUNe++5+0TGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZmTDPuh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBDDB606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:11:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZmTDPuh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C9801F000DA;
	Mon, 21 Dec 2026 08:11:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840702;
	bh=l++umTJRaimmQ674IzI8KPrNdV6ie9PHOXI7+Qm29uk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PZmTDPuhdfs3yPwQl782x0JTDAsOIxC9Y1aWqreQVcsTuHZ6ViAmSjLMXcE6T+k91
	 hx8bDCGEh/Y16nqvPI0LMT13s8I/5AsQIEXKN/n9eAyv5CH8kLFIDvsYEUaKkEBxT4
	 jRm6AdybfGnYL7pkSX4DO+DISpFq/l8B8qZ+VoTFPhql1GDU+9AXtcli8OZWCDhsTi
	 4RJY5Z7rXICaT/4JkxeW5t/g0l0WdDa7QzugPBrrU2HmdCUzXfazPPOfmHPUGEGRF6
	 SSQrP1imUmg9zi37XEdTCT/iI5YoMHSHphtQ5Yy8IMasCRqwW5OmEFEB3RTQd+0PhV
	 EmapT8cHRRgBg==
Message-ID: <sashiko-outbox-281188@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] media: i2c: dw9807-vcm: Add optional power supplies
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erik Peterson" <emcp@enser.io>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261221-b4-dw9808-v1-2-515c0f1545ce@enser.io>
References: <20261221-b4-dw9808-v1-0-515c0f1545ce@enser.io>
 <20261221-b4-dw9808-v1-2-515c0f1545ce@enser.io>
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
Date: Mon, 21 Dec 2026 08:11:41 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] media: dw9807-vcm: broken power-on and unbalanced disable
  under CONFIG_PM=3Dn
- [Medium] media: dw9807-vcm: dw9807_remove() cuts rails before
  unregistering subdev
- [Medium] media: dw9807-vcm: dw9807_remove() skips DAC ramp-down and
  CTL power-down
- [Medium] media: i2c: dw9807-vcm: missing runtime PM guard in
  dw9807_set_ctrl()
- [Low] media: i2c: dw9807-vcm: regulator_get_optional() and vio-only
  rail bug
- [Low] media: i2c: dw9807-vcm: legacy PM macros instead of
  pm_sleep_ptr()/pm_ptr()
--

commit 79a04367a48d1a6b3ad3a516a70bc7ef769f0075
Author: Erik Peterson <emcp@enser.io>

media: i2c: dw9807-vcm: Add optional power supplies

This commit adds optional vdd and vio regulator handling to the dw9807
VCM driver, toggling the rails in the runtime PM callbacks and routing
system sleep through pm_runtime_force_suspend() and
pm_runtime_force_resume() when either supply is present.

> diff --git a/drivers/media/i2c/dw9807-vcm.c b/drivers/media/i2c/dw9807-vc=
m.c
> index d119d7100e2e0..e39561d68bc36 100644
> --- a/drivers/media/i2c/dw9807-vcm.c
> +++ b/drivers/media/i2c/dw9807-vcm.c

[ ... ]

> @@ -184,6 +235,24 @@ static int dw9807_probe(struct i2c_client *client)
>  	if (dw9807_dev =3D=3D NULL)
>  		return -ENOMEM;
> =20
> +	dw9807_dev->vdd =3D devm_regulator_get_optional(&client->dev, "vdd");
> +	if (IS_ERR(dw9807_dev->vdd)) {
> +		if (PTR_ERR(dw9807_dev->vdd) !=3D -ENODEV)
> +			return dev_err_probe(&client->dev,
> +					     PTR_ERR(dw9807_dev->vdd),
> +					     "failed to get vdd regulator\n");
> +		dw9807_dev->vdd =3D NULL;
> +	}
> +
> +	dw9807_dev->vio =3D devm_regulator_get_optional(&client->dev, "vio");
> +	if (IS_ERR(dw9807_dev->vio)) {
> +		if (PTR_ERR(dw9807_dev->vio) !=3D -ENODEV)
> +			return dev_err_probe(&client->dev,
> +					     PTR_ERR(dw9807_dev->vio),
> +					     "failed to get vio regulator\n");
> +		dw9807_dev->vio =3D NULL;
> +	}

[Severity: Low]
Should these use devm_regulator_get() or devm_regulator_bulk_get() instead
of devm_regulator_get_optional()?  Per regulator_get_optional(), the
optional variant is only for supplies that can be physically unconnected in
normal operation, whereas both vdd and vio are required for the DW9807.

Treating dw9807_owns_rails() as (vdd || vio) also breaks when a DT provides
only vio-supply with an always-on vdd: dw9807_probe() skips
pm_runtime_idle(), leaving the core out of software power-down, and
dw9807_vcm_suspend() ignores a failed DW9807_CTL_ADDR power-down write even
though cutting vio does not power down vdd.  Branching on
dw9807_owns_rails() also leaves the no-supply path bypassing
pm_runtime_force_suspend() and pm_runtime_force_resume().

[ ... ]

> @@ -202,6 +271,16 @@ static int dw9807_probe(struct i2c_client *client)
>  	if (rval < 0)
>  		goto err_cleanup;
> =20
> +	if (dw9807_owns_rails(dw9807_dev)) {
> +		/*
> +		 * The driver owns the rails, so the part starts unpowered and
> +		 * runtime-suspended: no bus traffic until the subdev is opened.
> +		 */
> +		pm_runtime_set_suspended(&client->dev);
> +		pm_runtime_enable(&client->dev);
> +		return 0;
> +	}

[Severity: Medium]
Can this leave the actuator permanently unpowered and trigger an unbalanced
regulator_disable() warning when CONFIG_PM=3Dn?

VIDEO_DW9807_VCM does not depend on PM.  Under CONFIG_PM=3Dn,
pm_runtime_resume_and_get() is a no-op that never runs dw9807_vcm_resume(),
so vdd and vio are never enabled and every I2C focus write fails.

On removal, the !CONFIG_PM stub for pm_runtime_status_suspended() always
returns false, so dw9807_remove() calls dw9807_rails_off() and hits the
unbalanced-disable WARN in _regulator_disable().  When !IS_ENABLED(CONFIG_P=
M),
enabling the rails in dw9807_probe() and disabling them in dw9807_remove()
avoids both problems.

[ ... ]

> @@ -222,6 +301,12 @@ static void dw9807_remove(struct i2c_client *client)
> =20
>  	pm_runtime_disable(&client->dev);
> =20
> +	if (dw9807_owns_rails(dw9807_dev)) {
> +		if (!pm_runtime_status_suspended(&client->dev))
> +			dw9807_rails_off(dw9807_dev);
> +		pm_runtime_set_suspended(&client->dev);
> +	}
> +
>  	dw9807_subdev_cleanup(dw9807_dev);
>  }

[Severity: Medium]
Can dw9807_remove() cut vdd and vio while userspace is still issuing
VIDIOC_S_CTRL ioctls?

CPU0                                CPU1
dw9807_remove()
  pm_runtime_disable()
  dw9807_rails_off()
                                    v4l2_ioctl()
                                      dw9807_set_ctrl()
                                        dw9807_set_dac()  <-- I2C with rail=
s off
  dw9807_subdev_cleanup()
    v4l2_async_unregister_subdev()

Until v4l2_async_unregister_subdev() clears V4L2_FL_REGISTERED,
VIDIOC_S_CTRL calls can still reach dw9807_set_dac() after power has been
cut, and concurrent open() calls fail with -EACCES because runtime PM is
already disabled.  Moving dw9807_subdev_cleanup() before
pm_runtime_disable() and power-off avoids this window.

[Severity: Medium]
Does calling dw9807_rails_off() directly here skip ramping the DAC down and
writing DW9807_CTL_ADDR to enter software power-down?

On boards where vdd and vio are shared with the camera sensor,
regulator_disable() only drops this driver's refcount while the sensor keeps
the rails on, leaving the VCM powered and driving coil current at
current_val after unbind.  On dedicated rails, cutting power directly snaps
the lens back to rest.  Calling dw9807_vcm_suspend() instead handles both
cases and already tolerates CTL I2C failures when rails are owned.

[ ... ]

> @@ -250,9 +335,16 @@ static int __maybe_unused dw9807_vcm_suspend(struct =
device *dev)
>  	ret =3D i2c_master_send(client, tx_data, sizeof(tx_data));
>  	if (ret < 0) {
>  		dev_err(&client->dev, "I2C write CTL fail ret =3D %d\n", ret);
> -		return ret;
> +		/*
> +		 * With driver-owned rails, cutting them is the power-down.
> +		 * Failing here would latch runtime_error with the rails on.
> +		 */
> +		if (!dw9807_owns_rails(dw9807_dev))
> +			return ret;
>  	}
> =20
> +	dw9807_rails_off(dw9807_dev);
> +
>  	return 0;
>  }

[Severity: Medium]
Does dw9807_set_ctrl() need a pm_runtime_get_if_in_use() guard now that
runtime suspend cuts the power rails?

__v4l2_device_register_subdev() inherits sd->ctrl_handler onto
v4l2_dev->ctrl_handler, so userspace can issue VIDIOC_S_CTRL on a parent
video device without opening the lens subdev and acquiring a runtime PM
reference.

CPU0                                CPU1
dw9807_close()
  pm_runtime_put()
    dw9807_vcm_suspend()
                                    v4l2_ioctl() [parent video dev]
                                      dw9807_set_ctrl()
      dw9807_rails_off()
                                        dw9807_set_dac()  <-- I2C with rail=
s off

Because dw9807_set_ctrl() also updates dev_vcm->current_val before calling
dw9807_set_dac(), a failed write leaves current_val holding the rejected
position so the next dw9807_vcm_resume() ramps the lens to it.  Guarding
dw9807_set_dac() with pm_runtime_get_if_in_use() and pm_runtime_put() (as
dw9719_set_ctrl() does) prevents both issues.

[ ... ]

> @@ -299,7 +425,7 @@ static const struct of_device_id dw9807_of_table[] =
=3D {
>  MODULE_DEVICE_TABLE(of, dw9807_of_table);
> =20
>  static const struct dev_pm_ops dw9807_pm_ops =3D {
> -	SET_SYSTEM_SLEEP_PM_OPS(dw9807_vcm_suspend, dw9807_vcm_resume)
> +	SET_SYSTEM_SLEEP_PM_OPS(dw9807_system_suspend, dw9807_system_resume)
>  	SET_RUNTIME_PM_OPS(dw9807_vcm_suspend, dw9807_vcm_resume, NULL)
>  };

[Severity: Low]
This isn't a bug, but the newly added system sleep callbacks should use
SYSTEM_SLEEP_PM_OPS() (or pm_sleep_ptr()) alongside RUNTIME_PM_OPS() and
.pm =3D pm_ptr(&dw9807_pm_ops) in dw9807_i2c_driver so the callbacks and
dev_pm_ops table are dropped when PM or PM_SLEEP is disabled, without
needing __maybe_unused.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-dw9808-=
v1-0-515c0f1545ce@enser.io?part=3D2
