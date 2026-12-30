Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619809;
	b=SNbvh7Tg6sN+OKDVrRTLvngqxn1MfMa3N2+MV4hOAwaJ995crDrKjm3BphdYav0/JJCY
	 iU9cLCtLkFdmWBxDd0NHeZOeO1UzYVJNvP9OHkb7IZBHIS+pLHrF05MMxdnCY9+WDqT80
	 ahdqjuDd5xIKHwjb0yh96M7O3AzEtGcH5KDw0lE89xIWD4GAe6I8guI4uf7fALr5afrwi
	 YB6YA6A/U4A+ZHcRIdXh1yuSrKxPN2ltkavELe85o8Izknh/MKzArovKlnmyq0XNZikKx
	 IdC+ElTf5Ub4lcG9d9sCrX+o22KI9f7pqc8yluOuvBc+Z++g8ZIuNsM3+sYMYbe/z0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619809;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mgmfWLdlQg5y4m17oxsXPIInuyCXd8BSQRPX/Qv/ikI=;
	b=o6p4kyAJrs5yY+n9o+q/E5+cJ7lubCmZz73RNSe3mUQ1VmiX4L+Q2KZWHKJWgawDXJZG
	 xDRlz8iCo8tL5vY7oJli6KDNYl7AAuZsuLsFHEAub8ezL/n+yTLc51s5TTq9h0x6nV306
	 i5lcoQMDWVXBeT8OkYFkxIIlqg2YtVpe1/fcJhcCL/FtSAKdCZmBnNo1zq4Hy1Vy73uk3
	 4fLyv+32HADSA4lbT8O9X04hie4e7PNipaP1XWmXVrMVQlEk2Ku34OSNVbwbb8AKRmhMl
	 TZgFxo8Rt9DJQW1c0y2IjpnY+uqibz0drb40GIweyEo2wIjrq/ZwEIoO2uHLLhQPc8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KM1q3ktM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E24F5606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:36:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KM1q3ktM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51F951F000DA;
	Wed, 30 Dec 2026 08:36:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798619808;
	bh=mgmfWLdlQg5y4m17oxsXPIInuyCXd8BSQRPX/Qv/ikI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KM1q3ktMN6f09eXHTdmCUTie8yOJRzxF4T0LWzHYB4Tn0/gto6bWvR+VyCu+JL9Vm
	 HyZ6y8ubtS2Y6zsxrfmwyMc6h1OCIs+oVhItVLaPz1GNFkXIHwjjBINFSO5gniQHD0
	 EhRKqfRWNfwjAVvFWRTGUl+OxjxySC+zRB4nMWpu2IBizBqRrBS+YULdDsqOTjFrxW
	 X1MoJiGnNBqkAI1R0kZdblHh6EL3rZYrIq0Aix5SIrx7Cx3r/L3y/8c29Kd82/q56K
	 iJ5PTvm+rSzYZ3v33aXMXfuB/DIAuS+qy6WQq2M6833v7sBzlXKUsKo9/zqdRDr2P1
	 dMwqee+CVkfjw==
Message-ID: <sashiko-outbox-292494@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 12/12] iio: gyro: bmg160: support interrupt trigger type
 and open-drain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jun Yan" <jerrysteve1101@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230082334.1664618-13-jerrysteve1101@gmail.com>
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
 <20261230082334.1664618-13-jerrysteve1101@gmail.com>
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
Date: Wed, 30 Dec 2026 08:36:47 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] iio: bmg160: rejecting IRQF_TRIGGER_NONE in
  bmg160_trigger_probe() breaks probe
- [Low] iio: bmg160: commit message contradicts diff on LVL bit and
  omits -EINVAL break
--

commit 81f6a971616af89cf30c8657b83dfe142da321eb
Author: Jun Yan <jerrysteve1101@gmail.com>

iio: gyro: bmg160: support interrupt trigger type and open-drain

This commit reads the IRQ trigger type and the drive-open-drain property in
bmg160_trigger_probe() to configure the interrupt pin polarity and drive
mode, and passes the retrieved trigger type to devm_request_threaded_irq().

> The BMG160 interrupt pins support active high or active low polarity and
> push-pull or open-drain drive, but the driver ignored the DT trigger type
> and always requested a rising edge while leaving the LVL bit at its reset
> value.

[Severity: Low]
Is this description accurate?  Commit "iio: gyro: bmg160: add INT1/INT2
interrupt pin support" already added bmg160_config_int_pin(data, true,
false), which explicitly sets the LVL bit to active-high.

The commit message also omits the new behavior of rejecting untyped or
non-edge IRQs with -EINVAL during probe.

> diff --git a/drivers/iio/gyro/bmg160_core.c b/drivers/iio/gyro/bmg160_cor=
e.c
> index b0e7ca6589353..bcc0d0cf06886 100644
> --- a/drivers/iio/gyro/bmg160_core.c
> +++ b/drivers/iio/gyro/bmg160_core.c

[ ... ]

> @@ -1144,20 +1143,35 @@ static int bmg160_trigger_probe(struct bmg160_dat=
a *data, int irq)
>  {
>  	struct device *dev =3D regmap_get_device(data->regmap);
>  	struct iio_dev *indio_dev =3D dev_get_drvdata(dev);
> +	bool irq_active_high, irq_open_drain;
> +	unsigned int irq_type;
>  	int ret;
> =20
>  	irq =3D bmg160_get_irq(dev, irq, &data->int_pin);
>  	if (irq < 0)
>  		return irq;
> =20
> -	ret =3D bmg160_config_int_pin(data, true, false);
> +	irq_open_drain =3D device_property_read_bool(dev, "drive-open-drain");
> +
> +	irq_type =3D irq_get_trigger_type(irq);
> +	if (irq_type =3D=3D IRQF_TRIGGER_FALLING) {
> +		irq_active_high =3D false;
> +	} else if (irq_type =3D=3D IRQF_TRIGGER_RISING) {
> +		irq_active_high =3D true;
> +	} else {
> +		dev_err(dev, "Invalid interrupt type 0x%x specified\n",
> +			irq_type);
> +		return -EINVAL;
> +	}

[Severity: High]
Can returning -EINVAL here regress probe when the IRQ has no trigger type
set?

Previously, bmg160_trigger_probe() always passed IRQF_TRIGGER_RISING to
devm_request_threaded_irq().  Because bmg160 also supports ACPI (BMG0160)
and board-file instantiation, irq_get_trigger_type() can return
IRQF_TRIGGER_NONE or a firmware-configured non-edge trigger type.

Any error from bmg160_trigger_probe() aborts bmg160_core_probe(), disabling
the entire gyroscope device.  Falling back to IRQF_TRIGGER_RISING when
irq_type is IRQF_TRIGGER_NONE would preserve backwards compatibility.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230082334.1664=
618-1-jerrysteve1101@gmail.com?part=3D12
