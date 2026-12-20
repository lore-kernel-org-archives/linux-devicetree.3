Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797756010;
	b=ttytywIaJ0bfJHu60aJxDzAoKZuLg4gcZfv6JORcdkIlUi6TBhalEaJMYT6N69ayHm9r
	 gDz2wTYpg/VV7d/HmFarqQG7PC6neAgl/3cf1fDK1vCoNuGuLKOHpe89QIZZZ9pA5DWMp
	 eC2+P0CQY5lep0N5ph8/5p19SfDraY4QnMIGanh+6a311M9SEgYzeA6hIboGuD/fr/s82
	 Z7qKjUq9H5QRnQJewks1RoCp5cEJVTPlYEkmBQPTZQwXiFFWsjMWhr3tUm3rv6LyZmZWq
	 34PTUxk1FABSfo1Upx4T2Au5ZMTNfG6u62W58jPgFFuPHFVbNa1zVvOeeP9T9z2NKdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797756010;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8PWAZjS5GYU7IRGhdwAt1/ef10cXLkqyK/0XXmv0n40=;
	b=t7Zx4PK6EDg3Vpz9KqicGMJCPSuBUv6SsvCXy4y9Q+m/I1/656v/xzqyNQNUhrgAfp9k
	 FlxSbkBwCYMsP31V/Or9fmcuy8zVzPLzZ81q3/QcT8hbG1T384j863XTuJyQz3gECwX6i
	 X8zMOHGl/fjuqE6FEV8TZM3JR8uxqmiLcRNa0zGSD/mWItS5Vz35+gxdq4+o5C/FXQmEq
	 +bjS5C3HMyezNzd7gzeK6Cqr9zBvFbppsO+729tj02AFZMpl1FOiNMfUAemeL+yAX75Uv
	 m+T7S0npcNLMIsPO6UJi5GcXc12Ex8IYY+mGxtLmIyAUwRWdoJZf3qh0nksadhIPixA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n3bsalI7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FCF7606A32F
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 08:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n3bsalI7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A7401F000D9;
	Sun, 20 Dec 2026 08:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797756010;
	bh=8PWAZjS5GYU7IRGhdwAt1/ef10cXLkqyK/0XXmv0n40=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n3bsalI7NnnMtvuKWZt6GGWi0MzQT5+ztxbaCWt1QYxgGehcviCNDQ7FFkkwDOVX0
	 jo5i9xwgVgnSu6H9RciRJZZx9UptD/e0l+rK3wUshhq/uHP/eK9b6RjgQBiXNLfqIF
	 UVP9MjjxNnP18dA2B0u//VSagf6ZIZ7OEc04ZXB4qlC8QDoQmHTt5WzSnwiPBNXUGi
	 SRABjZhDa9fb6aYiTSCdlg+MqVK0kFjogacbpZ3WjXGkLHO2Ix2N1o7IwPZdq7TkmY
	 ou7imBIya3NAPIjYMRR/72oTMx9dKoC/eeimaK4czcUIJXNZxkIT9ql5h1Fc8WO/W/
	 xImey5i69YQjw==
Message-ID: <sashiko-outbox-280165@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/3] iio: adc: add NXP PCF8591 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miao Tianzhong" <3514767322@qq.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261220-iio-pcf8591-v1-v4-2-5be1c0a301c9@qq.com>
References: <20261220-iio-pcf8591-v1-v4-0-5be1c0a301c9@qq.com>
 <20261220-iio-pcf8591-v1-v4-2-5be1c0a301c9@qq.com>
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
Date: Sun, 20 Dec 2026 08:40:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iio: adc: pcf8591: external OSC clock enabled before VDD in
  pcf8591_probe()
--

commit ac61322890956c24721b763fc3541fb070e785c1
Author: Miao Tianzhong <3514767322@qq.com>

iio: adc: add NXP PCF8591 driver

This commit adds an IIO driver for the NXP PCF8591 8-bit ADC/DAC over
I2C, exposing its single-ended and differential input channels along with
the analog output channel.

> diff --git a/drivers/iio/adc/pcf8591-adc.c b/drivers/iio/adc/pcf8591-adc.c
> new file mode 100644
> index 0000000000000..6067c3f01b25a
> --- /dev/null
> +++ b/drivers/iio/adc/pcf8591-adc.c
> @@ -0,0 +1,367 @@

[ ... ]

> +static int pcf8591_probe(struct i2c_client *client)
> +{

[ ... ]

> +	ret =3D PTR_ERR_OR_ZERO(devm_clk_get_optional_enabled(dev, NULL));
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to enable clock\n");
> +
> +	ret =3D devm_regulator_get_enable(dev, "vdd");
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to enable vdd supply\n");

[Severity: Medium]
Should vdd-supply be enabled before the external OSC clock?

Enabling the clock first drives the OSC pin before VDD is up, and LIFO
devres teardown disables vdd-supply while the clock is still running. On
boards with a switchable VDD regulator and a gated OSC clock, this drives
an unpowered CMOS input and risks ESD clamp back-powering or reset issues.

Calling devm_clk_get_optional_enabled() after
devm_regulator_get_enable(dev, "vdd") keeps VDD on while the clock runs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-iio-pcf859=
1-v1-v4-0-5be1c0a301c9@qq.com?part=3D2
