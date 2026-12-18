Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611160;
	b=Z60/mUhVvApw+lqnqo/8Jo2z3JsikBwwF3zE2LD/ltNUiHX749rq2qn7leVl9zW/DD8J
	 ktwbMR3fuPg0/CB5pHuJfN+zLnHE6R6ceN76rzFvP5V/iBWlehu6xN/AgCTWULw3jd+Sr
	 pEnYOsVJE6X5GWFlB6mRlLxymYWvVZistabcAAJEGvN+U1+JgDvfm74kAjiP5Mhsn29Od
	 6CiURnho6PyXl5Zl3zeceJHJb55IUBu3WSA3L1g7hCOR+LQAsPwoEe7o0mL3bekVoQJp3
	 0iQ2J5sbhAlg+AhPn3nT+D04GqE4g7yX1NRG5TvBMQJVKIV9QCvJ/l2qna86y5Cwnog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aUMVHmDc9vXAWQTwo23ZuCyFdNZxnO/TaJq5E7uT7Qc=;
	b=vk7ha31NbN2zJtFdlrIjRH7zTQUd5My+MBHpG0cKcD+tZ+tYIlDymTJ+LgA2zr0N0zgC
	 vWBEGgjBHp5cIXzURwiyDg2z9Lq5LpH5DcWYTWdOWmPQtvWSq+T5rPzCCEdymBIiIiPfO
	 usrZwyZQqUByuWy5cYm9yEeOAPqyhT3HvX3bFmb8Cz6QikCGrHcSzwW9SY39QD3G+4oKs
	 8XRIvQBryZNmkfRG5cDPxgw/CX/W6WTHj8fhfWVpg7MCvVSQLVsGNXczuGxyGIegxUDRW
	 j6pBflbry1FeOYWg5GXC9t14c08aZTC3jBJK8m09tOA2YMqTDVpbOkrPfgvdHio/KUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HhZVzxYQ;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC8DF606A6A0
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 16:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC8DF606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HhZVzxYQ
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b471f641e1so21939491fa.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611158; x=1798215958; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aUMVHmDc9vXAWQTwo23ZuCyFdNZxnO/TaJq5E7uT7Qc=;
        b=HhZVzxYQJK3hk6jjAIoyGjDXZjUHPUv95IqEFzZqJRmb7RsFEQ8QHkYgE49rCZqFcA
         mf8N1baMIQN6NjaeqrJ5PHrPlym/WTOU9xkWM4oK+cjMjR21IPNfVYcJiXPCk27BBs07
         R+t6HwfKaGEabix8t5VSbOPnNuw9r3SV+fx9fmXRRnxb0h8ObuiL/tpwnNXw5/kqmsiK
         CfYTim9gRy9atoBKEqzeffFhuiz9jzdvcnUxJBoqWf9Z72ig6e0+WAfp8e0qso/+THb8
         BZf2SBsnm8/4eaDMr0rd34/lYCRles5+8TCIh7yCEU/+xMV/qBlBo50TGrroG1QLFO3D
         BRiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611158; x=1798215958;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aUMVHmDc9vXAWQTwo23ZuCyFdNZxnO/TaJq5E7uT7Qc=;
        b=Ojjd0orE6B+zOFEWHdt0dZr6jRicRDOQKEHvZ7FrTd80x/LUiUJVES/EXXxKkNGLRh
         xtfyeY0bXB4sOTDrLD/0eafKeh2NzO902YeSFI86PRYqiv8XEj6iCTwclwqyPIVJccwo
         NDhV6yLw57uho89262h/7+g9RcCv668+5tEORThCRbg4TyH6Ii4ZqkXBFEv4i7MqcfDR
         hMVDUHP12zKplAPcvqF6gFL8gzWjbqGWv5ZlzSVu9X8ZNixSRsQwYB9LmrrDFwhEFIgh
         7ZPAfR/eHVOryCrRzr4DjPRexr+OJzzGrhsWRE1A47Jj++icjXoZcCTIXnn6Ee5AtQV0
         5JQQ==
X-Forwarded-Encrypted: i=1; AL+hErGicaxvrsWmqcFuVDIkCaX+QqtoOoNqFqlunxKi7NJeFZGjTZSwLul6v+D3f57+PYj5On8OlwSoy4v7@vger.kernel.org
X-Gm-Message-State: AB4q+uH6FfWT3bcObVnrWPhIDUEDKY+GCp8MCbDJ1zdHp5HSnY0UQ7KU
	/BeZ5STkGCtJK1N4jgcAAFGrWQxDiLSKPlRr3U7/r4V5hQYLTtmlPpfm
X-Gm-Gg: AZFdTZd0TSI/7RLnGl6A4qa2+5oez4Np1wVIB3pNFrprOLP74XKIyIpLR80X0/xVdr0
	WC1smMq3I5aETsltXBvfb8ut8juUaeOmyFNKv1m92xvOm6cA4tSieNpTFezMn6flDkaOG1Bx6u7
	IWr2bDzBmdf7rJB7itJay6Gsz0VYNucVCAblYtlUhU+SAQeVDGpz6k2TPsvSRn0BWlsC94SQg0L
	SuN7BLje2o0wpm69ql7HXhrDKVquo2uLhbzlG5ia0h9leGEfNdMalLuJViiire11VwHBYjwIG9k
	RmzNTnkNVCFUdH+aYkn+qf2hM1y3YfRcDyxysK00cSwD1eONE3i912Xc8qQTJCSwwh5QR2ubcYo
	054MfNp4womlQgUT9ekQaG9KTQHOohOqIc36lTihCugt4vb1zDCcgB3eaScOthCUM+TkZIHswYR
	aKOGgFPZ8ZQn+SuTZDqTtXBqrIbzdCD3KHDLfUoLFdy42U2L5B39CvtiVBQ6s9KoKxk57wiPrfQ
	IC+KwAPqQ9iQtnuooqGBu9cuGr/hAnIYgED2cKiTsT9ennLlMWaSCLKhAk8xDVa542XtLX+GrVQ
	NGrHlA2bTY1rFSRCIFhKBT6Yq5QVewUsUaVv+0XpRL1XK5vRv3eyQpv4kTNi4Nl5UZFwyq4KkoB
	gKF7G6nVgYVjlDTn31/akrqzquYvI0GQ=
X-Received: by 2002:a05:651c:a20f:20b0:3ae:25c8:dc78 with SMTP id 38308e7fff4ca-3bba63cbc31mr9788981fa.22.1797611157623;
        Fri, 18 Dec 2026 08:25:57 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bb82c1183bsm12371331fa.24.2026.12.18.08.25.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:25:57 -0800 (PST)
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
Subject: [PATCH v12 09/13] drm/tegra: output: Make panel parsing configurable
Date: Fri, 18 Dec 2026 18:25:03 +0200
Message-ID: <20261218162507.144870-10-clamor95@gmail.com>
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

The tegra_output_probe() function performs panel parsing unconditionally,
even for devices that do not require it or that handle panel parsing on
their own (like DSI).

This causes devices with dual DSI panels to fail, because they rely on the
OF graph to find the secondary DSI controller, whereas
tegra_output_probe() treats this port as a direct connection to the panel.
An example of such a device is the Xiaomi Mi Pad. Make panel parsing
configurable.

Fixes: f00b9dd579d0 ("drm/tegra: output: Support DRM bridges")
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

