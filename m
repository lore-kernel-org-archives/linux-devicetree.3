Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742135;
	b=v/V8R+ymWfca9EcdG5O/JyGh/SP4xEynX4fQQXcbdfVXLLnmvob9rTcF5M03b0/9ssiK
	 0YbnmKzJkle6vwau2yGwRgoteUVKBHX73dep/zXCqKWt6cMwX//v/wUWP1a7rE1SJnjB1
	 8+0yQ5E+aqAZpkDL/s2uezdwiUj2nn06/aZXU2kgFZ8WJBs6sIYIaZ47y5hvnmI1d0Q5c
	 44Uyevb2eKlaA97se1FaUq7uyf+aIuDp2o7bugoIk4yIjSkf4NENECfnoS7IXa/WQMebA
	 cGBDS0xvblDnPUwxZYIYFD9BGZ+vQbUwngk3A4zGY+JcPbp6irITnYT38zj9lWVE1Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tEJZIQB1zYy4JnkTmWScVbwSXHVlMh2Cr77h9W3qWP4=;
	b=Mz5jDXzF6k+GIt5We9LTbUkcRgTLBW9SA1kLnbSmO5xwYl7ZNy2Rws4kXvCd5i4pId4+
	 n1jLOLFKLJQyGnv9vJLvqB9IEG4FR0urhDJuZLsB5/5yiW/38KPf2M2rMlgGPo4YrBDoC
	 8FzTlb4ZSbuSZegewMGjJGHXXLKgaWlwLtTKJKAXWWTm/ZS9/IMin2Zk6R01H59r8zzNu
	 d+vtIiZTWVxwTQqng3oivG578zFkHFGUqvNMEzt5mrYUuz0Yk7EfmXkIJZ+Abisl9bYyo
	 KpkYyqYIo+SZuU7ePJP4x21k2QUTXDx3rMRI5jnHHhSEpJESfWy4woW32jRtUoWhVjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JIxlOn0r;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC5C2606A68D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 15:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC5C2606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JIxlOn0r
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e0fb8ca55aso1500085b3a.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 07:02:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742134; x=1797346934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tEJZIQB1zYy4JnkTmWScVbwSXHVlMh2Cr77h9W3qWP4=;
        b=JIxlOn0rpVhyll67HGkmaCnFrZqpznibaos0MqTjPet/nIca60zEXb4IJT599RBFZQ
         wAl4sY/wO8FpjstMCuiPvwV+oe3ANHGDCHXKgdUSAMtDHD7vdmuby1PsYeddpaxcUJ3J
         hIZXZGgv95d7KToa5lTrr+2OmdKwS0cJZ3unYUvLMR/dofdENPOwavB4L9Fcjm6wFelu
         CyCbhojKh0ehKjAuU52YZrDlwfN1zcezce/IOuSXGLbAHpwQWZL4q3FVxRsuxTbXZujr
         wehL4E1ixZz6U+Smstv0jfOHs9lXT8FisZptFkNMxZIyo4DsDFL0UgW4rRPxh749V8fe
         Nviw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742134; x=1797346934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tEJZIQB1zYy4JnkTmWScVbwSXHVlMh2Cr77h9W3qWP4=;
        b=ZASE4qS7wLcpbNijTjYXZbG0capSBGj5WHN/yTJEkAm+QEfG94ki2dEiLxXTjL47W6
         EoFS+8tCYHVRvtzu/ZPkqzS7OBnUoleyfLx2qTa/acfnQzLqB7Y4B+Wh3qyWk+GsKGyo
         BxQUMzVB6LvIJ261gkmDQT8kq2zEE5vMMMbK0IpJV8lZLWqWOsAlIGWXPHXtVRm4RoWn
         79TqxSVsG8OLmbFKyQeBH8D3vZxnYZjdyi0U+mDdlvmA1niZYtnLTnhb6TlV909PoBId
         XjAH1UJ9NLZKFTZJpH8QL8xeweqVQu54iyvztJyuVdrRw7ZjZSJkwKt8Y6aX+7vzRIJE
         4R8Q==
X-Forwarded-Encrypted: i=1; AL+hErHvLZlC+B7YYuLr9yTL55x9zg6zp733NbBjbVsZDU1ZAn/NG3TDi2TBpeJRf387x7XGMUpjpv6Zlk+1@vger.kernel.org
X-Gm-Message-State: APuU4Z8EluS2E0BvRIfF6c2CydHESk7n31BGh9M6PoOYvwoP8T6t9CDM
	WjUukli+zY9ZGOrzY1Dr0Bdc1fGZU2lDBwy/pL9knLSrCXlbFe4jfYC4
X-Gm-Gg: AZFdTZdlur+dBBboBOxTv3xhTcErRiWG4KiRRilh+A0EynNWpIpR++QPwkgYMSHqTHi
	tAmdOgW+tjEOJsd3iLGrGxOO6GbyRbVdxpoPToR724rBlHBgxrFtsB+bZh83+QpJ4WZFeAvrNsO
	RREUsdIOmIcVuZO81x65b1uLYpwwdYBHf3ALC0FaqO7/S+hojs0jhbJ9FJ/Rh4kwewPSPZGTkaQ
	z9+5QpwM9Zo5+Xv2d69ERyFKpPhxugcok59adTLbIYn+Y+FJ8a4avXnG6PzbgK8QoSWnx+etUs3
	BIZZ/8rtpI74kYiLS0U2KKhALKeZTAPi9srEGjtSODrSrlGAQ1sN0vmaM7TPjwfbW81UFH9WtyL
	9u+PY80uOVJM8twV7lXX8vGBD5wx8gyRVlZZ62Rbevgm7pxwHPQCbNrDHLIZGhkfHp5CSYM55JD
	8F1wcjmXu5R+/x975PLwn3IjHwpaRM3Ghfhf+KwwERUPnt6T6M8cN28SQnnpsAMIxIp9J7ATnoA
	zjHKcqRtcX8KWSYOwfFg4Cdb3spNNY1JRVzO9EIwypm6r2SaHXoqXWUGDBNf59S5PUIdNVfrnfU
	KRVihJpzRWqUi+05vC1I05UjogzmMnjAZ3AVBxKJq5RMPKBLTnCdZ0xYGelosQsRFIzDm14MFI5
	Dub2bTWKkRkKGbckZvA==
X-Received: by 2002:aa7:8892:0:b0:8e0:91dc:994c with SMTP id d2e1a72fcca58-8e091dc9b1fmr8626937b3a.22.1796742134138;
        Tue, 08 Dec 2026 07:02:14 -0800 (PST)
Received: from arch.localdomain (ec2-18-167-237-78.ap-east-1.compute.amazonaws.com. [18.167.237.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f10994asm8117784b3a.7.2026.12.08.07.02.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:02:13 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 4/8] power: supply: bq257xx: Add SC8886S support
Date: Tue,  8 Dec 2026 23:01:42 +0800
Message-ID: <20261208150146.591931-5-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208150146.591931-1-jerrysteve1101@gmail.com>
References: <20261208150146.591931-1-jerrysteve1101@gmail.com>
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

The SC8886S reports a Southchip manufacturer string instead of the TI
name, and its charge voltage DAC is 12 bits at 8 mV per LSB in bits
[14:3], while the BQ25703A uses 11 bits at 16 mV per LSB.

Select the manufacturer from the device type at probe, and add the
SC8886S chip info with get/set selectors that program the charge voltage
using the finer 8 mV step.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/power/supply/bq257xx_charger.c | 67 +++++++++++++++++++++++++-
 1 file changed, 66 insertions(+), 1 deletion(-)

diff --git a/drivers/power/supply/bq257xx_charger.c b/drivers/power/supply/bq257xx_charger.c
index 36e675237f97..373e1c8dccb1 100644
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
+ * sc8886s_get_chrg_volt() - Get the maximum charge voltage
+ * @pdata: driver platform data
+ * @intval: maximum charge voltage value
+ *
+ * Return: Returns 0 on success or error if unable to read value.
+ */
+static int sc8886s_get_chrg_volt(struct bq257xx_chg *pdata, int *intval)
+{
+	unsigned int reg;
+	int ret;
+
+	ret = regmap_read(pdata->bq->regmap, BQ25703_MAX_CHARGE_VOLT, &reg);
+	if (ret)
+		return ret;
+
+	*intval = FIELD_GET(SC8886S_MAX_CHARGE_VOLT_MASK, reg) *
+		  SC8886S_VBATREG_STEP_UV;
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
+ * sc8886s_set_chrg_volt() - Set the maximum charge voltage
+ * @pdata: driver platform data
+ * @vbat: voltage value to set in uV.
+ *
+ * Return: Returns 0 on success or error if an error occurs.
+ */
+static int sc8886s_set_chrg_volt(struct bq257xx_chg *pdata, int vbat)
+{
+	unsigned int reg;
+	int vbat_max = pdata->vbat_max;
+
+	vbat = clamp(vbat, BQ25703_VBATREG_MIN_UV, vbat_max);
+	reg = FIELD_PREP(SC8886S_MAX_CHARGE_VOLT_MASK,
+			 vbat / SC8886S_VBATREG_STEP_UV);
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
 
+static const struct bq257xx_chip_info sc8886s_chip_info = {
+		.default_iindpm_uA = BQ25703_IINDPM_DEFAULT_UA,
+		.bq257xx_hw_init = &bq25703_hw_init,
+		.bq257xx_hw_shutdown = &bq25703_hw_shutdown,
+		.bq257xx_get_state = &bq25703_get_state,
+		.bq257xx_get_ichg = &bq25703_get_ichg_cur,
+		.bq257xx_set_ichg = &bq25703_set_ichg_cur,
+		.bq257xx_get_vbatreg = &sc8886s_get_chrg_volt,
+		.bq257xx_set_vbatreg = &sc8886s_set_chrg_volt,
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
@@ -1239,11 +1298,17 @@ static int bq257xx_charger_probe(struct platform_device *pdev)
 
 	switch (bq->type) {
 	case BQ25703A:
+		pdata->manufacturer = "Texas Instruments";
 		pdata->chip = &bq25703_chip_info;
 		break;
 	case BQ25792:
+		pdata->manufacturer = "Texas Instruments";
 		pdata->chip = &bq25792_chip_info;
 		break;
+	case SC8886S:
+		pdata->manufacturer = "Southchip Semiconductor";
+		pdata->chip = &sc8886s_chip_info;
+		break;
 	default:
 		return dev_err_probe(dev, -EINVAL, "Unknown chip type\n");
 	}
