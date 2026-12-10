Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941975;
	b=FVjlj/7N+gz944D8ltqcCdZwRT7P+tlLgYGuMU06xMS+b4ICuMf725MLwdb1b58OCjp9
	 NVv6unXDnKxyPHk/306m6rR9DMIWNkSUO8ji/II1iqWGvv+Su83rgXFgbUZ2Lh2H0Zf0j
	 nx9RTnnRl9WTf1UmNsO55GHjHCKKQtmA4w2st+gjCR8cvUS6bJ0CvLGUtIWjbR3DHVnJP
	 HlaH04oXaFdX1QmR0lo8oLdSHX+Az/ozIveDm/MmJXNPmJLUfinySGRKBEZRqIqexRrnk
	 4YSMoWg0IGXrWftr/6qbbmILB7V6jSx8gXdQEX2LitddhpCKJyawSXckH55XgEsv8pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941975;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7IagzQ1uHyqK0z9SZZvPESPNlv5ivTaL/avpDUY1oMo=;
	b=RViP3VylcNub1tGrDFVEjEMzN55N2H39Txty4+7hlYoh16oNr/iTiu9LT+/YS0Jo0Ups
	 vKsnBHyQno9PEv1hyN6SM8mZtKHMGoeK+kped5mQuQPfMtnBmKBr1dvztHOv175jhnOTU
	 MvJmPG/aov5/KeUAJk0UcNAnJYLpPVognvlBEWRPPil6Z0zpzWzwuu442DUZRllshgjOr
	 0AeUyaJCHbJHdYYhA49GGP9gWjCd3N333ZzFQLC9Vem2PEV2+MCfOHFr5E3PEpc3cdPc0
	 DFH0oSGyz9EPfuWu7cAG/4nRyzWYMOtv2dwTQU1wgp1QHWXDYHXGx3h0ZX30vGlWJZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E94iec2W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B37F606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 22:32:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E94iec2W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED1601F00936;
	Thu, 10 Dec 2026 22:32:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796941975;
	bh=7IagzQ1uHyqK0z9SZZvPESPNlv5ivTaL/avpDUY1oMo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E94iec2Wb8AHbBhpOjRG5MqS0DaqBETxRc9LaM/PkGd4PLBEp/EMWnzW1+kYbs8/c
	 LPT2ApxZPUUOdEuPhGG6mJ1hlLmSkJIU2OhAFDqcBC9AO9toauRfpBtnMcNUUT6LUv
	 eDqwfBS1O1AufdktWt9O0FFQQ6gezBMf1UWKP38m39njuzo3fRzyvinwXuHbYNrz/b
	 YdKqguzxNvVHCMeBmoP8zuyyoKHlLIYVTX0BrnyZfl2MYK8kiTcbg5X4Qy57BIPop7
	 cIRFelmhBjF3pUSNp5TRj4l7PRl8uV5zGt0Lm0REzhZa3X1eNKH1SMR14YfVybpMEh
	 EDMsq96BHYy8Q==
Message-ID: <sashiko-outbox-262151@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v4 2/2] nfc: s3fwrn5: i2c: Enable the supplies
Reply-To: sashiko-reviews@lists.linux.dev
To: "Asdlerto Korry" <korryasdlerto@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-m52xq-nfc-netdev-v4-2-b757b24adcca@gmail.com>
References: <20261210-m52xq-nfc-netdev-v4-0-b757b24adcca@gmail.com>
 <20261210-m52xq-nfc-netdev-v4-2-b757b24adcca@gmail.com>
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
Date: Thu, 10 Dec 2026 22:32:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nfc: s3fwrn5: en GPIO stays driven high when supplies disable
  on teardown
--

commit bdeaf8a0d17ba1834c89cb0a25b827d82711819d
Author: Asdlerto Korry <korryasdlerto@gmail.com>

nfc: s3fwrn5: i2c: Enable the supplies

This commit enables the optional regulator supplies for the S3FWRN5 I2C
NFC chip in s3fwrn5_i2c_probe() before requesting the enable GPIO.

> diff --git a/drivers/nfc/s3fwrn5/i2c.c b/drivers/nfc/s3fwrn5/i2c.c
> index 783c874254e9b..c13cfab8b832c 100644
> --- a/drivers/nfc/s3fwrn5/i2c.c
> +++ b/drivers/nfc/s3fwrn5/i2c.c

[ ... ]

> @@ -160,6 +166,16 @@ static int s3fwrn5_i2c_probe(struct i2c_client *clie=
nt)
>  	phy->i2c_dev =3D client;
>  	i2c_set_clientdata(client, phy);
> =20
> +	/* The chip has to be powered before EN is driven */
> +	for (i =3D 0; i < ARRAY_SIZE(s3fwrn5_i2c_supplies); i++) {
> +		ret =3D devm_regulator_get_enable_optional(&client->dev,
> +							 s3fwrn5_i2c_supplies[i]);
> +		if (ret && ret !=3D -ENODEV)
> +			return dev_err_probe(&client->dev, ret,
> +					     "failed to enable %s supply\n",
> +					     s3fwrn5_i2c_supplies[i]);
> +	}
> +
>  	phy->common.gpio_en =3D devm_gpiod_get(&client->dev, "en", GPIOD_OUT_HI=
GH);
>  	if (IS_ERR(phy->common.gpio_en))
>  		return PTR_ERR(phy->common.gpio_en);

[Severity: Medium]
Can this leave gpio_en driven high when devres disables the supplies on
teardown?

On driver removal, s3fwrn5_remove() puts the chip into S3FWRN5_MODE_COLD
via s3fwrn5_phy_power_ctrl(), leaving gpio_en set to 1 (physically high on
GPIO_ACTIVE_HIGH boards).  A probe error or deferral after acquiring
gpio_en leaves it in the same state.

When devres unwinds in reverse order, gpiod_free_commit() releases the pin
without clearing its output state on controllers such as Qualcomm TLMM
(msm_pinmux_ops has no .gpio_disable_free or .free).  Then
regulator_action_disable() cuts power while EN is still driven high.

Disabling the supplies with EN driven high violates the reverse power-down
sequence and can back-power the chip through its ESD protection diodes.

Registering a devm action after devm_gpiod_get() to call
gpiod_direction_input() on gpio_en would stop driving the pin before the
supplies are disabled, regardless of en-gpios polarity.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-m52xq-nfc-=
netdev-v4-0-b757b24adcca@gmail.com?part=3D2
