Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083755;
	b=IaTOS3uxi3Tdf4adko9vZQRAqeWcLYuwT/PeLiHFIukqAYtu+2hcX6hDLp1OEya1n6ju
	 6894iH68YijN5XQcaK48KGcdbTV6FJAVrsjyeVFNmHy8AJXhMZr+xLG2l6hlxsSRBeR5X
	 Rh9Hu5Sp7oDcltos/nFjuSz2ry/xhf8w4tpWA6QEJtL7WqE6DxpNsIwb1wIChRZG1mhNZ
	 Kr88Su4JCyz3y7ma9+xTT4irLVsDx+7kXQH/IZwRdzvYnXpCk12JFykqHzwv0HM+8BrQ3
	 gm2powRlqugofNsQnWIbjslz8xY8oTLyoDoIIVJRWCkv9hn+RdSw+1DlV20JFpkDKJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083755;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Fxhtj6vL+D3D0wpmn6L1CGePPm85EbI8vbbU5kTeouY=;
	b=VdkGiX0ZNrirHMux2Ha4a4yrZo67fZQIj+7x69876JGi9lbvtLGsa+lVUJAVGeU5XRGz
	 0RFuN2aj+hvnWuQYG4YLQbs/KO1gzlx0VpTolZ0fTYIVoyY5HDsboMZs6fRrBy3mEWfXP
	 EdzQbrRk3jwiTbOAlh6cZiveAWNyYTEf38A6GTfwy5dDZ/21UwFSgc8djTvX/U5RBeS5W
	 nwuMPNYTNlQMjKs/WpaPaS4WyFILyvv7hSIVXT05KctVBq7eBicAuj1pm/ytGM3f6Vi1P
	 Nr7GUT0zORIFoYR123nr0xjsGAJlFIp8n+7v1pkhIV/uZIIM0HTJDfrtOq8cLrdJ5/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6IlflY0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D6DB606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 03:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6IlflY0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E5A61F000D9;
	Thu, 24 Dec 2026 03:42:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798083755;
	bh=Fxhtj6vL+D3D0wpmn6L1CGePPm85EbI8vbbU5kTeouY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a6IlflY0RSJOKtnHmTMPOw4yFAQETo02a5RC7n0QTk4eLod5zRvkmmF/iITjZXtiA
	 yzcOeiNgSquEZE0iWcP3Tu1SHbdC0zkqkLRcM813k529iMUeE5XXoTZDWth5vv86HP
	 5ZM5oEhhX7636mWko8JLnzRTzGy8A+lRS3IXnAbeL3I5NuUTTzWFVD7/8+bs3943V7
	 uJ1wZBdW3di3iR/3fWzEUrDUBhsvewwpo5FF7z0KN7fEpQKl78au+0UpJDKWyIgp0v
	 BoJdgX7Q1Eux+kopDu+bhHK/Glv3XBACjxa5Y+dylEjtOkY9VwF0lk8XqKg3hu9Rde
	 ZKLzWwUDa+Tpg==
Message-ID: <sashiko-outbox-286831@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/6] power: supply: max17042_battery: Write the
 io-channel temperature to the gauge
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erik Peterson" <emcp@enser.io>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-b4-max17042-v2-6-56e1d576995b@enser.io>
References: <20261224-b4-max17042-v2-0-56e1d576995b@enser.io>
 <20261224-b4-max17042-v2-6-56e1d576995b@enser.io>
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
Date: Thu, 24 Dec 2026 03:42:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] power: supply: max17042_battery: unclamped MAX17042_TEMP
  write can wrap s16
- [Medium] power: supply: max17042_battery: temp_work bypasses
  init_complete during POR
--

commit b6b80b18cfd3f597ce80f3d07ecd7cb00867cbe8
Author: Erik Peterson <emcp@enser.io>

power: supply: max17042_battery: Write the io-channel temperature to the ga=
uge

When CONFIG.TEX is set and temperature comes from an IIO channel, this
commit writes the temperature reading to MAX17042_TEMP on reads, probe,
resume, and every 20 seconds via a deferrable work item.

> diff --git a/drivers/power/supply/max17042_battery.c b/drivers/power/supp=
ly/max17042_battery.c
> index 339f2b32f3cf3..5fb313c362938 100644
> --- a/drivers/power/supply/max17042_battery.c
> +++ b/drivers/power/supply/max17042_battery.c

[ ... ]

> @@ -144,6 +149,15 @@ static int max17042_get_temperature(struct max17042_=
chip *chip, int *temp)
> =20
>  		/* millidegree Celsius to tenths of a degree */
>  		*temp /=3D 100;
> +
> +		/*
> +		 * With CONFIG.TEX set, the gauge uses its Temp register, which
> +		 * only the host writes, for the TALRT_Th alerts and for its
> +		 * temperature compensation. 1/256 degree Celsius per LSB.
> +		 */
> +		if (regmap_test_bits(map, MAX17042_CONFIG, MAX17042_CONFIG_TEX) > 0)
> +			regmap_write(map, MAX17042_TEMP,
> +				     (u16)DIV_ROUND_CLOSEST(*temp * 256, 10));
>  		return 0;
>  	}

[Severity: Medium]
Can the cast to u16 wrap MAX17042_TEMP when the thermistor reads outside
[-128.0, +127.9] C?

MAX17042_TEMP is a signed 16-bit register at 1/256 C per LSB (S16_MIN to
S16_MAX).  In-tree thermistor tables such as adcmap7_100k in
drivers/iio/adc/qcom-vadc-common.c report up to 130048 mC (*temp =3D=3D 130=
0),
which scales to 33280 (0x8200) and wraps to -126.0 C.

Wrapping an over-temperature reading to a negative value suppresses the
high-temperature alert (TMX) and feeds an inverted temperature into
ModelGauge compensation.  Extreme faulted readings also overflow signed
32-bit int in *temp * 256 before the division.

Clamping *temp before scaling and clamping the scaled result to
[S16_MIN, S16_MAX] before casting to u16 avoids both.

[ ... ]

> @@ -1591,6 +1624,15 @@ static int max17042_probe(struct i2c_client *clien=
t, struct device *dev, int irq
> =20
>  	chip->irq =3D irq;
> =20
> +	if (chip->temp_chan) {
> +		INIT_DEFERRABLE_WORK(&chip->temp_work, max17042_temp_worker);
> +		ret =3D devm_add_action_or_reset(dev, max17042_cancel_temp_work,
> +					       chip);
> +		if (ret)
> +			return ret;
> +		queue_delayed_work(system_freezable_wq, &chip->temp_work, 0);
> +	}
> +
>  	ret =3D regmap_read(chip->regmap, MAX17042_STATUS, &val);
>  	if (ret)
>  		return dev_err_probe(dev, ret, "failed to read status\n");

[Severity: Medium]
Should temp_work wait until chip->init_complete is set before touching
the gauge?

max17042_probe() queues temp_work immediately before checking
STATUS_POR_BIT, and neither max17042_temp_worker() nor max17042_resume()
checks chip->init_complete as max17042_get_property() does.  When
STATUS_POR_BIT is set, temp_work can race with max17042_init_worker():

CPU0 (probe / init_worker)         CPU1 (temp_worker)
max17042_probe()
  queue_delayed_work(temp_work, 0)
  STATUS_POR_BIT set
  schedule_delayed_work(work, 0)
                                   max17042_temp_worker()
max17042_init_worker()               max17042_get_temperature()
  max17042_init_chip()                 regmap_test_bits(CONFIG, TEX)
    ... POR init ...                     <-- races with POR init
    writes MAX17042_CONFIG (TEX=3D1)
  WRITE_ONCE(init_complete, true)

This issues I2C traffic to MAX17042_CONFIG and MAX17042_TEMP during DNR
polling, hibernate exit/restore, and model refresh.

Because POR clears CONFIG.TEX until max17042_init_worker() programs
config_data, the initial run also sees TEX cleared and skips writing
MAX17042_TEMP.  Since max17042_init_worker() does not kick temp_work
when init finishes, MAX17042_TEMP stays stale for at least 20 s.

Gating max17042_temp_worker() and max17042_resume() on
READ_ONCE(chip->init_complete), and starting temp_work only once
init_complete is set in max17042_probe() or at the end of
max17042_init_worker(), would avoid both problems.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-b4-max1704=
2-v2-0-56e1d576995b@enser.io?part=3D6
