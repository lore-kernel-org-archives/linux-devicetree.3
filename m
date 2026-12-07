Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656464;
	b=DFtaN/4Z1Thr9pShgpHfpBXOb9mCnBQJtAxGcf/3jzs+KOJgs+W0ZafJGXPU1A/VQ+q4
	 1tglfTt6rrnDduqwHl4A52xLLh0CWiRxmDMU900dl74okyuxmPj2JgyqLRIJsGczR9YVn
	 oPK1O9OYnOrAlrVp8O33qA/DAH4yQdOM9IZAFuuwcylO3trVnKowJBDSGC04U6EAu5tlQ
	 QecjmYwoaJKXSwcWt5nF+lxM5KbzzonjMIUQUVPOdUfaKDm032LJv3Mb8AaFFFSuXrUEz
	 X2MFCM/ubYOMZNfsoT6BvRV0ljr5gFK7hyZUO3Cyk3H2AeafGM2gbTfayFYA2y8H3rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656464;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=x59cx4HwVegtGB+gSxN0gGn4gtrgKGVg2KucP+GwR6U=;
	b=byXmKrCCzSsXwmOxusGrIFhnq4EUs+eEA+uG70a5gGK22/JyFdZbTtjU5aKZUJfj8iZK
	 69uRuNw9ORuM4nAvQuX+h8BTqD9e2exqtWEi9m8R8XY8CCc2rJKU6sqeQivf5Et2oeN1a
	 jvOENX7Yn/8UolJdq7dHmg1HM6ZcNgag9tuy6SspmzI/AV1jT+iEuqmdxENmde82nTrU2
	 yZ0JeApzTdzOjZUjNX5udqF0HBiITCk21D7++x2lh7j86yIlzb4d6j1ggRxRIdSn4UUSt
	 CczAXx6kou5cqQMGzkAzzUtWI3YB3HCo9m9tv8MB3SheEx27Xxmzc2y83U7O0LfXGOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQCCnHIo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE75606A68E
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 15:14:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQCCnHIo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 601401F00936;
	Mon,  7 Dec 2026 15:14:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656464;
	bh=x59cx4HwVegtGB+gSxN0gGn4gtrgKGVg2KucP+GwR6U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oQCCnHIoJlOhvagBS1/QxmkNT1ZqRMuvVMJE8INIgCckIR2eWloub0f/BpkaKpcDW
	 u5i+Gt4AX6cXWqOXSUwJTj5EGqSZmTQDMie6v8dbWfJK9t6mkmpPM653yfvTaAOIAN
	 K0SqX5frjaNommv5iAaoFCUTkFjPXpMXqM66lyOYIJgPhZzYoBhccyqKZsrl7oh5qv
	 tGJulEwf5Fj9GqRuNHgkuKhtHZggJRcLRh+AT9KDh3ZQ2IzpP5/x/msX5gTFfmA9d8
	 yMS4Eb11YIY4oOZ4YxkUj/s3wZdB+toI1oget2w4x7i1JdWMYzb52rClW6AXuhYLaS
	 gbElLQ5Q+Y3hQ==
Message-ID: <sashiko-outbox-254329@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/6] iio: magnetometer: add ICT-1531x driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aurelie Fontaine" <aurelie.fontaine@tdk.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-iio-mag-ict1531x-v1-2-e64942d73e49@tdk.com>
References: <20261207-iio-mag-ict1531x-v1-0-e64942d73e49@tdk.com>
 <20261207-iio-mag-ict1531x-v1-2-e64942d73e49@tdk.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 15:14:23 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] iio: magnetometer: UAF of iio_hrtimer_info in ict1531x_remove()
- [High] iio: magnetometer: missing linux/bitfield.h include in
  ict1531x.c
- [Medium] iio: magnetometer: broken in-driver hrtimer sw trigger in
  ict1531x_probe()
- [Medium] iio: magnetometer: ict1531x_probe() runs before
  iio-trig-hrtimer when built-in
- [Medium] iio: magnetometer: hardcoded trigger name in ict1531x_probe()
  breaks 2nd device
- [Low] iio: magnetometer: ict1531x_read_data() mixes guard(mutex) with
  goto exit
- [Low] iio: magnetometer: ict1531x_read_data() logs incremented
  frame_cnt as prev_cnt
- [Low] iio: magnetometer: ict1531x_ids uses positional i2c_device_id
  initializers
- [Low] iio: magnetometer: unused vdd/register macros in ict1531x and
  incomplete log
- [Low] iio: magnetometer: of_match_ptr() breaks ACPI PRP0001 matching
--

commit 3bd4bbd501a281763d1400b28570eab0501ed5f2
Author: Aurelie Fontaine <aurelie.fontaine@tdk.com>

iio: magnetometer: add ICT-1531x driver

This commit adds an I2C IIO driver for the TDK-InvenSense ICT-15312 and
ICT-15318 3-axis magnetometers with raw sysfs reads, a temperature
channel, mount matrix support, and a triggered buffer.

> diff --git a/drivers/iio/magnetometer/Kconfig b/drivers/iio/magnetometer/=
Kconfig
> index d359003b248e3..230b451fd743e 100644
> --- a/drivers/iio/magnetometer/Kconfig
> +++ b/drivers/iio/magnetometer/Kconfig
> @@ -209,6 +209,22 @@ config INFINEON_TLV493D
>  	  To compile this driver as a module, choose M here: the module
>  	  will be called tlv493d.
> =20
> +config INV_ICT1531X
> +	tristate "TDK-Invensense ICT-1531x 3-axis magnetometer driver"
> +	depends on I2C
> +	select REGMAP_I2C
> +	select IIO_BUFFER
> +	select IIO_TRIGGERED_BUFFER
> +	select IIO_SW_TRIGGER
> +	select IIO_HRTIMER_TRIGGER

[Severity: Medium]
Should a sensor driver select IIO_SW_TRIGGER and IIO_HRTIMER_TRIGGER and
instantiate a software trigger in probe?

No other IIO sensor driver calls iio_sw_trigger_create() or forces
IIO_SW_TRIGGER, IIO_HRTIMER_TRIGGER, IIO_CONFIGFS, and CONFIGFS_FS in
Kconfig.  Drivers without a hardware data-ready interrupt normally only
register a triggered buffer and let userspace create and attach an
hrtimer trigger through configfs.

> diff --git a/drivers/iio/magnetometer/ict1531x.c b/drivers/iio/magnetomet=
er/ict1531x.c
> new file mode 100644
> index 0000000000000..bc7ea859998b3
> --- /dev/null
> +++ b/drivers/iio/magnetometer/ict1531x.c
> @@ -0,0 +1,457 @@

[ ... ]

> +#define ICT1531X_MODE_CTRL_MODE(_val)	FIELD_PREP(GENMASK(1, 0), _val)
> +#define ICT1531X_MODE_CTRL_ODR(_val)	FIELD_PREP(GENMASK(6, 4), _val)
> +#define ICT1531X_STATUS_DATA_READY	BIT(0)
> +#define ICT1531X_FRAME_CNT_GET(_val)	FIELD_GET(GENMASK(2, 0), _val)

[Severity: High]
Does ict1531x.c fail to build on x86_64 because linux/bitfield.h is not
included?

FIELD_PREP() and FIELD_GET() are expanded in ict1531x_do_single_meas()
and ict1531x_read_data(), and none of the included headers pull in
linux/bitfield.h on x86_64.  Adding linux/bitfield.h (and linux/bits.h
for BIT() and GENMASK()) would fix the build.

[ ... ]

> +struct ict1531x_state {
> +	struct regmap *map;
> +	struct mutex lock;
> +	struct regulator *vdd;
> +	struct iio_mount_matrix orientation;
> +	struct iio_sw_trigger *sw_trig;
> +	int frame_cnt;
> +	struct ict1531x_data sample __aligned(IIO_DMA_MINALIGN);
> +};

[Severity: Low]
Is struct regulator *vdd unused now that ict1531x_probe() calls
devm_regulator_get_enable()?

ICT1531X_REG_MODE_STATUS, ICT1531X_REG_STATUS, and
ICT1531X_STATUS_DATA_READY are also never referenced.  In addition, the
commit message only mentions exposing raw magnetic field readings via
sysfs and omits the temperature channel, mount matrix, triggered buffer,
and hrtimer software trigger.

[ ... ]

> +	guard(mutex)(&st->lock);
> +
> +	/* launch single measurement */
> +	ret =3D ict1531x_do_single_meas(st);
> +	if (ret) {
> +		dev_err(regmap_get_device(st->map), "single measurement error %d\n", r=
et);
> +		goto exit;
> +	}

[ ... ]

> +		st->frame_cnt =3D (st->frame_cnt + 1) % 8;
> +		if (frame_cnt !=3D st->frame_cnt)
> +			dev_warn_ratelimited(regmap_get_device(st->map), "data frames lost, c=
nt=3D%d prev_cnt=3D%d\n",
> +					     frame_cnt, st->frame_cnt);

[Severity: Low]
Does this warning log the incremented expected count as prev_cnt?

st->frame_cnt is updated to (st->frame_cnt + 1) % 8 before the warning is
printed, so prev_cnt is off by one modulo 8 when frames are skipped.

[ ... ]

> +exit:
> +	iio_trigger_notify_done(indio_dev->trig);
> +	return IRQ_HANDLED;
> +}

[Severity: Low]
Should guard(mutex)(&st->lock) be replaced with scoped_guard() so
st->lock is not mixed with goto exit and is released before
iio_trigger_notify_done()?

Because guard(mutex) spans the entire function, st->lock stays held
across iio_trigger_notify_done(indio_dev->trig) and any attached
trigger's reenable() callback.

[ ... ]

> +	st->sw_trig =3D iio_sw_trigger_create("hrtimer", "ict1531x-timer");
> +	if (IS_ERR(st->sw_trig))
> +		dev_info(dev, "cannot create hrtimer sw trigger\n");
> +	else
> +		indio_dev->trig =3D iio_trigger_get(st->sw_trig->trigger);
> +
> +	ret =3D devm_iio_device_register(dev, indio_dev);

[Severity: Medium]
Will probing a second ICT-1531x device fail to create its software
trigger because the name "ict1531x-timer" is hardcoded?

iio_trigger_register() requires globally unique trigger names and returns
-EEXIST on a duplicate, leaving indio_dev->trig NULL for the second
sensor.

[ ... ]

> +static void ict1531x_remove(struct i2c_client *client)
> +{
> +	struct iio_dev *indio_dev =3D i2c_get_clientdata(client);
> +	struct ict1531x_state *st =3D iio_priv(indio_dev);
> +
> +	if (!IS_ERR(st->sw_trig))
> +		iio_sw_trigger_destroy(st->sw_trig);
> +}

[Severity: High]
Can unbinding the device while buffered capture is active cause a
use-after-free of struct iio_hrtimer_info?

__device_release_driver() runs device_remove() (calling ict1531x_remove())
before device_unbind_cleanup() runs devres_release_all().
ict1531x_remove() calls iio_sw_trigger_destroy() ->
iio_trig_hrtimer_remove(), which frees trig_info with kfree() even though
indio_dev->trig still holds a reference to swt->trigger with drvdata
pointing at trig_info.

devm_iio_device_unreg() then runs:
iio_device_unregister() -> iio_disable_all_buffers() ->
iio_disable_buffers() -> iio_trigger_detach_poll_func() ->
iio_trig_hrtimer_set_state(trig, false), which calls
hrtimer_cancel(&trig_info->timer) on the freed memory.

Managing trigger teardown with devm_add_action_or_reset() before
devm_iio_device_register() (or removing in-driver software trigger
creation) would unregister indio_dev and disable buffers first.

> +static const struct i2c_device_id ict1531x_ids[] =3D {
> +	{ "ict15312" },
> +	{ "ict15318" },
> +	{ }
> +};

[Severity: Low]
New struct i2c_device_id entries are expected to use named initializers
(such as { .name =3D "ict15312" }).

[ ... ]

> +static struct i2c_driver ict1531x_driver =3D {
> +	.driver =3D {
> +		.name =3D "ict1531x",
> +		.of_match_table =3D of_match_ptr(ict1531x_of_matches),
> +	},

[Severity: Low]
Does of_match_ptr() break ACPI PRP0001 matching when CONFIG_OF is
disabled?

With CONFIG_OF=3Dn, of_match_ptr() expands to NULL, so
acpi_of_match_device() returns false and multi-entry _DSD compatible
fallback packages fail to bind.  Assigning .of_match_table =3D
ict1531x_of_matches directly (and including linux/mod_devicetable.h
instead of linux/of.h) avoids this.

[ ... ]

> +MODULE_SOFTDEP("pre: iio-trig-hrtimer");

[Severity: Medium]
Will ict1531x_probe() fail to create the hrtimer software trigger when
CONFIG_INV_ICT1531X=3Dy?

MODULE_SOFTDEP() only affects modprobe for loadable modules.  When both
drivers are built-in, drivers/iio/Makefile links magnetometer/ before
trigger/, so ict1531x_probe() runs before iio-trig-hrtimer registers the
"hrtimer" trigger type and iio_sw_trigger_create() returns -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-iio-mag-ic=
t1531x-v1-0-e64942d73e49@tdk.com?part=3D2
