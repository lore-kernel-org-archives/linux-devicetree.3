Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038944;
	b=Th8EkD6aJltxetr2HA2h+X4dMyfN4/rvKwQeRSRHhq71/2Y8shaUXD4c/KkSb1KTwTlz
	 TqYhjJc0tg3WVn07JzC2YuXFCh7WEni41M8FM3uiZiKnpYuNkt1ELDB163+j/cxEsCYk6
	 HBI9JpN5/pOm4xe7yxs4oedrWn9MafvNRObc/B60HNYzPdsDjQwCFDJ8TVH/m5uPk4j4E
	 cijEYMimLbds2f+9Q9Z9XE6MVhq2YppDQi8G7PENT02EHtmr6EJY1Uwch8UJs/y4ZKvsu
	 fZ+mKml+/4b08i34CLTlTtgdM2dcwFRZ2U4AN00QSTkUUfouY/kmx5DlKGel4txHjrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zk35XQqLuKwwcsgeCMoX+XXihrQcIaE5/Eyz4bwd/bQ=;
	b=ODszIXBIbo4HUetPo5y5HI3OVP+jXjxXws6Fic6Fu5Od3y56GMRu4nv4j6JN9ctEM5M5
	 xL8RSUDU6cFNPLM42mvlUyxYxFygXhrbsj14CAzpeC0ki++MutvT753cpo9mkQo1yClDF
	 i4JK3vvfbxkEAxp0NbHxwao9tlqNZcNRw6SnfORHTpIFVDW3Psshw4xHfPNyOzgZuFe8w
	 V2jRsa9vs9MM/bJVZ0XyN6jqkQIjs4atc0COwnMge98zz2DIQ6gylb/IBgaGSEQ51jjAU
	 x4FkOStX26BZGbeI5nlnl4Ar4TqvyckxnGAgHRB9SdjXqa/hh2PE6GvNFEqhwx9Vfzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1niP9wu;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59F24606A698
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:42:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59F24606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1niP9wu
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c4203bbb1e9so1739773266b.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 03:42:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796038943; x=1796643743; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zk35XQqLuKwwcsgeCMoX+XXihrQcIaE5/Eyz4bwd/bQ=;
        b=k1niP9wuZfV0XCOy8YxNsadl/5hcYhu3FTdLUKUSk9wl5TE0opWExFEhZvg6zw7uWE
         FKXc3LQR9dqULNvzIWFfcurWNlCy8s1arcfvTfGem/Z2ag+yYRkPYiQMdxn8TfAYI+KU
         499qoPIhqInSu3F+ZReW488JiU0jo7WtVaR4aQcZqmagLnIf4iE7x4kOO3Ms/5czbISm
         QI5Uto6ArWfkIQ0rH3Kl7BqXxBJacAmXn2n0IVLhiNo3P1pusPOaPRjKTwba2wYNwJCp
         XIsxviCOxmimHAGhD0FYelSZpSg4bJwQ9WPsLIsi+0C0iFqdQ/flCE/1KGCAV6VASYEX
         90Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038943; x=1796643743;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zk35XQqLuKwwcsgeCMoX+XXihrQcIaE5/Eyz4bwd/bQ=;
        b=fELQjn+jhsauMnyw2toKo/WlObnOPnqSv/9+JAb8B59ttKH+o+UR3aDPaJ01M/Ws4+
         G8I4gX0tfPfPMqtYki3YZacyILJcERYDsx7+5aHCo85MhIRPBPVynlNCRVlAQ7kcmjsU
         o6V5iKmtyTP2HGt5274Nl2TlEhyN4YTz1x9TywmJC/MwmFz8maxEPBigRWJM22Uml0WX
         wVJ9okWvUqFNTYULpEd3HnAvDfEEToQ909AHGoUJ69j3cUPEGfxx3ASUJFecEWy4spNS
         /ksmy7+AKi7AAwmHeTRaAHCTn53kUzvDqFzOCB1eZw2c8FLNsjPVlYpbHGL5zvHxq9bP
         FT7w==
X-Forwarded-Encrypted: i=1; AL+hErHovOy37fFqMqHz32DnuB9XAccOyGbzKP9W9sX+GN/u7zmO9oc1gQS/DNfr/cg7+4CpcxdU4fwltbvx@vger.kernel.org
X-Gm-Message-State: APuU4Z9oBj5PyuCYfwPxtWqkxfp7Nxqw/VAGmm0KjEDSkhV34Yc6G5Em
	eSQBrh1d/mQf9KpslT4ztIEU+oljhdRBoHlpjmpzh+PdwIxkKGwSWiuA
X-Gm-Gg: AZFdTZcAw2zy7OU/1hK8+49jEBJ0Ne2hsRObc3BBxlEPbIqv9/kIpfrkvT6UxBj6EQC
	RZBkRRF4X+u/gY3xCXb2qolPbLNknh+Lp7cazlXUSECHaYz7OmoicAZ78iNuImF1H2c6eop+2ce
	3D/EM4JakQ4qYJvzryTqHANLHvkwMkzd8Wh1zPJnJMnrs3qC4IHQ7yIPGdR9zhj2eWoZkVCHgch
	lgQ1hV7ajWUOcSa/fikZpuQpBnVo8kNZrRydbLjkLQiJMh1urDQcNRfYxaUNNQTsDvqhfFaqP2e
	tGI1UXfFsCANRACTZCKr7QwLnlQ72XD+q+/rQ0K6+oV5m6Mz200NRT2WusYoArKoYJorQEz3gPf
	sxvZXa++sOQfDlRoyV6vFY4LhcTs4h07fNarv510LknQe8lKDNspSyIexBN3oAYF2vpoIiejhXP
	jhyPf848IC6Kl89NqpO0DOADCtU1z4hxON5RzTjZMpPqhJZ/aN7UyU7P9he5lOpmmOtjsxHvQUr
	TYm3OwYPpvLNkZQcAycRmon+ZC1JZKWFkvpRyue0AchIakTqr+Hl9PMQbxKrOlw7oj5PtJbiIgn
	ux4pLLU3gGRaKQkmW1C9iS3gPkAsjvN62ze+ZIY3rGAIYXmiGrmTVnP+5hyxHNrNR+zfa8c5RYk
	04wpmf13kgQ==
X-Received: by 2002:a17:907:7403:b0:c51:36d6:d96d with SMTP id a640c23a62f3a-c513a39efcemr1967582166b.4.1796038942724;
        Mon, 30 Nov 2026 03:42:22 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc73d3sm1139733466b.64.2026.11.30.03.42.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:42:22 -0800 (PST)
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
Subject: [PATCH v9 04/13] drm/panel: panel-lg-lh400wv3: Convert to use MIPI DBI bus
Date: Mon, 30 Nov 2026 13:41:45 +0200
Message-ID: <20261130114155.72920-5-clamor95@gmail.com>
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
 drivers/gpu/drm/panel/panel-lg-lh400wv3.c | 34 ++++++++++-------------
 1 file changed, 15 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-lg-lh400wv3.c b/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
index 557bcb6f2ca70..6fe9654a7c3e8 100644
--- a/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
+++ b/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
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
 
@@ -25,7 +23,7 @@ static const struct regulator_bulk_data lg_lh400wv3_supplies[] = {
 
 struct lg_lh400wv3 {
 	struct drm_panel panel;
-	struct mipi_dbi *dbi;
+	struct mipi_dbi_device *dbidev;
 
 	struct regulator_bulk_data *supplies;
 	struct gpio_desc *reset_gpio;
@@ -40,9 +38,10 @@ static inline struct lg_lh400wv3 *to_lg_lh400wv3(struct drm_panel *panel)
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
@@ -54,10 +53,6 @@ static int lg_lh400wv3_prepare(struct drm_panel *panel)
 	struct device *dev = panel->dev;
 	int ret;
 
-	priv->dbi = dev_get_drvdata(dev->parent);
-	if (!priv->dbi)
-		return -ENODEV;
-
 	gpiod_set_value_cansleep(priv->reset_gpio, 1);
 
 	ret = regulator_bulk_enable(ARRAY_SIZE(lg_lh400wv3_supplies), priv->supplies);
@@ -73,7 +68,7 @@ static int lg_lh400wv3_prepare(struct drm_panel *panel)
 	usleep_range(10000, 11000);
 
 	return 0;
-};
+}
 
 static int lg_lh400wv3_enable(struct drm_panel *panel)
 {
@@ -129,7 +124,7 @@ static int lg_lh400wv3_disable(struct drm_panel *panel)
 	usleep_range(10000, 11000);
 
 	return 0;
-};
+}
 
 static int lg_lh400wv3_unprepare(struct drm_panel *panel)
 {
@@ -182,9 +177,9 @@ static const struct drm_panel_funcs lg_lh400wv3_panel_funcs = {
 	.get_modes = lg_lh400wv3_get_modes,
 };
 
-static int lg_lh400wv3_probe(struct platform_device *pdev)
+static int lg_lh400wv3_probe(struct mipi_dbi_device *dbidev)
 {
-	struct device *dev = &pdev->dev;
+	struct device *dev = &dbidev->dev;
 	struct lg_lh400wv3 *priv;
 	int ret;
 
@@ -203,6 +198,9 @@ static int lg_lh400wv3_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(priv->reset_gpio),
 				     "Failed to get reset gpio\n");
 
+	priv->dbidev = dbidev;
+	mipi_dbi_set_drvdata(dbidev, priv);
+
 	ret = drm_panel_of_backlight(&priv->panel);
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to get backlight\n");
@@ -211,9 +209,7 @@ static int lg_lh400wv3_probe(struct platform_device *pdev)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to add panel\n");
 
-	platform_set_drvdata(pdev, priv);
-
-	return 0;
+	return devm_mipi_dbi_attach(dev, dbidev);
 }
 
 static const struct of_device_id lg_lh400wv3_of_match[] = {
@@ -222,14 +218,14 @@ static const struct of_device_id lg_lh400wv3_of_match[] = {
 };
 MODULE_DEVICE_TABLE(of, lg_lh400wv3_of_match);
 
-static struct platform_driver lg_lh400wv3_driver = {
+static struct mipi_dbi_driver lg_lh400wv3_driver = {
 	.driver = {
 		.name = "panel-lg-lh400wv3",
 		.of_match_table = lg_lh400wv3_of_match,
 	},
 	.probe = lg_lh400wv3_probe,
 };
-module_platform_driver(lg_lh400wv3_driver);
+module_mipi_dbi_driver(lg_lh400wv3_driver);
 
 MODULE_AUTHOR("Svyatoslav Ryhel <clamor95@gmail.com>");
 MODULE_DESCRIPTION("LG LH400WV3-SD04 MIPI DBI Type B panel driver");
-- 
2.53.0

