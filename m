Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619782;
	b=GMdkFWw+Z8fwDT2pdLSbX5v/0QXipwmIl8p0IYZCzIgwmP7zQSBqX8H+OnmeCuwDUAnD
	 Fer001H8muMoDdBlv4UI7olE5CYkK6f1GDu0fYuRINywTaSTBbH2OQgsDhYmyaU2NqzWg
	 pIvAYNAA+idgjFdecmW78K1sOPbpnUcm1Urisolly+iyIyNBAuRxNwEk+LHnSL565hUMw
	 dbdEctj2cGywiFEGr8WnImU56aA+EaCAnrgKYI4v+ocz065myjcSaWgFU3FPIhyRXuep5
	 hauaZmYM3Rp9H8O1cTcDvqVx1Xh7T2DTO8HDAafg5Kb0devqyyGTbn3v2FYXlY6TaQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619782;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pXYMFibydCHFezy6JGQb8iZ/HpfZtg/RPDArSaO8mmw=;
	b=UW42ZE0GTugoCYQGEPl1jWUFTP3bLzkX/U5pSp3fMOBOoPlDQhzT0fxXcDfHdyMxgNHP
	 8UweggOAFKaXgLAXipBOkUGwt60iyEUq99EDXFizTpYhHdazNvmg7cxTNAqtWXx0VdANL
	 P6Z0d1PbXGx+q4Ms7QVY/KTanc4f3qMiVDczFkrbD0+TqbQBFACBuJNNIEJBbhj2FusdP
	 Roc7My/mMnTUEvxnmzRjL0Ue0QmVSCO1M2D6pFVFRJ2XeMX/lhYtsZm5dWGp8Mbdce+OQ
	 J7bqNzEA/6PdombrQ+2S75nrvHkbea730AXHVKpj5LwteTPOfp+YNL4ascZumw5otOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oLWkZll1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25AAD606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:36:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oLWkZll1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8281D1F000DA;
	Wed, 30 Dec 2026 08:36:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798619781;
	bh=pXYMFibydCHFezy6JGQb8iZ/HpfZtg/RPDArSaO8mmw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oLWkZll1d33RMXr3vGcMZnsDqJEE+SHVFlIR3n9eLSSqa6WfAby8iPmu3LBG9fX2N
	 pBbTgm69p+RimkNLQosVAyRJWWj2H3uBNYVLELcfy+aPBI71OzajQsIk20RdHqYsR9
	 wUQdV0oH59co3o1TUoWrVscbfywQyZ6EAvxTm5XBum51/Cf7ZBI32ZdwUdeTcfIHv8
	 1LRutAjmKKqKcXL+yN8zoZOcGfSgi1bs1op5+SA99PmWbvIZiaDOb5VAchi191Ai0/
	 koHtipH2SnUiPmA/sgOvXdR/7npIme0SK3D6dlU6eLWzj6nki4Maz2fb+LrEQj7mbR
	 NiBGhmzE1uq3Q==
Message-ID: <sashiko-outbox-292493@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/12] iio: gyro: bmg160: move trigger setup into a
 helper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jun Yan" <jerrysteve1101@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230082334.1664618-11-jerrysteve1101@gmail.com>
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
 <20261230082334.1664618-11-jerrysteve1101@gmail.com>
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
Date: Wed, 30 Dec 2026 08:36:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] iio: bmg160: bmg160_trigger_probe() splits error cleanup with
  caller
--

commit c57f802e4b6d7ef4e1e04fe7964282ab4f5187e2
Author: Jun Yan <jerrysteve1101@gmail.com>

iio: gyro: bmg160: move trigger setup into a helper

This commit extracts the IRQ request and IIO trigger allocation and
registration from bmg160_core_probe() into a new bmg160_trigger_probe()
helper and removes the unused irq field from struct bmg160_data.

> diff --git a/drivers/iio/gyro/bmg160_core.c b/drivers/iio/gyro/bmg160_cor=
e.c
> index b007f46d3fd62..aa9966a0c946b 100644
> --- a/drivers/iio/gyro/bmg160_core.c
> +++ b/drivers/iio/gyro/bmg160_core.c

[ ... ]

> @@ -1062,6 +1061,57 @@ static const struct iio_buffer_setup_ops bmg160_bu=
ffer_setup_ops =3D {
>  	.postdisable =3D bmg160_buffer_postdisable,
>  };
> =20
> +static int bmg160_trigger_probe(struct bmg160_data *data, int irq)
> +{

[ ... ]

> +	data->motion_trig =3D devm_iio_trigger_alloc(dev,
> +						   "%s-any-motion-dev%d",
> +						   indio_dev->name,
> +						   iio_device_id(indio_dev));
> +	if (!data->motion_trig) {
> +		data->dready_trig =3D NULL;
> +		return -ENOMEM;
> +	}
> +
> +	data->dready_trig->ops =3D &bmg160_trigger_ops;
> +	iio_trigger_set_drvdata(data->dready_trig, indio_dev);
> +	ret =3D iio_trigger_register(data->dready_trig);
> +	if (ret) {
> +		data->dready_trig =3D NULL;
> +		data->motion_trig =3D NULL;
> +		return ret;
> +	}
> +
> +	data->motion_trig->ops =3D &bmg160_trigger_ops;
> +	iio_trigger_set_drvdata(data->motion_trig, indio_dev);
> +	ret =3D iio_trigger_register(data->motion_trig);
> +	if (ret) {
> +		data->motion_trig =3D NULL;
> +		return ret;
> +	}
> +
> +	return 0;
> +}

[ ... ]

> +	if (irq > 0) {
> +		ret =3D bmg160_trigger_probe(data, irq);
>  		if (ret) {
> -			data->motion_trig =3D NULL;
> +			dev_err(dev, "Error probing trigger\n");
>  			goto err_trigger_unregister;
>  		}
>  	}

[Severity: Low]
Should bmg160_trigger_probe() unregister data->dready_trig itself when
registering data->motion_trig fails, instead of splitting cleanup with
bmg160_core_probe()?

Because bmg160_core_probe() jumps to err_trigger_unregister on any
error, the helper must clear unregistered pointers on earlier failure
paths.  A future error path that misses this would pass an unregistered
trigger to iio_trigger_unregister().

Calling iio_trigger_unregister(data->dready_trig) inside
bmg160_trigger_probe() when motion_trig registration fails would drop
all four NULL assignments and let bmg160_core_probe() return ret
directly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230082334.1664=
618-1-jerrysteve1101@gmail.com?part=3D10
