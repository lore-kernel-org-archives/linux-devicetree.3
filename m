Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436243;
	b=sH315Qu3E9ZqALLnrJdTdIvGPsXP3JO8G2Lyq3y6w554bexji4mBnApM0IVJUuQHPfJO
	 22pkDj2sv5ST/jC7I87pDvP9Hj2kkOLsrdGB+bt41DlndQtK0jPcKoaUXDxS2O3Ccc+KY
	 Cd6prJnjs2kRUylSMmBzd0ispjp+h2vtX798C0/kkxtrf87vp4XHHFCq2FQztrTj7RnxF
	 io9a7BrrLnZHpMo4PnkMwbR/+YrOgKa6IRk8ZkQLLgpkyj6l83nAD92pqItWLgJT/ZD6g
	 c0hb+S+5EU6/N6DbStf48wwS1eOnlrLE8advz9RstML9FBToMgC15WKhroaT7QU7WYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2CPA1tlmVmcPtqbeGjigfSzGeK6DnYtLxvlzMmX1hlc=;
	b=olDNdqW6kg8AEm0igXgsYAvCKdg0Xkla6r0uyePIzzYckhMGlSNO46n4E2jsf6pdISf2
	 d8zZaY51lCvUiMUNHqmvIUkliGT+Z83AODONS4MXd9yIE/+HpWU+WtN05VllJVWc9sNk9
	 qQWQK9yXM0sf6KHM2oQcVl/oQ4m+y8/UVSI7fDlabvgmdiovzZai0UVbJagpt1aJiJ3TJ
	 F+CfIoHv4f60R20ECza4Yt9cLEVFy+JYbES7SYoNP+J1+qfXC0PkXTQz/2Vy0YiON6EGD
	 pl+nOOM9aDo7bMbLE4TNQDN4tL6/qXn1mhD2/tKvRROYkNwtaRLxj2hW6rky8Ailx9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vMKbnihq;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C0C3606A6B4
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C0C3606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vMKbnihq
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c344258d79so202639e87.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436241; x=1798041041; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2CPA1tlmVmcPtqbeGjigfSzGeK6DnYtLxvlzMmX1hlc=;
        b=vMKbnihq9jehsZEs9SsUMVnSU5IJI44O0WPfZKrzjodnb1avEkgQCiCRUtsDTdx6R6
         1S2uyIuIhtVeigxJALeQMb8osPBNLpbS0uvqw8TaF4P2pxMdIhcRTHk2vgOovkcW089L
         y//nH/QbhlUOV2ANn33RAxJpTMApdhiUkDoew/9YFZ20QkOcGtcWk5RMk24Rx2f+3qoE
         V5VdcgaAq8E3483s9Gy9QgfALQyf7zyKMVbHGb+LvnecVXF4CHLfDITyFnjv2jcyENcv
         hNt8BSryqZ33gEmYs5DZBkcfs7ocx2uTlhJYSUG4fUcL0Q/3XwiGN2GD2QQ7g5LWwHb9
         v4lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436241; x=1798041041;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2CPA1tlmVmcPtqbeGjigfSzGeK6DnYtLxvlzMmX1hlc=;
        b=wKaahSdWjbu+krTC1qX4dv3kmo9u9RIj2Ohj9Go1ZE9KUR7kNYLABW1t3Pb6e8Kpgn
         mLnQex2WIu3lgcY1lIGf4hEp9WZI+QU/idaaprI9Qc+4FBldGlK/Wlwis3DolL/ga5V1
         eun8/mE+you6z28HuyhHWMij8Gue9LehaJs8/UsrLVjvoRLVcIVFAX2lZitBHa+7jl0T
         vqBFkpwvqouU7rHToxXfUKfcTLZ9IOvYt42j5lGp+xyJUudFAzoibR740wEgCowbHcsl
         3Kot42Io65KlPAq3a1Tu8PwzhnEBxE7aTxS+NWpk+kZ4uSTYDPJ9tlYhKS1pT2/MubWb
         0t8Q==
X-Forwarded-Encrypted: i=1; AL+hErFCgQUSqolLD8RtciN5TkD8KixQWAmVUBYQZV8Udo7MOOztZaLY8YfDF9EdQfJ581NK2o6rgYPtHvMF@vger.kernel.org
X-Gm-Message-State: AB4q+uFxqXWcuHp3/NXrj05HLGos9Pa3y0rTqYuhTXXNjsOBBA8L1UOS
	vOas+iDDmVnR5/Pm9S2uwIXtH17V7LfpqIPVP4Vw7YebaLRGJf9/4UDE
X-Gm-Gg: AZFdTZee7apCWdaJK+ieTqXQA7+FmXi3pJ3/bHBw6OYBAvDw3F4MtsYcwY7FRz3to/5
	rGiVwYRejRk0A/oWpAw65TSFPi1465VwYvQpxafCoVMZ1pYXPJfIFK9cxEhyMqei6hVwn6qEvE4
	NOKKZ7J0boo+B9+4xFwDVRkGKCk4Vb9t2RZL46G4sHoFAon3970UlN1eOPImzs67inTc2HRH2Ya
	pBRn2Oe4uwQC9rpXRtHCkhillUzS3yFQwQzQyhGH1RwHKl1SZV3I4HBylA5JKx2fFGLzg+fzh42
	DnZlDSmqAZFhpyYoP5MF/xcGHc86L1HX3Ebisz1/KpNCbVpvOHID/a078vSpyNjwcBWqZMEgXZM
	I1lqLBiJ+aq4gEzDFseQEeRhA71J070XeByG+iAal5VOhXS1QiKn30cv1Xxj1JANol/XFTzdZUm
	zaMq0FF7T9eDurL7P9+8j3gpRtFAK+jII6HGvGdGzcJoo08g09pvT7thp+nmYz1GlvqvOrBe8af
	Sk36hj1GNz2I56mEccdQBGDDRF1oVLYQyn+PLB0Z5qjvfrDQYhl+4zL0+RAzLtjHgno/6Z+PAZK
	BqzqmNwL5jwXGGVniyPKnf6v1bvCutwkx72XtXLU+tBBryMPMvUl1pLuJGCwh/AX2go6LCFgfYE
	Z/GqSkW9xtNxzlTWBFPh5bul0j2kZFwc=
X-Received: by 2002:a05:6512:609a:b0:5c1:57d2:354a with SMTP id 2adb3069b0e04-5c55551524cmr81906e87.18.1797436237899;
        Wed, 16 Dec 2026 07:50:37 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c555607d5asm75285e87.73.2026.12.16.07.50.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:50:36 -0800 (PST)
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
Subject: [PATCH v11 09/13] drm/tegra: output: Make panel parsing configurable
Date: Wed, 16 Dec 2026 17:49:52 +0200
Message-ID: <20261216154956.405944-10-clamor95@gmail.com>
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

The tegra_output_probe() function performs panel parsing unconditionally,
even for devices that do not require it or that handle panel parsing on
their own (like DSI).

This causes devices with dual DSI panels to fail, because they rely on the
OF graph to find the secondary DSI controller, whereas
tegra_output_probe() treats this port as a direct connection to the panel.
An example of such a device is the Xiaomi Mi Pad. Make panel parsing
configurable.

Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/gpu/drm/tegra/drm.h    |  2 +-
 drivers/gpu/drm/tegra/dsi.c    |  2 +-
 drivers/gpu/drm/tegra/hdmi.c   |  2 +-
 drivers/gpu/drm/tegra/output.c | 52 ++++++++++++++++++----------------
 drivers/gpu/drm/tegra/rgb.c    |  2 +-
 drivers/gpu/drm/tegra/sor.c    |  2 +-
 6 files changed, 32 insertions(+), 30 deletions(-)

diff --git a/drivers/gpu/drm/tegra/drm.h b/drivers/gpu/drm/tegra/drm.h
index bc720ae8d95e1..e53fe68161cb8 100644
--- a/drivers/gpu/drm/tegra/drm.h
+++ b/drivers/gpu/drm/tegra/drm.h
@@ -156,7 +156,7 @@ static inline struct tegra_output *connector_to_output(struct drm_connector *c)
 }
 
 /* from output.c */
-int tegra_output_probe(struct tegra_output *output);
+int tegra_output_probe(struct tegra_output *output, bool get_panel);
 void tegra_output_remove(struct tegra_output *output);
 int tegra_output_init(struct drm_device *drm, struct tegra_output *output);
 void tegra_output_exit(struct tegra_output *output);
diff --git a/drivers/gpu/drm/tegra/dsi.c b/drivers/gpu/drm/tegra/dsi.c
index b5806a53e75ac..6d6adc485e51e 100644
--- a/drivers/gpu/drm/tegra/dsi.c
+++ b/drivers/gpu/drm/tegra/dsi.c
@@ -1617,7 +1617,7 @@ static int tegra_dsi_probe(struct platform_device *pdev)
 	if (err < 0)
 		return err;
 
-	err = tegra_output_probe(&dsi->output);
+	err = tegra_output_probe(&dsi->output, false);
 	if (err < 0)
 		return err;
 
diff --git a/drivers/gpu/drm/tegra/hdmi.c b/drivers/gpu/drm/tegra/hdmi.c
index e6620a14c39da..28262526584e3 100644
--- a/drivers/gpu/drm/tegra/hdmi.c
+++ b/drivers/gpu/drm/tegra/hdmi.c
@@ -1855,7 +1855,7 @@ static int tegra_hdmi_probe(struct platform_device *pdev)
 
 	hdmi->output.dev = &pdev->dev;
 
-	err = tegra_output_probe(&hdmi->output);
+	err = tegra_output_probe(&hdmi->output, true);
 	if (err < 0)
 		return err;
 
diff --git a/drivers/gpu/drm/tegra/output.c b/drivers/gpu/drm/tegra/output.c
index eebf0ec0eea0a..d7d7f6ce0a8c3 100644
--- a/drivers/gpu/drm/tegra/output.c
+++ b/drivers/gpu/drm/tegra/output.c
@@ -93,7 +93,7 @@ static irqreturn_t hpd_irq(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
-int tegra_output_probe(struct tegra_output *output)
+int tegra_output_probe(struct tegra_output *output, bool get_panel)
 {
 	struct device_node *ddc, *panel;
 	const void *edid;
@@ -103,31 +103,33 @@ int tegra_output_probe(struct tegra_output *output)
 	if (!output->of_node)
 		output->of_node = output->dev->of_node;
 
-	err = drm_of_find_panel_or_bridge(output->of_node, -1, -1,
-					  &output->panel, &output->bridge);
-	if (err && err != -ENODEV)
-		return err;
-
-	panel = of_parse_phandle(output->of_node, "nvidia,panel", 0);
-	if (panel) {
-		/*
-		 * Don't mix nvidia,panel phandle with the graph in a
-		 * device-tree.
-		 */
-		WARN_ON(output->panel || output->bridge);
-
-		if (output->panel) {
-			drm_panel_put(output->panel);
-			output->panel = NULL;
-		}
-
-		output->panel = of_drm_find_panel(panel);
-		of_node_put(panel);
-
-		if (IS_ERR(output->panel)) {
-			err = PTR_ERR(output->panel);
-			output->panel = NULL;
+	if (get_panel) {
+		err = drm_of_find_panel_or_bridge(output->of_node, -1, -1,
+						  &output->panel, &output->bridge);
+		if (err && err != -ENODEV)
 			return err;
+
+		panel = of_parse_phandle(output->of_node, "nvidia,panel", 0);
+		if (panel) {
+			/*
+			 * Don't mix nvidia,panel phandle with the graph in a
+			 * device-tree.
+			 */
+			WARN_ON(output->panel || output->bridge);
+
+			if (output->panel) {
+				drm_panel_put(output->panel);
+				output->panel = NULL;
+			}
+
+			output->panel = of_drm_find_panel(panel);
+			of_node_put(panel);
+
+			if (IS_ERR(output->panel)) {
+				err = PTR_ERR(output->panel);
+				output->panel = NULL;
+				return err;
+			}
 		}
 	}
 
diff --git a/drivers/gpu/drm/tegra/rgb.c b/drivers/gpu/drm/tegra/rgb.c
index 40a02cf5939aa..227a178f761bd 100644
--- a/drivers/gpu/drm/tegra/rgb.c
+++ b/drivers/gpu/drm/tegra/rgb.c
@@ -236,7 +236,7 @@ int tegra_dc_rgb_probe(struct tegra_dc *dc)
 	rgb->output.of_node = np;
 	rgb->dc = dc;
 
-	err = tegra_output_probe(&rgb->output);
+	err = tegra_output_probe(&rgb->output, true);
 	if (err < 0)
 		return err;
 
diff --git a/drivers/gpu/drm/tegra/sor.c b/drivers/gpu/drm/tegra/sor.c
index 061c5dbb738be..ebac9068b670f 100644
--- a/drivers/gpu/drm/tegra/sor.c
+++ b/drivers/gpu/drm/tegra/sor.c
@@ -3803,7 +3803,7 @@ static int tegra_sor_probe(struct platform_device *pdev)
 	if (err < 0)
 		goto put_aux;
 
-	err = tegra_output_probe(&sor->output);
+	err = tegra_output_probe(&sor->output, true);
 	if (err < 0) {
 		dev_err_probe(&pdev->dev, err, "failed to probe output\n");
 		goto put_aux;
-- 
2.53.0

