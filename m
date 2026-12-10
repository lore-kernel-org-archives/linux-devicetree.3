Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914844;
	b=R7gjq0Qt6sQXAni3+L/mrcO1vxIs53aJutkzxD58Eu9AS/erN92cW+jWycp0m6hidbxi
	 lfm0FwcXsXQ5VNJzClQGITbvuLzfs0AeOgGjOoFPEtJDyaSDyLmUsPu6Mp50tSQ1AUqPP
	 NRccIwauQe9QD88zmdEbuBNYETFE69I4g1lHi+pPyJMBN0Ybon03rK0ESrZZw7cBoiyLK
	 p3HLlWJd4sUMshy0eBlHDt3ONd48WgC8KIIWa7rmaSDvv1Lq//bvMUK09pDLnCekyzFFF
	 h/D0uqG1eR9/us0L/AIQdG7jt6x897CHjH8HQARUdP/3cVYQkVLejJwHykp3v2Xc1dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IfyYNTYCd4R+tUTfm0kwF26j9N1Ixx1LFsmV6awtXuE=;
	b=u/WLhv/A8ezf3OhyH9hM502+dRbzFd1CtMDGYN1sBPyvps3mGVjUDcZouSIkB9IvJdZt
	 7fSXrTLy85vwCgqjJ7W8FCkNr286dghSK1php2qD8m4Q1gHNXrPh2ZOPfKWybWdHMboa7
	 7gBcgvQ6DBQFl0POdEYA5Qnt5hfXrGJCkbSeSt0YpTdHcC0VH/s2RIiEy3/3kknSy5pmU
	 TeWC0ucVrX7Rhu+zJIkf51qS19IwpSuFT1ejXD0VNkSt2hN8COoCcwj8XE6GIt/2mK4lO
	 y6cjpEAQhoytdhH91Q8g5v4aVssrNFixD8MtOI37yA46Oj9u9PUiDjk1MMCuZfirqoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pWlNXgap;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D633606A685
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:00:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D633606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pWlNXgap
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b83df6b9baso314809a91.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:00:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914843; x=1797519643; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IfyYNTYCd4R+tUTfm0kwF26j9N1Ixx1LFsmV6awtXuE=;
        b=pWlNXgap6rH7KGhLRET3yh/cKFZDy0EQwsa0PMGaNn3gPUDnid5ZXsvyBOBrk9LG+z
         aKmUsmso5Sl3fG1MFyR+lElYDzrxzJrOtoj8vKW4k4K51jJj6F58bU8hZBmkGx+BZesw
         LTeaSIsPEuQ8beJH8BTLiTiNtTVbDGegaanFX8Y0z2VM9jL+2soz8l2zxQ2zi70qp7Xj
         aZULThf1XQHtrR6vVsZlbv+tWbqBmSxEGoa99ej9BdcvZDphCQUq+/YsGAGvjTdE3ldq
         73f0XCcDQR8pGkYwteT243dept4OjOlj1OhYrTJtf8gDK9TUihkgN5mVO/wHmhbC7VHr
         g16w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914843; x=1797519643;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IfyYNTYCd4R+tUTfm0kwF26j9N1Ixx1LFsmV6awtXuE=;
        b=u/cpN2AavjxkVCQDvLsROpAeY2rDBGRMNcpNv37spUBM1mAW23A+cS+Ng5EClCX0yw
         SHoSSWVxgeaUBbRgBkJeFtxFMiNPzSNt78M1wtd2gjlQ3vOhSaxxCiZAbMip1VpZ4qGx
         xK95GsNWK1c23IjAZj/15n3OjZfSkaA8iYA0sjg1Qf+vBgmnta4vGxIAktWwEgIxC/0W
         R4S6adFbNabUyjiUwDHgdcpRfhkbiwTQBTgSEAyVlVPlH4gi7S2qXsgJgBXVrSigAw9i
         UhVqncWiytTAgJcAO6JtlHO2c/14OZNoajBox7djNrzzByz3BWhDKoMbb1w8Nmb1qtqA
         lfLg==
X-Forwarded-Encrypted: i=1; AL+hErE8w+chkTlLiaocNoicIf2dhGQkBJk33PxZbfgz5yjZ/B7X1/sx73b3GooH5trdzSD83sBagb2Y5ujZ@vger.kernel.org
X-Gm-Message-State: AB4q+uF2L7r+XAdGHeRAxHipwa46CsZQQ2q7Uje/AxX0ctcW4Z8biGif
	ulqCmewMPVXlQqvEw5lejNj0jiHSlEh6pzCOAjpT+dmer9PUH4NXijEO
X-Gm-Gg: AZFdTZcjZDmqBhisk7s2y4A2P/iieWYyuJpIv62SaT6mRXFZRL1msBzoj3QdMhJ0Sow
	kXzbWJR6M4Sq9lh+NbJ1RrdmVeqX3WkYiKqOrW91QT2il3+MmEhmIRFPb0TsQ/OmIwfSq6p7ZjS
	qfcLUHnM6cWAEgJhquZ/93btq3iNjF/lK8nt8/Iuv9b4gGzAjHsNAApWM35dW917KPT5JY+Ew6j
	F60InmO1J+CU0CwQh2k48XUSDXDo2L6mVrw2dSNm920Pykq8ltarOQ2bNt9XvK6RO/UgGngeZvO
	Ar0FxIzFAmcVe67hpjuGfHyIti/MOesJvYPyZZOfr/y0Sf/Jk1hEMHwRNG0A4o/P6gDQp7WiD2U
	DXeTmYQWB+MpuayBrzkYEkG9NpofuK7cB94sHFjqFFV3KZLnaf13VmUAcc3QWjC9GRl5JBCfwJK
	uqmmQA3cmZJXaWH/zk7Q58DXo/znBUiH5GSxjEl3pTNDwQo/MWMwQsM0eIOwdNF3SuKnxqcyfRa
	quVXK6zWPtHuehYkh5fcRpphVV5lua8+z8GVcOy9V8k3uQOooLLciZqciG4I/7oRx/MgnBYeYx9
	hHGcXZSXqzZNp2db2/xlfUQJQHNv3d61OmnYP6uE97mCZ7jO3yUSeHeBK2u8tLtdHUFHjGxA8H3
	ncFB6xnw2DsD3OwDLWsM=
X-Received: by 2002:a17:90a:c2c5:b0:3b4:1926:9e96 with SMTP id 98e67ed59e1d1-3b86f32e18emr6476305a91.35.1796914843030;
        Thu, 10 Dec 2026 07:00:43 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm3782502a91.6.2026.12.10.07.00.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:00:42 -0800 (PST)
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
Subject: [PATCH v2 5/8] regulator: bq257xx: Add SC8886S OTG voltage range support
Date: Thu, 10 Dec 2026 23:00:00 +0800
Message-ID: <20261210150003.853955-6-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210150003.853955-1-jerrysteve1101@gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com>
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

The SC8886S OTG voltage DAC is 12 bits at 8 mV per LSB in bits [13:2],
with a DC offset selected by the OTG_RANGE_LOW bit (ChargeOption3[2]):
3.00-22.72 V at a 0 V offset with the bit set, or 4.28-24.00 V at a
1.28 V offset with it cleared. The BQ25703A supports a single
4480-20800 mV range instead.

Add a two-range voltage getter and a selector-based setter, plus a
matching regulator description.

The setter keeps the current range while the requested voltage fits in
it, and orders the range and DAC writes so the intermediate output stays
below the target. The two registers are written separately, so a range
change while OTG is enabled would otherwise step the output by the
1.28 V offset. Restore the first write if the second one fails.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/regulator/bq257xx-regulator.c | 176 +++++++++++++++++++++++++-
 1 file changed, 175 insertions(+), 1 deletion(-)

diff --git a/drivers/regulator/bq257xx-regulator.c b/drivers/regulator/bq257xx-regulator.c
index 02221a822471..aa5ebe3750c9 100644
--- a/drivers/regulator/bq257xx-regulator.c
+++ b/drivers/regulator/bq257xx-regulator.c
@@ -73,6 +73,140 @@ static int bq25703_vbus_disable(struct regulator_dev *rdev)
 	return regulator_disable_regmap(rdev);
 }
 
+/*
+ * The SC8886S OTG voltage DAC has an extra range-select bit: depending on
+ * it, the programmed value either maps directly to the output voltage or is
+ * offset by a fixed DC voltage. The setter translates the regulator selector
+ * to the DAC field; the getter returns the actual output voltage.
+ */
+static int sc8886s_vbus_get_voltage(struct regulator_dev *rdev)
+{
+	struct regmap *regmap = rdev_get_regmap(rdev);
+	unsigned int field, option3;
+	int ret;
+
+	ret = regmap_read(regmap, BQ25703_OTG_VOLT, &field);
+	if (ret)
+		return ret;
+	field = FIELD_GET(SC8886S_OTG_VOLT_MASK, field);
+
+	ret = regmap_read(regmap, BQ25703_CHARGE_OPTION_3, &option3);
+	if (ret)
+		return ret;
+
+	/*
+	 * The low range stores the voltage directly in DAC steps; the high
+	 * range stores it relative to the fixed offset.
+	 */
+	if (option3 & SC8886S_OTG_RANGE_LOW)
+		return field * SC8886S_OTG_VOLT_STEP_UV;
+
+	return SC8886S_OTG_VOLT_OFFSET_UV +
+	       field * SC8886S_OTG_VOLT_STEP_UV;
+}
+
+static int sc8886s_vbus_set_voltage_sel(struct regulator_dev *rdev,
+					unsigned int sel)
+{
+	struct regmap *regmap = rdev_get_regmap(rdev);
+	unsigned int vout_mv, option3, old_field, field;
+	bool low_range, new_low_range;
+	int ret;
+
+	vout_mv = SC8886S_OTG_VOLT_MIN_UV / 1000 +
+		  sel * (SC8886S_OTG_VOLT_STEP_UV / 1000);
+
+	ret = regmap_read(regmap, BQ25703_CHARGE_OPTION_3, &option3);
+	if (ret)
+		return ret;
+	ret = regmap_read(regmap, BQ25703_OTG_VOLT, &old_field);
+	if (ret)
+		return ret;
+	old_field = FIELD_GET(SC8886S_OTG_VOLT_MASK, old_field);
+	low_range = !!(option3 & SC8886S_OTG_RANGE_LOW);
+
+	/*
+	 * Keep the current range whenever it can produce the requested
+	 * voltage: the ranges overlap between SC8886S_OTG_VOLT_MIN_UV +
+	 * SC8886S_OTG_VOLT_OFFSET_UV and SC8886S_OTG_VOLT_LOW_MAX_UV, and
+	 * changing the range while OTG is enabled makes the output jump by
+	 * the SC8886S_OTG_VOLT_OFFSET_UV offset.
+	 */
+	if (vout_mv > SC8886S_OTG_VOLT_LOW_MAX_UV / 1000)
+		new_low_range = false;
+	else if (vout_mv < (SC8886S_OTG_VOLT_MIN_UV +
+			    SC8886S_OTG_VOLT_OFFSET_UV) / 1000)
+		new_low_range = true;
+	else
+		new_low_range = low_range;
+
+	if (new_low_range)
+		field = vout_mv / (SC8886S_OTG_VOLT_STEP_UV / 1000);
+	else
+		field = (vout_mv - SC8886S_OTG_VOLT_OFFSET_UV / 1000) /
+			(SC8886S_OTG_VOLT_STEP_UV / 1000);
+
+	if (new_low_range == low_range) {
+		if (field == old_field)
+			return 0;
+
+		return regmap_update_bits(regmap, BQ25703_OTG_VOLT,
+					  SC8886S_OTG_VOLT_MASK,
+					  FIELD_PREP(SC8886S_OTG_VOLT_MASK,
+						     field));
+	}
+
+	if (!new_low_range) {
+		/*
+		 * Moving to the high range: write the DAC first so the
+		 * intermediate voltage is below the target instead of adding
+		 * the offset to the old value.
+		 */
+		ret = regmap_update_bits(regmap, BQ25703_OTG_VOLT,
+					 SC8886S_OTG_VOLT_MASK,
+					 FIELD_PREP(SC8886S_OTG_VOLT_MASK,
+						    field));
+		if (ret)
+			return ret;
+
+		ret = regmap_update_bits(regmap, BQ25703_CHARGE_OPTION_3,
+					 SC8886S_OTG_RANGE_LOW, 0);
+		if (ret)
+			goto restore_field;
+
+		return 0;
+	}
+
+	/*
+	 * Moving to the low range: change the range bit first so the
+	 * intermediate voltage is below the target as well.
+	 */
+	ret = regmap_update_bits(regmap, BQ25703_CHARGE_OPTION_3,
+				 SC8886S_OTG_RANGE_LOW,
+				 SC8886S_OTG_RANGE_LOW);
+	if (ret)
+		return ret;
+
+	ret = regmap_update_bits(regmap, BQ25703_OTG_VOLT,
+				 SC8886S_OTG_VOLT_MASK,
+				 FIELD_PREP(SC8886S_OTG_VOLT_MASK, field));
+	if (ret)
+		goto restore_range;
+
+	return 0;
+
+restore_range:
+	regmap_update_bits(regmap, BQ25703_CHARGE_OPTION_3,
+			   SC8886S_OTG_RANGE_LOW, 0);
+	return ret;
+
+restore_field:
+	regmap_update_bits(regmap, BQ25703_OTG_VOLT,
+			   SC8886S_OTG_VOLT_MASK,
+			   FIELD_PREP(SC8886S_OTG_VOLT_MASK, old_field));
+	return ret;
+}
+
 static const struct regulator_ops bq25703_vbus_ops = {
 	.enable = bq25703_vbus_enable,
 	.disable = bq25703_vbus_disable,
@@ -102,6 +236,35 @@ static const struct regulator_desc bq25703_vbus_desc = {
 	.vsel_mask = BQ25703_OTG_VOLT_MASK,
 };
 
+static const struct regulator_ops sc8886s_vbus_ops = {
+	.enable = bq25703_vbus_enable,
+	.disable = bq25703_vbus_disable,
+	.is_enabled = regulator_is_enabled_regmap,
+	.list_voltage = regulator_list_voltage_linear,
+	.get_voltage = sc8886s_vbus_get_voltage,
+	.set_voltage_sel = sc8886s_vbus_set_voltage_sel,
+	.get_current_limit = bq25703_vbus_get_cur_limit,
+	.set_current_limit = bq25703_vbus_set_cur_limit,
+};
+
+static const struct regulator_desc sc8886s_vbus_desc = {
+	.name = "vbus",
+	.of_match = of_match_ptr("vbus"),
+	.regulators_node = of_match_ptr("regulators"),
+	.type = REGULATOR_VOLTAGE,
+	.owner = THIS_MODULE,
+	.ops = &sc8886s_vbus_ops,
+	.min_uV = SC8886S_OTG_VOLT_MIN_UV,
+	.uV_step = SC8886S_OTG_VOLT_STEP_UV,
+	.n_voltages = SC8886S_OTG_VOLT_NUM_VOLT,
+	.enable_mask = BQ25703_EN_OTG_MASK,
+	.enable_reg = BQ25703_CHARGE_OPTION_3,
+	.enable_val = BQ25703_EN_OTG_MASK,
+	.disable_val = 0,
+	.vsel_reg = BQ25703_OTG_VOLT,
+	.vsel_mask = SC8886S_OTG_VOLT_MASK,
+};
+
 /* Get optional GPIO for OTG regulator enable. */
 static void bq257xx_reg_dt_parse_gpio(struct platform_device *pdev)
 {
@@ -142,6 +305,7 @@ static void bq257xx_reg_dt_parse_gpio(struct platform_device *pdev)
 static int bq257xx_regulator_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
+	struct bq257xx_device *bq = dev_get_drvdata(pdev->dev.parent);
 	struct bq257xx_reg_data *pdata;
 	struct regulator_config cfg = {};
 
@@ -151,7 +315,17 @@ static int bq257xx_regulator_probe(struct platform_device *pdev)
 	if (!pdata)
 		return -ENOMEM;
 
-	pdata->desc = bq25703_vbus_desc;
+	switch (bq->type) {
+	case BQ25703A:
+	case BQ25792:
+		pdata->desc = bq25703_vbus_desc;
+		break;
+	case SC8886S:
+		pdata->desc = sc8886s_vbus_desc;
+		break;
+	default:
+		return dev_err_probe(dev, -EINVAL, "Unknown chip type\n");
+	}
 
 	platform_set_drvdata(pdev, pdata);
 	bq257xx_reg_dt_parse_gpio(pdev);
