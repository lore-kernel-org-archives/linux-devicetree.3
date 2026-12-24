Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083629;
	b=hUp+T4XiKOr/Yar6AcdXfkDMdanBOd/5eO4MhAWsbbF7o5ZFlgAphltA+VKOO6C4g2i0
	 XLe7syNLJpWEQR73glE7C65HjTGE62eEAYjADSQ2xEzzGZ7EfZBy4MLbV+AWcjWye7HGL
	 AarbbFRXPNuE+4cPngk6uXeV2r95Oak38L7AqOu+fd4Yh0OcEElHtYwFEg1v4iHelAdLl
	 x4IjXQllNmit4bPYVM4CKv648d1cSXxNpbsIuxhVW4qmvb5rJdwbmkV79jemIzfreIn6c
	 sYdiDT/nZFs5jA4KiTD3dPYutZ3Z7+boizgCGzV9+ih2gD9GwBvSNj/RSiTvR+fNHhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083629;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KujvU1elNqNCUl8Lo5C6iEBFNYdZsuMmvyv41oBjbuI=;
	b=NzyT+OgBO+aWkSltLhCtkOFdozxO/YGkl1BJdEKiuZ14g2P7co4Ks7ODm6cP2rVCnoB2
	 Zr8s9dn2wbmebTssU350DfFHWUZoh5jezs/HUeCgaAdzk6x4qbzVApqv4GFplNgeMqZgC
	 OPZFWpwE0x1CyKAcUnscjcC9Kmu0R4c5lRsIk0q2BNHIeZc55Fc09LVd2PDykJgf+/U/S
	 rX+1QkjyLHJEH2MdqGbIXzWbyyKjbr1Ymp6tPwUaK+CLxdbNdosrqQNkAC616jR3ddCw/
	 fR2v88bdj6loJ2PaNZK8J5zAfAhR45jSUtXaor6kxLngKcDYV3otQ14EF8ffr6dS/tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jaMEOohm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E85606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 03:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jaMEOohm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 804ED1F000DA;
	Thu, 24 Dec 2026 03:40:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798083628;
	bh=KujvU1elNqNCUl8Lo5C6iEBFNYdZsuMmvyv41oBjbuI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jaMEOohm8bL/A2oG2aN+PQA5JSUU+2ZLhLCpKZpYTUoDSx91oje3M7NZuydg3WH2U
	 GPfhth/fzn0npabYDi25xZYOelpwWzFYfRy6jS8OpjkUJAw4x3qD/5GvpBDFpOrPnz
	 Ke3psMl6V8mDmqxVVVUR1DkhdKRVcbCJtksi1EaZyxFDPbzhwuYsVjjFhomrlTiwjO
	 532BybPk0GnwjbyyE3sAlfSbexoYSL2shZceHJGI+D5mmTxII2s1iJp1Y80BRXQvVI
	 hHl6hL5fcQN+civ3wHCozxy7z9AlalPJrfaVP5pWgEe6ts8PFsvjQrf936J/Qhnvlg
	 p37Xp2Mf3MWgg==
Message-ID: <sashiko-outbox-286830@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] media: i2c: dw9807-vcm: Add power supplies
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erik Peterson" <emcp@enser.io>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261224-b4-dw9808-v2-3-bd526d8a1176@enser.io>
References: <20261224-b4-dw9808-v2-0-bd526d8a1176@enser.io>
 <20261224-b4-dw9808-v2-3-bd526d8a1176@enser.io>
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
Date: Thu, 24 Dec 2026 03:40:27 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] media: dw9807-vcm: race on current_val between
  dw9807_set_ctrl() and PM
- [Medium] media: dw9807-vcm: stale full_power check in dw9807_probe()
  err_power_off
--

commit 20296d3aa2ef591da2ad06897217b5d2aa7e10cf
Author: Erik Peterson <emcp@enser.io>

media: i2c: dw9807-vcm: Add power supplies

This commit adds vdd and vio regulator handling to dw9807-vcm, enabling them
during resume with a 5 ms settle delay and disabling them on suspend or
resume error.

> diff --git a/drivers/media/i2c/dw9807-vcm.c b/drivers/media/i2c/dw9807-vc=
m.c
> index 840f08d698d26..f4448288b210e 100644
> --- a/drivers/media/i2c/dw9807-vcm.c
> +++ b/drivers/media/i2c/dw9807-vcm.c

[ ... ]

> @@ -232,11 +241,21 @@ static int dw9807_vcm_resume(struct device *dev)
>  	const char tx_data[2] =3D { DW9807_CTL_ADDR, 0x00 };
>  	int ret, val;
> =20
> +	ret =3D regulator_enable(dw9807_dev->vdd);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regulator_enable(dw9807_dev->vio);
> +	if (ret)
> +		goto err_vdd_off;
> +
> +	usleep_range(DW9807_POWER_SETTLE_US, DW9807_POWER_SETTLE_US + 1000);
> +
>  	/* Power on */
>  	ret =3D i2c_master_send(client, tx_data, sizeof(tx_data));
>  	if (ret < 0) {
>  		dev_err(&client->dev, "I2C write CTL fail ret =3D %d\n", ret);
> -		return ret;
> +		goto err_vio_off;
>  	}
> =20
>  	for (val =3D dw9807_dev->current_val % DW9807_CTRL_STEPS;

[Severity: Medium]
Can concurrent VIDIOC_S_CTRL calls race with dw9807_vcm_resume() on
current_val and wrap the 10-bit DAC value to 0?

dw9807_set_ctrl() updates current_val under ctrls_vcm._lock and returns 0
without writing the DAC whenever pm_runtime_get_if_in_use() sees a status
other than RPM_ACTIVE.  The regulator enables and 5 ms settle delay widen
the RPM_RESUMING window, and dw9807_vcm_resume() re-reads current_val on
every loop iteration without holding ctrls_vcm._lock:

CPU0                                CPU1
dw9807_open()
  rpm_resume() -> RPM_RESUMING
    dw9807_vcm_resume()
      val =3D current_val % 16 (0)
      dw9807_set_dac(0)
      usleep_range(...)
                                    dw9807_set_ctrl(1023)
                                      current_val =3D 1023
                                      pm_runtime_get_if_in_use() -> 0
                                      return 0
      val < current_val + 15 (1038)
      ...
      dw9807_set_dac(1024)          <-- wraps to 0

Because dw9807_set_dac() masks data to 10 bits, val =3D 1024 drives the lens
to 0 instead of 1023.  If dw9807_set_ctrl() runs after the ramp loop finish=
es
but before rpm_resume() sets RPM_ACTIVE, the focus update is lost while V4L2
caches the new value; dw9807_vcm_suspend() also reads current_val without
ctrls_vcm._lock.

[ ... ]

> @@ -274,6 +300,16 @@ static int dw9807_probe(struct i2c_client *client)
>  	if (!dw9807_dev)
>  		return -ENOMEM;
> =20
> +	dw9807_dev->vdd =3D devm_regulator_get(&client->dev, "vdd");
> +	if (IS_ERR(dw9807_dev->vdd))
> +		return dev_err_probe(&client->dev, PTR_ERR(dw9807_dev->vdd),
> +				     "failed to get vdd regulator\n");
> +
> +	dw9807_dev->vio =3D devm_regulator_get(&client->dev, "vio");
> +	if (IS_ERR(dw9807_dev->vio))
> +		return dev_err_probe(&client->dev, PTR_ERR(dw9807_dev->vio),
> +				     "failed to get vio regulator\n");
> +
>  	v4l2_i2c_subdev_init(&dw9807_dev->sd, client, &dw9807_ops);
>  	dw9807_dev->sd.flags |=3D V4L2_SUBDEV_FL_HAS_DEVNODE;
>  	dw9807_dev->sd.internal_ops =3D &dw9807_int_ops;

[Severity: Medium]
Can the err_power_off path in dw9807_probe() now leak enabled vdd and vio
regulators or double-disable them?

dw9807_probe() enables runtime PM before v4l2_async_register_subdev(), but
err_power_off checks the stale local full_power flag:

drivers/media/i2c/dw9807-vcm.c:dw9807_probe() {
    ...
err_power_off:
	pm_runtime_disable(&client->dev);
	if (full_power) {
		dw9807_vcm_suspend(&client->dev);
		pm_runtime_set_suspended(&client->dev);
	}
    ...
}

If v4l2_async_register_subdev() exposes the subdev node via
__v4l2_device_register_subdev_nodes() and then fails on a later step while
userspace opens the node, dw9807_open() enables vdd and vio.  With
full_power false, err_power_off skips dw9807_vcm_suspend(), triggering
WARN_ON(regulator->enable_count) in _regulator_put() and leaking the
regulator use count on shared camera supplies.  With full_power true, an
open and close before the failure suspends the device first, and
err_power_off then double-disables vio and vdd.

Checking !pm_runtime_status_suspended(&client->dev) under CONFIG_PM,
matching dw9807_remove(), would keep the regulator counts balanced.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-b4-dw9808-=
v2-0-bd526d8a1176@enser.io?part=3D3
