Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797031723;
	b=vam0kT1Hs+MluGHOw92UtZ/gFHY6MFBsNQHh6FpAO+kDRvBIC7mXXDjuuC0sRqhsBdIZ
	 fC2LPXokUMSlZ6yfFwXL//cAyBk+yvHk918P2Yyi7SU98fELDbzOLRVIVVsQnDBKQvCvO
	 XOOj9LSvGjsT0W9456agsHf0OgYEvPB7FpYJWx08L+ndJullokor30EPu9qpD7eIeg8Va
	 bqRrEEr/7WRNVE90J0jCEufPY89lAfI8FBVzfZL+OIoZuoXMKBI2dLd2y6fnlZ7O8iuAw
	 aoqPofBhDhanB9m7kmKmEP63w76SJBKpv9cxFYiKR/YT9XSxr+CW7KVX6cmQa29vjhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797031723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=faumaczE17pGP6olQ8VKBy6Kr7MH1RbbyMb+k0PylIM=;
	b=hFv8TJtOMouMnrMGRLHSY+W1YIAmIxgDByRjLEycZaeSTj+3RUIwodlOju/bWFvs831W
	 jXkxWbeMLQlDiN+bS+6QTe839oShliTrOaRo+cYOr4mXHh4NyUsrkV4xMGYTXw8khIV3j
	 8Njex11jfogBAtHeDPJd8NXF2VuOTW1t9k785GE96BZHj1QPqOP9p6pEmtOWbSYkij6YA
	 YzaCmu2174W/UQR+G5LescEEHx9TVNiYTqrFEeBNpoo8+dvWaXoAQi9tktJDzCGZhZq+k
	 XNrGAvc1NjnC73tw/qUS+cChLdVEhi3kchbcuTRwsn2mnU7XAa9G8v2GjeF5qydaMbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hauK+Xq3;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBBC6606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 23:28:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBBC6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hauK+Xq3
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33fb4680717so3353874eec.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:28:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797031722; x=1797636522; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=faumaczE17pGP6olQ8VKBy6Kr7MH1RbbyMb+k0PylIM=;
        b=hauK+Xq3W9dq1c7u1ovNiB8AuyGR41CLieYFTOw3xzcyP68wY0/3jo0M8o/purua76
         EmGWG6RDilwsUxril/cCImW+HlIcAsIRKwDXS5R6cDVSudgKNb8ZGygXUc1HIXjjTbhN
         5GxBHqsNA/wMxjTQnFJbXBdwSjgWIZbjpiTUzc3TNi85ekqSp19hjdj4dqmcjmhc2kao
         2PVrryKr+6FLlwX1xU3ZSehFLfvMV95MSUdhWmYRMVCBbVE2VbWx49NOwFu7h/oX8mhq
         M+Iv7ivKTdJejlWiIkIRoOYJa1RCI2pqU3YqWC5PyBb745ndlTshXl4/GbHOzibfeF3O
         oo7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797031722; x=1797636522;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=faumaczE17pGP6olQ8VKBy6Kr7MH1RbbyMb+k0PylIM=;
        b=rqIVEenP/UZENO10glDn8XLXJqbS3Ru8hQZgwbKDIoZtVlAXFN+1mCC/DFfmqRvBAI
         HaY0KDCSsSkTiyj+uAod99oDcWh0EHD/oIsRJwK/p0zDw7uC7cNZ8LwLcJ4lVHbCwsgv
         kwI8+YFSUlrE3U0u8JXdh6WCZ9nHq7C4FDMEmbQ3LbM+oXP5OKONa1qAZkkZcijlCE0A
         8cQ8z5uIOZnWPUBhC8i+5n2sPfHccIZ1TZ/K+stkPfMojwNCXjUtbL3uVH253z49dJlo
         hAYbkklkzdoUsv0q/WVxoyiyrXAfPMpUIIOe177dzql9sY5tzDfzjMG2bkzg5lBkjop7
         Pliw==
X-Forwarded-Encrypted: i=1; AL+hErEVHFyNkepoPq+Y69OTu18MH58WdoKAMP243M0PMJdtcaGu0yKrEak5nnQ58vaLH1Q8T6nI/C9P5Rrb@vger.kernel.org
X-Gm-Message-State: AB4q+uEsGstxAnd5yoUjNHdLhT+Wtyd2MEUukKJjL2AbhkV20f3SbP92
	5skquyOBRWp3NtCYJ2Eica1C1dKm+LWvNKnh3LIDh2hB3nokhVFW/X66
X-Gm-Gg: AZFdTZeO1NifqaseSL/30mJmwYnGwO0n9gJOFT6tftH2TR6rLtfbSRoNaZN1zpIL+zL
	xSoJ6f7F4C+5vvU8mIhcUOtHbW8b9+dQ/3ddyVYKCIJO7r9Zhopl+F4xDitpZLdxHgM2jl3wRHu
	K84kR/YTOGQ+93a0Cd4XAsSyKu6xsFN5e4BhJmhaVH2x4Z5tCb4LjOJoBx54wX0ttqF8LTfPq8z
	/fQerurkWyN+gn4LNXPmZ9xsOuSyumQnmtNkmEevGEoUEBaPBq7zBoIDan35IT+/Uf2lhrnCU+e
	MxI0tykMpWP2xg3spEpUPUV5b7vRsp/w4VJHqwVADdjzZXkLedHNyEbMYCiLw8/1+SPXahQlCoM
	y46flTvIjILa3kEVpwK7T9rw7Cl8KpShYjui3lK1sBG9UNKpPLD+Vd5HAp7hsSJT251+mgR+0vz
	M+kUpGuE894ZR+C9R2BmulRH4Ye73QdlThuB3Sx/IuO1G8TsDekmGjpDTnD4toIdfCmj0I5oWha
	EiOva2SHBvj9BwEbyGzZnKBMpDwLncSmdTHFveSbZARZfxBfUKN4vWQP0sYY6Zn6PFcjlCHGC7i
	QtMJjvFRS/kNhzljHjMRzLVazhJ6zF9cUU6W0ORY5E/JBvNKZ6/bjMA7UXF+VjTkq3DoFFT5KKW
	mbr347p1R2t2NrmQyFKCV+c4=
X-Received: by 2002:a05:7300:818b:b0:387:4fda:8134 with SMTP id 5a478bee46e88-389e368165bmr3760542eec.39.1797031721854;
        Fri, 11 Dec 2026 15:28:41 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a800:cdd0:dd60:6cdf:dbc4:2f17])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7736b59sm197947eec.29.2026.12.11.15.28.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 15:28:41 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: neil.armstrong@linaro.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	LW@karo-electronics.de,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH 2/2] drm/panel: simple: Add EDT ETML1010G0DKA panel
Date: Fri, 11 Dec 2026 20:28:31 -0300
Message-ID: <20261211232833.1103571-2-festevam@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211232833.1103571-1-festevam@gmail.com>
References: <20261211232833.1103571-1-festevam@gmail.com>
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

Add support for the EDT ETML1010G0DKA 10.1-inch 1280x800 LVDS panel
used in the Ka-Ro TX6 MB7 device trees.

Use the 71.1 MHz mode, active area and 24-bit SPWG format from Lothar
Waßmann's 2017 submission.

Link: https://lists.openwall.net/linux-kernel/2017/10/11/486
Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
 drivers/gpu/drm/panel/panel-simple.c | 29 ++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-simple.c b/drivers/gpu/drm/panel/panel-simple.c
index 4455de340c34..7f018daad156 100644
--- a/drivers/gpu/drm/panel/panel-simple.c
+++ b/drivers/gpu/drm/panel/panel-simple.c
@@ -2279,6 +2279,32 @@ static const struct panel_desc edt_etml0700y5dha = {
 	.connector_type = DRM_MODE_CONNECTOR_LVDS,
 };
 
+static const struct drm_display_mode edt_etml1010g0dka_mode = {
+	.clock = 71100,
+	.hdisplay = 1280,
+	.hsync_start = 1280 + 25,
+	.hsync_end = 1280 + 25 + 80,
+	.htotal = 1280 + 25 + 80 + 55,
+	.vdisplay = 800,
+	.vsync_start = 800 + 5,
+	.vsync_end = 800 + 5 + 2,
+	.vtotal = 800 + 5 + 2 + 16,
+	.flags = DRM_MODE_FLAG_NHSYNC | DRM_MODE_FLAG_NVSYNC,
+};
+
+static const struct panel_desc edt_etml1010g0dka = {
+	.modes = &edt_etml1010g0dka_mode,
+	.num_modes = 1,
+	.bpc = 8,
+	.size = {
+		.width = 217,
+		.height = 136,
+	},
+	.bus_format = MEDIA_BUS_FMT_RGB888_1X7X4_SPWG,
+	.bus_flags = DRM_BUS_FLAG_DE_HIGH,
+	.connector_type = DRM_MODE_CONNECTOR_LVDS,
+};
+
 static const struct display_timing edt_etml1010g3dra_timing = {
 	.pixelclock = { 66300000, 72400000, 78900000 },
 	.hactive = { 1280, 1280, 1280 },
@@ -5876,6 +5902,9 @@ static const struct of_device_id platform_of_match[] = {
 	}, {
 		.compatible = "edt,etml0700y5dha",
 		.data = &edt_etml0700y5dha,
+	}, {
+		.compatible = "edt,etml1010g0dka",
+		.data = &edt_etml1010g0dka,
 	}, {
 		.compatible = "edt,etml1010g3dra",
 		.data = &edt_etml1010g3dra,
-- 
2.43.0

