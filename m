Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797152043;
	b=w7vgh4o4KMhCT6QnrMG7fGYT2/Zf8VBOEL0iyfKuw+qUEkPcdYY3PKRfz5uDeGa1mJj0
	 Vz7B/2//mWUIdefiD0e/OCq3OLzzHyBuyFESt+BErtVXIL/SwJ0cOgQtlgGHU4uG8uiEP
	 GMNUh1w+ANQUEogOZdYzLwHoIwhramxOk9cwRngNTx7KNlL1RkoKzp4P6TG+E7GQTNtdZ
	 9AaYZjA0rRqwGQQF8D6zoRzhoH4p4vPizxAUUGt44zg3qaXr9TykTMWG+qwXrnAqhdgoN
	 tx2LvEWICic1zSa8xyb/NDefP7f7n+nlIOq5bH+3zn8lyM/2MugcHFqtMYgkfwkEDuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797152043;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aYfzenJjhqJt83xbjDFzzTKMKV35Nt5B93Nz3Wod+qs=;
	b=bCkRN1txm5g/4aI7IYDKxCaaxgef6tnl+GoX73p2AXHwlVh0+CeXwp+ty6xv/kFp6emz
	 WSPXlP78xDK/R9wBWm1gywrJ/uTuIkhvpctVxRq5T8gsqmm6GXg3IBkH1YTw1UIAbyjlX
	 ahfQKxe0qBy5Cyc7lNVz7KPsc2LRPEpzXPmLX0FW2H4SRgZUkyaWI3IUiUSzosNp/Ma4u
	 BAiInocX4HTL4+MwSQobDmeMbsyu81xxJlwHYuvGPY00A2XfPcw3GWPAgPXIrQ/P6MPYQ
	 WvBIK7oMDD1iSysuXYVh6qXjEfiIep15yvrSKzSRkhruTKpASqcb5npjy0Qq58D+xeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QlsCHetD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ED24606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 08:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QlsCHetD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEE4A1F00936;
	Sun, 13 Dec 2026 08:54:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797152043;
	bh=aYfzenJjhqJt83xbjDFzzTKMKV35Nt5B93Nz3Wod+qs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QlsCHetDFeX194Ju3prN0MKMc4+PKfLnsDnZ46bg0Dw6BkU6P3+rc/ZHgwJo1KNQ2
	 7IesjFOYoTA3uiBPJWJsdFEIXbt6xE90TwzxFOsRdjZQv5JR4eDo2AwF4pcBQa1OMZ
	 /8oNIBLFqDWmKo1Xv60G97NHHRoE5pZ5ushTSBy61xgi6X+yn82xxgPf7lYK75Fd1U
	 /CqYY/8+mV4XieffVvM6PTaLsTRkelSLN9xZDvt0sEQ6/3bvzwpr1JYuMiWbhY1xB4
	 Lr3BSvK74x+dh064wadoqFngrTg+ZL9SuoqLu0xTFDGcXW0ezaXo874SaEAJgbt06A
	 ZYnt9WUI7X2hA==
Message-ID: <sashiko-outbox-266495@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] thermal: mediatek: lvts: Make the temperature
 factor per sensor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-aries-thermal-v1-3-0629a8ab2e4b@yahoo.com>
References: <20261213-aries-thermal-v1-0-0629a8ab2e4b@yahoo.com>
 <20261213-aries-thermal-v1-3-0629a8ab2e4b@yahoo.com>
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
Date: Sun, 13 Dec 2026 08:54:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] thermal: lvts: stale threshold registers on owner switch in
  lvts_set_trips()
- [High] thermal: lvts: wrong IRQ unmask in lvts_update_irq_mask() on
  factor mismatch
--

commit 0b3c8ea5b7b335a94de64821fd566ec358c0b8a6
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

thermal: mediatek: lvts: Make the temperature factor per sensor

This commit stores the temperature conversion factor per sensor in struct
lvts_sensor, initialized from the SoC default, and uses the owning sensor's
factor when converting shared controller thresholds in lvts_set_trips().

> diff --git a/drivers/thermal/mediatek/lvts_thermal.c b/drivers/thermal/me=
diatek/lvts_thermal.c
> index 82707be975704..00ad9dc6159f4 100644
> --- a/drivers/thermal/mediatek/lvts_thermal.c
> +++ b/drivers/thermal/mediatek/lvts_thermal.c

[ ... ]

> @@ -504,14 +516,19 @@ static int lvts_set_trips(struct thermal_zone_devic=
e *tz, int low, int high)
>  	lvts_sensor->low_thresh =3D low;
>  	lvts_sensor->high_thresh =3D high;
> =20
> -	lvts_recompute_thresh(lvts_ctrl, &new_low, &new_high);
> +	/*
> +	 * The thresholds are shared by all sensors of the controller, but the
> +	 * raw value depends on the calibration of the sensor that owns them.
> +	 */
> +	owner =3D lvts_sensor;
> +	lvts_recompute_thresh(lvts_ctrl, &new_low, &new_high, &owner);
>  	should_update_thresh =3D new_low !=3D lvts_ctrl->low_thresh ||
>  			       new_high !=3D lvts_ctrl->high_thresh;

[Severity: High]
Can LVTS_OFFSETL and LVTS_OFFSETH be left with stale raw values when
ownership moves between sensors that share the same millidegree trips but
have different temp_factor values?

If two sensors on a controller share the same (low, high) window and the
current owner clears or lowers its trips, lvts_recompute_thresh() switches
owner to the sibling with unchanged new_low and new_high.  Because
should_update_thresh only compares millidegree values, the writes are skipp=
ed.

Hardware then compares the new owner against raw counts for the previous
owner's temp_factor, so trips are missed or fire continuously if the stale
threshold lies inside the active window.  Tracking the programmed
temp_factor or raw values in struct lvts_ctrl would avoid this.

>  	if (should_update_thresh) {
>  		u32 raw_low =3D lvts_temp_to_raw(new_low !=3D -INT_MAX ? new_low :
>  					       LVTS_MINIMUM_THRESHOLD,
> -					       lvts_data);
> +					       owner, lvts_data);

[ ... ]

>  		writel(raw_low, LVTS_OFFSETL(base));
> =20
>  		if (new_high !=3D INT_MAX) {
> -			u32 raw_high =3D lvts_temp_to_raw(new_high, lvts_data);
> +			u32 raw_high =3D lvts_temp_to_raw(new_high, owner, lvts_data);

[Severity: High]
Should lvts_update_irq_mask() also verify that a sibling sensor's
temp_factor matches the owner before unmasking its offset interrupts in
LVTS_MONINT?

LVTS_OFFSETL and LVTS_OFFSETH are encoded with owner->temp_factor, but
lvts_update_irq_mask() enables interrupts for every valid sensor whose
millidegree low_thresh or high_thresh matches lvts_ctrl.  Sibling sensors
with a different temp_factor are then compared against the wrong raw count.

If the owner's raw threshold falls inside a sibling's active window,
LVTS_MONCTL1's repeat-interrupt mode triggers an IRQ storm because
thermal_zone_device_update() sees no crossed trip under the sibling's
factor and leaves the registers unchanged; otherwise trips are missed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-ther=
mal-v1-0-0629a8ab2e4b@yahoo.com?part=3D3
