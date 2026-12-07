Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657375;
	b=rjdO+a4PXWOwf0Dn6eq95jIBb6w875ujm/OGIJ6Q/B12MI3UO2MzrTv1eJgIs2P17PiO
	 e+gfdf8rVuAI4igg/D2/bXPYtarczukNGoz+eWoymChJlg6u88TTBLUQWmcegaNKxn6pW
	 sgaRHHdjiaFGNU8MrSNj64FXsHNapKTfFlGNvKLC3NlFExkeVSTcpTWZEMT8rC4lLq18v
	 aVrXbUTAo79Ke5mWc/gNQxLpjxlYFl7H+gChCrZDu/4Byy+HkPIiOBU93DDm4AEEMAXZN
	 xkp2vT+u/M8Q3e/RfzHSqZmCW553lgtyLKhiKaum1YqMMzhL+Q2fKrt7OVgqcm6Nb5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657375;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=E4Ymy4YRT+akqQmecmDtvlYr9j353YAhGNaWiDglWfk=;
	b=lXnMTpG0eWHnjChmDZmhyLdGS+RChKhLumIZuwqkh4NgLJi6S5Ydu2+S2MRz4wTaeJab
	 mgSYJ3p6+fN2eirETfPFxSwTylj9nHASvC14F5eo2f3ccvjC1cXSw6Jpzy/2TmdVVR6bk
	 eci1PFQw1XVoLJdcYctKLFBIxIeDOTJMGFUaSuINJ5lc8N1MLW8Y+I1iJryTHCjI3Yv1R
	 zNaWGQ+fta2OoLjygVMIdLXoIXBN3NG0z5DX2OciiqkN+e++KlwvQICxUjaViRLibaKKj
	 A56MIRpjlOH9BFHM2hq0cijXwiBKX8hm8fyZkA8if6Hs9/Y8NpQrft+xtMgpTMyQX2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QSVhvUhI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB63606A68E
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 15:29:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QSVhvUhI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2D8B1F00936;
	Mon,  7 Dec 2026 15:29:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796657374;
	bh=E4Ymy4YRT+akqQmecmDtvlYr9j353YAhGNaWiDglWfk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QSVhvUhITtcCDUHsc8tBvtaPHcwNGcE4GX8lnN2WQQeTXZF/u2rOphIPiHJOoaZG3
	 7iewTEVyQLWqJwZy+sURv8kz3h5pgK5fOQd1pnwNAV4JPnUJ1GSI1pPCsmIsf6QoOg
	 MHQdaFqXh8Qq+e9Y1afcGnClevEq2bsVUteG5TuSbwsvBdUOFHfALjQBQ6nDbCqbXh
	 wfxg2PYGtNaap8psxl1Ik0LsId7C7KNzhMlqPoAllclHX4jhEcpe+JKsjWrZY3CZm/
	 Z6G55U9BOVHbgrdNnKz0Z31e4rM6WE7j3/oeIYQy/Nvk79zBos1r9cNhybB21DXWo4
	 GEOaciknYLTWQ==
Message-ID: <sashiko-outbox-254358@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/6] iio: magnetometer: ict1531x: :add pulsed mode and
 sampling frequency attribute
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aurelie Fontaine" <aurelie.fontaine@tdk.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-iio-mag-ict1531x-v1-3-e64942d73e49@tdk.com>
References: <20261207-iio-mag-ict1531x-v1-0-e64942d73e49@tdk.com>
 <20261207-iio-mag-ict1531x-v1-3-e64942d73e49@tdk.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 15:29:34 +0000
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
- [High] iio: ict1531x: UAF of hrtimer trigger in ict1531x_remove()
  teardown order
- [Medium] iio: ict1531x: writing 0 to sampling_frequency leaves pulsed
  mode running
- [Medium] iio: ict1531x: unlocked iio_buffer_enabled() in
  ict1531x_samp_freq_store()
- [Medium] iio: ict1531x: st->odr updated before ict1531x_start_pulsed()
  succeeds
- [Medium] iio: ict1531x: use IIO_CHAN_INFO_SAMP_FREQ instead of custom
  sysfs attrs
- [Medium] iio: ict1531x: stale or duplicate samples in
  ict1531x_read_data() pulsed mode
- [Low] iio: ict1531x: ict1531x_samp_freq_store() accepts unadvertised
  320 Hz rate
--

commit 7fda07879174174d33ca1fd2c29b53df3805213f
Author: Aurelie Fontaine <aurelie.fontaine@tdk.com>

iio: magnetometer: ict1531x: :add pulsed mode and sampling frequency attrib=
ute

This commit adds pulsed measurement mode support to the ICT-1531x
magnetometer driver along with sampling_frequency and
sampling_frequency_available sysfs attributes.

> diff --git a/drivers/iio/magnetometer/ict1531x.c b/drivers/iio/magnetomet=
er/ict1531x.c
> index bc7ea859998b3..82379cd8135c9 100644
> --- a/drivers/iio/magnetometer/ict1531x.c
> +++ b/drivers/iio/magnetometer/ict1531x.c

[ ... ]

> @@ -232,8 +244,92 @@ static const struct iio_chan_spec_ext_info ict1531x_=
ext_info[] =3D {
>  	{ },
>  };
> =20
> +static const unsigned int ict1531x_mode_freqs[] =3D {
> +	[ICT1531X_MODE_CTRL_ODR_100Hz] =3D 100,
> +	[ICT1531X_MODE_CTRL_ODR_50HZ] =3D 50,
> +	[ICT1531X_MODE_CTRL_ODR_20HZ] =3D 20,
> +	[ICT1531X_MODE_CTRL_ODR_10HZ] =3D 10,
> +	[ICT1531X_MODE_CTRL_ODR_5HZ] =3D 5,
> +	[ICT1531X_MODE_CTRL_ODR_320HZ] =3D 320,
> +	[ICT1531X_MODE_CTRL_ODR_200HZ] =3D 200,
> +};

[Severity: Low]
Should ICT1531X_MODE_CTRL_ODR_320HZ be omitted from ict1531x_mode_freqs[]?
Because 320 is present in the table, ict1531x_samp_freq_store() accepts
writing 320 and programs it into hardware even though
sampling_frequency_available intentionally leaves 320 Hz out.  Leaving that
entry unset makes ict1531x_samp_freq_store() reject 320 with -EINVAL.

[ ... ]

> +exit:
> +	scoped_guard(mutex, &st->lock) {
> +		st->odr =3D odr;
> +		if (iio_buffer_enabled(indio_dev) && st->odr >=3D 0) {

[Severity: Medium]
Can iio_buffer_enabled(indio_dev) race with buffer disable here?

iio_buffer_enabled() reads iio_dev_opaque->currentmode without holding the
IIO device mode lock, and iio_disable_buffers() invokes postdisable before
clearing currentmode back to INDIO_DIRECT_MODE:

CPU0                              CPU1
iio_disable_buffers()
  ict1531x_disable_buffer()
    lock(&st->lock)
    write SLEEP mode
    unlock(&st->lock)
                                  ict1531x_samp_freq_store()
                                    lock(&st->lock)
                                    iio_buffer_enabled() -> true
                                    ict1531x_start_pulsed()  <-- restarts
                                    unlock(&st->lock)
  currentmode =3D INDIO_DIRECT_MODE

When this happens, the chip is left running in pulsed mode while the buffer
is disabled.  Acquiring IIO_DEV_GUARD_CURRENT_MODE(indio_dev) before
st->lock would serialize against buffer enable and disable transitions.

> +			ret =3D ict1531x_start_pulsed(st);
> +			if (ret)
> +				return ret;

[Severity: Medium]
Does updating st->odr before ict1531x_start_pulsed() succeeds leave software
state out of sync on I2C errors?

If regmap_write() fails when switching from single-shot mode (st->odr =3D=
=3D -1)
to pulsed mode while buffered, st->odr stays non-negative even though pulsed
mode never started.  Subsequent triggers in ict1531x_read_data() then skip
ict1531x_do_single_meas(), stalling buffered capture.  Passing odr to
ict1531x_start_pulsed() and updating st->odr only after it succeeds would
avoid this.

> +			/* init frame count for ignoring 1st value */
> +			st->frame_cnt =3D -1;
> +		}
> +	}

[Severity: Medium]
Does writing 0 to sampling_frequency while the buffer is enabled leave the
chip stuck in pulsed mode?

When sampling_frequency is 0, st->odr is set to -1 and the branch above is
skipped without writing ICT1531X_MODE_CTRL_MODE_SLEEP or resetting
st->frame_cnt.  If the buffer is then disabled before a trigger runs
ict1531x_do_single_meas(), ict1531x_disable_buffer() sees st->odr < 0 and
also skips writing SLEEP mode, leaving the hardware running in pulsed mode
indefinitely.

[ ... ]

> +/* do not advertise 320Hz because it is not possible with single measure=
ment */
> +static IIO_CONST_ATTR_SAMP_FREQ_AVAIL("0 5 10 20 50 100 200");
> +static IIO_DEV_ATTR_SAMP_FREQ(0644, ict1531x_samp_freq_show, ict1531x_sa=
mp_freq_store);
> +
> +static struct attribute *ict1531x_attributes[] =3D {
> +	&iio_const_attr_sampling_frequency_available.dev_attr.attr,
> +	&iio_dev_attr_sampling_frequency.dev_attr.attr,
> +	NULL,
> +};
> +
> +static const struct attribute_group ict1531x_attribute_group =3D {
> +	.attrs =3D ict1531x_attributes,
> +};
> +
>  static const struct iio_info ict1531x_info =3D {
>  	.read_raw =3D &ict1531x_read_raw,
> +	.attrs =3D &ict1531x_attribute_group,
>  };

[Severity: Medium]
Should sampling_frequency use IIO_CHAN_INFO_SAMP_FREQ via
info_mask_shared_by_all / info_mask_shared_by_all_available with write_raw
and read_avail instead of custom sysfs attributes?

With custom attributes in ict1531x_info.attrs, in-kernel IIO consumers
calling iio_channel_read() or iio_write_channel_attribute() for
IIO_CHAN_INFO_SAMP_FREQ fail with -EINVAL in iio_channel_read().  In
addition, kstrtouint() rejects standard fixed-point strings such as "100.0"
that the IIO core accepts via write_raw.

[ ... ]

> @@ -294,17 +390,43 @@ static const unsigned long ict1531x_scan_masks[] =
=3D {
>  static int ict1531x_enable_buffer(struct iio_dev *indio_dev)
>  {
>  	struct ict1531x_state *st =3D iio_priv(indio_dev);
> +	int ret;
> =20
>  	guard(mutex)(&st->lock);
> =20
> +	/* start pulsed mode if odr is configured */
> +	ret =3D 0;
> +	if (st->odr >=3D 0)
> +		ret =3D ict1531x_start_pulsed(st);
> +
>  	/* init frame count for ignoring 1st value */
>  	st->frame_cnt =3D -1;
> =20
> -	return 0;
> +	return ret;
>  }

[Severity: Medium]
Can pulsed mode push stale or duplicate samples into the IIO buffer?

ict1531x_start_pulsed() returns immediately without waiting
ICT1531X_MEASUREMENT_TIME_US, and ict1531x_read_data() does not check
ICT1531X_STATUS_DATA_READY.  Because st->frame_cnt is reset to -1 here (and
in ict1531x_samp_freq_store()), ict1531x_read_data() skips the duplicate
frame_cnt check on the next trigger tick and pushes stale register data
(or the previously emitted sample again) if the hrtimer fires before the
new conversion finishes.

[ ... ]

> @@ -366,6 +488,8 @@ static int ict1531x_probe(struct i2c_client *client)
>  	st =3D iio_priv(indio_dev);
>  	st->map =3D regmap;
>  	mutex_init(&st->lock);
> +	/* init odr to single mode */
> +	st->odr =3D -1;

[Severity: High]
Does mixing non-managed iio_sw_trigger_create() with
devm_iio_device_register() in ict1531x_probe() cause a use-after-free on
device removal?

On unbind while the buffer is enabled on the default hrtimer trigger,
ict1531x_remove() runs before devres cleanup and calls
iio_sw_trigger_destroy(st->sw_trig), which calls iio_trig_hrtimer_remove()
and frees trig_info while indio_dev->trig still references the trigger.
devm_iio_device_unreg() then runs iio_device_unregister() ->
iio_disable_all_buffers() -> iio_trigger_detach_poll_func() ->
iio_trig_hrtimer_set_state(), calling hrtimer_cancel(&trig_info->timer) on
freed memory.

Registering iio_sw_trigger_destroy() via devm_add_action_or_reset() before
devm_iio_device_register() would keep teardown in reverse order.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-iio-mag-ic=
t1531x-v1-0-e64942d73e49@tdk.com?part=3D3
