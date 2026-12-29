Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798538468;
	b=AlKtZJreYFSQTtef9eX69rHagpW9J13qaViJw8iMKMEBp9lMBqyfRBPLLzuX4SpQDXGO
	 hUNx4IMSptVQm+jA2ZMAOnvbf4j7uTWM6JEXY4SePs9hTRXpJmsyLTmZBQEtXxc8t/VmO
	 L3iGZ/qpVeXknvgke8Fuz39x4GtKToof/2/EXOqupvr+MMm/jGcQPUwSijAiU9/taErjt
	 uCXna8QMj1lHY92pS6miwOhg/HzooJGaTG8C4CweExJbgoaD91y14kEbRgI/X4gCtp+aW
	 7kGUs0TRN/HYhKZ9hz9hH838Ph1hysg5+MWb8ko+n1Rmy+fyu/SpsS+y01+HgILwvtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798538468;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PkTvXSJqlKc5HC6PgqBkAEFn0vqa9CorWcNm+8XoIsk=;
	b=kSuMDDQQgAhVMN3sSBdA99h1ASHXUiSthmZTG1ugsUe6Noss5QCRoBOIU/bu265j6uOy
	 kmjT4a8/Cf5ZDFgQ6q2L0g2NxOl/9/vibGbYP3rLSy/jpxcz5lG6Gq8sRsY76F5DnBbmY
	 Ex6T4fDZgEbOo+Q7SFKbSzGOOoIQLKrBQsR4DMnuOBlpuHurpk/SUoS2K0KEHaTjfQg2u
	 NbLeWQI/ylLZSDO6J+JufXO5dSTr5wjUvQUTikGkfNXdD6S3zmbCpnQO3JCmKLjDp6mkf
	 DfekHnIFGx6K9SKdAgLOrvnkN0C1b6ymhH/uZ31ThZeBhUXhNE8zjt8ccwefp9vCmKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M6+K8tH2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E957606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 10:01:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M6+K8tH2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 869F21F000DA;
	Tue, 29 Dec 2026 10:01:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798538467;
	bh=PkTvXSJqlKc5HC6PgqBkAEFn0vqa9CorWcNm+8XoIsk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M6+K8tH2G6apnbIN54PKzfs7/xpIg1XYZR78uUwG291+pY25wHkmLrSi5ogGJhJsF
	 YaD70u0p+f8lAB97mYu3z/xE7TOqtntJOpuADoun8R4VrakLofjXpHlZ/4NJKLCK4g
	 qSjHwFjWxJFAdDoeWiIWSmTZuwAvGFVo9ItZzGAjtc1JlNy3xt4fZA64Td8kouz6+I
	 Yn4s/Xk9zhHqcesvNlKYw4LlKO84uNZrKRo6aLxXhCWGq17eQEdG8dmTXsQeL8wmKT
	 7Ht8Gs86Kiiwxq8VF4kxIoCqYWSECtM85NR0LXl2AmBOVGYjUKAjZtgscs8yB77Vr2
	 5ejA+/ZAgYTsg==
Message-ID: <sashiko-outbox-291337@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] iio: chemical: Add support for Sensirion SGP41
Reply-To: sashiko-reviews@lists.linux.dev
To: "Akshat Chandra" <notmissinge@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261229094756.105166-3-notmissinge@gmail.com>
References: <20261229094756.105166-1-notmissinge@gmail.com>
 <20261229094756.105166-3-notmissinge@gmail.com>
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
Date: Tue, 29 Dec 2026 10:01:07 +0000

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] iio: sgp41: propagating pm_runtime_put_autosuspend() breaks
  reads
- [High] iio: sgp41: sgp41_cleanup() races with runtime PM and
  double-suspends
- [Medium] iio: sgp41: regulator_set_voltage() in sgp41_probe() breaks
  supplies
- [Medium] iio: sgp41: sgp41_probe() leaks VDD enable and runtime PM ref
  on error
- [Medium] iio: sgp41: sgp41_cleanup() leaks VDD enable on I2C
  heater-off error
- [Medium] iio: sgp41: 1s autosuspend delay repeatedly resets 9s
  conditioning
- [Medium] iio: sgp41: holding mutex across 9s uninterruptible msleep()
  stalls
- [Medium] iio: chemical: sgp41: heater left active after failed
  conditioning
- [Medium] iio: chemical: sgp41: sgp41_run_conditioning() skips final
  950 ms wait
- [Low] iio: sgp41: deprecated extend_name used in sgp41_channels
- [Low] iio: sgp41: sgp41_write_raw() ignores val2 and truncates
  fractions
- [Low] iio: chemical: sgp41: missing 1 ms wait after turn_heater_off
  command
--

commit ad16971726ff009e80e9ef4ae7f796fa5c571a2b
Author: Akshat Chandra <notmissinge@gmail.com>

iio: chemical: Add support for Sensirion SGP41

This commit adds an I2C IIO driver for the Sensirion SGP41 gas sensor,
supporting raw VOC and NOx resistance reads, temperature and humidity
compensation, sensor conditioning, CRC validation, and runtime PM.

> diff --git a/drivers/iio/chemical/sgp41.c b/drivers/iio/chemical/sgp41.c
> new file mode 100644
> index 0000000000000..3f83be060dd9e
> --- /dev/null
> +++ b/drivers/iio/chemical/sgp41.c
> @@ -0,0 +1,571 @@

[ ... ]

> +static const struct iio_chan_spec sgp41_channels[] =3D {
> +	{
> +		.type =3D IIO_RESISTANCE,
> +		.channel =3D SRAW_VOC,
> +		.extend_name =3D "voc",
> +		.info_mask_separate =3D BIT(IIO_CHAN_INFO_RAW),
> +	},
> +	{
> +		.type =3D IIO_RESISTANCE,
> +		.channel =3D SRAW_NOX,
> +		.extend_name =3D "nox",
> +		.info_mask_separate =3D BIT(IIO_CHAN_INFO_RAW),
> +	},

[Severity: Low]
Should these new IIO_RESISTANCE channels avoid the deprecated extend_name
field?  struct iio_chan_spec documents extend_name as deprecated in favor of
iio_info->read_label().

Using extend_name without indexed =3D 1 creates non-standard sysfs filenames
(in_resistance_voc_raw and in_resistance_nox_raw) instead of indexed channe=
ls
paired with per-channel labels.

[ ... ]

> +static int sgp41_heater_off(struct sgp41_data *data)
> +	__must_hold(&data->lock)
> +{
> +	u8 heater_off_cmd[2] =3D { SGP41_TURN_HEATER_OFF_MSB, SGP41_TURN_HEATER=
_OFF_LSB };
> +	int ret;
> +
> +	ret =3D i2c_master_send(data->client, heater_off_cmd,
> +			      sizeof(heater_off_cmd));
> +	if (ret !=3D sizeof(heater_off_cmd)) {
> +		dev_warn(&data->client->dev,
> +			 "i2c_master_send ret: %d sizeof: %zu\n",
> +			 ret, sizeof(heater_off_cmd));
> +		return ret < 0 ? ret : -EIO;
> +	}
> +	data->conditioned =3D false;

[Severity: Low]
Does sgp41_heater_off() need to wait 1 ms for the turn_heater_off command
(0x3615) to complete?

When data->vdd is absent or always-on, the sensor stays powered across
sgp41_runtime_suspend(), and sgp41_runtime_resume() only sleeps 600 us
(SGP41_POWER_UP_DELAY_US).  A read arriving immediately after suspend can
then send execute_conditioning while the sensor is still busy, failing with
an I2C NACK.

[ ... ]

> +static int sgp41_run_conditioning(struct sgp41_data *data)
> +	__must_hold(&data->lock)
> +{
> +	struct sgp41_tg_measure tg =3D {
> +		.command =3D { SGP41_COMMON_MSB,
> +			SGP41_EXECUTE_CONDITIONING_LSB },
> +	};
> +	int i;
> +	int ret;
> +
> +	for (i =3D 0; i < SGP41_COND_ITERATIONS; i++) {
> +		temp_rht_payload(data, &tg);
> +		ret =3D i2c_master_send(data->client, (const char *)&tg,
> +				      sizeof(tg));
> +		if (ret !=3D sizeof(tg)) {
> +			dev_warn(&data->client->dev,
> +				 "i2c_master_send ret: %d sizeof: %zu\n",
> +				 ret, sizeof(tg));
> +			return ret < 0 ? ret : -EIO;
> +		}

[Severity: Medium]
As reported by Jonathan Cameron on v2 [1], does sgp41_run_conditioning()
leave the hotplate heater turned on if i2c_master_send() fails after the
first iteration?

Because data->conditioned stays false and neither sgp41_run_conditioning()
nor sgp41_measure_raw() calls sgp41_heater_off() on error, a follow-up read
starts another full 10-second conditioning loop without turning the heater
off first, risking exceeding the 10-second conditioning limit and degrading
the NOx sensing material.

> +	/*
> +	 * Delay for every conditioning cmd execution: 50ms.
> +	 * For maintaining the 1sec gap we add 950ms delay.
> +	 */
> +		msleep(50);
> +
> +		if (i !=3D SGP41_COND_ITERATIONS - 1)
> +			msleep(950);
> +	}

[Severity: Medium]
Does skipping msleep(950) on the last iteration cut conditioning short to
9.05 seconds instead of 10 seconds?

sgp41_measure_raw() immediately sends measure_raw (0x2619) only 50 ms after
the 10th execute_conditioning command, cutting short the 10th second of NOx
hotplate conditioning and potentially degrading initial NOx readings.

[ ... ]

> +static int sgp41_measure_raw(struct sgp41_data *data,
> +			     u16 *voc_raw, u16 *nox_raw)
> +{
> +	struct sgp41_tg_measure tg =3D {
> +		.command =3D { SGP41_COMMON_MSB,
> +			SGP41_MEASURE_RAW_LSB },
> +	};
> +	struct sgp41_tg_result tgres;
> +	u8 crc;
> +	int ret;
> +
> +	guard(mutex)(&data->lock);
> +
> +	temp_rht_payload(data, &tg);
> +
> +	if (!data->conditioned) {
> +		ret =3D sgp41_run_conditioning(data);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Does holding data->lock across the uninterruptible msleep() calls in
sgp41_run_conditioning() stall callers and power management for over 9
seconds?

Because sgp41_run_conditioning() uses msleep() rather than
msleep_interruptible(), userspace readers sit unkillable in D-state during
conditioning, while unrelated in-memory out_temp_raw /
out_humidityrelative_raw accesses, system suspend, and device unbind all
block on data->lock for the entire cycle.

[ ... ]

> +static int sgp41_read_pm_managed(struct sgp41_data *data,
> +				 u16 *voc_raw, u16 *nox_raw)
> +{
> +	int ret;
> +
> +	ret =3D pm_runtime_resume_and_get(&data->client->dev);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D sgp41_measure_raw(data, voc_raw, nox_raw);
> +	if (ret) {
> +		pm_runtime_put_autosuspend(&data->client->dev);
> +		return ret;
> +	}
> +
> +	ret =3D pm_runtime_put_autosuspend(&data->client->dev);
> +	if (ret)
> +		return ret;
> +
> +	return 0;
> +}

[Severity: High]
Does propagating the return value of pm_runtime_put_autosuspend() break VOC
and NOx reads?

When CONFIG_PM is disabled, pm_runtime_put_autosuspend() calls the stub
__pm_runtime_suspend() which unconditionally returns -ENOSYS, failing every
read.  Under CONFIG_PM, normal runtime PM returns such as -EAGAIN on a
concurrent read also discard valid measurements.

Worse, if pm_runtime_put_autosuspend() returns 1 (already RPM_SUSPENDED),
sgp41_read_raw() returns 1 (IIO_VAL_INT) without initializing *val, causing
iio_read_channel_info() to format 4 bytes of uninitialized stack memory to
userspace.  Ignoring the return value of pm_runtime_put_autosuspend() here
avoids all three issues.

[ ... ]

> +static int sgp41_write_raw(struct iio_dev *indio_dev,
> +			   struct iio_chan_spec const *chan, int val,
> +			   int val2, long mask)
> +{
> +	struct sgp41_data *data =3D iio_priv(indio_dev);
> +
> +	switch (mask) {
> +	case IIO_CHAN_INFO_RAW:
> +		switch (chan->type) {
> +		case IIO_TEMP: {
> +			if (val < -45000 || val > 130000)
> +				return -EINVAL;
> +
> +			guard(mutex)(&data->lock);
> +			data->temp =3D val;
> +			return 0;
> +		}
> +		case IIO_HUMIDITYRELATIVE: {
> +			if (val < 0 || val > 100000)
> +				return -EINVAL;
> +
> +			guard(mutex)(&data->lock);
> +			data->rht =3D val;
> +			return 0;
> +		}

[Severity: Low]
Can fractional inputs bypass validation here because sgp41_write_raw()
ignores val2 and sgp41_info omits write_raw_get_fmt?

Without write_raw_get_fmt, the IIO core parses writes as fixed-point values,
so writing -0.5 to out_humidityrelative_raw yields val =3D 0 and val2 =3D
-500000, bypassing val < 0 and silently setting data->rht to 0.  Providing
write_raw_get_fmt returning IIO_VAL_INT (or rejecting val2 !=3D 0) fixes th=
is.

[ ... ]

> +static int sgp41_suspend(struct device *dev)
> +{
> +	struct i2c_client *client =3D to_i2c_client(dev);
> +	struct iio_dev *indio_dev =3D i2c_get_clientdata(client);
> +	struct sgp41_data *data =3D iio_priv(indio_dev);
> +
> +	int ret;
> +
> +	guard(mutex)(&data->lock);
> +
> +	ret =3D sgp41_heater_off(data);
> +	if (ret)
> +		return ret;
> +
> +	if (data->vdd) {
> +		ret =3D regulator_disable(data->vdd);
> +		if (ret)
> +			return ret;
> +	}
> +	return 0;
> +}

[Severity: Medium]
Does an I2C failure in sgp41_heater_off() leak data->vdd's enable count
during irreversible devres teardown via sgp41_cleanup()?

sgp41_cleanup() ignores the error return from sgp41_suspend(), so returning
early before regulator_disable(data->vdd) leaves data->vdd enabled when
devm_regulator_release() runs _regulator_put(), triggering
WARN_ON(regulator->enable_count) and leaking the regulator use count.

> +static void sgp41_cleanup(void *arg)
> +{
> +	struct sgp41_data *data =3D arg;
> +
> +	sgp41_suspend(&data->client->dev);
> +}

[Severity: High]
Can sgp41_cleanup() double-suspend the sensor and race with runtime PM on
unbind?

sgp41_probe() registers sgp41_cleanup() after
devm_pm_runtime_set_active_enabled(), so LIFO devres unwinding runs
sgp41_cleanup() while runtime PM is still active and before
pm_runtime_disable_action():

CPU0                              CPU1
sgp41_cleanup()
  sgp41_suspend()
    mutex_lock(&data->lock)
    sgp41_heater_off()
    regulator_disable(vdd)
    mutex_unlock(&data->lock)
                                  sgp41_runtime_suspend()
                                    sgp41_suspend()
                                      mutex_lock(&data->lock)
                                      sgp41_heater_off()
                                      regulator_disable(vdd) <-- unbalanced

Even without a race, unbinding while already RPM_SUSPENDED calls
sgp41_suspend() a second time (hitting WARN("unbalanced disables") in
_regulator_disable() or sending I2C to an unpowered chip), and unbinding
while RPM_ACTIVE suspends in sgp41_cleanup() before
pm_runtime_disable_action() -> pm_runtime_dont_use_autosuspend() ->
rpm_idle() synchronously calls sgp41_runtime_suspend() again.  Concurrent
sgp41_runtime_resume() can also re-enable data->vdd without holding
data->lock.

Registering sgp41_cleanup() before devm_pm_runtime_set_active_enabled() and
skipping suspend when pm_runtime_status_suspended(dev) is true avoids this.

[ ... ]

> +	/* As per datasheet the vdd,vddh must be between 1.7 V to 3.6 V */
> +	if (data->vdd) {
> +		ret =3D regulator_set_voltage(data->vdd, 1700000, 3600000);
> +		if (ret) {
> +			dev_err(dev, "failed to set VDD voltage\n");
> +			return ret;
> +		}

[Severity: Medium]
Does calling regulator_set_voltage(data->vdd, 1700000, 3600000) break probe
on voltage-less fixed regulators and lower shared rails?

A fixed or GPIO-switched regulator without microvolt properties leaves
fixed_uV as 0, causing regulator_set_voltage() to fail with -EINVAL and
abort probe.  On an adjustable or shared PMIC rail, requesting a 1.7V-3.6V
range drives the rail toward 1.7V even if the I2C bus pull-ups operate at a
higher voltage; supply voltage selection should be left to board or DT
constraints.

> +		ret =3D regulator_enable(data->vdd);
> +		if (ret)
> +			return dev_err_probe(dev, ret,
> +					"failed to enable VDD\n");
> +	}
> +	fsleep(SGP41_POWER_UP_DELAY_US);
> +
> +	pm_runtime_get_noresume(dev);
> +	ret =3D devm_pm_runtime_set_active_enabled(dev);
> +	if (ret)
> +		return dev_err_probe(dev, ret,
> +			     "failed to activate/enable runtime PM\n");
> +
> +	ret =3D devm_add_action_or_reset(dev, sgp41_cleanup, data);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Do these error returns leak data->vdd's enable count and the runtime PM
usage_count?

If devm_pm_runtime_set_active_enabled() fails, sgp41_probe() returns
without disabling data->vdd (triggering WARN_ON(regulator->enable_count) in
_regulator_put() during devres unwind) and without calling
pm_runtime_put_noidle(dev).  A failure in devm_add_action_or_reset() also
skips pm_runtime_put_noidle(dev), leaking dev->power.usage_count.

> +	pm_runtime_set_autosuspend_delay(dev, 1000);
> +	pm_runtime_use_autosuspend(dev);
> +	pm_runtime_put(dev);

[Severity: Medium]
Does a 1-second autosuspend delay repeatedly force a 9-second conditioning
stall during normal periodic polling?

Any idle gap over 1 second (including 1 Hz polling with normal scheduling
jitter) triggers sgp41_runtime_suspend() -> sgp41_heater_off(), clearing
data->conditioned and making the next read block in sgp41_run_conditioning()
instead of completing in 50 ms.

[1] https://lore.kernel.org/r/20261122203101.453545fd@jic23-hlaptop

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229094756.1051=
66-1-notmissinge@gmail.com?part=3D2
