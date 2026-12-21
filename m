Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841368;
	b=n9beej0ll3AF0EbzIAMKyA8XCeOqN2fZTzt0x8WbymQM783rA6Bu2pTe0EUbGLKFddXG
	 EKA0GO6a7COmO2tnUNbdLJcYKu5enXVg2giPLQELt6QJcd/hctmwzFLiwHJmhfGH8de5g
	 EWOU1pu6OC+UvfjyJjvi/31aSzXocSsJbbnXx6ClvJDCng7pupihDp3M52jo/fkujtIFo
	 tfF5YrFaxZuqTWTFeuF3XGKJHqyo4Xsj3TRPuWaIxJn3PPC+jwlShC6bv/M+lQUvuFcqR
	 PisAa/iA+vQVOZacKFjVlYTCl5peENr5KVqneDG3pnoijeICJRxE7M/vK5Lf69I2OCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841368;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cu7FgsyTWJTZ6FXpOwmEXstioNQQuP2pbg5/RxkNJMM=;
	b=JTsbXLiM+4evsvyJ732SnCn2QJ/I9/tRIO9rquKp7bmun9nkYOrrNKp2GcS7vh8jk4BT
	 JmzCE+o5nmDE3+LGSIxoNTiVpoXPdpZaNPaq1k+wyXBy1XdaZuY2oqbf/QjZzEVLiV362
	 2rbIO0FrCqG/FmCzmFL5pj9jSvomprnYVXd/VdKfQsKhGIb/UCNrfZcsXkHHEZKgihC1H
	 tBvw7BRZvDTGPnnIAye4Zx85E+2bLOqIqTKeiatjO0+on42O0n2XLFEKp7oWH9J1RjjP1
	 RSul6ZEriXKH0821bF251RFJ7/ZusqM9xQVB8YhiGId/XLPYXF+QBkBvPFWgNYjkORA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JwimTMD+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 357C7606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:22:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JwimTMD+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 943FD1F000DD;
	Mon, 21 Dec 2026 08:22:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797841367;
	bh=cu7FgsyTWJTZ6FXpOwmEXstioNQQuP2pbg5/RxkNJMM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JwimTMD+AwupfqvFru0QxnLmu55YZHHqIxpMB1vUpjKKAwsWgR2rb379zCzOW67wn
	 iPeWS3eznVBqVXdASgW4sbdb5YNE/ZIC3qovxv2uJo99SS9R4Pplw/44i60tS1dEbx
	 2NQJJzSZ9NxhLXkcqM7xIIVdaT3CDTfqyWBkp9OoubCdR+o77utFEE72uPtR4xrSxy
	 lzW5rvHVpZ7Fd/PTMn10EHQugn/Jzo5lFTvewZdz/9L0zfKKHVYSe0Nk7G1B9hC1+r
	 BsaAPQr9/6wOpeVDoI1vI1/6jJgJS+7m1kqiHrvM1D1tbCzGIe5e4miUSV/invUlJY
	 yEB2aLXvGH3Hg==
Message-ID: <sashiko-outbox-281204@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] media: i2c: dw9807-vcm: Add DW9808 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erik Peterson" <emcp@enser.io>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261221-b4-dw9808-v1-3-515c0f1545ce@enser.io>
References: <20261221-b4-dw9808-v1-0-515c0f1545ce@enser.io>
 <20261221-b4-dw9808-v1-3-515c0f1545ce@enser.io>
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
Date: Mon, 21 Dec 2026 08:22:47 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] media: dw9807-vcm: DW9808 ring mode init bypassed without
  runtime PM resume
- [Medium] media: dw9807-vcm: dw9807_vcm_resume() error path leaves
  DW9808 powered on
- [Medium] media: dw9807-vcm: unbalanced regulator_disable() in
  dw9807_remove() if !PM
- [Medium] media: i2c: dw9807-vcm: cut power before unregister in
  dw9807_remove()
- [Low] media: dw9807-vcm: dw9807_write_reg() treats zero-byte I2C send
  as success
--

commit 71e170daca49a74e613e757c7f015fddb6b99bb9
Author: Erik Peterson <emcp@enser.io>

media: i2c: dw9807-vcm: Add DW9808 support

This commit adds support for the Dongwoon DW9808 VCM actuator by matching
the "dongwoon,dw9808" compatible and running its ring (SAC) mode
initialization sequence in dw9807_vcm_resume().

> diff --git a/drivers/media/i2c/dw9807-vcm.c b/drivers/media/i2c/dw9807-vc=
m.c
> index e39561d68bc36..86ba4eb804f95 100644
> --- a/drivers/media/i2c/dw9807-vcm.c
> +++ b/drivers/media/i2c/dw9807-vcm.c

[ ... ]

> @@ -124,6 +141,21 @@ static int dw9807_i2c_check(struct i2c_client *clien=
t)
>  	return status_result;
>  }
> =20
> +static int dw9807_write_reg(struct i2c_client *client, u8 reg, u8 val)
> +{
> +	const char tx_data[2] =3D { reg, val };
> +	int ret;
> +
> +	ret =3D i2c_master_send(client, tx_data, sizeof(tx_data));
> +	if (ret < 0) {
> +		dev_err(&client->dev, "I2C write 0x%02x fail ret =3D %d\n",
> +			reg, ret);
> +		return ret;
> +	}
> +
> +	return 0;
> +}

[Severity: Low]
Can dw9807_write_reg() silently report success when i2c_master_send()
transfers zero bytes?

i2c_master_send() returns the byte count on success, a negative errno on
error, or 0 if the adapter transfers zero messages.  Checking
ret !=3D sizeof(tx_data) and returning ret < 0 ? ret : -EIO would catch
that case instead of leaving the DW9808 register unprogrammed.

[ ... ]

> @@ -228,6 +260,7 @@ static int dw9807_init_controls(struct dw9807_device =
*dev_vcm)
> =20
>  static int dw9807_probe(struct i2c_client *client)
>  {
> +	const struct dw9807_chip_info *info;
>  	struct dw9807_device *dw9807_dev;
>  	int rval;
> =20
> @@ -235,6 +268,9 @@ static int dw9807_probe(struct i2c_client *client)
>  	if (dw9807_dev =3D=3D NULL)
>  		return -ENOMEM;
> =20
> +	info =3D i2c_get_match_data(client);
> +	dw9807_dev->ring_mode =3D info && info->ring_mode;
> +
>  	dw9807_dev->vdd =3D devm_regulator_get_optional(&client->dev, "vdd");

[Severity: Medium]
Can dw9807_remove() trigger an unbalanced regulator_disable() warning when
CONFIG_PM is disabled?

VIDEO_DW9807_VCM does not depend on PM.  Under CONFIG_PM=3Dn, dw9807_probe()
never powers on vdd or vio and dw9807_vcm_resume() never runs, so the
regulators keep enable_count =3D=3D 0.  Because pm_runtime_status_suspended=
()
is a stub returning false when CONFIG_PM is disabled, dw9807_remove() from
commit "media: i2c: dw9807-vcm: Add optional power supplies" calls
dw9807_rails_off() unconditionally:

drivers/media/i2c/dw9807-vcm.c:dw9807_remove() {
	if (dw9807_owns_rails(dw9807_dev)) {
		if (!pm_runtime_status_suspended(&client->dev))
			dw9807_rails_off(dw9807_dev);
		pm_runtime_set_suspended(&client->dev);
	}
}

Unbinding the driver or unloading the module then hits the unbalanced
disable WARN in _regulator_disable().

[Severity: Medium]
Does dw9807_remove() cut power to vdd and vio before unregistering the
V4L2 subdev?

In commit "media: i2c: dw9807-vcm: Add optional power supplies",
dw9807_remove() disables runtime PM and calls dw9807_rails_off() before
dw9807_subdev_cleanup() unregisters the subdev.  While the subdev is open,
pm_runtime_disable() records last_status =3D RPM_ACTIVE, so a concurrent
open or control ioctl still sees the device as active after the rails are
turned off:

CPU0                              CPU1
dw9807_remove()
  pm_runtime_disable()
  dw9807_rails_off()
                                  dw9807_open()
                                    pm_runtime_resume_and_get() -> 0
                                  dw9807_set_ctrl()
                                    dw9807_set_dac()  <-- rails are off
  pm_runtime_set_suspended()
  dw9807_subdev_cleanup()

Active control calls then issue I2C transfers against an unpowered
actuator.  Calling dw9807_subdev_cleanup() before disabling runtime PM and
turning off the rails would close this window.

[ ... ]

> @@ -366,6 +402,13 @@ static int  __maybe_unused dw9807_vcm_resume(struct =
device *dev)
>  	if (ret)
>  		return ret;
> =20
> +	/* DW9808: pulse power-down first, as the vendor sequence does */
> +	if (dw9807_dev->ring_mode) {
> +		ret =3D dw9807_write_reg(client, DW9807_CTL_ADDR, 0x01);
> +		if (ret)
> +			goto err_power_off;
> +	}
> +
>  	/* Power on */
>  	ret =3D i2c_master_send(client, tx_data, sizeof(tx_data));

[Severity: Medium]
Can the DW9808 ring mode initialization be skipped completely when
dw9807_vcm_resume() never runs?

The ring mode sequence lives only in dw9807_vcm_resume().  Because
VIDEO_DW9807_VCM does not depend on PM, pm_runtime_resume_and_get() in
dw9807_open() returns 0 without calling dw9807_vcm_resume() under
CONFIG_PM=3Dn.  The same bypass happens with CONFIG_PM=3Dy when no supplies
are described in DT and runtime suspend does not run before the first open
(for example with power/control set to "on"), since dw9807_probe() marks
the device active.

In either case the DW9808 never receives its MODE, RESONANCE, and RING_EN
configuration, breaking actuator operation.

> @@ -373,6 +416,24 @@ static int  __maybe_unused dw9807_vcm_resume(struct =
device *dev)
>  		goto err_power_off;
>  	}
> =20
> +	if (dw9807_dev->ring_mode) {
> +		usleep_range(5000, 5500);
> +		ret =3D dw9807_write_reg(client, DW9807_MODE_ADDR,
> +				       DW9808_MODE_VAL);
> +		if (!ret)
> +			ret =3D dw9807_write_reg(client, DW9807_RESONANCE_ADDR,
> +					       DW9808_RESONANCE_VAL);
> +		if (ret)
> +			goto err_power_off;
> +		usleep_range(1000, 1100);
> +
> +		ret =3D dw9807_write_reg(client, DW9807_CTL_ADDR,
> +				       DW9808_CTL_RING_EN);
> +		if (ret)
> +			goto err_power_off;
> +		usleep_range(1000, 1100);
> +	}

[Severity: Medium]
Does the err_power_off path leave the DW9808 powered on if the MODE,
RESONANCE, or RING_EN write fails?

By the time these writes run, CTL =3D 0x00 has already taken the actuator
out of power-down.  err_power_off only calls dw9807_rails_off(), which is
a no-op when supplies are omitted in DT and leaves shared rails powered
while the camera sensor is active.

Because returning an error from dw9807_vcm_resume() leaves the device
runtime-suspended, dw9807_vcm_suspend() will not run and the actuator
stays powered on in active mode drawing current.  Writing
DW9807_CTL_ADDR =3D 0x01 on the unwind path before dw9807_rails_off() would
return it to power-down.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-dw9808-=
v1-0-515c0f1545ce@enser.io?part=3D3
