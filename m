Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797701625;
	b=TQWvBiISxJVXpYA0i661eV1TkL/GI+/AtyUTZH1nWXIob+WKhrmBblGrMzxRe5ALl026
	 oRga4cE0i1ZCSRSJJZNCt87GUgLqfAtuItLzXpCEJ4brarDSH9v59msmhOhYtMQjBBM8V
	 pkh27JVPJNxprIu2gg7+3gmVgzcAPWl/55KReaddaHb8vrVBYDZyyJakZ9aHEj5WZQ1b9
	 YtdqgFuSDsCHMlbRblL7LzcNhEA5ACIUZjUX6OJ2gOSRijB+jdqZ1ARr4zEX/H132QTij
	 IRaRl4EWvyO1bg3LwQ9i4qKdYOVSw7Vd9YSmPX6IAqmywLBPYtoMDqfXmUmBZmpRQ9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797701625;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3rLJAZcIjql5LGVwBM3Toi1zKK5NPsONFIyGVvEG86s=;
	b=h5aIwJ6Ln6m6PqHobcUOe2xu603pm5hck0ELPMU8DBJBBrVCE0U4fCpBUnpMQy/7jYuI
	 gQHrvWAkdvJ/vKGCeHc6FbulJZnH0lzXMWeSbueIGg6oaQixMWKSjay86UuhgES9u2vsI
	 C++95r+HpRYDQNFqZYHycVtSl0HKWMeUPJ6F2HxhZwlhXO1j4uH7Nyge///x1ccYWMCvw
	 UKUgD0wbcXn3qH6le24o2Bc/3xQ3bIZgXAek339DGRQco/ADadqHcA6M+OHf6Xx8Z1rDs
	 009kHgfIWicNbo2yQYstesCYK8T9gHCXBLFMvNCSBe+ZZU9aGz+ShsLDD5SmO6qfHkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QezX6Uqe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6CD4606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 17:33:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QezX6Uqe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D6581F000D9;
	Sat, 19 Dec 2026 17:33:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797701625;
	bh=3rLJAZcIjql5LGVwBM3Toi1zKK5NPsONFIyGVvEG86s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QezX6UqeQcpvKiSxcSXSRln/exhYfP7GfVe9mL+M0T4y6BWiDJhJsmbtbce7ZFlRE
	 6n/fDfEAR5nd2o5lJSzseGZDxdG0z+JE+sFKDxNI7Pe+urqx9m9/bdMZ04Hp4Kzcsh
	 UqhuHuLeTJK0xqTNRoh+z0IpVOCvu1HjxcL8gzUHkdf3/jbpYUaxDgV9r5A9iQ4Wtd
	 siDJbuzk2JzVPvM0GdrsfIqBXtr24ujFWZTMe5wQB/FaxoH3+0IQB7k5UDxPmM8A90
	 VBUs29vrTJkHpa2dIS9UmcDgEf4EFC75tasVEy7wDiigWe/2gvgGA8Dau9KGgY531D
	 l9z7BNuTqkR9A==
Message-ID: <sashiko-outbox-279709@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] iio: dac: ad5758: add support for AD5413
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bruce Tsao" <bruce.tsao@analog.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261220-ad5413-upstream-v2-4-d4ec64d1431c@analog.com>
References: <20261220-ad5413-upstream-v2-0-d4ec64d1431c@analog.com>
 <20261220-ad5413-upstream-v2-4-d4ec64d1431c@analog.com>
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
Date: Sat, 19 Dec 2026 17:33:44 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] iio: dac: ad5758: 4x slew rate mismatch on AD5413 in
  ad5758_slew_rate_config()
- [Medium] iio: dac: ad5758: ad5758_write_powerdown() skips AD5413
  power-up sequence
- [Low] iio: dac: ad5758: spurious dev_err() and supply cycling on reset
  probe defer
- [Low] iio: dac: ad5758: unsynchronized ad5758_crc8_table write in
  ad5758_probe()
--

commit 3738b6d27f26d9cb514bd143361e5f9580077332
Author: Bruce Tsao <bruce.tsao@analog.com>

iio: dac: ad5758: add support for AD5413

This commit adds support for the 14-bit Analog Devices AD5413 DAC to the
ad5758 driver, handling left-justified 14-bit codes, SPI CRC-8 frames,
reset controller support, supply regulators, and pre-enable DAC writes.

> diff --git a/drivers/iio/dac/ad5758.c b/drivers/iio/dac/ad5758.c
> index b88e1b1e528c2..8199a9c372708 100644
> --- a/drivers/iio/dac/ad5758.c
> +++ b/drivers/iio/dac/ad5758.c

[ ... ]

> @@ -91,19 +96,47 @@
>  #define AD5758_WR_FLAG_MSK(x)		(0x80 | ((x) & 0x1F))
> =20
>  #define AD5758_FULL_SCALE_MICRO	65535000000ULL
> +#define AD5413_FULL_SCALE_MICRO	16383000000ULL

[Severity: Medium]
Does AD5413_FULL_SCALE_MICRO introduce a 4x slew-rate mismatch in
ad5758_slew_rate_config()?

AD5413_FULL_SCALE_MICRO is in 14-bit LSBs, while ad5758_slew_rate_config()
divides st->chip->full_scale_micro by ad5758_sr_step[] (4..2048), which is
in 16-bit left-justified LSBs (4x larger than the 14-bit steps 1..512).
When adi,slew-time-us is configured for AD5413, the loop picks clock and
step settings that slew 4x slower than requested and cannot cover the
upper 75% of the documented range up to 1023984375 us.

Keeping full_scale_micro in 16-bit register units (or scaling the step
table by ad5758_data_shift(st)) would match both units.

[ ... ]

> @@ -856,6 +993,15 @@ static int ad5758_init(struct ad5758_state *st)
>  	if (ret < 0)
>  		return ret;
> =20
> +	if (st->chip->write_dac_before_enable) {
> +		/* Without this write the output is wrong until the first one */
> +		ret =3D ad5758_spi_reg_write(st, AD5758_DAC_INPUT,
> +					   ad5758_zero_code(st) <<
> +					   ad5758_data_shift(st));
> +		if (ret)
> +			return ret;
> +	}
> +
>  	/* Enable VIOUT */
>  	return ad5758_spi_write_mask(st, AD5758_DAC_CONFIG,
>  				     AD5758_DAC_CONFIG_OUT_EN_MSK,

[Severity: Medium]
Should ad5758_write_powerdown() also follow this staged power-up sequence
for AD5413?

When powering a channel back up via sysfs, ad5758_write_powerdown() sets
AD5758_DAC_CONFIG_INT_EN_MSK and AD5758_DAC_CONFIG_OUT_EN_MSK in a single
write, skipping both the calibration-memory wait in
ad5758_internal_buffers_en() and the pre-enable AD5758_DAC_INPUT write
guarded by write_dac_before_enable.  On AD5413, powering down and back up
risks leaving the output wrong until the next raw write.

[ ... ]

> @@ -894,11 +1040,23 @@ static int ad5758_probe(struct spi_device *spi)

[ ... ]

> +	if (st->chip->num_supplies) {
> +		ret =3D devm_regulator_bulk_get_enable(&spi->dev,
> +						     st->chip->num_supplies,
> +						     st->chip->supply_names);
> +		if (ret)
> +			return dev_err_probe(&spi->dev, ret,
> +					     "Failed to enable supplies\n");
> +	}
> +
> +	if (st->chip->uses_crc)
> +		crc8_populate_msb(ad5758_crc8_table, AD5758_CRC8_POLY);

[Severity: Low]
Is this crc8_populate_msb() call a data race on the global
ad5758_crc8_table[] when multiple AD5413 devices are present?

ad5758_crc8_table[] is file-static and shared across all instances, and
ad5758_spi_fill_frame() reads it under the per-device st->lock:

CPU0                              CPU1
ad5758_probe() (dev2)             ad5758_write_raw() (dev1)
  crc8_populate_msb(                ad5758_spi_fill_frame()
    ad5758_crc8_table, ...)           crc8(ad5758_crc8_table, ...) <-- race

Two concurrent probes also race while initializing the table from zeroed
memory.  Populating ad5758_crc8_table once via DO_ONCE() or at module init
would avoid the race.

> +
>  	ret =3D ad5758_init(st);
>  	if (ret < 0) {
>  		dev_err(&spi->dev, "AD5758 init failed\n");
>  		return ret;
>  	}

[Severity: Low]
Can ad5758_init() return -EPROBE_DEFER here from
devm_reset_control_get_optional_exclusive() in ad5758_reset()?

When reset-gpios is used and the reset-gpio controller has not bound yet,
ad5758_reset() returns -EPROBE_DEFER via dev_err_probe(), but this check
still logs a spurious dev_err() and devres immediately disables the four
supplies just enabled by devm_regulator_bulk_get_enable() above.

Acquiring the reset control before enabling supplies and using
dev_err_probe() here would avoid both the error log and supply cycling.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-ad5413-ups=
tream-v2-0-d4ec64d1431c@analog.com?part=3D4
