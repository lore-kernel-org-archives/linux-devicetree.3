Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546860;
	b=NcLgUnULclCE5kQqwmfZ1190jg8gOb0ieQYTiFgWmCAYVJnWH0aL/f5D9mWHhdfEHB7o
	 cdkqxY/gZXLz/fdz7meL4v3vrloeo4WPc+S/iipoHzB0vXgy+hvblX47E5iPaQTT4CK8B
	 Rk0E3HmcyptM5QimbwPYHVNFbVwfYKFz9/aik4ibETyqREI6YxwvSVJRKK561YhsEE154
	 DR6V1mo10gvMmRpWxhNTuNe/N8pezusex/1f7lXTTn1g2T0RCDBeqcVv10khbQ7To9qn5
	 7JLCuhrd0+t31G3Cs6NGErW3xqbAARE90CDtUr5BJPFJoYBPx7A0Ekm2T6tELAUVV0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=W7dEu2ER4VOzIoDSl45ONsiqZcfAsOsPAuDj0AFdee4=;
	b=vD+Cx+gL1onDP7/oh/RTeklD+e45K4zw+bxB/HgmKml+t1Y6UP5ohdT7Ax2C74Kr884W
	 gaGCjIuv2XSHmKXJF4tZDrtRyw4I5TGCfitvWvG/KZ7OCB6Mcxo+vHOa13qSc3ALczgl8
	 zCVrgOS5/7vKYRZd0IR1lNMx50cprEhBOCoQCJ8j6iga2hG2fyf85yaNIF9md+r9yWYdh
	 yuW5RPDEwB1cWsWz/q2dHAYol0gw2SS0yOPHGaNP2vO2MknHlhRjUistIOypDWqvAYTWj
	 jmd3OFGGH97qKD/euKqMFRRTKFbnYYGpBJfo1jI5lUf2yQ2ARaBMjPG4n7gyYMM1frw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UkPfmwn5;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C694606A6BD
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C694606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UkPfmwn5
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55ee895fc8so191435966b.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546859; x=1798151659; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W7dEu2ER4VOzIoDSl45ONsiqZcfAsOsPAuDj0AFdee4=;
        b=UkPfmwn5IQl59idhiQbUy1vRan0dUKRegCKcqO7KXrrSfWycqdcyanU64dHSV4otef
         SLkGdMedUkaQWqF1T4kXVMxozrEADM286XDAS0zgcEp/7V8rBUW3S1Syh//GNOXk9/uU
         +bzQcGu3tBgVJ2JH96NTLxAjO7D1awIvRg+kym4SD7KfoppVRXgnex1SyXhcnIMXunBe
         UJghJ6Y3x/St0o1tOxbWHGHlRGhhqPOPztSA2l/8jdy70Qsy+W/wj7ZPILISgjvSdOan
         yF1q9hxQGEyWRF66dQbBInvPyFLHHng37XisuMA6HJ7m8ng7srSWjcp0pP9n8EM5zg/i
         aUnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546859; x=1798151659;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W7dEu2ER4VOzIoDSl45ONsiqZcfAsOsPAuDj0AFdee4=;
        b=quWUC7ShUrSrVBnNEtGa5vv6qTRG8TKM035iLJcVrNcXoaytYk9gZd55bsknPSX4H2
         HVo0ZkuQTj0/I/K/ddzE9dQ8zXU9cAGyhE7cyF4G9z+Wh3NIGJRxlXRUFaGTdI5UIfB1
         1x5gRg1/PygxDX5dU2scpsaLMshu7mRnJHrMtqzBrv/EUWqsAsf9iweOWUijrep1QtCU
         bSyaP0ysy9rlLpGr8tdHuRHmcmY+lzrzmoulIqzNsXFakPT0MeUK6qx47fI6ql/GmweM
         s/P1nELSmRw6NknnIqgv9XJ2aWArj1o3yC+cX9AErJjLAOd9Q1VT1iXqNUYn3oT+bMk8
         eNNA==
X-Forwarded-Encrypted: i=1; AL+hErFS/xvFmeF/t87WO/yNoNlKF4mCWijb7fAfoEfSVIcXbrbUk6vlDh0ZvIw0wzIiSqjuBngnCYx+Fzf+@vger.kernel.org
X-Gm-Message-State: AB4q+uEMvv20HHeXaS/oFqsmhxVpl4CSPcFzaIH8rgbrnvxSTK2A0wx9
	aqCSqYiLfwyg4y+ivPiib8IWmPbFwyQVgxXkbRLNp9xRe4o9jxnnpVhCyUm/mqnLh+g=
X-Gm-Gg: AZFdTZcjMs/WH/cYfWxrG7fFRSo8J7fQu0tseIsriELxz5A/kjwBcbcTVwCEyPGPleg
	555zP8bUi22VSzHhLR5sAw+ys8If64NY6z1i7wJbcMoQS7fVj2w4KrBJyJBUf1sdnSdLpHNMKYR
	DXzpmTQ8vQN5cPvpze0NxET17xvu2CuQDWwMk7jIYGUt+IBlHfnE1Kx9bd670mzU1DEDlW7oxMt
	UYHrwGuckbSnNq0PV0Hl7Xx3Oi8sv8lR4VE3a9uK2ru86VqnTsyiacjuM/QVGYtp5atAmi6IRRV
	EJLa9BN1lysZUlyzw1eILHx8Wf9Bv8/US9iW2prTB9MGPyxecWKPhcV5X6q1GhHyT0H/XUaKblt
	1qDzleAbM1lELhUIbGAPdq+Pf3hRh5erLHAgVHFdCqVVtvQyHwgJwwTQQfDsdF6Gtf52MjgOJUr
	TykXmle9wYTNpY8eVMkuYyhcU5E9LjIZCXEov9+0/M0RlLaTlBM7/gVkIGxmAdZG5UEJ0rwGUlV
	5ynxdJHX0JSQjW36Mn3y+Q/5Ngn5teAhlClmT8h3Wa0GwXUnQe6PV8M+UScu4qvwBzjqa4laakk
	R2vlKtAif/esP9Do2xq++js5EYB+t9YZd+kTV0fwIA7WHnaiNXFNxmGATFHb7Et0VyO8cZayXlY
	Juk7SwZ9ZrAbBmVoa98CShvm5T8u9FPGWfEOd178=
X-Received: by 2002:a17:907:3f98:b0:c55:854c:3735 with SMTP id a640c23a62f3a-c56a3583a3bmr230775766b.9.1797546858635;
        Thu, 17 Dec 2026 14:34:18 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:17 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:14 +0000
Subject: [PATCH v2 13/18] iio: adc: s2mpg10-meter: add chip info structure
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-s2mpg1x-odpm-v2-13-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

Move S2MPG10-specific regulator inputs, external rail names, register
addresses and DSM trim offset into a chip info structure matched via OF
or platform device ID data, preparing the driver for additional S2MPG
variants.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/iio/adc/s2mpg10-meter.c | 89 +++++++++++++++++++++++++++++------------
 1 file changed, 64 insertions(+), 25 deletions(-)

diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-meter.c
index 0a3fc465315f..b92e9c3ac076 100644
--- a/drivers/iio/adc/s2mpg10-meter.c
+++ b/drivers/iio/adc/s2mpg10-meter.c
@@ -146,6 +146,19 @@ struct s2mpg10_meter_input {
 	u32 power_lsb_pw;
 };
 
+struct s2mpg10_meter_info {
+	const char *name;
+	const struct s2mpg10_meter_input *inputs;
+	unsigned int num_inputs;
+	const char * const *ext_names;
+	u8 reg_acc_mode;
+	u8 reg_lpf_mode;
+	u8 reg_bucken;
+	u8 reg_muxsel;
+	u8 reg_lpf_coeff;
+	u8 dsm_trim_offset;
+};
+
 struct s2mpg10_meter_rail {
 	const char *label;
 	u64 current_lsb_pa;
@@ -173,6 +186,7 @@ struct s2mpg10_meter_slot {
 struct s2mpg10_meter {
 	struct device *dev;
 	struct regmap *regmap;
+	const struct s2mpg10_meter_info *info;
 	struct s2mpg10_meter_rail *rails;
 	unsigned int num_rails;
 	struct s2mpg10_meter_volt volts[S2MPG10_METER_MAX_VOLTS];
@@ -289,6 +303,19 @@ static const char * const s2mpg10_meter_ext_names[] = {
 	"vsen1", "vsen2", "vsen3",
 };
 
+static const struct s2mpg10_meter_info s2mpg10_meter_info = {
+	.name = "s2mpg10",
+	.inputs = s2mpg10_meter_inputs,
+	.num_inputs = ARRAY_SIZE(s2mpg10_meter_inputs),
+	.ext_names = s2mpg10_meter_ext_names,
+	.reg_acc_mode = S2MPG10_METER_CTRL3,
+	.reg_lpf_mode = S2MPG10_METER_CTRL4,
+	.reg_bucken = S2MPG10_METER_BUCKEN1,
+	.reg_muxsel = S2MPG10_METER_MUXSEL0,
+	.reg_lpf_coeff = S2MPG10_METER_LPF_C0_0,
+	.dsm_trim_offset = S2MPG10_METER_DSM_TRIM_OFFSET_WA,
+};
+
 static const int s2mpg10_meter_int_freqs[][2] = {
 	{ 7, 812500 }, { 15, 625000 }, { 31, 250000 }, { 62, 500000 },
 	{ 125, 0 }, { 250, 0 }, { 500, 0 }, { 1000, 0 },
@@ -417,7 +444,7 @@ static int s2mpg10_meter_stop(struct s2mpg10_meter *st)
 	if (!ret)
 		ret = r;
 
-	r = regmap_bulk_write(st->regmap, S2MPG10_METER_BUCKEN1, zero,
+	r = regmap_bulk_write(st->regmap, st->info->reg_bucken, zero,
 			      sizeof(zero));
 	if (!ret)
 		ret = r;
@@ -461,17 +488,17 @@ static int s2mpg10_meter_enable_hw(struct s2mpg10_meter *st,
 			ext_en = S2MPG10_METER_EXT_CH_ALL;
 	}
 
-	ret = regmap_bulk_write(st->regmap, S2MPG10_METER_MUXSEL0, mux,
+	ret = regmap_bulk_write(st->regmap, st->info->reg_muxsel, mux,
 				sizeof(mux));
 	if (ret)
 		goto err_stop;
 
-	ret = regmap_write(st->regmap, S2MPG10_METER_CTRL4, lpf_mode);
+	ret = regmap_write(st->regmap, st->info->reg_lpf_mode, lpf_mode);
 	if (ret)
 		goto err_stop;
 
 	bucken_le = cpu_to_le16(bucken);
-	ret = regmap_bulk_write(st->regmap, S2MPG10_METER_BUCKEN1,
+	ret = regmap_bulk_write(st->regmap, st->info->reg_bucken,
 				&bucken_le, sizeof(bucken_le));
 	if (ret)
 		goto err_stop;
@@ -578,7 +605,7 @@ static int s2mpg10_meter_dsm_trim_init(struct s2mpg10_meter *st)
 
 	lockdep_assert_held(&st->lock);
 
-	if (st->dsm_trim_applied)
+	if (!st->info->dsm_trim_offset || st->dsm_trim_applied)
 		return 0;
 
 	ret = regmap_read(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET, &lo);
@@ -592,7 +619,7 @@ static int s2mpg10_meter_dsm_trim_init(struct s2mpg10_meter *st)
 	orig = (hi & S2MPG10_METER_DSM_TRIM_HIGH) |
 	       (lo & S2MPG10_METER_DSM_TRIM_LOW);
 	trim = orig;
-	adjusted = min(trim + S2MPG10_METER_DSM_TRIM_OFFSET_WA, S8_MAX);
+	adjusted = min(trim + st->info->dsm_trim_offset, S8_MAX);
 
 	ret = s2mpg10_meter_dsm_trim_write(st, adjusted, orig);
 	if (ret)
@@ -650,13 +677,13 @@ static int s2mpg10_meter_hw_init(struct s2mpg10_meter *st)
 	st->hw_int_rate = FIELD_GET(S2MPG10_METER_CTRL1_INT_SAMP_RATE, val);
 
 	memset(lpf_coeff, S2MPG10_METER_LPF_C0_BYPASS, sizeof(lpf_coeff));
-	ret = regmap_bulk_write(st->regmap, S2MPG10_METER_LPF_C0_0,
+	ret = regmap_bulk_write(st->regmap, st->info->reg_lpf_coeff,
 				lpf_coeff, sizeof(lpf_coeff));
 	if (ret)
 		return ret;
 
 	/* Accumulate power on all slots */
-	ret = regmap_write(st->regmap, S2MPG10_METER_CTRL3, 0);
+	ret = regmap_write(st->regmap, st->info->reg_acc_mode, 0);
 	if (ret)
 		return ret;
 
@@ -1322,10 +1349,11 @@ static irqreturn_t s2mpg10_meter_trigger_handler(int irq, void *p)
 	return IRQ_HANDLED;
 }
 
-static int s2mpg10_meter_find_input_idx(u32 reg)
+static int s2mpg10_meter_find_input_idx(const struct s2mpg10_meter_info *info,
+					u32 reg)
 {
-	for (unsigned int i = 0; i < ARRAY_SIZE(s2mpg10_meter_inputs); i++) {
-		if (s2mpg10_meter_inputs[i].id == reg)
+	for (unsigned int i = 0; i < info->num_inputs; i++) {
+		if (info->inputs[i].id == reg)
 			return i;
 	}
 
@@ -1360,7 +1388,7 @@ static int s2mpg10_meter_init_ext_rail(struct s2mpg10_meter *st,
 	r->id = reg;
 	r->muxsel = S2MPG10_METER_MUXSEL_EXT_FIRST + idx;
 	r->slot = -1;
-	r->label = s2mpg10_meter_ext_names[idx];
+	r->label = st->info->ext_names[idx];
 
 	return 0;
 }
@@ -1372,22 +1400,21 @@ static int s2mpg10_meter_parse_dt(struct s2mpg10_meter *st)
 	u64 seen_int = 0;
 
 	st->rails = devm_kzalloc_objs(dev, *st->rails,
-				      ARRAY_SIZE(s2mpg10_meter_inputs) +
-				      S2MPG10_METER_NUM_EXT);
+				      st->info->num_inputs + S2MPG10_METER_NUM_EXT);
 	if (!st->rails)
 		return -ENOMEM;
 
-	for (unsigned int i = 0; i < ARRAY_SIZE(s2mpg10_meter_inputs); i++) {
+	for (unsigned int i = 0; i < st->info->num_inputs; i++) {
 		st->rails[i] = (struct s2mpg10_meter_rail) {
-			.label = s2mpg10_meter_inputs[i].name,
-			.current_lsb_pa = s2mpg10_meter_inputs[i].current_lsb_pa,
-			.power_lsb_pw = s2mpg10_meter_inputs[i].power_lsb_pw,
-			.id = s2mpg10_meter_inputs[i].id,
-			.muxsel = s2mpg10_meter_inputs[i].muxsel,
+			.label = st->info->inputs[i].name,
+			.current_lsb_pa = st->info->inputs[i].current_lsb_pa,
+			.power_lsb_pw = st->info->inputs[i].power_lsb_pw,
+			.id = st->info->inputs[i].id,
+			.muxsel = st->info->inputs[i].muxsel,
 			.slot = -1,
 		};
 	}
-	st->num_rails = ARRAY_SIZE(s2mpg10_meter_inputs);
+	st->num_rails = st->info->num_inputs;
 
 	device_for_each_child_node_scoped(dev, child) {
 		struct s2mpg10_meter_rail *r;
@@ -1413,7 +1440,7 @@ static int s2mpg10_meter_parse_dt(struct s2mpg10_meter *st)
 			if (ret)
 				return ret;
 		} else {
-			int idx = s2mpg10_meter_find_input_idx(reg);
+			int idx = s2mpg10_meter_find_input_idx(st->info, reg);
 
 			if (idx < 0)
 				return dev_err_probe(dev, -EINVAL,
@@ -1561,12 +1588,23 @@ static int s2mpg10_meter_build_channels(struct s2mpg10_meter *st,
 
 static int s2mpg10_meter_probe(struct platform_device *pdev)
 {
+	const struct s2mpg10_meter_info *info;
 	struct device *dev = &pdev->dev;
 	struct iio_dev *indio_dev;
 	struct s2mpg10_meter *st;
 	struct regmap *regmap;
 	int ret;
 
+	info = device_get_match_data(dev);
+	if (!info) {
+		const struct platform_device_id *id = platform_get_device_id(pdev);
+
+		if (id)
+			info = (const struct s2mpg10_meter_info *)id->driver_data;
+	}
+	if (!info)
+		return -ENODEV;
+
 	regmap = dev_get_regmap(dev->parent, "meter");
 	if (!regmap)
 		return dev_err_probe(dev, -ENODEV,
@@ -1579,6 +1617,7 @@ static int s2mpg10_meter_probe(struct platform_device *pdev)
 	st = iio_priv(indio_dev);
 	st->dev = dev;
 	st->regmap = regmap;
+	st->info = info;
 	st->int_rate = S2MPG10_METER_INT_RATE_DEFAULT;
 	st->ext_rate = S2MPG10_METER_EXT_RATE_DEFAULT;
 
@@ -1615,7 +1654,7 @@ static int s2mpg10_meter_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	indio_dev->name = "s2mpg10";
+	indio_dev->name = info->name;
 	indio_dev->info = &s2mpg10_meter_iio_info;
 	indio_dev->modes = INDIO_DIRECT_MODE;
 
@@ -1801,13 +1840,13 @@ static const struct dev_pm_ops s2mpg10_meter_pm_ops = {
 };
 
 static const struct of_device_id s2mpg10_meter_of_match[] = {
-	{ .compatible = "samsung,s2mpg10-meter" },
+	{ .compatible = "samsung,s2mpg10-meter", .data = &s2mpg10_meter_info },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, s2mpg10_meter_of_match);
 
 static const struct platform_device_id s2mpg10_meter_id[] = {
-	{ "s2mpg10-meter" },
+	{ "s2mpg10-meter", (kernel_ulong_t)&s2mpg10_meter_info },
 	{ }
 };
 MODULE_DEVICE_TABLE(platform, s2mpg10_meter_id);

-- 
2.98.0.rc1.299.g237ac43ce3-goog

