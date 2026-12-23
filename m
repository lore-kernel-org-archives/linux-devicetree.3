Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993522;
	b=IS4+D83koB0lug2REH8ds0NU7cWvoVtuzXlWO6kXrqkhv7s4GQUaD2z0xIKvWkgsQGSL
	 sO6U+eodqYJcqn2ocvXrAxLg6xWbMyMbhXVex48uton1JuQ7jpJKKKiPd7p9FQMgjRatJ
	 qkZvrDw4T0HZb8Bx91zdoKVjT2wD4/OIz20Xgl4F02RSaDqXn9BxjDG7vUxbuvOrmi7j6
	 2Db/2J1o8jPgxLsRDpLoPcr/yCz4eTkQom1t+/d9xggxHGAJo9kNoDJKNa77zHto7l81L
	 j+ZeI0ezkG8e1I1SM79bdVnj+MhPFI3+q9HVh3btPuJN3leKD1j0CSPX1ValZ2Zb0Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993522;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4M454OoMcj98HEnDQr3kitk56fusPJdoxtAcgn0UAOo=;
	b=DPZYT1Gkbyb0+6RqKVMxND9aV8H6Hbwltt8BxJt/eVuhsdDbRCyhGZZsxz4THFHA+Ypj
	 fuxvS3JMKn9bZBQsrnmPr2DHPdQLpAqQsyEMM/abt1bCmnHYPnrkd0P6A8aoKFpY9KYei
	 WMPL0Vuil08SEUIthrn5ziQxBee6Vs+Hj+C14TvGgKXutmOFJCpyH8fOO/SZE8sOmlEWz
	 pUrmwxi7PQ07V7AvVX3Bk1DYjT0CkosmD5kGbG6Y6331SiZc2y5OnrNRHvg7K2i93xAUx
	 jCvpHJzoHAsGN41hXrIaQjjrQUDsPAwMsEoInsboBhp9BVyT8AhcfkmtwHINSGYg7DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SA/uI2e6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6262606A33C
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 02:38:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SA/uI2e6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52FDC1F000D9;
	Wed, 23 Dec 2026 02:38:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797993522;
	bh=4M454OoMcj98HEnDQr3kitk56fusPJdoxtAcgn0UAOo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SA/uI2e6U4cOGMC5/023cyrRNlAZRqlnbCaZ5DNKMyhxGxi7Bb7X3v306wd1t/65u
	 b+9gH/fM7yUjBcW6i0+cxrFu3rROzlT7JMOhv0pNxdR7eNzOQIoiOneqDqYh0Hq6bD
	 r5HON6t6OfpdUdD752z4qZpTBh5RzOo9AMn/Ju4CamqGv378ouPyhhA6lemgtwlow8
	 ZJLR8UbLGQB9qAWwbvP9PxrNLp3X1pzZV4Sweu79Q39BCUpB7RRixe4I3xj/vvXfnn
	 zRGVkaw1DRbgOge2tMLaReahdElWdi2/ycAaPVe8NxvNu5CL8ItLmfHrvZD9J6zjr2
	 TCKPKcl7uzBNQ==
Message-ID: <sashiko-outbox-285280@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] iio: imu: Add driver for QST QMI8658C
Reply-To: sashiko-reviews@lists.linux.dev
To: "Albert Wong" <nanami@yosoro.hk>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-qmi8658-v2-v4-2-906a33f141f3@yosoro.hk>
References: <20261223-qmi8658-v2-v4-0-906a33f141f3@yosoro.hk>
 <20261223-qmi8658-v2-v4-2-906a33f141f3@yosoro.hk>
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
Date: Wed, 23 Dec 2026 02:38:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] iio: imu: qmi8658c_set_samp_freq() lacks CTRL2 rollback on CTRL3
  write error
--

commit cc04125a698495e1e5d88411a40f590bd920c74f
Author: Albert Wong <nanami@yosoro.hk>

iio: imu: Add driver for QST QMI8658C

This commit adds an I2C IIO driver for the QST QMI8658C 6-axis IMU, support=
ing
direct-mode accelerometer, gyroscope, and temperature reads along with scal=
e,
shared 6DOF ODR configuration, and mount-matrix.

> diff --git a/drivers/iio/imu/qmi8658c.c b/drivers/iio/imu/qmi8658c.c
> new file mode 100644
> index 0000000000000..4efdd1b68d1c1
> --- /dev/null
> +++ b/drivers/iio/imu/qmi8658c.c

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
Can a failed QMI8658C_REG_CTRL3 write leave QMI8658C_REG_CTRL2 out of sync
with QMI8658C_REG_CTRL3 and data->odr_idx?

Returning immediately after QMI8658C_REG_CTRL2 has already been updated
leaves the accelerometer at the new ODR while the gyroscope and cached
data->odr_idx keep the old one.  A best-effort write to restore
QMI8658C_REG_CTRL2 from data->odr_idx on error would keep both sensors and
the cached state consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-qmi8658-v2=
-v4-0-906a33f141f3@yosoro.hk?part=3D2
