Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436224;
	b=u8aq2zotLUYsNu//37CanuJdDvUZIh0Q+wQrD5hxWeUHHXExMtzcibKnzxEFnicyEkdp
	 w7Yajxn/gV2IQ8RFbONZjOOOzxoIO3s+2N51iHPPfxvqth4qAnBGWq2VkIzGioyY3Tw+j
	 ib1cLEHTP19sj1CzbMlOB17YVw0rFLRmKXeSoe9k0xL8xKpTzXH+z90Z6UkUCwPMaOGNw
	 xkyrSTy+ELsM0JJoHPz4zS0dkwa4O220aCnyUKx7kse6g3lJUVEVGUpjtZkZF1wGr653A
	 5i6pQdMbOKv+890xUnd2imwiPybE9Bj2FLh9AIZTZS/jsAVDEdFWdaF/PVuttAXswBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gHiiSrkEhnQSpV9IaTv1vtM7tLYXaaBZHf+tMgfOFbY=;
	b=oImZ2FMbRnCk0eXVyFXnz+E3CbyHSufspLHG09saxGVAhN3o7RNETyQPStctkkPu1TXH
	 BUCSuwJ+2gvEa3tO5dApJY2wXgl+zaIai4KXAOCdtbUUtGxJh7Wo6xmtfrGpN+XOCAAXs
	 2yHAj7DQJBq0YxZjVOSxLWtFr0rWYPk59Yu9xOHUuZ/02BAIoUS2VpcF21x7f6M7sdREb
	 jBzkOoEUgvqWhW1Eo31NHSzDC75NiwGEU/jVyF9aBVEL/RCZXJolIrps80ex9gEc+EsJ5
	 RI3hx5rC5Imrm/ODfLOhyOu2XiiFLIbP1CvA5BC8obj5OraOFwM1xMfFNQppwa422aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lR8x7UZk;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D60C6606A32D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D60C6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lR8x7UZk
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso2307027e87.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:50:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436222; x=1798041022; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gHiiSrkEhnQSpV9IaTv1vtM7tLYXaaBZHf+tMgfOFbY=;
        b=lR8x7UZk5WOZln5SrVcneYV5CZ87OEFpM8kHnifG8/MsrBn4aQZVHkGM1o4hssJvoj
         rAW2OlqZGC2D9+b20wFIZKr/xOIb5w5ttzRLivtaR8jGrh0Kt1GQ+Qd9iG/KUGdU0guN
         7MFbbGfh6v4az90FELSEungC1pgjGB8tRVjwVx0Z96c50afXiY0yMLDDJ/LBawy8fNX0
         eeMzSXBz2ItYFfKiKOvWRkQSO0OXjAvM8D63F2KCo+6jDkcd4dSyq3QofnCBPgdAkl2K
         a8Mwiok2M5VBwU2MCNQFEy67uM9uh2U7tyTSiuLW1FY6uqeGra/CafIHgTC/jWcpF6rt
         c6vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436222; x=1798041022;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gHiiSrkEhnQSpV9IaTv1vtM7tLYXaaBZHf+tMgfOFbY=;
        b=qskpt2ReX5qZExab9pM4eHhY0EyHjmYT2E0zkeA+nmCbFxLirdMuDMoTt1+D8cnhck
         kLhCJCrKUfCU6T+4DqQ1WiD42ShWK0nLCntUdxT+8lqSiZRKnb9nqAghW1CKXxSLcLLc
         gdnisRh1B5vJ6HGceREgGR0kp5TQ5Y9DWLsaDiRgtq73BZyf90ogwQ9Nlts0XbMfpn2E
         u657H0mlQ47w8XJI512e0kjB/FQRhh4W+qAEVDCeGFoPbOLiyRM2T3WHNgboQxnJZixj
         nfOqFdM3OMCkjhbqvOEVI1g4TlLE9ngD8DswboLr3Z0lZOGcanaLPSgnYQSXxZopuT1K
         XrKQ==
X-Forwarded-Encrypted: i=1; AL+hErEI4ST2zkObeZq5AAzZeFRSvLPXGAZbLG9Gk6U4PVxZsYqq9C5PTGoLezF/+0WVF6/FICW3K9u3F4+H@vger.kernel.org
X-Gm-Message-State: AB4q+uGxdZgTex9e8zTY9sINPd6pJyw9wwATAdX42f2pVITblerLm2x1
	DtVNSl40ujnqHhGe+lAAgNO/J2jZnnWWsDlLTli/yV3YvRUDEWvmNCi5
X-Gm-Gg: AZFdTZeu/44AAkienSJTJ6gaphb9qJoZ915+1eUhj0aZtMxPBuMD5bS7lqWC8kZYmpq
	SKfJkri+IFn7VDbgaczgFIAipBdaQifEViYglJA+a30frsB7n9gvsxNzkYIfxkfiMTwqFCR0Bq7
	7LzRC2N0NBGovk4n+Ci0GQ13JhWh7p2yO6LRTaTJDK2ou7T7VpUI749/A7+Pj0QaleCpmlCynJB
	8yFhAAp1OjF/0ckq2Seqfq0+cc8dfvPyUmEn1OYADCDEuPyPGQrk2u2LnC/WbRbGrRP5LCSv4up
	+LudTxeaKDQkYjiMxeBLFNDEJuJubFE8YyAR++5ilvRK2QuQMXkIlJ5rDAYm2Or6xMNQArAFg3h
	UJh+KmX9HYfkqE26iUvia6p3qVrr7oiizgoStRRPXsvKo1wJYp3U/DpQVX1pAX3LPQMJTdz78Na
	H5qUdEBeTivSxBTUPPovB+WfeHPjIwj5WSRfeanf+XP+ag/uHyqpooIVNRqne4RhWpZyvDUOSLl
	rJADngcvAmBu7XJxwKV16Qbyo3qnjiaXRB4E7/FZmLktPIe/6S6NmexjVf/HhKVdwn9Q6Fs+KK3
	FiTrMOtflm2sqRTztEalkW/Wh4Fk+oLulu7GBfnmveQ1wDzo4kD/TXD/oHDZsqhsVGw3kZFm3M6
	eYpl1Er2z2DlJ1PqBNbq6ro1lSVWDm+E=
X-Received: by 2002:a05:6512:3d26:b0:5c3:a7d4:3ad with SMTP id 2adb3069b0e04-5c54dd4789dmr898955e87.57.1797436221742;
        Wed, 16 Dec 2026 07:50:21 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c555607d5asm75285e87.73.2026.12.16.07.50.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:50:21 -0800 (PST)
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
Subject: [PATCH v11 02/13] drm/panel: panel-hitachi-tx10d07vm0baa: Convert to use MIPI DBI bus
Date: Wed, 16 Dec 2026 17:49:45 +0200
Message-ID: <20261216154956.405944-3-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216154956.405944-1-clamor95@gmail.com>
References: <20261216154956.405944-1-clamor95@gmail.com>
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

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>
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

