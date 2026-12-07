Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634187;
	b=w+DXgt5+97UOK+IU/yD3EQjF5FpNU4ZXGUNR+LRjWz28TqOLh0t0xe4QJPl002QEyTaj
	 MK/6fMlb4Su6TnEnQZPmRyoUvffx0SqdaDMopHdnrWNwxPibFPykmDb20jn/OievJyDSv
	 osfdd6GlUWwKEeu4SMKgEcbQvGS7z4cSyNhkjCJTquMANrWCXFcFleCzKvqD1s1mBqbXq
	 zcAQ03yVqZFO0vW9t+5Hwre2m/jzAJMqjNlxl+1NiZwycsUdIfxl/k2rm3Ltz6iUH+UBD
	 gvsbEEf6Isx1CO8c5YXVNJ8Mnx6a3b579jnS68vcQaWG1li+3SXnQGderTB6pqBo/wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UhndqSZDKw2NNLvW+wK68Tz1HwiOOmfOeQBCMhAJylc=;
	b=CN9LFCEIBaCQ6keKMDsFc755JzejnF7/3zXKtyLScr7qQrDlqEkVqHpeWWin6vpnppo6
	 /sZTFfYpX5tD1AFtWX8fKOPB+1d56SfixsBfRTvmFdM3N3P1mdrcFQhE4xwTeK9NvMIne
	 T2AhZrvtapDVdOdb1Y11YfvnHOSUtC1xlV9wdTpF4KsNLvbNL0LV+cG5fG6Yj+QH+ljV1
	 bcYs7CjQrAnE56iWwpO9+v+T59eYCCPK8T3MmgaBWiBEAf+rUsqrX0h1xVpDGl76WBmCD
	 VP/gnUPC8VsgWGSolfbcaFQqvexBv0z/oQLnWqo7fP87ms14QySTABELaEeljTHxcoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytesatwork.ch;
	spf=pass smtp.mailfrom=bytesatwork.ch;
	dkim=pass header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GoLKHs8d;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F293606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F293606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GoLKHs8d
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1852143f8f.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 01:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796634186; x=1797238986; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UhndqSZDKw2NNLvW+wK68Tz1HwiOOmfOeQBCMhAJylc=;
        b=GoLKHs8dBT4Ib1/Jqzbly6s19TxwGZOn6Y5YVpRCpEcnexuWnDh2n4wEdd8PXi1kOB
         o4inUitfKA7qfcrPDI5Joa8GiUgRLAYXTtoFTXVGUpyaRc1oKqIcfcc49uOFjC/Q3G/F
         QIehBlzarxBsqpaUO2aEOQqswMw3TnZPkuBs7pr7Gy6Ba9u2fi/Hm15AW/FpC+S2h4p6
         rNLtD6NSkK7glgWzh1SFoORK8N4DO04tJ+dtYO2lrir7hP2PJP+cum8uvXMp18Ae9ZLZ
         SG9W/sCPOaevbcK52s3BZ0psWIkFppyo85wVIwYsAkuJrovLpOuIWITq9Zl/m5MK/b7J
         VxuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634186; x=1797238986;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UhndqSZDKw2NNLvW+wK68Tz1HwiOOmfOeQBCMhAJylc=;
        b=A5cjCHOWlTG/IKJDyTdGVwNgU8RHXtXDZXjh80/1deSB6dMAdAN7s6RHtRwewyx1BI
         zHF0MLwt6oDCxaJxTIMdwkZp2EnHUU2MowkEJK2uAPCpIITy00cv4VGurB8UZqpzlMFK
         tsKAnpBYuVfis5HT64bnRp0PnJOAZXfafq5+Nyb6K0Vd8CvfAgFzXqTl3hqok2z4WP8L
         saha9X2FXZ0n5mf+o46CcMY8OUe2KrJiMuRxN1MMUonJSiX5MFbCaYHTWMp7C7rkdh+c
         XBMbrjq/lG6C91pyMavQJdHM05EB18EQXrnxn+xE5XTpQfUK28Ss3SvLfKonvvkgHP6D
         IR6A==
X-Forwarded-Encrypted: i=1; AL+hErGTINdRt+mPOkvTukopiWXiOQeeINk5GG3ipDjjHl0mUJHTp+O35yh5lcWkTQH8TlZNtxLFnJalBA23@vger.kernel.org
X-Gm-Message-State: AB4q+uHmFLqLz13PGRYgwJaPMqZQ07mgDkL7jzvdv+Fvbywn5rSVTL9p
	g46OUFpRLfKesLLsgpcFNGxonhEoieuymJKE3mXaeONbG+SamY8sZc2Z0ObbSuDUQQc=
X-Gm-Gg: AZFdTZfYATRP+zQDrBJn5QpcSAFRARPe8HE+ZHjXe74HT0ORE+XZNxtyVomykJKp34U
	aI1tBJ4Mq3YB6Bpo7QCvzPnSRXAdn/Ku8r6UK3Hk/EB3OYRkopiCPWV45Gqta7N9p7CaleLaftu
	40E2PlOdaxLdYSzXq+4Mi5twx4LJ20oSEipsk7E5GpKwL7rqE0ob+g0cfCckvgpFvVDGr6PbyhX
	wTdu9CarYJTRkG13GDLE8ktNbxARR9tCYZIz4ApJKUyg3HLoWRtwpAuwUqOBNIqlLViQ/vlNB4h
	QhgNujQDX6Z0M2DNN4f4Jlr/8D1TAkAu5r9Yhy9ToD43k3qct8UEdhEtL78ZCJWVD5BiolI1MKw
	x05lDOVuvQtG263/JyNY6Y4mK0ANvS11P3WhyXSgi5YTuE0oUy45Z/DrAy1RJJejhbEp0eDBJFs
	VzirkgqPLzRYPy/sbURBG8ixVfFi8WX0K6Mgbry7zRuzBimtOTUXDQFGRb1Ds76JHeCe5xEeImP
	MFkW+2oPMKDK+diSDxCxoyi87Z7c+AxqmY2A/tqkh/Vjg3oWjhX9PcCNiES8fg3Hj8UmF/KRhkV
	h6CQUWlAGGVjrXZQNFkiYeWsH0cP4M/Hxj6WhonWiIOvY2uikzFuXhpYVUEcBOq4FwVGSk6WAG4
	h+4wSsF7qHQ==
X-Received: by 2002:a05:6000:2893:b0:48e:20ed:d5e7 with SMTP id ffacd0b85a97d-4d1e9b20967mr19400867f8f.34.1796634186011;
        Mon, 07 Dec 2026 01:03:06 -0800 (PST)
Received: from frobdeb.bytesatwork.ch (162.40.150.83.ftth.as8758.net. [83.150.40.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41e06sm22654124f8f.24.2026.12.07.01.03.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:03:05 -0800 (PST)
From: Frank Obergfell <frank.obergfell@bytesatwork.ch>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	=?UTF-8?q?Stephan=20D=C3=BCnner?= <stephan.duenner@bytesatwork.ch>,
	Frank Obergfell <frank.obergfell@bytesatwork.ch>
Subject: [PATCH 2/2] drm/panel: simple: Add Youritech ET050WV05 panel
Date: Mon,  7 Dec 2026 10:02:42 +0100
Message-ID: <20261207090242.410114-3-frank.obergfell@bytesatwork.ch>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207090242.410114-1-frank.obergfell@bytesatwork.ch>
References: <20261207090242.410114-1-frank.obergfell@bytesatwork.ch>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Stephan Dünner <stephan.duenner@bytesatwork.ch>

Add Youritech ET050WV05 5" WVGA (800x480) LVDS TFT LCD panel.

Signed-off-by: Stephan Dünner <stephan.duenner@bytesatwork.ch>
Signed-off-by: Frank Obergfell <frank.obergfell@bytesatwork.ch>
---
 drivers/gpu/drm/panel/panel-simple.c | 30 ++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-simple.c b/drivers/gpu/drm/panel/panel-simple.c
index fe93f59c1d8e..1fd2ed3fc7c3 100644
--- a/drivers/gpu/drm/panel/panel-simple.c
+++ b/drivers/gpu/drm/panel/panel-simple.c
@@ -5666,6 +5666,33 @@ static const struct panel_desc mchp_ac69t88a = {
 	},
 	.bus_flags = DRM_BUS_FLAG_DE_HIGH,
 	.bus_format = MEDIA_BUS_FMT_RGB888_1X7X4_JEIDA,
+};
+
+static const struct drm_display_mode youritech_et050wv05_ct_mode = {
+	.clock = 25000,
+	.hdisplay = 800,
+	.hsync_start = 800 + 8,
+	.hsync_end = 800 + 8 + 8,
+	.htotal = 800 + 8 + 8 + 4,
+	.vdisplay = 480,
+	.vsync_start = 480 + 8,
+	.vsync_end = 480 + 8 + 8,
+	.vtotal = 480 + 8 + 8 + 4,
+};
+
+static const struct panel_desc youritech_et050wv05_ct = {
+	.modes = &youritech_et050wv05_ct_mode,
+	.bpc = 8,
+	.num_modes = 1,
+	.size = {
+		.width = 108,
+		.height = 64,
+	},
+	.delay = {
+		.prepare = 50,
+		.disable = 50,
+	},
+	.bus_format = MEDIA_BUS_FMT_RGB888_1X7X4_SPWG,
 	.connector_type = DRM_MODE_CONNECTOR_LVDS,
 };
 
@@ -6284,6 +6311,9 @@ static const struct of_device_id platform_of_match[] = {
 	}, {
 		.compatible = "microchip,ac69t88a",
 		.data = &mchp_ac69t88a,
+	}, {
+		.compatible = "youritech,et050wv05",
+		.data = &youritech_et050wv05_ct,
 	}, {
 		/* Must be the last entry */
 		.compatible = "panel-dpi",
-- 
2.47.3

