Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003496;
	b=2rlMTP3JR/JndTxH7t5fnmAZaLWjVgwCSqKcxhPFGkmNeMmI53u0OWApFYGdYTV/r2cm
	 ONSexwdE83uyp6WyDv0VcpPtSZUY547VNGjxQX+HxXuclUvJtk8wh1NOG/M7mAcffhqT2
	 zcLXuLab1945JZe0YjLGw8WK3O6E7rI1C2WR963kUQ/Q5o8Qjs2q4rPVKqwZ+VNAqrxFj
	 E+vw7up4/KxBdVO4h5p9RJn9OI0w2HACMVH0UKIU3YSy+077qWq9mWTcCVbN9AHYpfLtG
	 APm/fzSh5br12w8ZmQKdEtMDRxIHa/tyg9fAPeioB3+rSig0Zv6OO7KLxodQ+KtW10Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003496;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cuYbTWZPHicRFRK+AmbkCdQgpSwNA8arq+H4ymnywGg=;
	b=w+9qRa38h0Yhjeuxu5Dq3KAzZoiD5YjTibZaaOKTFjmhctDZ2PSBBB0LcgOCu4v9ATYg
	 ls3N5iwQAWWMiVlVROSb4SzeDmzZZ5tFVXb3crh1H3GNy5pzLfHLaflYmVub3nxBvXlXm
	 no/PN9X9N1ds+tQfe5/Gd5Vhe9/ckoGt3XK/kwqdASL+OI55e/+I6q1+TdJX3OoyU0eln
	 GEC1RvWqP2KGMT1tfny8SD2SF1mKzG1qRviMFdbjzwA1xchDUs4kmlMo+QU/Sd5Ioj1H4
	 4K/g0o7cATd68bQvby2Cgv/BvzxlXoM29wARIcpT+4jQO9a4OxUcB80P4W0mHyKc0iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LypVEB2J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E5C2606A335
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:38:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LypVEB2J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 905251F01565;
	Fri, 11 Dec 2026 15:38:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003495;
	bh=cuYbTWZPHicRFRK+AmbkCdQgpSwNA8arq+H4ymnywGg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LypVEB2J9tGEx7DqAt5KcKcQiRR9Tnmwb8tEozUr5NOvTAYt/4i4D4fVcMgYEIP6I
	 PZuyIc2KQE8w+I+UswJQG5MTkGeiJHl3HTejloW3IMA4ptf3EjKA7/GMZvnQPWOgMN
	 68AdseX+J3qpFmzRTN1qPjG6/jGqyx0dPhVzFGwEe2VbGxEX4Sel3SzGZobSMRxMKa
	 cSksZuYQTsMz0FLNGYGs/kTNcIypkz2+R7oMSrGYC7tPToRLqn8rgPdnG2BqRtGgu+
	 vzM2NGm10ldDI0AUVfRZXD4c+nrY9dVBLr+WPis0QrZQ6iHAi56IZTSKanTT7S3uGg
	 47bXxjZPWLQlA==
Message-ID: <sashiko-outbox-263840@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] iio: adc: add NXP PCF8591 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miao Tianzhong" <3514767322@qq.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-iio-pcf8591-v1-v2-2-803462724b7a@qq.com>
References: <20261211-iio-pcf8591-v1-v2-0-803462724b7a@qq.com>
 <20261211-iio-pcf8591-v1-v2-2-803462724b7a@qq.com>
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
Date: Fri, 11 Dec 2026 15:38:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iio: adc: pcf8591: pcf8591_probe() ignores optional DT clocks
  property
--

commit e8c21d56c735f7df4123698d670db0f082209e7d
Author: Miao Tianzhong <3514767322@qq.com>

iio: adc: add NXP PCF8591 driver

This commit adds an IIO driver for the NXP PCF8591 4-channel 8-bit ADC and
1-channel 8-bit DAC over I2C, exposing single-ended and differential input
channels along with the analog output channel and its powerdown attribute.

> diff --git a/drivers/iio/adc/pcf8591-adc.c b/drivers/iio/adc/pcf8591-adc.c
> new file mode 100644
> index 0000000000000..2317e7fea9853
> --- /dev/null
> +++ b/drivers/iio/adc/pcf8591-adc.c

[ ... ]

> +static int pcf8591_probe(struct i2c_client *client)
> +{

[ ... ]

> +	ret =3D devm_regulator_get_enable_optional(dev, "vdd");
> +	if (ret < 0 && ret !=3D -ENODEV)
> +		return dev_err_probe(dev, ret, "failed to enable vdd supply\n");
> +
> +	ret =3D devm_regulator_get_enable_read_voltage(dev, "vref");
> +	if (ret < 0 && ret !=3D -ENODEV)
> +		return dev_err_probe(dev, ret, "failed to get vref voltage\n");

[Severity: Medium]
Should pcf8591_probe() request and enable the optional external oscillator
clock documented in commit "dt-bindings: iio: adc: add NXP PCF8591"?

On boards where the EXT pin is tied high and OSC is driven by a
software-controlled clock via the devicetree clocks property, the clock is
never enabled (and clk_disable_unused() may gate it off), so ADC conversions
and DAC auto-refresh fail and -EPROBE_DEFER from the clock provider is lost.

Calling devm_clk_get_optional_enabled(dev, NULL) and checking the result
with dev_err_probe() would cover this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-iio-pcf859=
1-v1-v2-0-803462724b7a@qq.com?part=3D2
