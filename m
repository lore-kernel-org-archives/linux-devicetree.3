Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001446;
	b=Y26/ufbj966wMmo8hWspQsST0wfEgOaMfvgXyime63/26QsT/1Y9bTZEn4lGpHbTPOH0
	 oRSfUUPb7rh5ZpKyMn+BahUnqbXHCj7ow8vO1lp7qgxuvNVquG+HDSnWdt6wzC4rmvRrN
	 UpG+DGPSacbcw5KdKHehSmIK7DM8t6yPiWbKyIlNTqpEFD812EFUF8gx85ynpQp6GnY4z
	 4a5SEbzqV4zk43CPh0yvl/N1yAg6BLYjKf2fupRnysH12FAuaTNh8urGcpu1owVrOGWuf
	 rZQ7Qyx5y7U2fuVsEvX5Ycup4oh6veM3GkemO+kgWacia4aCqyxurfEl4txaLqywxjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001446;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rUmIOdBLx/nX5wascZiv7xGyuJsZ1/aBs/okOGQvsIY=;
	b=BoMv0k4cm+wHZO09VTl8m9wclxIks0ChypSbzmhNz/W0ovjguJMLS4124Ox+437C5JVT
	 4RDRMTR3aweBrC1g1Z1kgrJeHnewtAHZxF61mfChT3XcN0Od3Ssg0RMgPl323NopEkndA
	 hQ4abht3v7GncTTWfBEI/GxpCy8EYnIA5Vnm00ytrxATyPv8jRtha7Xwjt+dHS/INymt2
	 f1cyU8Vvcsyi2TREhTcjM3SbeqvL+8CePRYVqzJ5EiyeKzbsSvYpaVB6jSZuY2Mpn+ERK
	 Ab0wBjbb/X9NJbmyWKlNAS7GUJqXL6AFe6dF1hDulwH2FWBlImN9CcYHLg5xGqp0Dig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWHRf71Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FEDA606A686
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:04:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWHRf71Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5DC21F01565;
	Fri, 11 Dec 2026 15:04:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797001446;
	bh=rUmIOdBLx/nX5wascZiv7xGyuJsZ1/aBs/okOGQvsIY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZWHRf71Y7Y7udPOMJZUCBSrf4Ri6q/F6JEx5KOirO/3Pxdii4ppHEYd2LV0zfx+/5
	 33ZNZ+ZUCI1ELSkd9LG0kk+JuBBXiyPKQLB3y6xybY7hvGfc9+KNbbjVUqQ6EPFsMo
	 FQQj1mFQcmSYbzoCdq0iDUblpVEMo4q9GIc5AM8F06DBfYCmo2lbblUdvBB0zRhNil
	 KsPOHuIKQ4YwRhwRh/okm55d6BddJvkPw3TXHrtDYxVEf+N/3ycHQYd6xFnFCNVVFo
	 HW1FbC0u16q8c4tbGeNsK7hw0QEWRCoCGg2iXc/wVZr078qE7K0NYZ8tlMTZ6Fzcp4
	 hvEQko02iREAA==
Message-ID: <sashiko-outbox-263769@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] iio: adc: ad5940: add driver for AD5940/AD5941
Reply-To: sashiko-reviews@lists.linux.dev
To: "John Erasmus Mari Geronimo" <johnerasmusmari.geronimo@analog.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211142812.852-3-johnerasmusmari.geronimo@analog.com>
References: <20261211142812.852-1-johnerasmusmari.geronimo@analog.com>
 <20261211142812.852-3-johnerasmusmari.geronimo@analog.com>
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
Date: Fri, 11 Dec 2026 15:04:05 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] iio: adc: ad5940: missing synchronize_irq() on timeout in
  ad5940_scan_direct()
- [Medium] iio: adc: ad5940: missing GP0CON setup for gpio0 in
  ad5940_config_int_io()
- [Medium] iio: adc: ad5940: reset GPIO deasserted before supplies in
  ad5940_probe()
- [Low] iio: adc: ad5940: probe-only bitmap kept for device lifetime via
  devm
--

commit 54372d5be3c773ff758bcca1ac5d1eeb930c7131
Author: Song Qiang <songqiang1304521@gmail.com>

iio: adc: ad5940: add driver for AD5940/AD5941

This commit adds an IIO ADC driver for the Analog Devices AD5940 and AD5941
analog front ends, supporting single conversions over SPI via a custom
regmap bus and devicetree-described differential channels.

Link: https://www.analog.com/media/en/technical-documentation/data-sheets/a=
d5940-5941.pdf

> diff --git a/drivers/iio/adc/ad5940.c b/drivers/iio/adc/ad5940.c
> new file mode 100644
> index 0000000000000..a5cc6e38a647e
> --- /dev/null
> +++ b/drivers/iio/adc/ad5940.c
> @@ -0,0 +1,745 @@

[ ... ]

> +static int ad5940_scan_direct(struct ad5940_state *st, u32 mux, int *val)
> +{
> +	unsigned int result;
> +	int ret;
> +
> +	guard(mutex)(&st->lock);
> +
> +	ret =3D regmap_update_bits(st->regmap, AD5940_REG_ADCCON,
> +				 AD5940_ADCCON_MUX_MSK, mux);
> +	if (ret < 0)
> +		return ret;
> +
> +	reinit_completion(&st->complete);
> +	ret =3D regmap_update_bits(st->regmap, AD5940_REG_AFECON,
> +				 AD5940_AFECON_ADCCONV_MSK,
> +				 AD5940_AFECON_ADCCONV_EN);
> +	if (ret < 0)
> +		return ret;
> +
> +	if (!wait_for_completion_timeout(&st->complete,
> +					 msecs_to_jiffies(1000))) {
> +		ad5940_clear_ready(st);
> +		return -ETIMEDOUT;
> +	}

[Severity: Medium]
Can a delayed ad5940_irq_handler() from a timed-out conversion race with the
next ad5940_scan_direct() call?

On timeout, ad5940_scan_direct() clears the interrupt and releases st->lock
without waiting for an already-queued or running IRQ thread to finish:

CPU0                              IRQ thread
ad5940_scan_direct() [chan A]
  wait_for_completion_timeout() =3D=3D 0
  ad5940_clear_ready()
  unlock(&st->lock)
ad5940_scan_direct() [chan B]
  lock(&st->lock)
  regmap_update_bits(ADCCON, B)
  reinit_completion(&st->complete)
  regmap_update_bits(AFECON, EN)
                                  ad5940_irq_handler() [from A]
                                    ad5940_clear_ready() <-- aborts B
                                    complete(&st->complete) <-- early wake
  regmap_read(ADCDAT) <-- stale

Calling synchronize_irq(st->spi->irq) after ad5940_clear_ready() while still
holding st->lock (or requesting the IRQ with IRQF_NO_AUTOEN and enabling it
only around conversions) would prevent a stale IRQ thread from bleeding into
the next conversion.

[ ... ]

> +	seen =3D devm_bitmap_zalloc(dev, st->num_channels, GFP_KERNEL);
> +	if (!seen)
> +		return -ENOMEM;

[Severity: Low]
Does seen need to be allocated with devm_bitmap_zalloc()?

seen is only used inside ad5940_parse_channel_config() to detect duplicate
channel indices, so a devm allocation keeps both the bitmap and its devres
node pinned until driver unbind.  Since linux/bitmap.h and linux/cleanup.h
are already included, allocating it with __free(bitmap) =3D bitmap_zalloc(.=
..)
would free it as soon as this function returns.

[ ... ]

> +static int ad5940_config_int_io(struct ad5940_state *st, u8 int_io)
> +{
> +	int ret =3D 0;
> +
> +	if (int_io =3D=3D 3)
> +		ret =3D regmap_update_bits(st->regmap, AD5940_REG_GP0CON,
> +					 AD5940_GP0CON_3_MSK,
> +					 AD5940_GP0CON_3_INT);
> +	else if (int_io =3D=3D 6)
> +		ret =3D regmap_update_bits(st->regmap, AD5940_REG_GP0CON,
> +					 AD5940_GP0CON_6_MSK,
> +					 AD5940_GP0CON_6_INT);
> +	if (ret < 0)
> +		return ret;
> +
> +	return regmap_write(st->regmap, AD5940_REG_GP0OEN, BIT(int_io));
> +}

[Severity: Medium]
Should ad5940_config_int_io() also program AD5940_REG_GP0CON when int_io is
0?

When reset-gpios is omitted, ad5940_setup() performs no hardware or software
reset, so AD5940_REG_GP0CON bits 1:0 may not hold their power-on reset value
after a warm reboot or prior firmware use.  Without explicitly routing
interrupt controller 0 to gpio0, all ADC conversions on that pin (the only
supported interrupt output on AD5941) will time out with -ETIMEDOUT.

[ ... ]

> +	st->reset_gpio =3D devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_LOW);
> +	if (IS_ERR(st->reset_gpio))
> +		return dev_err_probe(dev, PTR_ERR(st->reset_gpio),
> +				     "Failed to get reset GPIO\n");
> +
> +	trig_type =3D irq_get_trigger_type(spi->irq);
> +	if (trig_type !=3D IRQF_TRIGGER_RISING &&
> +	    trig_type !=3D IRQF_TRIGGER_FALLING)
> +		return dev_err_probe(dev, -EINVAL,
> +				     "Trigger type must be rising or falling\n");
> +
> +	ret =3D devm_regulator_get_enable(dev, "avdd");
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to enable AVDD\n");
> +
> +	/* DVDD must be driven before IOVDD is enabled. */
> +	ret =3D devm_regulator_get_enable(dev, "dvdd");
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to enable DVDD\n");
> +
> +	ret =3D devm_regulator_get_enable(dev, "iovdd");
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to enable IOVDD\n");

[Severity: Medium]
Does requesting the active-low reset GPIO with GPIOD_OUT_LOW before enabling
the regulators drive the physical RESET pin high into an unpowered chip?

Because reset-gpios is active-low, GPIOD_OUT_LOW deasserts reset and drives
the physical line high before avdd, dvdd, and iovdd are enabled, risking
back-powering IOVDD through the ESD clamp before DVDD comes up.  The same
happens in reverse on unbind, since devres disables the regulators before
releasing reset_gpio while RESET is still driven high.

Requesting reset_gpio with GPIOD_OUT_HIGH (asserted, physically low) before
enabling the supplies and asserting it in ad5940_power_down() would keep the
pin low while the rails ramp up and down.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211142812.852-=
1-johnerasmusmari.geronimo@analog.com?part=3D2
