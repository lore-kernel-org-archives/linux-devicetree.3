Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397152;
	b=GA/36ZaRPbtdYXXtK0zuJepcsxDd35Ci65UbzCs9ztatsqm6jRSIHkKLEIS4Z6kAuXo9
	 LwgTbzEYndh1xnkk8ELI9A8AVrgCgsEId/rFTv6yzZKX0jG4ysaGFWvEYAwShCS4eJUig
	 WNqR3ACMsy2xenZCpxigDcmghUON8rDPoKVRHcnw9/ObzvgExPY0WzBxeMkm9uPNEX/UN
	 JvKzWKr/PgNxb/08rOBcatMqqhVvCS+pIBuxhjbQpLknMDEbG7J8d+FPiN+SmyzJ3J+b/
	 54RrWpwKVHz8toPJi7y+hHi0Gi8ylYZSld6+YQqVWYdt6PptndK3GAT5UdUXGwfnxbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397152;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=7/jBEWZo9B2aVBokfLjeZMUa8UYfqBrz/AsUSvG2JDI=;
	b=E356wcO/6ml3UnE9yqrBtF6CFie8H8UsL8xPfUrfzZTe8dmzhfzt/MVj4lJNKY8Pr6fb
	 OVdylVqvuQWCY3AyyTACN64yJSPQM7JQj0qPvbbHi0AzULcxF3Bq+1P0cgHFRxm7LlQW1
	 lugYCTryn6GQh85avfDs5i/yizhiGYCQa8F+WNGShn+jdcVimBBT1RB759uz0JIDlroi7
	 rX1fWh6lzRoIuzLmgdEbnx9Nw9OmCsI2Sj+LzetPtv+xSD4D/zImX7THh3on1ZVy8tkgP
	 OqaPG36niRYesqcLZ9Pr6sWMdOpUMWYJ9VKDWgCVzR6iOVEVQWF54+rDrFzI40jMNbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=qXoaMzgS;
	arc=none smtp.remote-ip=185.136.65.227
Received: from mta-65-227.siemens.flowmailer.net (mta-65-227.siemens.flowmailer.net [185.136.65.227])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FE4F606A32D
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 15:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FE4F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=qXoaMzgS
Received: by mta-65-227.siemens.flowmailer.net with ESMTPSA id 202612041512236bf177a713000207e3
        for <devicetree@vger.kernel.org>;
        Fri, 04 Dec 2026 16:12:23 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alessandro.zini@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=7/jBEWZo9B2aVBokfLjeZMUa8UYfqBrz/AsUSvG2JDI=;
 b=qXoaMzgSYT2sssG4N7+6AbfVlN4/Qmk1To4t7JM1PNyBjgRKIY3pEyDnOhZhTxY0J16hTD
 RdKvG38GU32sXdzNPWVJ1vqB6z74EBIFNDPKtGK/5X74jIFX5xe6V47SEd7diPEPZtp08K7J
 pnBUgp8yXw5EYR3jbHceWP0fOj3MeW8SetdH8y8/4qAx12KQmipawB6WWFvxiu0gmPxlJimx
 +dsBpFHJbK3KJPk+94luziwNcZZpMxgkHmGIGDba3cIGMRl7b6ICJ/1IxZMaTPmGfqPkebcp
 7rHwwFhjGZZrfqWOa2i5Z9KCEDSO0FZ5bQEUPTzxhpN5pIiTnnE/axXQ==;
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
	Andrej Valek <andrej.v@skyrain.eu>,
	Alessandro Zini <alessandro.zini@siemens.com>
Subject: [PATCH v2 3/3] drm/panel: simple: Add support for Techshine TS-P0700031A panel
Date: Fri,  4 Dec 2026 16:12:01 +0100
Message-ID: <20261204151201.515408-4-alessandro.zini@siemens.com>
In-Reply-To: <20261204151201.515408-1-alessandro.zini@siemens.com>
References: <20261204151201.515408-1-alessandro.zini@siemens.com>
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

From: Andrej Valek <andrej.v@skyrain.eu>

Add display timing and panel descriptor for the Techshine TS-P0700031A
LCD panel.
Register the panel in the of_device_id table with the compatible string
"techshine,ts-p0700031a".

The panel datasheet has no interface timing table: it refers to its
HX8282-A01 driver IC. The timing here is the HV-mode timing of other
1024x600 modules built on the same controller, with the back porches
not counting the sync pulse: default mode 1344 x 635 instead of
1345 x 636.

Signed-off-by: Andrej Valek <andrej.v@skyrain.eu>
Signed-off-by: Alessandro Zini <alessandro.zini@siemens.com>
---
 drivers/gpu/drm/panel/panel-simple.c | 33 ++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-simple.c b/drivers/gpu/drm/panel/panel-simple.c
index fe93f59c1d8ee..26f02b3f4d63e 100644
--- a/drivers/gpu/drm/panel/panel-simple.c
+++ b/drivers/gpu/drm/panel/panel-simple.c
@@ -4809,6 +4809,36 @@ static const struct panel_desc tsd_tst043015cmhx = {
 	.bus_flags = DRM_BUS_FLAG_DE_HIGH | DRM_BUS_FLAG_PIXDATA_SAMPLE_NEGEDGE,
 };
 
+static const struct display_timing techshine_ts_p0700031a_timing = {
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
+static const struct panel_desc techshine_ts_p0700031a = {
+	.timings = &techshine_ts_p0700031a_timing,
+	.num_timings = 1,
+	.bpc = 8,
+	.size = {
+		.width = 154,
+		.height = 90,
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
 static const struct drm_display_mode tfc_s9700rtwv43tr_01b_mode = {
 	.clock = 30000,
 	.hdisplay = 800,
@@ -6161,6 +6191,9 @@ static const struct of_device_id platform_of_match[] = {
 	}, {
 		.compatible = "team-source-display,tst043015cmhx",
 		.data = &tsd_tst043015cmhx,
+	}, {
+		.compatible = "techshine,ts-p0700031a",
+		.data = &techshine_ts_p0700031a,
 	}, {
 		.compatible = "tfc,s9700rtwv43tr-01b",
 		.data = &tfc_s9700rtwv43tr_01b,
-- 
2.56.1

