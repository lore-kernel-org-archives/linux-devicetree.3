Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733716;
	b=qFhmF2LqJlzyOaRRewSdQnsIvIX3X3WWnRqLWbBEk/1tr/RyMFS7jOp3KpFBFwWyc3Gf
	 jVkzhA4t1X4cTmhS2B1zGcWQbTfKUFHv27Tbo0T1amNVFef77xdxDd3fvNQC0sp2IbE8K
	 mmq24v8aJ4PgeKQJSkvXjV657sGRrsEUpPljqMBfRO6GHZ/G3Wbp+yAOodq/LY3qW9RWB
	 QhbQhv92jj3st/nKgFj8hM5PHBaXNgbalqFv/8rsov51x0IfVay8zFcvem3HtQCtue04p
	 vMhIRtgtvGOCKKUead2ooD1um1zaTVvC9V0bxb2cI8kOQvaA6b0b8jAcKqTsEAkszGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b9Gwm2YQJQO9pNF8F0/iCgF3GCpKU0JSC09B8+3Q+eE=;
	b=Vay7OvhZGfPr7MLEK0vstJQnkgwbvazmXYbLjqCQmCDjmqQEEcc3pm0/XP8FCTIJ+2MJ
	 07qHbEQ0MDkvE333WVoH8cjMFKo5FqZ71elFFAPEEp0GUxdJcyHk2Iu0w8BRiHKRRRbu0
	 8n1rnOegNDSAAvnKlvaKB5wNqcIk9sd/1BdDYGs1fQ4kso2zh8CKMn2H1zdbneVcbFRvX
	 4kiJ5Go1AI6iG5MAqxLRtr2bnuNezhTsBeGB1fV+pURDpDZf1pUi+OzbXpb21Pmcgsoxc
	 OBI5Tn+GeqIMlSL6CKmERzkxo+bpY7IEPfHJ1X0Z6bTF3+3jb9JOC/vTz/DzpXdDhyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ih6YeXUH;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FD2A606A6A1
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 12:41:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FD2A606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ih6YeXUH
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso5324687a12.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 04:41:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796733715; x=1797338515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b9Gwm2YQJQO9pNF8F0/iCgF3GCpKU0JSC09B8+3Q+eE=;
        b=ih6YeXUHYilJcB3fYmAZpa3ZMx95TCF1uPOLIrjDaE6vUxzFZDWpVR3RYaD7Mg0XPl
         K66tiiYR49ANWsvDzw6h3HZJNtC2OxHgXGdRracTMsLh5udotQlKGKjsQXwE8t986ILJ
         u89gRWV9GI/GnYfoypTqRE5OUttDn8H5wgzOytglmC8BoMgnCfBy3+g+tpdzoqanMFtD
         2D6fMnMD8yp2yQDCu0cXGHozd9GCzbQskPsqqZaecUbGFT5n+7dxyukdI8dlitZU19T4
         0tudCWtem+dsOQGdIWpxaJwxeWpwDiBiMQPrcF/vk9cb63uygjGg1R7JVyk6SwGmR3GG
         a20Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796733715; x=1797338515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b9Gwm2YQJQO9pNF8F0/iCgF3GCpKU0JSC09B8+3Q+eE=;
        b=E8sKUz5CWilHQauJbLmpvKVsmy+k3IUTpdJM2dbSQpDwIaH3w5Lq8maMti0timkaOT
         t4GT1GVkzZCAdM7vnqaFmwihdEZgRfjupg/OnW6sSTrPBxLpy23Sa/Y64+Y9vXUVeBSQ
         xY68Qe7V+v2ojrEdxzEechmWhMuqZDL4WjgBdI4RyOFgTnn6opzfhi443vNxiJ1WjUQ2
         g4GrdSvMtfR2rlGtY+1nS4JG9aGcXe/jKeUhw/4aLmBwQoVK3X1ToLseJ4Aws7XD5G25
         86xfuuaalkrBaTNab1jB/sTyDKLUoBpp8O/G/pxwTjyJBnTfnjGJAdzVAmf0c2rDWSiv
         6XNg==
X-Forwarded-Encrypted: i=1; AL+hErHGzZMMVe/+MnXrjOgRZRJTuxx6w9XEU8FJH7DqmkUk7TnZLLzCOADrdn+1wCdkC35O4I5PiXF16yxz@vger.kernel.org
X-Gm-Message-State: APuU4Z84+8loJOga5aAo4kv/86YH2HZR/Nu/sr6887CBDz4KQ1jhb4Cm
	qUGaaRgAkbl0mwGEjv3mc9jLoYNw8LZPcuNCYVSgwsDAq6kT/hlHlFDq
X-Gm-Gg: AZFdTZcaHMJ4Sw+luau61Bda+h2r+d1VZY5RXHI1zkFWJguOFO9tPqTfJTOEQa3AoD1
	0vDQx3JNqCSOdGqgQ6wsDgxw5Y2RiLf6yf9irX71OtuWNpakpZxl+9964Gv6A31hzK5oaBMt3dD
	rcNa35qKYQO6BcER6wcUa5qIZkQZNvlTCxLsoSs0Utjad24dDYFhwTmFqIBLfX5VmqOlw96DV5H
	ZeqDVji9EbwhaAsYFrqVfZ+X/OmbwDPb2VMuNv2CihFdNeSxhhYLtzxd1EDWZxq6fXCVIdy0nsB
	SpeCqMTo8RTydNLH32iZ6JJw9BWbpfKvNatp8bSnPEBks0kCLNkZ80SE3U4X7B3HE9wmZInKhtY
	ZRtrNF4EdbV7ZGl3iLZ1sLtoNo8e2DireHcUvTWJX9Bb3ZcuL3XDVNSDmnAqx1QhIx9ASgTwtG5
	HqgmeJs9z+M+zKKMg8dxs3Fl85cc8v18ChIOjZbRJRax09kiwv3Cne/g1bqtNe1/RRs3r8cyEC+
	2sam5GQaPJa1G+cWd4SR8nbmDW5XArI27/s+FqSfrs0sB8fQ/9REAWbq7j5xq+gAleTHsiMAqIt
	IFX8SOGi41kF7s0KSgL02TFyErcoeIhLeeOFxIE0QWqUWQDx3yfsMfyNIzWKncnx03aTkCX12nE
	Pp1zk4yuJQg==
X-Received: by 2002:a17:907:d03:b0:c41:7e99:c6c2 with SMTP id a640c23a62f3a-c52624d3410mr958303866b.44.1796733714666;
        Tue, 08 Dec 2026 04:41:54 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b7624sm513146866b.5.2026.12.08.04.41.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:41:54 -0800 (PST)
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
Subject: [PATCH v10 04/12] drm/panel: panel-lg-lh400wv3: Convert to use MIPI DBI bus
Date: Tue,  8 Dec 2026 14:41:33 +0200
Message-ID: <20261208124141.181932-5-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208124141.181932-1-clamor95@gmail.com>
References: <20261208124141.181932-1-clamor95@gmail.com>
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

