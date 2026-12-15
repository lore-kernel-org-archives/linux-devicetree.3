Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340160;
	b=tFMr7vc5kUNfHv3VY753hQqP11luGK7pH2Tx8+BNCX3NpbyWpCWPdkhb2EOIcntiObRr
	 oyJ40vq4+exe68B2wQjzKpUeye6vJpWKvlCkDjKZph4P0EAfEoH804XP38pXSd8iTvjXT
	 xkVEemHUG+R3MOb9BotdzgoZhaPPw804fgQ0UqApOHadr2izPuPrY7RitdXDXCUU4uMUO
	 pnFmtLiIYvYndtyjWa6b5UkQUKc+J8t8DP0sgf/ahtP7LbETXU8tTaX44CMAkkgYkXRSC
	 8dy0rvz9SnnnfUwaIgxwLYxnG//OwMKiG8TTJOAPchRmB6GBG2MKkyuCrkhC5VPaavQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340160;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W5kQ9nA/HVDp9BSsED8JSE/rus3Mrg2zyd/TA8Fay/Y=;
	b=xyKko1bXQCkVYNGFMBvG13RP/S8iEm2G+vpT+ynwVCR8jBmZPWe8qebIh+PZN4h3GyeE
	 NO9CMLc3txZw1mIiKF7c3HVw15WBrr4iMuzKcMJdaRlItwCd5wyPZydHENfYLSR/oHwDp
	 OAnhBpdwQNsZRpJrqFGcrHVTQUB4DduojgOhfzXsfcCShS9ETkBSLFCB1ZjUdtZqCEGnI
	 q57PFV7Q4TjOM5SnSCi9GkflGu0EZU3uRSqEMZ0ajFurrg0XvJCdUmEPKh8vOu6cXNvNv
	 C2+x3LxHdxEGDxAeOid01IzihXdMR1rbqhPT4dL7umoZwYlgo7e64CEt2xlOb0QOVXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHyCLETO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FDCC606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHyCLETO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A72DD1F01564;
	Tue, 15 Dec 2026 13:09:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797340159;
	bh=W5kQ9nA/HVDp9BSsED8JSE/rus3Mrg2zyd/TA8Fay/Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CHyCLETO49WKqBxIM2rTFZFpycKbNkh92PSqq1C2EjyDndAQhHWQ+D7kzWghShNLV
	 YwuKaJPgUIjuv25vvOO+i83xQ7+LkwSBOYaDBzBHjIX4ASBOrnn+uXfj+VWj7VknuR
	 GCQ6OCBjKhegKjjjmdMEBd9mz2ZG1mWhXbkykt27dQ25oWUDZxkkX29Yrcj/Apbe2h
	 xK/fGgAkMVgQrcmepg8XRP1Ai1n7ejOQQerr6VIQhB05dHnWyv1FqQvbUJXByHAlaz
	 mnpzGa9HaKBxiD4namAiiUjwvW+D1ggU1NdjDeSKJv/gMJT2dovP2m23awugsXwjZe
	 ArNXyRhWe3Peg==
Message-ID: <sashiko-outbox-270643@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 7/7] thermal/drivers/samsung: acpm-tmu: honour low if
 unpolled
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-7-46402d9fa4d8@linaro.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
 <20261215-b4-acpm-tmu-irq-storm-v4-7-46402d9fa4d8@linaro.org>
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
Date: Tue, 15 Dec 2026 13:09:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] thermal: acpm-tmu FALL[0] causes spurious IRQ storm and
  starves runtime PM
- [Low] thermal: acpm_tmu_handle_irq() gates RISE[0] on hw.inten not
  rise_high
--

commit 3a6f93bd047be23a7f4e0e35036d0be646206f96
Author: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

thermal/drivers/samsung: acpm-tmu: honour low if unpolled

This commit programs FALL[0] for unpolled thermal zones when low >=3D 0
and extends acpm_tmu_handle_irq() to check temp <=3D sensor->hw.fall_low
so the thermal core is notified when an unpolled zone cools below its
window.

> diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung=
/acpm-tmu.c
> index 8930c09929ec2..28a3b0f82805a 100644
> --- a/drivers/thermal/samsung/acpm-tmu.c
> +++ b/drivers/thermal/samsung/acpm-tmu.c

[ ... ]

> @@ -522,23 +525,28 @@ static int acpm_tmu_program_thresholds(struct therm=
al_zone_device *tz,
> =20
>  	/*
>  	 * ACPM enables both RISE[i] and FALL[i] per bit in inten, and probes
> -	 * fire independently. Track whether the core is polling so IRQ
> -	 * handling knows when BIT(8) may have masked a cleared RISE[0].
> +	 * fire independently, so cooler probes trigger FALL at low while the
> +	 * zone is above it. Use FALL[0] while the zone is not polled;
> +	 * otherwise park it at its minimum code with hysteresis =3D high.
>  	 */
>  	next.unpolled =3D !thermal_zone_is_polled(tz);
> =20
> -	/*
> -	 * Park FALL[0] at its minimum code (threshold - hysteresis =3D 0) so
> -	 * cooler probes do not raise falling interrupts inside the window; the
> -	 * core detects cooling via passive polling.
> -	 */
> -	if (high < INT_MAX) {
> +	if (low >=3D 0 && next.unpolled)
> +		next.fall_low =3D low;
> +
> +	if (high < INT_MAX || next.fall_low > -INT_MAX) {
>  		u8 high_c =3D DIV_ROUND_UP(clamp(high, 0,
>  					       U8_MAX * MILLIDEGREE_PER_DEGREE),
>  					 MILLIDEGREE_PER_DEGREE);
> +		u8 fall_c =3D 0;
> +
> +		/* FALL triggers below its threshold: floor(low / 1000) + 1 C */
> +		if (next.fall_low > -INT_MAX)
> +			fall_c =3D min(next.fall_low / MILLIDEGREE_PER_DEGREE + 1,
> +				     high_c);
> =20
>  		next.thresholds[0] =3D high_c;
> -		next.hysteresis[0] =3D high_c;
> +		next.hysteresis[0] =3D high_c - fall_c;
>  		next.inten =3D BIT(0);
>  	}

[Severity: Medium]
Can arming FALL[0] on unpolled multi-probe zones cause a continuous
spurious IRQ stream that prevents runtime suspend?

On GS101, each CPU sensor group shares one INTEN mask across multiple
probes while reporting the hottest one.  When an unpolled zone stays
above low (e.g., user-space thresholds below the 70 C switch-on trip),
cooler probes keep firing FALL[0] at 12-16 IRQs/s.

Each dropped IRQ wakes acpm_tmu_thread_fn(), runs two busy-polling ACPM
IPCs (ops->clear_tz_irq() and ops->read_temp(), both spinning via
udelay(20) in acpm_dequeue_by_polling()), and resets the 100 ms
autosuspend timer set in acpm_tmu_probe().

At a 62.5-83.3 ms inter-IRQ period, the 100 ms timer never expires, so
acpm_tmu_runtime_suspend() never disables priv->clk while the zone stays
above low, causing sustained idle power drain.

Extending acpm_tmu_handle_irq() with sensor->hw.fall_low > -INT_MAX also
adds the extra busy-polling ops->read_temp() IPC to firmware-forced
BIT(8) interrupts on unpolled zones when high =3D=3D INT_MAX.

[ ... ]

> @@ -673,18 +681,21 @@ static bool acpm_tmu_handle_irq(struct acpm_tmu_sen=
sor *sensor, bool *notify)
>  	}
> =20
>  	/*
> -	 * Ignore BIT(8) (forced enabled by firmware for slot 7) and parked
> -	 * FALL[0]. clear_tz_irq() clears every pending bit of the group,
> -	 * including any crossing latched after the regmap_field_read() loop,
> -	 * so on an unpolled zone check the temperature to catch a cleared
> -	 * RISE[0].
> +	 * BIT(8) (forced enabled by firmware for slot 7) and FALL[0] land
> +	 * here. Every probe raises FALL[0] on its own, also while the zone is
> +	 * still above low; and clear_tz_irq() clears every pending bit of the
> +	 * group, including crossings latched after the regmap_field_read()
> +	 * loop. On an unpolled zone, read the temperature to filter FALL[0]
> +	 * and catch any cleared crossing.
>  	 */
>  	if (sensor->enabled && sensor->hw.unpolled &&
> -	    sensor->hw.rise_high < INT_MAX) {
> +	    (sensor->hw.rise_high < INT_MAX ||
> +	     sensor->hw.fall_low > -INT_MAX)) {
>  		ret =3D ops->read_temp(priv->handle, priv->mbox_chan_id,
>  				     sensor->group->id, &temp);
>  		*notify =3D ret ||
> -			  temp * MILLIDEGREE_PER_DEGREE >=3D sensor->hw.rise_high;
> +			  temp * MILLIDEGREE_PER_DEGREE >=3D sensor->hw.rise_high ||
> +			  temp * MILLIDEGREE_PER_DEGREE <=3D sensor->hw.fall_low;
>  	}
> =20
>  	return true;

[Severity: Low]
Should the RISE[0] check right above this hunk gate on
sensor->hw.rise_high < INT_MAX instead of sensor->hw.inten?

drivers/thermal/samsung/acpm-tmu.c:acpm_tmu_handle_irq() {
	...
	if ((pending & ACPM_TMU_INTPEND_RISE0) && sensor->hw.inten) {
		*notify =3D true;
		return true;
	}
	...
}

acpm_tmu_program_thresholds() now sets next.inten =3D BIT(0) with
thresholds[0] =3D U8_MAX even when high =3D=3D INT_MAX and only fall_low is
active.

A stale RISE[0] carried over from a window transition, or one latched at
the firmware-clamped maximum threshold, then triggers spurious
thermal_zone_device_update() wakeups instead of falling through to the
fall_low temperature check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-acpm-tm=
u-irq-storm-v4-0-46402d9fa4d8@linaro.org?part=3D7
