Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619824;
	b=EXB4u8ACv3+o7kw251IH5gALclRPe48BeR8RDi42Jyxa/sIF3z7yzAVt0kpAihga96kO
	 8Z2idSE8Qv0fZBzJ20+rrAzzBycyJWlaSwx+qH43CTR+OT9IhppICxTqSxCNuAAzibYLh
	 kZF10cVodle9W/NLg+hNQ619BQVrYA5P1YSw+jSrXI6jIzT0g5Mi/i7Ra2JXQaxzA5QkJ
	 X6KZgR1POxrVZ9DX2O/bdM60+ChkqYJjhg8oN1ECNncLqjoJdcOfm2G+0ORC6jKs1XCsH
	 JXOi7BGArd+ua3JxT+JbBrheG5PDfwKuLiglu608CQh3engfa9duvFO9TwIlLLjiA4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619824;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3gxLfr+ay+BtT/3hnPIuTMrAUjwfiPIcrmRc/mrzXww=;
	b=17+S8vP/De1r4aXM9KjJsMEt8WGzNQYQpzyqzpSnGakcZVRtu8QtXqJwl/9OY/qjrJqU
	 mUKc/7eR74ONA2nAwpm19vwbr9HrOMJt5JiAdcaF7yCyZ1HofI21bb9iuBD90/3BExvUc
	 J1vTM/FcP5RsKqsjSeySStQwNEiEPZ5aSwnB9Oa59v4ZD759Oh33dLYBPm8TNCiTy75yB
	 WcxgbYqVxK3dLk+uU43qVjSsXoIVWwsAsZHSGnPTSbk5ARfXYifnPRjCZwKKN4CGpoXqe
	 iYdByFW6tzIt4SIrBtwMMdjGmz2j6VXDTb1WSEWcNf9fIMV4hvYp28QsNNGEnE8M/nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FxdMlSW/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 921D3606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:37:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FxdMlSW/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 043331F000D9;
	Wed, 30 Dec 2026 08:37:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798619824;
	bh=3gxLfr+ay+BtT/3hnPIuTMrAUjwfiPIcrmRc/mrzXww=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FxdMlSW/pUtOQWBa/wfuoZxLr4fSSOeqnzMOxTXJN6X+NCUlv2hbmVMUcwRa8RHaw
	 E3ffAmDpnkb/aB8X109IL3aFw2mYkUOV3/DucqZzYLIqqRolhC6e1kmq3yjjQjuWmp
	 TIE3NrF9K97k14bx6oeC9V4qjFvl800ZLgRw6O2s6IMSRszgvJMWt74SQ2N54atfda
	 FCaqc2ySD/12uPgxP+XTn704vacfEsEgc5XWppMhPIf4hTBlSJwKW5yM6bJQEcmgEd
	 HYbgrLLZvoKriTrMwMZJ+bRoARLQ0fWpHTzX4MWadQhXYdesVvPM5c8zbrYFZXiE9w
	 UOfZXS5RdNY4A==
Message-ID: <sashiko-outbox-292495@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/12] iio: accel: bmi088: support interrupt trigger
 type and open-drain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jun Yan" <jerrysteve1101@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230082334.1664618-7-jerrysteve1101@gmail.com>
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
 <20261230082334.1664618-7-jerrysteve1101@gmail.com>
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
Date: Wed, 30 Dec 2026 08:37:03 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] iio: accel: bmi088: rejecting untyped or level IRQs breaks
  probe
- [Medium] iio: accel: bmi088: missing IRQF_NO_THREAD for
  iio_trigger_poll()
- [Medium] iio: accel: bmi088: bmi088_accel_config_irq() accesses
  suspended chip
- [Medium] iio: accel: bmi088: unsynchronized race on
  data->dready_trigger_on
- [Medium] iio: accel: bmi088: UAF of data->dready_trig due to devm
  order
- [Medium] iio: accel: bmi088: DMA buffer shares cacheline with driver
  state
--

commit 6adc3bbc7ec1e482f5253af2a6463e72c9ad52b2
Author: Jun Yan <jerrysteve1101@gmail.com>

iio: accel: bmi088: support interrupt trigger type and open-drain

This commit parses the IRQ trigger type and drive-open-drain property to
configure the BMI088 interrupt pin polarity and output mode, and passes
the parsed trigger type to devm_request_irq().

> diff --git a/drivers/iio/accel/bmi088-accel-core.c b/drivers/iio/accel/bm=
i088-accel-core.c
> index e428c0b52f1b3..888ea7bd3b262 100644
> --- a/drivers/iio/accel/bmi088-accel-core.c
> +++ b/drivers/iio/accel/bmi088-accel-core.c

[ ... ]

> @@ -576,11 +575,17 @@ static int bmi088_accel_config_irq(struct bmi088_ac=
cel_data *data)
>  	reg =3D (data->irq_pin =3D=3D BMI088_ACCEL_PIN_INT1) ?
>  		BMI088_ACCEL_REG_INT1_IO_CONF : BMI088_ACCEL_REG_INT2_IO_CONF;
> =20
> -	/* Enable the interrupt output driver, active high push-pull */
> -	mask =3D BMI088_ACCEL_INT1_IO_CONF_BIT_ENABLE_OUT |
> -	       BMI088_ACCEL_INT1_IO_CONF_BIT_LVL;
> -
> -	return regmap_update_bits(data->regmap, reg, mask, mask);
> +	/* Enable the interrupt output driver with the requested polarity */
> +	mask =3D BMI088_ACCEL_IO_CONF_BIT_ENABLE_OUT |
> +	       BMI088_ACCEL_IO_CONF_BIT_OD |
> +	       BMI088_ACCEL_IO_CONF_BIT_LVL;
> +	val =3D BMI088_ACCEL_IO_CONF_BIT_ENABLE_OUT;
> +	if (irq_active_high)
> +		val |=3D BMI088_ACCEL_IO_CONF_BIT_LVL;
> +	if (irq_open_drain)
> +		val |=3D BMI088_ACCEL_IO_CONF_BIT_OD;
> +
> +	return regmap_update_bits(data->regmap, reg, mask, val);
>  }

[Severity: Medium]
Is the chip powered up when bmi088_accel_config_irq() writes INT1_IO_CONF
or INT2_IO_CONF?

In bmi088_accel_core_probe(), bmi088_accel_chip_init() leaves the sensor
in hardware suspend after soft reset, and runtime PM is initialized
suspended right before bmi088_accel_trigger_probe() runs.  Because
bmi088_accel_power_up() does not call regcache_sync() or rewrite the
IO_CONF registers, any write dropped in suspend mode leaves the interrupt
pin disabled or misconfigured.

Wrapping this configuration with pm_runtime_resume_and_get() and
pm_runtime_put_autosuspend() would bring the chip out of suspend first.

> =20
>  static irqreturn_t bmi088_accel_trigger_handler(int irq, void *p)

[Severity: Medium]
Does placing scan and the trigger state fields after buffer[2] in struct
bmi088_accel_data break DMA cacheline isolation?

drivers/iio/accel/bmi088-accel-core.c:struct bmi088_accel_data {
    ...
	u8 buffer[2] __aligned(IIO_DMA_MINALIGN); /* shared DMA safe buffer */
	struct {
		__le16 chans[3];
		aligned_s64 timestamp;
	} scan;
	struct iio_trigger *dready_trig;
	enum bmi088_accel_int_pin irq_pin;
	bool dready_trigger_on;
};

For I2C devices, regmap_bulk_read() passes data->buffer (from
bmi088_accel_get_temp(), which does not claim direct mode) and
data->scan.chans (from bmi088_accel_trigger_handler()) directly to
i2c_transfer().  On a non-coherent DMA controller, cacheline invalidation
for those buffers can corrupt adjacent fields such as dready_trig or
dready_trigger_on.

Moving dready_trig, irq_pin, and dready_trigger_on before buffer, and
isolating the DMA buffers at the end with __aligned(IIO_DMA_MINALIGN),
would keep driver state out of the DMA cachelines.

[ ... ]

> @@ -656,19 +661,34 @@ static int bmi088_accel_trigger_probe(struct bmi088=
_accel_data *data,
>  				      struct iio_dev *indio_dev, int irq)
>  {
>  	struct device *dev =3D regmap_get_device(data->regmap);
> +	bool irq_active_high, irq_open_drain;
> +	unsigned int irq_type;
>  	int ret;
> =20
>  	irq =3D bmi088_accel_get_irq(dev, irq, &data->irq_pin);
>  	if (irq < 0)
>  		return irq;
> =20
> -	ret =3D bmi088_accel_config_irq(data);
> +	irq_type =3D irq_get_trigger_type(irq);
> +	if (irq_type =3D=3D IRQF_TRIGGER_FALLING) {
> +		irq_active_high =3D false;
> +	} else if (irq_type =3D=3D IRQF_TRIGGER_RISING) {
> +		irq_active_high =3D true;
> +	} else {
> +		dev_err(dev, "Invalid interrupt type 0x%x specified\n",
> +			irq_type);
> +		return -EINVAL;
> +	}

[Severity: Medium]
Can returning -EINVAL here break probe for non-DT setups and existing
DTBs?

bmi088_accel_core_probe() treats any error from
bmi088_accel_trigger_probe() as fatal, which also disables direct sysfs
reads.  When a device is instantiated via i2c_device_id or spi_device_id
(or a 1-cell DT interrupt controller), irq_get_trigger_type() returns
IRQF_TRIGGER_NONE.  Existing DTBs written against 14aae60174db
("dt-bindings: iio: accel: Add bmi088 accelerometer bindings") may also
specify IRQ_TYPE_LEVEL_HIGH or IRQ_TYPE_LEVEL_LOW.

Defaulting IRQF_TRIGGER_NONE to IRQF_TRIGGER_RISING and falling back
without a trigger on unsupported types would avoid a probe regression.

> +
> +	irq_open_drain =3D device_property_read_bool(dev, "drive-open-drain");
> +
> +	ret =3D bmi088_accel_config_irq(data, irq_active_high, irq_open_drain);
>  	if (ret)
>  		return ret;
> =20
>  	ret =3D devm_request_irq(dev, irq,
>  			       bmi088_accel_data_rdy_trig_poll,
> -			       IRQF_TRIGGER_RISING,
> +			       irq_type,
>  			       "bmi088_accel_event",
>  			       indio_dev);
>  	if (ret)

[Severity: Medium]
Should devm_request_irq() include IRQF_NO_THREAD since
bmi088_accel_data_rdy_trig_poll() calls iio_trigger_poll()?

Without IRQF_NO_THREAD, CONFIG_PREEMPT_RT or threadirqs force-threads the
handler, so iio_trigger_poll() runs from thread context with hard IRQs
enabled on CONFIG_PREEMPT_RT.  That violates iio_trigger_poll()'s hardirq
contract and reaches handle_simple_irq(), which takes desc->lock without
disabling interrupts.

[Severity: Medium]
Can registering devm_request_irq() before devm_iio_trigger_alloc() cause a
use-after-free of data->dready_trig on driver unbind?

Because devres runs in LIFO order, devm_iio_trigger_release() frees
data->dready_trig before devm_irq_release() calls free_irq().  If a bus
error during disable leaves data->dready_trigger_on true and userspace
clears current_trigger before unbinding:

CPU0                              <hardirq>
bmi088_accel_core_remove()
  ...
  devm_iio_trigger_release()
    iio_trig_release()
      kfree(trig)
                                  bmi088_accel_data_rdy_trig_poll()
                                    if (data->dready_trigger_on)
                                      iio_trigger_poll(data->dready_trig)
                                        <-- use-after-free
  devm_irq_release()
    free_irq()

Allocating data->dready_trig before devm_request_irq() and clearing
data->dready_trigger_on unconditionally on disable would prevent this.

[Severity: Medium]
Is there a data race on data->dready_trigger_on between
bmi088_accel_data_rdy_trigger_set_state() and
bmi088_accel_data_rdy_trig_poll()?

data->dready_trigger_on is a plain bool accessed without a shared lock or
synchronize_irq().  On enable, bmi088_accel_set_new_data_irq() turns on
the hardware IRQ before setting the flag, so an early interrupt drops the
poll.  On disable, an in-flight interrupt can still poll while the trigger
is being detached:

CPU0                              CPU1 (<hardirq>)
bmi088_accel_data_rdy_trigger_set_state(false)
  bmi088_accel_set_new_data_irq(..., false)
                                  bmi088_accel_data_rdy_trig_poll()
                                    if (data->dready_trigger_on)
  data->dready_trigger_on =3D false
  return 0
iio_trigger_detach_poll_func()
                                      iio_trigger_poll(data->dready_trig)
                                        <-- races with detach

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230082334.1664=
618-1-jerrysteve1101@gmail.com?part=3D6
