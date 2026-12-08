Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696699;
	b=gqsAjT3sui1lBoNIb6zQyJRqQnKk9ZhH9U+9pycZpUygSVszF44e+Qg42ZOFs4KJm3hE
	 oUD8nlleapFYbeEPPJ9hqIJZY4V6LRaMHR2V1sYYS/s3PsFFWUo4O4h1BA4aPQpBu9nz5
	 rKP2L/9AStVIQWsnyX38bdXsz3X7LBC545BpuGVawbx+2ZmHL3zpStTw983PXzRvLlePW
	 IBdH2KTgWgDbb5y9C+lx140LOkGjIV8MYFrIxSPF2aNGvuHypLfslUh/hTZ6On4hmMieP
	 0MARDN7NsskRBBsJjoc8FKz59h9BnhU/sZARWEnIc2BvgkSaAbiG0FXK6/7TlDcBFVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696699;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OCtncMeaCzKRZeE/jMBWpkTqCInh7VQCdaFaduhsa78=;
	b=4dRz2NduRWKzZT+p6tETf+XNdy/0neVnNCgYNtaMEUP6INOFt/rfr37rjRSEAQgHUMy/
	 c4ShXBrdkUsyQKrVXzaPAvRV8G7XzMOkC91MHOlmheyvTAUIeYChV+rwfBRAIdOq/5OHR
	 UvdMz+SvsxSMy7+TTy7LxSDRPC+8xGcQ3HUyr4kdS9vtFQhpVOM0KEQOkhdquogpvyK77
	 mcfof+sB66NDLHf597dcNnFbvfwm/7G3jp+2X8dmSX/3Y8Y77ga7kHyI5pYYnrWBQlKc+
	 aaocKrswWSS3dHM1Yvoa5QhQWfOnAc7TOsD0dvZZ3UDQVvWC4/M5ic1TjYGZkenCg7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wkk50zAa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F4C8606A684
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 02:24:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wkk50zAa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E885A1F00936;
	Tue,  8 Dec 2026 02:24:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796696699;
	bh=OCtncMeaCzKRZeE/jMBWpkTqCInh7VQCdaFaduhsa78=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wkk50zAapV3vnvX//5E8YEz/FjEe4GQ07kw7JYAG7tiqbK/ZR3dSPkZDtKpTiJjVc
	 PcqwDZYOwfOiE6D9NNBTV4u960fcF6MjMEmjAxAMC0EVv239nyOHTV2TTlihG34L1W
	 TR1uZR5/Gk9eexTPgf+rdGgavNkMBIg0aot1WTqbHHwwKYCVUYruMYLYlOLnC28TcI
	 4VzLpkQkzT6P0PGg1tQxmmNjXOLP8qvk3f3AgmZHxeMmiJFPpLsWK2P6qvKC7O5NsB
	 x0xfghBx40Ejr6mM7ZCMN7eW2hUPn1bS+agsZAID6t3JBjgZhjArXP4lrmDQiPPnUT
	 g/muqTMJCvw1A==
Message-ID: <sashiko-outbox-255628@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/11] iio: frequency: admv1355: add suspend and resume
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rodrigo Alencar" <rodrigo.alencar@analog.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-admv1355-driver-v1-5-4d025b50725c@analog.com>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-5-4d025b50725c@analog.com>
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
Date: Tue, 08 Dec 2026 02:24:58 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] iio: admv1355: lock inversion between clk prepare_lock and
  st->lock via SPI
- [Medium] iio: admv1355: admv1355_suspend() leaves enable_gpio low on
  SPI error
- [Medium] iio: admv1355: admv1355_resume() bound to .restore without
  chip reinit
--

commit 2206862d10e4d57fe30ffe99520b804ec0805932
Author: Rodrigo Alencar <rodrigo.alencar@analog.com>

iio: frequency: admv1355: add suspend and resume support

This commit adds system suspend and resume callbacks to the admv1355 driver,
disabling the chip via its enable GPIO and CHIP_PD register bit on suspend
and re-enabling it on resume.

> diff --git a/drivers/iio/frequency/admv1355.c b/drivers/iio/frequency/adm=
v1355.c
> index 4e579077a4284..5393bee277681 100644
> --- a/drivers/iio/frequency/admv1355.c
> +++ b/drivers/iio/frequency/admv1355.c

[ ... ]

> @@ -1512,6 +1515,42 @@ static int admv1355_probe(struct spi_device *spi)
>  	return devm_iio_device_register(dev, indio_dev);
>  }
> =20
> +/*
> + * Disable the chip while keeping the supplies on, so the register conte=
nts
> + * are retained across suspend.
> + */
> +static int admv1355_suspend(struct device *dev)
> +{
> +	struct admv1355_state *st =3D iio_priv(dev_get_drvdata(dev));
> +
> +	guard(mutex)(&st->lock);
> +
> +	gpiod_set_value_cansleep(st->enable_gpio, 0);
> +
> +	return regmap_set_bits(st->regmap, ADMV1355_REG_POWER_DOWN,
> +			       ADMV1355_CHIP_PD_MSK);
> +}

[Severity: Medium]
Does admv1355_suspend() leave st->enable_gpio low if regmap_set_bits() fail=
s?

When admv1355_suspend() returns an error, device_suspend() leaves
dev->power.is_suspended false, so device_resume() skips admv1355_resume()
during suspend-abort rollback.

The RF circuits then stay disabled once the system returns to active
operation.  Restoring st->enable_gpio to 1 on error would avoid this.

> +
> +static int admv1355_resume(struct device *dev)
> +{
> +	struct admv1355_state *st =3D iio_priv(dev_get_drvdata(dev));
> +	int ret;
> +
> +	guard(mutex)(&st->lock);
> +
> +	ret =3D regmap_clear_bits(st->regmap, ADMV1355_REG_POWER_DOWN,
> +				ADMV1355_CHIP_PD_MSK);
> +	if (ret)
> +		return ret;
> +
> +	gpiod_set_value_cansleep(st->enable_gpio, 1);
> +
> +	return 0;
> +}

[Severity: High]
Can taking st->lock around regmap SPI transfers in admv1355_suspend() and
admv1355_resume() cause an ABBA deadlock with the clock prepare_lock?

admv1355_lo_clk_notifier() runs under the global clock prepare_lock during
clk_set_rate() and takes st->lock to update the LO filters.  Conversely,
regmap SPI I/O under st->lock enters __spi_pump_transfer_message(), which
acquires prepare_lock via auto_runtime_pm on controllers like spi-cadence.c:

CPU0                              CPU1
----                              ----
lock(&st->lock)
                                  lock(&prepare_lock)
lock(&prepare_lock)
                                  lock(&st->lock)

 *** DEADLOCK ***

CPU0: admv1355_resume() -> regmap_clear_bits() -> ... ->
      cdns_spi_runtime_resume() -> clk_prepare_enable()
CPU1: clk_set_rate() -> admv1355_lo_clk_notifier()

Because prepare_lock is global, this deadlock hangs the clock subsystem as
well as the admv1355 and SPI controller.  Deferring the SPI register update
out of admv1355_lo_clk_notifier() to a workqueue would break the cycle.

> +
> +static DEFINE_SIMPLE_DEV_PM_OPS(admv1355_pm_ops, admv1355_suspend,
> +				admv1355_resume);

[Severity: Medium]
Does DEFINE_SIMPLE_DEV_PM_OPS() break hibernation restore by wiring
admv1355_resume() to .restore without re-initializing the chip?

DEFINE_SIMPLE_DEV_PM_OPS() binds admv1355_resume() to .restore, where
hibernation power-off has removed the supplies and lost volatile register
state.

Because admv1355_regmap_config has no cache, regmap_clear_bits() runs an
uncached SPI read-modify-write while ADMV1355_SDO_ACTIVE_MSK is cleared on
power-on reset, reading invalid MISO data in 4-wire mode.

admv1355_resume() also asserts st->enable_gpio without deasserting
st->reset_gpio or re-running admv1355_setup(), leaving the chip
uninitialized with the RF circuits enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-admv1355-d=
river-v1-0-4d025b50725c@analog.com?part=3D5
