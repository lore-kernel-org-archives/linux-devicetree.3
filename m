Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797743905;
	b=ZhqZCGmMeokFtWO/la2yQz+ETyfEvJ9uXNMqN79jcMxrw4TKAeolvtVbG26f4dgIgvup
	 /tCt+Jm61DSYF7TiBax4jzO62K1l5E6sXK/LLIMIUXMmU6NbRYCzeo4W3K4S9lB49RJht
	 1Qmcz9sjGMHPtTIjozQ6cyeYYSA8IGedW+45poBrWEvlt1xjBb/l8K6j//SE7qaT+Barb
	 tNkQY66zniAMGEGdM7JuPI8Z1Hf6Moq9YmhO5QWIC9482E9AJC5LFUikssw8F/i8KJ09F
	 xwcanyIomGbIWdqvRtGGl2kcUaV4m1l8K8YXOeK/LShuQ+CJ7Us1lw9+FEHTMnBcePQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797743905;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=u5/O6MT/xDr6J8bcPsUffsnwV9HoFZXcRsEmOqUTOZk=;
	b=RINwpSQM2ehUMqIFWFcFXFGAxxCZ/lnodmENlIHrXRuLBF3R4GsXlF2F1KWTS9h2Cuyq
	 90L6mYjAb3mwMJqIYGjlzwi/AeWId42R9Db6he/jHU/12+jEgcnJ0GpZlpZj0q0UPlkx8
	 MhmrWudQOFqRx5EyL8Fx04FiCf6vWb9bX2UrTdqp37NdYVqImL8OeaUt1MdNOt/auX3tZ
	 LKZJamaAo+QDArD00ySy6K1zC522F4IKzIly8bx2yX6tm7GFyPgRBEQ6+HnydzbtuXNPa
	 Y7yUjr8B5STK4uknazAdA9y14cTQf050UwqdPej2qUHB7UzF6EXd5qgtUGZagKWLjFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kvt61iQr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 472E0606A31A
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 05:18:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kvt61iQr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5E211F000D9;
	Sun, 20 Dec 2026 05:18:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797743904;
	bh=u5/O6MT/xDr6J8bcPsUffsnwV9HoFZXcRsEmOqUTOZk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Kvt61iQrqkMRl/bxwkhSm9LTbclofyApBniqG906pjOMMksfpdRcOvN9T1meqcb9I
	 bI82F5vbuzD0+P27I4MtENY5wIm7W4LM+hR2AITri7JQ5THFVnwh+YllBSR80y6bNY
	 dLAVL4GtV9cdwk1vhfUnIpIkE5WkpARkRS3Ahh5k6QPD06vOWE4Yd4u5HwkjVZwskL
	 e99p5oKixhkyXrQLMOWFSG6NoHQmJZ3CwAuR5DlJmJH/UHR9VRUQn1ZptbzcGsykV8
	 HA9Awkw5WVXDRk3sKJWFLpT7nXRp+s7ZfLzG/2Oajccb4HX1caFeJAIlzmhNBXGQ8a
	 DaDYLd2h6zKfw==
Message-ID: <sashiko-outbox-280114@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] iio: magnetometer: add Infineon TLE493D-W2B6
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Viral Patel" <viral8854@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261220-tle493d-v4-2-c46c96b0d14d@gmail.com>
References: <20261220-tle493d-v4-0-c46c96b0d14d@gmail.com>
 <20261220-tle493d-v4-2-c46c96b0d14d@gmail.com>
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
Date: Sun, 20 Dec 2026 05:18:24 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] iio: magnetometer: tle493d_probe() broadcast reset breaks
  sibling sensors
- [Medium] iio: magnetometer: tle493d_measure() can read torn frames
  with CA disabled
- [Medium] iio: magnetometer: tle493d_probe() lacks power-on delay after
  vdd enable
- [Low] iio: magnetometer: tle493d_measure() leaves DIAG frame counter
  stale on error
--

commit 297eaabfb12f8f5a1999272f9c32d3c96c18de3c
Author: Viral Patel <viral8854@gmail.com>

iio: magnetometer: add Infineon TLE493D-W2B6 driver

This commit adds an IIO driver for the Infineon TLE493D-W2B6 3-axis
magnetometer and temperature sensor over I2C, supporting sysfs reads and
triggered buffers in master-controlled mode.

> diff --git a/drivers/iio/magnetometer/tle493d.c b/drivers/iio/magnetomete=
r/tle493d.c
> new file mode 100644
> index 0000000000000..6d9765ec0559c
> --- /dev/null
> +++ b/drivers/iio/magnetometer/tle493d.c

[ ... ]

> +static int tle493d_measure(struct tle493d_data *data, u8 *buf)
> +{
> +	u8 last_frm =3D tle493d_diag_frm(data->regs[TLE493D_REG_DIAG]);
> +	u8 diag;
> +	int ret, err;
> +
> +	/* Rewriting Config with the write trigger starts a single conversion */
> +	ret =3D tle493d_write(data, TLE493D_REG_CONFIG,
> +			    data->regs[TLE493D_REG_CONFIG], TLE493D_ADDR_TRIG_WRITE);
> +	if (ret)
> +		return ret;
> +
> +	/* The result cannot be ready before the conversion time has passed */
> +	fsleep(TLE493D_CONV_US);
> +
> +	ret =3D read_poll_timeout(tle493d_read, err,
> +				err || tle493d_conversion_done(buf, last_frm),
> +				TLE493D_POLL_US, TLE493D_TIMEOUT_US, false,
> +				data, buf, TLE493D_DATA_LEN);

[Severity: Medium]
Can this poll return a torn measurement frame when clock stretching is
disabled?

tle493d_init() sets TLE493D_MOD1_CA, so the sensor will not hold SCL if
an I2C read overlaps an ADC register update.  If a conversion takes
slightly longer than TLE493D_CONV_US and finishes while registers 0x00 to
0x06 are being clocked out, buf[0..5] can mix old and new bytes while the
trailing Diag byte already reports completion.

Because tle493d_data_parity_ok() only checks a single XOR parity bit,
roughly half of those torn frames will silently pass and return corrupted
samples to userspace.  Performing a second tle493d_read() after
tle493d_conversion_done() succeeds would read the now-static data
registers.

> +	if (ret)
> +		return ret;
> +	if (err)
> +		return err;

[Severity: Low]
Will returning early here leave data->regs[TLE493D_REG_DIAG] out of sync
with the hardware 2-bit frame counter?

tle493d_write() has already triggered a conversion that increments FRM in
hardware.  If three measurements in a row fail with an I2C read error or
-ETIMEDOUT, the hardware counter advances by three while last_frm stays
unchanged, so the next healthy conversion wraps FRM back to last_frm and
tle493d_conversion_done() rejects it with a spurious -ETIMEDOUT.

[ ... ]

> +static void tle493d_reset(struct tle493d_data *data)
> +{
> +	struct i2c_adapter *adap =3D data->client->adapter;
> +
> +	if (!i2c_check_functionality(adap, I2C_FUNC_SMBUS_QUICK)) {
> +		dev_dbg(&data->client->dev, "adapter cannot send the reset sequence\n"=
);
> +		return;
> +	}
> +
> +	i2c_lock_bus(adap, I2C_LOCK_SEGMENT);
> +
> +	/* The reset frames are not acknowledged, so ignore the return values */
> +	for (unsigned int i =3D 0; i < 2; i++)
> +		__i2c_smbus_xfer(adap, 0x7f, 0, I2C_SMBUS_READ, 0,
> +				 I2C_SMBUS_QUICK, NULL);
> +	for (unsigned int i =3D 0; i < 2; i++)
> +		__i2c_smbus_xfer(adap, 0x00, 0, I2C_SMBUS_WRITE, 0,
> +				 I2C_SMBUS_QUICK, NULL);
> +
> +	i2c_unlock_bus(adap, I2C_LOCK_SEGMENT);
> +
> +	fsleep(TLE493D_RESET_DELAY_US);
> +}

[Severity: High]
Does sending this unaddressed broadcast reset in tle493d_probe() break
any sibling TLE493D-W2B6 sensor already probed on the same I2C bus?

tle493d_i2c_addrs[] supports all four factory address variants (0x35,
0x22, 0x78, 0x44), so multiple sensors can share one adapter.  Because
the 0x7f and general-call 0x00 Quick frames are not addressed to
data->client->addr, probing a second sensor resets every already-probed
sibling back to power-on defaults without holding its data->lock.

That reverts the sibling's MOD1 to 2-byte read mode (PR=3D0), which
tle493d_read() cannot handle, and re-enables clock stretching and /INT
pulses on the shared SCL pin.  Since tle493d_measure() only rewrites
Config and never restores MOD1, the previously probed sensor stays
permanently broken; the general-call 0x00 frames can also reset unrelated
devices on the bus such as a TLV493D sensor.

[ ... ]

> +	ret =3D devm_regulator_get_enable(dev, "vdd");
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to enable vdd regulator\n");
> +
> +	tle493d_reset(data);
> +
> +	ret =3D tle493d_init(data, iicadr);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Should tle493d_probe() wait for the sensor's power-on startup time after
enabling the vdd regulator?

devm_regulator_get_enable() only waits for the regulator ramp, not the
chip's internal startup.  On a board where vdd is switched off before
probe, especially on an adapter without I2C_FUNC_SMBUS_QUICK where
tle493d_reset() returns immediately with no delay, the single non-retried
MOD1 write in tle493d_init() can get NACKed and fail probe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-tle493d-v4=
-0-c46c96b0d14d@gmail.com?part=3D2
