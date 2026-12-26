Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798324164;
	b=hL5JIk0LmqDt0I4PzUurHeyOXbhgs1mVINVyhU0bQmN0ed6vKL4JiF0qVzqubx15zz8E
	 i8apMrMe46OaU29CqAMUBjPiVHc6Ken5t+0C9C0o+Q4PYz2oDAp5VybONp5OvRcyytdVC
	 wti2WaNF21mLEeNXSe8BhH+qZBRD+3CQldP+OjSzxqIaS5YJrkfj8e7BNfwPUiiYZZa9z
	 WunaUez4HQGIXVk5tw3B3gVxhu8+ft6RY55ao96YkLnJZzaeOh9fC0TUIwKYzsFT6euSx
	 Qo4iYRCFqSGTj7li3HXrZ/Rm1yw62Bc8goKEDF40Fi1g1F4P4HUiL8koudzZLisAfkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798324164;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Jij6gGbiq23vbpFBeCC+1ER20GyrEbvWGIqJX1u3jYs=;
	b=kMd8cBBp8Ubs0n7LzXR0T03B2v98Hk9uxzKDN5EkmzllP1SzHE1P6/c90/veOiwfY8hc
	 51A4ZjRMtBf+blHb7orIsqZnoyx03Blghl2zj7Ggbh4egciBrKFd6+VP7mpC1r3e/4NWf
	 6BeDo4KEHCmdJ/K4fhjCnMheO82MbNLbH3ZAy1Vse1wvIPQVf+HZne96mcSxdJtKIXe8/
	 Adf0abWPdt7PQ0S3kAPazlpkLKhcTCsqR5k7XrcJj2zBbOVdP+kTYrZ7RY7TksaD5q4EI
	 Gf8PTRQ9BNUmJHJeIA5R4ppziNPLhvOuCUtMEbaWPfTrL0TlszQXkv2c3wxlJbTo6/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TulKcKew;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39781606A31A
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 22:29:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TulKcKew
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97FCE1F000D9;
	Sat, 26 Dec 2026 22:29:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798324163;
	bh=Jij6gGbiq23vbpFBeCC+1ER20GyrEbvWGIqJX1u3jYs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TulKcKewzVK+UF3jPpdTTAEdnqFhiDD2gCnvak+pOrbWLLaTMEhjt53eqDhb3ehyn
	 png5nmCXu68tB1V5++iP7E8PxCFGpAVJIXbbYGbkVuVghBIumjoWFNkMb/Vc20ZZq2
	 i/tyhl1gSN5MxfCSLrOmkz4RWOH19IdS5LEU/Lki6H+ioSprZhuwTNk/Rtm9g23cQi
	 yo9eNNXp1LupFWuBgMYWEg1SEnHqGk8kNqMbb1x6hOOHAve+bGuu3MUzdY6jceZ5T5
	 d+gK4aOxqYLhLijMGdn/J94iC6DvEWkEe0w/RalWmeBKPpN910T45XwNMnQQqh835T
	 tOHza/64Xdfzg==
Message-ID: <sashiko-outbox-289281@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] i2c: mux: Add NXP PCA9641 I2C bus master arbiter
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shiv Prakash Gupta" <shivprakash.gupta@nxp.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261226221038.4069835-3-shivprakash.gupta@nxp.com>
References: <20261226221038.4069835-1-shivprakash.gupta@nxp.com>
 <20261226221038.4069835-3-shivprakash.gupta@nxp.com>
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
Date: Sat, 26 Dec 2026 22:29:23 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] i2c: mux-pca9641: missing shutdown leaves work active and
  disables unowned IRQ
- [Medium] i2c: mux-pca9641: pca9641_wait_grant() ignores grant
  completion and sleeps
- [Medium] i2c: mux-pca9641: pca9641_probe() ignores vdd-supply and
  reset-gpios
- [Low] i2c: pca9641_irq_usable() inspects private struct irq_chip
  callbacks
--

commit ae9c24fcf8cf5773bee4dd8baf1f1eeb23042ea1
Author: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>

i2c: mux: Add NXP PCA9641 I2C bus master arbiter driver

This commit adds a driver for the NXP PCA9641 2-to-1 I2C bus master arbiter
with interrupt-assisted and polling-based lock/grant arbitration, along with
Kconfig, Makefile, and MAINTAINERS entries.

> diff --git a/drivers/i2c/muxes/i2c-mux-pca9641.c b/drivers/i2c/muxes/i2c-=
mux-pca9641.c
> new file mode 100644
> index 0000000000000..4ebfdda0e283d
> --- /dev/null
> +++ b/drivers/i2c/muxes/i2c-mux-pca9641.c

[ ... ]

> +static bool pca9641_irq_usable(unsigned int irq)
> +{
> +	unsigned int type =3D irq_get_trigger_type(irq);
> +	const struct irq_chip *chip =3D irq_get_chip(irq);
> +
> +	if (type !=3D IRQ_TYPE_LEVEL_LOW && type !=3D IRQ_TYPE_EDGE_FALLING)
> +		return false;
> +
> +	return chip && !chip->irq_bus_lock && !chip->irq_bus_sync_unlock &&
> +	       (chip->irq_disable || chip->irq_mask);
> +}

[Severity: Low]
Should pca9641_irq_usable() be inspecting struct irq_chip internals via
irq_get_chip()?

irq_get_chip() returns desc->irq_data.chip without holding desc->lock, and
chip->irq_bus_lock / chip->irq_bus_sync_unlock are provider-internal fields
that peripheral IRQ consumers do not touch.

This check is also broader than needed: slow-bus expanders that set
IRQ_NESTED_THREAD are already rejected with -EINVAL by devm_request_irq()
when no thread_fn is supplied.  Meanwhile, on-SoC MMIO controllers that use
irq_bus_lock solely for runtime PM (such as irq-imx-irqsteer or gpio-omap)
get degraded to 1 ms polling, even for IRQ_TYPE_EDGE_FALLING where
pca9641_irq_handler() never calls disable_irq_nosync().

[ ... ]

> +static int pca9641_wait_grant(struct pca9641 *data, ktime_t deadline,
> +			      bool irq_armed)
> +{
> +	struct i2c_client *client =3D data->client;
> +	unsigned long wait;
> +	s64 remaining;
> +	int ctrl;
> +
> +	for (;;) {
> +		ctrl =3D pca9641_reg_read(client, PCA9641_CONTR);
> +		if (ctrl < 0)
> +			return ctrl;
> +		if (ctrl & PCA9641_CTL_LOCK_GRANT)
> +			return 0;
> +
> +		remaining =3D ktime_us_delta(deadline, ktime_get());
> +		if (remaining <=3D 0)
> +			return -ETIMEDOUT;
> +
> +		if (irq_armed && !atomic_read(&data->irq_fired)) {
> +			/* Periodically check for a lost or miswired IRQ. */
> +			wait =3D usecs_to_jiffies(min_t(s64, remaining,
> +						      PCA9641_IRQ_CHECK_MS * 1000));
> +			wait_for_completion_timeout(&data->grant, max(1UL, wait));
> +		} else {
> +			usleep_range(PCA9641_POLL_US, PCA9641_POLL_US + 500);
> +		}
> +	}
> +}

[Severity: Medium]
Can pca9641_wait_grant() ignore a level-triggered grant IRQ and sleep for
1.0 to 1.5 ms while holding the parent I2C bus lock?

If the peer releases the bus after PCA9641_CONTR is sampled on SDA but
before pca9641_wait_grant() checks irq_fired, the interrupt fires in that
window:

pca9641_wait_grant()
  pca9641_reg_read(..., PCA9641_CONTR)  /* LOCK_GRANT not set yet */
  <hardirq>
    pca9641_irq_handler()
      atomic_xchg(&data->irq_fired, 1)
      disable_irq_nosync(irq)
      complete(&data->grant)
  if (irq_armed && !atomic_read(&data->irq_fired))  /* false */
  usleep_range(PCA9641_POLL_US, ...)    <-- sleeps 1.0-1.5 ms

Because irq_fired is already 1, the waiter skips
wait_for_completion_timeout() and sleeps unconditionally, stalling both
downstream transfers and sibling devices on the parent bus.  Checking
try_wait_for_completion(&data->grant) before falling back to usleep_range()
would re-read PCA9641_CONTR right away.

[ ... ]

> +static int pca9641_probe(struct i2c_client *client)
> +{
> +	struct i2c_adapter *adap =3D client->adapter;
> +	struct i2c_mux_core *muxc;
> +	int id, ret, release_ret;
> +	struct pca9641 *data;
> +
> +	if (!i2c_check_functionality(adap, I2C_FUNC_SMBUS_BYTE_DATA))
> +		return -EOPNOTSUPP;
> +
> +	id =3D i2c_smbus_read_byte_data(client, PCA9641_ID);
> +	if (id < 0)
> +		return dev_err_probe(&client->dev, id, "Failed to read ID\n");

[Severity: Medium]
Should pca9641_probe() enable vdd-supply and deassert reset-gpios before
reading PCA9641_ID?

Both properties are documented in
Documentation/devicetree/bindings/i2c/nxp,pca9641.yaml, but pca9641_probe()
never requests them.  On boards with a switchable vdd-supply without
regulator-always-on, probe either fails without deferring or
regulator_late_cleanup() powers down the unclaimed regulator at
late_initcall and breaks downstream I2C access for both masters.

Similarly, if reset-gpios is left asserted at boot, ID detection fails
because the arbiter stays in reset.  Because RESET is shared by both
upstream ports, deasserting it with GPIOD_OUT_LOW without pulsing would
avoid disrupting the peer master.

[ ... ]

> +static struct i2c_driver pca9641_driver =3D {
> +	.driver =3D {
> +		.name =3D "pca9641",
> +		.of_match_table =3D pca9641_of_match,
> +	},
> +	.probe =3D pca9641_probe,
> +	.remove =3D pca9641_remove,
> +	.id_table =3D pca9641_id,
> +};

[Severity: Medium]
Does omitting .shutdown from pca9641_driver leave recovery_work running and
disable an unowned IRQ on system shutdown?

When driver->shutdown is NULL and client->irq > 0, i2c_device_shutdown()
unconditionally calls disable_irq(client->irq).  If pca9641_probe() fell
back to polling (for example, devm_request_irq() failed on a shared line or
pca9641_irq_usable() rejected it), client->irq is still > 0 even though
this driver does not own it, so shutdown disables another driver's IRQ.

In addition, an armed recovery_work on system_freezable_wq is never
canceled before the parent I2C controller shuts down.  That lets
pca9641_recovery_work() issue SMBus transfers against a suspended or
powered-down parent adapter and leaves any pending bus release unflushed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226221038.4069=
835-1-shivprakash.gupta@nxp.com?part=3D2
