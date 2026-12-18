Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607266;
	b=Q15v52s/zUViMkA+uo8TWoqMA8cnTq9bOYoErLBjgqMJhn5bdNJ21rPlPQI+hjKZ/dPS
	 bxCD7piTxW/RUe2tDklF6NubCeG8ObbBtj6SpeVuJLggiDSj4b0DSd3QfkoVVQqaioKmU
	 A8p6+aPHAuoYk32rGtnAZqRouozRfIxazSj+2AuWA9xyDu6GMqwn+cp6lWvihtbOyvuqQ
	 Fsn1eQQFhwadr42qgOvtKR+YKtzsFaAQQMm3LjtC5jJtwYzU2iHXbPPs88a8o6eTKc2hN
	 6pQOjwO5MvaZLbSsy25B9Ahx0rejogBjk66UdPhr8hDH4VU4j+SrdaHS4XrxQIMRyXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rac3vc82c6ZNFXoEuleO3kgAR2QGO3LdzDOl902ECqM=;
	b=NgB+cjPJgfkaZGCGnu3wp2U41PZ3wYO4zCK8YyEF5XbXPmlwFkGUSmHfueF9lpM/w1C/
	 Dp19e2WvheQNky615j1dxRzWgppJEzcTDegA7zUgaJIhQoYa1nYfOajgzPVBHsimgmt0b
	 KiOPFnxZWNRZ0tyhCLnzrSLE/yiC3CurgZTo2kf6LaOmjCapMQS5BITLlHv/HdI5aAmsf
	 WEuOU9zdJ1u67gWXaRmlXC3rEyJGFioALBzt87XRCzYoShM2vEa6dmOWUx7u20ZjGrJJn
	 8y7VavzkBoxWNKDu21H/39nuypH+8RVsbHP2UIbli8CIrBZ61BIsD/9RQ8++TeAG+Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AaHcM87V;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C94D606A6A3
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C94D606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AaHcM87V
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f05b465cd1so11546195ad.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:21:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607261; x=1798212061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rac3vc82c6ZNFXoEuleO3kgAR2QGO3LdzDOl902ECqM=;
        b=AaHcM87VsTr2c+gSBtPj4gt1h/u/0PUbqrmFPK0IJxSyzSlp4Q4ihTLeg8YnyBrogr
         bm/tsxZ2nJlcL3WTvJPTUzDFiVMGEy3gUgr7nuKntvHieODnlk3g0rv9e4Nq+smRHbdE
         x3rplDAmfS8vqgFC5gDwTWxH2Gm9A0WNXp2uF2JDyb6e8WMt318zGrHSxzXKJsMI59fB
         hA9PNZCpo/Brues1XDXw4ho1uRfGEDJ/g+eyWUHvpbT0LCblVV2GHd0b2hv4RZMmwE29
         icZ1KD5RbMmBpQqdogoI+jBnVTwepBvRJbhGvJqlc5rkA/TW3m9xvhkqKcrR5URoi6FE
         rE7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607261; x=1798212061;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rac3vc82c6ZNFXoEuleO3kgAR2QGO3LdzDOl902ECqM=;
        b=Dv7MvRGGKe8vJGEfzP2Mj53fkK6UobvBAu5SzFd5rLbCvNwv6Ig20s9OyL356cSYPP
         VTwnHnBGWBUV4RZ7rWkrmXaAoyHj8KbmDA5JqQsiASp9Ss8wy8UMXfjkGEGjyeQi3l4p
         dC/YbR4vUbtcigIR+oLoXivFlZzXoAvToU5mZ8NbfQ10MmpAhSil4kVtvSSfvoXlbYIQ
         UASZOBhSonqb7cGUHnOSyraCzEOS4YVwsldJ8xGyoaTxDwZrvyAftqj+a6rMAGiaZpyd
         +0LBr0MgfOpTGRyI0I+JMmhFJv8GJ312fu/nTG0AjnCo229LBBucqB/4jwK1N56zxvpF
         eO2Q==
X-Forwarded-Encrypted: i=1; AL+hErHfKAjbnb4204bEoGRV39b6Q0V606XgXMoFXMFG4aA2HQTu/Ghr0CbVvYl5JImCD3IXS+hK98xydLoQ@vger.kernel.org
X-Gm-Message-State: AB4q+uGhYQKYjePFHKOcA33RPFsjuQRjv7C/v0wa8vcebo7J6uu8ELCP
	2pvwkqs/uE6T7xMHgGkjILWUb+/9ieUcqCEYhLs2AHtCA61BqxmC9sC9
X-Gm-Gg: AZFdTZcPsMLUnS8atFGDcoFb8At8xbzkWVA8n+IVkf9kI28RxOvbK9uoCQe0/CXsVLu
	CMiUZgdauL+PFVCfzjxhkXflkvL7scYu94uLfACePgALyWHuHtRPKBYh6tEDxEM01kl54VvSOYg
	oU593Zi79QV3MywXrpg4Mk2szCOmbsJYLQGgs27PsJym3ceUUW/pi6Ar8SHVXZRZTfpzlVrF4c2
	i8PElUQuze2HAp5kgW6M8iEnI9yRAjKzb0Ooh1YtC9xrhWNlPovNws0PQjQZ6MUUTvJyhEvC37q
	sQPCLN6qhnLytWGeHxlzLuquCqPuvJzQs+LX8E8kYXfLLwc6v/RdsR/eQzb/3x5ckz+xPT1v97Y
	ykFRtIx/7mQINS0hYJUgk54rMpjHMZvEOiY1uVGEvSBSOSGJr8s2gewhzopC3nXOJsOuDqf/Vl+
	Ye4qvPrI3SrNQt3QbNMnOr0vzAImjWNuX/xzwO1wYaPgP5/NJySsgNJlFnorQXdYS9mZnb0q9XG
	cpC5/sx/GhXOGVntMdTVhYrBOHMc8AL6qCHShRiy+TeO0aKF9FDARg8FsEniIHel1S9afQh9Ji1
	j1FfwGQr7SLTmV7GBZtIhjjTNd/BYx4q5tQ4+wB9P6fCz9J4qtMydI6SDvfVr7KHV8cR9NCY5gN
	nJBitdMaxIKNqsvMbXByBVA00Zjk6HB3X9gDaB46EuuYySgvwc8w8S2LFwQMpKEaeOoa8FBud7E
	Cx
X-Received: by 2002:a17:903:36d0:b0:2f1:2761:b2d4 with SMTP id d9443c01a7336-2f5488dc906mr52994095ad.1.1797607260656;
        Fri, 18 Dec 2026 07:21:00 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm99931605ad.39.2026.12.18.07.20.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:21:00 -0800 (PST)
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
Subject: [PATCH v4 4/8] power: supply: bq257xx: Add SC8886/SC8886S support
Date: Fri, 18 Dec 2026 23:20:18 +0800
Message-ID: <20261218152022.13561-5-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218152022.13561-1-jerrysteve1101@gmail.com>
References: <20261218152022.13561-1-jerrysteve1101@gmail.com>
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
Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop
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
