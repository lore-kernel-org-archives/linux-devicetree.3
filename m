Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798729172;
	b=HmZSghZ33yNBnutIk3XOVx6uVbPKjuIuerOn6K2ReSihVpKcp1hFW/Cjp/f+t5L/iWh+
	 uN0YKSTsyGwLYDaC/Uk/exNsOFp4FMvcpHfzalrW8HONihzVzt9Lyctbh9LX63kuiJDxs
	 PtqBptu9vgzVpqhD8i0mewwwqJ25s+smmPWiFBlibcbeIDvmdGdUIWxI8vnhznogZXsze
	 uwAImuaLbzsYpWDzuUwqcWu1jUqrlwKvgRtrFy/iSHvM3sRnlqV27+4eHlQ4iHS//UQtq
	 UUzoeRHsZr06I1G3t6LDnAk9txTUaqfp9UAfM2fylxAT/zmVNNq5W971nK9lUO4q/EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798729172;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/43lSF/U/q3pztgj0vXrCgSU5JC4A6fv9L9wbMcRT+M=;
	b=i12ISxOm3up0MtDX+ajfFTux9dDeCS9zlp/a28/CpDr2vXObrcHUf4ehh20fHvrNn0VL
	 GhwRVTlASf4Tl+ZsjDwTLpubGB+og88m+E00IUrooZUAyQkpb4Z0LG8p0rVXISThlhmFG
	 5m+IbaBeaYbVLjyaPbhCR3FmqUgeDx4gDQrIyEgNtliNiJI5RIwV3obKGmAuOFXvVfJm2
	 mrKqFKe7x62P+f/UrWErpaFVs2IE/xJ8TGXdPpc2GxQYVmI5x+SfG+uV5JqaZsmCNp7F4
	 mSIH2/abzrfCQM4oAM3QNGVyKlVMAcKxIqJp6QLcT02VkVpLedLaCppjLH6HqE41NMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kSB55Xp/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50254606A31F
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 14:59:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kSB55Xp/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DE091F000DA;
	Thu, 31 Dec 2026 14:59:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798729171;
	bh=/43lSF/U/q3pztgj0vXrCgSU5JC4A6fv9L9wbMcRT+M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kSB55Xp/T2dQNHJghwo0nca6FN92qiwwLy1JBpsGEL1i+V0t5YHHXBRJctroZSkOI
	 eleBEpHmjOYEWMyteMu8Kddgj8EN/deSofe/RTtn2pkBeCTcOi5KVAjHttq+1TEd2H
	 +IAJdzQjkJp5exleVYWUxTpkUEuMTzVsbazTgfIlZzjt2wnfOR9l6of6SM6G+Qr+k2
	 vWlArFm7kvl4QUyLBN0XWB0vPWgnwhw+rzKN0gbmKs3Oa/krUkFSs7yN9ctBUf9whq
	 fFtY4ieTTnuMj2+44GmMPbsZQ3ZcHNNxyClWt2BNQ8NUphwz6drSv1tImk1/R4ddIw
	 G0/WaBdyrPigg==
Message-ID: <sashiko-outbox-294034@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 9/9] iio: dac: ad5758: add support for AD5413
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bruce Tsao" <bruce.tsao@analog.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-ad5413-upstream-v3-9-cdb880ce3280@analog.com>
References: <20261231-ad5413-upstream-v3-0-cdb880ce3280@analog.com>
 <20261231-ad5413-upstream-v3-9-cdb880ce3280@analog.com>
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
Date: Thu, 31 Dec 2026 14:59:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iio: dac: ad5758: ad5758_write_powerdown() skips staged
  power-up sequence
--

commit a678da00f66a46c4e51ca3e02136363cd85e623b
Author: Bruce Tsao <bruce.tsao@analog.com>

iio: dac: ad5758: add support for AD5413

This commit adds support for the Analog Devices AD5413 14-bit DAC to the
ad5758 driver, handling its 14-bit left-justified data format, fixed
voltage/current ranges, mandatory SPI CRC, reset controller, and
pre-enable DAC write sequence.

> diff --git a/drivers/iio/dac/ad5758.c b/drivers/iio/dac/ad5758.c
> index 7fb416f2875e6..207b7d625d7de 100644
> --- a/drivers/iio/dac/ad5758.c
> +++ b/drivers/iio/dac/ad5758.c

[ ... ]

> @@ -867,6 +980,21 @@ static int ad5758_init(struct ad5758_state *st)
>  	if (ret < 0)
>  		return ret;
> =20
> +	if (st->chip->write_dac_before_enable) {
> +		/* Without this write the output is wrong until the first one */
> +		ret =3D ad5758_spi_reg_write(st, AD5758_DAC_INPUT,
> +					   ad5758_zero_code(st) << ad5758_data_shift(st));
> +		if (ret)
> +			return ret;
> +
> +		/* Enabled after the write above, which would be slewed otherwise */
> +		if (st->slew_time) {
> +			ret =3D ad5758_slew_rate_config(st);
> +			if (ret < 0)
> +				return ret;
> +		}
> +	}
> +
>  	/* Enable VIOUT */
>  	return ad5758_spi_write_mask(st, AD5758_DAC_CONFIG,
>  				     AD5758_DAC_CONFIG_OUT_EN_MSK,

[Severity: Medium]
Does ad5758_write_powerdown() also need this staged power-up sequence when
bringing an AD5413 channel back up?

When the powerdown sysfs attribute is cleared, ad5758_write_powerdown()
sets both INT_EN and OUT_EN in a single SPI write:

drivers/iio/dac/ad5758.c:ad5758_write_powerdown() {
    ...
	dac_config_mode =3D AD5758_DAC_CONFIG_OUT_EN_MODE(val) |
			  AD5758_DAC_CONFIG_INT_EN_MODE(val);
	dac_config_msk =3D AD5758_DAC_CONFIG_OUT_EN_MSK |
			 AD5758_DAC_CONFIG_INT_EN_MSK;

	ret =3D ad5758_spi_write_mask(st, AD5758_DAC_CONFIG,
				    dac_config_msk,
				    dac_config_mode);
    ...
}

This bypasses ad5758_internal_buffers_en() and its
AD5758_CAL_MEM_UNREFRESHED_MSK poll, enables INT_EN and OUT_EN together,
and skips the pre-enable AD5758_DAC_INPUT write on AD5413, which can leave
the output railed or wrong after a powerdown cycle until the next write.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-ad5413-ups=
tream-v3-0-cdb880ce3280@analog.com?part=3D9
