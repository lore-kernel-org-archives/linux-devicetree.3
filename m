Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607266;
	b=jYcOr/UhRkqKrmSWYpDsM+KiAoaBSj6HKhbqbRDP13Qrpdm+2LyztW/bJQ05GPn2LYXv
	 Mq5CSMnMdJG3DSmD2C2WsZg/ucDajzeO+2YljZaX5rHBpPMssTljTHFgi5P41nNC6QSF+
	 wKryQ6Wev7HjzMgNI4VjRrdQazgRp9fdcS8BvEE10V5SOgXVNdoPpHglYQQw+pwT323TT
	 Ayta+rykoCx1xi3o7iCfu22a5TNDLO+RXb/Mfb63oOM+KPCoA6sE0/4U6xxsxqwQhOxEU
	 /k4mOb7Z6tXq9l3aKbK9f7Eb57R50s3a4trTA4DNkHz76HzrSlmFqn5AUIVbSCsBL3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WFQUDe40SvbAwDFONOFvurzgx66b9r2CS8c5AHPQz2o=;
	b=ePdiswDa1kEQdGOs+bdA/H/U/OIG2bsKflUZ9MrPAx/IZ/mMPBkLp15ve76khMh5eYO4
	 tlR1jct29gw3Y6+eYesUkil8QQ8OZ7v/ENW2JCwveJZsPKm9iT/nUJkBpUK9YT0Dn972h
	 P37GbtrstAVvsMNkzJlIrGNPHMaBi1Ct7wqjWGqhgRkm8T+PZQwQQQHGf/l/uYlNzr20F
	 p2U3QPMeWWffGkNB5Dwaudn7ndXK2nRoquWPP7Iukpltdrwyd3jkkN2N9Go5D5OudBjlr
	 uvyj9EFCDTCpZVSORUXgApzQLLIHeJWibk2PNgy9OqzyHjMRSABua8Z0EjpTs24J9Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8UgHADS;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31222606A689
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:21:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31222606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8UgHADS
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1b324c772so1157657a12.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:21:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607265; x=1798212065; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WFQUDe40SvbAwDFONOFvurzgx66b9r2CS8c5AHPQz2o=;
        b=p8UgHADS3/6S7Emn1Ws4vYc6DGf+tyop2cchv0WT/4u08tiK1Tc2dkpA3wsswdCpnG
         I2pOF9rm9LIMTy6vLmOX8BZ4nWwD6ihCp248/1nt6uBK8XsSh84JX4rsqQt+EGvVGorX
         UiAgSnT/VeCjKzlb2TaRy+GNMrjnv2cRPzBn2DKUe03otdkzWPNXCrHY65qCXtIYNW2u
         2LMQA0eJPUOQ1xuZF8O9v8/m6t3UW0LgMTyR1HlSkeiJLQ4aRxNZnHyjWMvW/tck/rdd
         OXjuos3P+7ACeixc+n4UNJCa7e1jfNlh9IVpMA8EhbEh8nLVTJFtjAXfo9zKqW3WxLlr
         livg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607265; x=1798212065;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WFQUDe40SvbAwDFONOFvurzgx66b9r2CS8c5AHPQz2o=;
        b=te2omaXfC0z/eqDE98DAQsiR/WBDDTP1qzzg9GcG0uL80K+ZJqCyFQfKD/bru9qEVV
         WS8VC61/61In6GQPemjF1tmvTv0JiE97Fv+SxsENm6bdDnf4aHtP8jo+QKNswXjT7/g0
         JgrUwJg4NIDDqq2wpxIsMQNdlgrWjVKbrSrVy4qBK5On1rifYNK85bB3g3Z/Dqi7uck9
         YcXg9kQM1GBTyoJeos4VpK+PjwmIQqC2fV/HLOrrT2XH8PHJwnfcIBbOCgS7LlzfgPej
         HC92oYbNf/K41pW1tfYuxxLPsmdDa1i+jFEWCtBYL/REImAr7Q0rfceg3v8IOIWN8eFd
         crgw==
X-Forwarded-Encrypted: i=1; AL+hErGNLbhpMGdStKWT75zAD9SIx4RYlbx5RMESXu5Qe22ntLjF8o/JTjniOYFRqpW7ZFKewPXhnFiGm32l@vger.kernel.org
X-Gm-Message-State: AB4q+uF52XofLMcKI6v3JW21RgjRgYaTcsITEVZy2maa9VBZPxX1HyBF
	CfyiCf6vJfwHLg9Xks7rDYqLiaHO5chsarv1bEsXwLJJWMYzVRJ98LOj
X-Gm-Gg: AZFdTZf2GXxCLLFn+2+YxQl9KwnJkyddV2axCDaDA3VooVxcxW2GXhBDy32UpTbTyeQ
	IMxjt7OwPVeUEi/bUKzwaWECY4Mx/PNsh0hF+Q2CR48y3jvd4vG2o8a4999Kk+/niRGE7Napxnn
	e1vlcx7Jd153jwtzchV7WhA/Z9cI6GMvuyBUmGtK1m+NLIwzjTvpoYsMXlHGMaYbVAftIqKrLZ9
	z335W7YtvCvn4cNKj1DmIqNXxkcv/0mS4NwNxtzf/27piGhBp8iACxz1+W36IuQseEf0TO+WWTV
	DywW5r0IS2GfiEGhReje+JDJfshxOEXds9YbvAy32UJtMJGAce1XWbVTPubBI1ywM2bsjIGYTRS
	4D9BfEogG6JGVzq9y/Qq9saGSq5Rum20PzMD6DF750rrej9WuTR2Yu4HTxxr8iSQOwpkt8noMrv
	GhaVdqVAgZnCSiZE9GX5feppzM6+NyTswifW0fsVXOxMKbhQS+KmdfDO82u5CvJo0GAslBsP3md
	yLV7zNC4Uz2Xf/zc9XbEwb1TbxEsxAdixQq023AkPRXVDuNuaiB47QnEEUX3Ppj8YOCe3fUa1SI
	IFgD7U9Y8DN0BBVkEK9ClXsyq79TPfpAGxKa3Z3fblB1RoOwoy5tnEdJ/2tMGfQHpbsVlDN9z+K
	WM/8J5uhb1h2drboAi9WqvRuTCzJ8q1MVQToIP5gfq8loDFewSXJLNHXSrgwxfIz/0PdkcoK/Qh
	g=
X-Received: by 2002:a17:902:e551:b0:2f0:4e5d:ff9a with SMTP id d9443c01a7336-2f5492c0588mr50521415ad.55.1797607265342;
        Fri, 18 Dec 2026 07:21:05 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm99931605ad.39.2026.12.18.07.21.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:21:04 -0800 (PST)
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
Subject: [PATCH v4 5/8] regulator: bq257xx: Add SC8886/SC8886S OTG voltage range support
Date: Fri, 18 Dec 2026 23:20:19 +0800
Message-ID: <20261218152022.13561-6-jerrysteve1101@gmail.com>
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

The SC8886 OTG voltage DAC is 12 bits at 8 mV per LSB in bits [13:2],
with a DC offset selected by the OTG_RANGE_LOW bit (ChargeOption3[2]):
3.00-19.52 V at a 0 V offset with the bit set, or 4.28-20.80 V at a
1.28 V offset with it cleared. The SC8886S uses the same DAC with wider
ranges: 3.00-22.72 V and 4.28-24.00 V. The BQ25703A supports a single
4480-20800 mV range instead.

Add a two-range voltage getter and a selector-based setter, plus a
matching regulator description for each part. The hardware ignores
out-of-range DAC commands, including the 0x00 reset value, so the getter
returns -ENOTRECOVERABLE for such codes to let the core program the DT
constraints at probe.

The setter keeps the current range while the requested voltage fits in
it, and orders the range and DAC writes so the intermediate output is
1.28 V below the old output when moving to the low range, or 1.28 V
below the new target when moving to the high range, avoiding overshoot.
The two registers are written separately, so a range change while OTG is
enabled would otherwise step the output by the 1.28 V offset. Restore
the first write if the second one fails.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/regulator/bq257xx-regulator.c | 214 +++++++++++++++++++++++++-
 1 file changed, 213 insertions(+), 1 deletion(-)

diff --git a/drivers/regulator/bq257xx-regulator.c b/drivers/regulator/bq257xx-regulator.c
index 577b277efd7f..a1876a355aa6 100644
--- a/drivers/regulator/bq257xx-regulator.c
+++ b/drivers/regulator/bq257xx-regulator.c
@@ -18,6 +18,8 @@ struct bq257xx_reg_data {
 	struct regulator_dev *bq257xx_reg;
 	struct gpio_desc *otg_en_gpio;
 	struct regulator_desc desc;
+	/* Highest voltage the OTG low range can produce */
+	unsigned int otg_low_max_uv;
 };
 
 static int bq25703_vbus_get_cur_limit(struct regulator_dev *rdev)
@@ -73,6 +75,153 @@ static int bq25703_vbus_disable(struct regulator_dev *rdev)
 	return regulator_disable_regmap(rdev);
 }
 
+/*
+ * The SC8886/SC8886S OTG voltage DAC has an extra range-select bit:
+ * depending on it, the programmed value either maps directly to the output
+ * voltage or is offset by a fixed DC voltage. The setter translates the
+ * regulator selector to the DAC field; the getter returns the actual output
+ * voltage.
+ */
+static int sc8886_vbus_get_voltage(struct regulator_dev *rdev)
+{
+	struct bq257xx_reg_data *pdata = rdev_get_drvdata(rdev);
+	struct regmap *regmap = rdev_get_regmap(rdev);
+	unsigned int field, option3;
+	int ret;
+
+	ret = regmap_read(regmap, BQ25703_OTG_VOLT, &field);
+	if (ret)
+		return ret;
+	field = FIELD_GET(SC8886_OTG_VOLT_MASK, field);
+
+	/*
+	 * The hardware ignores out-of-range DAC commands, including the
+	 * 0x00 reset value. Both ranges use the same valid field window
+	 * because the offset shifts the output voltage, not the code range.
+	 */
+	if (field < SC8886_OTG_VOLT_MIN_UV / SC8886_OTG_VOLT_STEP_UV ||
+	    field > pdata->otg_low_max_uv / SC8886_OTG_VOLT_STEP_UV)
+		return -ENOTRECOVERABLE;
+
+	ret = regmap_read(regmap, BQ25703_CHARGE_OPTION_3, &option3);
+	if (ret)
+		return ret;
+
+	/*
+	 * The low range stores the voltage directly in DAC steps; the high
+	 * range stores it relative to the fixed offset.
+	 */
+	if (option3 & SC8886_OTG_RANGE_LOW)
+		return field * SC8886_OTG_VOLT_STEP_UV;
+
+	return SC8886_OTG_VOLT_OFFSET_UV +
+	       field * SC8886_OTG_VOLT_STEP_UV;
+}
+
+static int sc8886_vbus_set_voltage_sel(struct regulator_dev *rdev,
+				       unsigned int sel)
+{
+	struct bq257xx_reg_data *pdata = rdev_get_drvdata(rdev);
+	struct regmap *regmap = rdev_get_regmap(rdev);
+	unsigned int vout_mv, option3, old_field, field;
+	bool low_range, new_low_range;
+	int ret;
+
+	vout_mv = SC8886_OTG_VOLT_MIN_UV / 1000 +
+		  sel * (SC8886_OTG_VOLT_STEP_UV / 1000);
+
+	ret = regmap_read(regmap, BQ25703_CHARGE_OPTION_3, &option3);
+	if (ret)
+		return ret;
+	ret = regmap_read(regmap, BQ25703_OTG_VOLT, &old_field);
+	if (ret)
+		return ret;
+	old_field = FIELD_GET(SC8886_OTG_VOLT_MASK, old_field);
+	low_range = !!(option3 & SC8886_OTG_RANGE_LOW);
+
+	/*
+	 * Keep the current range whenever it can produce the requested
+	 * voltage: the ranges overlap between SC8886_OTG_VOLT_MIN_UV +
+	 * SC8886_OTG_VOLT_OFFSET_UV and the low range maximum, and changing
+	 * the range while OTG is enabled makes the output jump by the
+	 * SC8886_OTG_VOLT_OFFSET_UV offset.
+	 */
+	if (vout_mv > pdata->otg_low_max_uv / 1000)
+		new_low_range = false;
+	else if (vout_mv < (SC8886_OTG_VOLT_MIN_UV +
+			    SC8886_OTG_VOLT_OFFSET_UV) / 1000)
+		new_low_range = true;
+	else
+		new_low_range = low_range;
+
+	if (new_low_range)
+		field = vout_mv / (SC8886_OTG_VOLT_STEP_UV / 1000);
+	else
+		field = (vout_mv - SC8886_OTG_VOLT_OFFSET_UV / 1000) /
+			(SC8886_OTG_VOLT_STEP_UV / 1000);
+
+	if (new_low_range == low_range) {
+		if (field == old_field)
+			return 0;
+
+		return regmap_update_bits(regmap, BQ25703_OTG_VOLT,
+					  SC8886_OTG_VOLT_MASK,
+					  FIELD_PREP(SC8886_OTG_VOLT_MASK,
+						     field));
+	}
+
+	if (!new_low_range) {
+		/*
+		 * Moving to the high range: write the DAC first so the
+		 * intermediate voltage is 1.28 V below the target instead of
+		 * 1.28 V above the old output.
+		 */
+		ret = regmap_update_bits(regmap, BQ25703_OTG_VOLT,
+					 SC8886_OTG_VOLT_MASK,
+					 FIELD_PREP(SC8886_OTG_VOLT_MASK,
+						    field));
+		if (ret)
+			return ret;
+
+		ret = regmap_update_bits(regmap, BQ25703_CHARGE_OPTION_3,
+					 SC8886_OTG_RANGE_LOW, 0);
+		if (ret)
+			goto restore_field;
+
+		return 0;
+	}
+
+	/*
+	 * Moving to the low range: change the range bit first so the
+	 * intermediate voltage is 1.28 V below the old output instead of
+	 * 1.28 V above the target.
+	 */
+	ret = regmap_update_bits(regmap, BQ25703_CHARGE_OPTION_3,
+				 SC8886_OTG_RANGE_LOW,
+				 SC8886_OTG_RANGE_LOW);
+	if (ret)
+		return ret;
+
+	ret = regmap_update_bits(regmap, BQ25703_OTG_VOLT,
+				 SC8886_OTG_VOLT_MASK,
+				 FIELD_PREP(SC8886_OTG_VOLT_MASK, field));
+	if (ret)
+		goto restore_range;
+
+	return 0;
+
+restore_range:
+	regmap_update_bits(regmap, BQ25703_CHARGE_OPTION_3,
+			   SC8886_OTG_RANGE_LOW, 0);
+	return ret;
+
+restore_field:
+	regmap_update_bits(regmap, BQ25703_OTG_VOLT,
+			   SC8886_OTG_VOLT_MASK,
+			   FIELD_PREP(SC8886_OTG_VOLT_MASK, old_field));
+	return ret;
+}
+
 static const struct regulator_ops bq25703_vbus_ops = {
 	.enable = bq25703_vbus_enable,
 	.disable = bq25703_vbus_disable,
@@ -102,6 +251,53 @@ static const struct regulator_desc bq25703_vbus_desc = {
 	.vsel_mask = BQ25703_OTG_VOLT_MASK,
 };
 
+static const struct regulator_ops sc8886_vbus_ops = {
+	.enable = bq25703_vbus_enable,
+	.disable = bq25703_vbus_disable,
+	.is_enabled = regulator_is_enabled_regmap,
+	.list_voltage = regulator_list_voltage_linear,
+	.get_voltage = sc8886_vbus_get_voltage,
+	.set_voltage_sel = sc8886_vbus_set_voltage_sel,
+	.get_current_limit = bq25703_vbus_get_cur_limit,
+	.set_current_limit = bq25703_vbus_set_cur_limit,
+};
+
+static const struct regulator_desc sc8886_vbus_desc = {
+	.name = "vbus",
+	.of_match = of_match_ptr("vbus"),
+	.regulators_node = of_match_ptr("regulators"),
+	.type = REGULATOR_VOLTAGE,
+	.owner = THIS_MODULE,
+	.ops = &sc8886_vbus_ops,
+	.min_uV = SC8886_OTG_VOLT_MIN_UV,
+	.uV_step = SC8886_OTG_VOLT_STEP_UV,
+	.n_voltages = SC8886_OTG_VOLT_NUM_VOLT,
+	.enable_mask = BQ25703_EN_OTG_MASK,
+	.enable_reg = BQ25703_CHARGE_OPTION_3,
+	.enable_val = BQ25703_EN_OTG_MASK,
+	.disable_val = 0,
+	.vsel_reg = BQ25703_OTG_VOLT,
+	.vsel_mask = SC8886_OTG_VOLT_MASK,
+};
+
+static const struct regulator_desc sc8886s_vbus_desc = {
+	.name = "vbus",
+	.of_match = of_match_ptr("vbus"),
+	.regulators_node = of_match_ptr("regulators"),
+	.type = REGULATOR_VOLTAGE,
+	.owner = THIS_MODULE,
+	.ops = &sc8886_vbus_ops,
+	.min_uV = SC8886_OTG_VOLT_MIN_UV,
+	.uV_step = SC8886_OTG_VOLT_STEP_UV,
+	.n_voltages = SC8886S_OTG_VOLT_NUM_VOLT,
+	.enable_mask = BQ25703_EN_OTG_MASK,
+	.enable_reg = BQ25703_CHARGE_OPTION_3,
+	.enable_val = BQ25703_EN_OTG_MASK,
+	.disable_val = 0,
+	.vsel_reg = BQ25703_OTG_VOLT,
+	.vsel_mask = SC8886_OTG_VOLT_MASK,
+};
+
 /* Get optional GPIO for OTG regulator enable. */
 static void bq257xx_reg_dt_parse_gpio(struct platform_device *pdev)
 {
@@ -142,6 +338,7 @@ static void bq257xx_reg_dt_parse_gpio(struct platform_device *pdev)
 static int bq257xx_regulator_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
+	struct bq257xx_device *bq = dev_get_drvdata(pdev->dev.parent);
 	struct bq257xx_reg_data *pdata;
 	struct regulator_config cfg = {};
 
@@ -151,7 +348,22 @@ static int bq257xx_regulator_probe(struct platform_device *pdev)
 	if (!pdata)
 		return -ENOMEM;
 
-	pdata->desc = bq25703_vbus_desc;
+	switch (bq->type) {
+	case BQ25703A:
+	case BQ25792:
+		pdata->desc = bq25703_vbus_desc;
+		break;
+	case SC8886:
+		pdata->desc = sc8886_vbus_desc;
+		pdata->otg_low_max_uv = SC8886_OTG_VOLT_LOW_MAX_UV;
+		break;
+	case SC8886S:
+		pdata->desc = sc8886s_vbus_desc;
+		pdata->otg_low_max_uv = SC8886S_OTG_VOLT_LOW_MAX_UV;
+		break;
+	default:
+		return dev_err_probe(dev, -EINVAL, "Unknown chip type\n");
+	}
 
 	platform_set_drvdata(pdev, pdata);
 	bq257xx_reg_dt_parse_gpio(pdev);
