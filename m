Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201940;
	b=J9FLdnFDr7zMIQIP/sxs2E592BnwkL/UjEhp6WD8QdL9zBSBaruyYjzyLH/G33e3HX09
	 ICQYtoJwBQt0M5y3rCo5HZM9OmNx750Z/XDMmBrYQFxDGKtKaSQpmV6rPUDAjnoBAWgZY
	 lCvBsgvk/OQdQQho6HBiVsUvAGDd+LQYzjU+e58Jl+ZYrmg6df+NgzfxBOYQZh2uBYOWy
	 u/d8nH2CR9BhdTMWhoh3M2lxMU5dzvDkwKaAwA/CdbBLftZrYxTFV89NEnBiZh1+e85zJ
	 b9U6Tz59ORwtOMSpRzNMvMaqUIz95mM8Gk8oC2Lf5r3HRXCT0zj/bjGAYSDrG5hCglw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201940;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cTzFTHez4bBgv1MGZ41p8PClOlDkSbEohdc3a5FxCG8=;
	b=asbBpfkv7lOXnb8m/tSGgqJtmDZlyApEwklGwNvB+0QKJRP3Tn1QD5MIQhVC9gx8A3ig
	 X7gOR6aW+Bse/TiJmaO8/AKC5OkMxHo6Du9Xu7h6NV1IZDrl6H16uPjVvDfjbxHp/JvBA
	 0dmPHDcnPvlf0OkuSou0u1cSS+5v+BkZsZ1lajx3RHvNl4Ke+3exI3e2+YaCm3V+y/90X
	 hDnJwJQRQ2b31IMR+heiV2PpfpzFl+6+F6P9up+sXyqtto0EDCsvSh+tZBo2LGQGJV0tl
	 EvfI6bVfxHFW7uFfaj7SELKO9rdiG2XGyIg38p1+XdAcgayHIcWz6aP64Tk9LBn5Z0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JWqwJlwd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B659B606A31A
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 12:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JWqwJlwd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 681491F000DA;
	Fri, 25 Dec 2026 12:32:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798201940;
	bh=cTzFTHez4bBgv1MGZ41p8PClOlDkSbEohdc3a5FxCG8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JWqwJlwdobOdqDTu7aO00A3h7DgX1/LYlCQKDykWJMbSY/IJXtrAhAD6LcJaBLfVA
	 iHTgni+TC+538esDf0SGxFa4wXD7EP0BJHSYeol03fPUAJPxLBhyZyVxPCNCD7j7xQ
	 X2bWqPPb3zLLjPCbKjeN18dC4P5iRNFLwDrbvYGH0LK0a+Ia1psdmWjiE7YU8AhVtC
	 A725Zu1wI96z6hs63FhI2vXr1qvVe/d40grRvNd+C29/fu7IbE4T6dWy9zt5CW7iRy
	 /bwJvA+tgAyTUYpLWZVcPfGN6C9UE8rThCwNCmPmUr8zVM7lzPWO4XEtLZWN5gNkaR
	 UvGwgOMP6LHSQ==
Message-ID: <sashiko-outbox-288224@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] iio: imu: Add initial support for Bosch BMI423
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhang Zichun" <zichun.zhang.dev@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225122054.64442-1-zichun.zhang.dev@gmail.com>
References: <20261225121641.64137-1-zichun.zhang.dev@gmail.com>
 <20261225122054.64442-1-zichun.zhang.dev@gmail.com>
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
Date: Fri, 25 Dec 2026 12:32:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] iio: imu: bmi423: missing vdd/vddio regulator enable in
  bmi423_core_probe()
- [Low] iio: bmi423: invalid sample check before sign extension in
  bmi423_get_data()
--

commit 14934812a4809df6f98c911dd5dcf34bbdc35622
Author: Zhang Zichun <zichun.zhang.dev@gmail.com>

iio: imu: Add initial support for Bosch BMI423

This commit adds initial IIO core and I2C driver support for the Bosch
BMI423 6-axis IMU, exposing raw accelerometer and gyroscope readings with
fixed scale values.

> diff --git a/drivers/iio/imu/bmi423/bmi423_core.c b/drivers/iio/imu/bmi42=
3/bmi423_core.c
> new file mode 100644
> index 0000000000000..e0efcacc23bb3
> --- /dev/null
> +++ b/drivers/iio/imu/bmi423/bmi423_core.c
> @@ -0,0 +1,276 @@

[ ... ]

> +#define BMI423_INVALID_SAMPLE			0xff800000

[ ... ]

> +	ret =3D regmap_raw_read(data->regmap, reg, &raw, sizeof(raw));
> +	if (ret)
> +		return ret;
> +	if (raw =3D=3D cpu_to_le32(BMI423_INVALID_SAMPLE))
> +		return -EAGAIN;
> +	*val =3D sign_extend32(le32_to_cpu(raw), 23);

[Severity: Low]
Should bmi423_get_data() sign-extend the 24-bit sample before checking
for BMI423_INVALID_SAMPLE?

The check compares all 32 raw bits against 0xff800000, while
sign_extend32() treats bits 31..24 as outside the 24-bit sample.  If the
upper byte is zero-padded or holds reserved bits, an invalid 24-bit sample
(0x800000) misses the -EAGAIN check and is reported as -8388608.

Sign-extending first and comparing against (s32)BMI423_INVALID_SAMPLE
handles both encodings.

[ ... ]

> +int bmi423_core_probe(struct device *dev, struct regmap *regmap)
> +{
> +	struct iio_dev *indio_dev;
> +	struct bmi423_data *data;
> +	int ret;
> +
> +	indio_dev =3D devm_iio_device_alloc(dev, sizeof(*data));
> +	if (!indio_dev)
> +		return -ENOMEM;
> +
> +	data =3D iio_priv(indio_dev);
> +	data->regmap =3D regmap;
> +
> +	ret =3D bmi423_init(data);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Init failed\n");
> +
> +	ret =3D devm_add_action_or_reset(dev, bmi423_disable, data);

[Severity: High]
Does bmi423_core_probe() need to enable the vdd and vddio regulators
before calling bmi423_init()?

Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml (updated in
commit "dt-bindings: iio: imu: bmi323: Add Bosch BMI423") requires both
vdd-supply and vddio-supply.  On platforms where those supplies are
switchable, bmi423_init() talks to an unpowered chip and fails probe.

Calling devm_regulator_bulk_get_enable() for vdd and vddio before
bmi423_init() and devm_add_action_or_reset() would match bmi323_core.c
and keep the chip powered until bmi423_disable() runs on teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225121641.6413=
7-1-zichun.zhang.dev@gmail.com?part=3D2
