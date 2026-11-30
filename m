Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038954;
	b=VdouKbZ6SRZmzWFI9nfsAhvbgPN+14qbmhnCKzL0SUvh7SLulVOWe3JTkYgVQdUoh5PA
	 2BPHzZKGY/scciH7YqjEGZZgfblM6iflSsBhHsLj9S4W/RaADer1Y2lkhAQzur/07geG+
	 e15LHG3zc0TLS4JNRAeNN2PFUK4b/lFK1biEA4Ofq9NCTViKNPh4Ou4RWa7Z35oMslAKp
	 YbdbkidD1RjKfUe+athG10a8/WNirqBoAC9PKPOYCM78O/SMz6vdQZaAjPKL/Cm2I18Kd
	 J5wdxTKLoJPQms2qnRd5tvEQFDznsI2ZHid+670YN7MKLK2xSfJaHRkzLNKE/Fgwt7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QFIStcsP7f/KiObi46QK0YUyJR9QjJrdXMKBTjSmqao=;
	b=QFDc3yOoLgs0n/I60utzkOLmT9f9t1MlsZyzalE/4ikjI9nRQUr/daBjI6s8pjfvUOcF
	 XdZl6UxhTpELBJnACGCZLEr2LTl77gm3f27mIgjzHKwdO2OxrV9FGMuwr24NbsVDtmmdJ
	 vT5Ao0bk0huuCkXhyEvXd9w3JOa9PJUPlKeIJhaGBWtQ+bSgG03RvNlqut6cOxiwnxnUE
	 Iu/abevYnnbJ4UmblNyttgszWicak2MBBvN9Isb0LTlSdvIEghq4us/JrzHWZDTcy3kF0
	 LnGFprVS4CI1rw94NiAjAsCcOWcWiqbgBVmys3fpexRbkVzHUL/+iBMtCN+nUoofZ0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WG4QByEQ;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B1C460A261A
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:42:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B1C460A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WG4QByEQ
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5126505cb3so1376358766b.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 03:42:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796038953; x=1796643753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QFIStcsP7f/KiObi46QK0YUyJR9QjJrdXMKBTjSmqao=;
        b=WG4QByEQn1Dy4bkP03INmEAQE49QNdpjLA67vV25Qgamav3alP5BZjooxPQP4zoxHx
         4G6IJCPUQmAZV7OWMJkztQJ+PYNcCH4arQ28OeYO4lmBlMGBXdO7V2eNs+1nZRUK9jmX
         WYllOxT1vNeuooGOlUzk95swi4R9angWvLsNvusrUnbSX/xyr7mFKj6OMU8DN5Xqi6vE
         PDeu8vAgYJDPqjGzscGRRl0XPOVwiltrLZh6cUTZ/Fmjgy+h2ml2OQzl8hYKWjmWLece
         6wk3N9QPeMH9PAljSlH8cYo9E0l+AjLhSXXagR44zo9/426goVU2mjSlPr+4fhjPAOEs
         dlZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038953; x=1796643753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QFIStcsP7f/KiObi46QK0YUyJR9QjJrdXMKBTjSmqao=;
        b=VM4d1aUXzPwjqWL5nVNHjEqdQPQSeOVE5iSu1qWcTvqCbcmRIBGMoBUNvGlPFJYADW
         HTO5LBj9xkQfB3fpz4UykHYRsriIHW2062fRwdhIxJFf5kWMueegavbpCyGaNJzrqdwy
         sLx1R3z5XHpG22U0q/hFXC58BWlIHhvdSA0Qn9Gu5X/9pKxUnsi2z+dLj5Z1iBX37MSz
         FA8mWT2gopU2vS0F2Fwn/1fGDGjAlDljjM5+HH8UyTT1bNb7sbs76tDb1Wlu/2Teftt8
         lVh5LR8aquXiH5M9c2Vbwmmob+gNkqw1QIZuLy6SAOU7vsxVSwm1UYqGR4rjntAb77aL
         4fuA==
X-Forwarded-Encrypted: i=1; AL+hErEzBUq3FOXMs9m5MoTSGOhHEtp8d2XV9jFEd9gHX34zDffKZurghc3D7iay733MzowbarV0AOxPMs7a@vger.kernel.org
X-Gm-Message-State: APuU4Z9rDhhncgsyxwLreU0K6BRUfjOYcYCkoMDo65xPaO7BGWMLQZv6
	xXPyXmyQ3X+UghwgD4P1IQmvnm8VA93lZNruKVz9NRHWHzxfn/3uDK5u
X-Gm-Gg: AZFdTZeO7lzICU3ZCjWhgCzmjCoXj891m037Mk1CZmehqDv2tw5pqowm61pz505zoif
	t0xCflfVwDMZmDa1BV3luf5co9v0N3VWLp9yFNZIWT6VOAoACKp6ufNF2e44d4EZ50qzySNJHnD
	JlcyneiIzXnBlJVs1UtFAQXKuyAQfPB65Ex/RB4X93G/7QYSrUTTEN7wM48yKp3dwp6rUZLr3cF
	i9wAO1BqubscXVEY/t6YFzf56m/kQ+WClbImIEm1zXFSkXQQfSwZBwtGAj2NrVFud8lCYT6QH6W
	MK+TJFZRRHgeLYsiAZ1NVf3yUxSjdJhYRQjAiCGHLX5k1rfrsOPyi34V5VlB9UZ9U9yxzsIWMMt
	dEIhdroTrW57w9WiqU75eOWMbKRcRK1Z3ooaACnbqdqtiveJAaJVnJBkNyoOqqzsI87de+6Fe26
	iwPTWcKpgazPWMHbJL0E8z9dOmdM0sWXeH8JT2jBgUhkxUYJVX+eEqkZJc4jq7vJ6nJgs09QooE
	OeiUMX3kPKWBJRqSDhBnf/8t7CroipOfDN74oouwKyuO6rU9lbiEzgTBaJ2xpvqISewaZOYqsml
	QttaqW1e9M7T3M1CXchL5cjJ/6ioc0EL750+LGvT4zTXBebFpY+D3jhZT4Ap1tU1U4H+aeLGZj/
	a5X9iWC10AQ==
X-Received: by 2002:a17:906:d7a5:b0:c51:249f:7250 with SMTP id a640c23a62f3a-c513ac66e13mr1962402566b.39.1796038952620;
        Mon, 30 Nov 2026 03:42:32 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc73d3sm1139733466b.64.2026.11.30.03.42.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:42:32 -0800 (PST)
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
Subject: [PATCH v9 11/13] drm/tegra: rgb: Parameterize configuration based on bus flags and DT property
Date: Mon, 30 Nov 2026 13:41:52 +0200
Message-ID: <20261130114155.72920-12-clamor95@gmail.com>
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

Parameterize configuration based on bus flags passed from the bridge or
panel. The supported flags now include pixel clock polarity and display
enable (DE) polarity. In addition, the panel wiring type is adjustable
via a Device Tree property.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/gpu/drm/tegra/rgb.c | 43 +++++++++++++++++++++++++++++++++----
 1 file changed, 39 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/tegra/rgb.c b/drivers/gpu/drm/tegra/rgb.c
index d48d498068ac8..c311f4e2c44bb 100644
--- a/drivers/gpu/drm/tegra/rgb.c
+++ b/drivers/gpu/drm/tegra/rgb.c
@@ -5,6 +5,7 @@
  */
 
 #include <linux/clk.h>
+#include <linux/media-bus-format.h>
 #include <linux/of.h>
 
 #include <drm/drm_atomic_helper.h>
@@ -24,6 +25,8 @@ struct tegra_rgb {
 	struct clk *pll_d2_out0;
 	struct clk *clk_parent;
 	struct clk *clk;
+
+	bool has_contiguous_rgb_pins;
 };
 
 static inline struct tegra_rgb *to_rgb(struct tegra_output *output)
@@ -106,6 +109,7 @@ static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
 	struct tegra_output *output = encoder_to_output(encoder);
 	struct tegra_rgb *rgb = to_rgb(output);
 	struct drm_connector_state *conn_state;
+	struct drm_bridge_state *bridge_state;
 	struct drm_crtc_state *crtc_state;
 	struct drm_connector *connector;
 	struct drm_display_mode *mode;
@@ -117,12 +121,20 @@ static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
 	crtc_state = drm_atomic_get_new_crtc_state(state, conn_state->crtc);
 	mode = &crtc_state->adjusted_mode;
 
+	/* Get but flags from the bridge state. */
+	bridge_state = drm_atomic_get_new_bridge_state(state, output->bridge);
+	if (bridge_state)
+		bus_flags = bridge_state->input_bus_cfg.flags;
+	else
+		bus_flags = DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE |
+			    DRM_BUS_FLAG_DE_HIGH;
+
 	tegra_dc_write_regs(rgb->dc, rgb_enable, ARRAY_SIZE(rgb_enable));
 
 	value = DE_SELECT_ACTIVE | DE_CONTROL_NORMAL;
 	tegra_dc_writel(rgb->dc, value, DC_DISP_DATA_ENABLE_OPTIONS);
 
-	/* configure H- and V-sync signal polarities */
+	/* configure H- and V-sync and pixel clock signal polarities */
 	value = tegra_dc_readl(rgb->dc, DC_COM_PIN_OUTPUT_POLARITY(1));
 
 	if (mode->flags & DRM_MODE_FLAG_NHSYNC)
@@ -135,11 +147,31 @@ static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
 	else
 		value &= ~LVS_OUTPUT_POLARITY_LOW;
 
+	if (bus_flags & DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE)
+		value |= PIN_POS(PIN_LSC0);
+	else
+		value &= ~PIN_POS(PIN_LSC0);
+
 	tegra_dc_writel(rgb->dc, value, DC_COM_PIN_OUTPUT_POLARITY(1));
 
-	/* XXX: parameterize? */
-	value = DISP_DATA_FORMAT_DF1P1C | DISP_ALIGNMENT_MSB |
-		DISP_ORDER_RED_BLUE;
+	/* configure DE signal polarities */
+	value = tegra_dc_readl(rgb->dc, DC_COM_PIN_OUTPUT_POLARITY(3));
+
+	if (bus_flags & DRM_BUS_FLAG_DE_LOW)
+		value |= PIN_POS(PIN_LSPI);
+	else
+		value &= ~PIN_POS(PIN_LSPI);
+
+	tegra_dc_writel(rgb->dc, value, DC_COM_PIN_OUTPUT_POLARITY(3));
+
+	/* configure DATA order and alignment */
+	value = DISP_DATA_FORMAT_DF1P1C | DISP_ORDER_RED_BLUE;
+
+	if (rgb->has_contiguous_rgb_pins)
+		value |= DISP_ALIGNMENT_LSB;
+	else
+		value &= ~DISP_ALIGNMENT_LSB;
+
 	tegra_dc_writel(rgb->dc, value, DC_DISP_DISP_INTERFACE_CONTROL);
 
 	tegra_dc_commit(rgb->dc);
@@ -287,6 +319,9 @@ int tegra_dc_rgb_probe(struct tegra_dc *dc)
 		}
 	}
 
+	if (of_property_read_bool(np, "nvidia,contiguous-rgb-pins"))
+		rgb->has_contiguous_rgb_pins = true;
+
 	dc->rgb = &rgb->output;
 
 	return 0;
-- 
2.53.0

