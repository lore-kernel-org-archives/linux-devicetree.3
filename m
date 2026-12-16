Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436245;
	b=0XVbT2Z5qvWfGbuCUjS6I+Q58q/KBslng25vwh2x34fL/GcLsARYjHk9aJiUnfNoPJq5
	 oJ9IXPg5Pb+Cn0BbXbG71hD758ymeG1q/0VbPgMCuGBHJcLgWWOv0ShBoyY+ocibazNOv
	 Al1Auz7tt1Hv9BC0wQ7yxNT8sc5TjE09YqQBH9GmdyRzxs9clpV0vqbnSyfL9DVxheWT9
	 2KcPSpdUU6g8magYeAnbhpoC0QjcQjTpu47HWMTVLfg/hGILRkKiQMzEWFIOB6Nk/XyhM
	 scCHZIOKBBh4oCRWXiE5rq8I3G9qtzKNKtaUWtEx69c7RLGMI6W+6G1qt0evs/yV0VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Za0cu70B/zzyt4Th3ioStBalFHmGRGXE9D0EMstGs2c=;
	b=TcmRqv268Is9xV5zU3duuaO2PhR2xKzgo185008/Wsk6soQ8YwVM3Qn4b2uD1XAWrzRi
	 +klq3Q6PUflK25UUI/5UFzX4or1K2RoeUE3hQWAp6c6s8DJkPVMb9QZrME74BsqoL7+Rb
	 VcRHa5vR87iRyur5fNE2F3mGS0mr9KLFJfhd6ojQFOIQncUTMXbAAn0bWpX1kKKL7cnwm
	 OccxWmdJ5chA4ZpkQmO+dKIt0+TqR+urvD8wTiZDyf4qKiw1OpZP8Nr0sKL8RvYSyloFr
	 7mdrCQjwvv0HT/wRerXb9lXKwhHK+PLcfhKfG9HKn9HQOtm73tGR7mCL4te8BofqXwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TRVJiONq;
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C0160A2635
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48C0160A2635
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TRVJiONq
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3b471f641e1so23969301fa.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436243; x=1798041043; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Za0cu70B/zzyt4Th3ioStBalFHmGRGXE9D0EMstGs2c=;
        b=TRVJiONqY9X4KlXhBg7fGB3n9cqdMhntUG0wLFC7+5LPxn/VH5G4KlQts5ItvAo241
         T05OWDjsduZZ4deQ7kBnAUvhtp9lnoDohgx15PXGlCYB1P7/RjpcophWhcC6GlYi0NLm
         1H8rKNxKbEX2nx8ZUuegYGyR4lMIm0uDhjcvBnHxnh7zlZE/ab6pdu1Jfi3cB3plOS4m
         WaKbOXNX3nCjxgIgnF+0EgkY8+Vae3HcIU0HNwlbn3m+lLXfpx2kwNFgYHvBZM17by1s
         nheoaQ0kerdksf6KJmzG9w8jcndAWG9EO8q6GM7C0+piVPMunGl/e2jGR7vbn4xCcTAy
         rROA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436243; x=1798041043;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Za0cu70B/zzyt4Th3ioStBalFHmGRGXE9D0EMstGs2c=;
        b=KMLJqba5p6c8+NRaTazTXsHHChGrkka3NUWKcFjt4aJ4OBDIGZOTiWlQ7T8+qQ3W69
         uYZ1767t5AnXXew76dvZwzlqD7rTrHdz4UQJXEu2SxkeiUow7eowRpB8ts6ZVinb4vgi
         9ARxdOhsGdKcCNHU+SLPcVFhtwp5+Kpnutwm5QQS4LUZjfhLajK9ZYDmzzLSG/NbBANm
         aJfrXKCLJ2zvCrWBl1BiFituGAt8Q9vhvk0p4nka3Up7HMQkEQlUxg/ZLPAzkW2cyCY7
         xGLS63tcWxPCts06K412JscaRqWBoM2AXbOgA0R5W2QfEDyIupif1eBgR6g84/AOhNTS
         d64g==
X-Forwarded-Encrypted: i=1; AL+hErH1Vhr5tnWaAS20PIMCjfwx/a5fwgU/p2JlMHpVzv4QNoFsYxbhXmLe8xFhjeFk4eVmMUlQV9KuySIf@vger.kernel.org
X-Gm-Message-State: AB4q+uHLmJbe7rFHox5WItyDPngKTlPjTDy14gEHRKD6SFgYBlBj+TY4
	BrZ9J28gDe9VmWQh8NY0E2PyI2vFwc++H00ct1E/qXLNyAJgrw+hgGdL
X-Gm-Gg: AZFdTZfLP73T6bMqA2NMzaHFwbte3sTI/IKxjhPEUW3VV616PyBCjrUXVkQdYxRU22M
	dREYWDDXJRl2mgzEMRXCAUTHmlZofDLoiyEAV0ZkgjEsBGq2DOgQ7mFsB5KL1m0ziv6yp1xA2rZ
	skVWPii+M6uqQTyGmMMz7v7fUhK2gaBGlpCXv/6ZBA5l19t4StliTQKm6M7UKkXHDHY+iFplYpa
	QEalalj8TTeFr9JUQjgHI3tepVVjkQcSH7vAkPLSBw5hPIgOFcHjudKsHUmsStF+kaQMx+IjItO
	Q6y+OUs0xG2tp4+NTUHp4yDOImF3QijjnIaN36IN2M7ZApYcQ0iAoFYxWH1YOwnGoxKJC6R03v9
	N8rCPmrOCD+vHodS/JH9YrZ/Ks/lGtpozYtPJ+N1ZdLKUcxzfHZztI0KlLd39JCdwIvUnnS0e62
	qXCz3cuBTGSJ1lDx/YV8SXUGGdoKgR50OvU2EY59CoAtpGtVVwvVIsqk0uGdouyVcNLaTGj6fcg
	E4UGBX8UdHucphfPEBsam/I5D795iql/wz1YJ7RtBiy/2tDDFF93OT7y0K7vhKJxNid6YM74G9j
	HpRUZ5zDFm61eWAD7193Q7oWvyD6V3E2mQ122OU3KKI0c9GZm66W4+jUg3D2cu3crgOck4hd8+i
	bC3EyBu/yJzgLRcgxYBIVoGUr0bFSNfI=
X-Received: by 2002:a05:6512:2455:b0:5c5:4dfc:806d with SMTP id 2adb3069b0e04-5c54dfc809amr710855e87.44.1797436240954;
        Wed, 16 Dec 2026 07:50:40 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c555607d5asm75285e87.73.2026.12.16.07.50.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:50:40 -0800 (PST)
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
Subject: [PATCH v11 11/13] drm/tegra: rgb: Parameterize configuration based on bus flags and bus width
Date: Wed, 16 Dec 2026 17:49:54 +0200
Message-ID: <20261216154956.405944-12-clamor95@gmail.com>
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

Read the RGB endpoint bus-width property during probe (defaulting to 24
bits) to configure base_color_size for 16-, 18-, or 24-bit output,
returning -EINVAL on unsupported widths.

In tegra_rgb_encoder_enable(), read input_bus_cfg.flags from the new
bridge state with defaults for pixel data sample edge (posedge) and
display enable polarity (active-high), and apply pixel data sample and DE
signal polarities to the DC pin output polarity registers.

Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/gpu/drm/tegra/rgb.c | 72 +++++++++++++++++++++++++++++++++++--
 1 file changed, 70 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/tegra/rgb.c b/drivers/gpu/drm/tegra/rgb.c
index aed9705dbf53c..cf5f948615834 100644
--- a/drivers/gpu/drm/tegra/rgb.c
+++ b/drivers/gpu/drm/tegra/rgb.c
@@ -5,7 +5,9 @@
  */
 
 #include <linux/clk.h>
+#include <linux/media-bus-format.h>
 #include <linux/of.h>
+#include <linux/of_graph.h>
 
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_bridge_connector.h>
@@ -16,6 +18,8 @@
 #include "drm.h"
 #include "dc.h"
 
+#define TEGRA_DEFAULT_BUS_WIDTH			24
+
 struct tegra_rgb {
 	struct tegra_output output;
 	struct tegra_dc *dc;
@@ -24,6 +28,8 @@ struct tegra_rgb {
 	struct clk *pll_d2_out0;
 	struct clk *clk_parent;
 	struct clk *clk;
+
+	u32 base_color_size;
 };
 
 static inline struct tegra_rgb *to_rgb(struct tegra_output *output)
@@ -106,9 +112,11 @@ static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
 	struct tegra_output *output = encoder_to_output(encoder);
 	struct tegra_rgb *rgb = to_rgb(output);
 	struct drm_connector_state *conn_state;
+	struct drm_bridge_state *bridge_state;
 	struct drm_crtc_state *crtc_state;
 	struct drm_connector *connector;
 	struct drm_display_mode *mode;
+	u32 bus_flags = 0;
 	u32 value;
 
 	/* Get mode flags */
@@ -117,12 +125,30 @@ static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
 	crtc_state = drm_atomic_get_new_crtc_state(state, conn_state->crtc);
 	mode = &crtc_state->adjusted_mode;
 
+	/*
+	 * Get bus flags from the bridge state. This is done here because the
+	 * encoder's atomic check is called before bridges, so the bridge cannot
+	 * set its bus_flags on encoder's atomic check callback.
+	 */
+	bridge_state = drm_atomic_get_new_bridge_state(state, output->bridge);
+	if (bridge_state)
+		bus_flags = bridge_state->input_bus_cfg.flags;
+
+	/* Default to DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE if nothing is set */
+	if (!(bus_flags & (DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE |
+			   DRM_BUS_FLAG_PIXDATA_SAMPLE_NEGEDGE)))
+		bus_flags |= DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE;
+
+	/* Default to DRM_BUS_FLAG_DE_HIGH if nothing is set */
+	if (!(bus_flags & (DRM_BUS_FLAG_DE_HIGH | DRM_BUS_FLAG_DE_LOW)))
+		bus_flags |= DRM_BUS_FLAG_DE_HIGH;
+
 	tegra_dc_write_regs(rgb->dc, rgb_enable, ARRAY_SIZE(rgb_enable));
 
 	value = DE_SELECT_ACTIVE | DE_CONTROL_NORMAL;
 	tegra_dc_writel(rgb->dc, value, DC_DISP_DATA_ENABLE_OPTIONS);
 
-	/* configure H- and V-sync signal polarities */
+	/* configure H- and V-sync and pixel data sample polarities */
 	value = tegra_dc_readl(rgb->dc, DC_COM_PIN_OUTPUT_POLARITY(1));
 
 	if (mode->flags & DRM_MODE_FLAG_NHSYNC)
@@ -135,13 +161,33 @@ static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
 	else
 		value &= ~LVS_OUTPUT_POLARITY_LOW;
 
+	if (bus_flags & DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE)
+		value |= PIN_VALUE_BIT(PIN_LSC0);
+	else
+		value &= ~PIN_VALUE_BIT(PIN_LSC0);
+
 	tegra_dc_writel(rgb->dc, value, DC_COM_PIN_OUTPUT_POLARITY(1));
 
+	/* configure DE signal polarities */
+	value = tegra_dc_readl(rgb->dc, DC_COM_PIN_OUTPUT_POLARITY(3));
+
+	if (bus_flags & DRM_BUS_FLAG_DE_LOW)
+		value |= PIN_VALUE_BIT(PIN_LSPI);
+	else
+		value &= ~PIN_VALUE_BIT(PIN_LSPI);
+
+	tegra_dc_writel(rgb->dc, value, DC_COM_PIN_OUTPUT_POLARITY(3));
+
 	/* XXX: parameterize? */
 	value = DISP_DATA_FORMAT_DF1P1C | DISP_ALIGNMENT_MSB |
 		DISP_ORDER_RED_BLUE;
 	tegra_dc_writel(rgb->dc, value, DC_DISP_DISP_INTERFACE_CONTROL);
 
+	value = tegra_dc_readl(rgb->dc, DC_DISP_DISP_COLOR_CONTROL);
+	value &= ~BASE_COLOR_SIZE_MASK;
+	value |= rgb->base_color_size;
+	tegra_dc_writel(rgb->dc, value, DC_DISP_DISP_COLOR_CONTROL);
+
 	tegra_dc_commit(rgb->dc);
 }
 
@@ -224,8 +270,9 @@ static void tegra_dc_of_node_put(void *data)
 
 int tegra_dc_rgb_probe(struct tegra_dc *dc)
 {
-	struct device_node *np;
+	struct device_node *np, *ep;
 	struct tegra_rgb *rgb;
+	u32 bus_width = TEGRA_DEFAULT_BUS_WIDTH;
 	int err;
 
 	np = of_get_child_by_name(dc->dev->of_node, "rgb");
@@ -251,6 +298,27 @@ int tegra_dc_rgb_probe(struct tegra_dc *dc)
 	if (err < 0)
 		return err;
 
+	ep = of_graph_get_endpoint_by_regs(np, -1, -1);
+	if (ep) {
+		of_property_read_u32(ep, "bus-width", &bus_width);
+		of_node_put(ep);
+	}
+
+	switch (bus_width) {
+	case 16:
+		rgb->base_color_size = BASE_COLOR_SIZE_565;
+		break;
+	case 18:
+		rgb->base_color_size = BASE_COLOR_SIZE_666;
+		break;
+	case 24:
+		rgb->base_color_size = BASE_COLOR_SIZE_888;
+		break;
+	default:
+		WARN(1, "%u bus width not supported\n", bus_width);
+		return -EINVAL;
+	}
+
 	rgb->clk = devm_clk_get(dc->dev, NULL);
 	if (IS_ERR(rgb->clk)) {
 		dev_err(dc->dev, "failed to get clock\n");
-- 
2.53.0

