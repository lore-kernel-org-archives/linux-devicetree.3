Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798773856;
	b=CIYrU6Aa+KBZDAPETDh3D8Rga8phg+jKU31S2BIac+zA+V7wfCt3MlB9EM1M4BfPlkL8
	 kdp93lrS+yGj3+xlLnInV2ACBpsVPsnuvU9CATTLeIMDQixGT83g6wxfWqUhb5Ukeld6k
	 tJnQNDnckjqh8e9CAWZeuxoFroi4kztK6PTIWgqXJDYwdtdmFDJ92bjPP6QBeqgXkrBw+
	 92gQgzpNEX7+cT7MD5lAyF/deiY6RzZBXNkrFP5HvnmHK/tvvhWcTJLYxhz1W0xRhyMZL
	 C6VkMw5e5q1YfPRov+8pTpBt3upiivX7OUWMltJ7SLRXVDJiJwi5+7a+Gvj00MCAEzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798773856;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i7b8SoEwEp3o8zwQcMpFQdbJM5LLkhBRDmRj8xYf7ZU=;
	b=IVJSfKp6+Hy2d72ihBH6zbGnHS3iI3l2z0cGOZbPVDFDOL6yubtZqqQVM7XqbfFiOzor
	 PNQYlRyhqwClm4Hn9vSyaGoO2qzu6cTn4O7BBhXHMemdbaUh1gQUV8C/c7xukIzgOjo1r
	 3vITg6y4U3jjPDhFxsZJSAn+qzHwA8RylEbPFXjiZtYsuucj++6oNighxYSaOHMtRXXTq
	 1bddXf6S/1uZuS4bp7GA2HH+i8TSHGGNVsf/DjfUgCnfRka3lM9Cv07bYAHqVlrqQRk0S
	 KLwr1DanD3cbMzcmI44HlFpYRKc6gWZB5lzVtscf0KVB+76nR6esx3uyCBuADTP0V2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ap9S3MVN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 009C2606A31F
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 03:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ap9S3MVN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 661211F000C4;
	Fri,  1 Jan 2027 03:24:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798773855;
	bh=i7b8SoEwEp3o8zwQcMpFQdbJM5LLkhBRDmRj8xYf7ZU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ap9S3MVNogZ7JF5gBr2SBNSpW3Rp9FpalAvxeyEpUelf/lV40t67d5uKrsCXlstZg
	 h9P6hlgrRdg92s9yZWKoQz/2wO4U0VpWbvvri9uGnaExEqjQI8GrvKfsACW+2A10Ad
	 JCk63o0fXNvp9lK/eFOke/FngQklRvTAW7t1RuwfPpkAwQvqh1QIHJx0b1r+JcLjeE
	 /Ve/5n9r8W/1GLBEArSSADAENxBtNfzHdLUqG1MTGdrtJecfpYqpRNq7gZvSyS2nYc
	 LOUn6bIHqr/kG+Y3Dq966VOw3vnWrlyh3ScxVYmgFDnW6r6/pFzT6c+AmfWhQ9PXMe
	 tVV2u/Mn9VFvg==
Message-ID: <sashiko-outbox-294483@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/2] iio: proximity: add Imagis ISG5320A SAR sensor
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QWRpbCBIw7xzcmV2IFRlcGU=?= <tadilhusrev@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20270101-isg5320a-v6-2-1b6733222110@gmail.com>
References: <20270101-isg5320a-v6-0-1b6733222110@gmail.com>
 <20270101-isg5320a-v6-2-1b6733222110@gmail.com>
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
Date: Fri, 01 Jan 2027 03:24:14 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] iio: proximity: isg5320a_events_on() enables IRQFUNC before
  enable_irq()
- [Medium] iio: proximity: isg5320a_pm_ops lacks suspend/resume IRQ
  coordination
- [Low] iio: proximity: isg5320a_events_on() mixes scoped_guard() with
  goto
- [Low] iio: proximity: isg5320a_events_on() duplicates
  isg5320a_read_irq_status()
- [Low] iio: proximity: unnecessary IRQF_NO_AUTOEN and disable_irq() in
  isg5320a
--

commit f38ebbb170c9f4c6e8d04476079b571cb8cebd8f
Author: Adil H=C3=BCsrev Tepe <tadilhusrev@gmail.com>

iio: proximity: add Imagis ISG5320A SAR sensor driver

This patch adds an IIO driver for the Imagis ISG5320A I2C capacitive
SAR/grip sensor, exposing a single proximity channel with rising and
falling threshold events.

> diff --git a/drivers/iio/proximity/isg5320a.c b/drivers/iio/proximity/isg=
5320a.c
> new file mode 100644
> index 0000000000000..a4c6d0b74cde4
> --- /dev/null
> +++ b/drivers/iio/proximity/isg5320a.c

[ ... ]

> +static int isg5320a_events_on(struct isg5320a_data *data)
> +{
> +	struct device *dev =3D regmap_get_device(data->regmap);
> +	struct i2c_client *client =3D to_i2c_client(dev);
> +	unsigned int val;
> +	int ret;
> +
> +	/* One reference, held until isg5320a_events_off(), keeps the chip awak=
e. */
> +	ret =3D pm_runtime_resume_and_get(dev);
> +	if (ret)
> +		return ret;
> +
> +	scoped_guard(mutex, &data->lock) {
> +		/*
> +		 * Read IRQSRC first to release the INT line, then seed the
> +		 * CLOSE/FAR state from IRQSTS so the first event is not a
> +		 * duplicate of the state at enable time.
> +		 */
> +		ret =3D regmap_read(data->regmap, ISG5320A_REG_IRQSRC, &val);
> +		if (ret)
> +			goto err_put;
> +
> +		ret =3D regmap_read(data->regmap, ISG5320A_REG_IRQSTS, &val);
> +		if (ret)
> +			goto err_put;
> +
> +		data->close =3D val & ISG5320A_IRQSTS_PROX;

[Severity: Low]
Can this reuse isg5320a_read_irq_status(data, &data->close) instead of
repeating the IRQSRC and IRQSTS reads inline?  That keeps the interrupt
acknowledgment and proximity state read in one helper and drops the local
val variable.

> +
> +		ret =3D regmap_write(data->regmap, ISG5320A_REG_IRQFUNC,
> +				   ISG5320A_IRQFUNC_ENABLE);
> +		if (ret)
> +			goto err_put;
> +	}
> +
> +	/* The IRQ is requested with IRQF_NO_AUTOEN; unmask it with the events.=
 */
> +	enable_irq(client->irq);

[Severity: Medium]
Can enabling ISG5320A_REG_IRQFUNC before enable_irq(client->irq) miss the
first falling edge and wedge proximity events?

Because client->irq is requested with IRQF_NO_AUTOEN, irq_startup() does
not run until enable_irq() (and subsequent disables mask the line via
disable_irq()).  On interrupt controllers that only enable hardware edge
latching when unmasked, such as msm_gpio_irq_unmask(), a falling edge
asserted between the IRQFUNC write and enable_irq() is lost.

Since the chip holds its active-low INT line latched until IRQSRC is read,
missing that edge leaves INT stuck low and blocks further events until
userspace disables and re-enables them.  Unmasking the IRQ before arming
IRQFUNC (or dropping IRQF_NO_AUTOEN and disable_irq()) closes that window.

> +	data->ev_enabled =3D true;
> +
> +	return 0;
> +
> +err_put:
> +	pm_runtime_put_autosuspend(dev);
> +	return ret;
> +}

[Severity: Low]
This isn't a bug, but isg5320a_events_on() mixes scoped_guard() with goto
err_put error unwinding, contrary to the cleanup API convention not to mix
scope-based cleanup and goto in the same function.  Factoring the locked
register setup into a small helper using guard(mutex) (or using explicit
mutex_lock()/mutex_unlock() with goto) would keep one style.

[ ... ]

> +	/*
> +	 * IRQF_NO_AUTOEN: the line is left masked and only unmasked by
> +	 * isg5320a_events_on(), so a latched or spurious interrupt cannot push
> +	 * events while they are disabled, and it cannot race the IIO device
> +	 * registration below.
> +	 */
> +	ret =3D devm_request_threaded_irq(dev, client->irq, NULL,
> +					isg5320a_irq_thread,
> +					IRQF_ONESHOT | IRQF_NO_AUTOEN,
> +					"isg5320a", indio_dev);

[Severity: Low]
As reported by Jonathan Cameron on v3 [1], why are IRQF_NO_AUTOEN,
enable_irq(), and disable_irq() needed when ISG5320A_REG_IRQFUNC already
masks interrupts at the chip?

iio_push_event() returns early while event_interface is NULL, so an
interrupt cannot race devm_iio_device_register(), and probe has already
written ISG5320A_IRQFUNC_DISABLE and read ISG5320A_REG_IRQSRC before
requesting the IRQ.  In isg5320a_events_off(), synchronize_irq() after
disabling IRQFUNC is enough to wait for an in-flight handler before
autosuspend, and isg5320a_irq_thread() can check pm_runtime_get_if_active()
and data->ev_enabled to ignore spurious interrupts.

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
Can omitting system sleep suspend/resume callbacks allow
isg5320a_irq_thread() to run while the parent I2C adapter is suspended?

When wakeup-source is set in DT (as documented in the binding),
i2c_device_probe() registers client->irq as a wake IRQ via
dev_pm_set_wake_irq().  On resume, dpm_resume_noirq() replays pending and
wakeup IRQs before parent I2C controllers such as i2c-designware-common
resume in dpm_resume_early():

dpm_resume_noirq()            isg5320a_irq_thread()
  resume_device_irqs()
    check_irq_resend()
                                isg5320a_read_irq_status()
                                  regmap_read(IRQSRC)
                                    __i2c_check_suspended() <-- -ESHUTDOWN
                                return IRQ_HANDLED          <-- INT latched
dpm_resume_early()
  i2c_dw_resume()
    i2c_mark_adapter_resumed()

__i2c_check_suspended() emits a "Transfer while suspended" warning and
returns -ESHUTDOWN, and because isg5320a_irq_thread() returns IRQ_HANDLED
without reading IRQSRC, the active-low INT line stays latched low and
falling-edge events stop firing until events are toggled off and on.

Separately, on non-wakeup falling-edge boards where the IRQ chip masks in
hardware during suspend (IRQCHIP_MASK_ON_SUSPEND) or during PM_SUSPEND_MEM,
an edge arriving while suspended does not set IRQS_PENDING, so
check_irq_resend() does not replay it and INT remains latched low after
resume.  Adding system sleep callbacks that disable client->irq before the
parent adapter suspends and re-enable it after the adapter resumes would
avoid both.

[1] https://lore.kernel.org/r/20261122024459.2c30cf99@jic23-hlaptop

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-isg5320a-v=
6-0-1b6733222110@gmail.com?part=3D2
