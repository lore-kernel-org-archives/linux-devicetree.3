Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840697;
	b=J/qFbhUZZQoxdVousFc1pp7cTi5srKwp/seEX34kFLIY6xkX89/kHY/tJWts8n7AjL6M
	 TmMjvuEapxMk6DBsLxZ9bv1z/nQnOBj6O1gP20NiU7Y0EuE9y+uSlM6JiBSTnmUmy+FBs
	 M3HB6LDFOrFYcBvaWToYZj5pxAI5ppzzYtFgUbmD9NDXKuq5+8MoZfFEIBjP8fwzsppIL
	 7WKAWENJFaSgiDnBvjYmZFDlTANii5NDypIy0OKbUEDOGCHBNsATCbVHK6oF1+rVwKfci
	 YG2EOdpDzCuMU/eg4/gNYxTXG7tSkUXA+TIQ/Yqo5FdO3u4weB5vyRS5R4hKba0L00A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840697;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SX+dJrtRRzRO4RxdoTBnBc30zCy0HOyW4R5zdxI5A6c=;
	b=Yj1Rlk0Ib4iEHDu92b/I7xDmx2GKoNBt5oitAoawa+Cnck3EnXnNTYnSxcQtYr6q2zkh
	 s+wYkh9JExU51zmj7Stw9Nt6mJc/FMLsFiGG1bODk8hpH0tBBv11h99qjEZkvLgDuNVSX
	 Fzhq/awz4syaXyZJ7QujfxZrRC8/uxs7igDz7qjLIxPBaqPOPsmAkuQbvI5E5atLmmLeE
	 2U86qNLTXle+nzBNTCSUIbcz2nSt8iaAlJJVYNLIjz1ls5xr/accf4KOmMauJAqn9RO3S
	 TeoPyTCSpx8MRDIyDyZahrsSeyE3lrSt5ISjHiwtbKArNUXdHGhgNxEHC0/jKZUlyxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksALbx+r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45EFB606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:11:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksALbx+r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2D501F000DA;
	Mon, 21 Dec 2026 08:11:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840696;
	bh=SX+dJrtRRzRO4RxdoTBnBc30zCy0HOyW4R5zdxI5A6c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ksALbx+rEQZMJi1k583N5s4W0JlP8gt41qSvDgWwk0IoR2iGc6b7YQIs/zsh9QHLB
	 OVqMDEPeycwBKK6yalmuXs6+QMQFMCE8i+sZsrsU2GXTlQqCXHMzNBCDuvmBv/kygx
	 N4kWr7f+bjoC0tW5SA6+0SvMumkkz4veXMLo4B+Aaa48c2gSjRi0BEfsBLWBZ+cnfR
	 P8Tqoe3mHNp4MnD5ZpIqkhmUFtNXHTxw6LoIt4ZMHxUkBZfCdUdqdzXnYZfQ78fbCx
	 3jhfqNIowkzLmoOAoghFB/flJKJLaoLdvbxgRmp2SiGpiZxTrv2sqEG2xoeOeH6yOe
	 LlGUrCG7rRD9Q==
Message-ID: <sashiko-outbox-281187@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] power: supply: max17042_battery: Report the Age
 register as state_of_health
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erik Peterson" <emcp@enser.io>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221-b4-max17042-v1-3-90ae61a26cc5@enser.io>
References: <20261221-b4-max17042-v1-0-90ae61a26cc5@enser.io>
 <20261221-b4-max17042-v1-3-90ae61a26cc5@enser.io>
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
Date: Mon, 21 Dec 2026 08:11:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] power: supply: max17042: clamp Age percentage to 100 for
  state_of_health
- [Medium] power: supply: max17042: hide state_of_health without current
  sensing
--

commit d91032aa8819ac4d40afc9a244af17ed822d3d4d
Author: Erik Peterson <emcp@enser.io>

power: supply: max17042_battery: Report the Age register as state_of_health

This commit exposes the MAX17042 Age register as the
POWER_SUPPLY_PROP_STATE_OF_HEALTH property in whole percent.

> diff --git a/drivers/power/supply/max17042_battery.c b/drivers/power/supp=
ly/max17042_battery.c
> index 3acf09b3e2985..fd67fcd2b6e2a 100644
> --- a/drivers/power/supply/max17042_battery.c
> +++ b/drivers/power/supply/max17042_battery.c
> @@ -111,6 +111,7 @@ static enum power_supply_property max17042_battery_pr=
ops[] =3D {
>  	POWER_SUPPLY_PROP_CAPACITY,
>  	POWER_SUPPLY_PROP_CHARGE_FULL_DESIGN,
>  	POWER_SUPPLY_PROP_CHARGE_FULL,
> +	POWER_SUPPLY_PROP_STATE_OF_HEALTH,

[Severity: Medium]
Should POWER_SUPPLY_PROP_STATE_OF_HEALTH be exposed on gauges without
current sensing?

Listing it here keeps it in max17042_no_current_sense_psy_desc, which only
trims the last two properties.  When chip->enable_current_sense is false,
max17042_probe() puts the gauge in voltage-only mode where FullCapNom
learning cannot run, and MAX17055 skips programming DesignCap.

Userspace would then read a static default value that never reflects cell
degradation.  Moving it to the end of max17042_battery_props[], excluding
it from max17042_no_current_sense_psy_desc, and returning -EINVAL in
max17042_get_property() when !chip->enable_current_sense would avoid this.

[ ... ]

> @@ -392,6 +393,14 @@ static int max17042_get_property(struct power_supply=
 *psy,
>  		do_div(data64, chip->r_sns);
>  		val->intval =3D data64;
>  		break;
> +	case POWER_SUPPLY_PROP_STATE_OF_HEALTH:
> +		/* Age is a percentage, 1/256 % per LSB. */
> +		ret =3D regmap_read(map, MAX17042_Age, &data);
> +		if (ret < 0)
> +			return ret;
> +
> +		val->intval =3D data >> 8;
> +		break;

[Severity: Medium]
Can data >> 8 return values above 100?

MAX17042_Age spans 0 to 255.996% and is not capped in hardware.  When a
fresh cell's learned FullCapNom exceeds DesignCap, state_of_health will
report values above 100, violating the 0 - 100 percent ABI documented in
Documentation/ABI/testing/sysfs-class-power.

Clamping with min(data >> 8, 100U) would keep state_of_health within the
documented range.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-max1704=
2-v1-0-90ae61a26cc5@enser.io?part=3D3
