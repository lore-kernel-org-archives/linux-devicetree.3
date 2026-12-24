Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798102062;
	b=zpWcRZEoWJbVFq/cl/Lmr3pS51xJVLtow6azzFoImNZHrQpZR1ZpfC82UBshl2wwYInK
	 SJ7cB3PvgVbVZO9MhtCdUEBhAFVbgUE0fKEcjoahP4HdYVht8BXCQOV8Db7ZjzS/3xTHk
	 G2mJBQ1VCPeTqW7Nl0OvPWnC4h+mjBLrlTzZjdzxHTRORoG4ysm3U+5btG/TTV0Rck6kh
	 7/cZCq63K4RQnSmvMQFRprhoj9q63KUUM0TbBwRJfSZ3SRinfrpchrp5PSMpw2S8zLKBs
	 fhbik91UKg96LKMOddSO6C9YHHENANE7IL2nFkl3U+ufsjXkWoiKWqjboOjVcyGL+jQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102062;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ce46ybprI6apgHMJiqi3aHjB+tkGIeTC8OBwOK6jWhk=;
	b=i0kp3kQ3nDLq8tr8fqYtns3naAMyduGLYnjCjvwylk/oAR9y5+7lmNqgredsw16qjGzb
	 FTlKHpqfveFMUmZpP0lGM7khg0dVRqLmZiaN/NbElHkVLc580CO8rQWZXXTvtsm0JrLDE
	 ezNL07N5GPHS3DblRtb3PIgF0rMuq4DGsglEl9c2y36cwitnAJEFDn2nbDsoHDkjjxadg
	 ADfBO0zWFRb4BvR5J+uRtofNvabAYrycL1g/kXXLhKuyPZJpSPQKIxJ/fNvLRY7BMZBc5
	 gV3lrUd/9gxNw6X8I9VbADkp5EJyqoacRAACcZyPOwJAAjweKBPN1sN9YpsSP7G2LAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lZZqdsv7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F991606A31F
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 08:47:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lZZqdsv7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798102062;
	b=VLJc+IU4DEVw5UV2TiHhjJfmn4YTm1MukqeRGHzgPigPrW8PWiUZ+vPu4YDca6r3s24t
	 HwNX4jhVZgYwj/8JGkjE8SDFzt8RVK3yjsDwlfINRfU8ruaEP1I8eeLXky4OAciirxcp4
	 ovlNSVtZ+i3uKTzsahbszNO4Yx7vdDUgxdwMcbgdjyl8Gq+pfBa+vgCRP6S2ixZkbyhWj
	 x9CRvjYMXqbbZ4ROfs/skm7brOa61t2CWi6Z9F3/LfvBhajbBk16SL735lQYkHTe5PCsI
	 r6S7JdeJ/OU/7RjLHOxBjsgqhbr1jLVrpj8kS2idjW2oFIC/3LaFYCNM69c2TBwDb4Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798102062;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ce46ybprI6apgHMJiqi3aHjB+tkGIeTC8OBwOK6jWhk=;
	b=h93Va4IoWMpgNlb2KYKRRWe6Bnmxl0MIcRTWZwnB7IchWTvDMUCsa6SYN7Nbdl6AyrA0
	 G15NtbA2VRbrMDAWwilsyTeelnaK8x3uUUMivdnLZCwp0N0BIMJchZtj1Hfe0Qmfd0J+1
	 xvVi57C5A4HfiW+iYIzAwFg0K+4F45Wma/+yw0is3J3Ym560SZVDV0vRq3d0lHjcfA5s9
	 uvt3elmrK79gFnkCny+9TO+dCJRs7WRMM+QfMw8Cx1gs5GhN+KrV9jhDaDs1px1jQXX1r
	 l5ZiiK4Khdk/gHZEmHH73oZnDlX3su2KrE6nEMm9ob/mbZiPpFiv8dlP1fS8JfWJpEA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 77F7A1F000DA;
	Thu, 24 Dec 2026 08:47:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798102062;
	bh=Ce46ybprI6apgHMJiqi3aHjB+tkGIeTC8OBwOK6jWhk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lZZqdsv7CPWiY21AfiYGlpckY84aOW/Ln6tIBFWLJKJwF5SNskBeWUdHruWqbFgbQ
	 SKgfTZNYvp6JI6lChoxXmrBI4S5V8w7RsELn9skaNm6gWa1JqIRpD4aJo9kxuMBzeK
	 8A1hOc1jBzWgz8BHc1wqE47AmDWuz5rVkpA0/ag+wetkVmEAeUabqgQ3AZZAFqIHCN
	 FotFAATtL+4NxX9O2RccXIXif4ExIBdGRAA55U5lNdRNUJ162NzB/swuS8+1gxxIMM
	 150SoBtLMfn6qkG+Y3alEN4ZEtuG/lPFST5eC6GUVkKF5yZkGJ01kLWJi3aI3lWmZW
	 3kSX2j/4lBo/w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F25C857445;
	Thu, 24 Dec 2026 08:47:40 +0000 (UTC)
From: Aaron Kling via B4 Relay <devnull+webgeek1234.gmail.com@kernel.org>
Date: Thu, 24 Dec 2026 02:47:20 -0600
Subject: [PATCH 3/5] drm/panel: himax-hx83112a: Modularize panel config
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
Message-Id: <20261224-duolite-top-panel-v1-3-a06d7cbf8022@gmail.com>
References: <20261224-duolite-top-panel-v1-0-a06d7cbf8022@gmail.com>
In-Reply-To: <20261224-duolite-top-panel-v1-0-a06d7cbf8022@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 Aaron Kling <webgeek1234@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798102059; l=3094;
 i=webgeek1234@gmail.com; s=20250217; h=from:subject:message-id;
 bh=WUL63EdOk0+LA4bAIar2l36DW3MZJIeapbFYN2vkFqg=;
 b=84Ot5/uzMplsxpiWHTcgDqorsQeuzVDGCqA7BS0Xjh/IVR4w7VhlpveG22Zd7EAdKwA18uea4
 cqqvqeDXbZwCUMffnCOpeyvRFi2akC3b0n7JH9smmh5E9sUu7IzRFYC
X-Developer-Key: i=webgeek1234@gmail.com; a=ed25519;
 pk=TQwd6q26txw7bkK7B8qtI/kcAohZc7bHHGSD7domdrU=
X-Endpoint-Received: by B4 Relay for webgeek1234@gmail.com/20250217 with
 auth_id=342
X-Original-From: Aaron Kling <webgeek1234@gmail.com>
Reply-To: webgeek1234@gmail.com
Content-Transfer-Encoding: 7bit

From: Aaron Kling <webgeek1234@gmail.com>

The hx83112a is a DDIC, a common chip that is used by multiple panels.
Prepare the driver for more panels.

Signed-off-by: Aaron Kling <webgeek1234@gmail.com>
---
 drivers/gpu/drm/panel/panel-himax-hx83112a.c | 32 ++++++++++++++++++++++------
 1 file changed, 26 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-himax-hx83112a.c b/drivers/gpu/drm/panel/panel-himax-hx83112a.c
index bcc318b5e79f3..619a71da17e6d 100644
--- a/drivers/gpu/drm/panel/panel-himax-hx83112a.c
+++ b/drivers/gpu/drm/panel/panel-himax-hx83112a.c
@@ -41,6 +41,14 @@ struct hx83112a_panel {
 	struct regulator_bulk_data supplies[3];
 	struct gpio_desc *reset_gpio;
 	enum drm_panel_orientation orientation;
+	struct hx83112a_desc *desc;
+};
+
+struct hx83112a_desc {
+	unsigned long mode_flags;
+
+	const struct drm_display_mode *mode;
+	int (*init_sequence)(struct mipi_dsi_device *dsi);
 };
 
 static inline struct hx83112a_panel *to_hx83112a_panel(struct drm_panel *panel)
@@ -218,7 +226,7 @@ static int hx83112a_prepare(struct drm_panel *panel)
 
 	hx83112a_reset(ctx);
 
-	ret = hx83112a_on(ctx->dsi);
+	ret = ctx->desc->init_sequence(ctx->dsi);
 	if (ret < 0) {
 		gpiod_set_value_cansleep(ctx->reset_gpio, 1);
 		regulator_bulk_disable(ARRAY_SIZE(ctx->supplies), ctx->supplies);
@@ -252,10 +260,20 @@ static const struct drm_display_mode hx83112a_mode = {
 	.type = DRM_MODE_TYPE_DRIVER,
 };
 
+static struct hx83112a_desc hx83112a_panel_desc = {
+	.mode = &hx83112a_mode,
+	.mode_flags = MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_BURST |
+		      MIPI_DSI_MODE_VIDEO_HSE |
+		      MIPI_DSI_CLOCK_NON_CONTINUOUS,
+	.init_sequence = hx83112a_on,
+};
+
 static int hx83112a_get_modes(struct drm_panel *panel,
 				  struct drm_connector *connector)
 {
-	return drm_connector_helper_get_modes_fixed(connector, &hx83112a_mode);
+	struct hx83112a_panel *ctx = to_hx83112a_panel(panel);
+
+	return drm_connector_helper_get_modes_fixed(connector, ctx->desc->mode);
 }
 
 static enum drm_panel_orientation hx83112a_get_orientation(struct drm_panel *panel)
@@ -298,14 +316,16 @@ static int hx83112a_probe(struct mipi_dsi_device *dsi)
 		return dev_err_probe(dev, PTR_ERR(ctx->reset_gpio),
 				     "Failed to get reset-gpios\n");
 
+	ctx->desc = (struct hx83112a_desc *)of_device_get_match_data(dev);
+	if (!ctx->desc)
+		return -ENODEV;
+
 	ctx->dsi = dsi;
 	mipi_dsi_set_drvdata(dsi, ctx);
 
 	dsi->lanes = 4;
 	dsi->format = MIPI_DSI_FMT_RGB888;
-	dsi->mode_flags = MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_BURST |
-			  MIPI_DSI_MODE_VIDEO_HSE |
-			  MIPI_DSI_CLOCK_NON_CONTINUOUS;
+	dsi->mode_flags = ctx->desc->mode_flags;
 
 	ctx->panel.prepare_prev_first = true;
 
@@ -331,7 +351,7 @@ static int hx83112a_probe(struct mipi_dsi_device *dsi)
 }
 
 static const struct of_device_id hx83112a_of_match[] = {
-	{ .compatible = "djn,9a-3r063-1102b" },
+	{ .compatible = "djn,9a-3r063-1102b", .data = &hx83112a_panel_desc },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, hx83112a_of_match);

-- 
2.56.1


