Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896656;
	b=mW87y9H10Zv+C9fUZAQheAgj0ApZxB7FhCcckTX1N670N8nfH/zOc0Fkkd3PyWB+YjMv
	 Ai3qctlmzVL3ajNB5VjsBSFXA8oJ67KmBJtQmOvxcvpmOioyG29v4cI9FjiVpFI2uyBzv
	 N/1McY90EC2QzIlyL9CC+Io21EpqUbJyEhXXLVo7s1nZM0azHufs/9UWUnUWgN7MAdEKu
	 zflTCIqaB50hdq1YiGORIkuUonQzg+/719dEKEEDmLJrB2S8IkSNUGnZmSOj/fdARHy2T
	 HP8BiEre8zKyRROGqbpTGRNL4tV+QbSc2zaLUcDnW6648e4nbPV0zikLG7ehjox6Pig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zx0OT4cBpMc1JMm7gBkQ7AtRpf5A3h+pl7ZrbhSg75A=;
	b=1sFBGfmOv+4GeUocbtu9oXlDZBXKX66W1m2BdbroQ86A+SKR8S3HEkXPPRciDdxmEdrW
	 HdRMmiH33WzVDzLdn3ediTP9UmqMx6u96tg87pmQeBWSkDh3nJkO3mLPE7sav2K+AZgS9
	 iioN49yIdCjqinUCUIZLqtLDh1Qp5d1mIjdC5mvy9D+qZ/lrf5NM3fY+n5qY1RenAf6fs
	 w4mgzwVLBwDIdjUubCx6fg5SSYAkaoM1dU7EnC6Oup4E8IEs1sSCoc/gLvG4Jx8hRFdd2
	 kXidEoSjbYZF/bT4kDjQGmr+mizPt/n5WnFhjzRTdgKoP6HDE46EC7H2zvb3m4+Gsqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YlR5nVVD;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F44A606A684
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 13:30:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F44A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YlR5nVVD
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bf55591906so471135e9.1
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 05:30:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798896654; x=1799501454; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zx0OT4cBpMc1JMm7gBkQ7AtRpf5A3h+pl7ZrbhSg75A=;
        b=YlR5nVVDaBFp+J6RnzCw3AUShUkOk7wOKmLRQaGkdPvkZpaVAAAtfZQXjIEk5LC9+W
         9NKrhrm2TU/lXFHfclxwECpd/03TvnNpiTdW7WjB43c5rWOILfqyf4Pw4pwNgSG/9M7z
         UYJCpWVjYUaRamrnYcajHbI3lUng3c107j/48t6u1hIxfvpy0IL9A+CdvS4KrdNRA7h6
         hfiaZyAuYqPhGUm5g0wQMj2XMbXA1qdEsW//UX8yc3hHBK/zrJw4j0PJZ/OhHwHNp82I
         6euV/74nG5cujzBuIJitxPN3KHzFODfaVr85u+t4Iphs972GO480gZk5d8hAm8fx7DrN
         D0qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798896654; x=1799501454;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zx0OT4cBpMc1JMm7gBkQ7AtRpf5A3h+pl7ZrbhSg75A=;
        b=qMdpOCHEsALk9ZNl70HVdxiFpODy+vBgYt4Mpy6OoO5Cl1Y58D3GL2DECD8M4YglB3
         35GhFFMnYUq0bPT5s3j9S+bO6aQbnmyC8f7YmWOUXp7XCLHpWGUyxTXNbBlFpio7YAL1
         3ssWT/JAH/aPPItTujiuH5hlUhFN6XEFA/v15nsiosaaAlLWHzN0VNK4auQ4YnMwaRxo
         LKACoNxpuj19zs4A1fCnD99OFlYO0dvVkQMHzE5TR0Xaca/10bMIYM/VrHJU9D5Wu1+o
         HjcI96rL9+h+KuU2ftmswta1cZaGeJKj/4Ruz3I11ucpCaT+1nFEfHFB709x+S2DOcc1
         t27w==
X-Forwarded-Encrypted: i=1; AL+hErHW9LzYkn7bT12QdmqafjAtmjvbtMzW1xO4FVJGZy7B+/Y8O7xORmCJOgElSbtCzpEW8cEc3eXCoHkI@vger.kernel.org
X-Gm-Message-State: AB4q+uH2B287psZ/q9G+E1oUx8Xs6cYFhSj67RnkQ2FkZdimQpORNKqn
	hJyWRfHl2t2MY45inOAUuvaVvXeWtByTgqtln3T//ZPwSyWEZ0th9Fmc
X-Gm-Gg: AZFdTZdfxVC0JFvpmkm1uKBLdWwLanUSvopuVthMwBAADSdeSu4kQNCVi+ohQNqrNRO
	2bPhC6Gfh/3dxFD4R+bdACCf+1FQnpctnpMLk5KxVofwkFrHA0EPhLVBw40T5TbjKgGxJ/Y/etg
	delYICSQC8CSTiIwjZ8YmpnwmrApqRWo46mY81eCkVXcH2xk08qpEYCqCKDwN2I16S5RJtxGLwv
	4mkXUAybWg30lUcIgr49FVlqEW1ZdbZ2kR+q9tQ+WzQcBAk1cOqQBh+iEXe1iCmYZhG1sJPIGXs
	6WZ/swP8XUcyVTDtPMU57nJPYmnzX+Xg/eaocJ5bir3e6Ci26fmg75d7SW3DXCNOnqFZQDSm668
	f1FdEICjpAt22JhbHePiloVkVXLPRST0TcvNPHLsrHRt51uCZZNsjIfS0ObLWDAk0MhY7viLD2D
	6Bp+BPMMHGxwIXZJabgBYxkzGqD3EWMN9ncMM2IJHrMx4VkR+JJCspjxPnJRePBW/nW5DCnuW8E
	y8lemKt2O8L6fQasQiwerqOrpfpRKnxZLDbh6oOCosK0L9+mIkScavBf+5jnJ3r6ZX8krPkLVkt
	k+Mai2GKvSON4oScobLrZ/ifZ7TueWlawD22LbtAlJuR
X-Received: by 2002:a05:600c:3485:b0:4bd:b556:6a56 with SMTP id 5b1f17b1804b1-4bdcf8a327emr505554955e9.18.1798896653697;
        Sat, 02 Jan 2027 05:30:53 -0800 (PST)
Received: from pipa ([109.166.136.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm900657255e9.1.2027.01.02.05.30.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:30:53 -0800 (PST)
From: Illia Novikov <illania22@gmail.com>
To: Junjie Cao <junjie.cao@linux.dev>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Abel Vesa <abelvesa@kernel.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Illia Novikov <illania22@gmail.com>
Subject: [PATCH v2 2/3] drm/panel: novatek-nt36532: Add support for Xiaomi Pad 6 panel
Date: Sat,  2 Jan 2027 13:30:36 +0000
Message-ID: <20270102133037.6712-3-illania22@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102133037.6712-1-illania22@gmail.com>
References: <20270102133037.6712-1-illania22@gmail.com>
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

Add a panel descriptor and initialization sequence for the 1800x2880
dual-DSI panel used on the Xiaomi Pad 6. The panel uses DSC v1.1 with two
450x20 slices and needs separate vddio, dvddbuck and dvddldo supplies
together with panel-specific reset and power-off timing.

Extend panel_info with panel-specific regulator supplies, reset GPIO
flags, reset callback and off callback so the existing CSOT panel and the
Xiaomi Pad 6 panel can share the driver.

The panel supports 120 Hz, 90 Hz and 60 Hz refresh modes. It uses a
constant compressed link clock; 60 Hz extends the vertical front porch
while 90 Hz extends the horizontal front porch and changes the panel
scan-sync registers. Keep 120 Hz as the preferred mode.

Based on the downstream Pipa panel driver by Luka Panio.

Signed-off-by: Illia Novikov <illania22@gmail.com>
---
 drivers/gpu/drm/panel/panel-novatek-nt36532.c | 459 ++++++++++++++++--
 1 file changed, 427 insertions(+), 32 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36532.c b/drivers/gpu/drm/panel/panel-novatek-nt36532.c
index 41d2721e0..f196a3141 100644
--- a/drivers/gpu/drm/panel/panel-novatek-nt36532.c
+++ b/drivers/gpu/drm/panel/panel-novatek-nt36532.c
@@ -3,6 +3,7 @@
  * Novatek NT36532 DriverIC panels driver
  * Based on the template generated by linux-mdss-dsi-panel-driver-generator
  *
+ * Copyright (c) 2024 Luka Panio <lukapanio@gmail.com>
  * Copyright (c) 2025, 2026 Junjie Cao <junjie.cao@linux.dev>
  */
 
@@ -18,6 +19,9 @@
 
 #include <drm/display/drm_dsc.h>
 #include <drm/display/drm_dsc_helper.h>
+#include <drm/drm_connector.h>
+#include <drm/drm_crtc.h>
+#include <drm/drm_encoder.h>
 #include <drm/drm_mipi_dsi.h>
 #include <drm/drm_modes.h>
 #include <drm/drm_panel.h>
@@ -37,16 +41,23 @@ struct panel_info {
 	enum mipi_dsi_pixel_format format;
 	unsigned long mode_flags;
 
-	const struct drm_display_mode display_mode;
+	const struct drm_display_mode *modes;
+	unsigned int num_modes;
 
 	const struct drm_dsc_config *dsc_cfg;
 
+	const struct regulator_bulk_data *supplies;
+	unsigned int num_supplies;
+
+	enum gpiod_flags reset_gpio_flags;
+	void (*reset)(struct nt36532 *ctx);
 	int (*init_sequence)(struct nt36532 *ctx);
+	int (*off)(struct nt36532 *ctx);
 
 	bool is_dual_dsi;
 };
 
-static const struct regulator_bulk_data nt36532_supplies[] = {
+static const struct regulator_bulk_data csot_supplies[] = {
 	{ .supply = "vddio" }, /* 1.8v */
 };
 
@@ -76,17 +87,17 @@ static int nt36532_prepare(struct drm_panel *panel)
 	struct nt36532 *ctx = to_nt36532(panel);
 	int ret;
 
-	ret = regulator_bulk_enable(ARRAY_SIZE(nt36532_supplies),
+	ret = regulator_bulk_enable(ctx->panel_info->num_supplies,
 				    ctx->supplies);
 	if (ret < 0)
 		return ret;
 
-	nt36532_reset(ctx);
+	ctx->panel_info->reset(ctx);
 
 	ret = ctx->panel_info->init_sequence(ctx);
 	if (ret < 0) {
 		gpiod_set_value_cansleep(ctx->reset_gpio, 1);
-		regulator_bulk_disable(ARRAY_SIZE(nt36532_supplies),
+		regulator_bulk_disable(ctx->panel_info->num_supplies,
 				       ctx->supplies);
 		return ret;
 	}
@@ -113,24 +124,60 @@ static int nt36532_unprepare(struct drm_panel *panel)
 	struct device *dev = &ctx->dsi[0]->dev;
 	int ret;
 
-	ret = nt36532_off(ctx);
+	ret = ctx->panel_info->off(ctx);
 	if (ret < 0)
 		dev_err(dev, "Failed to un-initialize panel: %d\n", ret);
 
 	gpiod_set_value_cansleep(ctx->reset_gpio, 1);
-	regulator_bulk_disable(ARRAY_SIZE(nt36532_supplies), ctx->supplies);
+	regulator_bulk_disable(ctx->panel_info->num_supplies, ctx->supplies);
 
 	return 0;
 }
 
+static unsigned int nt36532_get_refresh(struct nt36532 *ctx)
+{
+	struct drm_encoder *encoder = ctx->panel.bridge.encoder;
+	struct drm_crtc *crtc;
+
+	if (!encoder)
+		return 120;
+
+	crtc = encoder->crtc;
+	if (crtc && crtc->state)
+		return drm_mode_vrefresh(&crtc->state->mode);
+
+	return 120;
+}
+
 static int nt36532_get_modes(struct drm_panel *panel,
 			     struct drm_connector *connector)
 {
 	struct nt36532 *ctx = to_nt36532(panel);
 	const struct panel_info *panel_info = ctx->panel_info;
+	unsigned int i;
+	int count = 0;
+
+	if (panel_info->modes[0].width_mm)
+		connector->display_info.width_mm = panel_info->modes[0].width_mm;
+	if (panel_info->modes[0].height_mm)
+		connector->display_info.height_mm = panel_info->modes[0].height_mm;
+
+	for (i = 0; i < panel_info->num_modes; i++) {
+		struct drm_display_mode *mode;
+
+		mode = drm_mode_duplicate(connector->dev,
+					  &panel_info->modes[i]);
+		if (!mode)
+			return count ? count : -ENOMEM;
+
+		if (!i)
+			mode->type |= DRM_MODE_TYPE_PREFERRED;
+		drm_mode_set_name(mode);
+		drm_mode_probed_add(connector, mode);
+		count++;
+	}
 
-	return drm_connector_helper_get_modes_fixed(connector,
-						    &panel_info->display_mode);
+	return count;
 }
 
 static const struct drm_panel_funcs nt36532_panel_funcs = {
@@ -287,19 +334,21 @@ static int csot_init_sequence(struct nt36532 *ctx)
 	return dsi_ctx.accum_err;
 }
 
-static const struct drm_display_mode csot_display_mode = {
-	/* 120Hz, the typical value */
-	.clock = (1500 + 118 + 20 + 100) * 2 * (2120 + 26 + 2 + 208) * 120 / 1000,
-	.hdisplay = 1500 * 2,
-	.hsync_start = (1500 + 118) * 2,
-	.hsync_end = (1500 + 118 + 20) * 2,
-	.htotal = (1500 + 118 + 20 + 100) * 2,
-	.vdisplay = 2120,
-	.vsync_start = 2120 + 26,
-	.vsync_end = 2120 + 26 + 2,
-	.vtotal = 2120 + 26 + 2 + 208,
-	.width_mm = 250,
-	.height_mm = 177,
+static const struct drm_display_mode csot_modes[] = {
+	{
+		/* 120Hz, the typical value */
+		.clock = (1500 + 118 + 20 + 100) * 2 * (2120 + 26 + 2 + 208) * 120 / 1000,
+		.hdisplay = 1500 * 2,
+		.hsync_start = (1500 + 118) * 2,
+		.hsync_end = (1500 + 118 + 20) * 2,
+		.htotal = (1500 + 118 + 20 + 100) * 2,
+		.vdisplay = 2120,
+		.vsync_start = 2120 + 26,
+		.vsync_end = 2120 + 26 + 2,
+		.vtotal = 2120 + 26 + 2 + 208,
+		.width_mm = 250,
+		.height_mm = 177,
+	},
 };
 
 static const struct drm_dsc_config csot_dsc_cfg = {
@@ -330,22 +379,23 @@ static int nt36532_probe(struct mipi_dsi_device *dsi)
 	if (IS_ERR(ctx))
 		return PTR_ERR(ctx);
 
-	ret = devm_regulator_bulk_get_const(&dsi->dev,
-					    ARRAY_SIZE(nt36532_supplies),
-					    nt36532_supplies, &ctx->supplies);
+	ctx->panel_info = of_device_get_match_data(dev);
+	panel_info = ctx->panel_info;
+	if (!panel_info)
+		return -ENODEV;
+
+	ret = devm_regulator_bulk_get_const(dev, panel_info->num_supplies,
+					    panel_info->supplies,
+					    &ctx->supplies);
 	if (ret < 0)
 		return ret;
 
-	ctx->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_OUT_LOW);
+	ctx->reset_gpio = devm_gpiod_get(dev, "reset",
+					 panel_info->reset_gpio_flags);
 	if (IS_ERR(ctx->reset_gpio))
 		return dev_err_probe(dev, PTR_ERR(ctx->reset_gpio),
 				     "Failed to get reset-gpios\n");
 
-	ctx->panel_info = of_device_get_match_data(dev);
-	panel_info = ctx->panel_info;
-	if (!panel_info)
-		return -ENODEV;
-
 	ctx->dsc = *panel_info->dsc_cfg;
 
 	if (panel_info->is_dual_dsi) {
@@ -400,19 +450,364 @@ static int nt36532_probe(struct mipi_dsi_device *dsi)
 	return 0;
 }
 
+static int pipa_init_sequence(struct nt36532 *ctx)
+{
+	struct mipi_dsi_device *dsi = to_primary_dsi(ctx);
+	struct drm_dsc_picture_parameter_set pps;
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = dsi };
+
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xff, 0x27);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xd0, 0x31);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xd1, 0x20);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xd2, 0x38);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xde, 0x43);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xdf, 0x02);
+
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xff, 0x23);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x00, 0x80);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x01, 0x84);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x05, 0x2d);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x06, 0x00);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x11, 0x03);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x12, 0x2a);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x15, 0xd0);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x16, 0x16);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x29, 0x0a);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x30, 0xff);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x31, 0xfe);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x32, 0xfd);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x33, 0xfb);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x34, 0xf8);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x35, 0xf5);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x36, 0xf3);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x37, 0xf2);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x38, 0xf2);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x39, 0xf2);
+
+	mipi_dsi_dcs_set_pixel_format_multi(&dsi_ctx, 0xef);
+
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x3b, 0xec);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x3d, 0xe9);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x3f, 0xe5);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x40, 0xe5);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x41, 0xe5);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x2a, 0x13);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x45, 0xff);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x46, 0xf4);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x47, 0xe7);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x48, 0xda);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x49, 0xcd);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x4a, 0xc0);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x4b, 0xb3);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x4c, 0xb1);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x4d, 0xb1);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x4e, 0xb1);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x4f, 0x95);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x50, 0x79);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x51, 0x5c);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x52, 0x58);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x53, 0x58);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x54, 0x58);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x2b, 0x0e);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x58, 0xff);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x59, 0xfb);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x5a, 0xf7);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x5b, 0xf3);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x5c, 0xef);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x5d, 0xe3);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x5e, 0xd8);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x5f, 0xd6);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x60, 0xd6);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x61, 0xd6);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x62, 0xc8);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x63, 0xb7);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x64, 0xaa);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x65, 0xa8);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x66, 0xa8);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x67, 0xa8);
+
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xff, 0x20);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x17, 0x02);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x32, 0x72);
+
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xff, 0x22);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x9f, 0x57);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb0, 0x1f, 0x1f, 0x1f, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb1, 0x4d, 0x4d, 0x4d, 0x4d);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb2, 0x1e, 0x1e, 0x1e, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb3, 0x6c, 0x6c, 0x6c, 0x6c);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb4, 0x1f, 0x1f, 0x1f, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb5, 0x44, 0x44, 0x44, 0x44);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb8, 0x00);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb9, 0x6e);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xba, 0x6e);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xbb, 0x6e);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xbe, 0x0b);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xbf, 0x6e);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xc1, 0x6e);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xc3, 0x6e);
+
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xff, 0x23);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xba, 0x7a, 0x5d);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xbb, 0x77, 0x60);
+
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xff, 0x24);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x1c, 0x80);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x92, 0x45, 0x00, 0xc0);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xdb, 0x33);
+
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xff, 0x25);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x05, 0x00);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x23, 0x09);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x24, 0x16);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x2a, 0x09);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x2b, 0x16);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x42, 0x0b);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xc5, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xf6, 0x02);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xf7, 0x48);
+
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xff, 0x26);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x04, 0x75);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x19, 0x10, 0x12, 0x12, 0x12);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x1a, 0xc5, 0xa3, 0xa3, 0xa3);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x1b, 0x0f, 0x11, 0x11, 0x11);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x1c, 0xe8, 0xc6, 0xc6, 0xc6);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x1e, 0x45);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x1f, 0x45);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x2a, 0x10, 0x12, 0x12, 0x12);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x2b, 0xc0, 0x9e, 0x9e, 0x9e);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x2f, 0x0b);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x30, 0x45);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x32, 0x45);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x33, 0x22);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x34, 0x92);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x35, 0x78);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x36, 0x96);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x37, 0x78);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x38, 0x06);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x3a, 0x45);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x40, 0x47);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x41, 0x47);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x42, 0x47);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x45, 0x0b);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x46, 0x47);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x48, 0x47);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x4a, 0x47);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x84, 0x16, 0x16, 0x16);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x85, 0x26, 0x26, 0x26);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x8b, 0xaa);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x99, 0x26, 0x26, 0x26, 0x26);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x9a, 0xb6, 0xb6, 0xb6, 0xb6);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x9b, 0x25, 0x25, 0x25, 0x25);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x9c, 0xd4, 0xd4, 0xd4, 0xd4);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x9d, 0x26, 0x26, 0x26, 0x26);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x9e, 0xac, 0xac, 0xac, 0xac);
+
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xff, 0x27);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x01, 0xc1);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x07, 0x01);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x08, 0x3c, 0x0d);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x0a, 0xeb, 0x40);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x0c, 0x4b, 0x00);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x0e, 0xeb, 0x40);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x10, 0x4b, 0x00);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x14, 0x11);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x76, 0xf0);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x77, 0x02);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x79, 0x29);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x7e, 0x4e);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x80, 0xc9, 0x0c);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x81, 0x3d, 0x00);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x82, 0xcb, 0xc0);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x84, 0x92, 0x00);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x85, 0x36, 0x00);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x86, 0xcb, 0xc0);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x88, 0x92, 0x00);
+
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xff, 0x2a);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x14, 0x09);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x1e, 0x09);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x1f, 0x09);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xa3, 0x00);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xc5, 0x09);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xc6, 0x16);
+
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xff, 0x10);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xfb, 0x01);
+	if (nt36532_get_refresh(ctx) == 90) {
+		mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb3, 0x80);
+		mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb2, 0x00);
+	} else {
+		mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb3, 0x40);
+		mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb2, 0x91);
+	}
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x90, 0x03);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x91,
+				     0x89, 0x28, 0x00, 0x14, 0xd2, 0x00, 0x01, 0xf4,
+				     0x01, 0xab, 0x00, 0x06, 0x05, 0x7a, 0x06, 0x1a);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x92, 0x10, 0xf0);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x35, 0x00);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x3b, 0x03, 0xd8, 0x1a, 0x0a, 0x0a, 0x00);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x51, 0x0f, 0xff);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x53, 0x24);
+	mipi_dsi_dcs_exit_sleep_mode_multi(&dsi_ctx);
+	mipi_dsi_msleep(&dsi_ctx, 70);
+
+	mipi_dsi_dcs_set_display_on_multi(&dsi_ctx);
+	mipi_dsi_msleep(&dsi_ctx, 40);
+
+	drm_dsc_pps_payload_pack(&pps, &ctx->dsc);
+	mipi_dsi_picture_parameter_set_multi(&dsi_ctx, &pps);
+	mipi_dsi_compression_mode_multi(&dsi_ctx, true);
+	mipi_dsi_msleep(&dsi_ctx, 120);
+
+	return dsi_ctx.accum_err;
+}
+
+static void pipa_reset(struct nt36532 *ctx)
+{
+	msleep(120);
+
+	gpiod_set_value_cansleep(ctx->reset_gpio, 1);
+	usleep_range(12000, 13000);
+	gpiod_set_value_cansleep(ctx->reset_gpio, 0);
+	usleep_range(12000, 13000);
+	gpiod_set_value_cansleep(ctx->reset_gpio, 1);
+	usleep_range(12000, 13000);
+	gpiod_set_value_cansleep(ctx->reset_gpio, 0);
+	usleep_range(12000, 13000);
+	msleep(120);
+}
+
+static int pipa_off(struct nt36532 *ctx)
+{
+	struct mipi_dsi_device *dsi = to_primary_dsi(ctx);
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = dsi };
+
+	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
+	mipi_dsi_msleep(&dsi_ctx, 20);
+	mipi_dsi_dcs_enter_sleep_mode_multi(&dsi_ctx);
+	mipi_dsi_msleep(&dsi_ctx, 120);
+
+	return dsi_ctx.accum_err;
+}
+
+/*
+ * The Xiaomi Pad 6 panel uses a constant compressed link clock
+ * (167.838720 MHz). 60 Hz extends the vertical front porch; 90 Hz extends
+ * the horizontal front porch and changes the panel scan sync registers.
+ * Horizontal timing covers both DSI links and the two DSC slices.
+ */
+static const struct drm_display_mode pipa_modes[] = {
+	{
+		.clock = 785246,
+		.hdisplay = 1800,
+		.hsync_start = 1800 + 200,
+		.hsync_end = 1800 + 200 + 4,
+		.htotal = 1800 + 200 + 4 + 92,
+		.vdisplay = 2880,
+		.vsync_start = 2880 + 26,
+		.vsync_end = 2880 + 26 + 2,
+		.vtotal = 2880 + 26 + 2 + 214,
+		.width_mm = 148,
+		.height_mm = 237,
+		.type = DRM_MODE_TYPE_DRIVER,
+	},
+	{
+		.clock = 785246,
+		.hdisplay = 1800,
+		.hsync_start = 1800 + 200,
+		.hsync_end = 1800 + 200 + 4,
+		.htotal = 1800 + 200 + 4 + 92,
+		.vdisplay = 2880,
+		.vsync_start = 2880 + 3148,
+		.vsync_end = 2880 + 3148 + 2,
+		.vtotal = 2880 + 3148 + 2 + 214,
+		.width_mm = 148,
+		.height_mm = 237,
+		.type = DRM_MODE_TYPE_DRIVER,
+	},
+	{
+		.clock = 673042,
+		.hdisplay = 1800,
+		.hsync_start = 1800 + 498,
+		.hsync_end = 1800 + 498 + 4,
+		.htotal = 1800 + 498 + 4 + 92,
+		.vdisplay = 2880,
+		.vsync_start = 2880 + 26,
+		.vsync_end = 2880 + 26 + 2,
+		.vtotal = 2880 + 26 + 2 + 214,
+		.width_mm = 148,
+		.height_mm = 237,
+		.type = DRM_MODE_TYPE_DRIVER,
+	},
+};
+
+static const struct drm_dsc_config pipa_dsc_cfg = {
+	.dsc_version_major = 1,
+	.dsc_version_minor = 1,
+	.slice_height = 20,
+	.slice_width = 450,
+	.slice_count = 2,
+	.bits_per_component = 8,
+	.bits_per_pixel = 8 << 4,
+	.block_pred_enable = true,
+};
+
+static const struct regulator_bulk_data pipa_supplies[] = {
+	{ .supply = "vddio" },
+	{ .supply = "dvddbuck" },
+	{ .supply = "dvddldo" },
+};
+
+static const struct panel_info pipa_panel_info = {
+	.lanes = 4,
+	.format = MIPI_DSI_FMT_RGB888,
+	.mode_flags = MIPI_DSI_MODE_VIDEO | MIPI_DSI_CLOCK_NON_CONTINUOUS |
+		      MIPI_DSI_MODE_LPM | MIPI_DSI_MODE_DSC_ALL_SLICES_IN_PKT,
+	.modes = pipa_modes,
+	.num_modes = ARRAY_SIZE(pipa_modes),
+	.dsc_cfg = &pipa_dsc_cfg,
+	.supplies = pipa_supplies,
+	.num_supplies = ARRAY_SIZE(pipa_supplies),
+	.reset_gpio_flags = GPIOD_OUT_LOW,
+	.reset = pipa_reset,
+	.init_sequence = pipa_init_sequence,
+	.off = pipa_off,
+	.is_dual_dsi = true,
+};
+
 static const struct panel_info csot_panel_info = {
 	.lanes = 4,
 	.format = MIPI_DSI_FMT_RGB888,
 	.mode_flags = MIPI_DSI_MODE_VIDEO | MIPI_DSI_CLOCK_NON_CONTINUOUS |
 		      MIPI_DSI_MODE_LPM | MIPI_DSI_MODE_DSC_ALL_SLICES_IN_PKT,
-	.display_mode = csot_display_mode,
+	.modes = csot_modes,
+	.num_modes = ARRAY_SIZE(csot_modes),
 	.dsc_cfg = &csot_dsc_cfg,
+	.supplies = csot_supplies,
+	.num_supplies = ARRAY_SIZE(csot_supplies),
+	.reset_gpio_flags = GPIOD_OUT_LOW,
+	.reset = nt36532_reset,
 	.init_sequence = csot_init_sequence,
+	.off = nt36532_off,
 	.is_dual_dsi = true,
 };
 
 static const struct of_device_id nt36532_of_match[] = {
 	{ .compatible = "csot,ppc100hb1-1", .data = &csot_panel_info },
+	{ .compatible = "xiaomi,pipa-nt36532", .data = &pipa_panel_info },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, nt36532_of_match);
-- 
2.98.0

