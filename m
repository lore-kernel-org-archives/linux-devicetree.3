Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796331960;
	b=rXCJtIvb2kxlODCoxeRwuKLtYwqGrKT85rgtxlqxdSIofAf6pxEA1bMrPBDLwJEAOqsW
	 eFoaV5wuyg5Aq2+uz4UKxhD6hqoDWkJMrgPovSKG8LjpYr6buLne1xMJ2iq52vR0BZyn8
	 pQ2vPDQC/yFE6EGkvlOZOvIDiiO1P94u5/to46mPapqEEO+n73ZbmJNRZNM/kkZzlvU1Q
	 u81NxhPV3VMmXP3RjhO/uNmLAVYmQpz3YwpgJfdfRu5Gdi1zRfHJvd8UWVtJekksFBlLu
	 pvbu7FrbHAqhZj2zfFzU5v1eDAzpu44T6P50R5CbSSSnHMvl7Mqg3ZUGqVOz4Xkzumw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331960;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=p1Z2GGZ6L1g5fBQe2RGu9Xy5/JlZMusXwk6EcrzNxl0=;
	b=DfgQVRaYYJPaflcP9iMTLa6CoCx/G9imG7k+V9/G/a8mnjGcxEbCggCY/TTkeYMpRTeZ
	 Reh20uPJqLABBypTmDXDIpsMW1stX8WnDXUPjMFG1MfeJtP7y64tIYF+YvrZhie/bg7gt
	 peQZDz0vnRqPYhkyg5fgoLpNo9ZP0rrpl0om+Eqdj6hP0ZqYVUetWYz7MIVBkQEADUK/f
	 AeMmFxDauXk9NKAGrCgxlKPHdsiUxXb7yN3zbhh1jq5yqPXz8mnDfCmYlf/a1ibA/nxbH
	 RRYUsxQTxKMjvwHUjyhrFkNcjrZki+XBe4IryLle6pxcLdcPc42VJObD/dWMKk7+G6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=sBsZ2BnU;
	arc=none smtp.remote-ip=185.136.64.225
Received: from mta-64-225.siemens.flowmailer.net (mta-64-225.siemens.flowmailer.net [185.136.64.225])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F27606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 21:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2F27606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=sBsZ2BnU
Received: by mta-64-225.siemens.flowmailer.net with ESMTPSA id 20261203210557a620cbcbc10002072d
        for <devicetree@vger.kernel.org>;
        Thu, 03 Dec 2026 22:05:58 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alessandro.zini@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=p1Z2GGZ6L1g5fBQe2RGu9Xy5/JlZMusXwk6EcrzNxl0=;
 b=sBsZ2BnUgXbQYhPLoNnvmPyObh4B+9SekWoQ13XJuOHd61lsw76ptaJOg2dxiahwif1FGS
 W9+YR8aixfwPImZrGIejXZTasSjav+hkINo8Si/Jx7KflzRMQbGqLzo7XmqBy4T6NGAzOqMz
 xWl8ct+Df5UXcvwGkbrHs1UoIz/gTX/KBG/NNQQnSP1VM4XXXSqPzi/pCvzEVnh71eRv6z1f
 VotFa2q8ltbVxMVS7W2C/FGM7+54HqTXTXHSR0AKH8Drrpp6XQfigKzbCDG1rWlCb/0IRIj+
 +EqznA+hPNGluhf8FRDqM5GUG0QqHnbXKAlHF7gIYWgCFnaf8ooy9gyQ==;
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
Subject: [PATCH v2 3/3] drm/panel: simple: Add support for Goworld ILI6150H6 panel
Date: Thu,  3 Dec 2026 22:05:45 +0100
Message-ID: <20261203210545.668975-4-alessandro.zini@siemens.com>
In-Reply-To: <20261203210545.668975-1-alessandro.zini@siemens.com>
References: <20261203210545.668975-1-alessandro.zini@siemens.com>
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

Add display timing and panel descriptor for the Goworld ILI6150H6 LCD
panel.
Register the panel in the of_device_id table with the compatible string
"goworld,ili6150h6".

Signed-off-by: Wang Yang <yang.wang-wy@siemens.com>
Signed-off-by: Alessandro Zini <alessandro.zini@siemens.com>
---
 drivers/gpu/drm/panel/panel-simple.c | 33 ++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-simple.c b/drivers/gpu/drm/panel/panel-simple.c
index 33d954f3ee289..6d8c166d1150f 100644
--- a/drivers/gpu/drm/panel/panel-simple.c
+++ b/drivers/gpu/drm/panel/panel-simple.c
@@ -2543,6 +2543,36 @@ static const struct panel_desc giantplus_gpm940b0 = {
 	.bus_flags = DRM_BUS_FLAG_DE_HIGH | DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE,
 };
 
+static const struct display_timing goworld_ili6150h6_timing = {
+	.pixelclock = { 44900000, 51200000, 63000000 },
+	.hactive = { 1024, 1024, 1024 },
+	.hfront_porch = { 16, 160, 216 },
+	.hback_porch = { 160, 160, 160 },
+	.hsync_len = { 1, 1, 140 },
+	.vactive = { 600, 600, 600 },
+	.vfront_porch = { 1, 12, 127 },
+	.vback_porch = { 23, 23, 23 },
+	.vsync_len = { 1, 3, 20 },
+	.flags = DISPLAY_FLAGS_DE_HIGH,
+};
+
+static const struct panel_desc goworld_ili6150h6 = {
+	.timings = &goworld_ili6150h6_timing,
+	.num_timings = 1,
+	.bpc = 8,
+	.size = {
+		.width = 154,
+		.height = 85,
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
@@ -5921,6 +5951,9 @@ static const struct of_device_id platform_of_match[] = {
 	}, {
 		.compatible = "giantplus,gpm940b0",
 		.data = &giantplus_gpm940b0,
+	}, {
+		.compatible = "goworld,ili6150h6",
+		.data = &goworld_ili6150h6,
 	}, {
 		.compatible = "hannstar,hsd070pww1",
 		.data = &hannstar_hsd070pww1,
-- 
2.56.1

