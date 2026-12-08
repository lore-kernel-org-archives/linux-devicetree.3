Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696798;
	b=Yrpeh83Dz3O+XRA5kM8ihHv0GJdJdGfNfIoU9h7BrqNfDmDqH0DrSpZCMN8N0aJOjfBP
	 3OECANXyFSK1wnesfReD0Cn2rnYKs4bu3UsSIN9BeOFXLyZ1bBRKda2/PlFQ5druPuOvk
	 FweETmb21C8tVRDhlAS47CwLwMafnOZfQwgjcia0em/7bQWERjXi9IEySgrbQMBLhgV2U
	 YzN6dgM9MorSKWunX3qj6fM5L72GNctS8QwibOmpr3np7VRRbmNy1IlYR+7tPqAy7Usxh
	 zcSXFElckMj8uPe4hAXsGWwCK2iG96zMP1qL/hsl1RF7MrTg/OTqy2n/R+n06owVH+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696798;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jOtx3Y4l5z99rMBEuCd8pMOL9L/lCWbRF2nkjjL0KVE=;
	b=dRWIOj2eiCy9qlhZLUJZoodILJV9QBzgwaiwAAPelqDI6vHSWQU3suua/K/UXSEN00W2
	 AQwmL/E71aZ0EDqVycf058qcJSYn2kTVtq20MGcrR6tCX4KA6MQQYUug7uDYrxeuHo0UM
	 TrxF40eBuG1CZe412WsfRKV/2mmKG0jnYJ7CNzCFwSAEak6tQEWGRRArlh8VZct2o/6s7
	 Bh1ODypfuBNLs6K8MiF/JfqY9oOCWuXCxUeVpTXJbGNciITLuzoWGFvkckcZdpVcNtPnJ
	 ZoFYIntyvlNvpcI9rCMvIvXw0tUmci9kfAOmgRZL+bYSn1puFckaxYQQeSA9mvNuC3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mK/Pk9n2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E5F3606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 02:26:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mK/Pk9n2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A389E1F00A04;
	Tue,  8 Dec 2026 02:26:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796696797;
	bh=jOtx3Y4l5z99rMBEuCd8pMOL9L/lCWbRF2nkjjL0KVE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mK/Pk9n2WvAMTaKPb0r/Uz+ztJpACJ0/MVO22WjEJESQgd2z7o1vNs/YA6YVjSBt1
	 +hwYlNJQN2zq/niBURMV7AgSRHhtj1wwnc99TahaKqY/1MLrQseOL0X/LQmmP9HmrA
	 8HdyoOirDi0HbK1kEjLfcY72antTO0OXU9UfzcybTpSQoSCPI8IdCyAudqJNDtZ7Vw
	 qLz+e+7lNAlrjNtYO4uQT1e9GK7/nPKIwV/hjClwZXGxbSsE0R8SRycfvzTNahHqem
	 IvSsvakMAZ8JKnFBYTB+c/VzrWwod9PPUDWmkM8uigLPEhhRyJZtIX2dZRGZN56sLQ
	 ej750CDOiGx5w==
Message-ID: <sashiko-outbox-255631@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/11] iio: frequency: admv1355: add temperature sensor
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rodrigo Alencar" <rodrigo.alencar@analog.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-admv1355-driver-v1-3-4d025b50725c@analog.com>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-3-4d025b50725c@analog.com>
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
Date: Tue, 08 Dec 2026 02:26:37 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] iio: admv1355: AB-BA lock inversion between prepare_lock and
  st->lock
- [Medium] iio: admv1355: admv1355_read_temp() clears RF_HS_PD in
  POWER_DOWN
--

commit 583b84600f703cb10ac371abb48e7449e65e80c5
Author: Rodrigo Alencar <rodrigo.alencar@analog.com>

iio: frequency: admv1355: add temperature sensor support

This commit adds support for reading the ADMV1355 on-chip temperature sensor
through the in_temp0_input channel, keeping the sensor and ADC reference
powered down outside conversions.

> diff --git a/drivers/iio/frequency/admv1355.c b/drivers/iio/frequency/adm=
v1355.c
> index bd2f4ceeed0dd..6ef86a72b427f 100644
> --- a/drivers/iio/frequency/admv1355.c
> +++ b/drivers/iio/frequency/admv1355.c

[ ... ]

> @@ -791,6 +826,71 @@ static int admv1355_read_calibbias(struct admv1355_s=
tate *st,
>  	return admv1355_filter_readback(st, reg, val);
>  }
> =20
> +/* ADC configuration for the temperature sensor, see datasheet Rev. A p.=
 76 */
> +static const struct reg_sequence admv1355_temp_start_seq[] =3D {
> +	{ ADMV1355_REG_ADC_LON_CTRL, ADMV1355_ADC_RESET_MSK },
> +	{ ADMV1355_REG_ADC_CTRL, ADMV1355_ADC_EN_MSK | ADMV1355_ADC_CLK_EN_MSK =
},
> +	{ ADMV1355_REG_LON_TAP, ADMV1355_LON_RESET_MSK },
> +	{ ADMV1355_REG_POWER_DOWN, 0x00 },
> +	{ ADMV1355_REG_ADC_MUX, ADMV1355_ADC_MUX_TEMP },
> +	{ ADMV1355_REG_ADC_LON_CTRL,
> +	  ADMV1355_LON_AUTO_EN_MSK | ADMV1355_ADC_RESET_MSK, 1000 },
> +};

[Severity: Medium]
Should this clear only ADMV1355_TEMP_SENSOR_PD_MSK and
ADMV1355_ADC_REF_PD_MSK instead of writing 0x00 to
ADMV1355_REG_POWER_DOWN?

admv1355_init_seq keeps ADMV1355_RF_HS_PD_MSK set in
ADMV1355_REG_POWER_DOWN, so writing 0x00 transiently powers up the RF_HS
block for at least the 1 ms conversion delay on every in_temp0_input read.

Clearing only those two bits (for example with regmap_clear_bits() or by
masking the already-saved register value) would preserve the other
power-down bits.

[ ... ]

> +static int admv1355_read_temp(struct admv1355_state *st, int *val)
> +{
> +	unsigned int saved[ARRAY_SIZE(admv1355_temp_saved_regs)];
> +	unsigned int code, i;
> +	int ret, ret2;
> +
> +	guard(mutex)(&st->lock);
> +
> +	for (i =3D 0; i < ARRAY_SIZE(admv1355_temp_saved_regs); i++) {
> +		ret =3D regmap_read(st->regmap, admv1355_temp_saved_regs[i],
> +				  &saved[i]);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	ret =3D regmap_multi_reg_write(st->regmap, admv1355_temp_start_seq,
> +				     ARRAY_SIZE(admv1355_temp_start_seq));

[Severity: High]
Can holding st->lock across SPI transfers here cause an ABBA deadlock with
the Common Clock Framework's prepare_lock?

admv1355_lo_clk_notifier() takes st->lock on POST_RATE_CHANGE under
prepare_lock.  Conversely, admv1355_read_temp() holds st->lock across
synchronous SPI transfers, which on an auto_runtime_pm controller (such as
spi-cadence) can resume the controller and call clk_prepare_enable():

CPU0                              CPU1
----                              ----
lock(&prepare_lock)
                                  lock(&st->lock)
lock(&st->lock)
                                  lock(&prepare_lock)

 *** DEADLOCK ***

CPU0: clk_set_rate() -> clk_prepare_lock() -> ... ->
      admv1355_lo_clk_notifier() -> guard(mutex)(&st->lock)
CPU1: admv1355_read_temp() -> regmap_read() -> __spi_sync() ->
      __spi_pump_transfer_message() -> pm_runtime_get_sync() ->
      cdns_spi_runtime_resume() -> clk_prepare_enable() ->
      clk_prepare_lock()

Because prepare_lock is global, this deadlock stalls all clock operations
system-wide along with the SPI bus and the ADMV1355, and in_temp0_input is
world-readable.  Deferring the SPI register updates out of
admv1355_lo_clk_notifier() to a workqueue would break the lock cycle.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-admv1355-d=
river-v1-0-4d025b50725c@analog.com?part=3D3
