Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797218649;
	b=hLs1pX1RF+k8GgUUR53fJOD2Jc/emwxVqw4XZp8YFCo20txVOn8X17m46VX6ITm25gQ7
	 EQdO90o0ai9b8UUrdNWDeYVz2QvgmtN7XXtThxjmS9ndaA3PL1r/ID6DrFfQ+p4NUmgEu
	 yfS/31gv4OEbDiR5BD1AyWRdnpajCRELYeQyDQCbflREq5sUFKzvpqXf9sl+maIrot3k0
	 Kzu1JN54yvyXoxUtrepPjI43Xl9TunoajuVF/DRZKiiQvGAVck4ZXZTAdF2MhkzV7gQm7
	 pwYgC0UIIqQgVlGKewuvN2GtJhPFIb7H6u+DpPGjPK4NojnpSNmSaVyoCsYwT4QV/eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218649;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KmTigqKlMpIwvo7rQjnU+6PMon2QmnwJq8KrWq0Y5OY=;
	b=xbP9iT03rvHRyd7TCBx2219zNzmVEdusqnIg5o7V/cdFGo3DbiNK/LoboCb9A9L2831/
	 SzBhobVd6OEdEnonl6aWY1KZTCbH0HxHVV3JPiYzy7IyokJia9GSP1K+ddW/IhoCX2OWD
	 iUaKbkpxu5s/EQXJfA8ecqp0a8ognaFYbJhAcJJkVqoyXH0VJ5vXsRVkq8990DtMwZ5Dt
	 fKwbBDJkHjOb5meQLSdV2bRLzJ4y44pmUSBcXuiudbJB1xT550EijnrklfziMq4kq5ZBM
	 Ht5GHX7vu4uTVeZTOf9ZDOyPpL3NhHd0Sq60muWIUB0/wrdIypuEG1WFd36GZfPbBwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gv4jwDP2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B004D606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 03:24:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gv4jwDP2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 269D21F00936;
	Mon, 14 Dec 2026 03:24:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797218649;
	bh=KmTigqKlMpIwvo7rQjnU+6PMon2QmnwJq8KrWq0Y5OY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Gv4jwDP2le/2J8EUGFv8nhIKWOWzteTN2lXeqgdfXkz23UCNAJ+C6WJEp2RJNmzzG
	 fTD4VuoZJKy/P1SqnHFPlD+haunU+rnWChRMxObkTtW49xxogbmDfKHvQ/xm8o5/lX
	 uYZv4iu5k9rGfA0PmrpxML1CH93SCRnVkWGPPkS4pZWG7O0AO6KeuxTdYL2ZjuduKd
	 075kQ1Iu2OVhDRJhiLoC6c5miyd15krUoR/6nOXrEl+HGHs3z5QJxGpEbUfR8HFREY
	 ALhJtJnaIXEyA0q0cBIlukgWpL2Mi9GZOPjk5lHFBocATFZjXSWq1u9y4I/PQp6y6a
	 EfUMEZgHSjTKQ==
Message-ID: <sashiko-outbox-267732@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] iio: accel: add a driver for the Bosch BMA530 and
 BMA580
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haipeng Lin" <jimmie.lin@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-b4-bma530-v1-2-4fc743693cef@gmail.com>
References: <20261213-b4-bma530-v1-0-4fc743693cef@gmail.com>
 <20261213-b4-bma530-v1-2-4fc743693cef@gmail.com>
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
Date: Mon, 14 Dec 2026 03:24:08 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] iio: accel: bma530_resume() misses POR NACK handling and
  config restore
- [Low] iio: accel: bma530: use named initializers in bma530_i2c_ids
--

commit 09bb74df7d1b9894aec447fcee30141624dc26ac
Author: Haipeng Lin <jimmie.lin@gmail.com>

iio: accel: add a driver for the Bosch BMA530 and BMA580

This commit adds an I2C IIO driver for the Bosch BMA530 and BMA580
accelerometers with on-demand acceleration and temperature reads, range and
output data rate selection, and mount matrix support.

> diff --git a/drivers/iio/accel/bma530.c b/drivers/iio/accel/bma530.c
> new file mode 100644
> index 0000000000000..dd6e6ed6ed95d
> --- /dev/null
> +++ b/drivers/iio/accel/bma530.c
> @@ -0,0 +1,543 @@

[ ... ]

> +static int bma530_resume(struct device *dev)
> +{
> +	struct bma530_data *data =3D iio_priv(dev_get_drvdata(dev));
> +	int ret;
> +
> +	guard(mutex)(&data->lock);
> +	ret =3D bma530_set_sleep_state(data, false);
> +	if (ret)
> +		return ret;
> +
> +	/* Start-up time from suspend to first valid sample (3.15 ms typ) */
> +	fsleep(3150);
> +
> +	return 0;
> +}
> +
> +static DEFINE_SIMPLE_DEV_PM_OPS(bma530_pm_ops, bma530_suspend, bma530_re=
sume);

[Severity: Medium]
Does bma530_resume() handle resuming after the sensor has lost VDD power,
such as during hibernation restore?

DEFINE_SIMPLE_DEV_PM_OPS() wires bma530_resume() to .restore, where the
sensor may have undergone power-on reset without the boot kernel probing
it.  As bma530_probe() notes, the first I2C transaction after power-on is
NACKed, so calling bma530_set_sleep_state(data, false) directly fails.

Even if that write succeeds, power loss resets BMA530_REG_ACC_CONF_1 and
BMA530_REG_ACC_CONF_2 to defaults, losing the HPM, BWP, ODR, and range
settings.  Doing a dummy chip ID read and restoring the saved configuration
while the sensor is disabled would cover both cases.

> +static const struct i2c_device_id bma530_i2c_ids[] =3D {
> +	{ "bma530" },
> +	{ "bma580" },
> +	{ }
> +};

[Severity: Low]
I2C subsystem convention prefers named initializers for new struct
i2c_device_id entries (for example, { .name =3D "bma530" }).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-b4-bma530-=
v1-0-4fc743693cef@gmail.com?part=3D2
