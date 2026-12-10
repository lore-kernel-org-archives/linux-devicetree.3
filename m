Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919365;
	b=jagbo6SSYMpzp2Xx52RcVcarlK+bJuESWDSf7fzivOrh+Q31QDUx2l9MDZbKH+e8FAK1
	 xHzO7q7ZPZloQmetPFjcyxV2AnYm5gHmi191krmNCIZFhfl+ZRcSZY6sZQxRBaJKFtVIU
	 zDB7tBhfTsEMIQXPjF5G/ZcoGsg5V/Jc8dOqA4I+Yk62tO+cn3w3ymJEgWtgLH/50dgEA
	 QMsHFij2D0Af92vq3/cR0LQ1zYxD4S/CjWaLdwMx7QSrisC17vH43XpKbj/DTzT0CzHEm
	 su5pkZkkDH1diYAMPyMTevXc9hloHeD3ANBx/EeDRaTcmL+Jfgy2QiPDIqkNInx6VTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919365;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X7pn6ifOkNxhC3sfYfqzx4kQkiJ70/zN7iOnCC5Oyb4=;
	b=asiUmgBDyALPDQlc9NJ6BGTLlPWFv++6Zfi6vaN04tLLRyVdUdZonZue8aiWQ/LCn84m
	 2vQLISNoX4wQ8KZwEIX7BuYO6Q934w5gVPwDP5El8YGVP0uvtwcM9RUngscd4WxH9Ygje
	 shR0rns2VDcKqcrYF6tN6ElKxWQE09MByprh2spG2GftpDfiYmGK+eyasxNDI/dc62fOr
	 TUvauBZqeAIQDhCeJXm0xzIi7vPS3NK5+c95FjoBCRpRU6fP765/me4SuJHVXXextyAYy
	 boODQSChzSfWa0Mas5pZ/8BS10wwX+GED3unwDXRESIKkrDgKXSumuerasFNsoZrYbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QQobHI7n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 637B0606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 16:16:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QQobHI7n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16E491F0092B;
	Thu, 10 Dec 2026 16:16:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919365;
	bh=X7pn6ifOkNxhC3sfYfqzx4kQkiJ70/zN7iOnCC5Oyb4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QQobHI7nb1ICw+5SlwFXI8EyScRnUMmUZIUa1uUI36u/Zm56yWQBEpPGC5sMESN1S
	 Fa8Qi4JvfK4rfPc+MST9jM4oz7n5RykMcJP0v241iO90T+tXnFa/tZacdQs3AKF1co
	 HGDJDY5OB1jrp9MyjVhtWFA9DWBRPwd0yJjePa8IhWka+jwZmcZ4mXYrVnDuDQmqIS
	 9B1tCVx7d8dJkIm7+UmpysDobF3de5S2vMKqagdeVNKCGTWdfmcY8IeBZ8DwIJue2Y
	 oMbOmC6dXZ6kE7jjeUzqIVnTil6cB5/nvdvHhd+oJneQYuxB37NhMbavjXBHDg8Cuq
	 rP1OtDWmswS0g==
Message-ID: <sashiko-outbox-261574@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 07/18] iio: adc: ad4170-4: Fix output data rate on
 AD4190-4 and AD4195-4
Reply-To: sashiko-reviews@lists.linux.dev
To: "Janani Sunil" <janani.sunil@analog.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-ad419x-release-v2-7-f51041539ebe@analog.com>
References: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
 <20261210-ad419x-release-v2-7-f51041539ebe@analog.com>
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
Date: Thu, 10 Dec 2026 16:16:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iio: adc: ad4170-4: regmap_write() to CLOCK_CTRL clears
  CLOCKDIV bits
--

commit 104fc44f09a26be95105dbc63e46edcd2a6063c7
Author: Janani Sunil <janani.sunil@analog.com>

iio: adc: ad4170-4: Fix output data rate on AD4190-4 and AD4195-4

This commit adds a per-device clock divider to chip_info to divide the main
clock on AD4190-4 and AD4195-4, and initializes each channel's FILTER_FS to
its reset default of 4 instead of a fixed sampling rate.

> diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
> index f36d4bc2af292..d4a7654bb28bc 100644
> --- a/drivers/iio/adc/ad4170-4.c
> +++ b/drivers/iio/adc/ad4170-4.c

[ ... ]

> @@ -2471,7 +2476,7 @@ static int ad4170_clock_select(struct iio_dev *indi=
o_dev)
> =20
>  	if (!ext_clk) {
>  		/* Use internal clock reference */
> -		st->mclk_hz =3D AD4170_INT_CLOCK_16MHZ;
> +		st->mclk_hz =3D AD4170_INT_CLOCK_16MHZ / st->chip->clock_div;
>  		st->clock_ctrl |=3D FIELD_PREP(AD4170_CLOCK_CTRL_CLOCKSEL_MSK,
>  					     AD4170_CLOCK_CTRL_CLOCKSEL_INT_OUT);
> =20
> @@ -2498,6 +2503,8 @@ static int ad4170_clock_select(struct iio_dev *indi=
o_dev)
>  				     st->mclk_hz);
>  	}
> =20
> +	st->mclk_hz /=3D st->chip->clock_div;
> +
>  	return 0;
>  }

[Severity: Medium]
Does writing st->clock_ctrl to AD4170_CLOCK_CTRL_REG clear the hardware
CLOCKDIV reset default on AD4190-4 and AD4195-4?

ad4170_clock_select() divides st->mclk_hz assuming CLOCKDIV keeps its
divide-by-2 reset default, but st->clock_ctrl is zero-initialized and only
gets the 2-bit CLOCKSEL field set.

Right after ad4170_clock_select() returns, ad4170_parse_firmware() calls
regmap_write(st->regmap, AD4170_CLOCK_CTRL_REG, st->clock_ctrl), zeroing
bits 15..2 (including CLOCKDIV).  ad4170_sel_clk() performs the same
16-bit write in the clock provider callbacks.

Clobbering CLOCKDIV leaves st->mclk_hz mismatched with the hardware ADC
clock, halving reported output data rates and doubling settling timeouts
(or programming a reserved divider encoding).

Using regmap_update_bits() with AD4170_CLOCK_CTRL_CLOCKSEL_MSK in both
places, or explicitly programming CLOCKDIV in st->clock_ctrl, would keep
the hardware divider and st->mclk_hz in sync.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-ad419x-rel=
ease-v2-0-f51041539ebe@analog.com?part=3D7
