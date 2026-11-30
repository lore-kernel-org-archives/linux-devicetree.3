Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038941;
	b=Xdk6T6Mbh/Jv2YsEhd4o8II1LLkWiGQWKW6vJbVS7MG2JB0VuAOYCNNlpncMPhKFcxfA
	 HXZ64BhLPchv20Is5Tst325jBLQhVPyMZ6ayhHLjZjZj6w/bkCpO1nWU/wMA8IROHaDrk
	 KQfGG6HB1TsZleQJQe19p7c01MY5ckygZHeY0cYRmlKzu7vu/FmbntiWn9nxPysM6vsgM
	 4K+2Anwr5gkcK538u+a85WxMykyuLcpjKTt9Gw9tPa8YfifgHKEaOtlcnHmjtHlZzs+5m
	 yxWPomZY0fTVaQPrM+Fshk4HO/qXykDZEr+KL7R7xZ54PXSzRygBOseRT0TKXZXYnSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V5VzmLHkPjNpNkaIRwE8oMnjk71GQQdTGk/Pd8k4Pxs=;
	b=tsW3gbvgS0NFLqFzjebbE5vXlXgvqalnwXN4obcwWYwJrKjh5XWCC5zOqd9ySgGnACd7
	 W9SJyu2nugy3Cw9iW5x7uTVMGS/gEmONyodnXmBdI3XfnJI3JcAHxQfTIzodsAl43mDM5
	 RXbFvQZcL9HkP3k/xige7WT3sTJduF2xJ9xfMhJcLhFpgMUJSj5HV911F0kBF8dIKjrg1
	 mmfIv/GdQcyxPJVCVVsnwX9mCKIyQczzPafti/l+1lfJmAxV63xtvGMdyFCwQfSSrWUAl
	 lNU0F8LDbvwAbEls2Aabxe4w653ADV5HrRyXb1K+b807lQG1lKZJiIEWbILvF2dTLnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u4TCxceN;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C3B3606A335
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:42:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C3B3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u4TCxceN
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5188e17487so713807866b.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 03:42:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796038940; x=1796643740; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V5VzmLHkPjNpNkaIRwE8oMnjk71GQQdTGk/Pd8k4Pxs=;
        b=u4TCxceN8GZ4giTU6+UMa6kubeGN0uhi/p0kKaisyqFRp605QLtJZ+DzCWYFbi+9CQ
         bxGczbHrQd/zBdHCRj6tMB/OkVPQO2FALOlubf8gyx8JA2//735zQ80tnC2N7xqdwdRX
         W64wNtRjrHkVPUSMo9qvKYUEBBxvvhQnbWt33yBhkc0GzlYWNALD7Ps1nMwR49poh4Ko
         jtRcwB5IgRRURnFbMb8vH2qsRBJYeQ8Daw7pX90M5KBEI+3/Va8U5qib3+IlttZDn2qU
         tbcrA9KtzYMJW5EBFyOEEHHW4qVZO6F7STIvolXbOsK3aNaOcuN/623STN5pTSh5hYcS
         aM6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038940; x=1796643740;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V5VzmLHkPjNpNkaIRwE8oMnjk71GQQdTGk/Pd8k4Pxs=;
        b=cMPUwkcM2FDw5pXKs2YIvhnZILDRThzsKe8ZOUnAMMIbcDOQy+hGbO0G/EWOMk/Wmi
         UySLDmtlo+Dm/Bvhryz4mepizbntRanYrUes/QPjrruSHfLa1Bow5RWHy+sN4g7fZGNu
         AX5Yr7DtuZrk9oCRaS2UfHWgIAj346pTRtlr4rw961OsI/LqP2dmAcBp4oJF7BSpOX/p
         R0ajoG3Mg0zh4eH67mLJGFTFV+qarF8X7ggOe40lvqqk1FU5Qcqkdc3fkYUJzqTWo7OR
         wkcipXhm4b6QVkjQd2nKjaf+j32dyCEy8JH8YVV9tuVKbs4OGEexu6rJ9U1kZqyKqqmF
         1NoA==
X-Forwarded-Encrypted: i=1; AL+hErH3qbGkbZUGAc0pbw77spy+BNHdWwl6pbQDPv+F09O7dZeITqm5S8+igFUJCmmJS4myCuLTAXyEYCY7@vger.kernel.org
X-Gm-Message-State: APuU4Z+9/jICWOVAqiOjPjpuZwMr0GV265ROx4WtLCECngwNVZqk3LoT
	MEQPHMiEa4pYagDG7ByNVR6P8I7Q1+eQfwNN2NgEubdnr1odJ8iW1r6v
X-Gm-Gg: AZFdTZfaVKqm0Fe7q43JKwb7jNDvZzno9wRl9aeHywbr5cllMWbS8Ppx8tCeFFK5hVE
	djxxmbZ7Z36pI9kcRMWgZmtldBgBUTR7/Nfq7bd0updJX7M34IQpw48wAANqDh5XJROacNvbj6n
	oVdiqRmTdObPNxHjuKP6DrAT0m9rYM+VNMlYpfCJKvTGOsTNsO8faLV9mj0RE+C8CjMRP7YaPmw
	zd9WOt5C4xW2fk4Jmmo15f7FqTHa4DXrC0s9qpeNAmSR96864Ff/D243NkbjZthhyxKojv/+qr+
	nofqPuOTQAuzS+Rg+Fpica0+zL/26FOlOvhiks1OgmEQmXGjPFXt75i5jvJ3H7fPekCowsp3W1N
	OPa6l60irafMKrCJgfdr8SwJZn7y24jmk7aEJqAP+iFpe1Q0eH05ev6Tv85ttI7vc4MOpwYJArv
	bS55DUaN5AvTQqpNT4lWSbZD2vd6H8jeuXpNBjlhaBge6tXHgycZZlCsFfhmJT5H3VOHwn81Vkk
	UwK0LU/EF9+S48MNs6CqBtyxk5FYughI3BEHNflxlxHKpQHrrdYV7RjuczpCWJnReuZA8BetEvS
	NBewudCCPsGPHsT2sun8s03hSY4zVBBlJ8J+33B9LIGkcmN8cQ36KWhljVNi9uSX7axnoajDJD5
	ZkVSEgBRnjQ==
X-Received: by 2002:a17:907:d1d:b0:c3f:8c92:3b51 with SMTP id a640c23a62f3a-c513a47e325mr2770971566b.4.1796038939866;
        Mon, 30 Nov 2026 03:42:19 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc73d3sm1139733466b.64.2026.11.30.03.42.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:42:19 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v9 02/13] drm/panel: panel-hitachi-tx10d07vm0baa: Convert to use MIPI DBI bus
Date: Mon, 30 Nov 2026 13:41:43 +0200
Message-ID: <20261130114155.72920-3-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130114155.72920-1-clamor95@gmail.com>
References: <20261130114155.72920-1-clamor95@gmail.com>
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

Switch from a generic platform driver to a dedicated MIPI DBI Type B
driver.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../drm/panel/panel-hitachi-tx10d07vm0baa.c   | 32 ++++++++-----------
 1 file changed, 14 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c b/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
index 83c2af1be9755..8c17132728807 100644
--- a/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
+++ b/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
@@ -6,16 +6,14 @@
 #include <linux/gpio/consumer.h>
 #include <linux/media-bus-format.h>
 #include <linux/module.h>
-#include <linux/of_platform.h>
-#include <linux/platform_device.h>
-#include <linux/property.h>
+#include <linux/of.h>
 #include <linux/regulator/consumer.h>
 
 #include <video/mipi_display.h>
 
 #include <drm/drm_mipi_dbi.h>
+#include <drm/drm_mipi_dbi_bus.h>
 #include <drm/drm_modes.h>
-#include <drm/drm_of.h>
 #include <drm/drm_panel.h>
 #include <drm/drm_probe_helper.h>
 
@@ -25,7 +23,7 @@ static const struct regulator_bulk_data hitachi_tx10d07vm0baa_supplies[] = {
 
 struct hitachi_tx10d07vm0baa {
 	struct drm_panel panel;
-	struct mipi_dbi *dbi;
+	struct mipi_dbi_device *dbidev;
 
 	struct regulator_bulk_data *supplies;
 	struct gpio_desc *reset_gpio;
@@ -40,9 +38,10 @@ static inline struct hitachi_tx10d07vm0baa *to_hitachi_tx10d07vm0baa(struct drm_
 ({ \
 	const u8 d[] = { seq }; \
 	struct drm_panel *panel = &(priv)->panel; \
+	struct mipi_dbi_device *dbidev = (priv)->dbidev; \
 	struct device *dev = panel->dev; \
 	int ret; \
-	ret = mipi_dbi_command_stackbuf((priv)->dbi, cmd, d, ARRAY_SIZE(d)); \
+	ret = mipi_dbi_command_stackbuf((dbidev)->dbi, cmd, d, ARRAY_SIZE(d)); \
 	if (ret) \
 		dev_err_ratelimited(dev, "error %d when sending command %#02x\n", ret, cmd); \
 	ret; \
@@ -54,10 +53,6 @@ static int hitachi_tx10d07vm0baa_prepare(struct drm_panel *panel)
 	struct device *dev = panel->dev;
 	int ret;
 
-	priv->dbi = dev_get_drvdata(dev->parent);
-	if (!priv->dbi)
-		return -ENODEV;
-
 	gpiod_set_value_cansleep(priv->reset_gpio, 1);
 
 	ret = regulator_bulk_enable(ARRAY_SIZE(hitachi_tx10d07vm0baa_supplies), priv->supplies);
@@ -73,7 +68,7 @@ static int hitachi_tx10d07vm0baa_prepare(struct drm_panel *panel)
 	usleep_range(10000, 11000);
 
 	return 0;
-};
+}
 
 static int hitachi_tx10d07vm0baa_enable(struct drm_panel *panel)
 {
@@ -243,9 +238,9 @@ static const struct drm_panel_funcs hitachi_tx10d07vm0baa_panel_funcs = {
 	.get_modes = hitachi_tx10d07vm0baa_get_modes,
 };
 
-static int hitachi_tx10d07vm0baa_probe(struct platform_device *pdev)
+static int hitachi_tx10d07vm0baa_probe(struct mipi_dbi_device *dbidev)
 {
-	struct device *dev = &pdev->dev;
+	struct device *dev = &dbidev->dev;
 	struct hitachi_tx10d07vm0baa *priv;
 	int ret;
 
@@ -264,6 +259,9 @@ static int hitachi_tx10d07vm0baa_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(priv->reset_gpio),
 				     "Failed to get reset gpio\n");
 
+	priv->dbidev = dbidev;
+	mipi_dbi_set_drvdata(dbidev, priv);
+
 	ret = drm_panel_of_backlight(&priv->panel);
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to get backlight\n");
@@ -272,9 +270,7 @@ static int hitachi_tx10d07vm0baa_probe(struct platform_device *pdev)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to add panel\n");
 
-	platform_set_drvdata(pdev, priv);
-
-	return 0;
+	return devm_mipi_dbi_attach(dev, dbidev);
 }
 
 static const struct of_device_id hitachi_tx10d07vm0baa_of_match[] = {
@@ -283,14 +279,14 @@ static const struct of_device_id hitachi_tx10d07vm0baa_of_match[] = {
 };
 MODULE_DEVICE_TABLE(of, hitachi_tx10d07vm0baa_of_match);
 
-static struct platform_driver hitachi_tx10d07vm0baa_driver = {
+static struct mipi_dbi_driver hitachi_tx10d07vm0baa_driver = {
 	.driver = {
 		.name = "panel-hitachi-tx10d07vm0baa",
 		.of_match_table = hitachi_tx10d07vm0baa_of_match,
 	},
 	.probe = hitachi_tx10d07vm0baa_probe,
 };
-module_platform_driver(hitachi_tx10d07vm0baa_driver);
+module_mipi_dbi_driver(hitachi_tx10d07vm0baa_driver);
 
 MODULE_AUTHOR("Svyatoslav Ryhel <clamor95@gmail.com>");
 MODULE_DESCRIPTION("HITACHI TX10D07VM0BAA MIPI DBI Type B panel driver");
-- 
2.53.0

