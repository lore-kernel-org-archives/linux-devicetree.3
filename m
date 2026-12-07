Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670209;
	b=qUIp/mP85ZJ6MKFO1Ip4kyhYViKlBMUvikYUXuuu+3eI+nIr4m4mWqvllmd5OZsfbqFc
	 3w6eZ9QLSOuat9P+SERRkxDx5W06ZSqxadILSuXajQpqb8+FAckq92kNX8Vo+YXS5daXe
	 7AYpwRnbDeRAp1SkHJHoMlx5dFxf7tysWzpNb7AIF428kQWK3Jy80E+Zv+E/ogLtaeX7K
	 zu3WcAa77bfO9rMkAkI1+B+AawRCTv4Is0+N5pCigzG2G3cT/eOILK4dx3uz+moDOfG9t
	 SjimEcCmzG4b+CfQ3RnbcByTgpZDFHaGqwrJtwGpka7+CwCxaHjxZvUyDF1gs7uXIig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670209;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=jGhDif0IWX19VwO0v5lIPlVENVkpL6Ryl4xx4pCHoms=;
	b=gIYAY5knQ6awMfY+bkRBEnSDlNiqgvHzIuROOsEqMlN9SMZ/6QlEztbLBhmYpjFWsgbq
	 +rNe0K7MXurq0Ytwpd/D3y/jnmDMwDpCL6bGOcNUoExmzycUKht4Dh12ld+qaewauchk2
	 4RtCH5WQDPePC4o5vCbEbercH/+h/9iXGEklbQvdsmWB88t5KIa+bS7FwlPvf4eMYqJ3o
	 gQZ2GeXIBEWFxGpGmO2/h2OTE/RXCqG4GeeeV5QK+xcFxxRCgGSA4KcttXHhzg4/KODig
	 d4pZ5nRUH5pS8QMrPD+gV5qX591y6sG+JsIE1j9U6J38rXg7aFMb/frrYlOvlVIoU+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YbghnVps;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75284606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 19:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YbghnVps
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A8E71F00936;
	Mon,  7 Dec 2026 19:03:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670209;
	bh=jGhDif0IWX19VwO0v5lIPlVENVkpL6Ryl4xx4pCHoms=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YbghnVpsH3TMv1UNWqheYJe4wL9kSYvEPrZpgyj6AaBBq+S8tLfOT4310cq1cXxSz
	 n9SGaQ/itjUmskrGvBLNevlKfoA8Xu7JRDrc/PZ0+ksJN+j32MB2TVw/xQbiGPoqqg
	 FhH9fvd5JFzo1gMiuq0Ct5c2caC0fk0MVfW2DwAC/gAM1XZSuOmwgI7afH7hpCOJQh
	 F8GIXfiausbgIwJxJ0oEabxboYVfrg+p4bM/jY5/cJ2zkF3W2WBZqP+HlqJGTt8pwI
	 TwlI8LHEb6TOeNvzRNFbF9d1vTgqwqNRKyX1mABWxKSZWGBc3mirGiavwELu2R+8AT
	 K/d1EbA9Sx/BQ==
Message-ID: <sashiko-outbox-254815@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 7/7] thermal/drivers/samsung: acpm-tmu: add
 .get_trend()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-b4-acpm-tmu-irq-storm-v3-7-cf7a288d17cb@linaro.org>
References: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
 <20261207-b4-acpm-tmu-irq-storm-v3-7-cf7a288d17cb@linaro.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:03:28 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] thermal: acpm_tmu_get_trend() ignores direction and omits
  stable trend
--

commit c73543955164889a26070e473721db26d8b5b8a0
Author: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

thermal/drivers/samsung: acpm-tmu: add .get_trend()

This commit caches the last temperature read in acpm_tmu_get_temp() and
adds a .get_trend() callback that returns THERMAL_TREND_RAISING at or
above the trip temperature and THERMAL_TREND_DROPPING below it.

> diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung=
/acpm-tmu.c
> index 6331bec60b43c..c6dd81d529cb2 100644
> --- a/drivers/thermal/samsung/acpm-tmu.c
> +++ b/drivers/thermal/samsung/acpm-tmu.c

[ ... ]

> @@ -235,6 +236,26 @@ static int acpm_tmu_get_temp(struct thermal_zone_dev=
ice *tz, int *temp)
>  		return ret;
> =20
>  	*temp =3D acpm_temp * MILLIDEGREE_PER_DEGREE;
> +	sensor->temp =3D *temp;
> +
> +	return 0;
> +}
> +
> +static int acpm_tmu_get_trend(struct thermal_zone_device *tz,
> +			      const struct thermal_trip *trip,
> +			      enum thermal_trend *trend)
> +{
> +	struct acpm_tmu_sensor *sensor =3D thermal_zone_device_priv(tz);
> +
> +	if (sensor->temp =3D=3D THERMAL_TEMP_INVALID)
> +		return -EINVAL;
> +
> +	/*
> +	 * Cluster temperatures swing faster than polling can track, so a
> +	 * two-sample delta is unreliable.
> +	 */
> +	*trend =3D sensor->temp >=3D trip->temperature ? THERMAL_TREND_RAISING :
> +						      THERMAL_TREND_DROPPING;
> =20
>  	return 0;
>  }

[Severity: Medium]
Does omitting THERMAL_TREND_STABLE here force step_wise to oscillate
between cooling states on every passive poll?

In gov_step_wise.c, get_target_state() only holds instance->target when
the trend is THERMAL_TREND_STABLE.  Because acpm_tmu_get_trend() never
returns THERMAL_TREND_STABLE, step_wise cannot hold any intermediate CPU
cooling state while throttled and steps cur_state by +/-1 on every poll.

With polling-delay-passive =3D <10> on the GS101 CPU zones, this drives up
to 100 OPP transitions per second per throttled cluster via
cpufreq_set_cur_state() -> acpm_dvfs_set_rate() -> acpm_do_xfer(),
contending on achan->tx_lock with udelay(20) polling each time.

Inside the hysteresis band below trip->temperature, throttle is still true
in thermal_zone_trip_update(), yet acpm_tmu_get_trend() reports
THERMAL_TREND_DROPPING even while temperature is rising toward the trip.

Returning THERMAL_TREND_STABLE when sensor->temp equals trip->temperature
(or within a deadband around it) would let step_wise settle on a
steady-state OPP instead of hunting on every poll.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-b4-acpm-tm=
u-irq-storm-v3-0-cf7a288d17cb@linaro.org?part=3D7
