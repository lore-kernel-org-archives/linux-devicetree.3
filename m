Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199156;
	b=38DIdcWYH9a4gCePZyZdwvaxc/xD/9veEe+reuZ96MbnPOCBE9KIDnZ1CMZXAyGH2aZO
	 0dfONYWYe5lbcAJ2MwYP2clt323AfBqqHj7fVrJ8T1WiEtZeImrDwZalAuBvmKfJ3q4KD
	 y0vrf3LnixuCT4qlgAjCVqbiQV8S7hHrPTLeg/EY2BbdEUPQYJD6vlioizpvFdfWp+iHM
	 aP5KeN6fwRr2x+44BUa0/QAe0xnZy7nQITbA3MnEYI+nENE33bHfwOyhHrxRLbbc2ufUq
	 Kxs1TRtLRbYi4VpjH0ccIFXeTcBiCyXJqTM5/L25Y3pXcE2Bvkgx//DJRLTYX9txZhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199156;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bMUXcVV5ovbSQCKrAWS5KLeJCY6zTqQwbPC0nDivImQ=;
	b=MRTfEA9dKvb397xtKopnq5mwAnshN6P+SW1YLT4HqmanzRlkUNQDttEIL/GcrU7SDwtn
	 8vFxH/QIB7pAqCp8SfbsoXAiEvsrOHNE4EoNQxIR0c80fxmd8/giYHXiHYhs851q07R0v
	 brp2yhHOBIUyZZmKDTTaHKK/CFo0dgmasWSL2kPtfD9f/ui0yQQ2FozWNFZ6uHzenSxrj
	 igHFPKLpFzZ6RH74kDF9s7N4BPvEZVSmTs9TE8t2F/uaJBHnNwXidahm2uxRSfwiaIB+I
	 atzBWGYJGOm1sjplNo4WzzC+YszAx5or2GL6CCY9B4Q4zIYQC88aQH/5E1J/lHvztsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=He76zF8F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ACEE606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 21:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=He76zF8F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 020FA1F01567;
	Sun, 13 Dec 2026 21:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797199156;
	bh=bMUXcVV5ovbSQCKrAWS5KLeJCY6zTqQwbPC0nDivImQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=He76zF8FbDyGJkaBxre4RVkOgf9Zujx+m11NZ3hRlf3U85xWMsyTR1O6Zv6EG0CXn
	 cdfFHUfp/+jxTnGLChuHXvVMkrUn9yx4tdq6LFvR2Ib5SO+qDldyQDyw/kKxUE2UET
	 qeUqvy53gZAv7t9YBhDsvKZLtfjiS+yA4hxKNqDEGLz+JQDOZz8S1MiOk8U49XE61G
	 4BEBHVevPNTzLwztYnfOwBjZKnTWeAcZI8CPe/CVCnYMjYFHqXQ8TvS90RZfBPy/LZ
	 A2UaG3VgPHgfwu4EsGxeYsMmN5d6HtkO3E9f9UOw4PgVIByFNx6FO/PpUablsWiknn
	 Qp0Au1yQ6ZaLw==
Message-ID: <sashiko-outbox-267334@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] iio: proximity: add Imagis ISG5320A SAR sensor
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QWRpbCBIw7xzcmV2IFRlcGU=?= <tadilhusrev@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-isg5320a-v5-2-de5c0b012d65@gmail.com>
References: <20261214-isg5320a-v5-0-de5c0b012d65@gmail.com>
 <20261214-isg5320a-v5-2-de5c0b012d65@gmail.com>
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
Date: Sun, 13 Dec 2026 21:59:15 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] iio: proximity: isg5320a_pm_ops omits system sleep and IRQ
  suspend callbacks
- [Medium] iio: proximity: isg5320a_read_sample() ignores sentinel
  values per register
- [Medium] iio: proximity: isg5320a auto-enables IRQ and ignores
  ev_enabled
- [Low] iio: proximity: isg5320a v4 changelog contradicts submitted diff
- [Low] iio: proximity: isg5320a_events_on() reads IRQSTS before
  clearing IRQSRC
- [Low] iio: proximity: isg5320a_events_off_action() misses
  synchronize_irq()
- [Low] iio: isg5320a_events_on() uses double runtime PM get instead of
  manual PM
--

commit 0fc388b16af2eea0de0fcdf481ff1f142bc2a514
Author: Adil H=C3=BCsrev Tepe <tadilhusrev@gmail.com>

iio: proximity: add Imagis ISG5320A SAR sensor driver

This commit adds an IIO driver for the Imagis ISG5320A capacitive SAR/grip
sensor over I2C, exposing one proximity channel and rising/falling threshold
events.

> - get_unaligned_be16() for the 16-bit big-endian registers.
[ ... ]
> - No synchronize_irq() either: on unbind the IRQ is freed before the
>   chip is put to sleep.
[ ... ]
> - No wakeup support for now: drop enable_irq_wake() and
>   device_init_wakeup(); use DEFINE_RUNTIME_DEV_PM_OPS() so the chip is
>   also put to sleep on system suspend.

[Severity: Low]
The v4 changelog does not match the submitted diff in a few places:

- isg5320a_pm_ops uses RUNTIME_PM_OPS() only, leaving system sleep
  callbacks omitted.
- isg5320a_events_off() still calls synchronize_irq().
- isg5320a_initialize() and isg5320a_read_sample() use be16_to_cpu() on
  __be16 buffers rather than get_unaligned_be16().

> diff --git a/drivers/iio/proximity/isg5320a.c b/drivers/iio/proximity/isg=
5320a.c
> new file mode 100644
> index 0000000000000..caff13d886d54
> --- /dev/null
> +++ b/drivers/iio/proximity/isg5320a.c
> @@ -0,0 +1,791 @@

[ ... ]

> +static int isg5320a_read_sample(struct isg5320a_data *data)
> +{
> +	__be16 buf[2];
> +	u16 v;
> +	int ret;
> +
> +	lockdep_assert_held(&data->lock);
> +
> +	ret =3D regmap_bulk_read(data->regmap, ISG5320A_REG_CDC16_T_H, buf,
> +			       sizeof(buf));
> +	if (ret)
> +		return ret;
> +
> +	/* 0x0000 and 0xFFFF are not valid samples; keep the previous value. */
> +	v =3D be16_to_cpu(buf[0]);
> +	if (v !=3D 0 && v !=3D 0xFFFF)
> +		data->cdc =3D v;
> +
> +	v =3D be16_to_cpu(buf[1]);
> +	if (v !=3D 0 && v !=3D 0xFFFF)
> +		data->base =3D v;
> +
> +	return 0;
> +}

[Severity: Medium]
Can updating data->cdc and data->base independently return bogus readings
from isg5320a_read_raw()?

Both fields start at zero with no validity flag.  On an initial read where
one register returns 0x0000 or 0xFFFF and the other is valid,
isg5320a_read_raw() subtracts against the uninitialized zero and returns a
large bogus value (or 0 if both are sentinels) instead of an error such as
-EAGAIN.

After a runtime resume, isg5320a_mode_normal() also recalibrates the chip
without invalidating the cached pair, so a sentinel in one register causes
isg5320a_read_raw() to subtract values from different calibration cycles.

[ ... ]

> +static int isg5320a_events_on(struct isg5320a_data *data)
> +{
> +	struct device *dev =3D regmap_get_device(data->regmap);
> +	unsigned int val;
> +	int ret;
> +
> +	PM_RUNTIME_ACQUIRE_AUTOSUSPEND(dev, pm);
> +	ret =3D PM_RUNTIME_ACQUIRE_ERR(&pm);
> +	if (ret)
> +		return ret;
> +
> +	guard(mutex)(&data->lock);
> +
> +	ret =3D regmap_read(data->regmap, ISG5320A_REG_IRQSTS, &val);
> +	if (ret)
> +		return ret;
> +
> +	data->close =3D val & ISG5320A_IRQSTS_PROX;
> +
> +	/* Release the INT line before unmasking the interrupt. */
> +	ret =3D regmap_read(data->regmap, ISG5320A_REG_IRQSRC, &val);
> +	if (ret)
> +		return ret;

[Severity: Low]
Can reading ISG5320A_REG_IRQSTS before ISG5320A_REG_IRQSRC desynchronize
data->close from the hardware state?

If a proximity transition happens between the two reads, the IRQSRC read
clears that interrupt while data->close still holds the old state.  When
proximity later returns to the original state, isg5320a_irq_thread() sees
close =3D=3D data->close and drops that event too.  Reading IRQSRC before
IRQSTS, as in isg5320a_read_irq_status(), avoids this window.

> +	ret =3D regmap_write(data->regmap, ISG5320A_REG_IRQFUNC,
> +			   ISG5320A_IRQFUNC_ENABLE);
> +	if (ret)
> +		return ret;
> +
> +	/* Enabled events keep the chip awake until isg5320a_events_off(). */
> +	pm_runtime_get_noresume(dev);
> +	data->ev_enabled =3D true;
> +
> +	return 0;
> +}

[Severity: Low]
As reported by Jonathan Cameron on v4 [1], taking a second runtime PM
reference with pm_runtime_get_noresume() just to keep the count elevated
after PM_RUNTIME_ACQUIRE_AUTOSUSPEND() exits scope is awkward.  Using
manual pm_runtime_resume_and_get() here with pm_runtime_put_autosuspend()
on the error paths keeps a single reference instead.

[ ... ]

> +static void isg5320a_events_off_action(void *arg)
> +{
> +	struct isg5320a_data *data =3D arg;
> +	struct device *dev =3D regmap_get_device(data->regmap);
> +
> +	guard(mutex)(&data->ev_lock);
> +
> +	if (!data->ev_enabled)
> +		return;
> +
> +	/*
> +	 * Teardown path: the IRQ is freed right after this devm action, so
> +	 * disabling the chip interrupt is best-effort, but always release the
> +	 * runtime PM reference isg5320a_events_on() took so it stays balanced
> +	 * even if the regmap write fails.
> +	 */
> +	scoped_guard(mutex, &data->lock) {
> +		regmap_write(data->regmap, ISG5320A_REG_IRQFUNC,
> +			     ISG5320A_IRQFUNC_DISABLE);
> +		data->ev_enabled =3D false;
> +	}
> +
> +	pm_runtime_put_autosuspend(dev);
> +}

[Severity: Low]
As reported by Jonathan Cameron on v4 [1], does dropping the runtime PM
reference here without synchronize_irq() allow an in-flight IRQ thread to
race with runtime suspend during unbind?

Because this devm action is registered after devm_request_threaded_irq(),
it runs before devm frees and drains the IRQ, while the driver core has
already dropped its own runtime PM reference in __device_release_driver().
Calling synchronize_irq() before pm_runtime_put_autosuspend() (or using
pm_runtime_put_noidle(), since runtime PM disable and sleep follow next)
prevents isg5320a_irq_thread() from reading a sleeping chip.

[ ... ]

> +	ret =3D devm_request_threaded_irq(dev, client->irq, NULL,
> +					isg5320a_irq_thread, IRQF_ONESHOT,
> +					"isg5320a", indio_dev);
> +	if (ret)
> +		return ret;
> +
> +	/* On unbind: after the IIO device is gone, before the IRQ is freed. */
> +	ret =3D devm_add_action_or_reset(dev, isg5320a_events_off_action, data);
> +	if (ret)
> +		return ret;
> +
> +	return devm_iio_device_register(dev, indio_dev);
> +}

[Severity: Medium]
Can auto-enabling client->irq before devm_iio_device_register(), combined
with isg5320a_irq_thread() not checking data->ev_enabled, push unsolicited
events or hit a use-after-free on probe failure?

isg5320a_irq_thread() unconditionally updates data->close and calls
iio_push_event(), which only checks whether an event chardev fd is open,
so any latched or spurious interrupt delivers threshold events even while
events are disabled.  If an interrupt arrives while
iio_device_register_eventset() is unwinding a registration error, it can
also race with freeing ev_int:

CPU0                            CPU1
devm_iio_device_register()
  iio_device_register_eventset()
    event_interface =3D ev_int
    ... (error path)
    kfree(ev_int)
                                isg5320a_irq_thread()
                                  iio_push_event()
                                    iio_event_enabled(ev_int)
                                      <-- use-after-free
    event_interface =3D NULL

Requesting the IRQ with IRQF_NO_AUTOEN (enabling/disabling it with events)
and checking data->ev_enabled under data->lock in isg5320a_irq_thread()
avoids both issues.

[ ... ]

> +/*
> + * Runtime PM only. System sleep leaves the chip as it is, as the vendor
> + * does (its suspend/resume only stop and restart the work items), so an
> + * enabled grip event can still wake the system.
> + */
> +static const struct dev_pm_ops isg5320a_pm_ops =3D {
> +	RUNTIME_PM_OPS(isg5320a_runtime_suspend, isg5320a_runtime_resume, NULL)
> +};

[Severity: Medium]
As reported by Jonathan Cameron on v3 [2], does omitting system sleep
callbacks from isg5320a_pm_ops leave the sensor active during suspend and
break IRQ handling across system suspend and resume?

device_prepare() calls pm_runtime_get_noresume(), blocking runtime
autosuspend for the duration of system sleep, so an active sensor stays
scanning throughout suspend.  With events enabled on a non-wakeup
edge-falling setup, a transition during suspend latches the active-low INT
line low while suspend_device_irqs() has the IRQ masked; with no resume
callback clearing ISG5320A_REG_IRQSRC, future interrupts stay wedged.

On I2C controllers that suspend before dpm_suspend_noirq() and resume
after dpm_resume_noirq(), isg5320a_irq_thread() can also fire while the
parent adapter is suspended, triggering __i2c_check_suspended() warnings
and -ESHUTDOWN without releasing the INT line.  Hibernation power loss
also leaves the setup table and IRQFUNC state unrestored.

[1] https://lore.kernel.org/r/20261206234409.0ac7d635@jic23-hlaptop
[2] https://lore.kernel.org/r/20261122024459.2c30cf99@jic23-hlaptop

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-isg5320a-v=
5-0-de5c0b012d65@gmail.com?part=3D2
