Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375458;
	b=2UUoIBcY5W+JuEKkd3zdPTNK4W7apDU6hJ9uuNxdyi93m9K2R1n3TBH/O+mYIcbZRnIA
	 5k9pWsE0rsMeqX7qwcq52DQsqwRfn3C46skgCqgk6dEzRuw8toklsY3zAoVaOP2sGLX0r
	 J+y1Hic5smKSVUiZWaNc7bDOMYJMWrCOvf9ZDQZ9NtAkDdBRoftmNn5+pbGy3242IwkZl
	 Rm7POJjfbCAdlaCJl1GPcU+d+Cft7+s5OCY+WuCZz3UVIHGsSxCyCr6IQLrYwS54IYMbP
	 qxyrEjIhvhJVrqcxy7GlDrglijgQF2/qS1tlAwE1+yH/CR+GOldcFfCh8znT77gz81A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375458;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=FVfKujGRaQIucF+lTHJg7g8YMDle9C3P/4c3H1u18Gs=;
	b=fDqt4ugrFZjY7HFVHmmsY+Gp5zvr3pHhUeYIMUq7bg2o3OLIgUKeMF08rO84Ibal5z9j
	 D2BDMJkYC1Wtabtx6B7g3hX1Slagx5H5wPDpe3vVqGbCoOd5dK3OwAbjbrvy3mBqqFhn8
	 y8v9r53VHohnb8Ol9Y+Vrmd58XqBeHii7UkczrKRj7CwSgnjzthnyuPu2l3tj2gZJxOoi
	 LcEDfXfLhHPRUtQ7xJnlyvEdZQWauGzCjgpzDWtBASselutcl60uybCGuCXI3bTsikGoX
	 ijLtwhEI7bz55p4272/y/STmTM3etr3az/LyiXFKLi257g1QvDpcyoNUNxDcYNyyaWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y5WncLPD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F594606A32C
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 09:10:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y5WncLPD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 586CB1F000C2;
	Fri,  4 Dec 2026 09:10:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796375457;
	bh=FVfKujGRaQIucF+lTHJg7g8YMDle9C3P/4c3H1u18Gs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y5WncLPDMMwJkOpPh2d5+2Oa+2pqW4gdXfjsdRD9Xltt+ORCe6nzbwj3FtxscTajN
	 BRamz2bBOqtmVUSH3obMruoUEcppasPelJSCYLYgAe1Po5rJFPiMEJunMZDkGj+6r/
	 vrUBNS1UumhuSPiswTHBDBSG0Bq4AInpmK64n8M2Ds6FzWpYQyKVj02KfuvUDG8u1g
	 zYVNXiSGS8j0bJquXl0kdUZ4a4uZPqUczNABBnMnPxZMvnCGl6Y0K1teMmFOBYtwKl
	 zTmlymT5u9iV4o3IC8U52oX++ks5Dm9mPQ3pxvWJ20D+TIkUVdYScXNptr0Ng9ywST
	 jTqOE55Z8YKLw==
Message-ID: <sashiko-outbox-249468@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v1 2/2] iio: imu: Add driver for QST QMI8658C
Reply-To: sashiko-reviews@lists.linux.dev
To: NanamiKite <nanami@yosoro.hk>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <tencent_9200994207A2F601959504D19340EC540707@qq.com>
References: <20261204085504.184447-1-nanami@yosoro.hk>
 <tencent_9200994207A2F601959504D19340EC540707@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 09:10:56 +0000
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
- [Medium] iio: qmi8658: missing POR delay after regulator enable in
  qmi8658_probe()
- [Low] iio: imu: use named initializer in qmi8658_id table
--

commit a4708c7236bed9810ccaa2f7196cc6b1724f4a55
Author: NanamiKite <nanami@yosoro.hk>

iio: imu: Add driver for QST QMI8658C

This commit adds an I2C IIO driver for the QST QMI8658C 6-axis IMU,
supporting 3-axis accelerometer, 3-axis gyroscope, and die temperature
reads along with scale, 6DOF ODR configuration, and mount-matrix support.

> diff --git a/drivers/iio/imu/qmi8658.c b/drivers/iio/imu/qmi8658.c
> new file mode 100644
> index 0000000000000..6ccb67dcf7859
> --- /dev/null
> +++ b/drivers/iio/imu/qmi8658.c

[ ... ]

> +	ret =3D devm_regulator_bulk_get_enable(dev,
> +					     ARRAY_SIZE(qmi8658_regulators),
> +					     qmi8658_regulators);
> +	if (ret)
> +		return dev_err_probe(dev, ret,
> +				     "Failed to enable regulators\n");
> +
> +	ret =3D qmi8658_chip_init(data);

[Severity: Medium]
Does qmi8658_probe() need a power-on reset settling delay after enabling
the regulators before calling qmi8658_chip_init()?

devm_regulator_bulk_get_enable() only waits for each regulator's own
voltage ramp time, not the sensor's internal power-on reset latency.
qmi8658_chip_init() immediately reads QMI8658_REG_WHO_AM_I with no delay
or retry, so on boards with switched vdd or vddio supplies the first I2C
transfer can NACK or return an invalid ID and fail probe.

[ ... ]

> +static const struct i2c_device_id qmi8658_id[] =3D {
> +	{ "qmi8658c" },
> +	{ }
> +};

[Severity: Low]
New struct i2c_device_id entries should use named initializers per I2C
subsystem conventions, i.e. { .name =3D "qmi8658c" }.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_022CC05CE10=
211C280F48ABCE864A0552A06@qq.com?part=3D2
