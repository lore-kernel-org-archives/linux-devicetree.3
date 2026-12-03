Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310294;
	b=g0zcCya+AApPjed3GZE1wRW25s2N5aGKyvd3d0cUOP+P6AFOP0uDsdd6qNVbio/8sYlK
	 tYh2fjQFCKgy6CQCMQjf4llDAUEpIv57ZHS6GCb/w54PghOIjQgwLZobEmcF02iUuM6WB
	 ddgkaavskMPlCY8z7nd+r6gopDix3zw1TdM3e4jzl5KZ9ZwTbeQAEy2dyF9rSuRVuiQ2H
	 3fUASClgKT1Xhhsb6cwx82o3AgJxB0nsPSsOpkYIPYwNBFSqcg0KZ6CPlm5a+WOv6wrNi
	 e44yaPOS3FIhSQ3Gh8ZfgZTe4UyXFTFN8SPycRk9mgX2hx3757g1Y4BTHBN7PzJwBDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310294;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=fQcls1ro7pC8l7B9+ITWD7WcuTRZi4yayAdsSZJCzsk=;
	b=WxpcmGnRahJsTdywt6/NX/YXJ8eGtr1Oukjx1yGDJLBvmHCznBNNANry780nDeL5MJyM
	 /MM4QeotlkHeTdE65bDa1t5mFpa/KsEABuVnmFsHDPcMHW18eOtj3001W5SdPOYwts3te
	 n5q2DEubfzN/nFjzXWwy6WPp52jRG3PM1zvfDuaOtlDTfZeA7VLjIkEPIEcwqPEcU0pQD
	 rtLOke7arosNmIWK+4/UFd80eEioA+ROtrRHxhqaxfx37fzsgyjVYunbjqQf4Baitnca8
	 IF6s1wj80zpEVJOPaLELoJ65g+9AvmhYRnPPtxo0B3mwm8t7BzSay7zBKXZ010vyFQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRmqcSh3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36C2E606A332
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:04:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRmqcSh3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 934FF1F00893;
	Thu,  3 Dec 2026 15:04:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310293;
	bh=fQcls1ro7pC8l7B9+ITWD7WcuTRZi4yayAdsSZJCzsk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PRmqcSh3+Uc1lv907lUBWjcgLUpktlvdAN6b9iAxa+c8Ci2eeQU99IHH/m3wm8tA4
	 OfJbBKY4ToUZQiGmkULLiFDy6p9ksTn64n3fHZ6OrmgJ18EANAG179pD+3rIX0zUWT
	 XxkjQRXD+XBMebXuc1XOt7EF5GxHFMjYSOsdp+uaNiFMIbIAF4siM6ss3IkyNM/bml
	 Je5kloIu1g5zAIOCOmzOe+KiYxzXbqsq39n5ed9kXFbHKoha7X5HOpbtRMq5xW+8ms
	 ioIT/ph2p3Po7T+VNUE7PNNt7M1QWOl7nQRnccH2wLMSXXYurGq+8e+36tKOK+KSaO
	 iJqfSLMpMBDGQ==
Message-ID: <sashiko-outbox-248053@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] regulator: pca9450: Make i2c-reset a warm reset
 optionally
Reply-To: sashiko-reviews@lists.linux.dev
To: "Martin Kepplinger-Novakovic" <martin.kepplinger-novakovic@ginzinger.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203145051.489939-2-martin.kepplinger-novakovic@ginzinger.com>
References: <20261203145051.489939-1-martin.kepplinger-novakovic@ginzinger.com>
 <20261203145051.489939-2-martin.kepplinger-novakovic@ginzinger.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 15:04:53 +0000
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
- [Medium] regulator: pca9450: hardcoding SW reset mode in DT ignores
  reboot_mode
- [Low] regulator: pca9450: commit message mislabels I2C SW_RST as a pin
--

commit ddf73cff1946d2e4ed9535b9671c2901505af39d
Author: Martin Kepplinger-Novakovic <martink@posteo.de>

regulator: pca9450: Make i2c-reset a warm reset optionally

This commit adds the nxp,i2c-warm-reset DT property to make
pca9450_i2c_restart_handler() issue a warm reset command (0x35) to
PCA9450_REG_SWRST instead of the default cold reset command (0x14).

> When resetting via i2c-reset pin, the pca9450 does a cold reset by default
> ("Power recycle all regulators except LDO1, LDO2 and CLK_32K_OUT"). Add
> support for doing Warm Reset ("Toggle POR_B for 20 ms") instead if needed.

[Severity: Low]
Is "i2c-reset pin" accurate here?  PCA9450_REG_SWRST is an I2C software
reset command issued by pca9450_i2c_restart_handler(), not a hardware
reset pin like WDOG_B.

The commit message also does not explain what board-level constraint
requires fixing warm reset in DT rather than selecting it at runtime.

> diff --git a/drivers/regulator/pca9450-regulator.c b/drivers/regulator/pc=
a9450-regulator.c
> index f1c787e6db8bf..8423abc55612f 100644
> --- a/drivers/regulator/pca9450-regulator.c
> +++ b/drivers/regulator/pca9450-regulator.c

[ ... ]

> @@ -1195,7 +1196,7 @@ static int pca9450_i2c_restart_handler(struct sys_o=
ff_data *data)
>  	struct i2c_client *i2c =3D container_of(pca9450->dev, struct i2c_client=
, dev);
> =20
>  	dev_dbg(&i2c->dev, "Restarting device..\n");
> -	if (i2c_smbus_write_byte_data(i2c, PCA9450_REG_SWRST, SW_RST_COMMAND) =
=3D=3D 0) {
> +	if (i2c_smbus_write_byte_data(i2c, PCA9450_REG_SWRST, pca9450->sw_reset=
_cmd) =3D=3D 0) {
>  		/* tRESTART is 250ms, so 300 should be enough to make sure it happened=
 */
>  		mdelay(300);
>  		/* When we get here, the PMIC didn't power cycle for some reason. so w=
arn.*/
> @@ -1223,6 +1224,11 @@ static int pca9450_of_init(struct pca9450 *pca9450)
>  	else
>  		reset_ctrl =3D WDOG_B_CFG_COLD_LDO12;
> =20
> +	if (of_property_read_bool(i2c->dev.of_node, "nxp,i2c-warm-reset"))
> +		pca9450->sw_reset_cmd =3D SW_RST_WARM_COMMAND;
> +	else
> +		pca9450->sw_reset_cmd =3D SW_RST_COMMAND;
> +
>  	/* Set reset behavior on assertion of WDOG_B signal */
>  	ret =3D regmap_update_bits(pca9450->regmap, PCA9450_REG_RESET_CTRL,
>  				 WDOG_B_CFG_MASK, reset_ctrl);

[Severity: Medium]
Should pca9450_i2c_restart_handler() select warm vs cold reset from
data->mode instead of hardcoding it via the nxp,i2c-warm-reset DT
property?

Unlike nxp,wdog_b-warm-reset, which configures the hardware WDOG_B input,
PCA9450_REG_SWRST is a software command sent during restart.  Fixing it in
DT ignores reboot=3Dwarm/reboot=3Dcold and /sys/kernel/reboot/mode, prevent=
ing
boards with the property from forcing a cold reset.

Checking data->mode =3D=3D REBOOT_WARM in pca9450_i2c_restart_handler()
(matching tps65219_restart() in drivers/mfd/tps65219.c) would support both
modes at runtime without adding a vendor DT property.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203145051.4899=
39-1-martin.kepplinger-novakovic@ginzinger.com?part=3D2
