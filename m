Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668825;
	b=nUqTAotTkr7aEgVEAdv2aFHqk9GSn9eEsLWHLI1ai+8AMSdyxso2ECPCVxtEl8ds1hv+
	 st/9YFJhrhfl4bxsSBoVx6eebYUOq/tV1EgI9Dx9di6eUPz0EhJuX/Cq3zbUqFTMOE6JK
	 fCzI4UVr9Z9OTuD3ZCEmoAfys2vMaNw0MVLQp9JlYQJIA2D2lj2ApKF0THdBKmr1PQ+q+
	 czNSBEVjBkYagKgL+Ub20jXIMXziNZVP/MsOHYONxoOsO/64+rV/tO0NbAXfWnlBVsYfx
	 bM3HNci3/KMpfOV0CeCY62OdWGMPNdkjcUGMWcvO9PBom4RUQTUO+R0IZrdn0W3K9JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668825;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=nUlmGcrRGdPjV2+RYkl8YpT44s0BkA7r/l3086+J6II=;
	b=WXN419GcKfoytbUu4xim0JaPtBoUbK6q5o0HOcyJ0s5+GARaAfmWYl4vo1eGIP5brxMx
	 55o8P6+V1bae2PYbEU5L76qRDTs2rF87gOa/uyhCB0WqDS1O62UGLyd8MorTPfBZctEEv
	 D6xkXIfSdgy5yQfNZ3Op+WLVmuzmcVnihhZVI1XdPQPyuPmMongYsVvHg91HAPi7cZpq4
	 UKiZNcO+CGsBhQNpcMGiWOCOClLZ9O9RJweMC7rvsI4x0Cb4lekEKOlDBFaTJt3BdAVd4
	 Xrm/kZ4ayUqy45pIG0x1yD8A8I/Iq5x5x9NjxAZmnhwnBVc6GIINc81anfKgDLrbVag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j2C8isB1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 163AC606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 18:40:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j2C8isB1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9C0E1F0093B;
	Mon,  7 Dec 2026 18:40:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796668824;
	bh=nUlmGcrRGdPjV2+RYkl8YpT44s0BkA7r/l3086+J6II=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j2C8isB1AWYWIbEmG7dO714+Gtk+NT1texRH8qEKSEcsu9LIXE95lXchqDu7F2Fz8
	 lVo2ow0DKNJgqTfubbRhCDTRycI1z+cnBar/LvidEMEq/UV3a2lvcvst1qTjritMjV
	 yKJQDuzTWwuSiQcVWNp3IofelL5QprPPgMlsn55MHyxCTDHlmfyV0O7EEATCPsDT/X
	 asqfFW/8pjjCViuERgXakW36Pc4/aJgIReAC0XVl+0lXznCAfZw3HIxM6sXK1CHc9Q
	 8iJpx1VLFbo2iKiyscJuCGM9M4Dsw2NrrN4z82wI6IMAfnyKB4LgWYG8GqjYuSAgI2
	 R7snMxF4dMaVg==
Message-ID: <sashiko-outbox-254757@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/7] thermal/drivers/samsung: acpm-tmu: honour low if
 unpolled
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-b4-acpm-tmu-irq-storm-v3-6-cf7a288d17cb@linaro.org>
References: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
 <20261207-b4-acpm-tmu-irq-storm-v3-6-cf7a288d17cb@linaro.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:40:24 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] thermal: acpm-tmu: stale fall_low on set_interrupt_enable()
  failure
- [Medium] thermal: acpm-tmu: read-then-clear-all race in
  acpm_tmu_clear_pending_irq()
--

commit 2b7355eb1c663e2a67b93cd51f9a9ba44bd6fc1d
Author: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

thermal/drivers/samsung: acpm-tmu: honour low if unpolled

This commit arms the FALL[0] comparator when low is non-negative and high is
at or below the lowest passive trip, and reads the zone temperature on
FALL[0] interrupts before notifying the thermal core.

> diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung=
/acpm-tmu.c
> index ff7a07dbd58aa..6331bec60b43c 100644
> --- a/drivers/thermal/samsung/acpm-tmu.c
> +++ b/drivers/thermal/samsung/acpm-tmu.c

[ ... ]

> @@ -267,6 +270,8 @@ static int acpm_tmu_update_thresholds(struct acpm_tmu=
_sensor *sensor,
>  	if (!ret)
>  		ret =3D ops->set_interrupt_enable(handle, mbox_chan_id,
>  						acpm_sensor_id, inten);
> +	if (!ret)
> +		sensor->fall_low =3D fall_low;
> =20
>  	if (was_enabled) {
>  		restore_ret =3D acpm_tmu_op_tz_control(sensor, true);

[Severity: Medium]
Can sensor->fall_low go stale if ops->set_interrupt_enable() fails after
ops->set_threshold() and ops->set_hysteresis() have already succeeded?

When moving from a parked FALL[0] window (where BIT(0) is already set in
INTEN and sensor->fall_low is -INT_MAX) to an armed window, the new
comparator is committed and the sensor is still re-enabled on failure.

Because thermal_zone_set_trips() commits the window before calling
set_trips() and does not retry, acpm_tmu_below_low() then sees -INT_MAX and
drops valid FALL[0] interrupts, leaving an unpolled zone stuck after coolin=
g.

Updating sensor->fall_low right after ops->set_hysteresis() succeeds would
keep it in sync with the programmed comparator.

[ ... ]

> @@ -452,6 +482,27 @@ static u32 acpm_tmu_clear_pending_irq(struct acpm_tm=
u_sensor *sensor)
>  	return pending;
>  }
> =20
> +/*
> + * Every probe raises FALL[0] on its own, also while the zone, which rea=
ds
> + * as its hottest probe, is still above low.
> + */
> +static bool acpm_tmu_below_low(struct acpm_tmu_sensor *sensor)
> +{
> +	struct acpm_tmu_priv *priv =3D sensor->priv;
> +	const struct acpm_tmu_ops *ops =3D &priv->handle->ops->tmu;
> +	int temp =3D 0, ret;
> +
> +	guard(mutex)(&sensor->lock);
> +
> +	if (sensor->fall_low =3D=3D -INT_MAX || !sensor->enabled)
> +		return false;
> +
> +	ret =3D ops->read_temp(priv->handle, priv->mbox_chan_id,
> +			     sensor->group->id, &temp);
> +
> +	return ret || temp * MILLIDEGREE_PER_DEGREE <=3D sensor->fall_low;
> +}
> +
>  static irqreturn_t acpm_tmu_thread_fn(int irq, void *id)
>  {
>  	struct acpm_tmu_priv *priv =3D id;
> @@ -478,8 +529,10 @@ static irqreturn_t acpm_tmu_thread_fn(int irq, void =
*id)
> =20
>  		handled =3D true;
> =20
> -		/* Ignore BIT(8) (forced enabled by firmware for slot 7) and parked FA=
LL[0]. */
> -		if (pending & ACPM_TMU_INTPEND_RISE0)
> +		/* Ignore BIT(8) (forced enabled by firmware for slot 7). */
> +		if ((pending & ACPM_TMU_INTPEND_RISE0) ||
> +		    ((pending & ACPM_TMU_INTPEND_FALL0) &&
> +		     acpm_tmu_below_low(sensor)))
>  			thermal_zone_device_update(sensor->tzd,
>  						   THERMAL_EVENT_UNSPECIFIED);
>  	}

[Severity: Medium]
Can acpm_tmu_clear_pending_irq() wipe a newly latched RISE[0] or FALL[0]
event without notifying the thermal core?

acpm_tmu_clear_tz_irq() sends ACPM_TMU_IRQ_CLEAR with only the tzid and no
pending-bit mask, so firmware clears all pending bits for the sensor group,
including any bit that latched after the regmap_field_read() loop:

acpm_tmu_thread_fn()              TMU hardware
acpm_tmu_clear_pending_irq()
  regmap_field_read() -> FALL0
                                  hotter probe crosses high
                                  latches RISE0 in INTPEND
  ops->clear_tz_irq()             clears both FALL0 and RISE0
acpm_tmu_below_low()
  ops->read_temp() -> >=3D high
  returns false                   <-- RISE0 crossing dropped

The same race happens when a BIT(8) interrupt clears a newly latched FALL[0]
while a hot trip is below the lowest passive trip: acpm_tmu_thread_fn()
skips both acpm_tmu_below_low() and thermal_zone_device_update(), and
because FALL[0] is edge-triggered, it will not re-fire once probes stay
below the threshold, leaving an unpolled zone with a stale trip window.

Checking the post-clear ops->read_temp() reading against both window bounds
in acpm_tmu_below_low() (and doing so when BIT(8) is cleared on an unpolled
zone) would avoid dropping events wiped during clear_tz_irq().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-b4-acpm-tm=
u-irq-storm-v3-0-cf7a288d17cb@linaro.org?part=3D6
