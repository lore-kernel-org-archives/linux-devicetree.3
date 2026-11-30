Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048386;
	b=bnGufKmNpa6E1mTTZqAqSgLYpkyw5ErRDQ1MvVsGQEHuJ/T9njhuplR980tnFH4QweSk
	 b0kDzQY+XjzljGUoJWqWwrgkDafB/HEMQZxGxqlhiDQErntXIU3Vs1q3rykZy8NDfJWBD
	 2eA/+XYG0rzTJgBNwy3xh+40czrS2HJ0QAig6gU0fApvIlKpAffhLRnFw6qW9nrIdY4cP
	 rRMD7q6liqfkYIZ5VjqB9rI2FaA4P5mZ/aPIMoFhzkZh1i3x/T2cbVNlKMLWfZR79HjwE
	 qmnhYRrs0DpsDbNHNfp5JtjGHHDA3G5mCu81nGLidzKtN30LFGL32h6TjjWkgrKjyZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=VFZS8NaaLgYryUwmL7kHDe5z8C7d8BX2ObN93iatOTU=;
	b=C48KHD1NwNxGGZ10Wwop1dds9z35AQxkAGgs8jPrkc+ay2UtaLx4+h9WkI3E/r/s0ZjP
	 k48ugBb6mCgIBUDgC7ofJ1dBNc58fTZovQzuS8yuGm/ZjEBwh2vw2WCLTJkvOzjd8mUMQ
	 g34XL7us7tzll6J8Tz2rv2x/iz5F5vxbOtSKE4V6hOUFTfo72R5SjV7wuAnKjGwMp8Y7/
	 ULloTpUvtGxyMH/UjfJBJbV31TZXZz4YmH4wDEc1D2z5itA6Dkrc8a4bL9uNg9yOaAepv
	 75ghxb4IaL3WJCGOULRk9JF5GTY8tnjCPR5E3U7uMbJJ/1tDRFM7l1RY0DeWkxGOeig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="Gu/lEqBL";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D2A606A6B1
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60D2A606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Gu/lEqBL
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso80863375e9.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 06:19:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796048385; x=1796653185; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VFZS8NaaLgYryUwmL7kHDe5z8C7d8BX2ObN93iatOTU=;
        b=Gu/lEqBLv5IaH/x0lTFOGJaVTiRFObjSOa1ABvr40jVlCBK2J0lsrmhQXsoRCivpJi
         IcKHjPwS9s35BhVwz9EvuY87G3qxiX5Rs8fcabozSoH9WIbS2oglNQK/OXPOc/e+uO9e
         FCJq3JJ/X+g1hOBdcAzluWibAjychnGbAVlAtdVa32gJOXU4LGJaqRMp6UJXGq7oN/dW
         gXIFglciyqjQl5spDOy+r7P8dvu6mjJvteCQe09K/wPp2E4fn3OnmEaRNt9JAgXGdWq3
         leJVEIlbFcEZS6GrzCkKcQ1ZFpCAVjN4BrLSQSR79mTFrBYdgkvzDWlIyivqvnmfjICf
         HAJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048385; x=1796653185;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VFZS8NaaLgYryUwmL7kHDe5z8C7d8BX2ObN93iatOTU=;
        b=2Qapfgxdf4eFsumOFC8hvFScw9igK2vWTgbFPtwibE08KXz4GjfhaLVL4rprdO7SkQ
         tErAQa4KPK+d7rjWFAZOF4U/QTPP+aMLYOfcIL+n+h3XlTbuKKerm+unT0cG/RL74lUD
         qy202LUUsSxK8zcq2shGJkHG/O8ThjEMfhEw31w2v0KxqOtPQjC2FJb0FyRHI8tYK6Rf
         E/ZekkdSAVKykf/ZJcBKZb5MAe6rsUpYeTh2Gye5GLR8YcKDmT3iDwv3stGiF69osoKC
         uj4oMNT8XdDgalVXp7WP8UbQKo2h7/ZYoksRpz6OVq/0/V8SXkLH8fQmU9UqomWZbhV1
         WDlg==
X-Gm-Message-State: APuU4Z+npNNDbbK+JrbtGJb/9AiI0aMMjN/yf1S3+B5HigjLcxmmOn6x
	avH8OXRnLE4a8V3A0zNmzUFMSxQeE1uX5pjNiUv0vMBDrYCkvB146TfOsMJPQvzJVF0=
X-Gm-Gg: AZFdTZcbqJHRfmivWcbfO3eoyVGuWGPRzjhFS3JqIRD2Ft/kEh9axdjdumzLhLytU7X
	anzr7zMeNg5iGC68pignCALamTYH2KtdoUn99MgTakQmdzULNNWheX3Ahx9seRRQGBtJiF+kshD
	jCqWj1PfbvbAD5Dp8ljbMDQc/ssq7NsEe9e7/QUYaWrdadtD/DSgubSCp8MR6+Uq6VgMyyKQSy4
	pdYv/brYEdXxYL7TXfe9RysD5NbtgEJ2CdxVUmdHfqGfZM6ZX01QOlb9X07PhR6HR1W5VZZOxRe
	eQ7+enEwzFqDgaeX0O+5V39zdZ0Ypfk3OsGkspK16gLHFS/LMSdCWKpBOvQwgZnPQ60DXYPjAOk
	fKmqAepWOdKWi+VO1/7+DdsHcMU5XyxfeiVN1CTmOCNKUhJgLSSf8iknVz7z8tzREwiPPYqKy+a
	uoInkAueY9URudkOd7BGDG7lfIP52NZVFM7YFrgc4i2F8veFjKP5l47ZRGVACDgGMcvYx7c8Usz
	dism3CHXR7oUmAoRzONSL9zWe4xvNqwwM7b45JzCpqGOFPEPApxYi+p+agac1XDbPQ8Sec/c8j6
	wKLOLImD9tC0B/xGVGIULJL2HOVBzMhT6PuIbyZk6NgpINj7wTnQdj3C
X-Received: by 2002:a05:600c:46d3:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bb888097b0mr704268235e9.9.1796048384843;
        Mon, 30 Nov 2026 06:19:44 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm624295435e9.2.2026.11.30.06.19.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:19:44 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Mon, 30 Nov 2026 14:19:33 +0000
Subject: [PATCH 3/3] thermal/drivers/mediatek: Add GPUEB thermal driver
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-mtk-mfg-thermal-v1-3-e0617e26f902@baylibre.com>
References: <20261130-mtk-mfg-thermal-v1-0-e0617e26f902@baylibre.com>
In-Reply-To: <20261130-mtk-mfg-thermal-v1-0-e0617e26f902@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-pm@vger.kernel.org, Alexandre Mergnat <amergnat@baylibre.com>
X-Mailer: b4 0.16.0

Add a driver for the auxiliary device that the mtk-mfg power domain
driver creates on MT8196. It registers the GPU temperature that the
GPUEB reports as a thermal sensor, so that a thermal zone can monitor
the GPU.

The auxiliary device shares the device tree node of the gpufreq device,
so a thermal zone selects this sensor by referring to that node.

Signed-off-by: Alexandre Mergnat <amergnat@baylibre.com>
---
 drivers/thermal/mediatek/Kconfig         |  9 ++++++
 drivers/thermal/mediatek/Makefile        |  1 +
 drivers/thermal/mediatek/gpueb_thermal.c | 52 ++++++++++++++++++++++++++++++++
 3 files changed, 62 insertions(+)

diff --git a/drivers/thermal/mediatek/Kconfig b/drivers/thermal/mediatek/Kconfig
index d82c86d9be56..a721b75d0790 100644
--- a/drivers/thermal/mediatek/Kconfig
+++ b/drivers/thermal/mediatek/Kconfig
@@ -34,4 +34,13 @@ config MTK_LVTS_THERMAL_DEBUGFS
        help
          Enable this option to debug the internals of the device driver.
 
+config MTK_GPUEB_THERMAL
+	tristate "GPUEB GPU temperature driver for MediaTek SoCs"
+	depends on MTK_MFG_PM_DOMAIN
+	help
+	  Enable this option if you want to get GPU temperature
+	  information for MediaTek SoCs such as the MT8196.
+	  The temperature is reported by the GPUEB, the microcontroller
+	  that manages the GPU power and frequency.
+
 endif
diff --git a/drivers/thermal/mediatek/Makefile b/drivers/thermal/mediatek/Makefile
index 1c6daa1e644b..3ec5295e8514 100644
--- a/drivers/thermal/mediatek/Makefile
+++ b/drivers/thermal/mediatek/Makefile
@@ -1,2 +1,3 @@
 obj-$(CONFIG_MTK_SOC_THERMAL)	+= auxadc_thermal.o
 obj-$(CONFIG_MTK_LVTS_THERMAL)	+= lvts_thermal.o
+obj-$(CONFIG_MTK_GPUEB_THERMAL)	+= gpueb_thermal.o
diff --git a/drivers/thermal/mediatek/gpueb_thermal.c b/drivers/thermal/mediatek/gpueb_thermal.c
new file mode 100644
index 000000000000..f63b5751a0c0
--- /dev/null
+++ b/drivers/thermal/mediatek/gpueb_thermal.c
@@ -0,0 +1,52 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026 BayLibre, SAS
+ */
+
+#include <linux/auxiliary_bus.h>
+#include <linux/err.h>
+#include <linux/mod_devicetable.h>
+#include <linux/module.h>
+#include <linux/soc/mediatek/mtk-mfg.h>
+#include <linux/thermal.h>
+
+static int gpueb_thermal_get_temp(struct thermal_zone_device *tz, int *temp)
+{
+	/* GPU off: -ENODATA would get the zone disabled by the thermal core */
+	if (mtk_mfg_get_temp(thermal_zone_device_priv(tz), temp))
+		*temp = THERMAL_TEMP_INVALID;
+
+	return 0;
+}
+
+static const struct thermal_zone_device_ops gpueb_thermal_ops = {
+	.get_temp = gpueb_thermal_get_temp,
+};
+
+static int gpueb_thermal_probe(struct auxiliary_device *adev,
+			       const struct auxiliary_device_id *id)
+{
+	struct thermal_zone_device *tz;
+
+	tz = devm_thermal_of_zone_register(&adev->dev, 0, adev,
+					   &gpueb_thermal_ops);
+
+	return PTR_ERR_OR_ZERO(tz);
+}
+
+static const struct auxiliary_device_id gpueb_thermal_id_table[] = {
+	{ .name = "mtk_mfg_pmdomain.thermal" },
+	{ }
+};
+MODULE_DEVICE_TABLE(auxiliary, gpueb_thermal_id_table);
+
+static struct auxiliary_driver gpueb_thermal_driver = {
+	.id_table = gpueb_thermal_id_table,
+	.probe = gpueb_thermal_probe,
+};
+module_auxiliary_driver(gpueb_thermal_driver);
+
+MODULE_AUTHOR("Alexandre Mergnat <amergnat@baylibre.com>");
+MODULE_DESCRIPTION("MediaTek GPUEB thermal sensor driver");
+MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("MTK_MFG_PM_DOMAIN");

-- 
2.43.0

