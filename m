Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667506;
	b=Jpyi0lMZ5OEOSmrGgKwIAv3cUkgcXFiR8xBJky0veH56qisA0EYtStoIqH371XNn7Z+8
	 4ngyGVQqZRg80+6kOnBOmowNFYditu6k7XODIxswTIhOSE8kPzmJVf1d8ou6TfU0tr5oC
	 ldFA/m2hWI8uEJmVC2IhJqjcpZ26FTr/UyxWyY2Lv4GL+a2HuisMSR0tdDn64s6VT4+TT
	 WhG4rw27O3WuLlQLzxPyWpC0mMnXgU6Iy1M526kI/cqMQiuoccYAThl1UiVpiezn0pyKu
	 +Ur1hz72WnCbRKQWWW6OpYrxGdwTLHoYIntmd9RMT3os87q/gnlz03kRBoZ7N3JunsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667506;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=V/wx8u9Aiyz2Yv7lEPLGyjfh6Vvhgk12iwzB0eRX7UE=;
	b=b7xIGtF0zi2L+dhL7zwbPy0EZRUTIpLrkPiIj3lfMFOfO+JHCA5aP542fMs996+ub7a0
	 26tCQF2KjkC+GtzCUlx76I5yrjWvFxadvet9G5T1aEAO4OPMPcEC/tx4VsM0P0kt8/rl7
	 GTlodaFt15nbE/QHT+zCb+oKToUg6FFqvUxaCNzAAxMslY8ih1WeNBmICm72WK+QP5PhQ
	 IJw84GT3L/uJH31KL8RA6cvgay3U0OyJ9hJSyMLZDDmtfp/bzBeIxYNdHbCg0oh+xWTwa
	 do1wmJ5YTrD5YGTuBk6+XUUK8MF2eEvXGenMQ7ECrbGypFKGRo33z6YKChERkPO4fJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QUWAEPm3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D2FB606A33E
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 18:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QUWAEPm3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD0E71F00936;
	Mon,  7 Dec 2026 18:18:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796667506;
	bh=V/wx8u9Aiyz2Yv7lEPLGyjfh6Vvhgk12iwzB0eRX7UE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QUWAEPm316ht6a1wmtQubtKvfmqJf53Ta28SjBI9qCXtNyjIwWNYBZFsQcPz9oEzT
	 O57qA0d1LaENjyRGV9z7RVMqxH0VymXgN1yOwVP4cbNHNFq0tQdmyVTcDn+02gh7s9
	 rhxN1S2K+J8PyualEUGqnA8yGLWBBzTSs8rhlFpfysmLYLuiUPUt3IRQWsUhSMsOli
	 sA9FPR/YixYYJTVo2L1fuG+W6oeNCkLuwj88ZQU2YBzBAz7G+MXYI0Ypjcc2BbQ+Mr
	 gPTqYMZCacWYDxHNOBmXZnZo/MWw1NDl+62TX/tJMDYezpiXvvTJ4vKcx8ScMvfqKp
	 XzWwHkXnTy+Mg==
Message-ID: <sashiko-outbox-254710@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/7] thermal/drivers/samsung: acpm-tmu: fix IRQ storm
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-b4-acpm-tmu-irq-storm-v3-5-cf7a288d17cb@linaro.org>
References: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
 <20261207-b4-acpm-tmu-irq-storm-v3-5-cf7a288d17cb@linaro.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:18:25 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] thermal: acpm-tmu: stable IRQ fix regresses step_wise without
  get_trend()
- [Medium] thermal: acpm-tmu: torn sensor state on set_hysteresis()
  failure
- [Medium] thermal: acpm-tmu: unmasked clear_tz_irq() races with INTPEND
  read
--

commit b63c168a245a958d62a54e3a4d3d8368a5378700
Author: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

thermal/drivers/samsung: acpm-tmu: fix IRQ storm

This commit switches the GS101 ACPM TMU driver to use only threshold slot 0
for the upper trip bound with hysteresis[0] =3D high to park FALL[0],
configures slot 7 with the hot trip hysteresis, and limits
thermal_zone_device_update() notifications to RISE[0] interrupts.

> Stopping the interrupts also removes the sub-poll sampling that
> step_wise relies on: with this patch alone, step_wise lets the big
> cluster run into the hot trip, where the BIT(8) interrupts take over.
> "thermal/drivers/samsung: acpm-tmu: add .get_trend()" addresses that.

[ ... ]

> Fixes: 50a2c5d4062a ("thermal/drivers/samsung: Add Exynos ACPM TMU driver=
 GS101")
> Cc: stable@vger.kernel.org

[Severity: Medium]
Since this patch carries Cc: stable@vger.kernel.org while commit
"thermal/drivers/samsung: acpm-tmu: add .get_trend()" does not, will stable
backports ship the step_wise regression?

step_wise is the default thermal governor (THERMAL_DEFAULT_GOV_STEP_WISE),
and without .get_trend() it falls back to the two-sample comparison in
get_tz_trend().  As shown in the measurements above, on 8 s dual Cortex-X1
load this increases TMU interrupts from 22-37 to 85-232, pushes the big
cluster into the 100 C slot-7 hardware hot trip, and drops throughput by up
to 24%.

Because acpm_tmu_get_trend() only reads the temperature cached by
acpm_tmu_get_temp() and does not depend on this patch, ordering commit
"thermal/drivers/samsung: acpm-tmu: add .get_trend()" before this commit and
tagging it with Cc: stable@vger.kernel.org would avoid both the stable and
bisection regressions.

> diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung=
/acpm-tmu.c
> index 56f0b6c70519d..ff7a07dbd58aa 100644
> --- a/drivers/thermal/samsung/acpm-tmu.c
> +++ b/drivers/thermal/samsung/acpm-tmu.c

[ ... ]

> @@ -258,10 +261,12 @@ static int acpm_tmu_update_thresholds(struct acpm_t=
mu_sensor *sensor,
> =20
>  	ret =3D ops->set_threshold(handle, mbox_chan_id, acpm_sensor_id,
>  				 thresholds, ACPM_TMU_NUM_THRESHOLDS);
> -	if (!ret) {
> +	if (!ret)
> +		ret =3D ops->set_hysteresis(handle, mbox_chan_id, acpm_sensor_id,
> +					  hysteresis, ACPM_TMU_NUM_THRESHOLDS);
> +	if (!ret)
>  		ret =3D ops->set_interrupt_enable(handle, mbox_chan_id,
>  						acpm_sensor_id, inten);
> -	}
> =20
>  	if (was_enabled) {
>  		restore_ret =3D acpm_tmu_op_tz_control(sensor, true);

[Severity: Medium]
If ops->set_hysteresis() fails after ops->set_threshold() succeeds, can
re-enabling the sensor leave the hardware in a torn state that causes a
persistent IRQ storm?

When high decreases (for example from 90 C to 70 C), thresholds[0] is
updated to 70 while firmware retains stale hysteresis[0] =3D 90 and inten =
=3D
BIT(0).  Once acpm_tmu_op_tz_control(sensor, true) runs, FALL[0] underflows
and wraps to the highest code, raising continuous FALL[0] interrupts.

Similarly, when high transitions to INT_MAX, skipping
ops->set_interrupt_enable(..., 0) re-enables the sensor with
thresholds[0] =3D 0 and stale inten =3D BIT(0), triggering a RISE[0] and
thermal_zone_device_update() storm.  Because thermal_zone_set_trips() updat=
es
tz->prev_low_trip and tz->prev_high_trip before calling .set_trips(), the
thermal core will not retry programming while the trip window is unchanged.

[ ... ]

> @@ -442,14 +467,21 @@ static irqreturn_t acpm_tmu_thread_fn(int irq, void=
 *id)
> =20
>  	for (i =3D 0; i < priv->num_sensors; i++) {
>  		struct acpm_tmu_sensor *sensor =3D &priv->sensors[i];
> +		u32 pending;
> +
> +		if (!sensor->tzd)
> +			continue;
> =20
> -		if (!sensor->tzd || !acpm_tmu_clear_pending_irq(sensor))
> +		pending =3D acpm_tmu_clear_pending_irq(sensor);
> +		if (!pending)
>  			continue;
> =20
>  		handled =3D true;
> =20
> -		thermal_zone_device_update(sensor->tzd,
> -					   THERMAL_EVENT_UNSPECIFIED);
> +		/* Ignore BIT(8) (forced enabled by firmware for slot 7) and parked FA=
LL[0]. */
> +		if (pending & ACPM_TMU_INTPEND_RISE0)
> +			thermal_zone_device_update(sensor->tzd,
> +						   THERMAL_EVENT_UNSPECIFIED);
>  	}

[Severity: Medium]
Can clearing an ignored interrupt such as BIT(8) or FALL[0] silently drop a
RISE[0] crossing that latches before ops->clear_tz_irq() completes?

CPU                               TMU / APM
acpm_tmu_clear_pending_irq()
  regmap_field_read() -> BIT(8)
                                  probe crosses RISE[0]
                                  INTPEND |=3D BIT(0)
  ops->clear_tz_irq(tzid)
                                  clears all INTPEND bits  <-- BIT(0) lost
pending & ACPM_TMU_INTPEND_RISE0
  (false, skips zone update)

acpm_tmu_clear_tz_irq() sends ACPM_TMU_IRQ_CLEAR with only tzid and no
bitmask, so the firmware clears every pending bit for the group across the
synchronous mailbox transfer window.  Because acpm_tmu_thread_fn() now only
notifies the thermal core based on the pre-clear pending snapshot, a newly
latched RISE[0] is lost.

On an unpolled zone (polling-delay =3D <0>), the thermal core will not learn
that the zone exceeded high until a probe cools below high and crosses it
again; on a polled zone, notification is delayed until the next poll tick.
Checking the current temperature against sensor->high after clearing an
ignored interrupt would close this window without firmware protocol changes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-b4-acpm-tm=
u-irq-storm-v3-0-cf7a288d17cb@linaro.org?part=3D5
