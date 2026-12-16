Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436231;
	b=QTYbbMt0t2adQEKcPinuQqIp+ixybf3POpV+Md4n0eNpFDZaRTQw68OLE2Gr3JqOp4Hq
	 2iF45st5GqYFPcBhGr4WcKGQH+/68xc8KwG2FJTj8OK7BvM+2mdlpQAw3JE7t8rEkxw1w
	 BwPkIvYTtO+uHy76AwKCDJ0KNqBoAgnZTCiE1U5u1metu3bwaJ9epoq7eV5Kkm8sCT6Ia
	 sXrkps4wokx5ekQRExw8f3cLlRV4AF6SknwMqLYVHRpZ4lA8Mg6Zr6q6e7EvvzDtxrG9l
	 +T+hhZuMXqtrbgEKDX2WGunpjU+rzHe4dmSwINlFdnXtwaIFUeJjLwFyC96H1uT7OFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LYuOJTtauctG5i82XYjL605dOVEGNfGoEWLQO13pvmM=;
	b=DqFhqs/n0WMrK/MWxYuwGsUjWV+augBEQKTolFyIW6WnXwQNFs1ByRaZSEXQ9pvsviYE
	 1y5akyco453EMij2OZy/oe8EhxDmCYa/vPyCmRlsSLkz0zKQndewpizBgcM3YlCA/GTwg
	 ij+GfCHunIgtj6rKK9AVEiptuTGniJGpc3t5GybiZWh1s1gm1FzCRJgYWjlG6Kn2klKpQ
	 7E4ZNEss+F2whf1f+Cs/JWGvoeH2in3ZCndNqr2afo/CU61vVhY2GaXsElCRmsAksgrxO
	 30S54y7gou8JMm4o9dAr9Tb5wofEefeq7dq7+bIsPtDd+8PHWay9g1LwTDtFtrccu2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jm9cahDa;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D28606A6B5
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D28606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jm9cahDa
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c39dfe8f97so2123945e87.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436228; x=1798041028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LYuOJTtauctG5i82XYjL605dOVEGNfGoEWLQO13pvmM=;
        b=jm9cahDaKL9f1M6NTDOuNivhA9gbBIsUKH+/oWtsj+YGfBRN4lQx/uLGOwiRGSPntw
         O86cpneydMF8dQqqoiqNEJ71giIa0JLnp9sft4ICL6Kbh4nZ5VajMq9i5N+Wwiu5YRxA
         OoCUTjtvtCWV3TbnI/oiLqzQjcvyEGnZYtCEEyUGLssa+THUR9fwPHbzNdGsx5ZFpqha
         xeLAnN+N8MR6CzTSWrBpCiWBRCu87reU0VYZXXXRl5irtk36osgfU8igRNc/0Ol9MYUS
         akZTy7SODbMj7k1/jwd23AAMSb3bNU4z05t90VzukECETgq1hhoq6RiliA8aIN0KglF6
         2IGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436228; x=1798041028;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LYuOJTtauctG5i82XYjL605dOVEGNfGoEWLQO13pvmM=;
        b=rPW45tonFPEoXdg9LLVAnMcYC6S9fSFkzRJwKA++vpMAtD5iUtR1+CjOiKvE5r7eHr
         YH+n5WMnMgz2S1EyBxuN+r3iXR6rovQddk3bEobyB4LQgNGIkOA/G4fvn05XXb0mJsE/
         YVQbJ2v55sxkbayF4vfBIbnkxR05ILh1AzupkVus8UPEKkbb2YoTuohqYvDxq/6Jf/ij
         ccxBhXQulPAOlUw1TjvN/LPobToaoVY9lAJHxhhzuOuxIFEbzbBN6RFfydMbDyo7TL8q
         YuURPgNo7VCfV3dK4RssHvqjB+N3hvN/8Z50oOVnyqNAbZPJiFzOpA7hTCo+goCy40Eo
         KTHg==
X-Forwarded-Encrypted: i=1; AL+hErHVGBYe0ckry3Leg6pfrDgWlM7xFfvFHVG16g66GcT2ZvjGPKSLgPgtLCRJHU/8C6epbNPmYUwQ7g/I@vger.kernel.org
X-Gm-Message-State: AB4q+uHWnHXxHgt265SOKxMM02MczclJsL+m1jZ/6lCmtpR/rzNWN9bn
	WfYIB9Z/xfORzh8Bz5rCamdFxQXIT/FwRIntYyOgDBdxmoFbCOu9/eHt
X-Gm-Gg: AZFdTZfKG4t3YLvApsuNw3OA7PlWwCYl0dqi55LeezERI80dQ5HaArVP9gQ5bHDfruL
	nc3WTiL6Wop7MsVv5kDPrqP+ED+AhxH4ZOB/0kvOti7RcNDdDZxwKkJW3Kw1d3x8h14/RIEyxkL
	owrjRpSrkN1xiOIzy/bNVmhhCJQDwn5TUY8CsTtzZFrD3lKMuq+Wg0q3NhXx3yizzQkrwUIU3p2
	vKtID6BKmFoiZb/kVUKcZkCt2csyclSM/iN8E2JTer5NM4G3EUplv7yaJTUf6+rr4X4LsQMHvMM
	JDzAZmYg6fSGW2tsZ2EhfVVFSmrbQef3JCQgmG3vK7Rwf17jjuwZQuujWd9/ImyKvkC5YSboG1D
	LOeWfTbY+4mxOutSwc283jN9Oo4DrR48SfV+rXP1cF86eAt09VW1E75FP76frB9gpr/Wr8bvAry
	1/PALYT1lqcZ4jeGt/GvCpSFE17PNnElUxYBO7rlQ2XZCR4j6MFzd5PFaNTwugapR4Yr36jcD3t
	WMJUdUxhuzI2p+nTrvTn9QyvItAT+FFI7lz9uABAtKhaUW3uMWE5TpsvGyCvgnWn69Hysqv+/O1
	pi4oqHJlaIY9aYs2qdU925Lxnd4S7hHFkxQlKQRzbN5yFHAMsY6+vDSdXvNx7IVGh2kf+E2Tfz8
	RI1bQDpwkqzoQFVPWjw9pxV8MYEWHjYk=
X-Received: by 2002:a05:6512:10d6:b0:5c3:9ff0:cf73 with SMTP id 2adb3069b0e04-5c54dd1d5d5mr999534e87.20.1797436228293;
        Wed, 16 Dec 2026 07:50:28 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c555607d5asm75285e87.73.2026.12.16.07.50.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:50:27 -0800 (PST)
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
Subject: [PATCH v11 05/13] drm/panel: panel-lg-lh400wv3: Convert to mipi_dbi_write_seq_multi()
Date: Wed, 16 Dec 2026 17:49:48 +0200
Message-ID: <20261216154956.405944-6-clamor95@gmail.com>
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

Switch from the internal panel command-sending macro to a generic one to
improve code reuse.

Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/gpu/drm/panel/panel-lg-lh400wv3.c | 91 ++++++++++-------------
 1 file changed, 40 insertions(+), 51 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-lg-lh400wv3.c b/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
index 6fe9654a7c3e8..f2dad3a6a2b7e 100644
--- a/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
+++ b/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
@@ -34,19 +34,6 @@ static inline struct lg_lh400wv3 *to_lg_lh400wv3(struct drm_panel *panel)
 	return container_of(panel, struct lg_lh400wv3, panel);
 }
 
-#define panel_dbi_command(priv, cmd, seq...) \
-({ \
-	const u8 d[] = { seq }; \
-	struct drm_panel *panel = &(priv)->panel; \
-	struct mipi_dbi_device *dbidev = (priv)->dbidev; \
-	struct device *dev = panel->dev; \
-	int ret; \
-	ret = mipi_dbi_command_stackbuf((dbidev)->dbi, cmd, d, ARRAY_SIZE(d)); \
-	if (ret) \
-		dev_err_ratelimited(dev, "error %d when sending command %#02x\n", ret, cmd); \
-	ret; \
-})
-
 static int lg_lh400wv3_prepare(struct drm_panel *panel)
 {
 	struct lg_lh400wv3 *priv = to_lg_lh400wv3(panel);
@@ -73,57 +60,59 @@ static int lg_lh400wv3_prepare(struct drm_panel *panel)
 static int lg_lh400wv3_enable(struct drm_panel *panel)
 {
 	struct lg_lh400wv3 *priv = to_lg_lh400wv3(panel);
-
-	panel_dbi_command(priv, MIPI_DCS_EXIT_INVERT_MODE);
-	panel_dbi_command(priv, MIPI_DCS_SET_TEAR_ON);
-
-	panel_dbi_command(priv, MIPI_DCS_SET_PIXEL_FORMAT, MIPI_DCS_PIXEL_FMT_24BIT |
-			  MIPI_DCS_PIXEL_FMT_24BIT << 4);
-
-	panel_dbi_command(priv, 0xb2, 0x00, 0xc8);
-	panel_dbi_command(priv, 0xb3, 0x00);
-	panel_dbi_command(priv, 0xb4, 0x04);
-	panel_dbi_command(priv, 0xb5, 0x42, 0x10, 0x10, 0x00, 0x20);
-	panel_dbi_command(priv, 0xb6, 0x0b, 0x0f, 0x3c, 0x13, 0x13, 0xe8);
-	panel_dbi_command(priv, 0xb7, 0x4c, 0x06, 0x0c, 0x00, 0x00);
-
-	panel_dbi_command(priv, 0xc0, 0x01, 0x11);
-	panel_dbi_command(priv, 0xc3, 0x07, 0x03, 0x04, 0x04, 0x04);
-	panel_dbi_command(priv, 0xc4, 0x12, 0x24, 0x18, 0x18, 0x02, 0x49);
-	panel_dbi_command(priv, 0xc5, 0x65);
-	panel_dbi_command(priv, 0xc6, 0x41, 0x63);
-
-	panel_dbi_command(priv, 0xd0, 0x00, 0x46, 0x74, 0x32, 0x1d, 0x03, 0x51, 0x15, 0x04);
-	panel_dbi_command(priv, 0xd1, 0x00, 0x46, 0x74, 0x32, 0x1d, 0x03, 0x51, 0x15, 0x04);
-	panel_dbi_command(priv, 0xd2, 0x00, 0x46, 0x74, 0x32, 0x1f, 0x03, 0x51, 0x15, 0x04);
-	panel_dbi_command(priv, 0xd3, 0x00, 0x46, 0x74, 0x32, 0x1f, 0x03, 0x51, 0x15, 0x04);
-	panel_dbi_command(priv, 0xd4, 0x01, 0x46, 0x74, 0x25, 0x00, 0x03, 0x51, 0x15, 0x04);
-	panel_dbi_command(priv, 0xd5, 0x01, 0x46, 0x74, 0x25, 0x00, 0x03, 0x51, 0x15, 0x04);
-
-	panel_dbi_command(priv, MIPI_DCS_SET_COLUMN_ADDRESS, 0x00, 0x00, 0x01, 0xdf);
-	panel_dbi_command(priv, MIPI_DCS_SET_PAGE_ADDRESS, 0x00, 0x00, 0x03, 0x1f);
-
-	panel_dbi_command(priv, MIPI_DCS_EXIT_SLEEP_MODE);
+	struct mipi_dbi_multi_context ctx = { .dbidev = priv->dbidev };
+
+	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_EXIT_INVERT_MODE);
+	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_SET_TEAR_ON);
+
+	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_SET_PIXEL_FORMAT, MIPI_DCS_PIXEL_FMT_24BIT |
+				 MIPI_DCS_PIXEL_FMT_24BIT << 4);
+
+	mipi_dbi_write_seq_multi(&ctx, 0xb2, 0x00, 0xc8);
+	mipi_dbi_write_seq_multi(&ctx, 0xb3, 0x00);
+	mipi_dbi_write_seq_multi(&ctx, 0xb4, 0x04);
+	mipi_dbi_write_seq_multi(&ctx, 0xb5, 0x42, 0x10, 0x10, 0x00, 0x20);
+	mipi_dbi_write_seq_multi(&ctx, 0xb6, 0x0b, 0x0f, 0x3c, 0x13, 0x13, 0xe8);
+	mipi_dbi_write_seq_multi(&ctx, 0xb7, 0x4c, 0x06, 0x0c, 0x00, 0x00);
+
+	mipi_dbi_write_seq_multi(&ctx, 0xc0, 0x01, 0x11);
+	mipi_dbi_write_seq_multi(&ctx, 0xc3, 0x07, 0x03, 0x04, 0x04, 0x04);
+	mipi_dbi_write_seq_multi(&ctx, 0xc4, 0x12, 0x24, 0x18, 0x18, 0x02, 0x49);
+	mipi_dbi_write_seq_multi(&ctx, 0xc5, 0x65);
+	mipi_dbi_write_seq_multi(&ctx, 0xc6, 0x41, 0x63);
+
+	mipi_dbi_write_seq_multi(&ctx, 0xd0, 0x00, 0x46, 0x74, 0x32, 0x1d, 0x03, 0x51, 0x15, 0x04);
+	mipi_dbi_write_seq_multi(&ctx, 0xd1, 0x00, 0x46, 0x74, 0x32, 0x1d, 0x03, 0x51, 0x15, 0x04);
+	mipi_dbi_write_seq_multi(&ctx, 0xd2, 0x00, 0x46, 0x74, 0x32, 0x1f, 0x03, 0x51, 0x15, 0x04);
+	mipi_dbi_write_seq_multi(&ctx, 0xd3, 0x00, 0x46, 0x74, 0x32, 0x1f, 0x03, 0x51, 0x15, 0x04);
+	mipi_dbi_write_seq_multi(&ctx, 0xd4, 0x01, 0x46, 0x74, 0x25, 0x00, 0x03, 0x51, 0x15, 0x04);
+	mipi_dbi_write_seq_multi(&ctx, 0xd5, 0x01, 0x46, 0x74, 0x25, 0x00, 0x03, 0x51, 0x15, 0x04);
+
+	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_SET_COLUMN_ADDRESS, 0x00, 0x00, 0x01, 0xdf);
+	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_SET_PAGE_ADDRESS, 0x00, 0x00, 0x03, 0x1f);
+
+	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_EXIT_SLEEP_MODE);
 	msleep(120);
 
-	panel_dbi_command(priv, MIPI_DCS_WRITE_MEMORY_START);
-	panel_dbi_command(priv, MIPI_DCS_SET_DISPLAY_ON);
+	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_WRITE_MEMORY_START);
+	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_SET_DISPLAY_ON);
 
-	return 0;
+	return ctx.accum_err;
 }
 
 static int lg_lh400wv3_disable(struct drm_panel *panel)
 {
 	struct lg_lh400wv3 *priv = to_lg_lh400wv3(panel);
+	struct mipi_dbi_multi_context ctx = { .dbidev = priv->dbidev };
 
-	panel_dbi_command(priv, MIPI_DCS_SET_DISPLAY_OFF);
-	panel_dbi_command(priv, MIPI_DCS_ENTER_SLEEP_MODE);
+	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_SET_DISPLAY_OFF);
+	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_ENTER_SLEEP_MODE);
 	msleep(150);
 
-	panel_dbi_command(priv, 0xc1, 0x01);
+	mipi_dbi_write_seq_multi(&ctx, 0xc1, 0x01);
 	usleep_range(10000, 11000);
 
-	return 0;
+	return ctx.accum_err;
 }
 
 static int lg_lh400wv3_unprepare(struct drm_panel *panel)
-- 
2.53.0

