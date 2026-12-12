Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089705;
	b=pv6xMKQC1Tjvlc2nMNs9EVQBni2as8LryxEBxwtCTGRKZnWKUuYQbmkLlxhw3aOK6ZQu
	 Q+Y5cpQhttpOYs9zikD9B7ah0ocm45OH0pjSECIk7B7Ij2wvUODs/xCq8PDB2OOWkRwyq
	 dca4ZHaIc6eUHYQoOSHDT7gFL6jAx0U44VfkMIRTiFKVMNjOpiHV9AvwcW7/3JEtZSnxa
	 YK0b+KrzDygyHA30OrROK1m3t+CCbxWpEOGDaimU9w/BL76xcRruc3GKld0zXOyyM5vce
	 lxkiK22xhBOZnH5jlbhGtLgtzSyTQsXAK5EffexsE8uO2eUUVLwScI2Zx2RzXxU6VLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089705;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JEgHnEGY+xlWqt2P9XWKBQWFcj2ZhVUiHxOXIO/od1c=;
	b=WiZ3UCleDEpB58jfvemjNq6nnVTeP70S+efGG4DOw046WNnn3I+jbytCg8mB9osyabxE
	 75GXFS9H/TdrYZN1zH96+WapVVo6PVhX8+B3Bywb+uGISe5/91OLW4pQlQhcVi/uuW0d9
	 /oRoswio5WQLhhi6YWp+pIj89DwJYhXF1W9T4bI1ot+2mKDWhHzKNAWKq7Jxnyr2JrxOP
	 tOhg/3Sr71Tz4JynUp9tNGDBKc5DthnAfgqOXBW/fWOO+owH1L5FPm96Y4tRuwj7tqo+/
	 ZNCZRQAN4ftk0/iwtVfqINxtVxsg9FFFrNl8Ai6AhlzgPlTbewdTVBbt5qO8kTgN/Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJjKzWI+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 746A3606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 15:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJjKzWI+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12D791F01562;
	Sat, 12 Dec 2026 15:35:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797089705;
	bh=JEgHnEGY+xlWqt2P9XWKBQWFcj2ZhVUiHxOXIO/od1c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mJjKzWI+s0jbKUTQrPFYQdHmgu9bduEoujJhyGVHSd6ttKj7lWAnmdviNigAzCyJE
	 9O7fYE9Vwz5nQOGAaB1SX3x+rHCuG1zSoRkIlOE0IOlCLIz3mOoAcjvT1qOJQFSZsT
	 9L7Lw2dqaLm+EtNiz8WF54qU6EDDxjvhrt4cMgCdg8bCRNxx53DN8VSZC1RYEK4tpY
	 y0H7N5+eLdvRX4NkY+jlyQdyVSO4p9bh8U6H6FnbGJLiMD9wzZY/bu3yULclu/cyfH
	 /ct7L3E19qtMHh7ARrdDyHcQ5slUTHbvOZNFjP6LlTjEDE6hpj0fBjDuCN6//qQiNf
	 mD1vMlgTjxZ7w==
Message-ID: <sashiko-outbox-265740@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] iio: adc: add NXP PCF8591 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miao Tianzhong" <3514767322@qq.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-iio-pcf8591-v1-v3-2-ea1c1e66044b@qq.com>
References: <20261212-iio-pcf8591-v1-v3-0-ea1c1e66044b@qq.com>
 <20261212-iio-pcf8591-v1-v3-2-ea1c1e66044b@qq.com>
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
Date: Sat, 12 Dec 2026 15:35:03 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] iio: adc: pcf8591_probe() ignores optional DT clocks property
- [Medium] iio: adc: pcf8591 default fwnode_xlate mismatches DT channel
  binding
--

commit f29b9db75d73d675e3283d6d370bffead381bf8d
Author: Miao Tianzhong <3514767322@qq.com>

iio: adc: add NXP PCF8591 driver

This commit adds an IIO driver for the NXP PCF8591 8-bit ADC/DAC over
I2C, exposing single-ended and differential input channels along with
the analog output channel and its powerdown attribute.

> diff --git a/drivers/iio/adc/pcf8591-adc.c b/drivers/iio/adc/pcf8591-adc.c
> new file mode 100644
> index 0000000000000..2317e7fea9853
> --- /dev/null
> +++ b/drivers/iio/adc/pcf8591-adc.c

[ ... ]

> +static const struct iio_chan_spec pcf8591_channels[] =3D {
> +	PCF8591_CHAN_SE(0, PCF8591_MUX(PCF8591_AIP_4_SINGLE, 0), 0),
> +	PCF8591_CHAN_SE(1, PCF8591_MUX(PCF8591_AIP_4_SINGLE, 1), 0),
> +	PCF8591_CHAN_SE(2, PCF8591_MUX(PCF8591_AIP_4_SINGLE, 2), 0),
> +	PCF8591_CHAN_SE(3, PCF8591_MUX(PCF8591_AIP_4_SINGLE, 3), 0),
> +	PCF8591_CHAN_DIFF(0, 1, PCF8591_MUX(PCF8591_AIP_2_DIFF, 0), 0),
> +	PCF8591_CHAN_DIFF(0, 3, PCF8591_MUX(PCF8591_AIP_3_DIFF, 0), 0),
> +	PCF8591_CHAN_DIFF(1, 3, PCF8591_MUX(PCF8591_AIP_3_DIFF, 1), 0),
> +	PCF8591_CHAN_DIFF(2, 3, PCF8591_MUX(PCF8591_AIP_3_DIFF, 2), 0),
> +	PCF8591_CHAN_DAC(0),
> +};

[ ... ]

> +static const struct iio_info pcf8591_info =3D {
> +	.read_raw =3D pcf8591_read_raw,
> +	.write_raw =3D pcf8591_write_raw,
> +};

[Severity: Medium]
Does omitting .fwnode_xlate in pcf8591_info mismatch the channel numbering
documented in Documentation/devicetree/bindings/iio/adc/nxp,pcf8591.yaml?

Without a custom .fwnode_xlate, __fwnode_iio_simple_xlate() indexes
indio_dev->channels[] directly with the single io-channels cell, placing
the differential inputs at 4 to 7 and the DAC output at 8.

Commit "dt-bindings: iio: adc: add NXP PCF8591" instead documents AIN0 to
AIN3 as channels 0 to 3 and the analog output as output channel 0.  As a
result, a DT consumer requesting io-channels =3D <&pcf8591 0> always gets
AIN0, and the analog output is only reachable at undocumented index 8.

[ ... ]

> +	ret =3D devm_regulator_get_enable_optional(dev, "vdd");
> +	if (ret < 0 && ret !=3D -ENODEV)
> +		return dev_err_probe(dev, ret, "failed to enable vdd supply\n");
> +
> +	ret =3D devm_regulator_get_enable_read_voltage(dev, "vref");
> +	if (ret < 0 && ret !=3D -ENODEV)
> +		return dev_err_probe(dev, ret, "failed to get vref voltage\n");

[Severity: Medium]
Should pcf8591_probe() also request and enable the optional clocks
property from Documentation/devicetree/bindings/iio/adc/nxp,pcf8591.yaml?

On boards where EXT is tied high and OSC is driven by a
software-controlled clock, the external oscillator clock is never enabled
(and may be gated off by clk_disable_unused()), preventing A/D
conversions and D/A auto-refresh from working.

Calling devm_clk_get_optional_enabled(dev, NULL) before chip init would
keep the clock enabled and honor -EPROBE_DEFER from the clock provider.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-iio-pcf859=
1-v1-v3-0-ea1c1e66044b@qq.com?part=3D2
