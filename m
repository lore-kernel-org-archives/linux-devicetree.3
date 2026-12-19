Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695822;
	b=MPKJpZaINRL7WyaCw6RwQHFyfbgJCNbBoPxDppHQUuwT7+u1kQIFpOd+FbxJGg3yrPsU
	 iB8AeYiWvikKTw94UWVXxFbeiDZiDD1wW1jT6j9SKPph6vOgswGHGs1LkolzcA2TWlm/w
	 o5X+yJ0POTB9NyskfrnxUIfp3A0jR07ThyxZ2wAfDJa6ZVlrkVuT5P210ox3aBF1hZ4Tg
	 nzTAjXjTfPDdLJZrUSkLvtLrEwREKyv0ZYFdH++nypH41r2wA2QoT2wcQZ4EbWEp72UxQ
	 ckki5wvHoN5/haFUQaw1ynY/ol2YSrbBltSYB9sgSPENUKeylxKxPMCZyliD7YGXa2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RuxSZv157ZdLCiKvnHEmR1BfYJtzK0oHb0/XwQgZSvk=;
	b=K5Hlrj46nNsv2KauKUNlgHsLbAXwW69U1USOjVtrNTwnEtG2Jo8cQ7qqXjs21cx3ScNj
	 geZQ+QbwakMx9vDvOEtFPJInQQ08LwLCHe4nrKoy2i8hwnV/eIsbjxpsa1fTNCh/PxnnP
	 1VYnI9JN4LZm3kcRUfDa85URXSxHD0Gtzu76wE3Af1ZEUGT97VMz4ZXK8BZI2fNDwhWDD
	 EZgOuAbI5ulSKf2V6iRiSqRxQ33nmxCzI48xDG1N3OLLF5EN4XnagzGKm36IQ1VXIqr8j
	 XClVNYJN4rk3uu1ymk9y/mhZBp07vI6DaeXuO1u2BJSYJdDMvpsbT/xQtfY7QAIEoww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rYEiD2Hg;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4ADD606A683
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 15:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4ADD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rYEiD2Hg
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so179775e9.1
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 07:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695820; x=1798300620; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RuxSZv157ZdLCiKvnHEmR1BfYJtzK0oHb0/XwQgZSvk=;
        b=rYEiD2Hg2SPpn47Td+yryM16k9tenIQkRFdLCEBCnaW3QRchb9G/xWAE3dMeMPqwbw
         ZCd+JDOquvrhl3QJO4D+EmqHZo95YYGo02SPM3gm4Tn/JllFlla2crFhdI1dNWjWavoN
         iTv05qMSASEtlekE8QLS8G8tpxm5+oM5WOtGHUCAE6GZL3c1c99gKTKp810VvSZsvJNX
         YXMfpNdiiFTgReGfas8UO/TgputcVKyEfOz0F40eaFbw7vjp39cXCfK0BMDqdvOz13ee
         ez4/Z7lMA1T301wCuuCFB0oJppElBFD+jDA2xmdepgvSWmgYT1+W7NcF3TfqtlM8HMss
         bjOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695820; x=1798300620;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RuxSZv157ZdLCiKvnHEmR1BfYJtzK0oHb0/XwQgZSvk=;
        b=hfZmgPg02SfZRp2vFz7Bea9tYK7Pdb9kDXY2Y7kLjlXCJCU4bc7m3aq2keD40XxLH/
         PXOS+abRsMTOE+B33thYykB2cpbn8HCT+efPXh+zsePM5fjjDW33EyY/IjXUNbFALZLS
         zv3MHC1ny0/1cbRswwL9OcxnIrtXqRB2WjxqiqLsuN/LNlt6DLW7ob/aZo/BFFAIC5de
         M/A/JUENkfRHnC2FlarK9JK4H2VtjmujpSXeXAp97EwL9jaFi9a2hMWL9MbyWUoOvV3r
         a1qmofp5FMm2umzvsClKvnIxFioKNoJ/wESQZL55b4T2O/a5jdJ+i37K4S4J6fQdBOrd
         PSvw==
X-Forwarded-Encrypted: i=1; AL+hErFxgsv9ZoUgOL4quqQplsOkFM+ujLTW9A/q2KkgCJW87FvQ+JkJrAsnbkoxsGXBaF1VG1JEhavZm1AB@vger.kernel.org
X-Gm-Message-State: AB4q+uHLXE4+hYMw4zvTJzwnhPoTJx8QuVg70RZD09BaepJmJqp3tYUR
	uIJdKxl3XhxHHCj5nz10LnScfVTtrnpU7KTa4LV/kkKimvXXRytyR1ph
X-Gm-Gg: AZFdTZeeKj9g43VGcMBKHAKRG9KwHuq/vwei/DuoV/ndn+rGk0VFt3N2V5wj1DwE+fO
	q6G3Fy7eoGEcElzNWWqE/pjgx38U40FVW2wpKle/PNBaaKgNoexaX6EcboT0Qo2lxZrfet93YEQ
	3mZZa0mLAj3aRJN2KMA+7KI+ldQZO97QQ42tICNbwe9FoVllYVMZm1D65k+H7qxfPy9Ax+VqFkt
	Z6GJukCZ+nm6lT5J7mrCKY2mW03acBEnlqT5/yFVeCG4pAhS+lRm87FLxM1x5sv229ZEeTMeti7
	1mrKnatbHab+Vmc1Ho7TkcapyqoludlPI63JfZmWKffdIsZgkHBN7JWyjzcHCKHtxNzcHEaBCcy
	7eoGv6uhfdJ6biz4oan0FfiJgDz9onBhIQdFg/h+Af0BQYTDsJ476hvl1W/oWkHZCfvvauOm6Ba
	gUZFWGjCaD5IwssAVWocAcL83lUsNa/z9zaGe/fcz//biLuzx7pJao0E3/sG4KJj2jNcloVMsvj
	FcsBoEve/dCjSJRhNCTttTcLdba8hJyszGjNPTaDXRDinoZfhfAyK77PCKJBljfDvO9vuSpBk8B
	TZ1k4sLPWGP5gUScWSLasyRToD8OSk0+/ZA9og4irZDP7OzV210Hh1iCyhDZAadkc+c=
X-Received: by 2002:a05:600c:3e8c:b0:4bd:87f3:b2c0 with SMTP id 5b1f17b1804b1-4bdb24eda83mr35868375e9.2.1797695820188;
        Sat, 19 Dec 2026 07:57:00 -0800 (PST)
Received: from hp-z640.tail1303c4.ts.net ([109.77.137.170])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056841sm51763755e9.13.2026.12.19.07.56.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:56:59 -0800 (PST)
From: Owen O'Hehir <oo.hehir@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-rtc@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Emil Renner Berthing <kernel@esmil.dk>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Hal Feng <hal.feng@starfivetech.com>,
	"ziv.xu" <ziv.xu@starfivetech.com>,
	Conor Dooley <conor@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	E Shattow <e@freeshell.de>,
	Kevin Hilman <khilman@baylibre.com>
Subject: [PATCH v4 2/4] rtc: Add StarFive JH7110 RTC driver
Date: Sat, 19 Dec 2026 15:56:52 +0000
Message-ID: <20261219155654.97927-3-oo.hehir@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219155654.97927-1-oo.hehir@gmail.com>
References: <20261219155654.97927-1-oo.hehir@gmail.com>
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

Add a driver for the RTC in the always-on domain of the StarFive JH7110
SoC. It supports time, alarm with wakeup, and the frequency offset.

Based on the StarFive vendor driver (rtc-starfive.c) by ziv.xu, Samin
Guo and Hal Feng, reworked for mainline: drop hardware calibration and
the default time set in probe, use the generic wake IRQ helpers, wait
for the update bit in set_time, re-read a time that rolls over during
the read, round the offset to the nearest step and follow the sysfs
offset sign, enable the 32k counter clock, and leave a stopped counter
stopped so the time reads as invalid until it is set.

Signed-off-by: Owen O'Hehir <oo.hehir@gmail.com>
---
 drivers/rtc/Kconfig      |  11 ++
 drivers/rtc/Makefile     |   1 +
 drivers/rtc/rtc-jh7110.c | 362 +++++++++++++++++++++++++++++++++++++++
 3 files changed, 374 insertions(+)
 create mode 100644 drivers/rtc/rtc-jh7110.c

diff --git a/drivers/rtc/Kconfig b/drivers/rtc/Kconfig
index 4e5faa3a0a..168135e10b 100644
--- a/drivers/rtc/Kconfig
+++ b/drivers/rtc/Kconfig
@@ -1803,6 +1803,17 @@ config RTC_DRV_MPC5121
 	  This driver can also be built as a module. If so, the module
 	  will be called rtc-mpc5121.
 
+config RTC_DRV_JH7110
+	tristate "StarFive JH7110 RTC"
+	depends on ARCH_STARFIVE || COMPILE_TEST
+	help
+	  If you say yes here you get support for the RTC in the always-on
+	  domain of StarFive JH7110 SoCs, with alarm and frequency offset
+	  support.
+
+	  This driver can also be built as a module. If so, the module
+	  will be called rtc-jh7110.
+
 config RTC_DRV_JZ4740
 	tristate "Ingenic JZ4740 SoC"
 	depends on MIPS || COMPILE_TEST
diff --git a/drivers/rtc/Makefile b/drivers/rtc/Makefile
index 51e2ca2d2a..8c5a19b6fd 100644
--- a/drivers/rtc/Makefile
+++ b/drivers/rtc/Makefile
@@ -80,6 +80,7 @@ obj-$(CONFIG_RTC_DRV_IMX_BBM_SCMI)	+= rtc-imx-sm-bbm.o
 obj-$(CONFIG_RTC_DRV_ISL12022)	+= rtc-isl12022.o
 obj-$(CONFIG_RTC_DRV_ISL12026)	+= rtc-isl12026.o
 obj-$(CONFIG_RTC_DRV_ISL1208)	+= rtc-isl1208.o
+obj-$(CONFIG_RTC_DRV_JH7110)	+= rtc-jh7110.o
 obj-$(CONFIG_RTC_DRV_JZ4740)	+= rtc-jz4740.o
 obj-$(CONFIG_RTC_DRV_LOONGSON)	+= rtc-loongson.o
 obj-$(CONFIG_RTC_DRV_LP8788)	+= rtc-lp8788.o
diff --git a/drivers/rtc/rtc-jh7110.c b/drivers/rtc/rtc-jh7110.c
new file mode 100644
index 0000000000..1dafdfcd7d
--- /dev/null
+++ b/drivers/rtc/rtc-jh7110.c
@@ -0,0 +1,362 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * RTC driver for the StarFive JH7110 SoC
+ *
+ * Copyright (C) 2021 StarFive Technology Co., Ltd.
+ * Copyright (C) 2026 Owen O'Hehir <oo.hehir@gmail.com>
+ */
+
+#include <linux/bcd.h>
+#include <linux/bitfield.h>
+#include <linux/clk.h>
+#include <linux/interrupt.h>
+#include <linux/io.h>
+#include <linux/iopoll.h>
+#include <linux/math64.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/pm_wakeirq.h>
+#include <linux/reset.h>
+#include <linux/rtc.h>
+
+#define JH7110_RTC_CFG			0x00
+#define JH7110_RTC_CFG_ENABLE		BIT(0)
+#define JH7110_RTC_CFG_CAL_SEL_HW	BIT(2)
+#define JH7110_RTC_CFG_HOUR_24H		BIT(3)
+#define JH7110_RTC_SW_CAL_VALUE		0x04
+#define JH7110_RTC_IRQ_EN		0x10
+#define JH7110_RTC_IRQ_EVENT		0x14
+#define JH7110_RTC_IRQ_ALARM		BIT(4)
+#define JH7110_RTC_IRQ_ALL		GENMASK(4, 0)
+#define JH7110_RTC_EVENT_UPDATE		BIT(31)
+#define JH7110_RTC_CAL_VALUE		0x24
+#define JH7110_RTC_CFG_TIME		0x28
+#define JH7110_RTC_CFG_DATE		0x2c
+#define JH7110_RTC_ACT_TIME		0x34
+#define JH7110_RTC_ACT_DATE		0x38
+#define JH7110_RTC_TIME			0x3c
+#define JH7110_RTC_DATE			0x40
+
+#define JH7110_RTC_TIME_SEC		GENMASK(6, 0)
+#define JH7110_RTC_TIME_MIN		GENMASK(13, 7)
+#define JH7110_RTC_TIME_HOUR		GENMASK(20, 14)
+#define JH7110_RTC_DATE_DAY		GENMASK(5, 0)
+#define JH7110_RTC_DATE_MON		GENMASK(10, 6)
+#define JH7110_RTC_DATE_YEAR		GENMASK(18, 11)
+
+#define JH7110_RTC_CAL_MASK		GENMASK(15, 0)
+#define JH7110_RTC_TICKS_PER_SEC	32768
+
+#define JH7110_RTC_SYNC_TIMEOUT_US	1000
+
+struct jh7110_rtc {
+	struct rtc_device *rtc;
+	void __iomem *base;
+};
+
+static void jh7110_rtc_reg2tm(struct rtc_time *tm, u32 time, u32 date)
+{
+	tm->tm_sec = bcd2bin(FIELD_GET(JH7110_RTC_TIME_SEC, time));
+	tm->tm_min = bcd2bin(FIELD_GET(JH7110_RTC_TIME_MIN, time));
+	tm->tm_hour = bcd2bin(FIELD_GET(JH7110_RTC_TIME_HOUR, time));
+	tm->tm_mday = bcd2bin(FIELD_GET(JH7110_RTC_DATE_DAY, date));
+	tm->tm_mon = bcd2bin(FIELD_GET(JH7110_RTC_DATE_MON, date)) - 1;
+	tm->tm_year = bcd2bin(FIELD_GET(JH7110_RTC_DATE_YEAR, date)) + 100;
+}
+
+static u32 jh7110_rtc_tm2time(struct rtc_time *tm)
+{
+	return FIELD_PREP(JH7110_RTC_TIME_SEC, bin2bcd(tm->tm_sec)) |
+	       FIELD_PREP(JH7110_RTC_TIME_MIN, bin2bcd(tm->tm_min)) |
+	       FIELD_PREP(JH7110_RTC_TIME_HOUR, bin2bcd(tm->tm_hour));
+}
+
+static u32 jh7110_rtc_tm2date(struct rtc_time *tm)
+{
+	return FIELD_PREP(JH7110_RTC_DATE_DAY, bin2bcd(tm->tm_mday)) |
+	       FIELD_PREP(JH7110_RTC_DATE_MON, bin2bcd(tm->tm_mon + 1)) |
+	       FIELD_PREP(JH7110_RTC_DATE_YEAR, bin2bcd(tm->tm_year - 100));
+}
+
+static int jh7110_rtc_read_time(struct device *dev, struct rtc_time *tm)
+{
+	struct jh7110_rtc *jrtc = dev_get_drvdata(dev);
+	u32 time, date;
+
+	/* the counter only runs once set_time has set the time */
+	if (!(readl(jrtc->base + JH7110_RTC_CFG) & JH7110_RTC_CFG_ENABLE))
+		return -EINVAL;
+
+	/*
+	 * re-read if the time rolled over between reading TIME & DATE, since
+	 * that rollover can also change the date.
+	 */
+	do {
+		time = readl(jrtc->base + JH7110_RTC_TIME);
+		date = readl(jrtc->base + JH7110_RTC_DATE);
+	} while (time != readl(jrtc->base + JH7110_RTC_TIME));
+
+	jh7110_rtc_reg2tm(tm, time, date);
+
+	return 0;
+}
+
+static int jh7110_rtc_set_time(struct device *dev, struct rtc_time *tm)
+{
+	struct jh7110_rtc *jrtc = dev_get_drvdata(dev);
+	u32 cfg, val;
+	int ret;
+
+	cfg = readl(jrtc->base + JH7110_RTC_CFG);
+	writel(cfg | JH7110_RTC_CFG_ENABLE, jrtc->base + JH7110_RTC_CFG);
+
+	writel(jh7110_rtc_tm2time(tm), jrtc->base + JH7110_RTC_CFG_TIME);
+	writel(jh7110_rtc_tm2date(tm), jrtc->base + JH7110_RTC_CFG_DATE);
+
+	/*
+	 * The counter loads CFG_TIME & CFG_DATE on this pulse; the bit appears
+	 * to read back as 1 until the load is done.
+	 */
+	writel(JH7110_RTC_EVENT_UPDATE, jrtc->base + JH7110_RTC_IRQ_EVENT);
+
+	ret = readl_poll_timeout(jrtc->base + JH7110_RTC_IRQ_EVENT, val,
+				 !(val & JH7110_RTC_EVENT_UPDATE), 10,
+				 JH7110_RTC_SYNC_TIMEOUT_US);
+	if (ret)
+		writel(cfg, jrtc->base + JH7110_RTC_CFG);
+
+	return ret;
+}
+
+static int jh7110_rtc_alarm_irq_enable(struct device *dev, unsigned int enabled)
+{
+	struct jh7110_rtc *jrtc = dev_get_drvdata(dev);
+	u32 val;
+
+	val = readl(jrtc->base + JH7110_RTC_IRQ_EN);
+	if (enabled)
+		val |= JH7110_RTC_IRQ_ALARM;
+	else
+		val &= ~JH7110_RTC_IRQ_ALARM;
+	writel(val, jrtc->base + JH7110_RTC_IRQ_EN);
+
+	return 0;
+}
+
+static int jh7110_rtc_read_alarm(struct device *dev, struct rtc_wkalrm *alrm)
+{
+	struct jh7110_rtc *jrtc = dev_get_drvdata(dev);
+
+	jh7110_rtc_reg2tm(&alrm->time, readl(jrtc->base + JH7110_RTC_ACT_TIME),
+			  readl(jrtc->base + JH7110_RTC_ACT_DATE));
+	alrm->enabled = !!(readl(jrtc->base + JH7110_RTC_IRQ_EN) & JH7110_RTC_IRQ_ALARM);
+	alrm->pending = !!(readl(jrtc->base + JH7110_RTC_IRQ_EVENT) & JH7110_RTC_IRQ_ALARM);
+
+	return 0;
+}
+
+static int jh7110_rtc_set_alarm(struct device *dev, struct rtc_wkalrm *alrm)
+{
+	struct jh7110_rtc *jrtc = dev_get_drvdata(dev);
+	u32 val;
+	int ret;
+
+	jh7110_rtc_alarm_irq_enable(dev, 0);
+	writel(jh7110_rtc_tm2time(&alrm->time), jrtc->base + JH7110_RTC_ACT_TIME);
+	writel(jh7110_rtc_tm2date(&alrm->time), jrtc->base + JH7110_RTC_ACT_DATE);
+	writel(JH7110_RTC_IRQ_ALARM, jrtc->base + JH7110_RTC_IRQ_EVENT);
+
+	ret = readl_poll_timeout(jrtc->base + JH7110_RTC_IRQ_EVENT, val,
+				 !(val & JH7110_RTC_IRQ_ALARM), 10,
+				 JH7110_RTC_SYNC_TIMEOUT_US);
+	if (ret)
+		return ret;
+
+	return jh7110_rtc_alarm_irq_enable(dev, alrm->enabled);
+}
+
+/*
+ * 1 sec for the RTC = CAL_VALUE + 1 cycles of the 32.768 kHz clock.
+ * Default of 0x7fff = exactly one second.
+ * Each step of CAL_VALUE changes the rate by 1/32768, about 30.5 ppm.
+ */
+static int jh7110_rtc_read_offset(struct device *dev, long *offset)
+{
+	struct jh7110_rtc *jrtc = dev_get_drvdata(dev);
+	s64 ticks;
+
+	ticks = (readl(jrtc->base + JH7110_RTC_CAL_VALUE) & JH7110_RTC_CAL_MASK) + 1;
+	*offset = DIV_S64_ROUND_CLOSEST((ticks - JH7110_RTC_TICKS_PER_SEC) * NSEC_PER_SEC,
+					JH7110_RTC_TICKS_PER_SEC);
+
+	return 0;
+}
+
+static int jh7110_rtc_set_offset(struct device *dev, long offset)
+{
+	struct jh7110_rtc *jrtc = dev_get_drvdata(dev);
+	s64 ticks;
+	u32 val;
+
+	if (offset < -NSEC_PER_SEC || offset > NSEC_PER_SEC)
+		return -ERANGE;
+
+	ticks = JH7110_RTC_TICKS_PER_SEC +
+		DIV_S64_ROUND_CLOSEST((s64)offset * JH7110_RTC_TICKS_PER_SEC, NSEC_PER_SEC);
+	if (ticks < 1 || ticks > JH7110_RTC_CAL_MASK + 1)
+		return -ERANGE;
+
+	writel(ticks - 1, jrtc->base + JH7110_RTC_SW_CAL_VALUE);
+	val = readl(jrtc->base + JH7110_RTC_CFG);
+	writel(val & ~JH7110_RTC_CFG_CAL_SEL_HW, jrtc->base + JH7110_RTC_CFG);
+
+	return 0;
+}
+
+/* An event bit can take several cycles to clear after the write */
+static int jh7110_rtc_clear_events(struct jh7110_rtc *jrtc, u32 events)
+{
+	u32 val;
+
+	writel(events, jrtc->base + JH7110_RTC_IRQ_EVENT);
+
+	return readl_poll_timeout_atomic(jrtc->base + JH7110_RTC_IRQ_EVENT, val,
+					 !(val & events), 0, JH7110_RTC_SYNC_TIMEOUT_US);
+}
+
+static irqreturn_t jh7110_rtc_irq(int irq, void *data)
+{
+	struct jh7110_rtc *jrtc = data;
+	u32 events;
+
+	events = readl(jrtc->base + JH7110_RTC_IRQ_EVENT) &
+		 readl(jrtc->base + JH7110_RTC_IRQ_EN) & JH7110_RTC_IRQ_ALL;
+	if (!events)
+		return IRQ_NONE;
+
+	if (jh7110_rtc_clear_events(jrtc, events))
+		dev_warn_ratelimited(&jrtc->rtc->dev, "interrupt events 0x%x not cleared\n",
+				     events);
+
+	if (events & JH7110_RTC_IRQ_ALARM)
+		rtc_update_irq(jrtc->rtc, 1, RTC_AF | RTC_IRQF);
+
+	return IRQ_HANDLED;
+}
+
+static const struct rtc_class_ops jh7110_rtc_ops = {
+	.read_time		= jh7110_rtc_read_time,
+	.set_time		= jh7110_rtc_set_time,
+	.read_alarm		= jh7110_rtc_read_alarm,
+	.set_alarm		= jh7110_rtc_set_alarm,
+	.alarm_irq_enable	= jh7110_rtc_alarm_irq_enable,
+	.read_offset		= jh7110_rtc_read_offset,
+	.set_offset		= jh7110_rtc_set_offset,
+};
+
+static int jh7110_rtc_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct reset_control *rst;
+	struct jh7110_rtc *jrtc;
+	struct clk *clk;
+	int irq, ret;
+	u32 val;
+
+	jrtc = devm_kzalloc(dev, sizeof(*jrtc), GFP_KERNEL);
+	if (!jrtc)
+		return -ENOMEM;
+
+	jrtc->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(jrtc->base))
+		return PTR_ERR(jrtc->base);
+
+	clk = devm_clk_get_enabled(dev, "apb");
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk), "failed to enable apb clock\n");
+
+	clk = devm_clk_get_enabled(dev, "cal");
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk), "failed to enable cal clock\n");
+
+	clk = devm_clk_get_enabled(dev, "32k");
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk), "failed to enable 32k clock\n");
+
+	/* Never asserted again, as that would stop the clock & lose the time */
+	rst = devm_reset_control_array_get_exclusive(dev);
+	if (IS_ERR(rst))
+		return dev_err_probe(dev, PTR_ERR(rst), "failed to get resets\n");
+
+	ret = reset_control_deassert(rst);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to deassert resets\n");
+
+	irq = platform_get_irq_byname(pdev, "rtc");
+	if (irq < 0)
+		return irq;
+
+	jrtc->rtc = devm_rtc_allocate_device(dev);
+	if (IS_ERR(jrtc->rtc))
+		return PTR_ERR(jrtc->rtc);
+
+	platform_set_drvdata(pdev, jrtc);
+
+	jrtc->rtc->ops = &jh7110_rtc_ops;
+	jrtc->rtc->range_min = RTC_TIMESTAMP_BEGIN_2000;
+	jrtc->rtc->range_max = RTC_TIMESTAMP_END_2099;
+
+	/*
+	 * leave a stopped counter stopped, so read_time reports
+	 * the time invalid until it is set. Hardware calibration, if an earlier
+	 * kernel left it on, is replaced by its current value as the software
+	 * value, so the rate does not change.
+	 */
+	val = readl(jrtc->base + JH7110_RTC_CFG);
+	if (val & JH7110_RTC_CFG_CAL_SEL_HW) {
+		writel(readl(jrtc->base + JH7110_RTC_CAL_VALUE) & JH7110_RTC_CAL_MASK,
+		       jrtc->base + JH7110_RTC_SW_CAL_VALUE);
+		val &= ~JH7110_RTC_CFG_CAL_SEL_HW;
+	}
+	writel(val | JH7110_RTC_CFG_HOUR_24H, jrtc->base + JH7110_RTC_CFG);
+
+	/* drop interrupts left enabled or pending by an earlier kernel */
+	writel(0, jrtc->base + JH7110_RTC_IRQ_EN);
+	val = readl(jrtc->base + JH7110_RTC_IRQ_EVENT) & JH7110_RTC_IRQ_ALL;
+	if (val && jh7110_rtc_clear_events(jrtc, val))
+		dev_warn(dev, "interrupt events 0x%x not cleared\n", val);
+
+	ret = devm_request_irq(dev, irq, jh7110_rtc_irq, 0, dev_name(dev), jrtc);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to request irq\n");
+
+	ret = devm_device_init_wakeup(dev);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to init wakeup\n");
+
+	ret = devm_pm_set_wake_irq(dev, irq);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to set wake irq\n");
+
+	return devm_rtc_register_device(jrtc->rtc);
+}
+
+static const struct of_device_id jh7110_rtc_of_match[] = {
+	{ .compatible = "starfive,jh7110-rtc" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, jh7110_rtc_of_match);
+
+static struct platform_driver jh7110_rtc_driver = {
+	.driver = {
+		.name = "jh7110-rtc",
+		.of_match_table = jh7110_rtc_of_match,
+	},
+	.probe = jh7110_rtc_probe,
+};
+module_platform_driver(jh7110_rtc_driver);
+
+MODULE_AUTHOR("Samin Guo");
+MODULE_AUTHOR("Hal Feng <hal.feng@starfivetech.com>");
+MODULE_DESCRIPTION("StarFive JH7110 RTC driver");
+MODULE_LICENSE("GPL");
-- 
2.43.0

