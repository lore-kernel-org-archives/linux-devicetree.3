Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798899537;
	b=phLXjxoOMkEu93yECZYqbd6e9IsEnIFndzarAtH+e/GPB1+pYAVzH72aPegEjMqehX+7
	 bQZ6XK4mXX7v4z8EFlOedu9lAHAnGnGxdEkBbdUTJc/CIGOxLHQIthfIAGftXYmfKlSOD
	 PrM0NxUTNx9D3axu2DJ0orECjLD6bqeRy0vN2xR5vZuqF2ImvCRRTjaFIGVb7K4utq8hI
	 pE4QUAUzPIPqhX4NwomXGViF68+yZjPT8OGljnU8mG/8iHlulE/gcQpX2hcwmJ5vLCXen
	 U6JJ1G9ly2aM+tp8XiSVd2PcW3X5YYHi0SAFgtgnPCMK9NmvjWMzoCO2XKdL0GEBQ6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lfGQI2tT2wbLfHc0aA+2RMJ9ZyuqgFHH/B7VsNFFhPs=;
	b=mFdBT5aGFKxwCqw12LWc3LOdEgBTxkO5uuC5FBzlWSGMaYowKEluNYCRWPWI1DeBdsLA
	 zyl9O2OleHERSYb/4m20aWsSby3E1FEuaeBwztZUXP95875a9BG4tb4py5/0aeXX8ctzo
	 wegDQdT/TLDcnxXZYcj68mvU9CwkSFFc/+pFecSSyQ1ATIiJf6fdVvYMNEeU9IowKW5GV
	 SvI01DFP7oSpDsckOCUa+8J3wW5842eHuB1JDffAiwuFf+k9slIgvOnfTdgyPbqB7UOi4
	 VywovrVl82P5qdxY7lqKP6Z8SffHlPkyhf/GnGZo6VXLM3+yMQcKtVhbl5CiQdNGx9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sOM1fbEB;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B18606A684
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 14:18:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9B18606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sOM1fbEB
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38af265f23cso20942754eec.1
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 06:18:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798899536; x=1799504336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lfGQI2tT2wbLfHc0aA+2RMJ9ZyuqgFHH/B7VsNFFhPs=;
        b=sOM1fbEBFlZldtxqTFi9BAw0+DChlxpulNcU0pGi4ZHiOb1wfgeGA3C1rnPYPKVLnN
         4OtvF8bBrEckmYH4tpAmQEt/pAUjuI5S4wX6hLkmrxZwEHcV7hBL3Y6CJszqY/Mrc0KT
         535Mm5dBELVKvMTf9QIsegylOpNVmv57KBdm+VPAGV/fuj2/5hGR3kCCad/2ts+Y5cu6
         utclBI2lkqRSVW/kgDyxCU0/EMYSctI4hTW7yOIctZ5mgaF9t9WJEEuI95zUeffbG9jf
         hyvl8Viys1cDXsvJQNwLNgGRW5dfph1Q33jEy6VkEUJWFYIo5cmptfJH4n0PpwtIowL9
         fYKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798899536; x=1799504336;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lfGQI2tT2wbLfHc0aA+2RMJ9ZyuqgFHH/B7VsNFFhPs=;
        b=N0s76Nyx4vODlHgKVmxt0JeeV7ZSvQyrkyo1Ixi54H4osaJaTlQ3hAXfKBr9a94iGu
         pg5h49w8Fx1kPsVyiBg3JHiO/Bt1H6XFBGM2sVbPItHtVw8NefQPMnNADh4dmxOfJPDP
         LOJAi2L5uHlLdK+2ssG98l1ySElXUXHvoAWaFobMHIl5MoagWoUY/aKbQJNE2pU8Xcrv
         lsOdQiA7IUr2gmsL+x3e50xaKrBsExilUI4eBguVjXIl9Vp6zX/1Zm0v6ydtcpzgwgU8
         0rTm5GIsRxvjhOBlLKkN1IusOSDDVqdj4MLLTKJE1jmhjXRUv2hcJdE6GVjwTtlX+YUp
         r/yw==
X-Forwarded-Encrypted: i=1; AL+hErEdFhpWzsw9RQ0GTlW27uKWj7yPersOtHyPO05AUtr5L2YYxQz9skW51VIPt0GtGbg9Qg1Nj0EXa+YS@vger.kernel.org
X-Gm-Message-State: AB4q+uFYpKVwP/GjAazMCihh01pxflGqX1KZd00IYiOyX32x6R7DslO0
	O4W8xOZJajoFP9ZShph9qkisxoZVJK3T4zaQxGAnRFmHlSuOdtO1Pf75
X-Gm-Gg: AZFdTZdaa3HuSZ1wo5ji4e18qBnxf6+My//v9dnfV+igA/vqfnqPbXEf/xHJ2SPsHr1
	npVmypiSf3tBBvRg7eP+BgOz1c4aflLt9oZa7T+6iYETorRq9MnmZFrajoUyvgdEy9MvRhOP7Wt
	LiFlYiG77ZwoaZghnmjJS2AYjChBpfIcUc6QgNLF+NRNS2ZRdJSyAgbO7EZdW1Lnk2fZxQbGQbX
	HsRNo9Hs2iHTXBqmgoUGZY/wR1S57/V+JSLGoXEgAoDdlDClZL4z53oBJdFGLW3ZGG14PHF8yLK
	tHgEuu8FJYxQduR5Tf5zle1y2nJxjRoDPqueTgA7scib2e/ABXhMZoRQ7CBHucDPXchznCE7+pg
	IR5gcrlZpEqxakLNxUaurBZd9gecclzUM16kQZ7r9KCD8To/3ptODGwelsFP5b+6fX89ZeOoRp4
	JnrQ5z+NA5tNcXjWfAHIC9tbZGAoTowq6smnQQpIe771J/eRTYKq3wLBvReupgAfDQYp98WWGwo
	9bhTnWw0jCfHudDLjquvv8gEqoPR3UkVezLXk7FcRoK99Z1ii8RaEHwH9biYo6Gsr5MqthyNYGF
	YHcY9VKc8+/gST224RsCnzEbzSUG/vE3HEWleZDUUj79S6+Y6lkD3kMglRjclisge3RvvpGQIvO
	5l+2ZjudEPZIsWzIn
X-Received: by 2002:a05:7300:1888:b0:389:c27a:e550 with SMTP id 5a478bee46e88-38b27835666mr52045758eec.25.1798899535679;
        Sat, 02 Jan 2027 06:18:55 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm114719848eec.16.2027.01.02.06.18.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:18:55 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Badhri Jagan Sridharan <badhri@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Alexey Charkov <alchark@flipper.net>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH RFC 2/4] regulator: Add Silergy SY6862C power path switch driver
Date: Sat,  2 Jan 2027 19:48:36 +0530
Message-ID: <20270102141828.41b43c820fdff747@lapis-mainline>
In-Reply-To: <20270102141828.7594e14f3b2b21b3@lapis-mainline>
References: <20270102141828.7594e14f3b2b21b3@lapis-mainline>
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

The SY6862C connects VBUS of a USB Type-C port either to a 5 V supply or
to the input of a charger. Register both paths as regulators, for a Type-C
port controller to use. Only one of them conducts at a time: enabling one
selects it and disabling the selected one opens both, so a consumer has to
disable one before it enables the other.

The PamirAI Lapis One (RK3576) has one switch per port, each with an
FUSB302 behind it, and both feed one charger.

The switch powers up with the path to the charger closed, because a board
without battery power starts from it. Probe does not change that path, but
opens the 5 V path if it finds it closed. The regulator core turns the path
to the charger off like any other unused regulator, so a board that runs
from it needs the driver of its port controller to take it over before.

The switch acknowledges writes that it ignores: those to CTRL1 and CTRL3
while it is busy, and those to CTRL1, which selects the path, after a fault
until the status register was read. Wait for the busy flag, read the status
before changing the path and check the result of these writes.

A fault opens the path. The driver does not close it on its own, because
VBUS may still be too high. It is closed again when the consumer disables
and enables the regulator.

The port controller reaches the CC lines through the switch as well. The
switch powers up with this CC path open, so close it in probe.

Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 MAINTAINERS                           |   1 +
 drivers/regulator/Kconfig             |  11 +
 drivers/regulator/Makefile            |   1 +
 drivers/regulator/sy6862c-regulator.c | 330 ++++++++++++++++++++++++++
 4 files changed, 343 insertions(+)
 create mode 100644 drivers/regulator/sy6862c-regulator.c

diff --git a/MAINTAINERS b/MAINTAINERS
index fe12794fe0d8..8ae0825f73cb 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -27765,6 +27765,7 @@ SY6862C REGULATOR DRIVER
 M:	Utsav Balar <utsavbalar1231@gmail.com>
 S:	Maintained
 F:	Documentation/devicetree/bindings/regulator/silergy,sy6862c.yaml
+F:	drivers/regulator/sy6862c-regulator.c
 
 SY8106A REGULATOR DRIVER
 M:	Icenowy Zheng <icenowy@aosc.io>
diff --git a/drivers/regulator/Kconfig b/drivers/regulator/Kconfig
index aba6a81aedd1..742f47f6083e 100644
--- a/drivers/regulator/Kconfig
+++ b/drivers/regulator/Kconfig
@@ -1631,6 +1631,17 @@ config REGULATOR_SUN20I
 	help
 	  This driver supports the internal LDOs in the Allwinner D1 SoC.
 
+config REGULATOR_SY6862C
+	tristate "Silergy SY6862C USB Type-C power path switch"
+	depends on I2C && OF
+	select REGMAP_I2C
+	help
+	  This driver supports the Silergy SY6862C USB Type-C power path
+	  switch, which carries VBUS either from a board supply out to the
+	  connector or from the connector in to a charger.
+
+	  Say M here to build it as a module named sy6862c-regulator.
+
 config REGULATOR_SY7636A
 	tristate "Silergy SY7636A voltage regulator"
 	depends on I2C
diff --git a/drivers/regulator/Makefile b/drivers/regulator/Makefile
index dbde398ebe46..a8e7cb320907 100644
--- a/drivers/regulator/Makefile
+++ b/drivers/regulator/Makefile
@@ -185,6 +185,7 @@ obj-$(CONFIG_REGULATOR_STM32_PWR) += stm32-pwr.o
 obj-$(CONFIG_REGULATOR_STPMIC1) += stpmic1_regulator.o
 obj-$(CONFIG_REGULATOR_STW481X_VMMC) += stw481x-vmmc.o
 obj-$(CONFIG_REGULATOR_SUN20I) += sun20i-regulator.o
+obj-$(CONFIG_REGULATOR_SY6862C) += sy6862c-regulator.o
 obj-$(CONFIG_REGULATOR_SY7636A) += sy7636a-regulator.o
 obj-$(CONFIG_REGULATOR_SY8106A) += sy8106a-regulator.o
 obj-$(CONFIG_REGULATOR_SY8824X) += sy8824x.o
diff --git a/drivers/regulator/sy6862c-regulator.c b/drivers/regulator/sy6862c-regulator.c
new file mode 100644
index 000000000000..91bb47a484c0
--- /dev/null
+++ b/drivers/regulator/sy6862c-regulator.c
@@ -0,0 +1,330 @@
+// SPDX-License-Identifier: GPL-2.0-only
+//
+// Regulator driver for the Silergy SY6862C USB Type-C power path switch
+//
+// Copyright (c) 2026 Utsav Balar
+
+#include <linux/bitfield.h>
+#include <linux/cleanup.h>
+#include <linux/delay.h>
+#include <linux/gpio/consumer.h>
+#include <linux/i2c.h>
+#include <linux/iopoll.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/of.h>
+#include <linux/regmap.h>
+#include <linux/regulator/driver.h>
+#include <linux/regulator/of_regulator.h>
+
+#define SY6862C_STATUS			0x00
+
+#define SY6862C_CTRL1			0x01
+#define SY6862C_CTRL1_POWER_ENB		BIT(7)
+#define SY6862C_CTRL1_HV_DR		BIT(2)
+#define SY6862C_CTRL1_CH_SEL		BIT(1)
+#define SY6862C_CTRL1_PATH		\
+	(SY6862C_CTRL1_POWER_ENB | SY6862C_CTRL1_HV_DR | SY6862C_CTRL1_CH_SEL)
+#define SY6862C_CTRL1_PATH_SOURCE	SY6862C_CTRL1_HV_DR
+#define SY6862C_CTRL1_PATH_SINK		SY6862C_CTRL1_CH_SEL
+
+#define SY6862C_CTRL3			0x03
+#define SY6862C_CTRL3_BUSY		BIT(7)
+#define SY6862C_CTRL3_OVP_SET		GENMASK(6, 4)
+
+#define SY6862C_CTRL4			0x04
+#define SY6862C_CTRL4_CC_BPS		GENMASK(7, 6)
+#define SY6862C_CTRL4_VCONN		GENMASK(5, 4)
+
+#define SY6862C_BUSY_POLL_US		500
+#define SY6862C_BUSY_TIMEOUT_US		400000
+#define SY6862C_ENABLE_DELAY_US		10000
+#define SY6862C_VCONN_SETTLE_US		150
+
+/* Trip points selected by SY6862C_CTRL3_OVP_SET, in microvolts */
+static const u32 sy6862c_ovp_limits[] = {
+	6000000, 8400000, 11100000, 12100000,
+	14200000, 17900000, 21600000, 23700000,
+};
+
+struct sy6862c {
+	struct regmap *regmap;
+	/* Protects CTRL1, which both paths share */
+	struct mutex lock;
+};
+
+static int sy6862c_wait_ready(struct regmap *regmap)
+{
+	unsigned int ctrl3;
+	int ret, err;
+
+	/* Keep polling through bus errors while the switch is busy */
+	err = read_poll_timeout(regmap_read, ret,
+				!ret && !(ctrl3 & SY6862C_CTRL3_BUSY),
+				SY6862C_BUSY_POLL_US, SY6862C_BUSY_TIMEOUT_US,
+				false, regmap, SY6862C_CTRL3, &ctrl3);
+
+	return err ? ret ?: err : 0;
+}
+
+/*
+ * The switch ignores writes to CTRL1 and CTRL3 while it is BUSY, and writes to
+ * CTRL1 after a fault until STATUS was read. It acknowledges them all the same,
+ * so check that the value landed.
+ */
+static int sy6862c_update_bits(struct regmap *regmap, unsigned int reg,
+			       unsigned int mask, unsigned int val)
+{
+	unsigned int tmp;
+	int ret, err;
+
+	ret = sy6862c_wait_ready(regmap);
+	if (ret)
+		return ret;
+
+	if (reg == SY6862C_CTRL1) {
+		ret = regmap_read(regmap, SY6862C_STATUS, &tmp);
+		if (ret)
+			return ret;
+	}
+
+	ret = regmap_update_bits(regmap, reg, mask, val);
+	if (ret)
+		return ret;
+
+	/* A change of the path can make it busy again */
+	err = read_poll_timeout(regmap_read, ret, !ret,
+				SY6862C_BUSY_POLL_US, SY6862C_BUSY_TIMEOUT_US,
+				false, regmap, reg, &tmp);
+	if (err)
+		return ret ?: err;
+
+	return (tmp & mask) == val ? 0 : -EIO;
+}
+
+/* Only one path conducts at a time, this opens whichever it is */
+static int sy6862c_open_paths(struct regmap *regmap)
+{
+	return sy6862c_update_bits(regmap, SY6862C_CTRL1,
+				   SY6862C_CTRL1_POWER_ENB,
+				   SY6862C_CTRL1_POWER_ENB);
+}
+
+/*
+ * The port controller reaches the CC lines through the switch, which powers up
+ * with this path open and its own Rd on the connector. VCONN has to be on for
+ * the switch to drop that Rd and hand the lines over.
+ */
+static int sy6862c_enable_cc_bypass(struct regmap *regmap)
+{
+	int ret, err;
+
+	ret = regmap_set_bits(regmap, SY6862C_CTRL4, SY6862C_CTRL4_VCONN);
+	if (!ret) {
+		fsleep(SY6862C_VCONN_SETTLE_US);
+		ret = regmap_set_bits(regmap, SY6862C_CTRL4,
+				      SY6862C_CTRL4_CC_BPS);
+		fsleep(SY6862C_VCONN_SETTLE_US);
+	}
+
+	/* A failed write may have reached the switch, so always clear VCONN */
+	err = regmap_clear_bits(regmap, SY6862C_CTRL4, SY6862C_CTRL4_VCONN);
+
+	return ret ?: err;
+}
+
+static int sy6862c_enable(struct regulator_dev *rdev)
+{
+	struct sy6862c *sy = rdev_get_drvdata(rdev);
+	int ret;
+
+	guard(mutex)(&sy->lock);
+
+	ret = sy6862c_update_bits(sy->regmap, SY6862C_CTRL1,
+				  rdev->desc->enable_mask,
+				  rdev->desc->enable_val);
+	/* A failed write may have reached the switch */
+	if (ret)
+		sy6862c_open_paths(sy->regmap);
+
+	return ret;
+}
+
+static int sy6862c_disable(struct regulator_dev *rdev)
+{
+	struct sy6862c *sy = rdev_get_drvdata(rdev);
+	unsigned int ctrl1;
+	int ret;
+
+	guard(mutex)(&sy->lock);
+
+	/* The other path may have been closed since, leave that one alone */
+	ret = regmap_read(sy->regmap, SY6862C_CTRL1, &ctrl1);
+	if (!ret && (ctrl1 & rdev->desc->enable_mask) != rdev->desc->enable_val)
+		return 0;
+
+	return sy6862c_open_paths(sy->regmap);
+}
+
+static int sy6862c_set_ovp_limit(struct regmap *regmap, u32 lim_uV)
+{
+	unsigned int sel;
+
+	for (sel = 0; sel < ARRAY_SIZE(sy6862c_ovp_limits); sel++)
+		if (sy6862c_ovp_limits[sel] == lim_uV)
+			return sy6862c_update_bits(regmap, SY6862C_CTRL3,
+						   SY6862C_CTRL3_OVP_SET,
+						   FIELD_PREP(SY6862C_CTRL3_OVP_SET, sel));
+
+	return -EINVAL;
+}
+
+static const struct regulator_ops sy6862c_ops = {
+	.enable = sy6862c_enable,
+	.disable = sy6862c_disable,
+	.is_enabled = regulator_is_enabled_regmap,
+};
+
+static const struct regulator_desc sy6862c_vbus_desc = {
+	.name = "vbus",
+	.supply_name = "vin",
+	.ops = &sy6862c_ops,
+	.type = REGULATOR_VOLTAGE,
+	.owner = THIS_MODULE,
+	.n_voltages = 1,
+	.fixed_uV = 5000000,
+	.enable_reg = SY6862C_CTRL1,
+	.enable_mask = SY6862C_CTRL1_PATH,
+	.enable_val = SY6862C_CTRL1_PATH_SOURCE,
+};
+
+static const struct regulator_desc sy6862c_vchg_desc = {
+	.name = "vchg",
+	.of_match = "vchg",
+	.ops = &sy6862c_ops,
+	.type = REGULATOR_VOLTAGE,
+	.owner = THIS_MODULE,
+	.enable_reg = SY6862C_CTRL1,
+	.enable_mask = SY6862C_CTRL1_PATH,
+	.enable_val = SY6862C_CTRL1_PATH_SINK,
+};
+
+/* Reading STATUS clears the latched faults */
+static bool sy6862c_precious_reg(struct device *dev, unsigned int reg)
+{
+	return reg == SY6862C_STATUS;
+}
+
+static const struct regmap_config sy6862c_regmap_config = {
+	.reg_bits = 8,
+	.val_bits = 8,
+	.max_register = SY6862C_CTRL4,
+	.precious_reg = sy6862c_precious_reg,
+};
+
+static int sy6862c_probe(struct i2c_client *client)
+{
+	struct regulator_config config = { };
+	struct device *dev = &client->dev;
+	struct regulator_dev *rdev;
+	struct device_node *vchg;
+	struct gpio_desc *enable;
+	struct regmap *regmap;
+	struct sy6862c *sy;
+	unsigned int ctrl1;
+	u32 lim_uV = 6000000;
+	int ret;
+
+	sy = devm_kzalloc(dev, sizeof(*sy), GFP_KERNEL);
+	if (!sy)
+		return -ENOMEM;
+
+	regmap = devm_regmap_init_i2c(client, &sy6862c_regmap_config);
+	if (IS_ERR(regmap))
+		return dev_err_probe(dev, PTR_ERR(regmap),
+				     "failed to init regmap\n");
+
+	sy->regmap = regmap;
+	ret = devm_mutex_init(dev, &sy->lock);
+	if (ret)
+		return ret;
+
+	enable = devm_gpiod_get_optional(dev, "enable", GPIOD_OUT_HIGH);
+	if (IS_ERR(enable))
+		return dev_err_probe(dev, PTR_ERR(enable),
+				     "failed to get the enable GPIO\n");
+	if (enable)
+		fsleep(SY6862C_ENABLE_DELAY_US);
+
+	ret = sy6862c_wait_ready(regmap);
+	if (ret)
+		return dev_err_probe(dev, ret, "no answer from the switch\n");
+
+	ret = sy6862c_enable_cc_bypass(regmap);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to close the CC bypass\n");
+
+	/*
+	 * The port must not source before its controller asks for it. Leave the
+	 * path to VCHG as it is: the system may run from a closed one, and
+	 * closing an open one is for the port controller to decide.
+	 */
+	ret = regmap_read(regmap, SY6862C_CTRL1, &ctrl1);
+	if (!ret && (ctrl1 & SY6862C_CTRL1_PATH) != SY6862C_CTRL1_PATH_SINK)
+		ret = sy6862c_open_paths(regmap);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to stop sourcing\n");
+
+	/* The limit survives a warm start, so always set it */
+	vchg = of_get_child_by_name(dev->of_node, "vchg");
+	of_property_read_u32(vchg, "silergy,ovp-microvolt", &lim_uV);
+	of_node_put(vchg);
+	ret = sy6862c_set_ovp_limit(regmap, lim_uV);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "failed to set the over-voltage limit\n");
+
+	config.dev = dev;
+	config.regmap = regmap;
+	config.driver_data = sy;
+	config.of_node = dev->of_node;
+	config.init_data = of_get_regulator_init_data(dev, dev->of_node,
+						      &sy6862c_vbus_desc);
+	if (!config.init_data)
+		return -ENOMEM;
+
+	rdev = devm_regulator_register(dev, &sy6862c_vbus_desc, &config);
+	if (IS_ERR(rdev))
+		return dev_err_probe(dev, PTR_ERR(rdev),
+				     "failed to register the vbus regulator\n");
+
+	/* The core takes these from the vchg node */
+	config.init_data = NULL;
+	config.of_node = NULL;
+	rdev = devm_regulator_register(dev, &sy6862c_vchg_desc, &config);
+	if (IS_ERR(rdev))
+		return dev_err_probe(dev, PTR_ERR(rdev),
+				     "failed to register the vchg regulator\n");
+
+	return 0;
+}
+
+static const struct of_device_id sy6862c_of_match[] = {
+	{ .compatible = "silergy,sy6862c" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, sy6862c_of_match);
+
+static struct i2c_driver sy6862c_driver = {
+	.driver = {
+		.name = "sy6862c",
+		.of_match_table = sy6862c_of_match,
+		.probe_type = PROBE_PREFER_ASYNCHRONOUS,
+	},
+	.probe = sy6862c_probe,
+};
+module_i2c_driver(sy6862c_driver);
+
+MODULE_AUTHOR("Utsav Balar <utsavbalar1231@gmail.com>");
+MODULE_DESCRIPTION("Silergy SY6862C USB Type-C power path switch regulator");
+MODULE_LICENSE("GPL");
-- 
2.98.0

