Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228152;
	b=JRPyA2FpCxi2CZMkd4s7N9E6QR6irLkNXdqAFSiuioH2VneKJBgDqr3YcQz6o7zlSiJy
	 X5TyXsmzkgAHjxxyMxtnnnk/y15d0f/4VOj5O3a8vsWjohKB5hRp26QjgP4P8jdPd0Ty5
	 9l33Zm/yyPYi7aKmy7g1KP84nIRltKFGF86HdF4SghtAp2e+0Ixx2SLHgjKcYdYtHcINo
	 awLHKHuvQfyNP30A9jSJU9m5W+OgOaA2bRm3L/XkQkdBy2YJX6vFNXd8ij5QJe9meVPLz
	 nuh3wsaBUNk0HV8UTp1YB27SKq9+OCRaD3eAQPxcuDytGJcF0a0JxIiLx2Hog5k76eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228152;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p0Bw4B7/E8LG2tnnkSoIKoVhW60LTxStLpqAoWqcLTw=;
	b=PmbjDYPQnsgkBXh2HoQr2aTrsnNTQDvZ0ZXFSvhSFH2hv+OC073u4PtM1uDMiKWSMUQq
	 DRccX5o9tf/huMVWX2a6T4qtv/SR0tWn36b0zfpOlKDp09/2rTcWBTj2HirgqBnexAEhP
	 J3+wCiHBoZgqNBXK5m1R/9eoGvzyT+2DWaDbKgeilQXnwvEBWtu2957b+IAGokzE4dTO6
	 hknKKYtA/RVm/l08mGYqXFV0QSrN+R2yuNk4bX1c2WV2znJ7s7CvsIAxUp1OI7Mutno2J
	 f0xU0FxvVH4OvwIq5eAmEYKo5GSpSZ6FaYY/9REl5XuaonbcgqjF0VWX+Z9T5MUn8LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NBGGEqNB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A60D7606A31F;
	Fri, 25 Dec 2026 19:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NBGGEqNB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 072721F000DA;
	Fri, 25 Dec 2026 19:49:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798228152;
	bh=p0Bw4B7/E8LG2tnnkSoIKoVhW60LTxStLpqAoWqcLTw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NBGGEqNBSTbbxiitUnfZOSG3/7/rBcyC4lUuGSh3aeUOHZjnVe4M0D5O1Gwb8d4mE
	 oh1q4T1liNZBDo8YInbHgLLs/YZePKBHEzRuCrXudLLvnGSQJ536Kla7UrtNGn7zTG
	 Wawd4GZc71cpUkDP3h8IO38ENirjGEmv1R44fP7k8qiQfTNvVVZfaG4WK+TLhlUWKJ
	 LEoN1ZN/WJq6Cb+9LMj5aTkpl5O2w1uMuOODFDNkdAHDDJyOrqOHZVV7vAW6zf5DAf
	 6suO2AL5Dsi15ZK3vzdvInh60FLW5X7d0c8Ghih5zt9I1mD2fFuGSSr60eLNx48y7A
	 f74Kj/OpnDmMA==
Message-ID: <sashiko-outbox-288411@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] power: supply: qcom_smbx: Configure the DCIN
 input
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Heidelberg" <david@ixit.cz>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225-smbx-dcin-v2-3-fc07f2c9d1ab@ixit.cz>
References: <20261225-smbx-dcin-v2-0-fc07f2c9d1ab@ixit.cz>
 <20261225-smbx-dcin-v2-3-fc07f2c9d1ab@ixit.cz>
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
Date: Fri, 25 Dec 2026 19:49:11 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] power: supply: qcom_smbx: ambiguous CURRENT_MAX and type with
  multiplexed DCIN
- [Medium] power: supply: qcom_smbx: inconsistent checks in
  smb_get_prop_input_present()
- [Medium] power: supply: qcom_smbx: unserialized race in
  smb_set_input_suspend()
- [Low] power: supply: qcom_smbx: dcin-plugin IRQ gates board-specific
  wireless policy
- [Low] power: supply: qcom_smbx: missing USBIN_CMD_IL rollback on DCIN
  suspend error
--

commit 0ac34023d0f253d2e753b2db745554d35d04003a
Author: David Heidelberg <david@ixit.cz>

power: supply: qcom_smbx: Configure the DCIN input

This commit adds DCIN input support to the Qualcomm SMBx charger driver
when the optional dcin-plugin interrupt is present, configuring DCIN for
a 700 mA plain DC supply and reporting online/charging status for any
valid input.  It also extends the input suspend and current limit setters
to handle DCIN.

> diff --git a/drivers/power/supply/qcom_smbx.c b/drivers/power/supply/qcom=
_smbx.c
> index fb6370cff1398..08fb66de794ae 100644
> --- a/drivers/power/supply/qcom_smbx.c
> +++ b/drivers/power/supply/qcom_smbx.c

[ ... ]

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

[Severity: Medium]
Should smb_get_prop_input_present() also check the active power-path bits
and chip->has_dcin?

Both smb_get_prop_usb_online() and smb_get_prop_dcin_online() require
P_PATH_USE_USBIN_BIT or P_PATH_USE_DCIN_BIT in addition to
P_PATH_VALID_INPUT_POWER_SOURCE_STS_BIT.  Without that check,
POWER_SUPPLY_PROP_ONLINE reports 1 and smb_get_prop_status() does not
report discharging when a valid input is present but suspended.

On a system with powered DCIN whose DTB omits dcin-plugin, chip->has_dcin
is false, so the ONLINE and STATUS getters report DCIN as active while
smb_set_input_suspend() and smb_set_current_limit() ignore DCIN.
Checking P_PATH_VALID_INPUT_POWER_SOURCE_STS_BIT together with
P_PATH_USE_USBIN_BIT or (chip->has_dcin && P_PATH_USE_DCIN_BIT) keeps the
getters and setters consistent.

[ ... ]

> +static int smb_set_current_limit(struct smb_chip *chip, unsigned int val)
> +{
> +	int dcin_online =3D 0;
> +	int rc;
> +
> +	if (chip->has_dcin) {
> +		rc =3D smb_get_prop_dcin_online(chip, &dcin_online);
> +		if (rc < 0)
> +			return rc;
> +		if (dcin_online)
> +			return smb_set_input_current_limit(chip,
> +							   DCIN_CURRENT_LIMIT_CFG,
> +							   DCIN_CURRENT_LIMIT_MAX_UA,
> +							   val);
> +	}
> +
> +	return smb_set_input_current_limit(chip, USBIN_CURRENT_LIMIT_CFG,
> +					   USBIN_CURRENT_LIMIT_MAX_UA, val);
>  }

[Severity: Medium]
Does multiplexing DCIN onto the single USB power supply make CURRENT_MAX
and the supply type ambiguous for userspace?

Because smb_psy_desc.type remains POWER_SUPPLY_TYPE_USB, charging over
DCIN appears as an online USB charger with usb_type Unknown and zero
current_now and voltage_now, with no way to distinguish it from an
unidentified USB source.

In addition, smb_set_current_limit() switches between
DCIN_CURRENT_LIMIT_CFG (3000000 uA max) and USBIN_CURRENT_LIMIT_CFG
(4800000 uA max) based on transient dcin_online state.  Userspace cannot
configure the two inputs independently, and a write can silently throttle
the other input or fail with -EINVAL if the active source changes.

Finally, unlike USB plug-in handling, smb_handle_dcin_plugin() never
restores the 700 mA default in DCIN_CURRENT_LIMIT_CFG, so a higher limit
written for one DCIN source persists across unplug and replug onto a 5V
baseline power profile wireless pad.

[ ... ]

> +static int smb_set_input_suspend(struct smb_chip *chip, bool suspend)
> +{
> +	int rc;
> +
> +	rc =3D regmap_update_bits(chip->regmap, chip->base + USBIN_CMD_IL,
> +				USBIN_SUSPEND_BIT,
> +				suspend ? USBIN_SUSPEND_BIT : 0);
> +	if (rc < 0)
> +		return rc;
> +
> +	if (chip->has_dcin) {
> +		rc =3D regmap_update_bits(chip->regmap, chip->base + DCIN_CMD_IL,
> +					DCIN_SUSPEND_BIT,
> +					suspend ? DCIN_SUSPEND_BIT : 0);
> +		if (rc < 0)
> +			return rc;
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Can concurrent writes to POWER_SUPPLY_PROP_STATUS race in
smb_set_input_suspend() and leave USBIN and DCIN in opposite suspend
states?

kernfs_fop_write_iter() only locks per open file descriptor, and
power_supply_set_property() holds only a shared read lock on
psy->epc_sem, so two concurrent writers can interleave the two
regmap_update_bits() calls:

CPU0                              CPU1
smb_set_input_suspend(..., true)
  regmap_update_bits(USBIN, 1)
                                  smb_set_input_suspend(..., false)
                                    regmap_update_bits(USBIN, 0)
                                    regmap_update_bits(DCIN, 0)
  regmap_update_bits(DCIN, 1)  <-- USBIN active, DCIN suspended

Both callers return 0 while one input stays suspended and the other
remains active.  Serializing the two register updates with a mutex in
struct smb_chip would prevent this.

[Severity: Low]
If the DCIN_CMD_IL update fails after USBIN_CMD_IL succeeds, should
smb_set_input_suspend() roll back USBIN_CMD_IL before returning the error?

Otherwise sysfs reports failure while leaving USBIN suspended and DCIN
active, or vice versa.  Using regmap_update_bits_check() on USBIN_CMD_IL
and reverting it on a DCIN_CMD_IL error would avoid half-applied state.

[ ... ]

> @@ -993,6 +1135,12 @@ static int smb_probe(struct platform_device *pdev)
>  				     "Couldn't get usbin_i IIO channel\n");
>  	}
> =20
> +	dcin_irq =3D platform_get_irq_byname_optional(pdev, "dcin-plugin");
> +	if (dcin_irq < 0 && dcin_irq !=3D -ENXIO)
> +		return dev_err_probe(chip->dev, dcin_irq,
> +				     "Couldn't get irq dcin-plugin\n");
> +	chip->has_dcin =3D dcin_irq > 0;

[Severity: Low]
Is the dcin-plugin interrupt the right signal to gate the wireless
receiver initialization in smb_dcin_init_seq[]?

dcin-plugin is an internal PMI8998 PMIC interrupt rather than a board
wiring property, and commit "arm64: dts: qcom: pmi8998: Add DCIN plugin
interrupt to the charger" adds it to the shared pmi8998.dtsi.  That
unconditionally applies the 700 mA / non-WiPower policy in
smb_dcin_init_seq[] to every PMI8998 board, leaving boards with a
higher-current DC input or WiPower receiver no clean way to opt out.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-smbx-dcin-=
v2-0-fc07f2c9d1ab@ixit.cz?part=3D3
