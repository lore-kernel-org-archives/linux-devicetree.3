Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546861;
	b=lDfOYoGiJC3DWbfMXmx8QhqO8nZAOsvI58SGLJavbFI0TLdWBs+1+nFlw9sLUpnXPalk
	 S7nRFXaHzxafY+7FHiTwkZuAYpIyCIucOXZMWuw8BtsLksWmeeQvecV8JSPHaB0Jqi/gz
	 cZBnG63V7ell/Rzhb+rwo9Fv8/DJ0gUC2gLeoFcHaehv9KGSvnaBhZQXQNuZsF6iPRfpc
	 kGA+WUNVRmvR+PImrWwAWF4TtFwRSO1reIwxe29zxvpDy8uDiBaEuDL6RITHh0ufMaknc
	 hJCPdM5PSt5LF5UtRHKs89fTZyt/lkh6pIk0+bq8/Cn0QUIlgATt3h3vUiRu+RKX+GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=WvaCkT0D/4RAKWAYEkowK+D+pb0j12P/F5prixg7i/M=;
	b=SLQLj/Z7FeUMW+C1fDPInNBH4YhqwJIqK2qJv+8Hud1XGDbgV4+ZdFontnqnavxiAhmK
	 WBH+XdzwYlYm7niMwPUi+k9nr1iT02FfDVhT1rFkwqED4QH8RiCQQ+iKey/pIvViLyUe6
	 b74NRYeN8vdhCjQlBTpyrQlhKX0pe7aVY58D1+O4qjlTWupE+tEixFLQecsfJxKPmPRcT
	 8290ZCncmkLOk4LTP8HIryF1nAXOwfTwP+CVvnSN3bLcwPnI2VzmIoQjJ3Htt+/uF33V+
	 CVXHP47SOKjOg9/Y/4jXy3o5kKdIMqkyQVoJQOtqBHx7ls0Cd6B39LHs9A3tkqgZPVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=STelZsCK;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51696606A693
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51696606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=STelZsCK
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c526cd606f0so206994166b.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546860; x=1798151660; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WvaCkT0D/4RAKWAYEkowK+D+pb0j12P/F5prixg7i/M=;
        b=STelZsCKPoavEeoG5gGjcBjQZ0Eyvj7RIYFNtl/3Ynh4QtVTIGuecmtP0Wd7JsEKyE
         euYO9fKjwt45incJvSdK9jlyVv7QCO+wkWtT+Ky0A4Ve4Ht0LN42ZT61vqnYfOMRLD9w
         AYL+bVxrd+enwEDcU+vA5fsMEYBBIEckuJdxe6J850Q5l6vDSJy5etr4MVvw+sXU7cN9
         +86BSTY3LkoC4Vb3qsD81Ob6n5Gq1pv7GwhTWX/PXkhc0JvjYyoMDPFHU3rNHlGcO77W
         ptETZaQ9yYOs+te0MREYJE1UWZCeuDmGZfR5jqZhw8IgOa5+b3h1XbqCWKCbW90ma2lU
         KJyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546860; x=1798151660;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WvaCkT0D/4RAKWAYEkowK+D+pb0j12P/F5prixg7i/M=;
        b=A+ElIlmt3HejwFaG7T0vmwTiXcm60USZmJJfA1keaLc8H1NS4POOHTufwwNQUkEclf
         5hjqFgjGQ7eX9mYdHN/OZum9zFCCQqxTp8twiS1h19zUscANABDTSZWKspTjaE5lnNXL
         979NAKMotow15zJpEbUZojnh2GcN7hFm3dP67TCI13S74Y8mEApel+Jej/L1NMZmTfln
         hEyHe6fe/fS+5THpUB9Z6UlceTEoT1axED4GxeIjhPzmki/5p8U2HtpUBopv75VUtHw/
         ZlwTCQSx8SGfL3asuJ5f/phuMgnYGYoHW2PA8ifDikRtakS8fBOUsWX/pMippQIqugoT
         V+Uw==
X-Forwarded-Encrypted: i=1; AL+hErECizm9vOnqJ0qBvsC8Kq/LZwypSdmNkNC0G1TBJfu8dwVZabIut64pmx8ZSDVnTCtQjsVfA2oJUizX@vger.kernel.org
X-Gm-Message-State: AB4q+uFW3AR7xbCGGeiC7s0VQywd5cdresenREXrp41Sa/Msl+ElGSBa
	M3Hb8FkirjiYcKkqN2EKR8PO2y62v1aMx7/x9xa7wmOflnOl1Pm0D8k/a5TNs5kVDsgF2RVEbnA
	+sVcUN3k=
X-Gm-Gg: AZFdTZdT/8WhY5ZZLfUFIkW987POLVU2cQpQ27YSoHk92Y5mB+0ICDkbvQ1cjMn/mgJ
	s/WBS93tkBn2lmsCVYfZjTWh1QPn58F3eEERvkpUoxjXRQWWocwdebOAnkWlVFEQgEdClHCEK0E
	M/N+GS8RSxw6VStVy1lJS1T5MXlHrhzD1jhT9BhX94KZZL+X2k0emyrEpr6cQVj7n5Vr5yyFrQ+
	uRl8hj/PqOv1buuFdqluT1TnngedvBNqAJNF3vhEs/9qDZjdn4IO2gI6l59wyACMHCVY7wtLcyo
	RvQ/GHToDe5SG8SWKVlxaQUuSXumArD7Q+/mr9TFUymwMkYjtq2e0zhOtG4/36RSSxmLwEpOpZm
	r5eK86owTYUSFG7hKkAJcfzBtyXCV6k5sOWofFa3aPFeD7Sgg43SumaSSwsiLpu+HNW/9hnQpGX
	Po1Aeg3VYBxth5nic1n2b6r5tY/TTmSvWz92iu2WVKLRxmW59DsjqZHI/zzlaeBLWGAqB81zaKX
	NsyfYdZXfO1g/ZnkCeNH0KMJVgbCzSBZV18LRkIqNgCfBV3vOmIpKWYWGdW+zmE+Et3YVnQEUSR
	gouvEvd962o1cJ+/yYvIJQ1Ubb49B0HCxr5RpmTpDSpD71Avt8Z3K7pa0Ohn7mLebhIUstkCi4X
	gteXbcq20mdcbQSkYF0D3bWtust8Dcc5In5FH6NWj
X-Received: by 2002:a17:907:e158:b0:c56:b7ff:1090 with SMTP id a640c23a62f3a-c56b7ff1ea5mr49074666b.20.1797546859859;
        Thu, 17 Dec 2026 14:34:19 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:19 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:15 +0000
Subject: [PATCH v2 14/18] iio: adc: s2mpg10-meter: add S2MPG11 support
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
Message-Id: <20261217-s2mpg1x-odpm-v2-14-662d53412758@linaro.org>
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

Add chip info, regulator input table and match entries for the Samsung
S2MPG11 PMIC power meter.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/iio/adc/Kconfig         |  8 ++---
 drivers/iio/adc/s2mpg10-meter.c | 76 +++++++++++++++++++++++++++++++++++++++--
 2 files changed, 78 insertions(+), 6 deletions(-)

diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
index 3741b05d001a..dbc3d2dbc1c3 100644
--- a/drivers/iio/adc/Kconfig
+++ b/drivers/iio/adc/Kconfig
@@ -1669,14 +1669,14 @@ config RZT2H_ADC
 	  module will be called rzt2h_adc.
 
 config S2MPG10_METER
-	tristate "Samsung S2MPG10 PMIC power meter"
+	tristate "Samsung S2MPG10/S2MPG11 PMIC power meter"
 	depends on MFD_SEC_CORE || COMPILE_TEST
 	select IIO_BUFFER
 	select IIO_TRIGGERED_BUFFER
 	help
-	  Say yes here to build support for the power meter of the Samsung
-	  S2MPG10 PMIC. It measures the current, power and energy of the
-	  PMIC's regulator outputs and of external rails.
+	  Say yes here to build support for the power meters of the Samsung
+	  S2MPG10 and S2MPG11 PMICs. They measure the current, power and
+	  energy of the PMICs' regulator outputs and of external rails.
 
 	  To compile this driver as a module, choose M here: the module will
 	  be called s2mpg10-meter.
diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-meter.c
index b92e9c3ac076..b733b5cf30fd 100644
--- a/drivers/iio/adc/s2mpg10-meter.c
+++ b/drivers/iio/adc/s2mpg10-meter.c
@@ -5,7 +5,7 @@
  * Copyright 2026 Linaro Ltd.
  * Author: André Draszik <andre.draszik@linaro.org>
  *
- * Samsung S2MPG10 PMIC power meter driver
+ * Samsung S2MPG10/S2MPG11 PMIC power meter driver
  */
 
 #include <linux/align.h>
@@ -28,6 +28,7 @@
 #include <linux/lockdep.h>
 #include <linux/math64.h>
 #include <linux/mfd/samsung/s2mpg10.h>
+#include <linux/mfd/samsung/s2mpg11.h>
 #include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
@@ -138,6 +139,16 @@
 #define S2MPG10_METER_DSM_TRIM_HIGH		GENMASK(7, 6)
 #define S2MPG10_METER_DSM_TRIM_OFFSET_WA	28
 
+/* Registers shared at identical addresses between S2MPG10 and S2MPG11 */
+static_assert((int)S2MPG10_METER_CTRL1 == (int)S2MPG11_METER_CTRL1);
+static_assert((int)S2MPG10_METER_CTRL2 == (int)S2MPG11_METER_CTRL2);
+static_assert((int)S2MPG10_METER_ACC_DATA_CH0_1 ==
+	      (int)S2MPG11_METER_ACC_DATA_CH0_1);
+static_assert((int)S2MPG10_METER_ACC_COUNT_1 ==
+	      (int)S2MPG11_METER_ACC_COUNT_1);
+static_assert((int)S2MPG10_METER_LPF_DATA_CH0_1 ==
+	      (int)S2MPG11_METER_LPF_DATA_CH0_1);
+
 struct s2mpg10_meter_input {
 	u8 id;
 	u8 muxsel;
@@ -230,6 +241,10 @@ struct s2mpg10_meter {
 	.current_lsb_pa = 1953601954, .power_lsb_pw = 12210012
 #define S2MPG10_METER_CMT_BUCK \
 	.current_lsb_pa = 2930402930U, .power_lsb_pw = 18315018
+#define S2MPG10_METER_VM_BUCK \
+	.current_lsb_pa = 976800977, .power_lsb_pw = 12210012
+#define S2MPG10_METER_BB \
+	.current_lsb_pa = 879120879, .power_lsb_pw = 10989011
 #define S2MPG10_METER_150MA_DVS_NLDO \
 	.current_lsb_pa = 36630037, .power_lsb_pw = 228938
 #define S2MPG10_METER_150MA_NLDO \
@@ -242,12 +257,17 @@ struct s2mpg10_meter {
 	.current_lsb_pa = 73260073, .power_lsb_pw = 1831502
 #define S2MPG10_METER_450MA_DVS_NLDO \
 	.current_lsb_pa = 109890110, .power_lsb_pw = 686813
+#define S2MPG10_METER_450MA_NLDO \
+	.current_lsb_pa = 109890110, .power_lsb_pw = 1373626
 #define S2MPG10_METER_800MA_DVS_NLDO \
 	.current_lsb_pa = 195360195, .power_lsb_pw = 1221001
 #define S2MPG10_METER_800MA_NLDO \
 	.current_lsb_pa = 195360195, .power_lsb_pw = 2442002
 #define S2MPG10_METER_800MA_PLDO \
 	.current_lsb_pa = 195360195, .power_lsb_pw = 4884005
+/* From datasheet and downstream driver (not 1000 mA * 5.8 mV / 4095) */
+#define S2MPG10_METER_1000MA_NLDO \
+	.current_lsb_pa = 244200244, .power_lsb_pw = 1418251
 
 #define S2MPG10_METER_INPUT(_id, _mux, _name, _res) \
 	{ .id = S2MPG10_METER_##_id, .muxsel = _mux, .name = _name, _res }
@@ -316,6 +336,56 @@ static const struct s2mpg10_meter_info s2mpg10_meter_info = {
 	.dsm_trim_offset = S2MPG10_METER_DSM_TRIM_OFFSET_WA,
 };
 
+static const struct s2mpg10_meter_input s2mpg11_meter_inputs[] = {
+	S2MPG10_METER_INPUT(BUCK1, 0x01, "buck1s", S2MPG10_METER_CMD_BUCK),
+	S2MPG10_METER_INPUT(BUCK2, 0x02, "buck2s", S2MPG10_METER_CMT_BUCK),
+	S2MPG10_METER_INPUT(BUCK3, 0x03, "buck3s", S2MPG10_METER_CMS_BUCK),
+	S2MPG10_METER_INPUT(BUCK4, 0x04, "buck4s", S2MPG10_METER_CMS_BUCK),
+	S2MPG10_METER_INPUT(BUCK5, 0x05, "buck5s", S2MPG10_METER_CMS_BUCK),
+	S2MPG10_METER_INPUT(BUCK6, 0x06, "buck6s", S2MPG10_METER_CMS_BUCK),
+	S2MPG10_METER_INPUT(BUCK7, 0x07, "buck7s", S2MPG10_METER_VM_BUCK),
+	S2MPG10_METER_INPUT(BUCK8, 0x08, "buck8s", S2MPG10_METER_CMS_BUCK),
+	S2MPG10_METER_INPUT(BUCK9, 0x09, "buck9s", S2MPG10_METER_CMS_BUCK),
+	S2MPG10_METER_INPUT(BUCK10, 0x0a, "buck10s", S2MPG10_METER_CMS_BUCK),
+	S2MPG10_METER_INPUT(BUCKD, 0x0b, "buckd", S2MPG10_METER_VM_BUCK),
+	S2MPG10_METER_INPUT(BUCKA, 0x0c, "bucka", S2MPG10_METER_VM_BUCK),
+	S2MPG10_METER_INPUT(BUCKBOOST, 0x0d, "buckboost", S2MPG10_METER_BB),
+	S2MPG10_METER_INPUT(LDO1, 0x21, "ldo1s", S2MPG10_METER_800MA_DVS_NLDO),
+	S2MPG10_METER_INPUT(LDO2, 0x22, "ldo2s", S2MPG10_METER_150MA_DVS_NLDO),
+	S2MPG10_METER_INPUT(LDO3, 0x23, "ldo3s", S2MPG10_METER_150MA_PLDO),
+	S2MPG10_METER_INPUT(LDO4, 0x24, "ldo4s", S2MPG10_METER_150MA_PLDO),
+	S2MPG10_METER_INPUT(LDO5, 0x25, "ldo5s", S2MPG10_METER_450MA_NLDO),
+	S2MPG10_METER_INPUT(LDO6, 0x26, "ldo6s", S2MPG10_METER_300MA_PLDO),
+	S2MPG10_METER_INPUT(LDO7, 0x27, "ldo7s", S2MPG10_METER_150MA_PLDO),
+	S2MPG10_METER_INPUT(LDO8, 0x28, "ldo8s", S2MPG10_METER_1000MA_NLDO),
+	S2MPG10_METER_INPUT(LDO9, 0x29, "ldo9s", S2MPG10_METER_150MA_NLDO),
+	S2MPG10_METER_INPUT(LDO10, 0x2a, "ldo10s", S2MPG10_METER_300MA_PLDO),
+	S2MPG10_METER_INPUT(LDO11, 0x2b, "ldo11s", S2MPG10_METER_150MA_PLDO),
+	S2MPG10_METER_INPUT(LDO12, 0x2c, "ldo12s", S2MPG10_METER_300MA_PLDO),
+	S2MPG10_METER_INPUT(LDO13, 0x2d, "ldo13s", S2MPG10_METER_150MA_PLDO),
+	S2MPG10_METER_INPUT(LDO14, 0x2e, "ldo14s", S2MPG10_METER_300MA_PLDO),
+	S2MPG10_METER_INPUT(LDO15, 0x2f, "ldo15s", S2MPG10_METER_150MA_PLDO),
+};
+
+/* s2mpg10_meter_parse_dt() tracks the inputs in a u64 */
+static_assert(ARRAY_SIZE(s2mpg11_meter_inputs) <= 64);
+
+static const char * const s2mpg11_meter_ext_names[] = {
+	"vsen4", "vsen5", "vsen6",
+};
+
+static const struct s2mpg10_meter_info s2mpg11_meter_info = {
+	.name = "s2mpg11",
+	.inputs = s2mpg11_meter_inputs,
+	.num_inputs = ARRAY_SIZE(s2mpg11_meter_inputs),
+	.ext_names = s2mpg11_meter_ext_names,
+	.reg_acc_mode = S2MPG11_METER_CTRL4,
+	.reg_lpf_mode = S2MPG11_METER_CTRL5,
+	.reg_bucken = S2MPG11_METER_BUCKEN1,
+	.reg_muxsel = S2MPG11_METER_MUXSEL0,
+	.reg_lpf_coeff = S2MPG11_METER_LPF_C0_0,
+};
+
 static const int s2mpg10_meter_int_freqs[][2] = {
 	{ 7, 812500 }, { 15, 625000 }, { 31, 250000 }, { 62, 500000 },
 	{ 125, 0 }, { 250, 0 }, { 500, 0 }, { 1000, 0 },
@@ -1841,12 +1911,14 @@ static const struct dev_pm_ops s2mpg10_meter_pm_ops = {
 
 static const struct of_device_id s2mpg10_meter_of_match[] = {
 	{ .compatible = "samsung,s2mpg10-meter", .data = &s2mpg10_meter_info },
+	{ .compatible = "samsung,s2mpg11-meter", .data = &s2mpg11_meter_info },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, s2mpg10_meter_of_match);
 
 static const struct platform_device_id s2mpg10_meter_id[] = {
 	{ "s2mpg10-meter", (kernel_ulong_t)&s2mpg10_meter_info },
+	{ "s2mpg11-meter", (kernel_ulong_t)&s2mpg11_meter_info },
 	{ }
 };
 MODULE_DEVICE_TABLE(platform, s2mpg10_meter_id);
@@ -1864,5 +1936,5 @@ static struct platform_driver s2mpg10_meter_driver = {
 module_platform_driver(s2mpg10_meter_driver);
 
 MODULE_AUTHOR("André Draszik <andre.draszik@linaro.org>");
-MODULE_DESCRIPTION("Samsung S2MPG10 PMIC power meter driver");
+MODULE_DESCRIPTION("Samsung S2MPG10/S2MPG11 PMIC power meter driver");
 MODULE_LICENSE("GPL");

-- 
2.98.0.rc1.299.g237ac43ce3-goog

