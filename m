Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797571520;
	b=kY+PZg+Y8dZgCQ4K1lwwjRkD5JUMGWBjzK/R1vzbVpTk2PQymbWOENppycXeZlI6n3ka
	 3/nD0rQ3+XJpofOmrPR+BbSBBJKTJo3TC8Qy8iRBEVxfyUk9DOrr4n2pDROwBkWbWvm03
	 lPQBok8nykjxSDxsRTlKTjGlsPCBt2/F1E/Pc6xKwKoU8Us9u2ni0fbahFoWadCrb15BH
	 c1KCTMEj5Abz0Bftsgtn/zG2lwwqnvX13bEoFp01qAQEWB7F6yQ36AMkOwsIzeUSN+/aY
	 wtPjGQnWlJm/g8qhuUks4bIMST1PUgnJC7kKgA0ILnye3sH/OLaYedQLCuuh/FpwNVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571520;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8KDImHW/xqL/qWfjOHaSdcSTYEK5k91MN/7htUo9FQU=;
	b=punZFCvY1ETSRuHVfrHJ4PsbwjeIlyQ+tv0uGprbw3ySy4egmVB2Ev78DnCfT64RwaqH
	 O80B1Z/Pug4ikPRMjvKiBfwLSoZW5awXEk+ICNx8rrsoykRHe1VcZDOErJ2FcY9iSQNGk
	 BLGVoomxLGJS7yweiqcBNjx+Y7/08BjfE5ZFGF6th+sPv5ga73WgPhvuVM2KNtyb7yyt6
	 w/+OzISKS321a8iOEVHDZI2P0VL3JF1LA4+M6wdcYsEpW2dl3dzZJ6oiMq6aOUOb9CLCY
	 GmR6Kk9bMGtpbbR84S7aruKtaJPOaIOUoS2rzesaWKinzZtoXKNMk4iZyfUoLnawl9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X1ORzVOQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F8B606A332
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 05:25:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X1ORzVOQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E16211F000D9;
	Fri, 18 Dec 2026 05:25:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797571520;
	bh=8KDImHW/xqL/qWfjOHaSdcSTYEK5k91MN/7htUo9FQU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X1ORzVOQdvicZVxcDeeOtJVLBhu/VRqW4pRw+xaWKs66jcj0hne/ziswz26ufcgUn
	 DX0Y7q1LtFYdoQQsz1a/bTGi9zC70cOM28U3bq5xH9xFJPh2ZVYmP4+GYFu/01VlZZ
	 8jhue5K+oJEzAb3ebAe+DEllhfyKY7h0xxxNd62WJnEu5IHQB2iZD25rrredKVBS4k
	 fraJfjaPIafYxaYjD7x0BHHRHjDPWGrvRvgw6TuCto37KK/J8r1BoMVPV/bAxDCGIl
	 OSNXGG/TQmFmASVigDmz/EG+PzjfmdIKtA55p9+cX0CWRNmcY062s90hTyU2xiGxbY
	 iyBhWMoDlVY+Q==
Message-ID: <sashiko-outbox-276764@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] iio: imu: Add driver for QST QMI8658C
Reply-To: sashiko-reviews@lists.linux.dev
To: NanamiKite <nanami@yosoro.hk>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-qmi8658-v2-v3-2-9fa5c570c5ac@yosoro.hk>
References: <20261218-qmi8658-v2-v3-0-9fa5c570c5ac@yosoro.hk>
 <20261218-qmi8658-v2-v3-2-9fa5c570c5ac@yosoro.hk>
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
Date: Fri, 18 Dec 2026 05:25:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] iio: imu: qmi8658c_set_samp_freq() lacks CTRL2 rollback on CTRL3
  write error
- [Low] iio: imu: qmi8658c: chip left awake on qmi8658c_chip_init()
  failure
--

commit 7d94abab0d0a32ed23f90bbf63c75d0e726c33f7
Author: NanamiKite <nanami@yosoro.hk>

iio: imu: Add driver for QST QMI8658C

This commit adds an I2C IIO driver for the QST QMI8658C 6-axis IMU,
supporting direct-mode reads for 3-axis accelerometer, 3-axis gyroscope,
and die temperature channels along with scale, shared 6DOF ODR
configuration, and mount-matrix support.

> diff --git a/drivers/iio/imu/qmi8658c.c b/drivers/iio/imu/qmi8658c.c
> new file mode 100644
> index 0000000000000..d897004cd2f11
> --- /dev/null
> +++ b/drivers/iio/imu/qmi8658c.c
> @@ -0,0 +1,658 @@

[ ... ]

> +static int qmi8658c_set_samp_freq(struct qmi8658c_data *data, int val, i=
nt val2)
> +{

[ ... ]

> +	ctrl =3D FIELD_PREP(QMI8658C_CTRL2_ACCEL_FS_MASK, data->accel_fs_idx) |
> +	       FIELD_PREP(QMI8658C_CTRL2_ACCEL_ODR_MASK, odr_field);
> +	ret =3D regmap_write(map, QMI8658C_REG_CTRL2, ctrl);
> +	if (ret)
> +		return ret;
> +
> +	ctrl =3D FIELD_PREP(QMI8658C_CTRL3_GYRO_FS_MASK, data->gyro_fs_idx) |
> +	       FIELD_PREP(QMI8658C_CTRL3_GYRO_ODR_MASK, odr_field);
> +	ret =3D regmap_write(map, QMI8658C_REG_CTRL3, ctrl);
> +	if (ret)
> +		return ret;
> +
> +	data->odr_idx =3D idx;

[Severity: Low]
If the CTRL3 write fails after CTRL2 has been updated, does this leave the
accelerometer and gyroscope running at mismatched ODRs?

Because data->odr_idx is unchanged, CTRL2 stays at the new ODR while CTRL3
and sysfs reads keep the previous ODR until sampling_frequency or
accelerometer scale is written again.  A best-effort write to restore CTRL2
to the previous data->odr_idx on error would keep both sensors in sync.

[ ... ]

> +static int qmi8658c_probe(struct i2c_client *client)
> +{

[ ... ]

> +	ret =3D qmi8658c_chip_init(data);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D devm_add_action_or_reset(dev, qmi8658c_power_down, data);
> +	if (ret)
> +		return ret;

[Severity: Low]
Can a failure inside qmi8658c_chip_init() leave the chip out of Power-Down
mode?

qmi8658c_chip_init() clears QMI8658C_CTRL1_SENSOR_DISABLE before issuing
the soft reset and writing CTRL1, CTRL2, CTRL3, and CTRL7.  If any of those
later writes fails, probe unwinds before devm_add_action_or_reset()
registers qmi8658c_power_down(), leaving the internal oscillator active on
boards with shared or always-on vdd/vddio supplies.

Registering the qmi8658c_power_down() devm action right after clearing
QMI8658C_CTRL1_SENSOR_DISABLE in qmi8658c_chip_init() would restore
Power-Down mode on mid-init failures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-qmi8658-v2=
-v3-0-9fa5c570c5ac@yosoro.hk?part=3D2
