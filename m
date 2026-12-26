Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798289615;
	b=mh9S1RyBUKKH61w5RQ883lL/xGImGMg22cjfP1XtO2Mci4B1J74lUJabSbLnAasvftvJ
	 BqhFt5E4rteMH5vzBvV7aobQA6fknWyo0J0zVkkil8wEqTYx0LTjYaxlC7RLQzuJijIk8
	 fHMmdo67anaDKBkhJV+V9nmN+U2iGerxMvqA9oT4QcJiyi9Cu8fr/51CxXlo4XcpvIoCQ
	 e0gU1E1eXJZILf1sT/241YCn/HToZF9p6+99WFOnb2ku9IBKNEKQDC/CzMB6NCDBqHIh8
	 tgTmhn9FgNZXIqeSm0U/BhLl7WlbBmDysE09nzAY8EUeise/f9DCYDQMQKVUE/BLzAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798289615;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wMhanQ1slOXZ4iOpa1F2UJagGGlcC9S+xCcwTtoKOlY=;
	b=RoNp+lQ1D3nUHDdy953JRAys2h5GB4UXpgQJC9kEQ0WxOg7ed2RRZVwmtufwnj7wQcby
	 o6lo8X5ObZOr3mitFWGlF26Cw56OzemV3z6YygCFkPacS1vOFPMRtVmY3JmwXnt1FvYDc
	 TClgj+9W5rJQQnFJ9qxPYvPkNq1twL8vVCVztzXJ4p4wB2K0vIcURk0BJBeiNhEoUy3wn
	 5J5lMMWABodxwNUUQBzFfLidOl3wTGC2aLTxEppZwnZStRFbkhZP7uMv+E+Tn5O7DqzYj
	 zKXdvAfM4xmdGnqN9va7fSbG3JWxhmXdNlCQ6rBGG+AcKTa7jnmVzWGcAiF/it50sOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TydjwPZ8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91F67606A31A;
	Sat, 26 Dec 2026 12:53:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TydjwPZ8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D85601F000D9;
	Sat, 26 Dec 2026 12:53:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798289615;
	bh=wMhanQ1slOXZ4iOpa1F2UJagGGlcC9S+xCcwTtoKOlY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TydjwPZ8GuQv9zWUH5qSdXfXOlU1mQ6M2T1UqdxEMUrfBrwOWKCaUS0X8EfPAM4B7
	 hVQUG3lfLh5KD3tOgmD8Exg3AZ+NFpLH1O0u0sMt6B/Q8yTMgaZiaUeVRog+RISFR8
	 2LN2G68F0IqjQqL0ZdgYNI1zU9Pq1HaGchaJCCHosI0ixZdk/Q/fbxcthHgKQSC5gO
	 AQEO/dqaOnnblOVs7CJO+h+AW1H6AmcCIjfHCpEa5aH/HVsXu1cw5SmvjMFxM2c0wK
	 1yKdbJP3EnG8Nnll3nROR943pUvSLY6ISrUvyEe4j4Am2oqWpvN6o/fDGb5yRlSdaR
	 w7u7C9uZniV4w==
Message-ID: <sashiko-outbox-288945@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] power: supply: Add Qualcomm SMB1351 charger
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Adrian Nguyen" <thenguyen1024@gmail.com>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261226123826.63923-3-thenguyen1024@gmail.com>
References: <20261226123826.63923-1-thenguyen1024@gmail.com>
 <20261226123826.63923-3-thenguyen1024@gmail.com>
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
Date: Sat, 26 Dec 2026 12:53:34 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] power: supply: qcom_smb1351 lacks wakeup source and PM ops for
  freezable work
- [Low] power: supply: qcom_smb1351: smb1351_charge_type() omits
  hold-off check
- [Low] power: supply: smb1351_work() leaves online true after configure
  -ENXIO
--

commit 7974338fa5a69b156e3241afddea11a19d1dfde4
Author: Adrian Nguyen <thenguyen1024@gmail.com>

power: supply: Add Qualcomm SMB1351 charger driver

This commit adds a driver for the VBUS-powered Qualcomm SMB1351/SMB1350
parallel charger that disables autonomous charging over I2C and reports
input power status.

> diff --git a/drivers/power/supply/qcom_smb1351.c b/drivers/power/supply/q=
com_smb1351.c
> new file mode 100644
> index 0000000000000..abd4ea56917e5
> --- /dev/null
> +++ b/drivers/power/supply/qcom_smb1351.c

[ ... ]

> +static int smb1351_status(unsigned int stat)
> +{
> +	if (stat & SMB1351_STATUS_HOLD_OFF)
> +		return POWER_SUPPLY_STATUS_NOT_CHARGING;
> +
> +	if (FIELD_GET(SMB1351_STATUS_CHG_MASK, stat) !=3D SMB1351_STATUS_CHG_NO=
NE)
> +		return POWER_SUPPLY_STATUS_CHARGING;
> +
> +	return POWER_SUPPLY_STATUS_NOT_CHARGING;
> +}
> +
> +static int smb1351_charge_type(unsigned int stat)
> +{
> +	switch (FIELD_GET(SMB1351_STATUS_CHG_MASK, stat)) {
> +	case SMB1351_STATUS_CHG_PRE:
> +		return POWER_SUPPLY_CHARGE_TYPE_TRICKLE;
> +	case SMB1351_STATUS_CHG_FAST:
> +	case SMB1351_STATUS_CHG_TAPER:	/* constant voltage phase */
> +		return POWER_SUPPLY_CHARGE_TYPE_FAST;
> +	default:
> +		return POWER_SUPPLY_CHARGE_TYPE_NONE;
> +	}
> +}

[Severity: Low]
Should smb1351_charge_type() also check SMB1351_STATUS_HOLD_OFF and
return POWER_SUPPLY_CHARGE_TYPE_NONE when it is set?

smb1351_status() treats SMB1351_STATUS_HOLD_OFF as overriding
SMB1351_STATUS_CHG_MASK and reports POWER_SUPPLY_STATUS_NOT_CHARGING.
Without the same check here, CHARGE_TYPE can report Trickle or Fast
while STATUS reports Not charging for the same status register value.

[ ... ]

> +	/* The chip only answers while it has VBUS */
> +	ret =3D regmap_read(chip->regmap, SMB1351_VERSION_REG, &version);
> +	online =3D !ret;

[ ... ]

> +	if (online)
> +		ret =3D smb1351_configure(chip);
> +
> +	scoped_guard(spinlock, &chip->lock) {
> +		if (ret && time_before(jiffies, chip->retry_until)) {
> +			queue_delayed_work(system_freezable_wq, &chip->work,
> +					   msecs_to_jiffies(SMB1351_RETRY_MS));
> +			return;
> +		}
> +
> +		changed =3D online !=3D chip->online;
> +		WRITE_ONCE(chip->online, online);

[ ... ]

> +	if (!online) {
> +		/* Without VBUS the chip does not acknowledge its address */
> +		if (ret !=3D -ENXIO)
> +			dev_warn_ratelimited(chip->dev,
> +					     "failed to read version: %pe\n",
> +					     ERR_PTR(ret));
> +	} else if (ret) {
> +		dev_err_ratelimited(chip->dev,
> +				    "failed to disable charging: %pe\n",
> +				    ERR_PTR(ret));
> +	}

[Severity: Low]
If VBUS drops during smb1351_configure() after the version read
succeeds, does smb1351_work() leave chip->online set to true?

When smb1351_configure() returns -ENXIO on the final attempt after
chip->retry_until expires, online is still true from the version read.
That writes chip->online =3D true, logs a spurious "failed to disable
charging: -ENXIO" error, and stops retrying.

If chip->online was already true, no uevent is emitted and
POWER_SUPPLY_PROP_ONLINE stays stale until another PMIC event or status
read.  Clearing online when smb1351_configure() returns -ENXIO would
treat mid-configure VBUS loss like a failed version read.

[ ... ]

> +static void smb1351_external_power_changed(struct power_supply *psy)
> +{
> +	struct smb1351 *chip =3D power_supply_get_drvdata(psy);
> +
> +	guard(spinlock)(&chip->lock);
> +
> +	chip->busy =3D true;
> +	chip->retry_until =3D jiffies + msecs_to_jiffies(SMB1351_SETTLE_MS +
> +						       SMB1351_RETRY_TIMEOUT_MS);
> +	mod_delayed_work(system_freezable_wq, &chip->work,
> +			 msecs_to_jiffies(SMB1351_SETTLE_MS));
> +}

[Severity: High]
Can system suspend freeze chip->work before smb1351_configure() disables
charging?

power_supply_changed_work() calls pm_relax() on the supplier as soon as
smb1351_external_power_changed() returns, so nothing keeps the system
awake across the 300 ms settle delay or the 2000 ms retry window in
smb1351_work().

If a USB cable wakes a suspended phone and the system suspends again
during that window, system_freezable_wq is frozen before
smb1351_configure() runs, leaving the chip charging the battery at its
4.5 V OTP default for the entire suspend.

smb1351_driver also registers no dev_pm_ops, so a VBUS drop and return
during suspend that resets the chip without a wake notification is not
re-verified on resume.

Holding pm_stay_awake(&chip->psy->dev) while chip->busy is true (and
calling pm_relax() when chip->busy clears and in smb1351_disable_work()),
along with a PM resume callback to re-queue the check, would close both
gaps.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226123826.6392=
3-1-thenguyen1024@gmail.com?part=3D2
