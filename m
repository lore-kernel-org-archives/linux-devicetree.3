Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611164;
	b=zbZWSlqHXxMF44HZjrBPdWD4F2NXDLdBbqOqJ8geyIDhtqBTrvsaYDqYowJQJx1Ri63o
	 XpEI2UIoIpFdzaUMka3mncPvUNLlhj1Oxp+EHO73EHutvzGvPwspj9A3AuCiarf/siUpE
	 25J+9jgh+TuK9yycNVyvS8AeghdEgDWMBG2sOocg5YR9pRnpiJ2rb1EKQH7ZNTyyOvclD
	 CONFdQ7HbS9mE+ukA5OL1rYF59/jS/ha1QhB20W3moaRHgrm5Kfnxu01AzclNc2AtdamZ
	 aLaFmFo5ux2c3r+sduwPPPrPXMcJhSv71CzGFCN/6Wuf/k5nFQzsczRzoohz5bhOq+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HU0dbY3y/QpUUK+fGkzK/LMiPmOnktjvDG584yTwBog=;
	b=Gxn2esLrk8w4ko+5ZMMYkFHQbTzvKKbACZ/fUdakIBSGOlzCDIGUzNOLd4zm1/cbQVM8
	 0yAxBmZol0j7TxU5BlW8Aybb/4vQku7bvVenvvMZBhVc+xRA6498O3Lg/FN9/OlWvakKv
	 q4/fVkFKLEvnPHCCha/jYafEy8wGVNkRtD4GWOszAF2TpjdRMpNhip9xGVfpZUdRtArPA
	 33L7Ws5Annt9lkbxtfdyP6MMNn541gam3bRUzisFtkmRWom6En/DVuPM2KxOVZ3r2dKiw
	 FbxLS8P4WSavv9bq4pPvSGlGqs6Cv5FOnw2zXZs0iEKlctPMNxAtY755SBHkjPCeumQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZRh5lPFB;
	arc=none smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C097C606A689
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 16:26:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C097C606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZRh5lPFB
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3afdc36f3abso20110621fa.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611162; x=1798215962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HU0dbY3y/QpUUK+fGkzK/LMiPmOnktjvDG584yTwBog=;
        b=ZRh5lPFBux108wgHkijNGoJCUTY9TDhCK9qYvW8z3mEsXf32Avc5VehPUkn3oIiy9B
         W5zMb+d+0Q/TQd57+6Fszk4LlpHaoJZWdc+YrcDEdxENqhplpmgv4VclxL/HooQnBlzl
         4lqwGHrhKCV8Z3w5wSJMXdjnnfL2G1K5rq3zn6PuK/m9WjXAyu5/NIEAjJlSvNiv0MAT
         fAzDNJS1ZhjzSINQEmYCO4w2GWNOWew74hqhftTjE+7Cl8+zfeXsG8nW1bVyOQ9AVQZm
         Uo3iFZ/LRNcczp83UqFMkY6TLzZZ0sBdczCKTPdvXCTFQJaGReVMAOzVXyMRcmZTvFz1
         oWFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611162; x=1798215962;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HU0dbY3y/QpUUK+fGkzK/LMiPmOnktjvDG584yTwBog=;
        b=qZWS/jRJmv+olULxe1v7MneRblv7cV4WVKPGTtl1j0azZXIoIXgYRmCDxfo9ah9gPm
         AzPun4ukNwQ6VdZlUf/9ouBY6+xVaRTIOhgkSYbe7FxEqw+ulwJG5LNPsWvdLYQK+3PD
         pP0LQRkN+GJLAhEnQB8j4boYkaq1YnXr/0bELjqPeFCou5WvUUVrx0XgQKO5HBMuoz4a
         3Sk9BjCfzlwgTQbwEtpSkl0+EMMdYYJIyt9aUTvbwTspL9Qh9G8dQWuWdHwNwDm7wPTg
         QyvS1mVt/fGk2GDIAQs2aFnqP660eGf9Wt4Uxq+SLOinYelz+fABg4EfLuo8op5MEi1V
         XoKA==
X-Forwarded-Encrypted: i=1; AL+hErGOowNeULV6L2li6ZfoyECebSl+/M/7Ui0uKFR5coy5pJ4HqBvQ5ojRAifnH7kBKEeb3JK3M3DVHUzh@vger.kernel.org
X-Gm-Message-State: AB4q+uGEPcYZd+wY0EjEKrEyoyTzUeY/ksg9mub9dLS5CJEO7YD21Ysg
	vffDvJKdvqgY4g0Ej2Lp3TKNoY22TOWjNFFxBMiWyamCfG7Yf197u4bt
X-Gm-Gg: AZFdTZeYwmwBpvFvXNT0ezsQfgh6hFc79Pbh0IxhyHTitlvcNj7GePJSRlHcnLwoiE3
	FE5HTyOEWOgqoXg7CFQBXT+rLHM1DYjz9TC5Dv5gSNPLCilIWddjIS1dxp2Q8fv+I4qvNzx3eXG
	X/COSvIPVS01+BGxbBUkhaHP3hkKwkKRoPjNww+ivOI45TIh02H8XLv4alUNsBlwDa9fduxK4p7
	V4MHT27VZA0dcmdy0WICEt0giL7sDzRDFvQx3W/oa1Smhx7thFgeDjjE2/wgTFCwZXmYyztNsun
	u4iVW43Ot1WbyRyfh8ZJoEw0Alda1zwHRmk2MTJMsw5GR/gf36pbJ53q5wiX5Ut/nICjOR1jYOC
	K/Gm8LpTFb9nEamyaTemhLTwkVQOnjKrlXrmDHZZ7ch/rKKwuXwBtnQZiDF5o3Cq2HCrbr56E9Q
	yS+/ytG76uQJjnfg5UTyNbYr/f06J+gYdsnrez0dkXruGTUgAMnfddHw09rZdx/5NqGBdmrDITa
	PqMyYKCN4V7KImuzQb2dXvPIogl7GaQr7uBl2jCUPZx+5UeQoV+RT0n6fj9xwkFdsvGJmj28qRi
	Lz+S24Krv0NzRdEJMZTczHdrcWkC0xTz7Eog1Qiis0uaL93p4fLBqZxx0NbJj4Gv/+VKmDpaOv9
	75COaU3LwNpMmia2J9ZE+fiJeCpKCVzo=
X-Received: by 2002:a05:651c:a14e:b0:3b0:1749:a499 with SMTP id 38308e7fff4ca-3bba5215077mr13636281fa.11.1797611161778;
        Fri, 18 Dec 2026 08:26:01 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bb82c1183bsm12371331fa.24.2026.12.18.08.25.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:25:59 -0800 (PST)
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
Subject: [PATCH v12 10/13] drm/tegra: Convert to use atomic versions of drm_encoder_helper_funcs
Date: Fri, 18 Dec 2026 18:25:04 +0200
Message-ID: <20261218162507.144870-11-clamor95@gmail.com>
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

Switch to using the atomic versions of the enable() and disable()
operations.

This is required for RGB to acquire the next bridge state via atomic state
access, which is not possible with the non-atomic functions. DSI, HDMI,
and SOR are also converted for consistency.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/gpu/drm/tegra/dsi.c  | 52 +++++++++++++++++-------------
 drivers/gpu/drm/tegra/hdmi.c | 31 ++++++++++++++----
 drivers/gpu/drm/tegra/rgb.c  | 21 +++++++++---
 drivers/gpu/drm/tegra/sor.c  | 62 ++++++++++++++++++++++++++----------
 4 files changed, 115 insertions(+), 51 deletions(-)

diff --git a/drivers/gpu/drm/tegra/dsi.c b/drivers/gpu/drm/tegra/dsi.c
index 6d6adc485e51e..94406151ea2cd 100644
--- a/drivers/gpu/drm/tegra/dsi.c
+++ b/drivers/gpu/drm/tegra/dsi.c
@@ -108,11 +108,6 @@ static inline struct tegra_dsi *to_dsi(struct tegra_output *output)
 	return container_of(output, struct tegra_dsi, output);
 }
 
-static struct tegra_dsi_state *tegra_dsi_get_state(struct tegra_dsi *dsi)
-{
-	return to_dsi_state(dsi->output.connector.state);
-}
-
 static inline u32 tegra_dsi_readl(struct tegra_dsi *dsi, unsigned int offset)
 {
 	u32 value = readl(dsi->regs + (offset << 2));
@@ -486,19 +481,13 @@ static unsigned int tegra_dsi_get_lanes(struct tegra_dsi *dsi)
 }
 
 static void tegra_dsi_configure(struct tegra_dsi *dsi, unsigned int pipe,
-				const struct drm_display_mode *mode)
+				const struct drm_display_mode *mode,
+				struct tegra_dsi_state *state)
 {
 	unsigned int hact, hsw, hbp, hfp, i, mul, div;
-	struct tegra_dsi_state *state;
 	const u32 *pkt_seq;
 	u32 value;
 
-	/* XXX: pass in state into this function? */
-	if (dsi->master)
-		state = tegra_dsi_get_state(dsi->master);
-	else
-		state = tegra_dsi_get_state(dsi);
-
 	mul = state->mul;
 	div = state->div;
 
@@ -620,7 +609,7 @@ static void tegra_dsi_configure(struct tegra_dsi *dsi, unsigned int pipe,
 	tegra_dsi_writel(dsi, value, DSI_SOL_DELAY);
 
 	if (dsi->slave) {
-		tegra_dsi_configure(dsi->slave, pipe, mode);
+		tegra_dsi_configure(dsi->slave, pipe, mode, state);
 
 		/*
 		 * TODO: Support modes other than symmetrical left-right
@@ -855,14 +844,21 @@ static void tegra_dsi_unprepare(struct tegra_dsi *dsi)
 		dev_err(dsi->dev, "failed to suspend: %d\n", err);
 }
 
-static void tegra_dsi_encoder_disable(struct drm_encoder *encoder)
+static void tegra_dsi_encoder_disable(struct drm_encoder *encoder,
+				      struct drm_atomic_commit *comm_state)
 {
 	struct tegra_output *output = encoder_to_output(encoder);
-	struct tegra_dc *dc = to_tegra_dc(encoder->crtc);
 	struct tegra_dsi *dsi = to_dsi(output);
+	struct drm_connector_state *conn_state;
+	struct drm_connector *connector;
+	struct tegra_dc *dc;
 	u32 value;
 	int err;
 
+	connector = drm_atomic_get_old_connector_for_encoder(comm_state, encoder);
+	conn_state = drm_atomic_get_old_connector_state(comm_state, connector);
+	dc = to_tegra_dc(conn_state->crtc);
+
 	if (output->panel)
 		drm_panel_disable(output->panel);
 
@@ -919,16 +915,26 @@ static int tegra_dsi_prepare(struct tegra_dsi *dsi)
 	return 0;
 }
 
-static void tegra_dsi_encoder_enable(struct drm_encoder *encoder)
+static void tegra_dsi_encoder_enable(struct drm_encoder *encoder,
+				     struct drm_atomic_commit *comm_state)
 {
-	struct drm_display_mode *mode = &encoder->crtc->state->adjusted_mode;
 	struct tegra_output *output = encoder_to_output(encoder);
-	struct tegra_dc *dc = to_tegra_dc(encoder->crtc);
 	struct tegra_dsi *dsi = to_dsi(output);
+	struct drm_connector_state *conn_state;
+	struct drm_crtc_state *crtc_state;
+	struct drm_connector *connector;
 	struct tegra_dsi_state *state;
+	struct drm_display_mode *mode;
+	struct tegra_dc *dc;
 	u32 value;
 	int err;
 
+	connector = drm_atomic_get_new_connector_for_encoder(comm_state, encoder);
+	conn_state = drm_atomic_get_new_connector_state(comm_state, connector);
+	crtc_state = drm_atomic_get_new_crtc_state(comm_state, conn_state->crtc);
+	dc = to_tegra_dc(conn_state->crtc);
+	mode = &crtc_state->adjusted_mode;
+
 	err = tegra_dsi_prepare(dsi);
 	if (err < 0) {
 		dev_err(dsi->dev, "failed to prepare: %d\n", err);
@@ -944,7 +950,7 @@ static void tegra_dsi_encoder_enable(struct drm_encoder *encoder)
 	if (value & DSI_POWER_CONTROL_ENABLE)
 		tegra_dsi_disable(dsi);
 
-	state = tegra_dsi_get_state(dsi);
+	state = to_dsi_state(conn_state);
 
 	tegra_dsi_set_timeout(dsi, state->bclk, state->vrefresh);
 
@@ -957,7 +963,7 @@ static void tegra_dsi_encoder_enable(struct drm_encoder *encoder)
 	if (output->panel)
 		drm_panel_prepare(output->panel);
 
-	tegra_dsi_configure(dsi, dc->pipe, mode);
+	tegra_dsi_configure(dsi, dc->pipe, mode, state);
 
 	/* enable display controller */
 	value = tegra_dc_readl(dc, DC_DISP_DISP_WIN_OPTIONS);
@@ -1059,8 +1065,8 @@ static const struct drm_encoder_funcs tegra_dsi_encoder_funcs = {
 };
 
 static const struct drm_encoder_helper_funcs tegra_dsi_encoder_helper_funcs = {
-	.disable = tegra_dsi_encoder_disable,
-	.enable = tegra_dsi_encoder_enable,
+	.atomic_disable = tegra_dsi_encoder_disable,
+	.atomic_enable = tegra_dsi_encoder_enable,
 	.atomic_check = tegra_dsi_encoder_atomic_check,
 };
 
diff --git a/drivers/gpu/drm/tegra/hdmi.c b/drivers/gpu/drm/tegra/hdmi.c
index 28262526584e3..6ddf096d5930a 100644
--- a/drivers/gpu/drm/tegra/hdmi.c
+++ b/drivers/gpu/drm/tegra/hdmi.c
@@ -1166,14 +1166,21 @@ tegra_hdmi_connector_helper_funcs = {
 	.mode_valid = tegra_hdmi_connector_mode_valid,
 };
 
-static void tegra_hdmi_encoder_disable(struct drm_encoder *encoder)
+static void tegra_hdmi_encoder_disable(struct drm_encoder *encoder,
+				       struct drm_atomic_commit *comm_state)
 {
 	struct tegra_output *output = encoder_to_output(encoder);
-	struct tegra_dc *dc = to_tegra_dc(encoder->crtc);
 	struct tegra_hdmi *hdmi = to_hdmi(output);
+	struct drm_connector_state *conn_state;
+	struct drm_connector *connector;
+	struct tegra_dc *dc;
 	u32 value;
 	int err;
 
+	connector = drm_atomic_get_old_connector_for_encoder(comm_state, encoder);
+	conn_state = drm_atomic_get_old_connector_state(comm_state, connector);
+	dc = to_tegra_dc(conn_state->crtc);
+
 	tegra_hdmi_audio_lock(hdmi);
 
 	/*
@@ -1209,18 +1216,28 @@ static void tegra_hdmi_encoder_disable(struct drm_encoder *encoder)
 		dev_err(hdmi->dev, "failed to suspend: %d\n", err);
 }
 
-static void tegra_hdmi_encoder_enable(struct drm_encoder *encoder)
+static void tegra_hdmi_encoder_enable(struct drm_encoder *encoder,
+				      struct drm_atomic_commit *comm_state)
 {
-	struct drm_display_mode *mode = &encoder->crtc->state->adjusted_mode;
 	unsigned int h_sync_width, h_front_porch, h_back_porch, i, rekey;
 	struct tegra_output *output = encoder_to_output(encoder);
-	struct tegra_dc *dc = to_tegra_dc(encoder->crtc);
 	struct tegra_hdmi *hdmi = to_hdmi(output);
+	struct drm_connector_state *conn_state;
+	struct drm_crtc_state *crtc_state;
 	unsigned int pulse_start, div82;
+	struct drm_connector *connector;
+	struct drm_display_mode *mode;
+	struct tegra_dc *dc;
 	int retries = 1000;
 	u32 value;
 	int err;
 
+	connector = drm_atomic_get_new_connector_for_encoder(comm_state, encoder);
+	conn_state = drm_atomic_get_new_connector_state(comm_state, connector);
+	crtc_state = drm_atomic_get_new_crtc_state(comm_state, conn_state->crtc);
+	dc = to_tegra_dc(conn_state->crtc);
+	mode = &crtc_state->adjusted_mode;
+
 	err = host1x_client_resume(&hdmi->client);
 	if (err < 0) {
 		dev_err(hdmi->dev, "failed to resume: %d\n", err);
@@ -1460,8 +1477,8 @@ tegra_hdmi_encoder_atomic_check(struct drm_encoder *encoder,
 }
 
 static const struct drm_encoder_helper_funcs tegra_hdmi_encoder_helper_funcs = {
-	.disable = tegra_hdmi_encoder_disable,
-	.enable = tegra_hdmi_encoder_enable,
+	.atomic_disable = tegra_hdmi_encoder_disable,
+	.atomic_enable = tegra_hdmi_encoder_enable,
 	.atomic_check = tegra_hdmi_encoder_atomic_check,
 };
 
diff --git a/drivers/gpu/drm/tegra/rgb.c b/drivers/gpu/drm/tegra/rgb.c
index 227a178f761bd..aed9705dbf53c 100644
--- a/drivers/gpu/drm/tegra/rgb.c
+++ b/drivers/gpu/drm/tegra/rgb.c
@@ -90,7 +90,8 @@ static void tegra_dc_write_regs(struct tegra_dc *dc,
 		tegra_dc_writel(dc, table[i].value, table[i].offset);
 }
 
-static void tegra_rgb_encoder_disable(struct drm_encoder *encoder)
+static void tegra_rgb_encoder_disable(struct drm_encoder *encoder,
+				      struct drm_atomic_commit *state)
 {
 	struct tegra_output *output = encoder_to_output(encoder);
 	struct tegra_rgb *rgb = to_rgb(output);
@@ -99,13 +100,23 @@ static void tegra_rgb_encoder_disable(struct drm_encoder *encoder)
 	tegra_dc_commit(rgb->dc);
 }
 
-static void tegra_rgb_encoder_enable(struct drm_encoder *encoder)
+static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
+				     struct drm_atomic_commit *state)
 {
-	struct drm_display_mode *mode = &encoder->crtc->state->adjusted_mode;
 	struct tegra_output *output = encoder_to_output(encoder);
 	struct tegra_rgb *rgb = to_rgb(output);
+	struct drm_connector_state *conn_state;
+	struct drm_crtc_state *crtc_state;
+	struct drm_connector *connector;
+	struct drm_display_mode *mode;
 	u32 value;
 
+	/* Get mode flags */
+	connector = drm_atomic_get_new_connector_for_encoder(state, encoder);
+	conn_state = drm_atomic_get_new_connector_state(state, connector);
+	crtc_state = drm_atomic_get_new_crtc_state(state, conn_state->crtc);
+	mode = &crtc_state->adjusted_mode;
+
 	tegra_dc_write_regs(rgb->dc, rgb_enable, ARRAY_SIZE(rgb_enable));
 
 	value = DE_SELECT_ACTIVE | DE_CONTROL_NORMAL;
@@ -201,8 +212,8 @@ static const struct drm_encoder_funcs tegra_rgb_encoder_funcs = {
 };
 
 static const struct drm_encoder_helper_funcs tegra_rgb_encoder_helper_funcs = {
-	.disable = tegra_rgb_encoder_disable,
-	.enable = tegra_rgb_encoder_enable,
+	.atomic_disable = tegra_rgb_encoder_disable,
+	.atomic_enable = tegra_rgb_encoder_enable,
 	.atomic_check = tegra_rgb_encoder_atomic_check,
 };
 
diff --git a/drivers/gpu/drm/tegra/sor.c b/drivers/gpu/drm/tegra/sor.c
index ebac9068b670f..8a4d5e30ea286 100644
--- a/drivers/gpu/drm/tegra/sor.c
+++ b/drivers/gpu/drm/tegra/sor.c
@@ -2203,14 +2203,21 @@ static void tegra_sor_hdmi_scdc_start(struct tegra_sor *sor)
 	}
 }
 
-static void tegra_sor_hdmi_disable(struct drm_encoder *encoder)
+static void tegra_sor_hdmi_disable(struct drm_encoder *encoder,
+				   struct drm_atomic_commit *comm_state)
 {
 	struct tegra_output *output = encoder_to_output(encoder);
-	struct tegra_dc *dc = to_tegra_dc(encoder->crtc);
 	struct tegra_sor *sor = to_sor(output);
+	struct drm_connector_state *conn_state;
+	struct drm_connector *connector;
+	struct tegra_dc *dc;
 	u32 value;
 	int err;
 
+	connector = drm_atomic_get_old_connector_for_encoder(comm_state, encoder);
+	conn_state = drm_atomic_get_old_connector_state(comm_state, connector);
+	dc = to_tegra_dc(conn_state->crtc);
+
 	tegra_sor_audio_unprepare(sor);
 	tegra_sor_hdmi_scdc_stop(sor);
 
@@ -2244,22 +2251,30 @@ static void tegra_sor_hdmi_disable(struct drm_encoder *encoder)
 	host1x_client_suspend(&sor->client);
 }
 
-static void tegra_sor_hdmi_enable(struct drm_encoder *encoder)
+static void tegra_sor_hdmi_enable(struct drm_encoder *encoder,
+				  struct drm_atomic_commit *comm_state)
 {
 	struct tegra_output *output = encoder_to_output(encoder);
 	unsigned int h_ref_to_sync = 1, pulse_start, max_ac;
-	struct tegra_dc *dc = to_tegra_dc(encoder->crtc);
 	struct tegra_sor_hdmi_settings *settings;
+	struct drm_connector_state *conn_state;
 	struct tegra_sor *sor = to_sor(output);
+	struct drm_crtc_state *crtc_state;
+	struct drm_connector *connector;
 	struct tegra_sor_state *state;
 	struct drm_display_mode *mode;
+	struct tegra_dc *dc;
 	unsigned long rate, pclk;
 	unsigned int div, i;
 	u32 value;
 	int err;
 
-	state = to_sor_state(output->connector.state);
-	mode = &encoder->crtc->state->adjusted_mode;
+	connector = drm_atomic_get_new_connector_for_encoder(comm_state, encoder);
+	conn_state = drm_atomic_get_new_connector_state(comm_state, connector);
+	crtc_state = drm_atomic_get_new_crtc_state(comm_state, conn_state->crtc);
+	dc = to_tegra_dc(conn_state->crtc);
+	state = to_sor_state(conn_state);
+	mode = &crtc_state->adjusted_mode;
 	pclk = mode->clock * 1000;
 
 	err = host1x_client_resume(&sor->client);
@@ -2657,19 +2672,26 @@ static void tegra_sor_hdmi_enable(struct drm_encoder *encoder)
 }
 
 static const struct drm_encoder_helper_funcs tegra_sor_hdmi_helpers = {
-	.disable = tegra_sor_hdmi_disable,
-	.enable = tegra_sor_hdmi_enable,
+	.atomic_disable = tegra_sor_hdmi_disable,
+	.atomic_enable = tegra_sor_hdmi_enable,
 	.atomic_check = tegra_sor_encoder_atomic_check,
 };
 
-static void tegra_sor_dp_disable(struct drm_encoder *encoder)
+static void tegra_sor_dp_disable(struct drm_encoder *encoder,
+				 struct drm_atomic_commit *comm_state)
 {
 	struct tegra_output *output = encoder_to_output(encoder);
-	struct tegra_dc *dc = to_tegra_dc(encoder->crtc);
 	struct tegra_sor *sor = to_sor(output);
+	struct drm_connector_state *conn_state;
+	struct drm_connector *connector;
+	struct tegra_dc *dc;
 	u32 value;
 	int err;
 
+	connector = drm_atomic_get_old_connector_for_encoder(comm_state, encoder);
+	conn_state = drm_atomic_get_old_connector_state(comm_state, connector);
+	dc = to_tegra_dc(conn_state->crtc);
+
 	if (output->panel)
 		drm_panel_disable(output->panel);
 
@@ -2726,21 +2748,29 @@ static void tegra_sor_dp_disable(struct drm_encoder *encoder)
 	host1x_client_suspend(&sor->client);
 }
 
-static void tegra_sor_dp_enable(struct drm_encoder *encoder)
+static void tegra_sor_dp_enable(struct drm_encoder *encoder,
+				struct drm_atomic_commit *comm_state)
 {
 	struct tegra_output *output = encoder_to_output(encoder);
-	struct tegra_dc *dc = to_tegra_dc(encoder->crtc);
 	struct tegra_sor *sor = to_sor(output);
+	struct drm_connector_state *conn_state;
+	struct drm_crtc_state *crtc_state;
+	struct drm_connector *connector;
 	struct tegra_sor_config config;
 	struct tegra_sor_state *state;
 	struct drm_display_mode *mode;
 	struct drm_display_info *info;
+	struct tegra_dc *dc;
 	unsigned int i;
 	u32 value;
 	int err;
 
-	state = to_sor_state(output->connector.state);
-	mode = &encoder->crtc->state->adjusted_mode;
+	connector = drm_atomic_get_new_connector_for_encoder(comm_state, encoder);
+	conn_state = drm_atomic_get_new_connector_state(comm_state, connector);
+	crtc_state = drm_atomic_get_new_crtc_state(comm_state, conn_state->crtc);
+	dc = to_tegra_dc(conn_state->crtc);
+	state = to_sor_state(conn_state);
+	mode = &crtc_state->adjusted_mode;
 	info = &output->connector.display_info;
 
 	err = host1x_client_resume(&sor->client);
@@ -2961,8 +2991,8 @@ static void tegra_sor_dp_enable(struct drm_encoder *encoder)
 }
 
 static const struct drm_encoder_helper_funcs tegra_sor_dp_helpers = {
-	.disable = tegra_sor_dp_disable,
-	.enable = tegra_sor_dp_enable,
+	.atomic_disable = tegra_sor_dp_disable,
+	.atomic_enable = tegra_sor_dp_enable,
 	.atomic_check = tegra_sor_encoder_atomic_check,
 };
 
-- 
2.53.0

