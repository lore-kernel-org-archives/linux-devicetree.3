Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632663;
	b=PToq3PzORx9quTmsQiGhaIj6WoQ5zJHp+wZfTHStlwzBCAjKpTt9CwjtR1190okaDLAi
	 wmzj4RuSJ4gZdM+1BOoM+k1rdWjzOXzz3Fdh1rTMMt77+lIG+9tr4WKTxHwlq6U+8pF3C
	 xyMvYqbViQEXh9wXjNO1Xyb2W544htLeZafXuOoCFtgtWF7T3piSdmH09zfimkDmZDcWh
	 qnhCDspD18krzNz15fhTPNvoiiOjzsdghjQLPQMrOCyc4yfrad1zlOOS09yNtLwOMxLAA
	 vn+KbPXL43pzPjUV+R8UE5C7b/Eloy4VmymqeJ0wuIF2tEIp0ftNS5VRYz/sMksVBrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632663;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=9ZqZx2ki20dMgnZlHQcp1xiGCztbhJCfu4Fst7rnnWA=;
	b=GeAWJFZkhAF5WFM0UVDfIii03jAflY5XldobKNnFsRwxvbPHIzrvEfPMBpTSxS9DJ1W5
	 K2XparV+N1B+ahIsEu87Pfpu52+kjl3GB6o/PMwOkNTaIVxnLhHuf31BztRyODZS8nsRI
	 PTAG+spIW9DDfyDrwNEnFhULTQ+As2yDZjf6QSP2C6tRqGOCG/0GRCNXaYr1iotJrLHZ6
	 qmtp8CJt4NAyPfrYiorIztkTvHbgeKZOq88rbJ/eywB04vayBlQMK1i79HAgD3oOzYwhn
	 bDMUy98CgbNp/zR/v/vBj/wBnXmFKPlTJK8tknCxGhyRj/OleavDVLqS9gwJtULGJCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DQWqLBZi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71CB3606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:37:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DQWqLBZi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20AA81F00936;
	Mon,  7 Dec 2026 08:37:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796632663;
	bh=9ZqZx2ki20dMgnZlHQcp1xiGCztbhJCfu4Fst7rnnWA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DQWqLBZit1RATUR2WHUAEdtTZ417D4z5QrTWkCf2t5VRwt3hILBHCAQEkCgzLqx3v
	 B8v30n3aQd2RjGItOQiPmYfNbrCvwiUC7SLjjPK3oHbcv6Nqig9+bHfUsi81ix7Q9p
	 kh+rrZ2xPGGuC/vdgaSypaPngi6jQ1WQ5nT0h47pgF6HXpxoENCTXdcyzGQe9+jNb6
	 MC6Ri1zpudU/dVvtDi8bAgH8KyFpiv+z9yp3CYjEPsmkzA4ZrMYxEdG+8OcgbxX/a8
	 HQeltBEOr+EF0PfZlFqnIc/b5YpsKXybeqg1jviNsoe3TB1DjTjKzVltbP6w7M6dmV
	 DUUDz5HMqy0uw==
Message-ID: <sashiko-outbox-253588@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 3/7] thermal/drivers/loongson2: Fix Loongson-2K2000
 trip point programming
Reply-To: sashiko-reviews@lists.linux.dev
To: "Binbin Zhou" <zhoubinbin@loongson.cn>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <0b71ce2eba172e6f092a234076891df465955626.1796630519.git.zhoubinbin@loongson.cn>
References: <cover.1796630519.git.zhoubinbin@loongson.cn>
 <0b71ce2eba172e6f092a234076891df465955626.1796630519.git.zhoubinbin@loongson.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:37:42 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] thermal/loongson2: 2K2000 trip gate truncation causes
  level-IRQ storm
- [Medium] thermal: loongson2_thermal_set() truncates trip thresholds
  toward zero
--

commit 72777526c121beb1f72d614d765b86303cfdf7f5
Author: Binbin Zhou <zhoubinbin@loongson.cn>

thermal/drivers/loongson2: Fix Loongson-2K2000 trip point programming

This commit adds a per-SoC set_trips_regs callback and implements the
Loongson-2K2000 split 16-bit gate programming alongside the existing
Loongson-2K1000 path.

> diff --git a/drivers/thermal/loongson2_thermal.c b/drivers/thermal/loongs=
on2_thermal.c
> index f2282574e3481..d72b188ae6261 100644
> --- a/drivers/thermal/loongson2_thermal.c
> +++ b/drivers/thermal/loongson2_thermal.c

[ ... ]

> @@ -46,58 +72,93 @@ struct loongson2_thermal_data {
>  	const struct loongson2_thermal_chip_data *chip_data;
>  };
> =20
> -static void loongson2_set_ctrl_regs(struct loongson2_thermal_data *data,
> -				    int ctrl_data, bool low, bool enable)
> +static void loongson2_thermal_set(struct loongson2_thermal_data *data,
> +				  int low, int high, bool enable)
>  {
> -	int reg_ctrl =3D 0;
> -	int reg_off  =3D data->chip_data->thermal_sensor_sel * 2;
> -	int ctrl_reg =3D low ? LOONGSON2_THSENS_CTRL_LOW_REG : LOONGSON2_THSENS=
_CTRL_HI_REG;
> -
> -	reg_ctrl =3D ctrl_data + HECTO;
> -	reg_ctrl |=3D enable ? 0x100 : 0;
> -	writew(reg_ctrl, data->ctrl_reg + ctrl_reg + reg_off);
> -}
> +	low =3D clamp(low, LOONGSON2_LOWEST_VALID_TEMP, LOONGSON2_HIGHEST_VALID=
_TEMP);
> +	high =3D clamp(high, LOONGSON2_LOWEST_VALID_TEMP, LOONGSON2_HIGHEST_VAL=
ID_TEMP);
> =20
> -static int loongson2_thermal_set(struct loongson2_thermal_data *data,
> -				 int low, int high, bool enable)
> -{
>  	/* Set low temperature threshold */
> -	loongson2_set_ctrl_regs(data, clamp(low, -40, 125), true, enable);
> +	data->chip_data->set_trips_regs(data, low / MILLIDEGREE_PER_DEGREE, tru=
e, enable);
> =20
>  	/* Set high temperature threshold */
> -	loongson2_set_ctrl_regs(data, clamp(high, -40, 125), false, enable);
> -
> -	return 0;
> +	data->chip_data->set_trips_regs(data, high / MILLIDEGREE_PER_DEGREE, fa=
lse, enable);
>  }

[Severity: Medium]
Does truncating low and high toward zero via signed division by
MILLIDEGREE_PER_DEGREE break threshold rounding for negative low trips and
fractional positive high trips?

When a trip at or below 0 mC is crossed, thermal_zone_handle_trips() sets
*low =3D td->threshold - 1 so the low comparator does not refire while the
temperature stays at td->threshold.  Because C signed division truncates
toward zero, low =3D -1 mC becomes 0 C (and -10001 mC becomes -10 C),
canceling the -1 mC offset and programming low_gate equal to the threshold.

For a positive fractional high threshold such as 40500 mC (writable via
sysfs trip_point_N_temp or thermal netlink), dividing toward zero truncates
to 40 C instead of rounding up to 41 C, causing continuous spurious
interrupts across the 40.05 C to 40.99 C range on Loongson-2K2000.

[ ... ]

>  static int loongson2_2k2000_get_temp(struct thermal_zone_device *tz, int=
 *temp)
>  {
> -	int val;
>  	struct loongson2_thermal_data *data =3D thermal_zone_device_priv(tz);
> +	int val;
> =20
> -	val =3D readl(data->temp_reg);
> -	*temp =3D ((val & 0xffff) * 820 / 0x4000 - 311) * KILO;
> +	val =3D FIELD_GET(LOONGSON2_THSENS_OUT_16B_MASK, readl(data->temp_reg));
> +	*temp =3D (val * LS2K2000_TEMP_MUL / LS2K2000_TEMP_DIV - LS2K2000_TEMP_=
OFFSET) * KILO;
> =20
>  	return 0;
>  }
> =20
> +static void loongson2_2k2000_set_trips_regs(struct loongson2_thermal_dat=
a *data,
> +					    int temp, bool low, bool enable)
> +{
> +	u32 sel =3D data->chip_data->thermal_sensor_sel;
> +	u32 hi_reg, ctrl_reg;
> +	u8 gate_lo, gate_hi;
> +	int val, gate;
> +
> +	gate =3D (temp + LS2K2000_TEMP_OFFSET) * LS2K2000_TEMP_DIV / LS2K2000_T=
EMP_MUL;

[Severity: Medium]
Can truncating gate downward here cause a continuous level-triggered
interrupt storm on Loongson-2K2000?

For a non-integer positive high threshold such as 40500 mC (writable via
sysfs trip_point_N_temp), loongson2_thermal_set() truncates high to 40 C
and this formula computes gate =3D 7013.  All 20 raw sensor values in
[7014, 7033] satisfy val > 7013 and assert the level-high interrupt, yet
loongson2_2k2000_get_temp() truncates them to 40000 mC (< 40500 mC).

When loongson2_thermal_irq_thread() clears LOONGSON2_THSENS_STATUS_REG and
calls thermal_zone_device_update(), the 40500 mC trip stays uncrossed, so
thermal_zone_set_trips() returns early without reprogramming gate and the
level-high interrupt immediately re-asserts.

Because (temp + LS2K2000_TEMP_OFFSET) * LS2K2000_TEMP_DIV /
LS2K2000_TEMP_MUL truncates downward for 165 of 166 integer temperatures in
[-40, 125] (e.g., 40000 mC gives gate =3D 7013, which decodes to 39000 mC),
val =3D=3D gate would also hit the same storm on default integer devicetree
trips if the hardware comparator is inclusive.  Passing millidegrees to
loongson2_2k2000_set_trips_regs() or rounding positive high trips up to
match loongson2_2k2000_get_temp() granularity would prevent the mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796630519.gi=
t.zhoubinbin@loongson.cn?part=3D3
