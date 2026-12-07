Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635696;
	b=uYU2oCoTvHHGAZhAEssVShe2oZb6H8dlJhJtFQl0hXIBFB7g1Q8RRF7Vv7SR1pzpIkdw
	 UwyzTyrnz8htB0Z7OP4xZne2m0XXPwliVsnuAL7OBbPh7cgaB0MAflC0x//MeNK1wFPM8
	 LBi1rNOU5sjjNMXU8LzBwGeeSp5zEVdz1tcEzvhakowS9jPAWiZ+BqljymeDGGgoD1QgU
	 upX9oC6xoLtDdSUCzWGfyigC0dyArdLo4fxLJ+tMhbwqfR0Ke/vjT7OyLrOi3S8IJ3XAR
	 YbXABRDs6sa8o99h9p67XwkuNmgJ3gx5Fx6FT8XQxJHT7NajiXYnLKM2SSibisAhiQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Qk+qNf+sfd42Ue8D9ZPng6XeItWvZkGToEFyTrvQzMw=;
	b=AdVQL1ebNGGET+F6weMUgAHpaQdcMNig5vzSmJs+/RkYiw4vrdjh5iAYyLKz+YpgPWoK
	 WRaz++LdsoSmetKYtv7R1hxKCc0gjGncg3CjReq9anOTkHulsO7TO5rOtHTEsPVShHe26
	 yyspi0603SX7+OPoGRt9JHBsUJNJCIrKUYN1rU+CyJQAMsH6f8OUCfOKwGnyWbvaXAZpT
	 xzxMA3Ol32GnYhLtSy1Au6JphBHVA8tOwDPVKnTd9PGHxe2W1eDBfzKggdPpjPipIixIY
	 qxVucrDmJgJiqig3uZJhbynHIwmaH0jLHA8w9JBGOa5pCAO09ESFDsXtUpgrdCrcY3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytesatwork.ch;
	spf=pass smtp.mailfrom=bytesatwork.ch;
	dkim=pass header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K9DiTiHI;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6764C606A33D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6764C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K9DiTiHI
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so2565006f8f.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 01:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796635695; x=1797240495; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qk+qNf+sfd42Ue8D9ZPng6XeItWvZkGToEFyTrvQzMw=;
        b=K9DiTiHIr9qLWgt+ld+prpN10kRml4XYN+vr7UUufUQZOV5N5SZbMfKwVsGqhEUaIf
         M6bRRJNX+aHPNGn4xSWZTpXmmtL9ODwXZlFnLJ5mFas5ZrwZcYW5asP6fbu8W+YofwNo
         WkV2nfA4cevJNEr64x0E6/7VtSYw+2x52FyiJ6Q2arJioOA0qBZqYxp4SBVkLnPTBB+C
         H3tWufjpaxGQfq7RSJdt3YdJRMGY5pajXmHiKQRfHN3apx3ow/Pbp+LKBZ5M6V91QKIu
         aulA4BWjfvZtxGUJgt74lL71bUgJDRRlJ4KSaFvKsZsbAZHbTTQczfV+n9aGe5MUKR0G
         c6gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635695; x=1797240495;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qk+qNf+sfd42Ue8D9ZPng6XeItWvZkGToEFyTrvQzMw=;
        b=Nhj2W4o8nHSBLZ3qgrrMKVxZDD/0oHL3W8WWGT6ci9FIlbevT229kzcTnRYmXNzMwx
         vf0b6ZeeFBLQP0jVsG4xQWWlXeWuog8JH4CdGNkoXw7C3cC7U+OStgrCs4ZBaaLkIrNg
         Uf4YLrZsg1WdEZLatlO+TTn1q8RYsCsnQZzQTuV+V6WfXv2iERcdcc4VSHRJoOeo1yhU
         EfycROvqixBbfM2jHOPnq6mGHa8nAnK4hoLJes22TPkSEAFqnPxVl1OSDLgx6vCa5DF6
         TCp6DweS917C3w0FIhhBAedzbReC2E83ro+LxRED2nVbmoi7skKrK5GyVPPbiLEWINNm
         uSIQ==
X-Forwarded-Encrypted: i=1; AL+hErFoL+l1wsAmsOJbY/yUSB8O5Tf69frm5lchVnFWJeQz1XGafHS5wGfRJ8dn6Mg96LtInfrKtxPSAjvk@vger.kernel.org
X-Gm-Message-State: AB4q+uEn1eJyj5R6Wqppt6OwZUKc99gHsQ+FblY0E5okUSQemLpcS4wF
	YXd3sSvajjNIP1g0Tq0eV5pAq911bhlmrNz+mYuWHzbFEO1L30ZDNWPm2JV791k9FPI=
X-Gm-Gg: AZFdTZe2IUMw66oCXPGdMW2VxPrPvh7Nuz89wwF7XlzLxk4aKFrfEApijaArHaP0qWT
	XE1i8Ucm8LIilARNjPUPNfH0xOEH2j24A9cTxjA5aL3c+mvlZDSH1Q3HLooHjs0OEi8v8fBhwYE
	xX6gnoonbRNW/Za5fY2O4fTLQWq2lu1DWKBd3MAlr7kznzsCwj6PHtbv+jyQLLREkU4WFPI13uf
	6dYQcREJ25VBZg0LJKCfRhz6eN+Bw55GqPLMyIwldI9uOUfv2L5GrK8cZh9F8CaBkwEhfuu0U3F
	WOB8jZnpHfyNC9tO9Oh1AcBgPoyIYEjdw5cb+NRG+cmW7+6eKtkMjSJF4sJsWNzpLU4X4FZO1qD
	MPUqws73JIFbol/MWM6KfwbX9ehxOQNGcsyqu117xaBdc2OGGgfWNYTgE0mAtEeD9kj+zYnfgER
	1JafaRMpjFPZnRAEEKx2lC05FOMqK0Ibpj6CwgJ3z6pX5fU4QEXduCiQFBnHMzxK8/JNePkHeaQ
	UEUpbKtIX3WU6at3uCwv2W3DwjHahf8GOkxDD8ENiUFg8BwsHtNnhXHK3YWkrh1jeVxh2Il9/9N
	9IWq6hHJ5nlwrqi8ABpPS48qRqSKc2UbNMIN/xiY7AGmG/F17r2sRfBFhDaR8WoWtHBd2ngYsXK
	8n7g4D+2Ilcu5/NTl/HGgX1SXyBSJqRE=
X-Received: by 2002:a05:6000:480f:b0:48e:5550:c64c with SMTP id ffacd0b85a97d-4d1e8db799bmr20845843f8f.14.1796635694847;
        Mon, 07 Dec 2026 01:28:14 -0800 (PST)
Received: from frobdeb.bytesatwork.ch (162.40.150.83.ftth.as8758.net. [83.150.40.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41e27sm21632310f8f.21.2026.12.07.01.28.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:28:14 -0800 (PST)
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
Subject: [PATCH v2 2/2] drm/panel: simple: Add Youritech ET050WV05 panel
Date: Mon,  7 Dec 2026 10:27:56 +0100
Message-ID: <20261207092756.415080-3-frank.obergfell@bytesatwork.ch>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207092756.415080-1-frank.obergfell@bytesatwork.ch>
References: <Message-ID-deines-v1-0/2-Cover-Letters>
 <20261207092756.415080-1-frank.obergfell@bytesatwork.ch>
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
 drivers/gpu/drm/panel/panel-simple.c | 31 ++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-simple.c b/drivers/gpu/drm/panel/panel-simple.c
index fe93f59c1d8e..8eae8bb65e49 100644
--- a/drivers/gpu/drm/panel/panel-simple.c
+++ b/drivers/gpu/drm/panel/panel-simple.c
@@ -5695,6 +5695,34 @@ static const struct panel_desc arm_rtsm = {
 	.bus_format = MEDIA_BUS_FMT_RGB888_1X24,
 };
 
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
+	.connector_type = DRM_MODE_CONNECTOR_LVDS,
+};
+
 static const struct of_device_id platform_of_match[] = {
 	{
 		.compatible = "ampire,am-1280800n3tzqw-t00h",
@@ -6284,6 +6312,9 @@ static const struct of_device_id platform_of_match[] = {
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

