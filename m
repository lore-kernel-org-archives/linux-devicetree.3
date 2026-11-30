Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038950;
	b=Zdztfnpy0Vo7dFmERNAmvcqaK38yIsE28hDzjZmRNFERnM73O69fgbBKvo1jFJ0gCKBs
	 uzmFJEgKK4iDtoZn6bD+TsYejDGE13ZrIrclJIW5s7e5/slCF6t5GKtKxrRtbNCDPdDKM
	 XOF51z0Bl4lgqXTBH5TX8PNvXLsmzqJY0A/IPHWFBTROGKhxqkWiS61oJsblJJ+xHxE3b
	 kgVLj72jUsN9QS7LiX0n/FO8ZaA4YVqF9Pneq4eDIsJynKMPnRhOw22+IRb+XmYGP4aEO
	 YT3lTzQs+njB/LaPDnLvzvS7eXSQ8UaL59L5EZujlHbbrNMDjWYF9aBOKUZFn4I53bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TIm5M3L3gph4iMMxOPB+ZnwTBgidgttpn2zfP7Bc2Dg=;
	b=Pnfc17l1+UaT/GWF/FidEvkoQBK1xg+07LYQeu5IPuL4d58XR8jpZzTMIe3GEnYYDIu0
	 lYbsYtyBFJPMjBvy9YbE5eXSXTRShzopHgTrHhJryqgfgw3w/J1470Eog86Qs0ad8hbbk
	 CUQd2JPh0wTyj2q/hl66Aa3ruUI4w97DHop5cmP2taTp8COwX0+KbzqQ/J6P/Z6tSyv0f
	 8HjmMlHcIRxFdUTPzqofRSnzLplW7RS9y4av4ijEbwuZLRdWOcwrx1IL5jlcXOdAyRNTt
	 bt86i5741/A44HDDF8t8aDUfytLlyOv+OiLSX10HruUYqpFTStDBTuTkut4IgfW1NEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xr/Hg52a";
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 037E0606A31C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 037E0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xr/Hg52a
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5188e17487so713834666b.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 03:42:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796038948; x=1796643748; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TIm5M3L3gph4iMMxOPB+ZnwTBgidgttpn2zfP7Bc2Dg=;
        b=xr/Hg52aiVku6mRRFFtmUdrW38ckCQsfwVV5BpDGwMkvcCOa0VqpKKR9GG47+dtb20
         JB48rp/SDSrLLdQ2iUqZhziw92Bh1/xpzqs2ct3uUK9iOfVxn+XdPzwAVxTWD6n+grjf
         30t1KAqCLZSOXdQjKouM3qVxvuRvWjZoJxuTMwu/JssouQJ788SYkuYSk1ch4Q2HTor4
         h0otqPo1YCh1jvHYvMj3MggLSsDQ2lGHtDTPfzyQRT0p9es1coNIO4jScw0og8DKJzra
         2aaJ2aZnQhKYlzMRQemNAfsvf/824QYp1eeqBBWIWJdnLHg/k8P7tITLgTNpQS546oTW
         HLZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038948; x=1796643748;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TIm5M3L3gph4iMMxOPB+ZnwTBgidgttpn2zfP7Bc2Dg=;
        b=gZi56Eqz+Y8Xo4/JZL1g91pEkBMIUT2P617ABKmEW8T93GED8tz7U+pG8DraI1scHS
         djVi0voBqQaUX0Gthnnc239s07Wc8VSl9tXmrGMb7LUTuRmb4Z0yNCnjWhguKoXTASFG
         ++in//lLJpjkoaBCUpOKiDxq0mCx7ArGETpsRBzMS0dfHNE0cvUPg/MVQ5x7UBZFsb5j
         giPEamccXs/MM+GfdbdAlMLlqlEefMadBit5JA749vNaxTNZ6/QJ4fMjBaSDu9IbkAVb
         aNcAHSBlc0O3AHU1tkS9BmDiL76j6xdD3psJwdneUlUpCZKhNfTPGC05CD3g75dRH/VN
         k0PA==
X-Forwarded-Encrypted: i=1; AL+hErFp26kZKALrMfAORuO7osPK1PIxuUhVidUKQ99jrr7VLqMUv2aitnUxPWJolpms5XqjfEyv7KaH4QBv@vger.kernel.org
X-Gm-Message-State: APuU4Z8yP0trjvLcI3fVeJuJYd11msBmymenobQCd+kxHD7hHors1sbV
	IdwKA0f2u4HJiWKjR3RxrMZLNrfb4J089HrNoKSFq0cUDjsSmzVceWJt
X-Gm-Gg: AZFdTZduH5nfpx8ViaLHIa0YDuZzMoNho88Mlg+VbjWVHePIKHXzyMSCCfCS8WLTnbf
	pO8O10j0RuqK/JgVH+c+P+bNkRKL2kEHGelnh/gM7mAkvPEYKUAOYf1gvX8VxsrnRxfP1/cV9il
	Bn49+Qx9G/NiqPgVpzvmljX5iyctCgQK8KRM9rc7UTRNFlaQEAkoGcjayqIcleZ500qXkp7d4p/
	J65Ih2UaKDCueO3Haeso97Ko9kBil2TlIMcT6FL8yKohXTbxYvr9JOnQ7Xoy0KaT/vEjEtoeu84
	JsduRQdhJzzeFLRJH4FaDOz4QvH2r+7DQ0lMsfe0vS5EEqpyxpe9CVmpcTtKZbX0705uhI0KpO2
	7eMn0v4fdGwsM147gatj94MIrapHlVm7LUxDJYfOYp3GwI14EKiUMA8CiFHslyJBkHoLOmxboUI
	83RKlbcLo1AKHNJ7WafgKBP+REgkTfHlINP629HOyRU6wZB7mvPhQHzjqyOiz1oaCRZEI3+Iq47
	Gtid/KBe/9In0aqaqVp9geggRaLRjUsYleIUq3QylzfjmxgYEfh4FP1JKgjIr1YRD1PPwiKwjm0
	pVhG9zOMk8w3+r11E88j1Sd/aYVSzVM+6YKobQcLnQY6aXV4kWdXLjGP+krmsXj3MHGKlrdWzjo
	WWVVGQ29UWw==
X-Received: by 2002:a17:906:369b:b0:c46:ba33:1f0a with SMTP id a640c23a62f3a-c513ab2d54amr2010830066b.31.1796038948353;
        Mon, 30 Nov 2026 03:42:28 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc73d3sm1139733466b.64.2026.11.30.03.42.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:42:27 -0800 (PST)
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
Subject: [PATCH v9 08/13] drm/tegra: output: Make panel parsing configurable
Date: Mon, 30 Nov 2026 13:41:49 +0200
Message-ID: <20261130114155.72920-9-clamor95@gmail.com>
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
index 3a94968bd983a..e8c4347f09e69 100644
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

