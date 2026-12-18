Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611147;
	b=G4N0iwyuww1kgqlJUTR7XTEsK5fhVt5nzmUNeegj1YmhFlzzaBo7vj9ICro17Id0B+Gm
	 AvuT5/9WtIn1TJSRQYdygfv66EvsX6hqio+8bBIK2ZBVrSw0n6T2Feh5IQFSGnkiK64Gr
	 gqBCif05dK4+ECvwk4fk/qCTkHKvbZAAzg7BrdoKA/ZsNyHiE/OPXhhTRowjY7QdilxIU
	 LqEj4vcQd42BmTAES2SbnJq/1IT+6+zoPKK2DoEaD9F2hhz/q/oEEKm30KVfO5V2xn6Yf
	 B6zy7pNnzSAM8nvrBzEeIHtQZ3FAyH6AY4bNGS+Sc+mUMXENTpdsyxsb+Nil8GDW/Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YXLtC/oejyCZdMmMzGXmVJbbT00sgINHVoVH3pP+Psw=;
	b=f8faZQ5lID57r5JUuvlxYOAJ9UoLcC52GeUbcoYezkl8Qww5SezquehbLamVelbY29u+
	 5qduO9Nxn3kbPF6FTw/Tu9ifgx6MEgHySK0T6SvlDPrALCEtmO4nQQ8THM7OI6QjLiBuj
	 7hN39uAtGhCDy5sTArB2pXsquj8h3sU7b3xWpF6qjf90ks57N+88xWrjmzhBnKNmYENvX
	 Oab/gwMW94iG8ZuW0ems+TteWx0fEZL7PbOZnR+Nm5uI6/+b0USiSZI8xOPz0iLijS1ak
	 1nW7kDKuAIFAjmo4/W8TSWOSCxAGw58AYkKO5teR4+/yA1CPzIeXGq1x7aOnHCQQ3Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wZPeDsPU;
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A365606A33E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 16:25:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A365606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wZPeDsPU
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3b471f641e1so21936321fa.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:25:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611143; x=1798215943; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YXLtC/oejyCZdMmMzGXmVJbbT00sgINHVoVH3pP+Psw=;
        b=wZPeDsPUzI6L4PbyfXrS1MZkUcuW7dMGhhpDVIGnL6EsssWj2lACe0ddCMJS8vesyl
         BbnsJkoqc1fKJv68WgYfd0dFkwfx2gKH9KvX01Ra7J7b+UzxkXAozwic1Bswz6ntnRhP
         OJfmydpFaoJFAwjnolytoZ4i1Zp/7m9PkmEo/SnaQqTp+RYkEovMCdwNlMG57yBaYhuc
         RwOkC39+Ctn7Fa7zfux3f4fYm2clmLV/dI6rjZH5gpFUgjpAUiHSFZgaxkyNsXOs+S47
         SS+37D39FqJsB+hWus4UvVGzudUbnhGEKZEMD1nkqWBG3z9RNI5ytnLDvjs/REeiYNez
         zNWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611143; x=1798215943;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YXLtC/oejyCZdMmMzGXmVJbbT00sgINHVoVH3pP+Psw=;
        b=PEwbEF6cMbdS+VKiKkFsjYHyKST1BBfvLLkGASwfrsMkzSf5X8muB/CSPhVk2RMYY3
         N/knkaEB6BRJwTdYE8JY6ZgHTtbjMAkuu5jThZaLfOz1pzSGcosZ098vaagdLRmU20PI
         h5Cr/HlNoXZ4vbPYBlbvqYs2+v0VlQNho3lNPbnFUB63TGw6MWeui4RWYBeKFNQcfnpD
         tEz8NezHVkHzU8HMFWzaYaoSY3N2jkT0waGs9DXE6U8araGd0usR+ZYFrtgBmNznV4Ba
         rQdjhUqFPUod6NHdrFeYauT6YwtXklh1LsFFDi19iKtVw6Pxj3svlMdfgDEKTw1cRssx
         Wmjg==
X-Forwarded-Encrypted: i=1; AL+hErEufuuBCtv3dJXPy3hyC1HET2O+FYZn0Kn1ufKe+HE47OpDpd+9buZQxILKXreK6zpYWPaFdyVPa8bM@vger.kernel.org
X-Gm-Message-State: AB4q+uGGWVL1OW6AP0Ri/LvdQBkOyKw23NU85PeQ0ad/Q2StOQ26ZmZe
	bGpb1fwi8HN0k9+DEaHwdyLul39nRfs+nwtHuRZcJ2jAvc5yFN/Gsos5
X-Gm-Gg: AZFdTZeyV6A0tdk3K5GlrMMLba1BT8P+k+1fWK7B1Vwq/Oki8MAnsyR8eXysDwtysoq
	tXg1d+ymXosnbpCguLsxn8Bfv1w6Qq+ys4RfDqELjoxKmmjbCmYgAR66ZS3I/Yr6AL4BBoFEQ75
	gONtVgRLvj7O4fQcie/IM5dnmKzCBbdI8wKlxUgBKA6bxTh70/wHMgOVDRG/C+MLpAuEbpyH/pF
	a94MhV4Gkp2rd98hnyC4MWlIdTr5EVpoAcaVB4m3OiNlVBov1k7bK5EeT47QCA0VvaTbY3lApkt
	nzLFSxkwO/MM+L43A9hfsKkcdpyfw5ScvjZkGceMSR0j0F40BDdILygeByxUJ6P5eoP6DrVrQov
	P4zMVd4+adg8rAca4CEGKpa6iiBhw8wC5OnVphbJpGd+OMouxEUoxifZrI6V9QtFXnsl8d1wcHf
	/BXjvnfgkDgR8m75/isLJ++a6fN1bmoF0B9TEkTH7J9Ek/dEqAWt/+U1YUHDc8qYzrrGWIr0Qte
	+iJBCE6igDRYP2Ltft+06/Tr9K5AdIt2qrrHguDXc7J6bD/cXWUJf+DSY3LfYaKh4U48vy+Zuaq
	QjlC6DY8w04hz/wjwJxQH6qgtU2vDD9T6Q4pE6po1lIIsUEURSCHmMiaGxH+bzOHdps88GyOu3b
	IF4lFfkWumRuLtSYquNBPr0Z9USsLyeY=
X-Received: by 2002:a2e:a802:0:b0:3b0:2508:20bc with SMTP id 38308e7fff4ca-3bba5cf3dfemr13281391fa.15.1797611142500;
        Fri, 18 Dec 2026 08:25:42 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bb82c1183bsm12371331fa.24.2026.12.18.08.25.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:25:40 -0800 (PST)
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
Subject: [PATCH v12 04/13] drm/panel: panel-lg-lh400wv3: Convert to use MIPI DBI bus
Date: Fri, 18 Dec 2026 18:24:58 +0200
Message-ID: <20261218162507.144870-5-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218162507.144870-1-clamor95@gmail.com>
References: <20261218162507.144870-1-clamor95@gmail.com>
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
 drivers/gpu/drm/panel/Kconfig             |  2 +-
 drivers/gpu/drm/panel/panel-lg-lh400wv3.c | 34 ++++++++++-------------
 2 files changed, 16 insertions(+), 20 deletions(-)

diff --git a/drivers/gpu/drm/panel/Kconfig b/drivers/gpu/drm/panel/Kconfig
index a156341c86817..d040b0985df9d 100644
--- a/drivers/gpu/drm/panel/Kconfig
+++ b/drivers/gpu/drm/panel/Kconfig
@@ -588,8 +588,8 @@ config DRM_PANEL_LG_LG4573
 config DRM_PANEL_LG_LH400WV3
 	tristate "LG LH400WV3 MIPI DBI Type B panel"
 	depends on OF
+	depends on DRM_MIPI_DBI_BUS
 	depends on BACKLIGHT_CLASS_DEVICE
-	select DRM_MIPI_DBI
 	select VIDEOMODE_HELPERS
 	help
 	  Say Y here if you want to enable support for the LG LH400WV3 MIPI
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

