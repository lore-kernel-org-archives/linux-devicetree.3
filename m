Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798897342;
	b=wJWtQSTnG8iPqSs6SH9Shsl/2R820cyII8nHvVJXv7cCagrANSPZrPoxiQqvrzLEXMHX
	 rcY0QXgMzKyKh9GIi7n6op8hZuAUi1KOP6TQnELuWQP9Ll9++HBJMg2YwN8JwnMeuvwY9
	 8qkX00mAcCAgGR0BiFYd9RokXqaYINXZsjXE5irwZ3apFdYirPc7Q7omlZxfnCOsja+GN
	 AaP5+8sBr2camPzTgTR1zx/xodz3Gor/ngmUAJ/w6tIBk+Kwo7vjIbzNUXzYZ0s8sxPeK
	 WXWPjpGwj3i+MAyIFnL+wLFpD9+od88H14tU2qI1qm1jLRcOHi0PLGMG8vwL5V7lXjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798897342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GXy9cF52F++7DQbviHGJ2NG9yR9G1s4pWxZB562xtpY=;
	b=19Qf7oICEUsZ9fTlbuAA93HGfzZNay/h9UcQvalR5Au6BHl8tnMASA0bYJvoTmqxP5Qq
	 bNFGC8ZITueceBKjyEK6LR2Mq+MjIvGoxTeQsuPN2LtQ24Rn8B9pAMVMoLXsh47nPcSvk
	 0nBSULuWXDH2zrIjShp0zg1/kdVfIPmsu28IU8VUfD/OzFz5MVbBD7y1230GtYcz9bkAT
	 36IlJuVRzHNQ47QC9xFMYnjgP1XiGmnLi2mgwvnL8FS3cqJOPirj2niZ6gk0xvdzpPsUA
	 inCuqTnMjkeuRF9TN2WkIYfaHmidsS5EkBbI3t3x+CDzkUmvV6889dj+Kcpu0xxbQVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="S/RIQHL8";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 547EB606A685
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 13:42:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 547EB606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S/RIQHL8
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ab327ff1bso5899782eec.0
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 05:42:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798897341; x=1799502141; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GXy9cF52F++7DQbviHGJ2NG9yR9G1s4pWxZB562xtpY=;
        b=S/RIQHL8kGXdZP5BvN+twKSljOnWT4j2inx7/kNlqJJ+qOS4UnHWUWNEmWBFDcECXW
         5CM7F7rchi1X9LUe7TjWKzvGVR4rdbZ0/5oy0ILlNk9QKr+UNB+c6dJnWmAEh2lKIC7o
         ZsdL8sQc6ktg8wbS/Ap9Is8xliyqXok24OlFsEwP+ZKnC23qIiWFv8YT+qskqCvbcNIE
         ioQ8lGXjnHIw1ol1hvIQhmOpJnU77a0m91aXuCKkYgW55vL+R6kDCtGcukgF0OLLE68s
         UMmrsDt1kYFvmVe4LJmikEkV5A/aMF9r+F6Vqzl9vyKwrripPDLT2OMPVYGGHMWlA0MS
         IOWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798897341; x=1799502141;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GXy9cF52F++7DQbviHGJ2NG9yR9G1s4pWxZB562xtpY=;
        b=kGam8eZetJBDIS3pD7LxTYPExDvSdCEqJl3Q/AsO4JIxdQ8/GvvXsSNET5gz+aSWpa
         4njdICqiKHaLgU7B2EtOYiTilDDtTFJAavX1ndaYpsQzoAfNvMqKuMe0bNNqmYo5iGk4
         8Uj6lKtNRHe10LnDrLZLpIXv74fpVvzh/TfrQvdF3b1JknXzqIDi14JlFFD20fKPYPbt
         YPn3ItKeYfHDeRQWyTZOw0K9hiC35fdv3rvTAeO0G6w2vOPyVJn1FdCFuirTbwcQs3OB
         pA+Sp0aVobyaQeOQoI/ksXxmWhVwf3nJ1H3gPWVEyrHRFuhb1WZCklDKNVgO35HlA5t/
         tPgg==
X-Forwarded-Encrypted: i=1; AL+hErE+H9x90e1NPMgGRHTgn3whWoZvR59HfeL/s37blj3C/SGw4PdFVvN23P5AMv1ME7MOlcS5wHIUcZwu@vger.kernel.org
X-Gm-Message-State: AB4q+uEpXkG9kP4akRBZHP/dUJhWwZC01aazE4JYmLSOZ+o+ynK1n649
	pIw08s5mTofN+BLQc8Wi/BsDQ2a3RSci3/afbEp2N+75lbccD7tBQZ6C
X-Gm-Gg: AZFdTZe72f0Htg7RLnlm9DMO/S4i2vi0ix0SMt56W1DTY/xChrO7gjeBLZCai6+ZEyG
	mihB104fkeFyMFz39j+5XscULoB41/WAnAojmMrv4z7s0SQsmOkIjNRky7fMfDJ6wLk8h8WCnrZ
	Q8c6outUs6dYA+2yKp/CVqrLX3AfqTvVNXFCfKYY0BN1/4+ebWn+p9cYcd4vvZMObFkzoOXKIil
	CRhIhOXHYkkrfOzahc7kExIEMwaGiwrXCKiii8ivkt6SsER18obp67mW+Urr5s9adAw4/sgeHJ/
	gud4c2rdkdjsWfEUuBzIDXMsul2EWeFFQNzC+wugHR4jHXw/6UsVF/fft6udgyeQ9RiB7WrklJv
	m/cnXGORyPf4VTDIeaiCABpZBhvlfmTNx6rtKE0scxi1kCrM6Ghqtsks1OzE24K0eAAZDNM06+S
	01UaZt/vbj4CQ/ztMobnQrsKPM2UgvxocW12wxumnkMjjQVXaw8RVJrxd/vZyqAQka1x8L23HLK
	bIKAecph+K85XUlQ9zk3vyfofUBMaGRMpwaihxDSdhbxCGLjIfKl9jNegOWqJyJYM4cDv2CzbtG
	h1+w+6CWLbzr2FVGjoQbXBFsY+gyp8fl3121OgiFODQF3ePftMECSyeokT91aJJEp2KUV8ctI1N
	e40n9SuB8gFtgFqXeFg==
X-Received: by 2002:a05:7300:7b8a:b0:386:9e9c:867 with SMTP id 5a478bee46e88-38b2795e64dmr60070036eec.10.1798897341216;
        Sat, 02 Jan 2027 05:42:21 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm109715292eec.11.2027.01.02.05.42.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:42:20 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: =?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Andrew Davis <afd@ti.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Michael Auer <mick@yoxcu.de>,
	Prachoday Sutar <prachodaysutar7@gmail.com>,
	River Zhou <riverzhou2000@163.com>,
	=?UTF-8?q?Matev=C5=BE=20Stopar?= <matevz.stopar@axis.com>,
	David Heidelberg <david@ixit.cz>,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] power: supply: bq27xxx: Add support for the BQ27220 fuel gauge
Date: Sat,  2 Jan 2027 19:12:02 +0530
Message-ID: <20270102134154.b080a46a1369fed1@lapis-mainline>
In-Reply-To: <20270102134154.841c551bf1a3dd4e@lapis-mainline>
References: <20270102134154.841c551bf1a3dd4e@lapis-mainline>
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

The BQ27220 is a single-cell CEDV fuel gauge. The standard commands that
the driver reads are at the usual addresses, and the full charge,
terminate discharge and system down bits of BatteryStatus() are where the
default flag layout has FC, SOC1 and SOCF.

The overtemperature bits are not: they are bits 10 and 11, while bits 14
and 15 report OCV completion and full discharge. Add an option for that.

The manual gives the unit of AveragePower() as mW, but the gauge counts in
10 mW, as the driver expects: at 4.06 V and -861 mA it read -350.

Data memory updates are not supported, the gauge runs with the
configuration it has.

Link: https://www.ti.com/lit/pdf/sluubd4
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 drivers/power/supply/bq27xxx_battery.c     | 51 ++++++++++++++++++++++
 drivers/power/supply/bq27xxx_battery_i2c.c |  2 +
 include/linux/power/bq27xxx_battery.h      |  1 +
 3 files changed, 54 insertions(+)

diff --git a/drivers/power/supply/bq27xxx_battery.c b/drivers/power/supply/bq27xxx_battery.c
index 5cc00501492d..62951a31850e 100644
--- a/drivers/power/supply/bq27xxx_battery.c
+++ b/drivers/power/supply/bq27xxx_battery.c
@@ -15,6 +15,7 @@
  * https://www.ti.com/product/bq27200
  * https://www.ti.com/product/bq27010
  * https://www.ti.com/product/bq27210
+ * https://www.ti.com/product/bq27220
  * https://www.ti.com/product/bq27500
  * https://www.ti.com/product/bq27510-g1
  * https://www.ti.com/product/bq27510-g2
@@ -79,6 +80,10 @@
 #define BQ27000_FLAG_FC		BIT(5)
 #define BQ27000_FLAG_CHGS	BIT(7) /* Charge state flag */
 
+/* BQ27220 has its overtemperature flags elsewhere */
+#define BQ27220_FLAG_OTD	BIT(10)
+#define BQ27220_FLAG_OTC	BIT(11)
+
 /* BQ27Z561 has different layout for Flags register */
 #define BQ27Z561_FLAG_FDC	BIT(4) /* Battery fully discharged */
 #define BQ27Z561_FLAG_FC	BIT(5) /* Battery fully charged */
@@ -198,6 +203,27 @@ static u8
 		[BQ27XXX_REG_SEDVF] = 0x77,
 		[BQ27XXX_REG_PKCFG] = 0x7C,
 	},
+	bq27220_regs[BQ27XXX_REG_MAX] = {
+		[BQ27XXX_REG_CTRL] = 0x00,
+		[BQ27XXX_REG_TEMP] = 0x06,
+		[BQ27XXX_REG_INT_TEMP] = 0x28,
+		[BQ27XXX_REG_VOLT] = 0x08,
+		[BQ27XXX_REG_AI] = 0x14,
+		[BQ27XXX_REG_FLAGS] = 0x0a,
+		[BQ27XXX_REG_TTE] = 0x16,
+		[BQ27XXX_REG_TTF] = 0x18,
+		[BQ27XXX_REG_TTES] = 0x1c,
+		[BQ27XXX_REG_TTECP] = INVALID_REG_ADDR,
+		[BQ27XXX_REG_NAC] = INVALID_REG_ADDR,
+		[BQ27XXX_REG_RC] = 0x10,
+		[BQ27XXX_REG_FCC] = 0x12,
+		[BQ27XXX_REG_CYCT] = 0x2a,
+		[BQ27XXX_REG_AE] = INVALID_REG_ADDR,
+		[BQ27XXX_REG_SOC] = 0x2c,
+		[BQ27XXX_REG_DCAP] = 0x3c,
+		[BQ27XXX_REG_AP] = 0x24,
+		BQ27XXX_DM_REG_ROWS,
+	},
 	bq2750x_regs[BQ27XXX_REG_MAX] = {
 		[BQ27XXX_REG_CTRL] = 0x00,
 		[BQ27XXX_REG_TEMP] = 0x06,
@@ -620,6 +646,26 @@ static enum power_supply_property bq27010_props[] = {
 	POWER_SUPPLY_PROP_VOLTAGE_MAX_DESIGN,
 };
 
+static enum power_supply_property bq27220_props[] = {
+	POWER_SUPPLY_PROP_STATUS,
+	POWER_SUPPLY_PROP_PRESENT,
+	POWER_SUPPLY_PROP_VOLTAGE_NOW,
+	POWER_SUPPLY_PROP_CURRENT_NOW,
+	POWER_SUPPLY_PROP_CAPACITY,
+	POWER_SUPPLY_PROP_CAPACITY_LEVEL,
+	POWER_SUPPLY_PROP_TEMP,
+	POWER_SUPPLY_PROP_TIME_TO_EMPTY_NOW,
+	POWER_SUPPLY_PROP_TIME_TO_FULL_NOW,
+	POWER_SUPPLY_PROP_TECHNOLOGY,
+	POWER_SUPPLY_PROP_CHARGE_FULL,
+	POWER_SUPPLY_PROP_CHARGE_NOW,
+	POWER_SUPPLY_PROP_CHARGE_FULL_DESIGN,
+	POWER_SUPPLY_PROP_CYCLE_COUNT,
+	POWER_SUPPLY_PROP_POWER_AVG,
+	POWER_SUPPLY_PROP_HEALTH,
+	POWER_SUPPLY_PROP_MANUFACTURER,
+};
+
 #define bq2750x_props bq27510g3_props
 #define bq2751x_props bq27510g3_props
 #define bq2752x_props bq27510g3_props
@@ -926,6 +972,7 @@ enum bq27xxx_dm_reg_id {
 
 #define bq27000_dm_regs NULL
 #define bq27010_dm_regs NULL
+#define bq27220_dm_regs NULL
 #define bq27500_dm_regs NULL
 #define bq2750x_dm_regs NULL
 #define bq2751x_dm_regs NULL
@@ -990,6 +1037,7 @@ static struct bq27xxx_dm_reg bq27426_dm_regs[] = {
 #define BQ27XXX_O_SOC_SI	BIT(6) /* SoC is single register */
 #define BQ27XXX_O_HAS_CI	BIT(7) /* has Capacity Inaccurate flag */
 #define BQ27XXX_O_MUL_CHEM	BIT(8) /* multiple chemistries supported */
+#define BQ27220_O_BITS		BIT(9)
 
 #define BQ27XXX_DATA(ref, key, opt) {		\
 	.opts = (opt),				\
@@ -1009,6 +1057,7 @@ static struct {
 } bq27xxx_chip_data[] = {
 	[BQ27000]   = BQ27XXX_DATA(bq27000,   0         , BQ27XXX_O_ZERO | BQ27XXX_O_SOC_SI | BQ27XXX_O_HAS_CI),
 	[BQ27010]   = BQ27XXX_DATA(bq27010,   0         , BQ27XXX_O_ZERO | BQ27XXX_O_SOC_SI | BQ27XXX_O_HAS_CI),
+	[BQ27220]   = BQ27XXX_DATA(bq27220,   0, BQ27220_O_BITS),
 	[BQ2750X]   = BQ27XXX_DATA(bq2750x,   0         , BQ27XXX_O_OTDC),
 	[BQ2751X]   = BQ27XXX_DATA(bq2751x,   0         , BQ27XXX_O_OTDC),
 	[BQ2752X]   = BQ27XXX_DATA(bq2752x,   0         , BQ27XXX_O_OTDC),
@@ -1819,6 +1868,8 @@ static bool bq27xxx_battery_overtemp(struct bq27xxx_device_info *di, u16 flags)
 {
 	if (di->opts & BQ27XXX_O_OTDC)
 		return flags & (BQ27XXX_FLAG_OTC | BQ27XXX_FLAG_OTD);
+	if (di->opts & BQ27220_O_BITS)
+		return flags & (BQ27220_FLAG_OTC | BQ27220_FLAG_OTD);
         if (di->opts & BQ27XXX_O_UTOT)
 		return flags & BQ27XXX_FLAG_OT;
 
diff --git a/drivers/power/supply/bq27xxx_battery_i2c.c b/drivers/power/supply/bq27xxx_battery_i2c.c
index 3104898ddbbb..3c74eaf684e0 100644
--- a/drivers/power/supply/bq27xxx_battery_i2c.c
+++ b/drivers/power/supply/bq27xxx_battery_i2c.c
@@ -229,6 +229,7 @@ static void bq27xxx_battery_i2c_remove(struct i2c_client *client)
 static const struct i2c_device_id bq27xxx_i2c_id_table[] = {
 	{ .name = "bq27200", .driver_data = BQ27000 },
 	{ .name = "bq27210", .driver_data = BQ27010 },
+	{ .name = "bq27220", .driver_data = BQ27220 },
 	{ .name = "bq27500", .driver_data = BQ2750X },
 	{ .name = "bq27510", .driver_data = BQ2751X },
 	{ .name = "bq27520", .driver_data = BQ2752X },
@@ -268,6 +269,7 @@ MODULE_DEVICE_TABLE(i2c, bq27xxx_i2c_id_table);
 static const struct of_device_id bq27xxx_battery_i2c_of_match_table[] = {
 	{ .compatible = "ti,bq27200" },
 	{ .compatible = "ti,bq27210" },
+	{ .compatible = "ti,bq27220" },
 	{ .compatible = "ti,bq27500" },
 	{ .compatible = "ti,bq27510" },
 	{ .compatible = "ti,bq27520" },
diff --git a/include/linux/power/bq27xxx_battery.h b/include/linux/power/bq27xxx_battery.h
index dad3119454c6..42c124903cb1 100644
--- a/include/linux/power/bq27xxx_battery.h
+++ b/include/linux/power/bq27xxx_battery.h
@@ -7,6 +7,7 @@
 enum bq27xxx_chip {
 	BQ27000 = 1, /* bq27000, bq27200 */
 	BQ27010, /* bq27010, bq27210 */
+	BQ27220,
 	BQ2750X, /* bq27500 deprecated alias */
 	BQ2751X, /* bq27510, bq27520 deprecated alias */
 	BQ2752X,
-- 
2.98.0

