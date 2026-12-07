Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614764;
	b=ExtOERatAtOi4j1r6sH1EhJQVFOjeSpkZluqpcdgu9J/MPKuL39EqzynjC4EpvYcGsI6
	 fxWKAVr1kWAraxAeWtpWTN34T9AQhkIbyvItUnpE+rHbNK4VXCOmJl6Fc68pLFFg4nWF1
	 d4zfRh9EqW8LzI6RcBpWfApm7IeKtCUtC3EiElrU4dkKH0QjPVMho2odYtPza7cFFyWDi
	 35Zgh71hRbKzjBLDB4n23LuOOxupEOz83ELJxcMtbBK/ea+C4bjZNkLdAu1K8d02ReftK
	 XyY7KQI6JJ3eG11cdZ5tO7oeAIGOg8alqOGPit4E6UrSttPzcXlWJwzHxr3tL1ex4dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614764;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=eXNgtVJGgXYvDethlP6iUlaxHO2+bdHtNuJySrEwKYs=;
	b=MUL6+YGczuc3t1YDT1igh0U5U7Sd3Tdj7Pl+Mm4jMJ1Nm1ex61ukoYDcRjn6vOXQ8t23
	 l9j3lspbe2b8WKW5ZFPInrWUFTCzkx9hX250HkLDCofj1Y2We3xZZ1h417GRRTGTJpJVz
	 XRF9tRY912bIa/tTQUxnyVZpuV4bboylNh9fkRHNu45FqFEJhEeIwrbjvAxwF1DJ6EiQq
	 L3ZGEVff98EoMAuH0aJG0qklqhcS1rZk3woAm0QhsyBVcWyD1tBBXx6VAdw3Y+pdauBVH
	 HqfjNNWoJDAoCqXiP+04bYkWMKkTPf6Na5HdVKUbK6XsA18n3/2zGYBL+aXesyUe6qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hLi4jsjM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A152E606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 03:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hLi4jsjM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 286FB1F00936;
	Mon,  7 Dec 2026 03:39:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796614764;
	bh=eXNgtVJGgXYvDethlP6iUlaxHO2+bdHtNuJySrEwKYs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hLi4jsjMfnvG56eNUrYxoESBGLyngcoZAc9KTRSAPL62bZrfmElFiN+qs1UCieCpr
	 n1bNzI1tBGidO78BozYbSsGjcmscaX/K4B4rh1Nryis3CwFz6zqvn4ZAMtkaY+k26q
	 T08dW5bwkKdulGRzde5Puz/657whbraJ/XsDufZRyksVghLm18yMkde2s85vobjOKs
	 qa4l/CnNlA/5aGVaJDAabIPYFvW/dANGQM7wlmrS9SWIouvJA6LZG4vYfDm9FXbDay
	 GKLdfX+pv6rQ3KUwYVLZzpI4RvZSnyLwt1b2vgCPdHInCteIt/krNq67qNSzPhBwc3
	 uyaD0DwMbj4MA==
Message-ID: <sashiko-outbox-253223@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 2/3] platform: arm64: dell-xps-ec: new driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aleksandrs Vinarskis" <alex@vinarskis.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-dell-xps-9345-ec-v9-2-682283292169@vinarskis.com>
References: <20261207-dell-xps-9345-ec-v9-0-682283292169@vinarskis.com>
 <20261207-dell-xps-9345-ec-v9-2-682283292169@vinarskis.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 03:39:23 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] platform: dell-xps-ec: unacknowledged level IRQ in
  dell_xps_ec_irq_handler()
- [Medium] platform: dell-xps-ec: signed-to-u16 temp wrap in
  dell_xps_ec_send_temp()
- [Medium] platform: dell-xps-ec: temp_work left stopped on
  dell_xps_ec_resume() error
- [Medium] platform: dell-xps-ec: broken probe order and IIO error
  handling
- [Medium] platform: arm64: dell-xps-ec: normal PM ops race with I2C HID
  suspend/resume
- [Medium] platform/arm64: dell-xps-ec: dell_xps_ec_resume() omits
  profile on restore
- [Low] platform: dell-xps-ec: mismatched ID and positional init in
  dell_xps_ec_i2c_id
- [Low] platform: dell-xps-ec: %d format for unsigned int in
  dell_xps_ec_probe()
--

commit c52d2c2403c9a8f97e7b498bcce84476bff4ec20
Author: Aleksandrs Vinarskis <alex@vinarskis.com>

platform: arm64: dell-xps-ec: new driver

This commit adds an I2C embedded controller driver for the Dell XPS 13
9345 to initialize the thermistor profile, periodically forward
thermistor readings to the EC, and notify the EC on system suspend and
resume.

> diff --git a/drivers/platform/arm64/dell-xps-ec.c b/drivers/platform/arm6=
4/dell-xps-ec.c
> new file mode 100644
> index 0000000000000..20cb2a1b7bbd4
> --- /dev/null
> +++ b/drivers/platform/arm64/dell-xps-ec.c
> @@ -0,0 +1,308 @@

[ ... ]

> +static int dell_xps_ec_send_temp(struct dell_xps_ec *ec, u8 cmd_byte,
> +				 int milli_celsius)
> +{
> +	u8 buf[DELL_XPS_EC_TEMP_MSG_LEN];
> +	u16 deci_celsius;
> +	int ret;
> +
> +	deci_celsius =3D milli_celsius / MILLIDEGREE_PER_DECIDEGREE;
> +
> +	buf[0] =3D DELL_XPS_EC_TEMP_CMD0;
> +	buf[1] =3D DELL_XPS_EC_TEMP_CMD1;
> +	buf[2] =3D cmd_byte;
> +	buf[3] =3D DELL_XPS_EC_TEMP_CMD3;
> +	put_unaligned_le16(deci_celsius, &buf[4]);

[Severity: Medium]
Can negative thermistor readings wrap when assigned to u16 deci_celsius?

PMK8550 100k pull-up channels use adcmap7_100k[], which returns signed
temperatures down to -40960 mC.  Assigning a negative quotient to u16
wraps it above 6000 C, which can trigger a spurious EC thermal shutdown
since these zones shut down above 115 C.

Clamping to [0, U16_MAX] (or using s16 clamped to [S16_MIN, S16_MAX] if
the EC expects signed two's-complement decidegrees) would prevent both
underflow wraparound and upper truncation.

[ ... ]

> +static irqreturn_t dell_xps_ec_irq_handler(int irq, void *data)
> +{
> +	struct dell_xps_ec *ec =3D data;
> +
> +	/*
> +	 * TODO: IRQ is fired on lid-close. Follow Windows example to read out
> +	 *       the thermistor thresholds and potentially fan speeds.
> +	 */
> +	dev_dbg(ec->dev, "IRQ triggered (irq=3D%d)\n", irq);
> +
> +	return IRQ_HANDLED;
> +}

[Severity: High]
Will dell_xps_ec_irq_handler() cause an interrupt storm on a level-low
IRQ?

dell_xps_ec_probe() requests client->irq with IRQF_ONESHOT for an
IRQ_TYPE_LEVEL_LOW line.  Because the handler returns IRQ_HANDLED
without clearing the EC event over I2C, irq_finalize_oneshot() unmasks
a still-asserted line and re-triggers it in a tight loop.

Returning IRQ_HANDLED also advances desc->threads_handled on every
firing, defeating spurious-IRQ detection in note_interrupt().  Until EC
event acknowledgment is implemented, the driver should not request the
IRQ.

[ ... ]

> +	/* Set default thermistor profile */
> +	ret =3D i2c_master_send(client, data->profile, data->profile_len);
> +	if (ret < 0)
> +		return dev_err_probe(dev, ret, "Failed to set thermistor profile\n");
> +
> +	/* Get IIO channels for thermistors */
> +	for (i =3D 0; i < ec->num_therms; i++) {
> +		ec->therm_channels[i] =3D
> +			devm_iio_channel_get(dev, data->therms[i].name);
> +		if (IS_ERR(ec->therm_channels[i])) {
> +			ret =3D PTR_ERR(ec->therm_channels[i]);
> +			ec->therm_channels[i] =3D NULL;
> +			if (ret =3D=3D -EPROBE_DEFER)
> +				return ret;
> +			dev_warn(dev, "Thermistor %s not available: %d\n",
> +				 data->therms[i].name, ret);
> +		}
> +	}
> +
> +	/* Start periodic temperature reporting */
> +	ret =3D devm_delayed_work_autocancel(dev, &ec->temp_work,
> +					   dell_xps_ec_temp_work_fn);
> +	if (ret)
> +		return ret;
> +	schedule_delayed_work(&ec->temp_work, DELL_XPS_EC_TEMP_POLL_JIFFIES);

[Severity: Medium]
Should dell_xps_ec_probe() acquire the IIO channels before writing the
thermistor profile to the EC?

Writing data->profile before devm_iio_channel_get() repeats the I2C
profile write on every deferred probe attempt (and returns raw
-EPROBE_DEFER without dev_err_probe()), and schedule_delayed_work()
starts polling before devm_request_threaded_irq() succeeds.

Non-deferral errors from devm_iio_channel_get() such as -ENOMEM are
also swallowed as warnings.  If all channel lookups fail, probe still
succeeds and schedules temp_work to wake a CPU every 100 ms to iterate
over NULL channels.

> +	dev_dbg(dev, "Started periodic temperature reporting to EC every %d ms\=
n",
> +		jiffies_to_msecs(DELL_XPS_EC_TEMP_POLL_JIFFIES));

[Severity: Low]
jiffies_to_msecs() returns unsigned int, so %d should be %u here.

[ ... ]

> +/*
> + * Notify EC of suspend
> + *
> + * This will:
> + * - Cut power to display/trackpad/keyboard/touchrow, wake-up source sti=
ll works.
> + */
> +static int dell_xps_ec_suspend(struct device *dev)
> +{
> +	struct dell_xps_ec *ec =3D dev_get_drvdata(dev);
> +
> +	int ret;
> +
> +	cancel_delayed_work_sync(&ec->temp_work);
> +
> +	ret =3D dell_xps_ec_suspend_cmd(ec, true);
> +	if (ret) {
> +		schedule_delayed_work(&ec->temp_work,
> +				      DELL_XPS_EC_TEMP_POLL_JIFFIES);
> +		return ret;
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Can running dell_xps_ec_suspend() and dell_xps_ec_resume() in the normal
PM sleep phase race with I2C HID peripheral suspend and resume?

On the Dell XPS 13 9345, touchpad@2c (i2c17), touchscreen@10 (i2c8),
and keyboard@5 (i2c0) appear before embedded-controller@3b (i2c5, with
io-channels on pmk8550_vadc) on dpm_list, and they also use normal
.suspend/.resume with async suspend enabled.

Because dpm_suspend() walks in reverse and dpm_resume() walks forward,
the EC can cut peripheral power before or during I2C_HID_PWR_SLEEP, and
i2c_hid_core_pm_resume() runs before dell_xps_ec_resume() restores
power, leaving HID devices broken if I2C_HID_PWR_ON fails.

Moving dell_xps_ec_suspend_cmd() to .suspend_late and .resume_early
(while keeping temp_work cancel/reschedule in .suspend/.resume) avoids
this ordering inversion, as i2c-qcom-geni suspends in the noirq phase.

[ ... ]

> +static int dell_xps_ec_resume(struct device *dev)
> +{
> +	struct dell_xps_ec *ec =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	ret =3D dell_xps_ec_suspend_cmd(ec, false);
> +	if (ret)
> +		return ret;
> +
> +	schedule_delayed_work(&ec->temp_work, DELL_XPS_EC_TEMP_POLL_JIFFIES);
> +
> +	return 0;
> +}

[Severity: Medium]
Does an error from dell_xps_ec_suspend_cmd() leave ec->temp_work
permanently stopped after resume?

device_resume() only logs callback errors and continues running the
system without retrying.  Returning early halts periodic temperature
reporting until driver reload or another suspend/resume cycle, so
ec->temp_work should be rescheduled unconditionally.

[ ... ]

> +static const struct i2c_device_id dell_xps_ec_i2c_id[] =3D {
> +	{ "dell-xps-ec", (kernel_ulong_t)&dell_xps13_9345_data },
> +	{}
> +};

[Severity: Low]
Should this entry use "xps13-9345-ec" and named initializers?

Instantiating the device via sysfs using the OF compatible matches
through i2c_of_match_device_sysfs(), but dell_xps_ec_probe() then fails
with -ENODEV because i2c_get_match_data() falls back to i2c_match_id()
and does not find "xps13-9345-ec" in dell_xps_ec_i2c_id[].

New struct i2c_device_id entries should also use named initializers
(.name and .driver_data).

[ ... ]

> +static const struct dev_pm_ops dell_xps_ec_pm_ops =3D {
> +	SYSTEM_SLEEP_PM_OPS(dell_xps_ec_suspend, dell_xps_ec_resume)
> +};

[Severity: Medium]
Does reusing dell_xps_ec_resume() as the hibernation .restore callback
leave the EC without its thermistor profile?

SYSTEM_SLEEP_PM_OPS() binds .restore to dell_xps_ec_resume(), which
does not re-send data->profile.  If CONFIG_EC_DELL_XPS=3Dm is not loaded
in the restore initramfs, probe has not run since cold boot, so a
dedicated .restore callback should reprogram data->profile.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-dell-xps-9=
345-ec-v9-0-682283292169@vinarskis.com?part=3D2
