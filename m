Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670822;
	b=Zf2nHTNBRtSxM7yK+GEJuhWns1hipuKGdLG13z5yReL4N7Z4lhcnb4hxWvy2u3gtKhbu
	 p3+22grBm+KblO1e/uVWc4cTgqU/zfsuhNm3o6Kl8PuIotp1fcfTHP8jw907NzcEfpgq9
	 A+V6spLW+MsvVKPzzX4z2hyQGWumo9p9kS3u8VxR+FBinox26cS1Off5g791k7UgzpPnU
	 8sVD45f3TOoFExRZh2H10vQcCg9p76HbiSkNU5nbJprAJdWoupklyWy8MvkxTt971XN8C
	 poUIMFKUD+OUvDk4/l/FBlaRdRX9BW3KL05P6nn1Crf5N5LgottZUUBuis8SRLvE5uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670822;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=SJQsuGMK6EwmdgJsKiCh5i9Kq/ek1ZsXobly9V40XPA=;
	b=ORbFGIZff3yQeeEcbYRpa3jGAC7x80hJTFqRPLLszFxOjfDCDF5hblBzSGwehSSLGSQb
	 4y/KH0lyZOuhTxcOGgiYsnxo6JXOm59eBzGurNLWahuuULJC9NbxM5eCkzpIOZRAZNRRX
	 Wc11oclHGUSKXiN0ArmIgXd0c6kMiP/WV1VXcltp93AX8w27EQnOp0J3lSeaZZJbU+dj2
	 vQinOcwHRN4WsbaaSE5yPCPBflaRFc/innvrX7RqQ+cyq6MoyDzossaPkH8i/43REDORu
	 TBNZEuL7FVqYWKg8X0QYV5W+jsyBKn9a7YpELq1YgOOhZvkvH6F6dUlKmLAS4FYxMLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="K/pihkiP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE6AF606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 19:13:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K/pihkiP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 732991F00936;
	Mon,  7 Dec 2026 19:13:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670822;
	bh=SJQsuGMK6EwmdgJsKiCh5i9Kq/ek1ZsXobly9V40XPA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K/pihkiPLD1F79yBc1eM3Inwy0WqTh0WCiO0m6kUsaQZo7oaLiizU7l1vQLCD7JT6
	 8S/F/1a++eJUx63H7URoumaN7pyBn2DKHavKAce2FkWSYYVtem/C0dt2ArNm7X5Ffr
	 NxC3nsq0qZTR91/cPfbu/oVdwjwsILogOPP0s89w7nPPjefcCgY9Oey0JO3JAy7BSQ
	 dTSQ2VHa+ogsc44OHNqgihapjWww1nNrR5Eanzm4RJOWpsaI+241cI2Aco/a/KeL1J
	 okyjo3sRtZX8SEzosBOCCz1xk0sQHZTk5JFHPoLkBObsk/SDV/kUGVTVrEZvpJ8VSU
	 PEDi4E5LMKY1A==
Message-ID: <sashiko-outbox-254839@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH V6 2/3] power: supply: cw2217: Add support for Cellwise
 cw2217
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Morgan" <macroalpha82@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207175202.3423121-3-macroalpha82@gmail.com>
References: <20261207175202.3423121-1-macroalpha82@gmail.com>
 <20261207175202.3423121-3-macroalpha82@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:13:42 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] power: supply: cw2217: broken status logic and missing
  external_power_changed
- [Medium] power: supply: cw2217: uevent storm from voltage/current
  jitter in poll work
- [Medium] power: supply: cw2217: REGCACHE_MAPLE breaks bulk profile
  read with no hits
- [Medium] power: supply: cw2217: unlocked concurrent access to cached
  telemetry fields
- [Medium] power: supply: cw2217: 10s poll timeout in
  cw2217_update_config() instead of 1s
- [Medium] power: supply: cw2217: regmap_raw_write() fails on
  SMBus-byte-only adapters
- [Low] power: supply: cw2217: signed int user_rsense passed to u32
  property reader
- [Low] power: supply: cw2217: missing trailing newlines in kernel log
  messages
- [Low] power: supply: cw2217: unaddressed v5 copyright or attribution
  request
--

commit bf8e3125e8b013ed726efa4ebb850fbb8424ec70
Author: Chris Morgan <macromorgan@hotmail.com>

power: supply: cw2217: Add support for Cellwise cw2217

This patch adds an I2C battery fuel gauge driver for the Cellwise
CW2215/CW2217/CW2218 family, adapted from the Rockchip BSP driver.

> diff --git a/drivers/power/supply/cw2217_battery.c b/drivers/power/supply=
/cw2217_battery.c
> new file mode 100644
> index 0000000000000..dffa4798bbcfd
> --- /dev/null
> +++ b/drivers/power/supply/cw2217_battery.c
> @@ -0,0 +1,863 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Charger driver for cw2217
> + *
> + * Copyright (c) 2026 Rockchip Electronics Co., Ltd.
> + *
> + * Author: Xu Shengfei <xsf@rock-chips.com>
> + * Author: Chris Morgan <macromorgan@hotmail.com>
> + */

[Severity: Low]
As reported by Shawn Lin on v1 [1], this file header lists only Rockchip's
copyright alongside Author comments without adding a copyright line for the
new changes, and the commit message omits Co-developed-by and Signed-off-by
tags for Xu Shengfei.

[ ... ]

> +struct cw2217_battery {
> +	struct device *dev;
> +	struct regmap *regmap;
> +	struct power_supply *cw_bat;
> +	u8 *bat_profile;
> +	struct workqueue_struct *battery_workqueue;
> +	struct delayed_work battery_delay_work;
> +	int user_rsense;
> +	int chip_id;
> +	int voltage;
> +	int soc;
> +	int temp;
> +	long cw_current;
> +	int cycle;
> +	int soh;

[Severity: Medium]
Can cw2217_bat_work() race with cw2217_battery_get_property() on these six
cached telemetry fields?

cw2217_update_data() writes each field across separate sleeping I2C reads
while cw2217_battery_get_property() reads them without any lock or
READ_ONCE()/WRITE_ONCE() annotation, causing a data race and allowing
POWER_SUPPLY_PROP_STATUS to observe a torn pair of soc and cw_current:

kworker                           CPU1
cw2217_bat_work()
  cw2217_update_data()
    cw2217_get_capacity()
      cw_bat->soc =3D ...
    cw2217_get_temp() (sleeps)
                                  cw2217_battery_get_property(STATUS)
                                    reads new cw_bat->soc
                                    reads stale cw_bat->cw_current <-- torn
    cw2217_get_current()
      cw_bat->cw_current =3D ...

If a mutex is added to protect these fields, it should not be held across
power_supply_is_system_supplied(), which re-enters get_property() on every
registered power supply including cw2217 itself.

[ ... ]

> +	cw_bat->voltage =3D ((be16_to_cpu(reg) * 5) / 16) * 1000;
> +
> +	if (val !=3D cw_bat->voltage)
> +		cw_bat->battery_changed =3D true;

[Severity: Medium]
Will setting battery_changed on every 1 mV voltage change here (and every
1-LSB current change in cw2217_get_current()) cause a uevent storm?

Instantaneous battery voltage and current fluctuate by at least 1 LSB on
almost every poll cycle, causing cw2217_bat_work() to call
power_supply_changed() continuously.  Each call acquires a wakeup source,
runs power_supply_notifier callbacks, walks all registered power supplies,
and broadcasts a KOBJ_CHANGE uevent to userspace.

[ ... ]

> +	ret =3D device_property_read_u32(dev,
> +				       "shunt-resistor-micro-ohms",
> +				       &cw_bat->user_rsense);
> +	if (ret) {
> +		cw_bat->user_rsense =3D CW2217_USER_RSENSE;
> +		dev_warn(cw_bat->dev,
> +			 "Using default resistor value, reported mA may be wrong\n");
> +	}
> +
> +	/* Clamp, but also warn we're clamping due to out of range. */
> +	if ((cw_bat->user_rsense < 1000) || (cw_bat->user_rsense > 50000)) {
> +		cw_bat->user_rsense =3D clamp(cw_bat->user_rsense, 1000, 50000);
> +		dev_warn(cw_bat->dev, "Shunt resistor value out of range, setting to %=
d",
> +			 cw_bat->user_rsense);
> +	}

[Severity: Low]
Should user_rsense be declared as u32 instead of int?

Passing &cw_bat->user_rsense to device_property_read_u32() has a pointer
signedness mismatch, and a u32 value above INT_MAX would be interpreted as
negative and clamped to 1000 instead of 50000.

[ ... ]

> +	if (cw_bat->bat_profile) {
> +		ret =3D regmap_raw_write(cw_bat->regmap, CW2217_BAT_PROFILE,
> +				       cw_bat->bat_profile, CW2217_PROFILE_SZ);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Will regmap_raw_write() fail with -EINVAL on I2C adapters that only support
I2C_FUNC_SMBUS_BYTE_DATA?

For those adapters, devm_regmap_init_i2c() selects regmap_smbus_byte, which
leaves map->write NULL, causing regmap_raw_write() to reject the transfer.
Using regmap_bulk_write() here (and regmap_bulk_read() in
cw2217_check_profile()) preserves block transfers where supported while
falling back to single-byte transfers on SMBus-byte-only controllers.

[ ... ]

> +	/*
> +	 * Check the undocumented register for bits 2 and 3 to be 1. Note that
> +	 * the BSP driver would sleep 100ms after every iteration and retry up
> +	 * to 50 times, this felt excessive so reducing to 10.
> +	 */
> +	ret =3D regmap_read_poll_timeout(cw_bat->regmap, CW2217_IC_STATE, reg,
> +				       FIELD_GET(CW2217_IC_READY_MASK, reg) =3D=3D CW2217_IC_READY,
> +				       100 * USEC_PER_MSEC, 10 * USEC_PER_SEC);

[Severity: Medium]
Is 10 * USEC_PER_SEC supposed to be 1 * USEC_PER_SEC?

With a 100 ms sleep interval, a 10-second timeout retries about 100 times
instead of the 10 iterations stated in the comment, stalling synchronous
probe for 10 seconds if the gauge does not become ready.

[ ... ]

> +	ret =3D regmap_read(cw_bat->regmap, CW2217_VERSION, &reg);
> +	if (ret)
> +		return dev_err_probe(cw_bat->dev, ret, "I2C read write error");
> +
> +	cw_bat->chip_id =3D reg;
> +
> +	/*
> +	 * All of the known Cellwise 221x chips set the ID bits to 0xa0. If it
> +	 * doesn't match, we're trying to probe the wrong hardware.
> +	 */
> +	if (cw_bat->chip_id !=3D CW2217_CHIP_ID)
> +		return dev_err_probe(cw_bat->dev, -ENODEV, "Not a cw221x\n");
> +
> +	ret =3D cw2217_check_profile(cw_bat);
> +	if (ret) {
> +		dev_err(cw_bat->dev, "i2c read write error");
> +		return ret;
> +	}

[Severity: Low]
These two log messages omit a trailing newline, as do the dev_warn() in
cw2217_parse_properties() and the dev_err() in cw2217_bat_work().

[ ... ]

> +	case POWER_SUPPLY_PROP_STATUS:
> +		/*
> +		 * Observed when battery was full that it would report
> +		 * approximately -12mv at between 97-99 SoC. Assume that if the
> +		 * battery current is above 0 it's charging, it's below
> +		 * 0 but with an SoC 95% or above it's not charging because
> +		 * it's full, otherwise it's simply not charging. If it's not
> +		 * supplied it is discharging.
> +		 */
> +		if (power_supply_is_system_supplied()) {
> +			if (cw_bat->cw_current > 0)
> +				val->intval =3D POWER_SUPPLY_STATUS_CHARGING;
> +			else if (cw_bat->soc >=3D 95)
> +				val->intval =3D POWER_SUPPLY_STATUS_FULL;
> +			else
> +				val->intval =3D POWER_SUPPLY_STATUS_NOT_CHARGING;
> +		} else
> +			val->intval =3D POWER_SUPPLY_STATUS_DISCHARGING;
> +		break;

[Severity: Medium]
Can POWER_SUPPLY_PROP_STATUS misreport active charging as discharging when
no separate kernel charger driver is registered?

power_supply_is_system_supplied() counts cw2217-battery itself (count =3D=
=3D 1)
and skips it because it is a battery, returning 0 whenever no non-battery
charger is registered, even if cw_bat->cw_current > 0.  Calling
power_supply_am_i_supplied(psy) instead would also honor the DT
power-supplies graph.

In addition, when an external supply is online under heavy load so
cw_bat->cw_current is negative, this reports FULL or NOT_CHARGING instead
of DISCHARGING.  cw2217_bat_desc also omits external_power_changed, so
plugging or unplugging a charger does not emit an immediate uevent.

[ ... ]

> +static const struct regmap_config cw2217_regmap_config =3D {
> +	.reg_bits =3D 8,
> +	.val_bits =3D 8,
> +	.rd_table =3D &cw2217_rd_table,
> +	.wr_table =3D &cw2217_wr_table,
> +	.volatile_table =3D &cw2217_vol_table,
> +	.cache_type =3D REGCACHE_MAPLE,
> +	.max_register =3D CW2217_FW_VERSION,
> +};

[Severity: Medium]
Does enabling REGCACHE_MAPLE here break bulk reads of CW2217_BAT_PROFILE
without providing any cache hits?

Every periodically polled register is marked volatile, and regcache_sync()
is never called.  Meanwhile, because CW2217_BAT_PROFILE is non-volatile
under a cached regmap, regmap_raw_read() in cw2217_check_profile() falls
back to 80 single-byte I2C reads and inserts 80 maple-tree entries that are
never read again.  Using REGCACHE_NONE avoids both the overhead and the
bulk-read demotion.

[1] https://lore.kernel.org/r/265cfeea-1b7d-4d51-8c9e-42757fe59e1e@rock-chi=
ps.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207175202.3423=
121-1-macroalpha82@gmail.com?part=3D2
