Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154340;
	b=tQLD9xK+0wB3wQoSBi/LcsEJDc+6iSSXc8ZGVJMTGz96KHHqyWsKi7qySVaKQC6uVsF8
	 yqz5Rzl11+QTCUwW2Zqz9IJzhENScNQVNL3mC4LvelZuMI0bA2zUxuFqOSLRYTBtEOLMW
	 /55gmd3r4ibNNrd+y8e4Q/XodVtcgfcuHB6sWvNvDY0uGg7yPFR3DjKGMphZByK5/RbQ5
	 RnhupoOHscNl1EXxSvalQgIenD46oNALLuY+0dug5Kgz3tK5LjmwuCU72nylbHUsImjA7
	 8IXTMeTNDqKKrI00oIVVrLP9nibm40zlcQwUrVYjgHUy3/RKmyQXhVJPP6V5wsH8W7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154340;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yrZtL99bii4zhazR0ZlQkqxFz67fTcmkcl/QQ1Eeb3c=;
	b=5IzNqRHN2D84TRghttiBqMhgYbJTmY2r6caEs0800Ejal1bLFrHQ5ORk7BWOBCM5fxrQ
	 JMTUElji+qUH5J35T3obKrR6TMfLPxaC1GPr7QI3+yDdgA0ibgggwhYacON/m0oGQ7Frd
	 9hoxq3/cpPxr6hGyeove5aVwpbAbVj/LAZD9CFMzOzxFfjJNFEQnTgX7+JBqyoxLzs5fo
	 nw5UkTfk/3pW01kU3V5r7hqtKsOS5V2+SrfKewuT1xxfYcpXvy+1XHFdt+KV3De4Q1oaw
	 vUJ0k59xpDDrgngzg6ILx57CEVbFJ3DcIjIZJWcAiIZnnOE8joQiVgtdPu/ArwKaIFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFGhNlGV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 235DE606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 09:32:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFGhNlGV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 894B61F00936;
	Sun, 13 Dec 2026 09:32:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797154339;
	bh=yrZtL99bii4zhazR0ZlQkqxFz67fTcmkcl/QQ1Eeb3c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mFGhNlGVXvsavdtkVJR1w171FTnKGhgr5QbddZtlMRYF3yh60amQH5S2jN01mIrBm
	 46VOm05mPrn2my3o5qqCBx5lwwiQe018GhohBQk9NDBhOezjBIar0Lu+cp13a33uCx
	 UcsuKapIJ62NicuWT9ln0vC/FRIvQWmOXvO31a1hnxp8xqABbp6d+cepp5DS0sYRwt
	 ouVLbeA0z/Thd1xqVUsGLdgKGYDhaZQTtL59KYgQNhC/ddDMq3NRqpoHO/yYGSXYfl
	 vnGOKdojBkqUa7c+uE0a7rCuRq/qfT9BNBjNovQZ1NN3moQKyDjPfy2tSfO3/BjnzL
	 gNa7aNi9pu0rQ==
Message-ID: <sashiko-outbox-266565@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] thermal: mediatek: lvts: Add MT6983 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-aries-thermal-v1-5-0629a8ab2e4b@yahoo.com>
References: <20261213-aries-thermal-v1-0-0629a8ab2e4b@yahoo.com>
 <20261213-aries-thermal-v1-5-0629a8ab2e4b@yahoo.com>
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
Date: Sun, 13 Dec 2026 09:32:19 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] thermal: mediatek: lvts: per-sensor temp_factor breaks shared
  trip thresholds
- [Medium] thermal: mediatek: lvts: int overflow in
  lvts_raw_to_temp_mt6983() on low raw
- [Low] thermal: mediatek: lvts: unvalidated count_r/count_rc in MT6983
  calibration
- [Low] thermal: mediatek: lvts: 16-bit clamp for 15-bit LVTS threshold
  registers
--

commit fa87deda610784936c1845b9045a5ce489854b42
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

thermal: mediatek: lvts: Add MT6983 support

This commit adds LVTS thermal sensor data, efuse calibration, and
reciprocal temperature conversion callbacks for the MediaTek MT6983 SoC.

> diff --git a/drivers/thermal/mediatek/lvts_thermal.c b/drivers/thermal/me=
diatek/lvts_thermal.c
> index c3e41a7f58f6e..da72647a045ed 100644
> --- a/drivers/thermal/mediatek/lvts_thermal.c
> +++ b/drivers/thermal/mediatek/lvts_thermal.c

[ ... ]

> @@ -353,6 +367,36 @@ static u32 lvts_temp_to_raw_mt8196(int temperature, =
int temp_factor)
>  	return div_s64((s64)temp_factor << 14, raw_temp);
>  }
> =20
> +static int lvts_raw_to_temp_mt6983(u32 raw_temp, int temp_factor)
> +{
> +	raw_temp &=3D 0xFFFF;
> +	if (!raw_temp)
> +		raw_temp =3D 1;
> +
> +	return div_s64((s64)temp_factor << 14, raw_temp) +
> +	       golden_temp_offset - temp_factor;
> +}

[Severity: Medium]
Can this return value overflow int when raw_temp is 0 or 1?

With the default temp_factor (200153) and golden_temp_offset (25000),
raw_temp =3D=3D 1 yields 3279131599, which wraps to -1015835697 mC.  Because
smaller raw values mean hotter temperatures, a saturated reading would
bypass throttling and shutdown instead of clamping to INT_MAX.

> +
> +static u32 lvts_temp_to_raw_mt6983(int temperature, int temp_factor)
> +{
> +	s64 div =3D (s64)temperature - golden_temp_offset + temp_factor;
> +
> +	if (div <=3D 0)
> +		return 0xFFFF;
> +
> +	return min_t(s64, div64_s64((s64)temp_factor << 14, div), 0xFFFF);
> +}

[Severity: Low]
Should this clamp to 0x7FFF instead of 0xFFFF?

lvts_set_trips() writes this value directly to LVTS_OFFSETL and
LVTS_OFFSETH, which are documented as 15-bit (bits 14-0) fields.  For
cold trip points (<=3D -75077 mC with default constants), values in
0x8000..0xFFFF set bit 15 and wrap to hot thresholds if truncated.

> +
> +static u32 lvts_sensor_calibrate_mt6983(struct lvts_sensor *lvts_sensor,
> +					u32 count_r, u32 count_rc)
> +{
> +	lvts_sensor->temp_factor =3D LVTS_COEFF_A_OFS_MT6983 +
> +		div_u64((u64)LVTS_COEFF_A_CONST_MT6983 * count_r,
> +			LVTS_COUNT_R_GOLDEN_MT6983);
> +
> +	return ((u64)count_rc * count_r) >> 14;
> +}

[Severity: High]
Does assigning a per-sensor temp_factor break shared controller trip
thresholds in lvts_set_trips() and lvts_update_irq_mask()?

MT6983 is the first platform with distinct per-sensor temp_factor values
on a shared controller.  lvts_set_trips() computes LVTS_OFFSETL and
LVTS_OFFSETH from owner->temp_factor alone, yet lvts_update_irq_mask()
arms interrupts for every sensor matching the millicelsius thresholds.

A non-owner sensor with a smaller temp_factor reaches LVTS_OFFSETH below
its own millicelsius trip and fires an interrupt.
thermal_zone_set_trips() returns early because prev_low_trip and
prev_high_trip are unchanged, leaving the interrupt armed in a storm.

Conversely, a non-owner with a larger temp_factor misses or delays its
trip interrupt.  Also, lvts_set_trips() skips reprogramming the
registers when ownership shifts between sensors with the same
millicelsius window, leaving the old owner's raw thresholds active.

[Severity: Low]
Can unprogrammed or partial efuse data produce a non-positive
temp_factor or zero calibration here?

lvts_calibration_init() invokes this whenever gt !=3D 0 without checking
count_r or count_rc.  With count_r <=3D 3468, temp_factor becomes <=3D 0,
causing undefined signed left-shift behavior and negative-to-u32
wraparound in lvts_temp_to_raw_mt6983().

If either count_r or count_rc is 0, this also returns 0 instead of
falling back to LVTS_DEF_CALIBRATION_MT6983 and LVTS_COEFF_A_MT6983.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-ther=
mal-v1-0-0629a8ab2e4b@yahoo.com?part=3D5
