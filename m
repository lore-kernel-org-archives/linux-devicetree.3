Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848915;
	b=AktQBVmZne34Lr2fbo8GknPpr13dJe3Y8lQlUkpK2UhaDZsSCG1Qd3CZhIzJ1i7nvjYL
	 DQO9mLbG9CjDVz/qbN3zhiHkMeNbjAQ8ZFfnj6kkjnQSRZARiwUwfj5+pslmaGPlr+5j8
	 6M80dRsVd6Wqx42CyqLsL2mH9N0XRPiBjdwBMI5qAty7IdpY68V+Wo/N93i1W0MUoKDRR
	 lFLw5DtBcMCCCmXHst/2hn3mVCnlmXNwh8+24xtIqCX6KbRM2IxvK1gjqK0zVMn0uL7u2
	 q194w4OLOBKBBjsyyZ6ySYrakV+qyfh0CMkyBtcF7cqTcU1lPlJmoB5gzogM4ZbCw+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848915;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5rm6l8hHVrq74KGuheEsI0Z0OfjYvJQKjgXSP00J2dU=;
	b=tSkvcSk7/rwrFcZS3DaoLGcvtvsRsnowl+tjiRjq9OdJ2E83U+8cgdMpnpvULjI/1LrJ
	 K9Cv9LiYymarRJA2wYWZ7eIbZPxmCk4Rtn7ZkSjWPv7F8liOi92WmU4OnRjs36nTjgD7i
	 ZxLrf8MMzAtbahMdPm7yODsb2w37KCqYAPOSJuZyO972V0x28Gll/wqophVgF+EX6Psbw
	 BjvRYQ+utNz6tC5CX59qeh3Shd507/c8HZTEIow5E+7oLwNVO98LlHyM6pKg+zo5sEcoq
	 eCo3VGMr9oG4hOWkamRlrDDOlXuuHMkIr3SXc0ed4Uk8qOh5vxAiSrXWmQ/bfwTbCOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g3WCfe3f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA64606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 10:28:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g3WCfe3f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51CF91F000DA;
	Mon, 21 Dec 2026 10:28:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797848915;
	bh=5rm6l8hHVrq74KGuheEsI0Z0OfjYvJQKjgXSP00J2dU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g3WCfe3fyieVzoHLu9X7an1f6mBOViphwNFZ8aiGbeZibaRpzt4dWK0pERu8ODmgk
	 0vWXO36p4pjpD4IWEJ8Zc9KR3lhtZhRA4rKH5wU1ejYZQU0iFbVxNDSdCaIpVMvEJK
	 8swNJx3snvCCStYd61M5hTxlcqSu36om2cv+rI+gGoNHRqTcpDS6wxvkldS8yYQAZQ
	 MoRrz61EIT5hVjV9IlKOYOJ0Xtf3gkCwxafizgYemkI3GmOTDNIixS7ltk+4cRnDD+
	 Fyjo4fP3fDcng3pnIYWtCEo8TgqIM6NQ23zqzI8EHNOm5DKuaIJraiJiXyGH2iguyb
	 TYru3i0xFU0Gw==
Message-ID: <sashiko-outbox-281471@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 05/11] iio: frequency: admv1355: add suspend and
 resume support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rodrigo Alencar" <rodrigo.alencar@analog.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221-admv1355-driver-v2-5-c8e081967204@analog.com>
References: <20261221-admv1355-driver-v2-0-c8e081967204@analog.com>
 <20261221-admv1355-driver-v2-5-c8e081967204@analog.com>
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
Date: Mon, 21 Dec 2026 10:28:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] iio: admv1355: admv1355_resume() bound to .restore without
  chip reinit
- [Low] iio: admv1355: admv1355_suspend() leaves optional lo-input clock
  enabled
--

commit f9d82077deda79bdcaa8e49a0b636621cd566ae9
Author: Rodrigo Alencar <rodrigo.alencar@analog.com>

iio: frequency: admv1355: add suspend and resume support

This commit adds system suspend and resume callbacks to the admv1355 driver,
powering the chip down via enable_gpio and ADMV1355_CHIP_PD_MSK on suspend
and re-enabling it on resume.

> diff --git a/drivers/iio/frequency/admv1355.c b/drivers/iio/frequency/adm=
v1355.c
> index 35b01db4c473e..52c6a13e1a0d4 100644
> --- a/drivers/iio/frequency/admv1355.c
> +++ b/drivers/iio/frequency/admv1355.c

[ ... ]

> @@ -1554,6 +1557,48 @@ static int admv1355_probe(struct spi_device *spi)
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
> +	int ret;
> +
> +	guard(mutex)(&st->lock);
> +
> +	gpiod_set_value_cansleep(st->enable_gpio, 0);
> +
> +	ret =3D regmap_set_bits(st->regmap, ADMV1355_REG_POWER_DOWN,
> +			      ADMV1355_CHIP_PD_MSK);
> +	/* A failed suspend leaves the device running */
> +	if (ret)
> +		gpiod_set_value_cansleep(st->enable_gpio, 1);
> +
> +	return ret;
> +}

[Severity: Low]
Should admv1355_suspend() also disable and unprepare st->lo_clk->clk (and
admv1355_resume() re-enable it)?

admv1355_probe() enables the optional lo-input clock via
devm_clk_get_optional_enabled().  Because lo-input is the external RF LO
source rather than a clock needed for register retention, holding its
prepare/enable count across suspend prevents upstream synthesizer providers
such as adf4377 or adf4350 from powering down their RF outputs during sleep.

If clock gating is added here, clk_disable_unprepare() and
clk_prepare_enable() should be called outside st->lock to preserve the lock
ordering in admv1355_lo_clk_work(), and guarded against double-disable on
unbind after a failed resume.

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
> +
> +static DEFINE_SIMPLE_DEV_PM_OPS(admv1355_pm_ops, admv1355_suspend,
> +				admv1355_resume);

[Severity: Medium]
Can DEFINE_SIMPLE_DEV_PM_OPS() break the device across hibernation?

DEFINE_SIMPLE_DEV_PM_OPS() wires .poweroff and .restore to
admv1355_suspend() and admv1355_resume(), but both callbacks assume the
supplies stay on and register contents are retained.  Across hibernation
power is lost, so registers reset and ADMV1355_SDO_ACTIVE_MSK is cleared.

On .restore, admv1355_resume() then runs an uncached regmap_clear_bits()
while SDO is inactive (returning invalid data and potentially corrupting
ADMV1355_REG_POWER_DOWN) and raises enable_gpio without deasserting
reset_gpio, re-running admv1355_setup(), or restoring runtime settings.

Using explicit PM ops with a .restore callback that reinitializes the chip
and restores its state would handle hibernation safely.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-admv1355-d=
river-v2-0-c8e081967204@analog.com?part=3D5
