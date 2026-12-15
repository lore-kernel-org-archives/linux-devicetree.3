Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343968;
	b=H4/nWBTYrIfqOpqf0a9cPQ+qs1KQ5c8O3kFdyMCvjq6CjIECW2xOsZgscm6oB9ETSZhx
	 goDt37ytm/jSBgHbj5Baxy40fkMtgAtXR6qbJDQJkh7D6H7HcjajBLuJtmsfNqrJF3U5e
	 0P4E/CshJ7qImw6RhlwtqxrEJB/jzvoFQPTJ/7Ndn+PU0SY0DqPG/M93I62CGPy7OqLFr
	 Av3BIhUOhhzsRxBdDlLpuMqnyiIFXGGgEA3lySShgnsbGkGIAgZkmmwCCksvu4Y1MtOJ6
	 5PXL2besWBjhP3QgLYyzxk8CjFwaQK0grfWlMLAxVc4UL3y83SoxeoWswzXmAgd/sbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LdRGna1zq3iTM0dfVbmEvpd7yfGzWk03lNS8g3/qHsc=;
	b=ajPDD4qK35AbxISkY4exGfJfWSlkFPrXNfSraU5z8K2uOtiuBgFmy7bTZlLKyiE505mX
	 3lCHxr/kv5Icox8SZjfBZo4M77cM3z0wyrtgCf4Hs2PYBBLxHOEM045ZXntfQiPdVteEE
	 /YYRCXYU0sariqQw0/SmKe0SSOK+g4zrQIUPQw1sksEdns2c1wMaU86Aevt3QGZoT35rY
	 Kr7jlqA615KnAXJc4/+wtSm6B1jTT1b4wsFsm8K5XLfRfnNeMh9yhEqi7h+wkVtGol7SU
	 ieKAUsdwMuB/QYN95nEEHmQvAszIzoca1lJXXBIj14TjfvyK81BOS0hyBUuxrSF92hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NPfyP1Hq;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00292606A322
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:12:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00292606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NPfyP1Hq
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b5e1644e2fso409735a91.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 06:12:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343967; x=1797948767; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LdRGna1zq3iTM0dfVbmEvpd7yfGzWk03lNS8g3/qHsc=;
        b=NPfyP1Hqfje8p8wZwyPgudR+vyVbGNLrryq9uoaH7IxbNOXodj3fI1Y1LBaUcICcDv
         rtMmaJGyZ2Uk9E9GEYzlhD5Gj+QWo80s8xjBTMRs9KH3jSt7c4JZ2vS7qIlX2/lk3z6A
         Sb3FR+k0olNPCgzpryhswJQYFxLcqV26zA+LSIkJPl1NAvyZL3J1mSjY5GSGFCIwuSP7
         9VwM9qMI/xyGywVeiLTm0gw6/QkLpHRmraV/mCbsxjKxgbyIPxvGmJc3LDcjfdcPoS0h
         vnz7c2M6v/By4DtnUyk9IV2w7cfsR20eilDuIdsxfwCkXrl2E84fI1+7YE8Sg6No0u//
         dbIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343967; x=1797948767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LdRGna1zq3iTM0dfVbmEvpd7yfGzWk03lNS8g3/qHsc=;
        b=vHs0R/mYxh/koLyFBn2AvN8SQQrp0ks6/CUTtwrV7btaNK08RHaPKZ0Yn31CJ4Ng2z
         TuxR/CtPbSMAVdrSdTpVhUzPxRcVyOcqCjAsi3NphU7Ukb4KedVgZRg+IMqBsqvc+7gI
         u+jvrocMASVew3O28LxN10M42eoIgG4URX5RfnI47Qx0lST8bVn8a59na9ND75XGkWxj
         Vxjs72B8ws3pI/MgMJpehUIZSXYQbHtee0I9hy1I7Fs+EoPt52S7NfED+gUbPWuRPAe5
         1dzriWkhacrTTNfxdzwoYjc+GK1xoC2FvhDZC6me8ny7faKG3JJ2ZL9JCsyNDAAd2xvD
         pGcQ==
X-Forwarded-Encrypted: i=1; AL+hErEU7gENRsaopzJKFufWa45qvfVGBO5zuHh/yDUFeyBog5kVf1t1P1dJK8G8ECGjIm10jjABDQCagi/P@vger.kernel.org
X-Gm-Message-State: AB4q+uFxrfRJEvAAWsLGnElrEjNpaSOJ+D/taMq75pSTK5vsvbONM8wY
	gwZ592HXEW1Ny0d/aSrXh8k81oKQU/WL2XDFaJbwimabBbe2P6fHCmXAWSbodbWamuPOUw==
X-Gm-Gg: AZFdTZewASTrxyCwZSFeAAY+2q4NC3lDA6V0ip7gtg4PcdA8MnrFLGU1V87Rx9C1scI
	5Ab8uSuuHjrNZGD4iUSNqBReJsK/YGewsYaSOJ/RYz9wEOe+VbD64XqQLiukwt9civKRWdEyOmJ
	0pBn7rpUJvpfm1leODmC7bAgZzGaWtLoCQzLRa5SxTYo3bMRywVZhc8dC2wkJgFybyAFWP1dys2
	YXVC5SS9qk24sgFWe2yzFygndo9EzUo8cU5swZgyAfzPvkDdZwMMFCEUOkfIaMYVN9ATnn9/Uur
	PJcnEL683cdDJ45I1/3lBigimBP1zJCEKKYsqAQFjIYcI+X4zW/J0JYISDrQoXbihkI9XFyv2fz
	jKsk5UfmlKWC2mcBnkbe9x1pVtFv09mbsNVzQ+VYgq+CYTFIVnnZE6tO81dJxhGQJL9D0Bmewun
	tRlWHxlbclGkCxJTE2DLvf1LLm/GPMoR6gy3g6cSqbTdJ4K0icW9l8s+cd8giPP+w9Bxfy8Lc5r
	P+MoKTOnaR3V/ZNOaswzl5kasatlwfF5/ZsCeeuJD5PNP18AtQsHJUnrB1UIQ2+3dQlUEZ2flnu
	mN4hjXBW3L5OXKUM+uWjVRBfJqw+95aKFkuiYBkiz+Cz6pMon3EMJuzDo/JqNwDiRtawn+D9s6/
	N5A==
X-Received: by 2002:a17:90b:2550:b0:3b8:b7c8:a867 with SMTP id 98e67ed59e1d1-3b8ea025870mr8138910a91.35.1797343967301;
        Tue, 15 Dec 2026 06:12:47 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm4522258a91.1.2026.12.15.06.12.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:12:46 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v3 4/8] power: supply: bq257xx: Add SC8886/SC8886S support
Date: Tue, 15 Dec 2026 22:12:05 +0800
Message-ID: <20261215141210.617139-5-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141210.617139-1-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The SC8886 and SC8886S report a Southchip manufacturer string instead of
the TI name, and their charge voltage DAC is 12 bits at 8 mV per LSB in
bits [14:3], while the BQ25703A uses 11 bits at 16 mV per LSB.

Select the manufacturer from the device type at probe, and add the
SC8886 chip info with get/set selectors that program the charge voltage
using the finer 8 mV step. Both parts share the same charger
configuration and differ only in their manufacturer ID and OTG voltage
range.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/power/supply/bq257xx_charger.c | 68 +++++++++++++++++++++++++-
 1 file changed, 67 insertions(+), 1 deletion(-)

diff --git a/drivers/power/supply/bq257xx_charger.c b/drivers/power/supply/bq257xx_charger.c
index 569608bc0d6a..0876886a0b10 100644
--- a/drivers/power/supply/bq257xx_charger.c
+++ b/drivers/power/supply/bq257xx_charger.c
@@ -69,6 +69,7 @@ struct bq257xx_chip_info {
  * @vbat_max: maximum charge voltage (uV)
  * @ichg_max: maximum charge current (uA)
  * @vsys_min: minimum system voltage (uV)
+ * @manufacturer: charger IC manufacturer name
  */
 struct bq257xx_chg {
 	const struct bq257xx_chip_info *chip;
@@ -89,6 +90,7 @@ struct bq257xx_chg {
 	u32 vbat_max;
 	u32 ichg_max;
 	u32 vsys_min;
+	const char *manufacturer;
 };
 
 /**
@@ -494,6 +496,28 @@ static int bq25792_get_chrg_volt(struct bq257xx_chg *pdata, int *intval)
 	return ret;
 }
 
+/**
+ * sc8886_get_chrg_volt() - Get the maximum charge voltage
+ * @pdata: driver platform data
+ * @intval: maximum charge voltage value
+ *
+ * Return: Returns 0 on success or error if unable to read value.
+ */
+static int sc8886_get_chrg_volt(struct bq257xx_chg *pdata, int *intval)
+{
+	unsigned int reg;
+	int ret;
+
+	ret = regmap_read(pdata->bq->regmap, BQ25703_MAX_CHARGE_VOLT, &reg);
+	if (ret)
+		return ret;
+
+	*intval = FIELD_GET(SC8886_MAX_CHARGE_VOLT_MASK, reg) *
+		  SC8886_VBATREG_STEP_UV;
+
+	return 0;
+}
+
 /**
  * bq25703_set_chrg_volt() - Set the maximum charge voltage
  * @pdata: driver platform data
@@ -543,6 +567,25 @@ static int bq25792_set_chrg_volt(struct bq257xx_chg *pdata, int vbat)
 	return bq25792_write16(pdata, BQ25792_REG01_CHARGE_VOLTAGE_LIMIT, reg);
 }
 
+/**
+ * sc8886_set_chrg_volt() - Set the maximum charge voltage
+ * @pdata: driver platform data
+ * @vbat: voltage value to set in uV.
+ *
+ * Return: Returns 0 on success or error if an error occurs.
+ */
+static int sc8886_set_chrg_volt(struct bq257xx_chg *pdata, int vbat)
+{
+	unsigned int reg;
+	int vbat_max = pdata->vbat_max;
+
+	vbat = clamp(vbat, BQ25703_VBATREG_MIN_UV, vbat_max);
+	reg = FIELD_PREP(SC8886_MAX_CHARGE_VOLT_MASK,
+			 vbat / SC8886_VBATREG_STEP_UV);
+
+	return regmap_write(pdata->bq->regmap, BQ25703_MAX_CHARGE_VOLT, reg);
+}
+
 /**
  * bq25703_get_iindpm() - Get the maximum set input current
  * @pdata: driver platform data
@@ -962,7 +1005,7 @@ static int bq257xx_get_charger_property(struct power_supply *psy,
 		break;
 
 	case POWER_SUPPLY_PROP_MANUFACTURER:
-		val->strval = "Texas Instruments";
+		val->strval = pdata->manufacturer;
 		break;
 
 	case POWER_SUPPLY_PROP_ONLINE:
@@ -1211,6 +1254,22 @@ static const struct bq257xx_chip_info bq25792_chip_info = {
 		.bq257xx_get_min_vsys = &bq25792_get_min_vsys,
 };
 
+static const struct bq257xx_chip_info sc8886_chip_info = {
+		.default_iindpm_uA = BQ25703_IINDPM_DEFAULT_UA,
+		.bq257xx_hw_init = &bq25703_hw_init,
+		.bq257xx_hw_shutdown = &bq25703_hw_shutdown,
+		.bq257xx_get_state = &bq25703_get_state,
+		.bq257xx_get_ichg = &bq25703_get_ichg_cur,
+		.bq257xx_set_ichg = &bq25703_set_ichg_cur,
+		.bq257xx_get_vbatreg = &sc8886_get_chrg_volt,
+		.bq257xx_set_vbatreg = &sc8886_set_chrg_volt,
+		.bq257xx_get_iindpm = &bq25703_get_iindpm,
+		.bq257xx_set_iindpm = &bq25703_set_iindpm,
+		.bq257xx_get_cur = &bq25703_get_cur,
+		.bq257xx_get_vbat = &bq25703_get_vbat,
+		.bq257xx_get_min_vsys = &bq25703_get_min_vsys,
+};
+
 /**
  * bq257xx_charger_probe() - Probe routine for charger platform device
  * @pdev: platform device
@@ -1239,11 +1298,18 @@ static int bq257xx_charger_probe(struct platform_device *pdev)
 
 	switch (bq->type) {
 	case BQ25703A:
+		pdata->manufacturer = "Texas Instruments";
 		pdata->chip = &bq25703_chip_info;
 		break;
 	case BQ25792:
+		pdata->manufacturer = "Texas Instruments";
 		pdata->chip = &bq25792_chip_info;
 		break;
+	case SC8886:
+	case SC8886S:
+		pdata->manufacturer = "Southchip Semiconductor";
+		pdata->chip = &sc8886_chip_info;
+		break;
 	default:
 		return dev_err_probe(dev, -EINVAL, "Unknown chip type\n");
 	}
