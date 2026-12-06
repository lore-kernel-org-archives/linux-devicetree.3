Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796586680;
	b=w7v9Xx0da8fkVHzClB7egis+YUt+jfo66QxEbFD1h9cg3WKks9Hi1f48jF3upTpsZAaU
	 vZdDe251A7dpcu5/rm1h6eIIrTXtDdj+42MZrZN6PwANUYw4OwB8c6Kn4Tx1NdduG3cFW
	 Y24WLBq8vuiCRQt5SKjd9qg044PaGYugyDsys98DN2dJqUHbKrzcJQSB3oliJ9rjJpGSv
	 JGREVk1jq8EJwt8vWjg7LWVnjNhQbwqul/rkG2A/U+EM4JYjdNI6Pn4q43GCvXUFW32Nj
	 qYrbEi2J8EZaBDdOmSxJbfKp9qW+4YCTUoEGt0PIpmG63olLm4Ai1PE8Zo7R+iLDOrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586680;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=17LZxqHMgUzw5m2rQFCZfnKcRgrjwT6iaip40jTu+qA=;
	b=LFEvj0L6Mqq2HIOHuR+7NgIfG4E5+8s6oLii29d8GhSIL9BbdXwSV9ZkjRh4GjmN0b7G
	 ShzlnDMabQnJEzyvAVemRbpdIZHFn0CuUHpKQavTqyMaXfYvK2xEUyW/8yW23j2OUMXYN
	 FEyJhD4VvjL6S648ExeJD9I+scLJP1i4jBNzmoWcwvlCFSBWgFf2GSjswspp6KbnRasU6
	 711nP8vKnXUtp2Eyu7r0kmK8iSK4NegnlshvGZSVsbalBVVZU+/qHavetAmvdQWcGYvdB
	 nmkR8HG0oOK/uJ7ejDFq7nUSXBzo6zcMCHk5AUbcNZQ2yayO7Sxp2IEtLdhXVzbUg5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CmRlcPow;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E43E606A31F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 19:51:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CmRlcPow
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 212821F0092B;
	Sun,  6 Dec 2026 19:51:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796586680;
	bh=17LZxqHMgUzw5m2rQFCZfnKcRgrjwT6iaip40jTu+qA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CmRlcPow4LYyqErALHgVQ+DDCrdjnjCR4McFFCvJIIRG9HOREclu+hKsSzZtf0ypL
	 rvGL59DXJyFGhY4vC/s4WzWteNit8je8JsStkjki4v5x7KBCCxYrZVFkKmvr50hAVX
	 mdItsRw/IuBRldz2NKI4bXIbJxXHm6dL2uAX5UAmu6gLHX8HHpzUKWH/cu+xdP5Cyd
	 qYM6ZlE/lAWOAx7biGg9twvNslfLOlX76BWdxakIN3YIxuVYucz1JDhiThX0zU9Utx
	 AN/71qJi3I4nUQo6faZvaS8sECwJp9ZW5b2qkDI7UcCODPrVcQtf8UguSWIU0eu93I
	 RSA1KpUZ7M3Iw==
Message-ID: <sashiko-outbox-252814@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] iio: light: add ams OSRAM TCS3430 XYZ and
 ambient light sensor driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Robert Ijtsma" <robertijtsma@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261206-iio-tcs3430-v5-2-2b7a3318913a@gmail.com>
References: <20261206-iio-tcs3430-v5-0-2b7a3318913a@gmail.com>
 <20261206-iio-tcs3430-v5-2-2b7a3318913a@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 19:51:19 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] iio: tcs3430: missing regmap access tables cause unsafe
  regcache_sync()
- [Medium] iio: tcs3430: partial I2C write failures desync gain/itime
  state and regcache
--

commit d69a25efc6839706400203a3cf4f99ee4eb010e4
Author: Robert Ijtsma <robertijtsma@gmail.com>

iio: light: add ams OSRAM TCS3430 XYZ and ambient light sensor driver

This commit adds an IIO driver for the ams OSRAM TCS3430 ambient light and
CIE 1931 XYZ tristimulus color sensor over I2C, using regmap and the IIO
GTS helper for scale and integration time control.

> diff --git a/drivers/iio/light/tcs3430.c b/drivers/iio/light/tcs3430.c
> new file mode 100644
> index 0000000000000..d0bac19696b45
> --- /dev/null
> +++ b/drivers/iio/light/tcs3430.c

[ ... ]

> +static const struct regmap_config tcs3430_regmap_config =3D {
> +	.name =3D "tcs3430",
> +	.reg_bits =3D 8,
> +	.val_bits =3D 8,
> +	.max_register =3D TCS3430_REG_INTENAB,
> +	.volatile_table =3D &tcs3430_volatile_table,
> +	.cache_type =3D REGCACHE_MAPLE,
> +};

[Severity: Medium]
Can omitting rd_table and wr_table here cause regcache_sync() on resume
to write unmapped and reserved registers?

Without readable or writeable tables, regmap treats every address from
0x00 through 0xdd as readable and writeable.  Reading the regmap debugfs
registers file then populates REGCACHE_MAPLE with unmapped (0x00..0x7f),
read-only, and reserved addresses outside 0x92..0x9b.

When tcs3430_resume() later marks the cache dirty and calls
regcache_sync(), regmap writes all of those cached addresses back to the
sensor.  That can corrupt reserved state or fail on the I2C bus, leaving
the regmap stuck in cache_only mode.

Adding explicit rd_table and wr_table ranges, or calling
tcs3430_init_hw() on resume instead of using REGCACHE_MAPLE, would avoid
this.

[ ... ]

> +static int tcs3430_apply_gain(struct tcs3430_data *data, u8 gain_sel)
> +{
> +	struct regmap *map =3D data->regmap;
> +	u8 cfg1, cfg2;
> +	int ret;
> +
> +	if (gain_sel =3D=3D 4) {
> +		cfg1 =3D FIELD_PREP(TCS3430_CFG1_AGAIN_MASK, 3);
> +		cfg2 =3D TCS3430_CFG2_DEFAULT | TCS3430_CFG2_HGAIN;
> +	} else {
> +		cfg1 =3D FIELD_PREP(TCS3430_CFG1_AGAIN_MASK, gain_sel);
> +		cfg2 =3D TCS3430_CFG2_DEFAULT;
> +	}
> +
> +	ret =3D regmap_write(map, TCS3430_REG_CFG1, cfg1);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_write(map, TCS3430_REG_CFG2, cfg2);
> +	if (ret)
> +		return ret;
> +
> +	data->gain_sel =3D gain_sel;
> +
> +	return 0;
> +}
> +
> +static int tcs3430_apply_itime(struct tcs3430_data *data, u8 atime)
> +{
> +	int ret;
> +
> +	ret =3D regmap_write(data->regmap, TCS3430_REG_ATIME, atime);
> +	if (ret)
> +		return ret;
> +
> +	data->atime =3D atime;
> +
> +	return 0;
> +}

[Severity: Medium]
Does a failed I2C write in tcs3430_apply_gain() leave hardware, regcache,
and data->gain_sel out of sync?

If the write to TCS3430_REG_CFG1 succeeds and the write to
TCS3430_REG_CFG2 fails, CFG1 is not rolled back while data->gain_sel
retains the old value.  Changing from 16x to 128x then leaves the sensor
at 64x while tcs3430_read_raw() keeps reporting the 16x scale.

Even if the first write fails in tcs3430_apply_gain() or
tcs3430_apply_itime(), _regmap_write() updates REGCACHE_MAPLE before
calling map->reg_write().  A later regcache_sync() in tcs3430_resume()
then replays the failed value while software state keeps the old setting.

Similarly, tcs3430_set_scale() and tcs3430_set_itime() leave ATIME and
data->atime modified if tcs3430_apply_gain() fails after
tcs3430_apply_itime() succeeds.

Finally, stepping down from 128x gain writes CFG1 before clearing
TCS3430_CFG2_HGAIN in CFG2, transiently leaving the active sensor with
AGAIN < 3 and HGAIN set; clearing HGAIN first avoids that intermediate
state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-iio-tcs343=
0-v5-0-2b7a3318913a@gmail.com?part=3D2
