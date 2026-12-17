Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538185;
	b=HUG76Q8k/BNVzx1fISuZR0uN0yYM25m1AOMtKfh66KT4rirSJPdiKLR58IMrW7ELxD+6
	 TGz/WMnd+zlHT+CuiIy6AqJxVbjBLuKF2ebd9SMfSuNJLKeR5B/XbAOtqkqVbcdPJBqxt
	 XnftQxktj16r2duHevmFQKYReGagS4MzZfiKWuQrMlurSmnzaThXW3/CgYhC7ycUHrUeL
	 FDgp0IRQpQIy5j+crbZt5LXOlHRp9a5GzZWAggibmiOUBI0+umaEAo2G4cOoSCBQjzT6C
	 sqyvE9PmRojUK3t7XV0Mh6xwsVQyWbHii47Sl7yU67SWbaZsxYXzSLoHBZGA1A6Ab8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538185;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:
	 X-Source-IP:X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=jUVVD9j+z0fa/WBPoD6wRhRewedRzCI3FXq6tBpXS20=;
	b=gEpcnMPhbaoknMmM2ylgV0WFVmbNMJYP/R6QWvgDxI0VVp2HMprqE2yxWSppllzCHgxL
	 8CGnh3HBerb3QW5u0Aqwmho4TXSsZt8nqWJKsJp+Mo+ATY5kmI2vWmwO/QYOuqW67qYvV
	 MfiYoUH8gdLVsNnPlsJWDYJAJIkmL0K0qkdXm6cRqRsjteUecl6tMGryUX6tFG5R7/6Li
	 G/FUro7IVPzCJ0yc79tuQfoKtlLSFocX5nPZMKOox9cZjcGF3yVE8mxfXFAJB5k9e6GcO
	 P/9ZjxGOt1d9IuV3WBm2XcmpBDgpAr3kVLCmQ2L9qPYB2c7YsOAwJkurrTz0BSN5vgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=OZ3yJNAD;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84754606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 20:09:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84754606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=OZ3yJNAD
Received: from eig-obgw-6006b.ext.cloudfilter.net ([10.0.30.211])
	by cmsmtp with ESMTPS
	id eFbAx3h3uVK9UeHnNxIZLq; Thu, 17 Dec 2026 20:09:45 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id eHnNx0EjLdTimeHnNxRV5l; Thu, 17 Dec 2026 20:09:45 +0000
X-Authority-Analysis: v=2.4 cv=VbD3PEp9 c=1 sm=1 tr=0 ts=6b244189
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=XYAwZIGsAAAA:8 a=BxgfbMJPAAAA:8
 a=_jlGtV7tAAAA:8 a=QyXUC8HyAAAA:8 a=QbxBmeSOYeWxQl6cRYMA:9
 a=E8ToXWR_bxluHZ7gmE-Z:22 a=-j4ASRGczZqhCHD74e4j:22 a=nlm17XC03S6CtCLSeiRr:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=jUVVD9j+z0fa/WBPoD6wRhRewedRzCI3FXq6tBpXS20=; b=OZ3yJNAD61Lu
	q0xAKNKx1H6Mlk8JCeqpO5uvACWSWxqe3YVsY4B0NgRDHKRYynJOv/6SdI7sae64RY6WBQ7hXMbZu
	mSNcRmt5rw9Kw6kpEMgcSLjBOo26Cp5RsJdwPekc6v6IPHm9x7yOnzTzP5fnZ6x3TSRBDrCpeuKJc
	5KY4YOEBqR+0RN5rsrmLobjECMrWT+JcvZ/kk33k0yYo4PTjOszirtZOrAWWVwZ4ZjU0fWsfdw7x2
	au0vmUZVMAStANrAgrio62FmrMfyJ55Xc3qjXdW20+7FN44pkLmSP5vuzXLGh4Qy74ryR71MZ3AJ2
	/j88khVZj1kbDfLdsO7iWQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:59180 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xeHnM-00000004AKe-3DIs;
	Fri, 18 Dec 2026 01:39:44 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: linux-hwmon@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	devicetree@vger.kernel.org,
	Sheng-Yuan Huang <syhuang3@nuvoton.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6/6] hwmon: (emc1403) Add support for Nuvoton NCT7719W
Date: Thu, 17 Dec 2026 12:09:24 -0800
Message-ID: <20261217200924.989903-7-linux@roeck-us.net>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261217200924.989903-1-linux@roeck-us.net>
References: <20261217200924.989903-1-linux@roeck-us.net>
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
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xeHnM-00000004AKe-3DIs
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:59180
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 44
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfCu/gqdV0VdSOp22Kb2VrndJjp7vzmmUJl2Hqw9alixcax88O6W4E4s7e26EI5OSCVjiU7wgJblrfP9jrvzYgvCpF/TX+Mf4xdBXHAWBTirS/gHWQC5S
 mklk7OiKTL5vKuUieZZmxwhVp7jHqD+56PwSHKklmVAOYG1hDTCK0uNz/55BzmDZLqk/0pQTQ7g17J/xpQJ73aW7dpt/UtuG6OMGy6qJgxjtLVZvbT4Z8W/k

Add support for the Nuvoton NCT7719W 3-channel (1 local, 2 remote)
thermal sensor to the emc1403 driver.

The NCT7719W shares the EMC1403 register layout for temperature inputs,
limits, status, fault, hysteresis, and conversion rate registers, with a
few differences handled by the driver:
- Registers 0x03..0x08 use separate write addresses at 0x09..0x0e
  (reg + 6).
- Temperature and limit values use signed two's complement format (like
  EMC1428), with 8-bit resolution for local temperature (no 0x29 LSB
  register) and 11-bit resolution for remote channels.
- Hysteresis (0x21) applies only to critical limits and is limited to
  5 bits (0..31 degrees C).
- Conversion rates are supported from 0x00 to 0x08 (0.0625 Hz to 16 Hz).
- Identification uses I2C address 0x4d, manufacturer ID 0x5c (0xfe),
  and die revision 0x13 (0xff).

The undocumented non-standard "power_state" attribute is explicitly not
supported for NCT7719W.

Cc: Sheng-Yuan Huang <syhuang3@nuvoton.com>
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
---
 Documentation/hwmon/emc1403.rst | 14 +++++++
 drivers/hwmon/Kconfig           |  6 +--
 drivers/hwmon/emc1403.c         | 73 ++++++++++++++++++++++++++++++++-
 3 files changed, 89 insertions(+), 4 deletions(-)

diff --git a/Documentation/hwmon/emc1403.rst b/Documentation/hwmon/emc1403.rst
index ce258f0fccc6..8af5900b6620 100644
--- a/Documentation/hwmon/emc1403.rst
+++ b/Documentation/hwmon/emc1403.rst
@@ -56,6 +56,14 @@ Supported chips:
 	- https://ww1.microchip.com/downloads/aemDocuments/documents/OTH/ProductDocuments/DataSheets/20005275A.pdf
 	- https://ww1.microchip.com/downloads/en/DeviceDoc/EMC1438%20DS%20Rev.%201.0%20(04-29-10).pdf
 
+  * Nuvoton NCT7719W
+
+    Addresses scanned: I2C 0x4d
+
+    Prefix: 'nct7719'
+
+    Datasheet: Available from Nuvoton upon request
+
 Author:
     Kalhan Trisal <kalhan.trisal@intel.com>
 
@@ -69,6 +77,12 @@ contain up to eight temperature sensors. EMC14x2 support two sensors
 two external), EMC14x4 support four sensors (one internal, three external),
 and EMC14x8 support eight sensors (one internal, seven external).
 
+The Nuvoton NCT7719W is register-compatible with EMC14x3 for most monitoring
+and limit registers and supports three sensors (one 8-bit internal sensor
+and two 11-bit external sensors) using signed two's complement data format.
+On NCT7719W, hysteresis applies only to critical limits (0 to 31 degrees C),
+and conversion rates up to 16 Hz are supported.
+
 The chips implement three limits for each sensor: low (tempX_min), high
 (tempX_max) and critical (tempX_crit.) The chips also implement an
 hysteresis mechanism which applies to high and critical limits. The relative
diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index 2513ad19b0f5..124f359fefe0 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -2192,12 +2192,12 @@ config SENSORS_EIC7700_PVT
 	  called eic7700-pvt.
 
 config SENSORS_EMC1403
-	tristate "SMSC EMC1403/23 thermal sensor"
+	tristate "SMSC EMC1403/23 and compatible thermal sensors"
 	depends on I2C
 	select REGMAP_I2C
 	help
-	  If you say yes here you get support for the SMSC EMC1403/23
-	  temperature monitoring chip.
+	  If you say yes here you get support for the SMSC EMC14xx and
+	  Nuvoton NCT7719W temperature monitoring chips.
 
 	  Threshold values can be configured using sysfs.
 	  Data from the different diodes are accessible via sysfs.
diff --git a/drivers/hwmon/emc1403.c b/drivers/hwmon/emc1403.c
index 4df7f6e55d9d..d52d201aec67 100644
--- a/drivers/hwmon/emc1403.c
+++ b/drivers/hwmon/emc1403.c
@@ -79,13 +79,43 @@ static struct attribute *emc1403_attrs[] = {
 };
 ATTRIBUTE_GROUPS(emc1403);
 
+static int nct7719_detect(struct i2c_client *client,
+			  struct i2c_board_info *info)
+{
+	int rev, config, convrate, hyst;
+
+	if (client->addr != 0x4d)
+		return -ENODEV;
+
+	if (!i2c_check_functionality(client->adapter, I2C_FUNC_SMBUS_BYTE_DATA))
+		return -ENODEV;
+
+	rev = i2c_smbus_read_byte_data(client, THERMAL_REVISION_REG);
+	if (rev != 0x13)
+		return -ENODEV;
+
+	config = i2c_smbus_read_byte_data(client, 0x03);
+	convrate = i2c_smbus_read_byte_data(client, 0x04);
+	hyst = i2c_smbus_read_byte_data(client, 0x21);
+	if (config < 0 || convrate < 0 || hyst < 0)
+		return -ENODEV;
+
+	if ((config & 0x1e) || convrate > 0x08 || (hyst & 0xe0))
+		return -ENODEV;
+
+	strscpy(info->type, "nct7719", I2C_NAME_SIZE);
+	return 0;
+}
+
 static int emc1403_detect(struct i2c_client *client,
 			struct i2c_board_info *info)
 {
 	int id;
-	/* Check if thermal chip is SMSC and EMC1403 or EMC1423 */
+	/* Check if thermal chip is SMSC EMC14xx or Nuvoton NCT7719W */
 
 	id = i2c_smbus_read_byte_data(client, THERMAL_SMSC_ID_REG);
+	if (id == 0x5c)
+		return nct7719_detect(client, info);
 	if (id != 0x5d)
 		return -ENODEV;
 
@@ -166,6 +196,33 @@ static const struct regmap_config emc1403_regmap_config = {
 	.volatile_reg = emc1403_regmap_is_volatile,
 };
 
+static int nct7719_reg_read(void *context, unsigned int reg, unsigned int *val)
+{
+	struct i2c_client *client = context;
+	int ret;
+
+	ret = i2c_smbus_read_byte_data(client, reg);
+	if (ret < 0)
+		return ret;
+	*val = ret;
+	return 0;
+}
+
+static int nct7719_reg_write(void *context, unsigned int reg, unsigned int val)
+{
+	struct i2c_client *client = context;
+
+	if (reg >= 0x03 && reg <= 0x08)
+		reg += 6;
+
+	return i2c_smbus_write_byte_data(client, reg, val);
+}
+
+static const struct regmap_bus nct7719_regmap_bus = {
+	.reg_read = nct7719_reg_read,
+	.reg_write = nct7719_reg_write,
+};
+
 enum emc1403_reg_map {temp_min, temp_max, temp_crit, temp_input};
 
 static u8 ema1403_temp_map[] = {
@@ -682,6 +739,14 @@ static const struct emc1403_chip_data emc1428_chip_data = {
 	.has_max_hyst = true,
 };
 
+static const struct emc1403_chip_data nct7719_chip_data = {
+	.regmap_bus = &nct7719_regmap_bus,
+	.num_channels = 3,
+	.max_hyst = 31,
+	.max_convrate = 8,
+	.is_signed = true,
+};
+
 /* Last digit of chip name indicates number of channels */
 static const struct i2c_device_id emc1403_idtable[] = {
 	{ .name = "emc1402", .driver_data = (kernel_ulong_t)&emc1402_chip_data },
@@ -696,6 +761,7 @@ static const struct i2c_device_id emc1403_idtable[] = {
 	{ .name = "emc1428", .driver_data = (kernel_ulong_t)&emc1428_chip_data },
 	{ .name = "emc1438", .driver_data = (kernel_ulong_t)&emc1428_chip_data },
 	{ .name = "emc1442", .driver_data = (kernel_ulong_t)&emc1402_chip_data },
+	{ .name = "nct7719", .driver_data = (kernel_ulong_t)&nct7719_chip_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, emc1403_idtable);
@@ -711,6 +777,10 @@ static int emc1403_probe(struct i2c_client *client)
 	if (!chip)
 		return -EINVAL;
 
+	if (chip->regmap_bus &&
+	    !i2c_check_functionality(client->adapter, I2C_FUNC_SMBUS_BYTE_DATA))
+		return -EOPNOTSUPP;
+
 	ret = devm_regulator_get_enable(&client->dev, "vdd");
 	if (ret)
 		return dev_err_probe(&client->dev, ret,
@@ -751,6 +821,7 @@ static const struct of_device_id emc1403_of_match[] = {
 	{ .compatible = "smsc,emc1403", .data = &emc1403_chip_data },
 	{ .compatible = "smsc,emc1404", .data = &emc1404_chip_data },
 	{ .compatible = "smsc,emc1428", .data = &emc1428_chip_data },
+	{ .compatible = "nuvoton,nct7719", .data = &nct7719_chip_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, emc1403_of_match);
-- 
2.45.2

