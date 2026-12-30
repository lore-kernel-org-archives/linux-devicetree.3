Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620028;
	b=BOT5L/SNAdHiZ/6X+AVrRnrMEV/dVoSBBIT/CIBDO7Ssm8/bZiiTRYEQQF84ooX55Zds
	 kfO28YAPXpN3M6ehRainhpOYgaV+bu4L7ksmADs/YxdBtwOn+rDjOVAhX8DUCmf+FX+Lz
	 bm9HtuqgQ/AbpsR2bGvX3rMT/AKapyO+wqW6+jIMmhlYRXRJ63Yv4AKsDhq33dgnLT+Qc
	 wigUcB99SL8X178aFem673rCSPnEiNZjqh96rYL25SCvR+Ahq240pWQXH8MeCSIIQX7P7
	 oReQfRkemeHGI7wY1a80vhrzkLItg8+s7/FmwmaqOk9PI3nypE3Sv3ieDW3+v4jlh6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620028;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tnL5omhfnnUN8K/rhzK/OjZS6kRD1VAzQfiOpOhHqkY=;
	b=A+4J5a2hBxv+i9PeS8V9dIvkGA6aoZsCOhRpfoiMNkcRY03NkpbZgFUFRxr9YDZHq6zz
	 nRpJR2CriAjHRX8zHKHrebJoRUQ0w2VpibP4sIH3BTBnwX7HagOq78v0NK3T2OxHSgqDZ
	 Of9ajWY9vz1FPD/OvcZEeApiM6et3nX9p5E62uYGdaVNhktVXPJE9XXSY+eCTXOzSRWrY
	 pjeCgpRWZf/UKqRixxwZcIau1CymcPIz+PvXi1Gh20HEZIobLGl/AAH3fdw9yrZI/ThYh
	 xHXxXJ7vr8P6CeYDBaJFdSp2QuZLqz18/OM9jE1Uo0Hvi/vC+aJ2xt5oBA5kSwX+2hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fMe8PTX4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A09DF606A685
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fMe8PTX4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 530D01F000D9;
	Wed, 30 Dec 2026 08:40:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798620028;
	bh=tnL5omhfnnUN8K/rhzK/OjZS6kRD1VAzQfiOpOhHqkY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fMe8PTX4Egg0wqWmLzjAYMpVanVgsefZbOKnn5b9TuCJ7I/kiZNe4YlmMSHXc8pBH
	 YjyyK3kNVul9pjgGaU+ECrnA40aCyP3UVENL7dXxxogrq5wTlZuaSvh1CDcEiabKqI
	 jHriyRzvHXFe8Tit6N2pwrWRuJwBxdB30K9fmYb7uANSwlBzF78kkFe9eX5q9djd4J
	 a5K6sRjEwYK8lfaY0jj8ABa7AHfGyHWZAWhFIMuloXV0oPJUT+FAixzDY1Jrtf7xL5
	 kLzRhFAJF1WeHciXga1obO7mao6tUnHdRY4z+vmqOy+fCSah2Qlq0yjG4Quli92EPD
	 IIaDpQLFOto/A==
Message-ID: <sashiko-outbox-292502@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/12] iio: gyro: bmg160: add INT1/INT2 interrupt pin
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jun Yan" <jerrysteve1101@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230082334.1664618-12-jerrysteve1101@gmail.com>
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
 <20261230082334.1664618-12-jerrysteve1101@gmail.com>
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
Date: Wed, 30 Dec 2026 08:40:27 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] iio: gyro: bmg160: bmg160_core_probe() gates bmg160_get_irq()
  on bus irq > 0
- [Low] iio: gyro: bmg160: bmg160_core_probe() logs dev_err() on
  -EPROBE_DEFER
--

commit f4f109a2901c8b2bdf2de48a8472e6b6f9299154
Author: Jun Yan <jerrysteve1101@gmail.com>

iio: gyro: bmg160: add INT1/INT2 interrupt pin support

This commit adds support for routing BMG160 interrupts to either the INT1
or INT2 pin based on interrupt-names, defaulting to INT1 when no named
interrupt is provided.

> diff --git a/drivers/iio/gyro/bmg160_core.c b/drivers/iio/gyro/bmg160_cor=
e.c
> index aa9966a0c946b..b0e7ca6589353 100644
> --- a/drivers/iio/gyro/bmg160_core.c
> +++ b/drivers/iio/gyro/bmg160_core.c

[ ... ]

> @@ -1061,12 +1083,77 @@ static const struct iio_buffer_setup_ops bmg160_b=
uffer_setup_ops =3D {
>  	.postdisable =3D bmg160_buffer_postdisable,
>  };
> =20
> +static int bmg160_get_irq(struct device *dev, int irq,
> +			  enum bmg160_int_pin *pin)
> +{
> +	int pin_irq;
> +
> +	*pin =3D BMG160_PIN_INT1;
> +
> +	/*
> +	 * Prefer INT1, then INT2.  Without interrupt-names, keep the bus
> +	 * IRQ and default to INT1.
> +	 */
> +	pin_irq =3D fwnode_irq_get_byname(dev_fwnode(dev), "INT1");
> +	if (pin_irq =3D=3D -EPROBE_DEFER)
> +		return pin_irq;
> +	if (pin_irq > 0)
> +		return pin_irq;
> +
> +	pin_irq =3D fwnode_irq_get_byname(dev_fwnode(dev), "INT2");
> +	if (pin_irq =3D=3D -EPROBE_DEFER)
> +		return pin_irq;
> +	if (pin_irq > 0) {
> +		*pin =3D BMG160_PIN_INT2;
> +		return pin_irq;
> +	}
> +
> +	return irq;
> +}

[Severity: Low]
Will bmg160_core_probe() log a spurious error when bmg160_get_irq()
returns -EPROBE_DEFER?

bmg160_trigger_probe() propagates the negative return to
bmg160_core_probe():

drivers/iio/gyro/bmg160_core.c:bmg160_core_probe() {
    ...
	if (irq > 0) {
		ret =3D bmg160_trigger_probe(data, irq);
		if (ret) {
			dev_err(dev, "Error probing trigger\n");
			goto err_trigger_unregister;
		}
	}
    ...
}

When a firmware node lists INT2 first and INT1 second on a not-yet-probed
interrupt controller, the bus layer resolves index 0 (irq > 0) and
bmg160_get_irq() then returns -EPROBE_DEFER for INT1.  Using
dev_err_probe() there would avoid the false error log and record the
deferral reason in devices_deferred.

[ ... ]

>  static int bmg160_trigger_probe(struct bmg160_data *data, int irq)
>  {
>  	struct device *dev =3D regmap_get_device(data->regmap);
>  	struct iio_dev *indio_dev =3D dev_get_drvdata(dev);
>  	int ret;
> =20
> +	irq =3D bmg160_get_irq(dev, irq, &data->int_pin);
> +	if (irq < 0)
> +		return irq;

[Severity: Medium]
Can bmg160_get_irq() be skipped when only INT2 is wired through
interrupts-extended?

In bmg160_core_probe(), bmg160_trigger_probe() is gated on if (irq > 0).
Both i2c_device_probe() and spi_probe() only resolve index 0 (or a named
"irq" on I2C OF) and turn non-defer errors into irq =3D 0.

With interrupts-extended =3D <0>, <&gpio ...> and interrupt-names =3D "INT1=
",
"INT2", index 0 fails so the bus passes irq =3D 0 and bmg160_get_irq() is
never called.  Triggers and motion events are silently not registered, and
any -EPROBE_DEFER from INT2 is lost.

Calling bmg160_get_irq() in bmg160_core_probe() before the if (irq > 0)
check would resolve INT1 or INT2 first while still returning 0 when no
interrupt is configured.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230082334.1664=
618-1-jerrysteve1101@gmail.com?part=3D11
