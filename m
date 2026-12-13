Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153538;
	b=IVDUcjYyf4RCQ35zZMncf8ULUFCsFXUXQRQHaw1rADoKs/PmhRf/xx+qmSo1i/kfPXQS
	 JhqTZB8YQAVn6zvUQdAXgB/k6ig4Jno40fVXWNVKQNYP9GbGl5DvfsEUpIQqyeCb5lF9s
	 Hq1AQJJoJO7F67tUWqZgW+TRquwZdasMNmMAa113Jzqeuipg5eUtyGwrxYtTVdG9rZYN0
	 Ncc2mIZkcWy7KQ1u+YvurLxnTbMtW3rN2HIW2yG4RR2n2o18aerF3WU/T/O7BnJPJfz2l
	 ZzjmJFAYNwZzAg+xfi0FnCresEIyJW6GVWe27Kx8+KHRh5WjzyolWmieQS8GR6aYCFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153538;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sIFCpWCpv0ymQpkPkLzhzRk93f1w3JfeDM7Upp77McY=;
	b=UBmjhjf7zG3KviWnqk5ftpAlDUtSRViTE2kjqhIlMBXf/jMNWHLckY0b1LVZMIAPtBk7
	 LNPgONi//VObAPeiD0hsHzIHWS21vG/bGGz0oCkCPmnmu8g+AMNT6yPHYglAe/qs+QIWQ
	 AOoN088blYq6MR30mx5BW4C/MRdyaAcI+vMY4FwlDcQL0N9L4hT5pBMC/XiTDCrt3j6zc
	 65ldEz//YBT1/BZhH4PStCdP0E3aVfWj53ISeWsydNln6hQKX1oIUJvjmRpfikvIkn3kL
	 qfBtvbGCvrqDiZtORIWQCgBDmp6oZ1ORwEnQv3Zz0ORaNQ+umK9TBhtrZImplwk3nJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9micLlO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A46C5606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 09:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9micLlO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 431FC1F00936;
	Sun, 13 Dec 2026 09:18:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797153538;
	bh=sIFCpWCpv0ymQpkPkLzhzRk93f1w3JfeDM7Upp77McY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j9micLlONgH9LImOqOY0gkw2IewuumDKXtFWCnZhgKaf3V5tU5j6vofidejQqFYQM
	 dBF0bW6BXarxADpZyIUmTkbd9mZrx1pTUgV3fWfkr98vuAzW7AfJwWjX+eWwfNYjnY
	 zsxjWqcy393fdkZ2+2pfgTIhw4+IMnkWnY/nxmHWQYFT1pWdIt1J6D+A3et1C9mCWI
	 DH8EKRAHXwUjUNkDY827zXQBrs7wg34UwVXcfT3Da05R3f27wjG9g/57fwdcgOUy4T
	 RPGqrMyNKbu0LXM8DDCUTJpqKGA8CFv8hX3iW+ETJCIAphwEID7LLWh6Mt+fmvxpSh
	 fnl/1sEQDJkew==
Message-ID: <sashiko-outbox-266532@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] thermal: mediatek: lvts: Support per controller RC
 calibration data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-aries-thermal-v1-4-0629a8ab2e4b@yahoo.com>
References: <20261213-aries-thermal-v1-0-0629a8ab2e4b@yahoo.com>
 <20261213-aries-thermal-v1-4-0629a8ab2e4b@yahoo.com>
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
Date: Sun, 13 Dec 2026 09:18:57 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] thermal: lvts: NULL deref of lvts_data->ops in
  lvts_calibration_init()
- [Medium] thermal: lvts: stale thresholds in lvts_set_trips() on owner
  change
- [Low] thermal: lvts: unnecessary dummy struct copy in
  lvts_calibration_init()
--

commit 17ea8f01a26215519dab53478cfcee70557ce3b9
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

thermal: mediatek: lvts: Support per controller RC calibration data

This commit adds per-controller RC efuse calibration offsets and an
optional lvts_sensor_calibrate() platform op to compute per-sensor
calibration data and temperature factors during lvts_calibration_init().

> diff --git a/drivers/thermal/mediatek/lvts_thermal.c b/drivers/thermal/me=
diatek/lvts_thermal.c
> index 00ad9dc6159f4..c3e41a7f58f6e 100644
> --- a/drivers/thermal/mediatek/lvts_thermal.c
> +++ b/drivers/thermal/mediatek/lvts_thermal.c

[ ... ]

> @@ -915,12 +921,28 @@ static int lvts_calibration_init(struct device *dev=
, struct lvts_ctrl *lvts_ctrl
>  					size_t calib_len)
>  {
>  	const struct lvts_data *lvts_data =3D lvts_ctrl->lvts_data;
> +	u32 rc_calib =3D 0;
>  	int i, ret;
>  	u32 gt;
> =20
>  	/* A zero value for gt means that device has invalid efuse data */
>  	gt =3D (((u32 *)efuse_calibration)[0] >> lvts_data->gt_calib_bit_offset=
) & 0xff;
> =20
> +	/* Some controllers also have a resistor-capacitor count in the efuse */
> +	if (lvts_data->num_rc_cal_offsets) {
> +		struct lvts_sensor_data rc =3D { 0 };
> +
> +		memcpy(rc.cal_offsets, lvts_ctrl_data->rc_cal_offsets,
> +		       sizeof(rc.cal_offsets));
> +
> +		ret =3D lvts_decode_sensor_calibration(&rc, efuse_calibration,
> +						     calib_len,
> +						     lvts_data->num_rc_cal_offsets,
> +						     &rc_calib);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Low]
Could lvts_decode_sensor_calibration() take const u8 *cal_offsets directly
instead of a struct lvts_sensor_data pointer?

It is a file-local helper that only reads sensor->cal_offsets[] and is only
called from lvts_calibration_init(), so changing its parameter avoids the
dummy stack struct and memcpy().

[ ... ]

> @@ -933,6 +955,10 @@ static int lvts_calibration_init(struct device *dev,=
 struct lvts_ctrl *lvts_ctrl
>  		if (ret)
>  			return ret;
> =20
> +		if (gt && lvts_data->ops->lvts_sensor_calibrate)
> +			calib =3D lvts_data->ops->lvts_sensor_calibrate(&lvts_ctrl->sensors[i=
],
> +								      calib, rc_calib);
> +
>  		if (gt) {
>  			lvts_ctrl->calibration[i] =3D calib;
>  			if (lvts_ctrl->lvts_data->msr_offset)

[Severity: High]
Can this cause a NULL pointer dereference of lvts_data->ops on MT7987?

mt7987_lvts_ap_data leaves .ops NULL and sets .gt_calib_bit_offset =3D 32.
On ARM64, shifting a u32 by 32 masks the count modulo 32, so gt becomes
efuse_calibration[0].  Whenever byte 0 of efuse is non-zero, probing
mediatek,mt7987-lvts-ap crashes here.

Checking lvts_data->ops before dereferencing lvts_sensor_calibrate avoids
the crash.

[Severity: Medium]
Now that lvts_sensor_calibrate() allows sibling sensors on the same
controller to have distinct temp_factor values, can lvts_set_trips() leave
stale raw thresholds in LVTS_OFFSETL and LVTS_OFFSETH when threshold
ownership changes?

drivers/thermal/mediatek/lvts_thermal.c:lvts_set_trips() {
    ...
	owner =3D lvts_sensor;
	lvts_recompute_thresh(lvts_ctrl, &new_low, &new_high, &owner);
	should_update_thresh =3D new_low !=3D lvts_ctrl->low_thresh ||
			       new_high !=3D lvts_ctrl->high_thresh;
    ...
}

If sensor 0 and sensor 1 share a controller with different temp_factor
values and request the same trip window, LVTS_OFFSETL and LVTS_OFFSETH are
programmed with sensor 0's temp_factor.  If sensor 0 later moves to a
lower window, ownership transfers to sensor 1 with the same bounds.

Because new_low and new_high are unchanged, should_update_thresh is false
and the hardware registers are not updated, leaving sensor 1's offset IRQs
firing at raw thresholds computed with sensor 0's temp_factor.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-ther=
mal-v1-0-0629a8ab2e4b@yahoo.com?part=3D4
