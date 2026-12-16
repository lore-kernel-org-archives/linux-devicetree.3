Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414652;
	b=u57bE5kItWPXk443su206TvvkOomqVoQhxnsPEUstc3ytQ2euUMQsNpOItk0r+CPQA3u
	 XaMOlhO9W/oYHlCwm/DRANkSsOKD11H4XwGT+PocqOIIPuw8Zy4Lv7oYPwZ/MPg8R7e5B
	 ZL4cWVvNUeLqSMuQb9ado754BFIAU1Y/5xBGL61vj5RILWBzfqV0qBPwkRme5dfMDTU7o
	 q4YjTA1EQR8kE/QMEnWq+M7Kj5a3gFHx4ikhHZtVk+ZAJGjk3WGG8eGKb+XNKbWnE/AIL
	 nbPVPh6mkh31WLfdgo9su3JjpFDrKGrZU8+nps65jGip9JVFUbuU3izT7BfOL6H/r3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414652;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5g3SgfjdDR0bjdmhRKgVM5wOVoawpr5qOEK9PvPNExc=;
	b=2AjtqsOxtY36ly21zDeFQcoJ7CWaYHYst7ANy1HHlpxjIvOOI/xUJlRBJwOdm5G56WyX
	 04CqaTNUlHxElrPW6unY0JiiC6w2923iL3Qv15RtxSOYJxM1lMLDYOSWC3DdQddl+xSaj
	 tcQCoE7OC88nELl5DqyEYjCt8MgABbXigEKxxv4/FM9O7UjCAepzsTeGo5w5iUn+RNNVq
	 YsIxEeaE+HF9bmrePPmi6LNq42DT6bmnFlgF9C8bOSm2pQHbArZhVTHJuDf7B2OAExtrn
	 gplpTsPuERE3ljqeAcz3KcYQukHaxVSSZdJ79bma+YzJEn8eTUbsls11AfaCAVWL+VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PozVyQNh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 371CB606A326
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:50:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PozVyQNh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DEE31F01565;
	Wed, 16 Dec 2026 09:50:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797414651;
	bh=5g3SgfjdDR0bjdmhRKgVM5wOVoawpr5qOEK9PvPNExc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PozVyQNh+KaCf26OYZL6i250sY0eRu4Wn4/9l/uqlplaC/nVBj3dUCNyZ7WEjgHVW
	 NC+74LEXWNrfY8U8THApSfRMRhhDgR2TyK2BNme95CRtU1TxEm8FiPHy40XorfoVZq
	 Y/BTZehY5kbae/J70bdiyaorqK2vH26ARDfFo8CgJy/LnxOXx5TthQsnYopspi4AIU
	 2yayQEUCNRqetTGve7gWxpSjFGMZyzXAenAw+eLyFutcJeru5Pg+yEwEMIMxO59Oqw
	 gL9KD/Joey66derjflYCHDIn4oa6YLa4NX0yFbRVi6UiRxrmWZJLGkZy1H6iMz3M5v
	 zu9aFbNm6Jkhg==
Message-ID: <sashiko-outbox-272678@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 10/10] net: pse-pd: tps23881: Add support
 for Vdd and Vpwr power supply
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?S29yeSBNYWluY2VudCAoQWRkU2VjdXJlKQ==?= <kory.maincent@bootlin.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-feat_tps23861-v3-10-a6c9edeaf9e8@bootlin.com>
References: <20261215-feat_tps23861-v3-0-a6c9edeaf9e8@bootlin.com>
 <20261215-feat_tps23861-v3-10-a6c9edeaf9e8@bootlin.com>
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
Date: Wed, 16 Dec 2026 09:50:51 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: pse-pd: tps23881: regulators enabled before reset GPIO
  acquisition
- [Medium] net: pse-pd: tps23881: active PIs left on at power-off
  without reset-gpios
--

commit bc73092c153219e303392cdd0bf6758726acaac7
Author: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>

net: pse-pd: tps23881: Add support for Vdd and Vpwr power supply

This commit adds support for enabling the Vdd and Vpwr regulators during
tps23881 probe, and moves the 50ms initialization sleep outside the optional
reset GPIO block.

> diff --git a/drivers/net/pse-pd/tps23881.c b/drivers/net/pse-pd/tps23881.c
> index 1b868e9aa3be3..de78cca508772 100644
> --- a/drivers/net/pse-pd/tps23881.c
> +++ b/drivers/net/pse-pd/tps23881.c

[ ... ]

> @@ -1449,6 +1450,7 @@ static void tps23881_reset_assert(void *data)
> =20
>  static int tps23881_i2c_probe(struct i2c_client *client)
>  {
> +	static const char * const regulators[] =3D { "vdd", "vpwr" };
>  	struct device *dev =3D &client->dev;
>  	const struct tps23881_info *info;
>  	struct tps23881_priv *priv;
> @@ -1469,6 +1471,12 @@ static int tps23881_i2c_probe(struct i2c_client *c=
lient)
>  	if (!priv)
>  		return -ENOMEM;
> =20
> +	ret =3D devm_regulator_bulk_get_enable(dev, ARRAY_SIZE(regulators),
> +					     regulators);
> +	if (ret)
> +		return dev_err_probe(dev, ret,
> +				     "Failed to enable regulators\n");
> +
>  	reset =3D devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_HIGH);
>  	if (IS_ERR(reset))
>  		return dev_err_probe(&client->dev, PTR_ERR(reset), "Failed to get rese=
t GPIO\n");

[Severity: Medium]
Should the reset GPIO be acquired before devm_regulator_bulk_get_enable()?

With this order, devres LIFO teardown runs tps23881_reset_assert(), then
devm_gpiod_release(), and only then devm_regulator_bulk_disable().  On
controllers whose gc->free() releases pin drive, a pull-up can de-assert
reset while vdd and vpwr are still on.

At probe time this also powers the chip before reset is asserted and
power-cycles both rails on -EPROBE_DEFER from devm_gpiod_get_optional().
Acquiring the reset GPIO before devm_regulator_bulk_get_enable() while
keeping de-assertion and devm_add_action_or_reset() after it fixes both.

> @@ -1481,17 +1489,17 @@ static int tps23881_i2c_probe(struct i2c_client *=
client)
>  					       reset);
>  		if (ret)
>  			return ret;
> -
> -		/* TPS23880 datasheet indicates the minimum time after power on reset
> -		 * should be 20ms, but the document describing how to load SRAM ("How
> -		 * to Load TPS2388x SRAM and Parity Code over I2C" (Rev E))
> -		 * indicates we should delay that programming by at least 50ms. So
> -		 * we'll wait the entire 50ms here to ensure we're safe to go to the
> -		 * SRAM loading procedure.
> -		 */
> -		msleep(50);
>  	}

[Severity: Medium]
What turns off active PIs before powering down the supplies when
reset-gpios is not provided?

reset-gpios is optional (the DT binding example configures vpwr-supply
without it), and on unregister neither pse_controller_unregister() nor
regulator_unregister() disables active PIs in hardware.

When reset is NULL, devm_regulator_bulk_disable() then powers off vdd
before vpwr while the port outputs are still enabled, leaving the
back-powering hazard from commit "net: pse-pd: tps23881: Add reset assert
action on unregister" unhandled.

Registering a fallback devm action when reset is NULL, such as disabling
ports via TPS23881_REG_PW_EN or issuing an I2C software reset via
TPS23881_REG_RESET, would ensure PIs are turned off before the supplies
are disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-feat_tps23=
861-v3-0-a6c9edeaf9e8@bootlin.com?part=3D10
