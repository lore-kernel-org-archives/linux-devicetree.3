Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620044;
	b=xHoYC7fX5a14gZta+nlmhxg3mVbh9StW38sdVBvNvFPwcWF6ZWJhRu7alVXPkacQipEz
	 vMbSZ+zJNSz7aRGssOVEjpt+WwGiWsTA8BkUZO9p9KAy+NEPE3ULkDU24ieeQZ5UA7+6I
	 9fmYFctvLKTUkKu+5ZEntXLSe8/9xdAqe/PLbba+OTQUIwsDcM07m/+F2rsZpXqHLzZZo
	 q6EWTUn1206cayoaP1wKO0movevVqkYV+f0itXIZqZOU2T/ksf3QKzSifqqkbCycdUUhX
	 vwhUzM5CJlcJKeQzP37LxOt7LYcX/pdu5uR47IXuc8Fztnv/s2Sr6QvUMzffJymfmgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620044;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=R0A0GIJVZJQ23Gdlav8jTQAu+Yhl9KRGt62ddDp4xtk=;
	b=lQ7I1q0YCDEfnHP02caWqpavhtO8YoSPfQj6BWCSvzeTS+kod6c9fSziqhJkCCutabEm
	 SIe4uGhcDxXORheNmeZwkDoBfQQSjplni0mF8aEzZohRs9N6XzGfY24cQITYSLpwhGPxu
	 WeQRBFIFEdcWQ657NkoZ1ylx4SudT4EvtyOuLB2lKeKyrpVP6sGOO+Q1Ucvo8/l1qcmrl
	 c6HhBzsih72jPDpTBMb7HNdA+5wYKXMko9EbwaClqPRUpHxkQ0qaFrwcrIo95qXkwgj09
	 qpVCbCRsJJTgk3VIQt3zurBOAtAWeMjdQHyauB7KwsxkgGlTzCEWGS6N1fMNz6xHyHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oISBmQFI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51C7F606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:40:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oISBmQFI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 035C01F000DA;
	Wed, 30 Dec 2026 08:40:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798620044;
	bh=R0A0GIJVZJQ23Gdlav8jTQAu+Yhl9KRGt62ddDp4xtk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oISBmQFI3XFAibMGFkoNaOJDESmEZ2BUQUJh9WbmiqkNPnZrtbvqylttKvzpgb1zg
	 rQZofxJzAaEh6uctrUhi/6WEYynq55ddbQ3v1aMNAT3z8XMwl7tXRQGXNnnwKQvV1Y
	 PZgWy0vXhZlL7ljIVe2s2k465fyx3vf6ebAHfT3wCGHfOJdKNGmP8mRR8/hgYS/UrE
	 CK4lIigQYgJGMhpiiPXr+jH617bNX62A9CghanwG7EQPQ2pGEX/GyvE3LnMjaei431
	 UMM6B8xkbPF7QJQkCG4feVdO2sMmA0jN74pKNF27Kof1CSg6vW2SgkecL4+ZKC3Sgc
	 FLbhqO0YyRUAg==
Message-ID: <sashiko-outbox-292503@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/12] iio: accel: bmi088: support INT1/INT2 interrupt
 pins
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jun Yan" <jerrysteve1101@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230082334.1664618-6-jerrysteve1101@gmail.com>
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
 <20261230082334.1664618-6-jerrysteve1101@gmail.com>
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
Date: Wed, 30 Dec 2026 08:40:43 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] iio: accel: bmi088: bmi088_accel_config_irq() writes IO_CONF
  while suspended
- [Medium] iio: accel: bmi088: bus irq > 0 gate skips named INT2 lookup
  when slot 0 is empty
- [Medium] iio: accel: bmi088: bmi088_accel_get_irq() swallows lookup
  errors and picks INT1
- [Medium] iio: accel: bmi088: external triggered buffer reads sensor
  while powered down
--

commit ccec390e10aea46a65e2534a57f09e81e96cb4bb
Author: Jun Yan <jerrysteve1101@gmail.com>

iio: accel: bmi088: support INT1/INT2 interrupt pins

This commit adds support for selecting either INT1 or INT2 via
interrupt-names, defaulting to INT1, and routes the data-ready interrupt
to the chosen pin.

> diff --git a/drivers/iio/accel/bmi088-accel-core.c b/drivers/iio/accel/bm=
i088-accel-core.c
> index ea4c4acc5eed6..e428c0b52f1b3 100644
> --- a/drivers/iio/accel/bmi088-accel-core.c
> +++ b/drivers/iio/accel/bmi088-accel-core.c

[ ... ]

> @@ -513,22 +526,61 @@ static const unsigned long bmi088_accel_scan_masks[=
] =3D {

[ ... ]

> +static int bmi088_accel_get_irq(struct device *dev, int irq,
> +				enum bmi088_accel_int_pin *pin)
> +{
> +	int pin_irq;
> +
> +	*pin =3D BMI088_ACCEL_PIN_INT1;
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
> +		*pin =3D BMI088_ACCEL_PIN_INT2;
> +		return pin_irq;
> +	}
> +
> +	return irq;
>  }

[Severity: Medium]
Should bmi088_accel_get_irq() propagate lookup errors other than
-EPROBE_DEFER instead of falling back to INT1?

fwnode_irq_get_byname() can fail with errors like -ENOMEM in
fwnode_property_match_string(), or -ENODATA when interrupt-names is
present with an unrecognized entry.  On a board wired only to INT2,
swallowing that error returns the INT2 bus IRQ paired with
BMI088_ACCEL_PIN_INT1, so probe succeeds with INT1 configured instead of
INT2 and data-ready interrupts never arrive.  Propagating unexpected
errors, similar to adxl367_set_int_map_reg(), would avoid silently
misconfiguring the pin.

> =20
>  static int bmi088_accel_config_irq(struct bmi088_accel_data *data)
>  {
> -	unsigned int mask;
> +	struct device *dev =3D regmap_get_device(data->regmap);
> +	unsigned int reg, mask;
> +
> +	dev_dbg(dev, "using interrupt pin %s\n",
> +		bmi088_accel_int_pin_names[data->irq_pin]);
> =20
> -	/* Enable the INT1 output driver, active high push-pull */
> +	reg =3D (data->irq_pin =3D=3D BMI088_ACCEL_PIN_INT1) ?
> +		BMI088_ACCEL_REG_INT1_IO_CONF : BMI088_ACCEL_REG_INT2_IO_CONF;
> +
> +	/* Enable the interrupt output driver, active high push-pull */
>  	mask =3D BMI088_ACCEL_INT1_IO_CONF_BIT_ENABLE_OUT |
>  	       BMI088_ACCEL_INT1_IO_CONF_BIT_LVL;
> =20
> -	return regmap_update_bits(data->regmap, BMI088_ACCEL_REG_INT1_IO_CONF,
> -				  mask, mask);
> +	return regmap_update_bits(data->regmap, reg, mask, mask);
>  }

[Severity: High]
Can bmi088_accel_config_irq() write INT1_IO_CONF or INT2_IO_CONF while
the accelerometer is still suspended?

In bmi088_accel_core_probe(), bmi088_accel_chip_init() resets the sensor
without powering it up, and runtime PM is left suspended before calling
bmi088_accel_trigger_probe() -> bmi088_accel_config_irq().  Writing the
IO configuration register while the chip is in hardware suspend and
runtime-PM suspended can be dropped or fail, while REGCACHE_MAPLE caches
the value and bmi088_accel_config_irq() is never called again, leaving
the interrupt output driver disabled.  Wrapping the access with
pm_runtime_resume_and_get() and pm_runtime_put_autosuspend(), as the
other configuration register accesses do, would wake the sensor first.

> =20
>  static irqreturn_t bmi088_accel_trigger_handler(int irq, void *p)

[Severity: Medium]
Does bmi088_accel_trigger_handler() read stale or invalid samples when
driven by an external trigger?

bmi088_accel_core_probe() registers the triggered buffer with NULL
setup_ops and does not implement validate_trigger, while runtime PM
resume only happens in bmi088_accel_data_rdy_trigger_set_state().  With
an external trigger such as hrtimer or sysfs (the only option on boards
without a wired IRQ), the sensor stays powered down during
regmap_bulk_read().  Adding buffer preenable and postdisable ops to
manage runtime PM, similar to bmg160_buffer_setup_ops, would keep the
chip awake for any trigger.

> @@ -606,6 +658,10 @@ static int bmi088_accel_trigger_probe(struct bmi088_=
accel_data *data,
>  	struct device *dev =3D regmap_get_device(data->regmap);
>  	int ret;
> =20
> +	irq =3D bmi088_accel_get_irq(dev, irq, &data->irq_pin);
> +	if (irq < 0)
> +		return irq;
> +
>  	ret =3D bmi088_accel_config_irq(data);
>  	if (ret)
>  		return ret;

[Severity: Medium]
Is bmi088_accel_get_irq() unreachable when interrupt slot 0 is empty?

bmi088_accel_core_probe() only calls bmi088_accel_trigger_probe() when
irq > 0, and both spi_probe() and i2c_device_probe() only resolve index
0 (clamping errors other than -EPROBE_DEFER to 0).  If a Device Tree
uses interrupts-extended with a <0> placeholder at index 0 and wires
INT2 at index 1 with interrupt-names, the bus passes irq =3D=3D 0 and the
device silently probes without a data-ready trigger.  Calling
bmi088_accel_get_irq() before the irq > 0 check in
bmi088_accel_core_probe() would let the named lookup succeed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230082334.1664=
618-1-jerrysteve1101@gmail.com?part=3D5
