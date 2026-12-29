Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798538321;
	b=RQPNlPXpnLy5LTjJtji6g/SabZVjaAdoaFK+9zmFDdLymZn14jUOCNU77dH85paHTSTb
	 C/Qpdujq+LFkHg7qut8MN7gGU0Mp+iJ6FQB1MatL2o8WXRhdujR8cJiz6cD6dAda0CQiH
	 xbC61BQrNsgnTVtQKQER+dXDeB/427+mof3ai3SVHDftCWE+GHxcfWl5jF6Ra0myupUNE
	 m6hX4YrslBO+TT8bfM6EypH1UCynGHvkZyH9L3jyzHmQC7d4Bbwsc7pzYQXfld4rDym7R
	 UPT7HNNuCIMhALeMDGFRPNR8G9bTEKeRXTSiLIDl58eOzIL3Ejp6wgpzMFvmjBW5ObQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798538321;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c0//v+WWuEGp/WLUuzXe3j2r7lpWPfDFalRyMgs4uog=;
	b=t4cvn7U2AB1pme0ltIDOGAcEiGX3Xu/Odvagm7f0kWvwpQ1j7dJ/RKIx+7nGPyf3zpU+
	 zgs++yIo+zOxCtQJryTaVLf84g33NMBA9WJwXRvJ3e3GBmHbqO/coSOtA9Id6O/WV9RZW
	 +KAP16xKjNWa5aPkyQwO+t0/P7ht4at2arg7y3Mat3D3QJESnNp71USW/lWchb0MoQWVT
	 ib5Z0XsTQxUlddti59kLMsHaWxCNPbuXygCsp6xaYksMayo5WoPOVacVMlyU7An4zROuG
	 TT6lknPQZZO67IdZOh+zB/r5+VD9N/i1nZ+RyUlQBzJowBYNT3ndB7yRdI8wIQpZQoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UbTMXFui;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 040BD606A330
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:58:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UbTMXFui
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7364B1F000DA;
	Tue, 29 Dec 2026 09:58:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798538320;
	bh=c0//v+WWuEGp/WLUuzXe3j2r7lpWPfDFalRyMgs4uog=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UbTMXFuiBxHP8W4ANYuo6CwJNGV1J2sFMBdZesL5GFYOvGW9ZzVJpssZSy9guaTkj
	 MhpC/UbaZwfWtIsrZKeC6I3zhWxU0uMBS7ff9dwrXVu7h2iyzD9Cj20/ma2dlPusi9
	 qFkn8G0WLlB6bhfZn+nmdEvQis66gyimX2BO2y3/1pyj/fwDqn1tJDllyD5OPlYUgB
	 b2Nb9ITHR0stIIc6SNXvssSosiDST6bMr1pr2RsP+ACzlnVPLHvdyseV+LQXNfAYIR
	 x5xdTlHtSEoLTBs1ACadkRDdcP+KGYBxGP+LBdEzp2OIDj+OX92FdyH0GcT/iQIR1O
	 CjMU9R8iWBv9w==
Message-ID: <sashiko-outbox-291335@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] Documentation: ABI: Document SGP41 IIO
 attributes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Akshat Chandra" <notmissinge@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261229094756.105166-4-notmissinge@gmail.com>
References: <20261229094756.105166-1-notmissinge@gmail.com>
 <20261229094756.105166-4-notmissinge@gmail.com>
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
Date: Tue, 29 Dec 2026 09:58:40 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] iio: sgp41: sgp41_read_pm_managed() propagates
  pm_runtime_put_autosuspend()
- [Medium] iio: sgp41: codifies deprecated extend_name ABI and omits
  label attributes
- [Medium] iio: sgp41: sgp41_probe() leaks VDD regulator and runtime PM
  usage on error
- [Medium] iio: sgp41: misordered sgp41_cleanup() double-suspends device
  on unbind
- [Low] Documentation: ABI: duplicates sgp40 out_temp/humidity entries
  with wrong date
--

commit 9278382bb8a84bd0860f3a45ea98784a9cc6fe52
Author: Akshat Chandra <notmissinge@gmail.com>

Documentation: ABI: Document SGP41 IIO attributes

This commit adds testing ABI documentation for the Sensirion SGP41 IIO
driver's raw VOC and NOx resistance attributes and its temperature and
relative humidity compensation attributes.

> diff --git a/Documentation/ABI/testing/sysfs-bus-iio-chemical-sgp41 b/Doc=
umentation/ABI/testing/sysfs-bus-iio-chemical-sgp41
> new file mode 100644
> index 0000000000000..9e3623cfc747b
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-bus-iio-chemical-sgp41
> @@ -0,0 +1,37 @@
> +What:           /sys/bus/iio/devices/iio:deviceX/in_resistance_voc_raw
> +Date:           December 2026
> +KernelVersion:  7.4
> +Contact:        Akshat Chandra <notmissinge@gmail.com>
> +Description:
> +                Raw VOC signal (SRAW_VOC) returned by the sensor.
> +                The value is expressed in ticks.
> +
> +What:           /sys/bus/iio/devices/iio:deviceX/in_resistance_nox_raw
> +Date:           December 2026
> +KernelVersion:  7.4
> +Contact:        Akshat Chandra <notmissinge@gmail.com>
> +Description:
> +                Raw NOx signal (SRAW_NOX) returned by the sensor.
> +                The value is expressed in ticks.

[Severity: Medium]
Should this codify custom in_resistance_voc_raw and in_resistance_nox_raw
filenames instead of using standard indexed channels with read_label()?

Those filenames come from setting the deprecated extend_name field in
sgp41_channels in commit "iio: chemical: Add support for Sensirion SGP41".
struct iio_chan_spec deprecates extend_name in favor of
iio_info->read_label(), which keeps the standard in_resistanceY_raw ABI
already documented in Documentation/ABI/testing/sysfs-bus-iio.

In addition, iio_device_add_channel_label() automatically registers
in_resistance_voc_label and in_resistance_nox_label whenever extend_name is
set, and neither attribute is documented here.

[Severity: High]
In commit "iio: chemical: Add support for Sensirion SGP41", does
sgp41_read_pm_managed() break raw VOC and NOx reads by propagating the retu=
rn
value of pm_runtime_put_autosuspend()?

drivers/iio/chemical/sgp41.c:sgp41_read_pm_managed() {
	...
	ret =3D pm_runtime_put_autosuspend(&data->client->dev);
	if (ret)
		return ret;
	...
}

SENSIRION_SGP41 does not depend on PM, and with CONFIG_PM disabled
pm_runtime_put_autosuspend() unconditionally returns -ENOSYS, failing every
raw read.

With CONFIG_PM enabled, pm_runtime_put_autosuspend() can also return normal
runtime PM statuses such as -EAGAIN or 1 (already suspended).  Negative
values spuriously fail a completed measurement, and 1 matches IIO_VAL_INT,
causing sgp41_read_raw() to return without setting *val so
iio_read_channel_info() formats 4 bytes of uninitialized stack memory to
userspace.  Ignoring the return value of pm_runtime_put_autosuspend() avoids
both failures.

> +
> +What:           /sys/bus/iio/devices/iio:deviceX/out_temp_raw
> +Date:           December 2026
> +KernelVersion:  7.4
> +Contact:        Akshat Chandra <notmissinge@gmail.com>
> +Description:
> +                Set the temperature used for temperature and humidity
> +                compensation during sensor measurements.
> +                The value is expressed in millidegrees Celsius.
> +                Accepted range: -45000 to 130000.
> +                Default value: 25000 (25 degrees Celsius).
> +
> +What:           /sys/bus/iio/devices/iio:deviceX/out_humidityrelative_raw
> +Date:           December 2026
> +KernelVersion:  7.4
> +Contact:        Akshat Chandra <notmissinge@gmail.com>
> +Description:
> +                Set the relative humidity used for temperature and
> +                humidity compensation during sensor measurements.
> +                The value is expressed in millipercent.
> +                Accepted range: 0 to 100000.
> +                Default value: 50000 (50 percent relative humidity).

[Severity: Low]
Do out_temp_raw and out_humidityrelative_raw duplicate the existing entries
in Documentation/ABI/testing/sysfs-bus-iio-chemical-sgp40 with conflicting
metadata?

Both paths are already documented there with the same units, ranges, and
defaults under Date: August 2021 and KernelVersion: 5.15.  Duplicate What
entries also cause tools/lib/python/abi/abi_parser.py to overwrite its
cross-reference map in arbitrary os.scandir() order.

These shared attributes should be consolidated into
Documentation/ABI/testing/sysfs-bus-iio, as in 6bcffddc14bb ("iio: ABI:
remove duplicate in_resistance_calibbias"), or a single shared SGP4x ABI fi=
le.

[Severity: Medium]
In commit "iio: chemical: Add support for Sensirion SGP41", does sgp41_prob=
e()
leak the enabled data->vdd regulator and runtime PM usage count on error?

drivers/iio/chemical/sgp41.c:sgp41_probe() {
	...
	pm_runtime_get_noresume(dev);
	ret =3D devm_pm_runtime_set_active_enabled(dev);
	if (ret)
		return dev_err_probe(dev, ret,
			     "failed to activate/enable runtime PM\n");

	ret =3D devm_add_action_or_reset(dev, sgp41_cleanup, data);
	if (ret)
		return ret;
	...
}

If devm_pm_runtime_set_active_enabled() fails, sgp41_probe() returns without
disabling data->vdd (sgp41_cleanup() is not registered yet) and without
calling pm_runtime_put_noidle(dev).  If devm_add_action_or_reset() fails,
sgp41_cleanup() disables data->vdd, but pm_runtime_put(dev) is still skippe=
d,
leaving the runtime PM usage count elevated.

[Severity: Medium]
Also in commit "iio: chemical: Add support for Sensirion SGP41", does
registering sgp41_cleanup() after devm_pm_runtime_set_active_enabled() cause
sgp41_suspend() to run twice on device unbind?

Because devm actions unwind in LIFO order, sgp41_cleanup() runs before
pm_runtime_disable_action() disables runtime PM, and it calls sgp41_suspend=
()
unconditionally without checking runtime PM state.

When the device is already runtime-suspended after the autosuspend delay,
sgp41_cleanup() runs sgp41_heater_off() and regulator_disable(data->vdd) a
second time.  When it is still active, sgp41_cleanup() powers it off first
and pm_runtime_disable_action() -> pm_runtime_dont_use_autosuspend() ->
rpm_idle() then triggers sgp41_runtime_suspend() -> sgp41_suspend() again,
causing I2C errors or an unbalanced regulator_disable() warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229094756.1051=
66-1-notmissinge@gmail.com?part=3D3
