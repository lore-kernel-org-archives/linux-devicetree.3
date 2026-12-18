Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611150;
	b=CWP8R2T4331e+mdPyyeJ7LcdRT/vWGvZLrEBJqAN9DZCozgrY+5RTMFevqYF1eZvQmr0
	 tVqIZXVtGomjd4PoTR/b440tgO8MmrkfCkJHw4QiXcoipabCmi2fcN/QbjGosSqHgdpW2
	 NHxsKYVSgg8EJsBzn3T558Jh1TmzjxqnJuMmYlPnb0hF08PDUAg7rNWxwgCMidZeJY4IW
	 RPvOwN8CFK3bcb95J0H2+QJTFWjhJF7LlT68IT1ZRq+LAmcuzvC6MY59OKXt5XBV5k0MA
	 GfdMnZ+blg8xwUbGpNlGD2Xk01pW8ALvwc0MDkyFSgGpgrEN5jKwymh8I9QxF1X0ENg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZfrhKz2KiqiaKKK7kjo8wT/dP5Qfvh6QApzfAVJ+qqI=;
	b=qxZus+8ZhlSWvqDcL4X5cVkaJ+lqOKjyagLXcRoND8/eKfvOwJJ48AXwJJ0xv9jGIbtl
	 w2o2C9pJJTGst7NKlSCUWEt3sa//B2aprF2opgYxtLMyih9TgQX/5yTaSLaw55e+d/6IW
	 MF422U2bl0ImO9K92p3UxNw/mj4vodmGi1hwKoP6fOIFHzLhQR6v9AnBXiUXkSl5iRO9Z
	 DM1NhT9ksG9aMR9Cf+Zxbhyo2zAWdobCsf3MvONvU+LjErkPFmaV4i5IucnR7kT7CWgG3
	 T3/EICTXksvY8X4NezRJXcdk89hvorNa4dmGX0O6Aa5brYd91babbmRA0RQuXrWWRlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NSuCnKDu;
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D250606A698
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 16:25:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D250606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NSuCnKDu
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3ae7d1ce1bfso20343311fa.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:25:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611145; x=1798215945; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZfrhKz2KiqiaKKK7kjo8wT/dP5Qfvh6QApzfAVJ+qqI=;
        b=NSuCnKDuRGWqt64TYrp2SSd+msBri+VwTIk3bd8QDvrokZM1TfVj3BQOB4cWTBly2N
         zT2E5CmWYGyBg9Lg8Bl4yUkLvq0Fw8EzGrQlfJIUBSk8MjDIXv8qHoIIBvKN9FZVSHJR
         3NSJFEyLxUl1ayA270/RxVNoEFzTaWNtYBjXkcaYnkIpBxVaY5jii2uz8J5vvO0Z0ySs
         V0b9asYZfgu0ngHlW0Gzph0AT3Nlt57py+cPJkyCwY4kgPwWPc9w+4GM/Ju3SynPjEI+
         WlAfJj3cGw38VsaG3k1EIIfxUxtNSYKyU47krKBmQ0wU/NJxcnu0kysX1A1htsmqo+Jy
         QqmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611145; x=1798215945;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZfrhKz2KiqiaKKK7kjo8wT/dP5Qfvh6QApzfAVJ+qqI=;
        b=B2ts98jwzc9iVzXUAQjJnlxGQMK7zUU5tuw0ZHZrUHUdf3nNMFgCa5SX/caTAYdiyP
         zNZrwWs+lk7+7j42U+lUYfHc7B6LYp/2G/SnWwuOgjtFw0wUpLC7qr0uV0IiK/yanWjA
         phcZxX6OlMPhjFMYL+Bn7Myrx7PLhF45AlNHjm+v/+kRbU2bXoxcjInYM9jv3YsH+9Vm
         0l909/3+he70ammy1WmLMa/fPmtOFldc8ReASaMCpBwn/7r125JmB4lhB9hvVxq02S8R
         ZahPyjnSLd0N8oTOi9oo98gmnIgqhTnpHykMWLnMLQU+SX+RgkdfYzitVeljg8zj3z0I
         oevw==
X-Forwarded-Encrypted: i=1; AL+hErGd1W1j8IGY5x2J4qIEUb1CFQNBZDEgynwgTBVS9uWq5bG/kDZblLl4a9PQUHgNk5utH1cs7pll+h2S@vger.kernel.org
X-Gm-Message-State: AB4q+uHxDvrW60ewxD66QnnHONFbTtwFiVlBZ0nFAs9lsT2bpa3rezb7
	PGNbYKb4gni3HIradaAxZfvg0Ilj23nmubPiAmnjNJ9ID3a6AvHGkxih
X-Gm-Gg: AZFdTZdwf0615v9zTZ9d/9+kKJPgrVebbjXy0v6/zP3UwAfg4wi5XQe2XWskVhWXxg4
	W9QkMePIm6kJu27qwpinRQZMW7JLSjbDIoe8FNBc5KuH0rEBGyTMYui/f9B3SdH2p6tjCHEXAam
	jjXulJUHCFZWGk+m2I7Wqdo4y7y2cd0gfL8Vqaq9OAzuy5Gn4MbWmsrP9U336dbu/z+CtQq2xsR
	PqwIh+eUjTr2es/UhXAyOq9vj636xy6X6R5IXjGkQqekVsb9geQU3JeLF5azQ00ThFAhFItdw23
	3u+2P553Np/s5A7FINzWOq8Jp458jWrWUyc3irJ+QFVTFi8hUsO5eDF9hc3G9Ddy9+74xIN1CCF
	hlTYioMkkN2+N5thE6Z8miJ6LpD7mNegJRmsmieYNf6o9t3LuSQ73yeYFrSYKOxf0ZHWU2wzRLn
	eJNCyzQOwXosv7JbYxXUcVg6Nm1s1H30oXX96el4OkbuxQPUZNeac48oQqyhl4dLB/MG+ous98Q
	dyv51NVnEvQPCwHV+sndk9BUoqWOwwdViNQgirF16V8lB4H/OU0FaAW3uWOtPnyerhfodhmf+uw
	UzZPmov5K+cxERWvfsA7LiUyUTyTztpyS+u+eHYIR8bJdveHwcX57bES5ENYjMuPVjEZbhg+4yC
	JPy8QUuUwOdXz6qXLsR3dIwEu2yrptFIs
X-Received: by 2002:a2e:9a14:0:b0:3b0:277b:5632 with SMTP id 38308e7fff4ca-3bba55fa2cfmr13120501fa.15.1797611145316;
        Fri, 18 Dec 2026 08:25:45 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bb82c1183bsm12371331fa.24.2026.12.18.08.25.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:25:43 -0800 (PST)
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
Subject: [PATCH v12 05/13] drm/panel: panel-lg-lh400wv3: Convert to mipi_dbi_write_seq_multi()
Date: Fri, 18 Dec 2026 18:24:59 +0200
Message-ID: <20261218162507.144870-6-clamor95@gmail.com>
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

Switch from the internal panel command-sending macro to a generic one to
improve code reuse.

Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/gpu/drm/panel/panel-lg-lh400wv3.c | 89 ++++++++++-------------
 1 file changed, 39 insertions(+), 50 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-lg-lh400wv3.c b/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
index 6fe9654a7c3e8..526ff7b9466a5 100644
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
@@ -73,54 +60,56 @@ static int lg_lh400wv3_prepare(struct drm_panel *panel)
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
 
 	return 0;
-- 
2.53.0

