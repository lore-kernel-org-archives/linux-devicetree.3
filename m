Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655762;
	b=ittK1YMlPDDXvvauc1gDAqFjJ51JG/xEQh9b0aJMjDM28PsYNtf04eT4hsNgqk1zXJVY
	 TRRhICMKTcZTI5HsH+3MqOeMD2OEybv6Iw+1llPFy8va4/hiMQ9xoHoggtkGaa6nmy6Qn
	 HAaB4Sb7pMRALt1occhg+FHRH8DNXoMF2o8mbjFOhh2M5uo44SmY69XrWt16dUNiXfu6v
	 NmFxzK9jfSO2sc3yLoAAh+bCV0WVWwGH06ilndVGIczfcX954RhqGBokVbNUD9fEgJn8l
	 ShgXImkLJDqbkSmm9jEPvfiOIxRvy2LE5JKywI2eAykMe7LNgZXIfPRpX817raskYVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655762;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=kdsKdOFTKSqX2C5MHBF0gsfYJeTXWfE++3kCjQ5C7XE=;
	b=B+8VpHJmKTa2hzxdznwk0VDzeDFSkezwqV66y4saQ0WQ5MG3bunKIc+kM8z1SWXqgz0N
	 ei3QliwtJlCBSG4mI5erPETzuP594GVMUXk0mD5rj0FrgMWzHR/8gmNlxyb5IkztYw57G
	 iKWr4ilr6DZqOB/mQCEuCISJPIqyRmxdrX9JbB/KgW9yBmp1AV8NzUvDxPAjx5xmTiurl
	 6cC5MZ6f49aDhs5v8b8IEFZvDX0A05jTbEsg5o+/+jmQDz9FDB/JiM0DGzeHFIS98I/xn
	 +XxCRidzr1VGq5neOXqZjM+pbOu+/FFy5wKrCS9sSH078Jsv6y1LEOsXMwkYd/Tabhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=XUEGoLTq;
	arc=none smtp.remote-ip=185.136.64.227
Received: from mta-64-227.siemens.flowmailer.net (mta-64-227.siemens.flowmailer.net [185.136.64.227])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE86660A380E
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 15:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE86660A380E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=XUEGoLTq
Received: by mta-64-227.siemens.flowmailer.net with ESMTPSA id 20261207150223f1d07a596d000207c8
        for <devicetree@vger.kernel.org>;
        Mon, 07 Dec 2026 16:02:23 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alessandro.zini@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=kdsKdOFTKSqX2C5MHBF0gsfYJeTXWfE++3kCjQ5C7XE=;
 b=XUEGoLTqJ4JmSvCgJmpRKHQUSaT7z1Crkg/e3Bdk1wxm804fH3bYpuuXTQK98MP0h7aRKX
 CfcFNmhCBpEozc//vPNJ6RZetemsJRF2Dh4ciyPWozWP0FfqgwBHie4ZAjsKcO8CSCLW91vu
 vqwp5D5pPiciiVUEw2oJ8In2ux/JGv4bXDShmMrDmYlOL0XjPdiEQAUX3nXkigmOlNMsujiK
 mc3jsglodc1N4MhlT61X6nhcAK1n8aYGauoIbpsBUo3yXkZsvRnMctnGXXbWZcopIDGMgmlx
 FHhEnEj9HIhyeSU7IkmkmWEE2hGZPnGoPTwg/dpLaPcEZPgSky3aXmPw==;
From: Alessandro Zini <alessandro.zini@siemens.com>
To: neil.armstrong@linaro.org,
	jesszhan0024@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	thierry.reding@gmail.com,
	sam@ravnborg.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	Wang Yang <yang.wang-wy@siemens.com>,
	Alessandro Zini <alessandro.zini@siemens.com>
Subject: [PATCH v3 3/3] drm/panel: simple: Add support for Goworld TFM19048B panel
Date: Mon,  7 Dec 2026 16:02:06 +0100
Message-ID: <20261207150206.561354-4-alessandro.zini@siemens.com>
In-Reply-To: <20261207150206.561354-1-alessandro.zini@siemens.com>
References: <20261207150206.561354-1-alessandro.zini@siemens.com>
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
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1327013:519-21489:flowmailer

From: Wang Yang <yang.wang-wy@siemens.com>

Add display timing and panel descriptor for the Goworld TFM19048B LCD
panel.
Register the panel in the of_device_id table with the compatible string
"goworld,tfm19048b".

The module is also known as TFM16701A and TFM17839B, earlier revisions
with the same timing, interface and outline, so the compatible uses the
module number and not ILI6150H6, the driver IC of revision A.

The back porches subtract the sync pulse, which the datasheet counts in
them: the default mode is 1344 x 635 instead of 1345 x 638, the same
totals as the in-tree startek,kd070hdfld092 and avic,tm070ddh03.

.size is the active area, 154.2 x 85.9 mm.

Signed-off-by: Wang Yang <yang.wang-wy@siemens.com>
[alessandro: module number as compatible, DE flag, datasheet values]
Signed-off-by: Alessandro Zini <alessandro.zini@siemens.com>
---
 drivers/gpu/drm/panel/panel-simple.c | 33 ++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-simple.c b/drivers/gpu/drm/panel/panel-simple.c
index fe93f59c1d8ee..f6f637a85e91d 100644
--- a/drivers/gpu/drm/panel/panel-simple.c
+++ b/drivers/gpu/drm/panel/panel-simple.c
@@ -2525,6 +2525,36 @@ static const struct panel_desc giantplus_gpm940b0 = {
 	.bus_flags = DRM_BUS_FLAG_DE_HIGH | DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE,
 };
 
+static const struct display_timing goworld_tfm19048b_timing = {
+	.pixelclock = { 44900000, 51200000, 63000000 },
+	.hactive = { 1024, 1024, 1024 },
+	.hfront_porch = { 16, 160, 216 },
+	.hback_porch = { 20, 159, 159 },
+	.hsync_len = { 1, 1, 140 },
+	.vactive = { 600, 600, 600 },
+	.vfront_porch = { 1, 12, 127 },
+	.vback_porch = { 3, 20, 22 },
+	.vsync_len = { 1, 3, 20 },
+	.flags = DISPLAY_FLAGS_DE_HIGH,
+};
+
+static const struct panel_desc goworld_tfm19048b = {
+	.timings = &goworld_tfm19048b_timing,
+	.num_timings = 1,
+	.bpc = 8,
+	.size = {
+		.width = 154,
+		.height = 86,
+	},
+	.delay = {
+		.enable = 25,
+		.disable = 25,
+	},
+	.bus_format = MEDIA_BUS_FMT_RGB888_1X7X4_SPWG,
+	.bus_flags = DRM_BUS_FLAG_DE_HIGH,
+	.connector_type = DRM_MODE_CONNECTOR_LVDS,
+};
+
 static const struct display_timing hannstar_hsd070pww1_timing = {
 	.pixelclock = { 64300000, 71100000, 82000000 },
 	.hactive = { 1280, 1280, 1280 },
@@ -5903,6 +5933,9 @@ static const struct of_device_id platform_of_match[] = {
 	}, {
 		.compatible = "giantplus,gpm940b0",
 		.data = &giantplus_gpm940b0,
+	}, {
+		.compatible = "goworld,tfm19048b",
+		.data = &goworld_tfm19048b,
 	}, {
 		.compatible = "hannstar,hsd070pww1",
 		.data = &hannstar_hsd070pww1,
-- 
2.56.1

