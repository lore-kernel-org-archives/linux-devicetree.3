Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436068;
	b=a7jnwI1zFFSfVkGU9FxqnKRG52mFQNU0LAkyJIpBMchv/cGs6ne68b4rIxKSWmkrscdI
	 ml/v6hxg6oGwhou10bd9hnY5xBkRkrqL2WjlZulyKhHK+0UoeK7L3of501qtUQxN2OC39
	 DcU5uZ7HNb1Xsa7ve4oXzLaior1TNVkKXkHd3vVP+mxENXkFjNZCAXvL+0ryRNw3/YZTR
	 WjzSQL3oPU3F/PUv4mP5zcNUnBTmJSP+tBIJH67gC5NegvfpPtZkDv6th63YcA0JvlAiW
	 x/nVinLNOYeq2x4raZo3Y9IJZIdxWS83dVMAcC/wnvgKi5cgZmrQW5lEkLxX//mReWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=mJJfYm8ISbZppAo1r/iyKGD8Rv7EAAdUZhPOxnctC+I=;
	b=wlJd3tsxRTjXl3JTImr0bQJprX8F+ufRUxI+uoP8iTTI5yAnuFSKRGo/Av2gicwDoq3X
	 Atv/6DYtIEd+RwezdsI6N5lup9ZGxhQBCr7NsuXKBmkwjEERd72pDjKs+zIAjv8XHUlxQ
	 fzGc52oWSloI5vWdhNzuc9mSfv7tBPEWdXLxmaq0covdsIKwABzdPTS0x355CZ2JyXNMz
	 NapO7SIDf2FM/pqvw35bKChLTvbV7TuYk3iJDAF/B5iZTy3Gb0veJUr1CL55OlqtktUhC
	 DCo5V943LFBAv7jVya6zqLKgpSy7N0KhrYhkRIZ96FeaDyzNPPb4FE357FnQlaOOJsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LWdRW10W;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 657E9606A691
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 657E9606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LWdRW10W
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4eb1151b3easo462469f8f.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797436067; x=1798040867; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mJJfYm8ISbZppAo1r/iyKGD8Rv7EAAdUZhPOxnctC+I=;
        b=LWdRW10W6NfEviaA4sgFDe4YqneXoZekeX86gPitJ1NTp2ouH2Dg88sRwnHuYjHal4
         dZAms/z0UBqsnYcrHnlEkDsA11XiLpqCo+oD92Mwz+l/j4runXpjT9X5AavpgH5hJ81C
         k1E3aJc3IL+vbT67xN8wkcOyfAexrzQxfBL713jBRA5qkTK8mRf6fEcLhF9Xp8RYmUhN
         ezOTiyUgIFx47dmh5+cSYUOuHnyH0aCd8cGfYDcqAG9PHvsuVKqkt4tnh+tJt9HkYH6m
         WD+vJJqWcvxThF04mSu7qh43GYzy0rIA0ClaHAcckshwNz4uDQNG+pbfMgEvSosyrm/f
         19+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436067; x=1798040867;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mJJfYm8ISbZppAo1r/iyKGD8Rv7EAAdUZhPOxnctC+I=;
        b=hvylWsP0ID92Q98aV2Z6f2jj9UkLThBTXh814aV29o8VjTie3JgmhrycByHQ63gtkp
         TrF17WFwDGBUlFKDLDS/Wa9qPII0SyRU2RZzEdpLabaaKpG3pToAlfDa6LCRaRqkayFa
         RguJsT6r6RItymGx5tI3jtiM/A/3lFmQWPzPhVs39Z4uCt3qyJRGn5SD2mufjlhXoFZ0
         LuFB/w/RjG8yaW6h8gZGi28G5IXobeTFc2Y727gEAwL150J0r6HARCvqfYTVGQLGPFA6
         snEVaPuCaLQleb7VNdsH3NYhdmcThw576kje8GaPglDB7k8vT0uSxvp941eqhu2wFvKA
         w3eQ==
X-Gm-Message-State: AB4q+uGmzv99V3tH7ZKH1tgu5hTWokzkI+cqQjt/7As9SgRiXP6Bm/h/
	QKVp4+ikm6jVyO8RPYvr2m+wT4WhaxK9NjCGZlX8imLkKXUEW5lBCQqiLK0NTflYsOI=
X-Gm-Gg: AZFdTZfAUK3mGD38dB0Ly/CM0Zne0qRuzEMSSANVTbdRwijjr59cjJ9caxXwWFOnexl
	VzZ1WiZXwhMhWCTjhMAYxXQn4UKi6REfpTdv1u/LHe/C8qsHWqJXtrQpdfOnKIsWuwTC4Yt6y/V
	mLzSqt0zKMzV4wHni+pjh7E3XJopyyC9I5JHfI8vY0QupjkC6xezA4crxF8vKmU85Y9unj69Vsr
	PptzpyXkC2UY/MzYun1zWIQLBCh3x+/FQc90402mWxZ4RO0gwA2rY6ycBVHL+YiO3U3pgXQ3Xex
	3D1y08I/okot4HmBERY8myhIAPoa0fyYJzJv1lenzJs1Gw88Pw5/HsG+AogNNiZ1dJJHq6biyI3
	nABz6r1Q2cvPZbQxCCmPubcfVibeCz3ZRc5+FpjShLer0knFOR2QzBZMJ2RyzzDgIZSq5pTMNf3
	iLcd4O+kK9738QBpEzAA7LAp6z5/za8BblHU+wnGEVTXge9sgSLZe6did1w592DwMhYo2U+GRKM
	3yNIQJ8I+KHQqct5F1mQZNW6vzKmIccCF9VRQoUUzNRtZA9vlarVd0QmIsccLfRyMb1GZD03I3S
	ud+vH7cSZkjZma4/ZFmmAk6E4yUSCob+2apUyCMLr6nw0WmhOzmGTM6m/05XYYOkLjJrmibHGVI
	u+sbN7nGzqfxY34pXinxiUlw=
X-Received: by 2002:adf:e011:0:10b0:4eb:d1b:e51f with SMTP id ffacd0b85a97d-4eb0d1be7a1mr2607067f8f.23.1797436066741;
        Wed, 16 Dec 2026 07:47:46 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2715sm6529341f8f.49.2026.12.16.07.47.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:47:46 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Wed, 16 Dec 2026 15:47:40 +0000
Subject: [PATCH v3 3/3] thermal/drivers/mediatek: Add GPUEB thermal driver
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
Message-Id: <20261216-mtk-mfg-thermal-v3-3-46e033a34aa2@baylibre.com>
References: <20261216-mtk-mfg-thermal-v3-0-46e033a34aa2@baylibre.com>
In-Reply-To: <20261216-mtk-mfg-thermal-v3-0-46e033a34aa2@baylibre.com>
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
 drivers/thermal/mediatek/gpueb_thermal.c | 51 ++++++++++++++++++++++++++++++++
 3 files changed, 61 insertions(+)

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
index 000000000000..076520968d05
--- /dev/null
+++ b/drivers/thermal/mediatek/gpueb_thermal.c
@@ -0,0 +1,51 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026 BayLibre, SAS
+ */
+
+#include <linux/auxiliary_bus.h>
+#include <linux/err.h>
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

