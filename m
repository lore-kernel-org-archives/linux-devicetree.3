Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619835;
	b=YeVRYJmIf9Q7inVMrWQIe98oaYEarugWulbPZVqkL2xMQJYjAhq7GHmoHEtCewZJJoz4
	 i2TjdvbpYNFMCQxjO+XXn7Z/y/kauc/QmT43BdOxnYn9q6oAdXOS65vR8ANKlXMtf7EWf
	 WOAYS4Ys5PV1o5mSROB+lyVTGffyzKksaRW9GHvBvtOrrXH8ODcng6URR7JsL5zn0txNR
	 WDMkQQlXwoNxEwXRjrbzlm0j6NIx/r6b1s9oj0fFyRQooPMR9ZmHPM838jegKypVAoI+y
	 BcOmIn8s3MQssenRsyEQZ6sO2kkCqR3k39vxjEALBgAIXBlCl0Hg3+cthO2n3SguD3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619835;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MS1KWsqSt49CjAA8yGmZuDAo68HgZged95VadMpvnnA=;
	b=5pxrBP3RebI8cxf1eVXeyXOxZnM9Rz2YgLi45h0Z5+zwR69MnHLa53MJw290AVssFFw9
	 3JCcBEGFSOYRkeUYgkdhw8I3tDe8/Ycd9/QWeUCaip3z+3C+izazuta9W1jfvR5fikXbA
	 F8L5Of+uzM9wDcHpdN7CAFHHfjPVVsduDYa7XrdXYi/rdimcu0RrY4ifTojzFXq9Xqtfd
	 cI8Nmau1C36i8Cv5O0r0K/2GQI730e64z9OHuXDx+jaoaeUInLqAJTVqWblPdQQrkREUX
	 Ew/peU2QrU9McZ72XEDeae3bsfaj1hplwmsZMBblh31rq7O6pa5mu5yXGyRWes3mOwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g02SWTVj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44375606A689
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g02SWTVj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A29BC1F000D9;
	Wed, 30 Dec 2026 08:37:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798619834;
	bh=MS1KWsqSt49CjAA8yGmZuDAo68HgZged95VadMpvnnA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g02SWTVjMkpDR/hhaMHoo/M7SwaJ21yPs4NSFgKZM83Vo+iwW++BF9O2u5++YjD6S
	 ct0Xhk5M1i9TpGzT1Vj1tfqutPzKXpEnIhtIqyisJDei+ynqRGnxVjKC7c/4CM7Qtp
	 piLnDhETk9ScKqqL2RmCHE9uyqxodpQ+N+tdbxpgVHGrCIJb8tBLGicNgIAKHwX3bl
	 T3m50ym/40CUsPBJgrfgYMr88ByAvN3uX+J2K0aIM/BI/O0x+UF0Sx2+wxK1wgwAqC
	 F0EZVZ+RmREvq67rVu2DUTZ3WDUcj3uxzQJYjrPc4sRgSnCrXR0mwMVRXRLyGiP05S
	 GDavTLvAe4dkA==
Message-ID: <sashiko-outbox-292497@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/12] iio: accel: bmi088: add data-ready trigger
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jun Yan" <jerrysteve1101@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230082334.1664618-5-jerrysteve1101@gmail.com>
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
 <20261230082334.1664618-5-jerrysteve1101@gmail.com>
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
Date: Wed, 30 Dec 2026 08:37:14 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] iio: bmi088: missing buffer setup_ops runtime PM for external
  triggers
- [High] iio: bmi088: missing IRQF_NO_THREAD for hardirq-only
  iio_trigger_poll()
- [High] iio: bmi088: INT1_IO_CONF written while runtime-suspended
  during probe
- [High] iio: bmi088: inverted devm IRQ/trigger teardown and active IRQ
  in remove
- [High] iio: bmi088: broken IIO_DMA_MINALIGN isolation in struct
  bmi088_accel_data
- [High] iio: accel: bmi088: cross-device trigger UAF on unbind without
  validate_device
- [Medium] iio: bmi088: leaked PM ref and broken teardown on trigger
  disable error
- [Medium] iio: bmi088: unsynchronized dready_trigger_on race with
  hardirq handler
- [Medium] iio: bmi088: runtime PM put before pollfunc IRQ sync on
  trigger disable
- [Medium] iio: accel: bmi088: DMA and cacheline sharing in struct
  bmi088_accel_data
- [Medium] iio: accel: bmi088: uninitialized pf->timestamp leak under
  nested triggers
--

commit 35f0584b0ae186aff99e5fe4c832b46fc098a290
Author: Jun Yan <jerrysteve1101@gmail.com>

iio: accel: bmi088: add data-ready trigger support

This commit adds an INT1 data-ready trigger and triggered IIO buffer
support to the BMI088 accelerometer driver.

> diff --git a/drivers/iio/accel/bmi088-accel-core.c b/drivers/iio/accel/bm=
i088-accel-core.c
> index 995eaba4784aa..ea4c4acc5eed6 100644
> --- a/drivers/iio/accel/bmi088-accel-core.c
> +++ b/drivers/iio/accel/bmi088-accel-core.c

[ ... ]

> @@ -126,6 +130,12 @@ struct bmi088_accel_data {
>  	struct regmap *regmap;
>  	const struct bmi088_accel_chip_info *chip_info;
>  	u8 buffer[2] __aligned(IIO_DMA_MINALIGN); /* shared DMA safe buffer */
> +	struct {
> +		__le16 chans[3];
> +		aligned_s64 timestamp;
> +	} scan;
> +	struct iio_trigger *dready_trig;
> +	bool dready_trigger_on;
>  };

[Severity: High]
Does placing scan, dready_trig, and dready_trigger_on after buffer[2]
break the IIO_DMA_MINALIGN isolation established in a794b3408382 ("iio:
accel: bmi088: Fix alignment for DMA safety")?

Over I2C, regmap_bulk_read() on volatile registers passes the caller
buffer directly to i2c_transfer() without bouncing.  Because scan.chans
is unaligned and shares the same DMA cacheline with buffer[2],
dready_trig, and dready_trigger_on, concurrent IIO_TEMP reads into
data->buffer or hardirq accesses to dready_trig and dready_trigger_on
can corrupt driver state or DMA sample data on non-coherent DMA
platforms.

Moving dready_trig and dready_trigger_on before the DMA buffers and
aligning scan with __aligned(IIO_DMA_MINALIGN) would keep them isolated.

[Severity: Medium]
Can this struct layout also cause cacheline false sharing on SMP systems?

During triggered capture, bmi088_accel_data_rdy_trig_poll() reads
dready_trigger_on and dready_trig in hardirq context on every interrupt,
while bmi088_accel_trigger_handler() writes data->scan and concurrent
in_temp_raw reads write data->buffer in the same cacheline.  Placing
dready_trig and dready_trigger_on in the first cacheline alongside
regmap and chip_info avoids bouncing that line between CPUs.

[ ... ]

> @@ -494,6 +510,133 @@ static const unsigned long bmi088_accel_scan_masks[=
] =3D {

[ ... ]

> +static irqreturn_t bmi088_accel_trigger_handler(int irq, void *p)
> +{
> +	struct iio_poll_func *pf =3D p;
> +	struct iio_dev *indio_dev =3D pf->indio_dev;
> +	struct bmi088_accel_data *data =3D iio_priv(indio_dev);
> +	int ret;
> +
> +	ret =3D regmap_bulk_read(data->regmap, BMI088_ACCEL_REG_XOUT_L,
> +			       data->scan.chans, sizeof(data->scan.chans));
> +	if (ret)
> +		goto out;
> +
> +	iio_push_to_buffers_with_ts(indio_dev, &data->scan,
> +				    sizeof(data->scan), pf->timestamp);

[Severity: Medium]
Can pf->timestamp leak uninitialized heap memory when an external nested
trigger is attached?

Because bmi088_accel_info has no validate_trigger callback, userspace
can attach a trigger that calls iio_trigger_poll_nested() (such as
iio-trig-loop).  handle_nested_irq() invokes only the thread handler and
skips iio_pollfunc_store_time(), leaving pf->timestamp uninitialized as
allocated by iio_alloc_pollfunc().  That pushes 8 bytes of uninitialized
slab memory or a stale timestamp into the IIO kfifo.

[ ... ]

> +	ret =3D bmi088_accel_set_new_data_irq(data, state);
> +	if (ret) {
> +		if (state) {
> +			pm_runtime_mark_last_busy(dev);
> +			pm_runtime_put_autosuspend(dev);
> +		}
> +		return ret;
> +	}

[Severity: Medium]
When state is false and bmi088_accel_set_new_data_irq() fails, does this
early return leak the runtime PM reference and break trigger teardown?

Skipping the rest of the function leaves the runtime PM usage count
elevated and data->dready_trigger_on set to true.  Returning an error
from set_trigger_state(trig, false) also causes
iio_trigger_detach_poll_func() to return before free_irq(pf->irq, pf)
and module_put(), while iio_disable_buffers() ignores that error and
tears down the buffer anyway.  On device removal,
iio_triggered_buffer_cleanup() then frees indio_dev->pollfunc while
pf->irq is still attached.

> +	data->dready_trigger_on =3D state;

[Severity: Medium]
Is access to data->dready_trigger_on synchronized with the hardirq
handler bmi088_accel_data_rdy_trig_poll()?

data->dready_trigger_on is a plain bool written in process context and
read locklessly in hardirq context.  On enable, the hardware IRQ is
unmasked before dready_trigger_on is set, so an early interrupt can be
dropped.  On disable, there is no synchronize_irq() on the parent
hardware IRQ, so an in-flight hardirq can race with disable and
teardown:

CPU0 (trigger disable)            CPU1 (<hardirq>)
set_trigger_state(trig, false)
                                  bmi088_accel_data_rdy_trig_poll()
                                    if (data->dready_trigger_on)
  set_new_data_irq(data, false)
  data->dready_trigger_on =3D false
                                    iio_trigger_poll(data->dready_trig)

> +	if (!state) {
> +		pm_runtime_mark_last_busy(dev);
> +		pm_runtime_put_autosuspend(dev);
> +	}

[Severity: Medium]
Can dropping the runtime PM reference here power down the sensor while
bmi088_accel_trigger_handler() is still running?

iio_trigger_detach_poll_func() calls set_trigger_state(trig, false)
before free_irq(pf->irq, pf) waits for any running pollfunc thread.  If
autosuspend_delay_ms is set to 0, runtime suspend is queued immediately:

CPU0 (buffer disable)             CPU1 (pm_wq / irq thread)
iio_trigger_detach_poll_func()
  set_trigger_state(trig, false)
    pm_runtime_put_autosuspend()
                                  bmi088_accel_runtime_suspend()
                                    bmi088_accel_power_down()
                                  bmi088_accel_trigger_handler()
                                    regmap_bulk_read()  <-- device off
  free_irq(pf->irq, pf)

Managing buffer runtime PM in buffer setup_ops (preenable/postdisable)
would keep the device powered until after iio_trigger_detach_poll_func()
completes.

[ ... ]

> +static const struct iio_trigger_ops bmi088_accel_trigger_ops =3D {
> +	.set_trigger_state =3D bmi088_accel_data_rdy_trigger_set_state,
> +};

[Severity: High]
Can omitting validate_device (such as iio_trigger_validate_own_device)
cause a use-after-free when bmi088 is unbound while another IIO device
uses dready_trig?

Without validate_device, another IIO device can attach to dready_trig
via current_trigger.  Unbinding bmi088 unregisters the trigger without
detaching external consumers, and devres then frees indio_dev, data, and
data->regmap while the other device still holds a reference to
dready_trig.  When that consumer later enables or disables its buffer,
bmi088_accel_data_rdy_trigger_set_state() dereferences the freed
indio_dev, data, and data->regmap.

[ ... ]

> +	ret =3D devm_request_irq(dev, irq,
> +			       bmi088_accel_data_rdy_trig_poll,
> +			       IRQF_TRIGGER_RISING,
> +			       "bmi088_accel_event",
> +			       indio_dev);
> +	if (ret)
> +		return ret;

[Severity: High]
Should devm_request_irq() pass IRQF_NO_THREAD here?

Without IRQF_NO_THREAD, forced IRQ threading (threadirqs or
CONFIG_PREEMPT_RT) converts bmi088_accel_data_rdy_trig_poll() into a
threaded handler running with local IRQs enabled.  It then calls
iio_trigger_poll(), which requires hardirq context and invokes
generic_handle_irq() -> handle_simple_irq(), acquiring desc->lock
without disabling IRQs.

> +	data->dready_trig =3D devm_iio_trigger_alloc(dev,
> +						   "%s-dev%d",
> +						   indio_dev->name,
> +						   iio_device_id(indio_dev));

[Severity: High]
Does requesting the IRQ with devm_request_irq() before
devm_iio_trigger_alloc() invert devres teardown and allow a hardirq
use-after-free on data->dready_trig?

Because devres unwinds in LIFO order, devm_iio_trigger_release() frees
data->dready_trig (and its subirq descriptors) before devm_irq_release()
calls free_irq():

CPU0 (remove / probe rollback)    CPU1 (<hardirq>)
iio_trigger_unregister(dready_trig)
...
devm_iio_trigger_release()
  iio_trigger_free(dready_trig)
                                  bmi088_accel_data_rdy_trig_poll()
                                    iio_trigger_poll(data->dready_trig)
                                      <-- use-after-free
devm_irq_release()
  free_irq(irq, indio_dev)

Manual teardown in bmi088_accel_core_remove() (buffer cleanup, trigger
unregister, pm_runtime_disable(), and power down) also runs while the
devm-managed IRQ is still active.

[ ... ]

> @@ -579,14 +722,38 @@ int bmi088_accel_core_probe(struct device *dev, str=
uct regmap *regmap,
>  	pm_runtime_use_autosuspend(dev);
>  	pm_runtime_put(dev);
> =20
> +	if (irq > 0) {
> +		ret =3D bmi088_accel_trigger_probe(data, indio_dev, irq);
> +		if (ret)
> +			goto err_pm_cleanup;
> +	}

[Severity: High]
Is bmi088_accel_trigger_probe() called while the device is
runtime-suspended and powered down?

bmi088_accel_chip_init() leaves the sensor in post-reset suspend mode,
and the lines above mark the device RPM_SUSPENDED and drop the runtime
PM reference.  bmi088_accel_trigger_probe() then calls
bmi088_accel_config_irq() to update BMI088_ACCEL_REG_INT1_IO_CONF
without calling pm_runtime_resume_and_get(dev).  Because that register
is cached in regmap and runtime resume does not call regcache_sync(), a
write ignored while suspended leaves INT1 disabled in hardware while
cached as enabled.

> +	ret =3D iio_triggered_buffer_setup(indio_dev,
> +					 iio_pollfunc_store_time,
> +					 bmi088_accel_trigger_handler,
> +					 NULL);

[Severity: High]
Does passing NULL for setup_ops leave the accelerometer powered down
when buffered capture uses an external trigger?

Runtime PM resume is only done in
bmi088_accel_data_rdy_trigger_set_state(), which runs only for the
internal data-ready trigger.  When userspace attaches an external
trigger (or on boards where irq <=3D 0 and no internal trigger is
created), bmi088_accel_trigger_handler() reads BMI088_ACCEL_REG_XOUT_L
while the sensor is suspended and pushes stale or zeroed samples into
the buffer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230082334.1664=
618-1-jerrysteve1101@gmail.com?part=3D4
