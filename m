Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575832;
	b=xSFeMp3yHd98kFS2eq6yEKrG/n3Ibpw8eEgMjjfGVHP3aY4ZulQ8zihFSlI9DaCoXVNh
	 2KPDQiD34wb3UryXrQYflliL6GsTg2uCNMQT/CsJdar+TNnWob292vww2gPTon7Y4nLaR
	 pa/2RjIPQOgwKEXYSvrcNnH7H/bOR53nBbTUuMHSpi1ZD+ncG0AXynkxScIwajPOI//ZL
	 KAP6N5j0adW701h9CvHHCqbgwBufM/gyvrM4P/bHYqTs0kPXJnlgA5ykyC59jJhSa3RPG
	 7tzi2TALrbiH5KoQ2YRr2JlNS7LPJrQ8UQGyP8wB9Ydw/yE0/mHjJDGw/zD/j1zpxxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5sMrpb7kcLV5k+/ZHZdCmdVLyhUi7OYj6Om/h8i8Lp4=;
	b=GsjNSVWC+k9xs7M+mnMGGRPV3VIPKfM0P4MYDvDyrrTmbd4WU77QjJwVodo3K5RnqT84
	 jMx14Mc2n2/wAMTpXHq1eZ1MjaO8YIH+WfqALd+Q08JAheeKsPIa6CPnnhURIFcZ3KaG5
	 KqTm7Vo4A3B7X0llQRUxNXRPcsTqACra+10MY5eBaMP9toK0qi4skMtoESUJdQKY2tALj
	 R15Hb75p3Gl8iCdI/uiQjQ/r62FMRya3w9REnpjbREhUar49uUhWoU++U+8qjm8kH6ttI
	 +6FlSnViFyKof6r8V9ZKH6hALMmFOcfbqlJgKtkfs32mY51IQgG+3+umi6e5WMUbsbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oONr4uQq;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1526E60A261E
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 20:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1526E60A261E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oONr4uQq
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-56226c4b58aso32785801cf.2
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575831; x=1799180631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5sMrpb7kcLV5k+/ZHZdCmdVLyhUi7OYj6Om/h8i8Lp4=;
        b=oONr4uQqfYZVy4d7GR5gGfT78NmeLxDyKhkvEeNSHyzrdffmdMra/TFdH9r/G7hrNI
         hmby7HnVIwGSlLEKVp6AntTjn14IiK+Spf7TFWmJBQhKE9J+HDh7dR/TBIngIQ6NrIPJ
         vyhkcGFwwl5jzuc+p4NL/lDziolpTjJH+/jPnI/BB3HFDVmxiVa16bsBHM5i6E08LxFb
         Ox6SigKXMsWlv/mWKJHetssRWgvXQf4R0wR+zvbwj2q+ekm/HUvygaMZaid+7+1SMTI9
         +5WWDuaeF0O6v7XPBfOq/ulFXQcGFUTfJ5sJBgHveo5DvvpuzxD3UxNbuNVWFcSCAybB
         I6zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575831; x=1799180631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5sMrpb7kcLV5k+/ZHZdCmdVLyhUi7OYj6Om/h8i8Lp4=;
        b=wA6nW4iVz33v9/0IEJ1QZJkPXXtnOC+IvUbsrnOKWOdkslBdPz0iZ8iLHv2nMupzaP
         3u9LxGQdO8USFBBzIUJ0tUGEkkh/4GB6AVV1mt4fSyAxyd6kpVsbYK6T+cuIjRmd4O1w
         JffezIUJJUsQ3wQzAqN1HmbUs4m6YqtDQGQmCfEI1KAP7knCtdxQ5vBX99gCBd+2s9tP
         n1aBOeaI7z4Io5bEOr/mqbY7eA7zJ+dP6i+6PQ5Fpe/yHTjCNdAAhzYTDVSys5XF30p5
         tCcFt89Nk09p2djwa08MegxVudwdCzdSiI69CqRcm3aFWzFzBaa0getSORrTy9r7DjQw
         7z5w==
X-Forwarded-Encrypted: i=1; AL+hErEHGcyXxKIfi0pPHTeRt2rOq4/VfZvHOPWjGX+HUbgM3oajMNgcBmYBY4Is4o4hSP+abaVeVyXXIDwV@vger.kernel.org
X-Gm-Message-State: AB4q+uHTwHrFCRTCWOqeVgy76W24NhCqwZRUhz9MXGi8VDQafGSsrty+
	OLEpxLVZsWC2gm0ShN5b4m54OVaNSbk4dlMmpxcEZfYgFJCVqHYdo2ch
X-Gm-Gg: AZFdTZcytD379qX3yW6WRiBW2imo/+dxk6CkaDKl13sS3UIo05ufq9tpa//gi70NS+E
	MXdr57oKED6Us2pMRMcFxrFhf+/+BhNrtKAg+dJN1XgIO1TZxSSTq14SjvYEzbL95Wzt8YT1/N9
	2Ajn64s11lCN28PhB/YGmU+yYblawAYeSG2bQVIyGwUR/2cDVPuh9pXBAlUDznZD1ypj0EWUOhz
	Xl31UnIJAEFG6MkkxgpJ7DIhk1EqvGSk9pT9gVljY3lskWfe7zLaCl9XB84Sm0AA1XOGUY6PdXc
	Ih4TSSIcf3ihBhjnz49KZdVZ/ETsj8qesAFNZwvET/Ls3t8U5/aJrWu363j1Znv/Ptd3AfrVhuw
	84Ek57yhRLevEo69GFtJdJn1R4Mxvd06VmIjCO5tleINg4xGv0BxH8MGBGq0o57cELBojFwxqOo
	Jsp4PSZsRD0G1eUy/zT1cc1WiRE2OB/sRw8qqTpVu9YcjZhgLD6B52Higz6M1CajyZan421vsBY
	xok1Pzy4X1waYQR8ZYiJ4Pl7HO/1TY1Z5wh5R20cqBrVdaAyJSM6C76e+iWd5xyZpFbvIoIk2l3
	YXyYBydDyzonCpMtZ4e5HsBZipn9rFoUdLAlXufcIs/YEp+8sS4QRsKHBnklyu4dRVjMHFca13q
	JzOnlN7PGrMl9iUzimNi9ev0Q6frxrUJGRANIr7MuyDLqI62MEEUNcS//IN8q
X-Received: by 2002:ac8:5a03:0:b0:560:82f8:2a81 with SMTP id d75a77b69052e-5608f4e1933mr417237281cf.23.1798575831041;
        Tue, 29 Dec 2026 12:23:51 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:50 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	Arjun Talekar <arjun22talekar@gmail.com>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 10/12] watchdog: s3c2410_wdt: Add support for gs301 and gs401
Date: Tue, 29 Dec 2026 15:19:53 -0500
Message-ID: <20261229201955.731569-11-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229201955.731569-1-trijalsaha2012@gmail.com>
References: <20261229201955.731569-1-trijalsaha2012@gmail.com>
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

The watchdogs of Google Tensor G3 (GS301) and Google Tensor G4 (GS401) are
like the ones of gs101, but CLUSTER1_NONCPU_OUT is at 0x1520 instead of
0x1420 and CLUSTER1_NONCPU_INT_EN is at 0x1544 instead of 0x1444. Bit 4 in
the OUT register of each cluster enables the counter of that cluster.

Tested-by: Arjun Talekar <arjun22talekar@gmail.com> # Google Pixel 8, Tensor G3 (gs301)
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 drivers/watchdog/s3c2410_wdt.c | 37 +++++++++++++++++++++++++++++++++-
 1 file changed, 36 insertions(+), 1 deletion(-)

diff --git a/drivers/watchdog/s3c2410_wdt.c b/drivers/watchdog/s3c2410_wdt.c
index 7053963fb0ac..10221b469ec3 100644
--- a/drivers/watchdog/s3c2410_wdt.c
+++ b/drivers/watchdog/s3c2410_wdt.c
@@ -85,6 +85,10 @@
 #define GS_CLUSTER2_NONCPU_INT_EN		0x1644
 #define GS_RST_STAT_REG_OFFSET			0x3B44
 
+#define GS301_CLUSTER1_NONCPU_OUT		0x1520
+#define GS301_CLUSTER1_NONCPU_INT_EN		0x1544
+#define GS301_CLUSTER_CNT_EN_BIT			4
+
 #define EXYNOS990_CLUSTER2_NONCPU_OUT		0x1620
 #define EXYNOS990_CLUSTER2_NONCPU_INT_EN	0x1644
 #define EXYNOS990_CLUSTER2_WDTRESET_BIT		23
@@ -359,6 +363,32 @@ static const struct s3c2410_wdt_variant drv_data_gs101_cl1 = {
 		  QUIRK_HAS_DBGACK_BIT,
 };
 
+static const struct s3c2410_wdt_variant drv_data_gs301_cl0 = {
+	.mask_reset_reg = GS_CLUSTER0_NONCPU_INT_EN,
+	.mask_bit = 2,
+	.mask_reset_inv = true,
+	.rst_stat_reg = GS_RST_STAT_REG_OFFSET,
+	.rst_stat_bit = 0,
+	.cnt_en_reg = GS_CLUSTER0_NONCPU_OUT,
+	.cnt_en_bit = GS301_CLUSTER_CNT_EN_BIT,
+	.quirks = QUIRK_HAS_PMU_RST_STAT | QUIRK_HAS_PMU_MASK_RESET |
+		  QUIRK_HAS_PMU_CNT_EN | QUIRK_HAS_WTCLRINT_REG |
+		  QUIRK_HAS_DBGACK_BIT,
+};
+
+static const struct s3c2410_wdt_variant drv_data_gs301_cl1 = {
+	.mask_reset_reg = GS301_CLUSTER1_NONCPU_INT_EN,
+	.mask_bit = 2,
+	.mask_reset_inv = true,
+	.rst_stat_reg = GS_RST_STAT_REG_OFFSET,
+	.rst_stat_bit = 1,
+	.cnt_en_reg = GS301_CLUSTER1_NONCPU_OUT,
+	.cnt_en_bit = GS301_CLUSTER_CNT_EN_BIT,
+	.quirks = QUIRK_HAS_PMU_RST_STAT | QUIRK_HAS_PMU_MASK_RESET |
+		  QUIRK_HAS_PMU_CNT_EN | QUIRK_HAS_WTCLRINT_REG |
+		  QUIRK_HAS_DBGACK_BIT,
+};
+
 static const struct s3c2410_wdt_variant drv_data_exynosautov920_cl0 = {
 	.mask_reset_reg = EXYNOSAUTOV920_CLUSTER0_NONCPU_INT_EN,
 	.mask_bit = 2,
@@ -388,6 +418,8 @@ static const struct s3c2410_wdt_variant drv_data_exynosautov920_cl1 = {
 static const struct of_device_id s3c2410_wdt_match[] = {
 	{ .compatible = "google,gs101-wdt",
 	  .data = &drv_data_gs101_cl0 },
+	{ .compatible = "google,gs301-wdt",
+	  .data = &drv_data_gs301_cl0 },
 	{ .compatible = "samsung,s3c6410-wdt",
 	  .data = &drv_data_s3c6410 },
 	{ .compatible = "samsung,exynos5250-wdt",
@@ -720,10 +752,11 @@ s3c2410_get_wdt_drv_data(struct platform_device *pdev, struct s3c2410_wdt *wdt)
 			   platform_get_device_id(pdev)->driver_data;
 	}
 
-	/* Choose Exynos850/ExynosAutov9 driver data w.r.t. cluster index */
+	/* Choose the driver data by the cluster index */
 	if (variant == &drv_data_exynos850_cl0 ||
 	    variant == &drv_data_exynosautov9_cl0 ||
 	    variant == &drv_data_gs101_cl0 ||
+	    variant == &drv_data_gs301_cl0 ||
 	    variant == &drv_data_exynosautov920_cl0 ||
 	    variant == &drv_data_exynos990_cl0) {
 		u32 index;
@@ -744,6 +777,8 @@ s3c2410_get_wdt_drv_data(struct platform_device *pdev, struct s3c2410_wdt *wdt)
 				variant = &drv_data_exynosautov9_cl1;
 			else if (variant == &drv_data_gs101_cl0)
 				variant = &drv_data_gs101_cl1;
+			else if (variant == &drv_data_gs301_cl0)
+				variant = &drv_data_gs301_cl1;
 			else if (variant == &drv_data_exynosautov920_cl0)
 				variant = &drv_data_exynosautov920_cl1;
 			break;
-- 
2.98.0

