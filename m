Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798177168;
	b=RzbY67/x3pbDULlDJ/OBbQssYQe5hdc0shtNYe8cJcFJmSoIXr1dIG/uzNPY8MhmbZIv
	 Kmeu9ynLWjaTiCZ2ij7ili3jDwdZBGod3T7V1nomdutxEGSm0Eqn7j3VwzJPRIpbxWGxt
	 DKsgP7kuOzZDuSqmDtwNyMbuFbypqm+kQT5D3FcvWhMOeMOaTgSn1EKUh3NolywCAU3IQ
	 hSuvGMkxqhY1Ybkl3yBQLK7s/g/cmCX40maK+pFwPjtOa3+mefRfF3TJQrs90OX+0zZ4Q
	 CeT8Z0zxp/5OFBsAst6T2n4zd5RjjExRxYNh0mBmJPO5W2/+5zlaE3L+bo1Sgon0ghA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798177168;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mrX13pBYWDEV3TC76q9iRhzBxEL0JiDZBnC84XdLulA=;
	b=abQVxSGxj7K+XFtzrvimzv0ZGLLJBhJZMQbKhuycDUe9WixkxWMOC7kc+Xc0esTJ/L9y
	 UXoU7WWukg4JKcX3ZlWdW6WB3c2ERaBypPNy8Tm1l6oImdSFkrALYEp1zW0FE9d4vkii6
	 rBMp0BmedrlI3M4nKvIo3OotNdlIe9Opa5YdGUF+X81fdOUkcqwITF23Hygo4GTQmGNra
	 N1RASXS2iM4kGCr9E3ywvg8xtlykmvhPDxkbyjIW6LV/xxawexgnwwL44Wl7cIs13dpbO
	 dErRpuojzkTk67ktVSMHFBLT4sEx9TXfLyAQkRgYQWx3vfrVx3WXXp/GOf7vlVG9KQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6EYV69Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC602606A31A;
	Fri, 25 Dec 2026 05:39:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6EYV69Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 545B71F000D9;
	Fri, 25 Dec 2026 05:39:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798177168;
	bh=mrX13pBYWDEV3TC76q9iRhzBxEL0JiDZBnC84XdLulA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O6EYV69YmP821+3/dvTiVN2VBVZAH0ihFi6jQ+lgMoD7koRrmAFewuXx8TdvYKXgr
	 9N5ExuODS1vgnF3BZahICElGqLt5XIFGwfAzCs805eeSY9R1K0z/shkiyMCqNE8OLT
	 /KJfOlX9K7/1i24xQp/tQznxDZAhJXQIX0+WVtwHyPSUeDY64EaxIdtZRL9oBYjehh
	 ebNjUhl9LlF9C5Yv3lEc/sIovCGq4/1SIASxVm6ymSAg2hV4ZU0ILlsRFfcH+clE+D
	 3TeE9UQn+PpW89CuuJZaYN5vFMQa3XZAohvheh76MVE+UXm4G/VGLkvvJQJuMLD09c
	 bErSLsrwpLRnA==
Message-ID: <sashiko-outbox-287933@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] power: supply: qcom_smbx: Configure the DCIN input
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Heidelberg" <david@ixit.cz>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225-smbx-dcin-v1-2-c20bc0c253cd@ixit.cz>
References: <20261225-smbx-dcin-v1-0-c20bc0c253cd@ixit.cz>
 <20261225-smbx-dcin-v1-2-c20bc0c253cd@ixit.cz>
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
Date: Fri, 25 Dec 2026 05:39:27 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] power: supply: qcom_smbx: ONLINE stays USBIN-only while STATUS
  reports DCIN
- [High] power: supply: qcom_smbx: smb_get_iio_chan() reads USBIN ADC
  during DCIN
- [Medium] power: supply: qcom_smbx: unused DCIN suspend/has_dcin and
  USBIN-only setters
- [Medium] power: supply: qcom_smbx: unconditional DCIN init writes and
  unmasked 0x481
--

commit eae337bc693c52a8ceb19968c73305137dd965c1
Author: David Heidelberg <david@ixit.cz>

power: supply: qcom_smbx: Configure the DCIN input

This commit configures the PMI8998 DCIN input registers for a 700mA plain DC
supply, adds optional dcin-plugin interrupt handling, and bases charging
status on any valid input power source rather than USBIN alone.

> diff --git a/drivers/power/supply/qcom_smbx.c b/drivers/power/supply/qcom=
_smbx.c
> index a4f5ffd3cd6e5..d43648209bc82 100644
> --- a/drivers/power/supply/qcom_smbx.c
> +++ b/drivers/power/supply/qcom_smbx.c

[ ... ]

> @@ -407,22 +421,45 @@ static enum power_supply_property smb_properties[] =
=3D {

[ ... ]

>  static int smb_get_prop_usb_online(struct smb_chip *chip, int *val)
>  {
>  	unsigned int stat;
>  	int rc;
> =20
> -	rc =3D regmap_read(chip->regmap, chip->base + POWER_PATH_STATUS, &stat);
> -	if (rc < 0) {
> -		dev_err(chip->dev, "Couldn't read power path status: %d\n", rc);
> +	rc =3D smb_get_power_path_status(chip, &stat);
> +	if (rc < 0)
>  		return rc;
> -	}
> =20
>  	*val =3D (stat & P_PATH_USE_USBIN_BIT) &&
>  	       (stat & P_PATH_VALID_INPUT_POWER_SOURCE_STS_BIT);
>  	return 0;
>  }
> =20
> +/* Any valid input, USBIN or DCIN */
> +static int smb_get_prop_input_present(struct smb_chip *chip, int *val)
> +{
> +	unsigned int stat;
> +	int rc;
> +
> +	rc =3D smb_get_power_path_status(chip, &stat);
> +	if (rc < 0)
> +		return rc;
> +
> +	*val =3D !!(stat & P_PATH_VALID_INPUT_POWER_SOURCE_STS_BIT);
> +	return 0;
> +}

[Severity: High]
Should POWER_SUPPLY_PROP_ONLINE also reflect DCIN when charging without USB?

smb_get_property() still calls smb_get_prop_usb_online() for
POWER_SUPPLY_PROP_ONLINE, which requires P_PATH_USE_USBIN_BIT, while
smb_get_prop_status() now reports charging for any valid input.  During
DCIN-only charging the supply reports status=3DCharging with online=3D0.

Since __power_supply_am_i_supplied() and __power_supply_is_system_supplied()
determine external power presence from POWER_SUPPLY_PROP_ONLINE, the system
is treated as running on battery and the Pixel 3 max17201 fuel gauge
(max17042_get_status()) continues to report POWER_SUPPLY_STATUS_DISCHARGING.
Either base POWER_SUPPLY_PROP_ONLINE on any valid input (keeping
smb_get_prop_usb_online() for USB-specific paths) or expose DCIN as its own
power supply.

[ ... ]

> @@ -470,11 +507,11 @@ static int smb_apsd_get_charger_type(struct smb_chi=
p *chip, int *val)
>  static int smb_get_prop_status(struct smb_chip *chip, int *val)
>  {
>  	unsigned char stat[2];
> -	int usb_online =3D 0;
> +	int input_present =3D 0;
>  	int rc;
> =20
> -	rc =3D smb_get_prop_usb_online(chip, &usb_online);
> -	if (!usb_online) {
> +	rc =3D smb_get_prop_input_present(chip, &input_present);
> +	if (!input_present) {
>  		*val =3D POWER_SUPPLY_STATUS_DISCHARGING;
>  		return rc;
>  	}

[Severity: High]
Does changing smb_get_prop_status() cause smb_get_iio_chan() to read the
disconnected USBIN ADC channels during DCIN-only charging?

smb_get_iio_chan() only checks whether smb_get_prop_status() returns
POWER_SUPPLY_STATUS_CHARGING before reading usb_in_i_chan and usb_in_v_chan.
With no USB cable attached, reading RR_ADC_USBIN_V in
rradc_read_status_in_cont_mode() stalls for ~250ms, logs errors, and returns
-ETIMEDOUT.

add_prop_uevent() in power_supply_sysfs.c only ignores -ENODEV, -ENODATA,
and -EINVAL, so -ETIMEDOUT from voltage_now aborts power_supply_uevent() and
drops the notification triggered by smb_handle_dcin_plugin().  Gate
usb_in_i_chan and usb_in_v_chan reads on smb_get_prop_usb_online(), or use
DCIN IIO channels when charging from DCIN.

[ ... ]

> @@ -888,6 +943,17 @@ static const struct smb_init_register smb_init_seq[]=
 =3D {
>  	{ .addr =3D FAST_CHARGE_CURRENT_CFG,
>  	  .mask =3D FAST_CHARGE_CURRENT_SETTING_MASK,
>  	  .val =3D 1000000 / CURRENT_SCALE_FACTOR },
> +	/*
> +	 * DCIN is fed by a wireless power receiver on some boards. Don't use
> +	 * the WiPower protocol and limit the input current to what a 5V
> +	 * baseline power profile transmitter can deliver.
> +	 */
> +	{ .addr =3D WI_PWR_OPTIONS, .mask =3D 0xff, .val =3D 0 },
> +	{ .addr =3D DCIN_AICL_REF_SEL_CFG, .mask =3D 0xff, .val =3D 0x02 },
> +	{ .addr =3D DCIN_AICL_OPTIONS_CFG, .mask =3D DCIN_AICL_ADC_EN_BIT, .val=
 =3D 0 },
> +	{ .addr =3D DCIN_CURRENT_LIMIT_CFG,
> +	  .mask =3D DCIN_CURRENT_LIMIT_MASK,
> +	  .val =3D 700000 / CURRENT_SCALE_FACTOR },
>  };

[Severity: Medium]
Is it safe to write these peripheral 0x14 DCIN registers unconditionally for
all PMI8998 and PM660 boards?

smb_init_hw() runs smb_init_seq[] before dcin-plugin is checked and fails
smb_probe() on any regmap_update_bits() error.  If the SPMI PMIC Arbiter
does not map peripheral 0x14 or grant APSS write ownership
(pmic_arb_offset_v5() returning -ENODEV or -EPERM), probe aborts and breaks
USB charging; on other boards it unconditionally applies the 700mA wireless
receiver configuration.

Also, DCIN_AICL_REF_SEL_CFG uses .mask =3D 0xff instead of the defined
DCIN_CONT_AICL_THRESHOLD_CFG_MASK (GENMASK(5, 0)), clearing bits 7:6.

[ ... ]

> @@ -1011,6 +1077,12 @@ static int smb_probe(struct platform_device *pdev)
>  	if (!desc->name)
>  		return -ENOMEM;
> =20
> +	dcin_irq =3D platform_get_irq_byname_optional(pdev, "dcin-plugin");
> +	if (dcin_irq < 0 && dcin_irq !=3D -ENXIO)
> +		return dev_err_probe(chip->dev, dcin_irq,
> +				     "Couldn't get irq dcin-plugin\n");
> +	chip->has_dcin =3D dcin_irq > 0;
> +
>  	chip->chg_psy =3D
>  		devm_power_supply_register(chip->dev, desc, &supply_config);

[Severity: Medium]
Should smb_set_property() also handle DCIN, or are chip->has_dcin and
DCIN_CMD_IL/DCIN_SUSPEND_BIT unused leftovers?

POWER_SUPPLY_PROP_STATUS and POWER_SUPPLY_PROP_CURRENT_MAX are writable,
but smb_set_property() only writes USBIN_CMD_IL and USBIN_CURRENT_LIMIT_CFG,
so writes via sysfs silently succeed without affecting active DCIN charging.

DCIN_CMD_IL and DCIN_SUSPEND_BIT are never referenced, and chip->has_dcin is
only read once later in smb_probe().  Either wire up DCIN suspend and
current limit control in smb_set_property(), or remove the unused macros and
struct field.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-smbx-dcin-=
v1-0-c20bc0c253cd@ixit.cz?part=3D2
