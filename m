Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658408;
	b=yvhAX8bT+JLTEt6rKH9Aoc+WXQrdk/GUjB+Dlkq4VAkeFYyca/PKA0obDR2gnv9MfT5S
	 q8LKr1IqB05uAR5bPPSZeYICQwU9he3nk7P8hU6yzbZ+eKtlDdhsRYGTT+/fruLnwYM6S
	 qjwrbmTQRuUBV4w4SzU0RR/Eo9PtPueiOz5gIp9W4fmbKRbzw+Jd0TxjmCp3pv6Z2b7v5
	 AVkYZvO1gJjUWzklMcuXU3ZEJnf9zEjAeFRZGI2CDZM5JdC4QOkDyUmi5QFIgjbkHMd12
	 2BN1eVG3NZRF3X6P/uIFpK38GjID9+klWAwI3MSO+yybP3sd56Uqe2JtsKlPDI0gAHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658408;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=oE94w1IdDxKGGYNx1NQ1IBCOJuTSogvlEl/NMdxcdRw=;
	b=TaBB9m6CBpexcjpU1ufaju9gH+l+Mv6Csii5j4ni+c3cpfVRufHxIHrqvqiTNwkTx7WE
	 6VmDNv6OGTrb7EbxbrRUyYbqJaiOKn+DIAdGDYBYZwQpKJNlMKVUov4qCZOwwaaMsb+eV
	 U7qU6h+h9q2e+k+5pmYDwTEBQmi5OoBjFmQp5ci2+0DyEewygMo4VpN5y0gPsvR8wo+mr
	 4fk2+gixtUE8dOxZCBFCquelC3XW476r+eabwL+HVRKDYHPNV9wtS+ok440f3jmtp+7bZ
	 ZrnBR/ROswIvo8KlQmtCrO3r+FOdAuNfltnF8OoN4sdxRKaEP5+LIboSVAaSvPViljA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+k3kA9U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E06606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 15:46:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+k3kA9U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EB8F1F00936;
	Mon,  7 Dec 2026 15:46:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658408;
	bh=oE94w1IdDxKGGYNx1NQ1IBCOJuTSogvlEl/NMdxcdRw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V+k3kA9UeXqEeb+3ivos8/KXcnzlxiTj2x93XBAKmdud5sBtsK4fI3hF2rS9dwGph
	 RiFC7YavA7Tc4chxe21aHBe3spm2piwdpar6xK9UYCljGYSJuX9J6523QIFTbTSvkS
	 OfH3uuDuA4r9L/c1gR5iUjAeqT3P3phf1X48+TrdzYMrafRoeB04OhpK3mQgLGgSkV
	 iqrN/XTn2RbdNEj722tSuBFdrGvfYQi+D8w3JJfmzVLc+IcDix8uYfBciDBjz6FYei
	 slqzsuxWUQ6poqocUQAp69KmN0XKh6m9S7CAvpu3ASpNLAAz6LdpAKkD9L3ETpKLsN
	 2RbCrcL6NxtgA==
Message-ID: <sashiko-outbox-254384@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/6] iio: magnetometer: add PM suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aurelie Fontaine" <aurelie.fontaine@tdk.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-iio-mag-ict1531x-v1-4-e64942d73e49@tdk.com>
References: <20261207-iio-mag-ict1531x-v1-0-e64942d73e49@tdk.com>
 <20261207-iio-mag-ict1531x-v1-4-e64942d73e49@tdk.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 15:46:48 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] iio: magnetometer: ict1531x_suspend() does not suspend active
  IIO triggering
- [High] iio: magnetometer: UAF of hrtimer trigger data in
  ict1531x_remove()
- [Medium] iio: magnetometer: ict1531x_samp_freq_store() leaves chip in
  pulsed mode
- [Medium] iio: magnetometer: ict1531x_samp_freq_store() races with
  iio_disable_buffers()
- [Low] iio: magnetometer: ict1531x_pm lacks static and uses pm_ptr()
- [Low] iio: magnetometer: commit message omits ict1531x prefix and PM
  details
--

commit a8b28103b97b4722b60b6f1994081797fb0f2b6c
Author: Aurelie Fontaine <aurelie.fontaine@tdk.com>

> iio: magnetometer: add PM suspend
>
> Add suspend and resume for power management.
>
> Signed-off-by: Aurelie Fontaine <aurelie.fontaine@tdk.com>

[Severity: Low]
Could the subject include the driver prefix (iio: magnetometer: ict1531x:)
and mention resume as well, and could the commit body explain what the PM
callbacks do (disabling and re-enabling buffered mode) and why?

> diff --git a/drivers/iio/magnetometer/ict1531x.c b/drivers/iio/magnetomet=
er/ict1531x.c
> index 82379cd8135c9..d51d99f3db6bb 100644
> --- a/drivers/iio/magnetometer/ict1531x.c
> +++ b/drivers/iio/magnetometer/ict1531x.c
> @@ -550,6 +550,30 @@ static void ict1531x_remove(struct i2c_client *clien=
t)
>  		iio_sw_trigger_destroy(st->sw_trig);
>  }

[Severity: High]
Can destroying st->sw_trig in ict1531x_remove() cause a use-after-free of
trig_info during device removal?

ict1531x_probe() registers indio_dev with devm_iio_device_register(), so
ict1531x_remove() runs before devres_release_all() unregisters the IIO
device.  When the device is unbound with the buffer enabled,
iio_sw_trigger_destroy() frees trig_info in iio_trig_hrtimer_remove(), and
devm_iio_device_unreg() -> iio_device_unregister() ->
iio_disable_all_buffers() -> iio_trig_hrtimer_set_state() then dereferences
freed trig_info in hrtimer_cancel(&trig_info->timer).

Destroying st->sw_trig via a devm action registered before
devm_iio_device_register() would preserve reverse teardown order.

> =20
> +static int ict1531x_suspend(struct device *dev)
> +{
> +	struct iio_dev *indio_dev =3D i2c_get_clientdata(to_i2c_client(dev));
> +	int ret =3D 0;
> +
> +	if (iio_buffer_enabled(indio_dev))
> +		ret =3D ict1531x_disable_buffer(indio_dev);
> +
> +	return ret;
> +}
> +
> +static int ict1531x_resume(struct device *dev)
> +{
> +	struct iio_dev *indio_dev =3D i2c_get_clientdata(to_i2c_client(dev));
> +	int ret =3D 0;
> +
> +	if (iio_buffer_enabled(indio_dev))
> +		ret =3D ict1531x_enable_buffer(indio_dev);
> +
> +	return ret;
> +}

[Severity: High]
Does ict1531x_suspend() leave active IIO triggering running across suspend?

The attached iio-trig-hrtimer software trigger has no PM callbacks, so
iio_hrtimer_trig_handler() keeps invoking ict1531x_read_data() after
ict1531x_suspend() returns.  In single-shot mode (st->odr < 0),
ict1531x_disable_buffer() is a no-op and ict1531x_read_data() keeps
starting measurements; in pulsed mode, it keeps issuing I2C bulk reads.

Once the parent I2C adapter suspends, those transfers hit
__i2c_check_suspended(), triggering dev_WARN("Transfer while suspended")
and -ESHUTDOWN failures.  Because trig->subirq_chip has no irq_disable or
IRQCHIP_MASK_ON_SUSPEND, hrtimer firings during noirq suspend can also leak
trig->use_count and stall triggering after resume.

Calling iio_device_suspend_triggering(indio_dev) before
ict1531x_disable_buffer() (resuming on error) and
iio_device_resume_triggering(indio_dev) after ict1531x_enable_buffer()
would quiesce and synchronize the pollfunc IRQ.

[Severity: Medium]
Can ict1531x_samp_freq_store() leave the magnetometer in hardware pulsed
mode through buffer disable and ict1531x_suspend()?

drivers/iio/magnetometer/ict1531x.c:ict1531x_samp_freq_store() {
	...
	scoped_guard(mutex, &st->lock) {
		st->odr =3D odr;
		if (iio_buffer_enabled(indio_dev) && st->odr >=3D 0) {
			ret =3D ict1531x_start_pulsed(st);
			if (ret)
				return ret;
	...
}

When sampling_frequency is changed from a non-zero rate to 0 while the
buffer is enabled, st->odr becomes -1 without writing
ICT1531X_MODE_CTRL_MODE_SLEEP.  Later, ict1531x_disable_buffer() checks
st->odr >=3D 0 and skips putting the sensor to sleep.

Separately, assigning st->odr =3D odr before ict1531x_start_pulsed() succee=
ds
leaves st->odr out of sync with the hardware if the write fails.

[Severity: Medium]
Can ict1531x_samp_freq_store() race with iio_disable_buffers() and leave
the sensor running in pulsed mode while the buffer is disabled?

CPU0                                CPU1
iio_disable_buffers()
  ict1531x_disable_buffer()
    lock(&st->lock)
    write MODE_SLEEP
    unlock(&st->lock)
                                    ict1531x_samp_freq_store()
                                      lock(&st->lock)
                                      iio_buffer_enabled() =3D=3D true
                                      ict1531x_start_pulsed()
                                      unlock(&st->lock)
  currentmode =3D INDIO_DIRECT_MODE   <-- chip left in PULSED mode

iio_disable_buffers() runs postdisable before clearing currentmode, and
ict1531x_samp_freq_store() only takes st->lock without the IIO mode lock.
Once currentmode is INDIO_DIRECT_MODE, subsequent ict1531x_suspend() calls
skip ict1531x_disable_buffer() and leave the chip active.

Guarding ict1531x_samp_freq_store() with IIO_DEV_GUARD_CURRENT_MODE before
st->lock would serialize it against buffer state transitions.

> =20
> +DEFINE_SIMPLE_DEV_PM_OPS(ict1531x_pm, ict1531x_suspend, ict1531x_resume);

[ ... ]

> @@ -568,6 +592,7 @@ static struct i2c_driver ict1531x_driver =3D {
>  	.driver =3D {
>  		.name =3D "ict1531x",
>  		.of_match_table =3D of_match_ptr(ict1531x_of_matches),
> +		.pm =3D pm_ptr(&ict1531x_pm),
>  	},

[Severity: Low]
Should ict1531x_pm be declared static and assigned with pm_sleep_ptr()?

DEFINE_SIMPLE_DEV_PM_OPS() does not include static, so omitting it creates
an undeclared global symbol (warning under sparse and W=3D1) and prevents
dead-code elimination.  Using pm_ptr() instead of pm_sleep_ptr() also keeps
a reference to the sleep-only ops when CONFIG_PM=3Dy and CONFIG_PM_SLEEP=3D=
n.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-iio-mag-ic=
t1531x-v1-0-e64942d73e49@tdk.com?part=3D4
