Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105660;
	b=IhyOYCSoFim8Cge5XeWcRtxskSi7hBXMzDdnh3icpwpZDtf/eBlvF0Mjute0getxMBfa
	 7Tbhq49DFahPSp0PbpcQWo/cHNyydtbHfx6zaNC59xvqJ4sRDejErDwyM9KqCWhOanxIe
	 1eoK1RuDf0ami6I+2lHxkgXOKMgBR97juLmVihyXDaux7TnY26Nqhj8HokahNsnoWRTuB
	 KHP10KuSzeSRdkGWmYt2LhFKM/8/rrTJjpJuFEO3EZIze9eFdYTDqrSL87pHiezVCk3mK
	 3sZR2qOmODSwfivEO2vKskVXJMhIF3D+qPvRi5qz5irrRrCQuYE19MI+0whdDBI4UkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105660;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=W2GSfIJuZJ1KgxmRcRogs9kKFE9YgIDb6YP9HqgGkC0=;
	b=isPTUI57E4b6iuVxuD5Dn6vB/7hzCbN26S975AxmADklvI134yrQl8cnzQTy7FxthkoB
	 Gp6nwLaaxVUFDqonEPZat9mohwYDjx0SRaFt8rtW/WsrURllBBi5lEW7fRNI/HG+kR7Sy
	 8NSYx9WsWdbA2t1CNb4ItxRzIjF2fqaAnfAK4kVEDIrwANR9W4EbYD+fhzTzdRpek7gL3
	 OAPStqYJHHvHIMH6Tg/wrxc7TlASL2E0jHRhKfNfGtBpH8cL5QyrvX0SUgx/R3fJ/mJ3o
	 Z4chVRavzgnLJKq6FDhBFNbufJeDdSiFKV0e8L49DXvq7QGfir0dpfwUXkqHUiZzWmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=npR4cmk5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A6B606A325
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 06:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=npR4cmk5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFFB31F00897;
	Tue,  1 Dec 2026 06:14:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796105660;
	bh=W2GSfIJuZJ1KgxmRcRogs9kKFE9YgIDb6YP9HqgGkC0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=npR4cmk5GzHOc9l3Jr7p1dKmPk1L2jgPddKiEPkrpPfVDrjCplyOtB6d6Nkm0xzB4
	 tV0UetdO805BlDF58OBIfLrylRqQ9r79p194W48OVfEaxPb1k8CIjKfnr72iSj2Ml7
	 tv86vpBSUnmBZr0ydWa8+8OPTPWkCExvqhqgIpUQYeH67heSGw8YNJ2sLwaCauvpWM
	 keYZGbEggqVBIk+DkHJFoVcTlo7dWlBDyBiy6Db3GVLK9XLrv7Xx0nehfDkCDDPAfA
	 KSsJfILyClylyjPpRmrbnpzIoJSnuRZmpblfAyHCW7xSRrg/n1lfyBKX5t38Q8jN6A
	 i1uAP6i8BuDdg==
Message-ID: <sashiko-outbox-242684@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] power: supply: qcom_battmgr: Gate power supplies
 on battmgr-interfaces
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rakesh Kota" <rakesh.kota@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261201-add_dc_in_support-v2-2-ce0714828365@oss.qualcomm.com>
References: <20261201-add_dc_in_support-v2-0-ce0714828365@oss.qualcomm.com>
 <20261201-add_dc_in_support-v2-2-ce0714828365@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 06:14:16 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] power: supply: qcom_battmgr: missing ONLINE and bad query in
  dcin psy
- [Medium] power: supply: qcom_battmgr: lost charger notifications
  without bat_psy
- [Medium] power: supply: qcom_battmgr: mutually exclusive AC and
  battery in probe()
- [Low] power: supply: qcom_battmgr: unused interfaces field and dcin
  naming
- [Low] power: supply: qcom_battmgr: duplicated logic in dcin
  get_property callback
--

commit 08aff47b29f793989ed11b9dccb582a04131177e
Author: Rakesh Kota <rakesh.kota@oss.qualcomm.com>

power: supply: qcom_battmgr: Gate power supplies on battmgr-interfaces

This commit parses the "qcom,battmgr-interfaces" property to selectively
register only the specified power supply interfaces and adds a DC-in
power supply descriptor for batteryless SM8350/SM8550 boards.

> diff --git a/drivers/power/supply/qcom_battmgr.c b/drivers/power/supply/q=
com_battmgr.c
> index 69473ea753f66..5ae49abfbe0fc 100644
> --- a/drivers/power/supply/qcom_battmgr.c
> +++ b/drivers/power/supply/qcom_battmgr.c
[ ... ]
> @@ -335,6 +343,7 @@ struct qcom_battmgr {
>  	struct qcom_battmgr_wireless wireless;
> =20
>  	struct work_struct enable_work;
> +	unsigned long interfaces;
> =20
>  	/*
>  	 * @lock is used to prevent concurrent power supply requests to the
> @@ -1015,6 +1024,47 @@ static const struct power_supply_desc sm8550_bat_p=
sy_desc =3D {
>  	.property_is_writeable =3D qcom_battmgr_bat_is_writeable,
>  };
> =20
> +static int qcom_battmgr_dcin_get_property(struct power_supply *psy,
> +					  enum power_supply_property psp,
> +					  union power_supply_propval *val)
> +{
> +	struct qcom_battmgr *battmgr =3D power_supply_get_drvdata(psy);
> +	int ret;
> +
> +	if (!battmgr->service_up)
> +		return -EAGAIN;
> +
> +	ret =3D qcom_battmgr_bat_sm8350_update(battmgr, psp);
> +	if (ret < 0)
> +		return ret;
> +
> +	switch (psp) {
> +	case POWER_SUPPLY_PROP_STATUS:
> +		val->intval =3D battmgr->status.status;
> +		break;
> +	case POWER_SUPPLY_PROP_PRESENT:
> +		val->intval =3D battmgr->info.present;
> +		break;
> +	default:
> +		return -EINVAL;
> +	}
> +
> +	return 0;
> +}

[Severity: Low]
This isn't a bug, but qcom_battmgr_dcin_get_property() duplicates the
service_up check, qcom_battmgr_bat_sm8350_update() call, and
POWER_SUPPLY_PROP_STATUS / POWER_SUPPLY_PROP_PRESENT handling already
implemented in qcom_battmgr_bat_get_property().

> +static const enum power_supply_property dcin_props[] =3D {
> +	POWER_SUPPLY_PROP_STATUS,
> +	POWER_SUPPLY_PROP_PRESENT,
> +};
> +
> +static const struct power_supply_desc dcin_psy_desc =3D {
> +	.name =3D "qcom-battmgr-dcin",
> +	.type =3D POWER_SUPPLY_TYPE_MAINS,
> +	.properties =3D dcin_props,
> +	.num_properties =3D ARRAY_SIZE(dcin_props),
> +	.get_property =3D qcom_battmgr_dcin_get_property,
> +};

[Severity: High]
Should dcin_psy_desc expose POWER_SUPPLY_PROP_ONLINE instead of battery
properties, and validate psp before calling
qcom_battmgr_bat_sm8350_update()?

For non-battery supplies (such as POWER_SUPPLY_TYPE_MAINS),
__power_supply_is_system_supplied() and __power_supply_am_i_supplied()
directly query POWER_SUPPLY_PROP_SCOPE and POWER_SUPPLY_PROP_ONLINE via
psy->desc->get_property(). Because qcom_battmgr_dcin_get_property() calls
qcom_battmgr_bat_sm8350_update() before checking whether psp is
supported, and unmapped slots in sm8350_bat_prop_map[] and
taoyao_bat_prop_map[] zero-initialize to 0 (BATT_STATUS), each query for
ONLINE or SCOPE issues a synchronous BATTMGR_BAT_PROPERTY_GET firmware
request for BATT_STATUS before switch (psp) returns -EINVAL. As a
result, power_supply_is_system_supplied() returns 0 on AC-powered
batteryless boards, and userspace cannot read the mains online state.

[Severity: Low]
As reported by Bjorn Andersson on v1 [1], dcin_props and dcin_psy_desc
omit the firmware-variant prefix convention (sm8350_) used by the rest of
the driver, and dcin_psy_desc uses "qcom-battmgr-dcin" rather than
"qcom-battmgr-ac" (used by sc8280xp_ac_psy_desc for the "ac" interface).
In addition, struct qcom_battmgr.interfaces is only used within
qcom_battmgr_probe() and could be a local variable.

>  static int qcom_battmgr_ac_get_property(struct power_supply *psy,
>  					enum power_supply_property psp,
>  					union power_supply_propval *val)
> @@ -1327,13 +1377,16 @@ static void qcom_battmgr_notification(struct qcom=
_battmgr *battmgr,
>  	case NOTIF_BAT_STATUS:
>  	case NOTIF_BAT_PROPERTY:
>  	case NOTIF_BAT_CHARGING_STATE:
> -		power_supply_changed(battmgr->bat_psy);
> +		if (battmgr->bat_psy)
> +			power_supply_changed(battmgr->bat_psy);
>  		break;

[Severity: Medium]
Does skipping power_supply_changed() when battmgr->bat_psy is NULL drop
all charger plug/unplug notifications on SC8280XP and X1E80100?

On SC8280XP and X1E80100, the online state of ac_psy, usb_psy, and
wls_psy is updated from the BATTMGR_BAT_STATUS response in
qcom_battmgr_sc8280xp_callback(), and the firmware only sends battery
notifications (NOTIF_BAT_STATUS, NOTIF_BAT_INFO,
NOTIF_BAT_CHARGING_STATE) when the charging source changes. If "battery"
is omitted from "qcom,battmgr-interfaces" on those variants,
battmgr->bat_psy is NULL and these notifications are ignored without
notifying the registered charger supplies.

[ ... ]

> @@ -1832,50 +1916,75 @@ static int qcom_battmgr_probe(struct auxiliary_de=
vice *adev,
[ ... ]
>  	} else {
> -		if (battmgr->variant =3D=3D QCOM_BATTMGR_SM8550)
> -			psy_desc =3D &sm8550_bat_psy_desc;
> -		else
> -			psy_desc =3D &sm8350_bat_psy_desc;
> -
> -		battmgr->bat_psy =3D devm_power_supply_register(dev, psy_desc, &psy_cf=
g);
> -		if (IS_ERR(battmgr->bat_psy))
> -			return dev_err_probe(dev, PTR_ERR(battmgr->bat_psy),
> -					     "failed to register battery power supply\n");
> -
> -		battmgr->usb_psy =3D devm_power_supply_register(dev, &sm8350_usb_psy_d=
esc, &psy_cfg_supply);
> -		if (IS_ERR(battmgr->usb_psy))
> -			return dev_err_probe(dev, PTR_ERR(battmgr->usb_psy),
> -					     "failed to register USB power supply\n");
> -
> -		battmgr->wls_psy =3D devm_power_supply_register(dev, &sm8350_wls_psy_d=
esc, &psy_cfg_supply);
> -		if (IS_ERR(battmgr->wls_psy))
> -			return dev_err_probe(dev, PTR_ERR(battmgr->wls_psy),
> -					     "failed to register wireless charing power supply\n");
> +		if (battmgr->interfaces & QCOM_BATTMGR_IFACE_BATTERY) {
> +			if (battmgr->variant =3D=3D QCOM_BATTMGR_SM8550)
> +				psy_desc =3D &sm8550_bat_psy_desc;
> +			else
> +				psy_desc =3D &sm8350_bat_psy_desc;
> +
> +			battmgr->bat_psy =3D devm_power_supply_register(dev, psy_desc, &psy_c=
fg);
> +			if (IS_ERR(battmgr->bat_psy))
> +				return dev_err_probe(dev, PTR_ERR(battmgr->bat_psy),
> +						     "failed to register battery power supply\n");
> +		} else if (battmgr->interfaces & QCOM_BATTMGR_IFACE_AC) {
> +			battmgr->bat_psy =3D devm_power_supply_register(dev, &dcin_psy_desc,
> +								      &psy_cfg);
> +			if (IS_ERR(battmgr->bat_psy))
> +				return dev_err_probe(dev, PTR_ERR(battmgr->bat_psy),
> +						     "failed to register AC power supply\n");
> +		}

[Severity: Medium]
As reported by Bjorn Andersson on v1 [1], why is dcin_psy_desc still
registered into battmgr->bat_psy inside an else-if branch?

Checking QCOM_BATTMGR_IFACE_AC in the else-if branch makes "ac" and
"battery" mutually exclusive on SM8350/SM8550, silently ignoring "ac" if
a board specifies both. It also mismatches the commit message, which
states that the SM8350/SM8550 branch registers the MAINS-typed
descriptor as the AC power supply instead of the battery slot, that all
four interfaces are registered when the property is absent (SM8350/SM8550
only registers three), and references a "qcom,batteryless" property that
was never in mainline.

[1] https://lore.kernel.org/r/allv5PQRd8kr2JG1@baldur

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-add_dc_in_=
support-v2-0-ce0714828365@oss.qualcomm.com?part=3D2
