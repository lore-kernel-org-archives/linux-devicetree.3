Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287661;
	b=d7gAbDc9d2WCAORFNPUD5hj3Nx7/5AOIQ9gvWFhZ/jzKHoXJMujJn1sepjexOUdwDfka
	 ZeLoh5N00NN9CtInsbg/hvCw9ClIiAZw2wx0u3Z+3w2caB7dfTYYfg7lttVCGqFgsLP5C
	 64Zsp4M/lT7/2G++eF8xl+GILYyZkGEKiCaw0OIDutEhe2r0ZfSgTRfAuP2fnFIw02A5l
	 F4zc1U0bPVnHamrtrOTdV6t/ODJOLFKWhaN65cCRVdhGEe6u6DBeoDzADBTkY5AlnbonK
	 kF4Pxd9+kRy4lay44nW9t+45C6msz4BWRk68HicHEx+tYt0nshvUFN5obfKYAo+pH0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IeYniR2gybcSwcuHM4kxCBLrcSasWZawc/NlIxi05pk=;
	b=zdgF3So9TmFwQlo75ektebWGV+R0ogqLgHTCxbeMiEMZlVCI9KbRhaY572/h5egLIlXn
	 peSS3kmgIuDLq3BMMLwItdWmn6P+c2kjVN7vjVsbvSZxc2XHtT+Vu5c2fTADaW4LJ6YRs
	 WmkidIgz9lHXTYXmjzT5qRBpbYGDg0dEO2asL0vEHMpTK+NY0aHqkzcJSFK7l6yADHZFn
	 TgiQmZGiC+n7FW9vwFMt4QeZ0JiKSy2/iRDlcrHI5cfcNzd58KAAj/iqrAjKue0sGFmRB
	 diuG2bWxZsP7WWHo8qigIoTEdO4rRtzqgYIE/B4+KFOPvc1Zb6YnQzvh/LqtKKoB0Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qAuCgdEO;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DFF2606A32D
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 08:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DFF2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qAuCgdEO
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cdb2893531bso7603142a12.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 00:47:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796287659; x=1796892459; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IeYniR2gybcSwcuHM4kxCBLrcSasWZawc/NlIxi05pk=;
        b=qAuCgdEOY8X0FKiVhIluqCJRGL2KPg2F+obiDEb584mmJPqslYC60+XcTgnxbqpkPX
         ftxKBqv3ME8aVaDACyPzOZ+D1eabiYsZvbtyyTwADOKEpnYhUI/sICip2AdNByiiN/wM
         CFWQFjwRUsCsjVRB22xzdu0OPlP8rdnV/vW/ajObCfPXbahS+Zp5bsMrqBHVFwE2VocG
         nRo7vmDcx+UBSWswX7APe/kod3auSXsoJ69I4YKPy5l8lUv1oCrVkDxtaiGi/8Wx+BwX
         ci//tTSHW/ygdIEqtzyE4WQRqqGCE15M8YZ7SnhPRKlS0wI2yzTgGzp2xLFIviDPPZ6w
         vEZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287659; x=1796892459;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IeYniR2gybcSwcuHM4kxCBLrcSasWZawc/NlIxi05pk=;
        b=1FmV6cydlJabI+XR6IzKfMSQCFMU4VNGJ/z1sVSgcjm8PexE9g3KsAQB8/UERCK0hd
         Hgz8+zaut6FAjBjT3VCyBOLP2Hq7dSYXNV2DjKE43rGG+efflHS6Q5H0Rbr8bgnpQ3dD
         h/tgR+UtveoEmkUf+5NJ+3KGZTopQyNzH7taExZUnseU2hLGc6tRXQmqKs9aClBLfxnP
         iRWZI8juVHqBfPdbmJE0fjJXJNHfh2lRhaPmMa+uQw4Aty+Iu9njIUrc9WXZcSzCjQdc
         btF8VGx3c/k6qxsO77DIWkPFaH82k5Ji9dXDZPW4hWFuCOe4aGv0cbBzA2GZi7JWwmHa
         WbWQ==
X-Gm-Message-State: APuU4Z+gMoEMIULtdrsrohkjhPc7W/r8jSQb+/FgNTahvVq7hqDv1fic
	fjx/RRe2STAW1uWp012YD8W4+PyOm4yiOas7qOT6UjosDNsd0G3onhCa
X-Gm-Gg: AZFdTZcL68KX9B4J+sJaL7LbXe1I8OF0qi9G+iP8vb9fanzZtg3g72nV8dX0Gawq6BJ
	+L3QAYeaUto66wAk8Pwb8O4tktDSYw3MaFlcbTmDG/xOpc0MU1jgVTbtCAoWEGsm8j6slL1BZ9Z
	Do0qgnHJY0VNNSBXIaZ4OyO6sN1PyXO9Lrx/CbKUB3AFCn9RfL8u+0U243fRr860BVFr08QbJjD
	aEF6sAVxglP5W4LUG4ecnx0xmYOKDIiVqioLo7i3VfaTTCiEsW4WZffsXTAyYg8h+5dDPASklNH
	ZVeAs2nEShcDPqNO9CoM3MM9Bod5FV2o381D3FX52/nV5msHg7ubR5nTd48FlUxtbsEyBmiKsyg
	wII/6C9SpSOcLTuXIrrxphqKqG/6ZnpI+3t3ovkAgS5nDdOF0l311l5HKYRBGGVT/jvA9a3nWmz
	whjShIPouk3xq8PZIgRBNwVnHftSxBNXQOIG0t8ARNbNoq6qosmmNuuiFP5wicpcpzH3uQRPP1B
	35FG0D8h4tWn0hsIEy/+FxYXhipNzciFMz8ephFzpjnmAjZKJqxSjDsJDzhzyHk2Sov1ecMA1IO
	bHH5KKoIjKLf8JzKoR2E1BiDQICCi4tiNzQRjYXJ8VOvXTZe176q+tUT9NIETHzvKjvZ04YGSFn
	FtzdGaXowI8vZIeBEHmxujVB4zMew4B5E
X-Received: by 2002:a17:90b:2e49:b0:3a4:b0f3:6597 with SMTP id 98e67ed59e1d1-3b41c58ae4dmr42903666a91.0.1796287659248;
        Thu, 03 Dec 2026 00:47:39 -0800 (PST)
Received: from cs00-MS-7C09.. (2001-b400-e350-ead7-f2f8-9ae3-fb38-7c5e.emome-ip6.hinet.net. [2001:b400:e350:ead7:f2f8:9ae3:fb38:7c5e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d486efsm3237475a91.9.2026.12.03.00.47.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:47:38 -0800 (PST)
From: hsyemail2@gmail.com
X-Google-Original-From: syhuang3@nuvoton.com
To: Conor Dooley <conor+dt@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>
Cc: devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sheng-Yuan Huang <syhuang3@nuvoton.com>
Subject: [PATCH v1 2/2] hwmon: (tmp401) Add support for Nuvoton NCT7719W
Date: Thu,  3 Dec 2026 16:46:35 +0800
Message-ID: <20261203084635.5694-3-syhuang3@nuvoton.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203084635.5694-1-syhuang3@nuvoton.com>
References: <20261203084635.5694-1-syhuang3@nuvoton.com>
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

From: Sheng-Yuan Huang <syhuang3@nuvoton.com>

The NCT7719W has one local and two remote temperature channels.
It uses signed temperature values and requires separate SMBus byte
accesses for the high and low bytes of remote temperatures and limits.

Signed-off-by: Sheng-Yuan Huang <syhuang3@nuvoton.com>
---
 Documentation/hwmon/tmp401.rst |  14 +++
 drivers/hwmon/tmp401.c         | 213 +++++++++++++++++++++++++++++----
 2 files changed, 202 insertions(+), 25 deletions(-)

diff --git a/Documentation/hwmon/tmp401.rst b/Documentation/hwmon/tmp401.rst
index 3aacf3d3bdf3..35ca055be7cf 100644
--- a/Documentation/hwmon/tmp401.rst
+++ b/Documentation/hwmon/tmp401.rst
@@ -3,6 +3,12 @@ Kernel driver tmp401
 
 Supported chips:
 
+  * Nuvoton NCT7719W
+
+    Prefix: 'nct7719w'
+
+    Addresses scanned: I2C 0x4d
+
   * Texas Instruments TMP401
 
     Prefix: 'tmp401'
@@ -61,6 +67,14 @@ sensor resolution can be set to 0.5, 0.25, 0.125 or 0.0625 degree (not
 supported by the driver so far, so using the default resolution of 0.5
 degree).
 
+It also supports the Nuvoton NCT7719W, which implements two remote and one
+local temperature sensors. Its remote temperature resolution is 0.125 degree
+and its local temperature resolution is 1 degree.
+
+The NCT7719W shares one critical temperature hysteresis offset across all
+three channels. Writing any ``tempX_crit_hyst`` attribute changes the
+offset used by all three.
+
 The driver provides the common sysfs-interface for temperatures (see
 Documentation/hwmon/sysfs-interface.rst under Temperatures).
 
diff --git a/drivers/hwmon/tmp401.c b/drivers/hwmon/tmp401.c
index 2fceeacdc88c..352adedfe7d6 100644
--- a/drivers/hwmon/tmp401.c
+++ b/drivers/hwmon/tmp401.c
@@ -31,7 +31,7 @@
 static const unsigned short normal_i2c[] = { 0x48, 0x49, 0x4a, 0x4c, 0x4d,
 	0x4e, 0x4f, I2C_CLIENT_END };
 
-enum chips { tmp401, tmp411, tmp431, tmp432, tmp435 };
+enum chips { tmp401, tmp411, tmp431, tmp432, tmp435, nct7719w };
 
 /*
  * The TMP401 registers, note some registers have different addresses for
@@ -84,6 +84,9 @@ static const u8 TMP432_STATUS_REG[] = {
 #define TMP431_DEVICE_ID			0x31
 #define TMP432_DEVICE_ID			0x32
 #define TMP435_DEVICE_ID			0x35
+#define NCT7719W_MANUFACTURER_ID		0x5c
+#define NCT7719W_DEVICE_ID			0x10
+#define NCT7719W_DEVICE_ID_MASK			0xf0
 
 /*
  * Driver data (common to all clients)
@@ -95,6 +98,7 @@ static const struct i2c_device_id tmp401_id[] = {
 	{ .name = "tmp431", .driver_data = tmp431 },
 	{ .name = "tmp432", .driver_data = tmp432 },
 	{ .name = "tmp435", .driver_data = tmp435 },
+	{ .name = "nct7719w", .driver_data = nct7719w },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, tmp401_id);
@@ -143,6 +147,55 @@ static int tmp401_reg_read(void *context, unsigned int reg, unsigned int *val)
 	struct tmp401_data *data = context;
 	struct i2c_client *client = data->client;
 	int regval;
+	int low_reg;
+	int low_val;
+
+	/* NCT7719W remote values and limits require separate byte accesses. */
+	if (data->kind == nct7719w) {
+		switch (reg) {
+		/* Local temperature and limits are one-byte fields. */
+		case 0x00:
+		case 0x05:
+		case 0x06:
+			regval = i2c_smbus_read_byte_data(client, reg);
+			if (regval < 0)
+				return regval;
+			*val = regval << 8;
+			return 0;
+		case 0x01:
+			low_reg = 0x10;
+			break;
+		case 0x07:
+			low_reg = 0x13;
+			break;
+		case 0x08:
+			low_reg = 0x14;
+			break;
+		case 0x15:
+			low_reg = 0x17;
+			break;
+		case 0x16:
+			low_reg = 0x18;
+			break;
+		case 0x23:
+			low_reg = 0x24;
+			break;
+		default:
+			low_reg = 0;
+			break;
+		}
+
+		if (low_reg) {
+			regval = i2c_smbus_read_byte_data(client, reg);
+			if (regval < 0)
+				return regval;
+			low_val = i2c_smbus_read_byte_data(client, low_reg);
+			if (low_val < 0)
+				return low_val;
+			*val = (regval << 8) | (low_val & GENMASK(7, 5));
+			return 0;
+		}
+	}
 
 	switch (reg) {
 	case 0:			/* local temp msb */
@@ -176,7 +229,7 @@ static int tmp401_reg_read(void *context, unsigned int reg, unsigned int *val)
 		break;
 	case 0x1b:
 	case 0x35 ... 0x37:
-		if (data->kind == tmp432) {
+		if (data->kind == tmp432 || data->kind == nct7719w) {
 			regval = i2c_smbus_read_byte_data(client, reg);
 			if (regval < 0)
 				return regval;
@@ -227,6 +280,44 @@ static int tmp401_reg_write(void *context, unsigned int reg, unsigned int val)
 {
 	struct tmp401_data *data = context;
 	struct i2c_client *client = data->client;
+	int low_reg;
+	int ret;
+
+	if (data->kind == nct7719w) {
+		switch (reg) {
+		/*
+		 * Local limits are one-byte fields with separate write
+		 * addresses.
+		 */
+		case 0x05:
+		case 0x06:
+			return i2c_smbus_write_byte_data(client, reg + 6, val >> 8);
+		case 0x07:
+			reg = 0x0d;
+			low_reg = 0x13;
+			break;
+		case 0x08:
+			reg = 0x0e;
+			low_reg = 0x14;
+			break;
+		case 0x15:
+			low_reg = 0x17;
+			break;
+		case 0x16:
+			low_reg = 0x18;
+			break;
+		default:
+			low_reg = 0;
+			break;
+		}
+
+		if (low_reg) {
+			ret = i2c_smbus_write_byte_data(client, reg, val >> 8);
+			if (ret < 0)
+				return ret;
+			return i2c_smbus_write_byte_data(client, low_reg, val);
+		}
+	}
 
 	switch (reg) {
 	case 0x05:		/* local temp high limit msb */
@@ -284,6 +375,26 @@ static u16 tmp401_temp_to_register(long temp, bool extended, int zbits)
 	return DIV_ROUND_CLOSEST(temp * (1 << (8 - zbits)), 1000) << zbits;
 }
 
+static int nct7719w_register_to_temp(u16 reg)
+{
+	return DIV_ROUND_CLOSEST((s16)reg * 125, 32);
+}
+
+static u16 nct7719w_temp_to_register(long temp, int resolution)
+{
+	s16 reg;
+
+	if (resolution == 8) {
+		temp = clamp_val(temp, -128000, 127000);
+		reg = DIV_ROUND_CLOSEST(temp, 1000);
+	} else {
+		temp = clamp_val(temp, -128000, 127875);
+		reg = DIV_ROUND_CLOSEST(temp * 8, 1000);
+	}
+
+	return (u16)reg << (16 - resolution);
+}
+
 /* hwmon API functions */
 
 static const u8 tmp401_temp_reg_index[] = {
@@ -322,13 +433,20 @@ static int tmp401_temp_read(struct device *dev, u32 attr, int channel, long *val
 		ret = regmap_read(regmap, reg, &regval);
 		if (ret < 0)
 			return ret;
-		*val = tmp401_register_to_temp(regval, data->extended_range);
+		if (data->kind == nct7719w)
+			*val = nct7719w_register_to_temp(regval);
+		else
+			*val = tmp401_register_to_temp(regval, data->extended_range);
 		break;
 	case hwmon_temp_crit_hyst:
 		ret = regmap_multi_reg_read(regmap, regs, regvals, 2);
 		if (ret < 0)
 			return ret;
-		*val = tmp401_register_to_temp(regvals[0], data->extended_range) -
+		if (data->kind == nct7719w)
+			*val = nct7719w_register_to_temp(regvals[0]) -
+				(regvals[1] * 1000);
+		else
+			*val = tmp401_register_to_temp(regvals[0], data->extended_range) -
 							(regvals[1] * 1000);
 		break;
 	case hwmon_temp_fault:
@@ -360,22 +478,32 @@ static int tmp401_temp_write(struct device *dev, u32 attr, int channel,
 	case hwmon_temp_max:
 	case hwmon_temp_crit:
 		reg = TMP401_TEMP_MSB[tmp401_temp_reg_index[attr]][channel];
-		regval = tmp401_temp_to_register(val, data->extended_range,
+		if (data->kind == nct7719w)
+			regval = nct7719w_temp_to_register(val,
+				attr == hwmon_temp_crit || channel == 0 ? 8 : 11);
+		else
+			regval = tmp401_temp_to_register(val, data->extended_range,
 						 attr == hwmon_temp_crit ? 8 : 4);
 		ret = regmap_write(regmap, reg, regval);
 		break;
 	case hwmon_temp_crit_hyst:
-		if (data->extended_range)
-			val = clamp_val(val, -64000, 191000);
-		else
-			val = clamp_val(val, 0, 127000);
+		if (data->kind != nct7719w) {
+			if (data->extended_range)
+				val = clamp_val(val, -64000, 191000);
+			else
+				val = clamp_val(val, 0, 127000);
+		}
 
 		reg = TMP401_TEMP_MSB[3][channel];
 		ret = regmap_read(regmap, reg, &regval);
 		if (ret < 0)
 			break;
-		temp = tmp401_register_to_temp(regval, data->extended_range);
-		val = clamp_val(val, temp - 255000, temp);
+		if (data->kind == nct7719w)
+			temp = nct7719w_register_to_temp(regval);
+		else
+			temp = tmp401_register_to_temp(regval, data->extended_range);
+		val = clamp_val(val, temp - (data->kind == nct7719w ?
+					     31000 : 255000), temp);
 		regval = ((temp - val) + 500) / 1000;
 		ret = regmap_write(regmap, TMP401_TEMP_CRIT_HYST, regval);
 		break;
@@ -397,7 +525,10 @@ static int tmp401_chip_read(struct device *dev, u32 attr, int channel, long *val
 		ret = regmap_read(data->regmap, TMP401_CONVERSION_RATE, &regval);
 		if (ret < 0)
 			return ret;
-		*val = (1 << (7 - min(regval, 7))) * 125;
+		if (data->kind == nct7719w)
+			*val = DIV_ROUND_CLOSEST(16000, 1 << min(regval, 8));
+		else
+			*val = (1 << (7 - min(regval, 7))) * 125;
 		break;
 	case hwmon_chip_temp_reset_history:
 		*val = 0;
@@ -409,6 +540,19 @@ static int tmp401_chip_read(struct device *dev, u32 attr, int channel, long *val
 	return 0;
 }
 
+static int nct7719w_set_convrate(struct regmap *regmap, long val)
+{
+	int rate;
+	int interval;
+
+	val = clamp_val(val, 63, 16000);
+	interval = 16000;
+	for (rate = 0; rate < 8 && val < interval; rate++)
+		interval /= 2;
+
+	return regmap_write(regmap, TMP401_CONVERSION_RATE, rate);
+}
+
 static int tmp401_set_convrate(struct regmap *regmap, long val)
 {
 	int rate;
@@ -434,7 +578,10 @@ static int tmp401_chip_write(struct device *dev, u32 attr, int channel, long val
 
 	switch (attr) {
 	case hwmon_chip_update_interval:
-		err = tmp401_set_convrate(regmap, val);
+		if (data->kind == nct7719w)
+			err = nct7719w_set_convrate(regmap, val);
+		else
+			err = tmp401_set_convrate(regmap, val);
 		break;
 	case hwmon_chip_temp_reset_history:
 		if (val != 1) {
@@ -547,13 +694,15 @@ static int tmp401_init_client(struct tmp401_data *data)
 	config_orig = config;
 	config &= ~TMP401_CONFIG_SHUTDOWN;
 
-	if (of_property_read_bool(data->client->dev.of_node, "ti,extended-range-enable")) {
-		/* Enable measurement over extended temperature range */
-		config |= TMP401_CONFIG_RANGE;
+	if (data->kind != nct7719w) {
+		if (of_property_read_bool(data->client->dev.of_node,
+					  "ti,extended-range-enable")) {
+			/* Enable measurement over extended temperature range */
+			config |= TMP401_CONFIG_RANGE;
+		}
+		data->extended_range = !!(config & TMP401_CONFIG_RANGE);
 	}
 
-	data->extended_range = !!(config & TMP401_CONFIG_RANGE);
-
 	if (config != config_orig) {
 		ret = regmap_write(regmap, TMP401_CONFIG, config);
 		if (ret < 0)
@@ -562,8 +711,8 @@ static int tmp401_init_client(struct tmp401_data *data)
 
 	ret = of_property_read_s32(data->client->dev.of_node, "ti,n-factor", &nfactor);
 	if (!ret) {
-		if (data->kind == tmp401) {
-			dev_err(&data->client->dev, "ti,tmp401 does not support n-factor correction\n");
+		if (data->kind == tmp401 || data->kind == nct7719w) {
+			dev_err(&data->client->dev, "device does not support n-factor correction\n");
 			return -EINVAL;
 		}
 		if (nfactor < -128 || nfactor > 127) {
@@ -577,8 +726,9 @@ static int tmp401_init_client(struct tmp401_data *data)
 
 	ret = of_property_read_u32(data->client->dev.of_node, "ti,beta-compensation", &val);
 	if (!ret) {
-		if (data->kind == tmp401 || data->kind == tmp411) {
-			dev_err(&data->client->dev, "ti,tmp401 or ti,tmp411 does not support beta compensation\n");
+		if (data->kind == tmp401 || data->kind == tmp411 ||
+		    data->kind == nct7719w) {
+			dev_err(&data->client->dev, "device does not support beta compensation\n");
 			return -EINVAL;
 		}
 		if (val > 15) {
@@ -605,6 +755,15 @@ static int tmp401_detect(struct i2c_client *client,
 
 	/* Detect and identify the chip */
 	reg = i2c_smbus_read_byte_data(client, TMP401_MANUFACTURER_ID_REG);
+	if (reg == NCT7719W_MANUFACTURER_ID) {
+		if (client->addr != 0x4d)
+			return -ENODEV;
+		reg = i2c_smbus_read_byte_data(client, TMP401_DEVICE_ID_REG);
+		if ((reg & NCT7719W_DEVICE_ID_MASK) != NCT7719W_DEVICE_ID)
+			return -ENODEV;
+		strscpy(info->type, "nct7719w", I2C_NAME_SIZE);
+		return 0;
+	}
 	if (reg != TMP401_MANUFACTURER_ID)
 		return -ENODEV;
 
@@ -665,7 +824,7 @@ static int tmp401_detect(struct i2c_client *client,
 static int tmp401_probe(struct i2c_client *client)
 {
 	static const char * const names[] = {
-		"TMP401", "TMP411", "TMP431", "TMP432", "TMP435"
+		"TMP401", "TMP411", "TMP431", "TMP432", "TMP435", "NCT7719W"
 	};
 	struct device *dev = &client->dev;
 	struct hwmon_channel_info *info;
@@ -714,7 +873,7 @@ static int tmp401_probe(struct i2c_client *client)
 		data->chip_channel_config[0] |= HWMON_C_TEMP_RESET_HISTORY;
 	}
 
-	if (data->kind == tmp432) {
+	if (data->kind == tmp432 || data->kind == nct7719w) {
 		data->temp_channel_config[2] = HWMON_T_INPUT | HWMON_T_MIN | HWMON_T_MAX |
 			HWMON_T_CRIT | HWMON_T_CRIT_HYST | HWMON_T_MIN_ALARM |
 			HWMON_T_MAX_ALARM | HWMON_T_CRIT_ALARM | HWMON_T_FAULT;
@@ -730,7 +889,10 @@ static int tmp401_probe(struct i2c_client *client)
 	if (IS_ERR(hwmon_dev))
 		return PTR_ERR(hwmon_dev);
 
-	dev_info(dev, "Detected TI %s chip\n", names[data->kind]);
+	if (data->kind == nct7719w)
+		dev_info(dev, "Detected Nuvoton %s chip\n", names[data->kind]);
+	else
+		dev_info(dev, "Detected TI %s chip\n", names[data->kind]);
 
 	return 0;
 }
@@ -741,6 +903,7 @@ static const struct of_device_id __maybe_unused tmp4xx_of_match[] = {
 	{ .compatible = "ti,tmp431", },
 	{ .compatible = "ti,tmp432", },
 	{ .compatible = "ti,tmp435", },
+	{ .compatible = "nuvoton,nct7719w", },
 	{ },
 };
 MODULE_DEVICE_TABLE(of, tmp4xx_of_match);
-- 
2.43.0

