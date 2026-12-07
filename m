Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660191;
	b=rb4cUumxlJF/wM//06hzi5eGvcU3tuq7HKYEwFChuFlCKsHiJLWhhiiaGqSD57gzXKKP
	 6MtnFMIkxgWfpUMzWyfq+LKPb84q/lAGnbFsZInPuE4vwor/U9TRLwXX7B5+UfPR4SzJo
	 rruY1waz6IcET2THtWsyCWS07LqxF0gmkJwpUsrDqM5YjqSfSGZbWWSOWjjh/2EWvWoiH
	 k90SSE4vNB8zNvgE0mgGWB5pFMdHfdYU2gKnXGdvOS+Bp+vBGhu2i8s5/ot/U1fTpF91a
	 NVxzO/nToNwsCjGqwy9NzaZ2YHSe3MN86255ngHa/P/eerDKsylPYn5nYb3Cl99nLYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660191;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=u37s/mWlseFcHyKUDBMFL/xASgY08GA91j8fCEgQMFM=;
	b=n/culg60cQwjn8XXrdUxkOqo3urv78QoLjCY1yYyLzNXqvIGHX4Pj5md4QcdC35lpZGo
	 koCQIKj5I/Kjxt3LrXLRpbUs7nR8BEIkq09F1m2slR3IgnlkjcfL73xtIN5TB4oeFDjLE
	 icWfow6J9lNdPUYEglU1vTBQjWhhiUIZXSuUa+eVM/aHnWJeQXk7Yjy3SNFFaF8xgVDZQ
	 XIMvVyengpPgJVKfGViE4eDh5AdTIHGSrxsPo4Yr9f57szkmoGnt5P56vd3drqXoW3bi8
	 +JQtXaePH9T+UXqr6bKWoRAS+dSAPjEuZARU6A1tCCzcjj4a/xLrPrBPGnmcSA6sfIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LiIpSv8e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C993D606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 16:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LiIpSv8e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B85C61F0093B;
	Mon,  7 Dec 2026 16:16:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660190;
	bh=u37s/mWlseFcHyKUDBMFL/xASgY08GA91j8fCEgQMFM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LiIpSv8eOzqaw2k7UQBeDWaMLX//lBh5PEwpMg8FLSVc+pzpULpD27/9tpFbjF4to
	 Snsj/2KTLYdVsJQpcmnabiUfg93xGGC8cxLN06EqxK5s+29TOZYKFaMRe2Dqj/pUlQ
	 WwZYaAT8gMgyHI6rsvqfji5e+E0nzS0INWFB0pPN3H33ur45HE+7doD5F7Ju7OQd/7
	 opOMTAKZR0U5RrYwqjFgIx2AXx04hS8efIM5gyUxqfoRh8xemIBnf/m5Mvd8pjH59Q
	 6D05llVVmEZOppwa8dvd5eiPf7UOr8ixYjUGlw1VmtDK2Ojjq481zPKpIOmev5fdFe
	 R4yc6ZPCKcHnw==
Message-ID: <sashiko-outbox-254445@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/6] iio: magnetometer: ict1531x: add magnetic reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aurelie Fontaine" <aurelie.fontaine@tdk.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-iio-mag-ict1531x-v1-6-e64942d73e49@tdk.com>
References: <20261207-iio-mag-ict1531x-v1-0-e64942d73e49@tdk.com>
 <20261207-iio-mag-ict1531x-v1-6-e64942d73e49@tdk.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 16:16:30 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] iio: ict1531x: UAF of hrtimer trigger drvdata during
  ict1531x_remove()
- [Medium] iio: ict1531x: unlocked iio_buffer_enabled() race in
  magnetic_reset_store()
- [Medium] iio: ict1531x: non-standard magnetic_reset sysfs ABI and doc
  mismatch
- [Medium] iio: ict1531x: missing sleep and odr rollback in
  ict1531x_samp_freq_store()
- [Medium] iio: ict1531x: unlocked iio_buffer_enabled() race in
  ict1531x_samp_freq_store()
- [Low] iio: ict1531x: commit message omits probe-time MRM in
  ict1531x_init_chip()
- [Low] iio: ict1531x: redundant ret check at end of
  magnetic_reset_store()
--

commit ff7866b915d4fa4ac6863ad4480e236557a9b5d1
Author: Aurelie Fontaine <aurelie.fontaine@tdk.com>

iio: magnetometer: ict1531x: add magnetic reset

This commit adds a write-only magnetic_reset sysfs attribute to trigger
the ICT-1531x MRM mode and runs MRM during chip initialization in
ict1531x_init_chip().

> diff --git a/drivers/iio/magnetometer/ict1531x.c b/drivers/iio/magnetomet=
er/ict1531x.c
> index d51d99f3db6bb..19618d59e0118 100644
> --- a/drivers/iio/magnetometer/ict1531x.c
> +++ b/drivers/iio/magnetometer/ict1531x.c

[ ... ]

> @@ -313,13 +330,43 @@ static ssize_t ict1531x_samp_freq_store(struct devi=
ce *dev,
>  	return count;
>  }

[Severity: Medium]
In ict1531x_samp_freq_store() (added in commit "iio: magnetometer:
ict1531x: :add pulsed mode and sampling frequency attribute"), does
writing 0 to sampling_frequency while buffered pulsed mode is active
leave the sensor stuck in pulsed mode?

drivers/iio/magnetometer/ict1531x.c:ict1531x_samp_freq_store() {
	...
	scoped_guard(mutex, &st->lock) {
		st->odr =3D odr;
		if (iio_buffer_enabled(indio_dev) && st->odr >=3D 0) {
			ret =3D ict1531x_start_pulsed(st);
			if (ret)
				return ret;
			/* init frame count for ignoring 1st value */
			st->frame_cnt =3D -1;
		}
	}
	...
}

Writing 0 sets st->odr to -1 without writing ICT1531X_MODE_CTRL_MODE_SLEEP.
If the buffer is then disabled, ict1531x_disable_buffer() checks
if (st->odr >=3D 0) and also skips entering sleep mode, leaving the chip
continuously sampling in pulsed mode.

Also, st->odr is overwritten before ict1531x_start_pulsed() succeeds, so
an I2C write failure leaves st->odr out of sync with the hardware.

[Severity: Medium]
Can ict1531x_samp_freq_store() race with iio_disable_buffers() on
iio_dev_opaque->currentmode because it calls iio_buffer_enabled() without
holding the IIO mode lock?

CPU0                                 CPU1
iio_disable_buffers() [mlock held]
  ict1531x_disable_buffer()
    lock(&st->lock)
    write SLEEP mode
    unlock(&st->lock)
                                     ict1531x_samp_freq_store()
                                       lock(&st->lock)
                                       st->odr =3D odr
                                       iio_buffer_enabled() -> true
                                       ict1531x_start_pulsed()
                                       unlock(&st->lock)
  currentmode =3D INDIO_DIRECT_MODE    <-- buffer off, chip still in pulsed

Because iio_buffer_enabled() reads currentmode without locking, the buffer
ends up disabled while the sensor stays in continuous pulsed mode, wasting
power and persisting across suspend.  Acquiring
IIO_DEV_GUARD_CURRENT_MODE(indio_dev) before st->lock closes the race and
preserves the mlock -> st->lock lock order.

> +static ssize_t magnetic_reset_store(struct device *dev, struct device_at=
tribute *attr,
> +				    const char *buf, size_t len)
> +{
> +	struct iio_dev *indio_dev =3D dev_to_iio_dev(dev);
> +	struct ict1531x_state *st =3D iio_priv(indio_dev);
> +	bool mag_reset;
> +	int ret;
> +
> +	if (kstrtobool(buf, &mag_reset) || !mag_reset)
> +		return -EINVAL;
> +
> +	guard(mutex)(&st->lock);
> +
> +	ret =3D ict1531x_do_mrm(st);
> +	if (ret)
> +		return ret;
> +
> +	if (iio_buffer_enabled(indio_dev) && st->odr >=3D 0) {
> +		ret =3D ict1531x_start_pulsed(st);
> +		if (ret)
> +			return ret;
> +		/* init frame count for ignoring 1st value */
> +		st->frame_cnt =3D -1;
> +	}

[Severity: Medium]
Can magnetic_reset_store() race with iio_disable_buffers() on
iio_dev_opaque->currentmode because iio_buffer_enabled() is called
without holding the IIO mode lock?

CPU0                                 CPU1
iio_disable_buffers() [mlock held]
  ict1531x_disable_buffer()
    lock(&st->lock)
    write SLEEP mode
    unlock(&st->lock)
                                     magnetic_reset_store()
                                       lock(&st->lock)
                                       ict1531x_do_mrm()
                                       iio_buffer_enabled() -> true
                                       ict1531x_start_pulsed()
                                       unlock(&st->lock)
  currentmode =3D INDIO_DIRECT_MODE    <-- buffer off, chip still in pulsed

Once iio_disable_buffers() finishes, the buffer is disabled while the chip
remains stuck in continuous pulsed mode, wasting power and persisting
across suspend.  The same race exists on iio_enable_buffers() error
unwind paths.  Acquiring IIO_DEV_GUARD_CURRENT_MODE(indio_dev) (or
rejecting resets during buffered capture with iio_device_claim_direct())
before st->lock avoids the race.

> +
> +	return ret ? ret : len;
> +}

[Severity: Low]
Both earlier calls that set ret already return early when ret is non-zero,
so ret is always 0 here.  Can this just return len?

>  /* do not advertise 320Hz because it is not possible with single measure=
ment */
>  static IIO_CONST_ATTR_SAMP_FREQ_AVAIL("0 5 10 20 50 100 200");
>  static IIO_DEV_ATTR_SAMP_FREQ(0644, ict1531x_samp_freq_show, ict1531x_sa=
mp_freq_store);
> +static IIO_DEVICE_ATTR_WO(magnetic_reset, 0);
> =20
>  static struct attribute *ict1531x_attributes[] =3D {
>  	&iio_const_attr_sampling_frequency_available.dev_attr.attr,
>  	&iio_dev_attr_sampling_frequency.dev_attr.attr,
> +	&iio_dev_attr_magnetic_reset.dev_attr.attr,
>  	NULL,
>  };

[Severity: Medium]
Should magnetic_reset be a channel-scoped IIO_MAGN extended attribute
instead of a top-level device attribute, and does its behavior match the
ABI documentation?

This driver exposes both IIO_TEMP and IIO_MAGN channels, while MRM applies
only to the magnetic TMR sensor element.  IIO convention attaches
channel-type-specific attributes via iio_chan_spec_ext_info with
IIO_SHARED_BY_TYPE (producing an in_magn_* attribute) rather than adding
a custom top-level device attribute.

In addition, magnetic_reset_store() is write-only (0200) and accepts only
boolean true strings via kstrtobool(), whereas
Documentation/ABI/testing/sysfs-bus-iio-ict1531x describes it as a
magnetometer power mode without documenting write-only access or the
accepted values, so userspace following the documentation will get
-EACCES on read or -EINVAL on writes.

[ ... ]

> @@ -460,7 +507,8 @@ static int ict1531x_init_chip(struct ict1531x_state *=
st)
>  		return -ENODEV;
>  	}
> =20
> -	return ret;
> +	/* launch MRM to finalize init */
> +	return ict1531x_do_mrm(st);
>  }

[Severity: Low]
Should the commit message mention that ict1531x_init_chip() now
unconditionally triggers MRM during probe?

The changelog only describes adding the magnetic_reset sysfs attribute,
while MRM actively pulses current through the TMR sensor element and
Documentation/ABI/testing/sysfs-bus-iio-ict1531x notes it should not be
run in an ambient magnetic field exceeding +/-1.2 mT.

[Severity: High]
In ict1531x_probe() and ict1531x_remove() (added in commit "iio:
magnetometer: add ICT-1531x driver"), does destroying st->sw_trig in
ict1531x_remove() cause a use-after-free of struct iio_hrtimer_info
during device removal?

ict1531x_probe() creates st->sw_trig non-managed with
iio_sw_trigger_create(), assigns indio_dev->trig via iio_trigger_get(),
and registers indio_dev with devm_iio_device_register().  During unbind
or removal, ict1531x_remove() runs before devres calls
devm_iio_device_unreg():

  ict1531x_remove()
    -> iio_sw_trigger_destroy(st->sw_trig)
      -> iio_trig_hrtimer_remove()
        -> kfree(trig_info)

  devres_release_all()
    -> devm_iio_device_unreg()
      -> iio_device_unregister()
        -> iio_disable_all_buffers()
          -> iio_disable_buffers()
            -> iio_trigger_detach_poll_func()
              -> iio_trig_hrtimer_set_state()
                -> hrtimer_cancel(&trig_info->timer)

Because indio_dev->trig still references the trigger whose drvdata points
to the freed trig_info, removing the device while the triggered buffer is
active causes a use-after-free.  Registering iio_sw_trigger_destroy()
with devm_add_action_or_reset() before devm_iio_device_register() ensures
indio_dev is unregistered and buffers are disabled before st->sw_trig is
destroyed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-iio-mag-ic=
t1531x-v1-0-e64942d73e49@tdk.com?part=3D6
