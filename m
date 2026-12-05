Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431897;
	b=W4jfWjPH/q0ygUDF8q65IGDP/yjg8zQvIVBIuq50h8VCifOhf4i2zOrvlJppus01lwl7
	 /lbETwWQmhrScY7gLVikid2SqWTr3AVd/4wggPk78w7vC6R6DS30IY5HtILDv7jJKmzUR
	 NTXLdQ1MBsHc+808m5sX0mxMxm+MineZAPd1W3kBHU8DaqYO7rDiMtFnZ41zpu3TWmogW
	 hyueSn0CoiH8yfrofkDPr98/kxib2loSmDcR8M21ELPjuMngzrR9curl99+V24y3G2JJy
	 Hek/5R/uMYJuvbWZqIhQ6O2xqp6baKJWo5Lr9NXFSo5uJjxEugvYEPK+5HGjfxKYCYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9NxOPNTQIxvE2eMRd+LDzm7B5Kw7jG3bmhQ0dLcXWV8=;
	b=g9JEhOjZqI3fy4OT4s+3eWRR5KOITQd5K10E+PTx1X40CNmNo5LiH94BH4nypfMZEccb
	 vH0KLR0LMWjw2cs28QYioPQBgamOxuyDnePfoyCO5oo1lliuEvgj8VXRHLREt9XpYNxeU
	 JAa50h7jHYHmIjBIIu2Zf+ncnWS+AlP3IdKpCUOQZX/yaM5CA8+2azVpXsZdTUOwv1lBO
	 BKU6Z8OcAv+sZoRRFb4NqyHc7yaC5LjB61ClUvzOSDyGxQ/oBGXHxJ32okwIAR3blpl6F
	 7oqzvvGHZwMO1qn9Jg5DEdPjQegFS7UN/TXuaM79dXYUlnsP9Pru1/Sqkqfdvl7OaVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OCfU/EPd";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DF5C606A335
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 00:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DF5C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OCfU/EPd
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso14002105e9.3
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 16:51:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796431896; x=1797036696; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9NxOPNTQIxvE2eMRd+LDzm7B5Kw7jG3bmhQ0dLcXWV8=;
        b=OCfU/EPdxM2y6uxIApihO4dwIvWIkf14KciS+X3Dru57D385KLe3nxaj/zri+AxrgV
         TCfkpPhIt/iPqOpOO4UkCi54fEA0hXXz+xgoeK96+efXlmURXJysQ4OBObwfHZMcoMze
         WyHuF2OV52fiYhyclP/AwAwF9g+ihwkoP6OOhwOt84ed7duiOanIBl7mrz+ZnaT1kjw5
         ZBWl1ECKiuh8fOv9xeggiq6Sjn2FZtG5zVumPjWGQifBha+qKuXuUwCL7maIhM3JTiOn
         NFQ2qAiRy36t4sKRKxvyKWta1UnGhQQcko/a/w7IBCimy+tIiX92nitcUK8gPoUTd0na
         fxkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431896; x=1797036696;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9NxOPNTQIxvE2eMRd+LDzm7B5Kw7jG3bmhQ0dLcXWV8=;
        b=T1IercEgRHbjrWJF3Kq5vs6F2QHIAI2yJe/6ETIBvDoZfgyJVmpHhFC4Mt7L2wb80G
         Arhsu0qLNbi6aVWVTyZvJLcfET8nXc3T7a+9Bck6M76f2h3JZDgIwYgwgEXVWN8/xwmV
         RYO4ZH4u39kedBlsMxpI96lPEkaiQdHlWi3Ka34qkdLHPbrYqTK3O33wKU+v9PhzKITt
         Dfdd2BvdOikW/FjuCuH7iVmNAfo1yubBYr9ftV9aoDW3BzdQ2RK1SRweP42/IsBJVJPY
         Rd6b26g4VXwqD+zyZhdHpryBbi/dlrZo1hxhflgLrn3thGiK1cfOyL8CMdwehP5symDS
         2sxQ==
X-Forwarded-Encrypted: i=1; AL+hErGsu6snulL6ILnnha7/HtWH6IGyGBqXjPg8kTlEVWEKZ1IqJtxjm1OpgwdugP+NTurwDUQPu5eflPQc@vger.kernel.org
X-Gm-Message-State: APuU4Z+N+D+DDsFicphiHVr7pBM/RLW/Rat7VTG+VHXI0EtygbXkx1Y4
	YLd1o+cqE8nwMbKzgH5KoFsXuBmXO4o1pjoc0AAwyYE6ddr6cHfG/j/4
X-Gm-Gg: AZFdTZfJf747LTUY+AcKpku+vWEdQJf+K548pHCu9BC/hEVbMPeaApv7cII3ZJ1HGn2
	kkZgs2MHh9emlpbyzW/MNi1B3XMn/p+T5cS7c8oE4G75+HSCYooEGmkNBBlJYsRyZy3P5fx2YHt
	hKZAiqvn8JNf4jOtMaG5eTTpKjEe+RBeNb8A3aQvTXRYkAs2ZzSs6Zt8mHBfsh2tVDWNw6NzSre
	v/x7S6KJhaeOAx1mcnFCr1kmH+OwwDPOWj8kFxFgmxv1dVj2QdLLx/ISfJcHdQb37Ra10zBoBXk
	Co4TI5FIVJgxsM4PKSZhDrZYrRhQUWU0Ia6ufxd9AZIk+TZXrb2iL7vH7/Mmo4NVTQ8ROPMl7xk
	Wr/4v6X/EkQrADCa1opAfAIJyE/NCZZj0uY1yKoISyRC0tgmnLMD7KlaPUnceq2bhEIwwMzyiK2
	P3ov/yxEnjD0gEZn+1YgSR+N6Jb4eReWypKDsw8DcCRQez6b5q5NNao9bSV0OZ7OY+IOXCnFqtX
	8w7sh/jD4LuE1xySIL3Z4IUJNZuETcptHNxEfODwKXkj/5eggNhmwkk9EEThi2ujJKI4fkEEbQL
	iKxyzH4omFXSCp5rMZ45HM5znooFk8BXQlvhB3fCH7mJYloSusnQ4ioUmsiPQ6MFIi3wzlCpgdL
	oemxleOEUaaw/jI7OG9i6cZYsCyuJDY2KRoZyB7HvpeW9g/oKNozhfUVE2g7yhO4aNJgyvK24z3
	8kGK8=
X-Received: by 2002:a05:600c:1da2:b0:4bb:8701:a2df with SMTP id 5b1f17b1804b1-4bbeb895a79mr69866565e9.17.1796431895485;
        Fri, 04 Dec 2026 16:51:35 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::100a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm8901839f8f.41.2026.12.04.16.51.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 16:51:34 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com
Cc: pavel@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	deller@gmx.de,
	griffin@kroah.com,
	junjie.cao@linux.dev,
	mitltlatltl@gmail.com,
	andreas@kemnade.info,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Luka Panio <lukapanio@gmail.com>
Subject: [PATCH v2 3/6] backlight: aw99706: Enable the chip before reading its ID
Date: Sat,  5 Dec 2026 01:51:15 +0100
Message-ID: <20261205005118.884885-4-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205005118.884885-1-lukapanio@gmail.com>
References: <20261205005118.884885-1-lukapanio@gmail.com>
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

The chip ID is read before the HWEN GPIO is requested, so the check only
passes if the chip was already enabled, e.g. by the bootloader. Request
and assert HWEN first, and de-assert it again if probe fails afterwards
so the chip is not left powered.

Fixes: 147b38a5ad06 ("backlight: aw99706: Add support for Awinic AW99706 backlight")
Signed-off-by: Luka Panio <lukapanio@gmail.com>
---
 drivers/video/backlight/aw99706.c | 33 ++++++++++++++++++++-----------
 1 file changed, 22 insertions(+), 11 deletions(-)

diff --git a/drivers/video/backlight/aw99706.c b/drivers/video/backlight/aw99706.c
index 43f82c83f91a..c6b0d0122ad6 100644
--- a/drivers/video/backlight/aw99706.c
+++ b/drivers/video/backlight/aw99706.c
@@ -389,11 +389,6 @@ static int aw99706_probe(struct i2c_client *client)
 		return dev_err_probe(dev, PTR_ERR(aw->regmap),
 				     "Failed to init regmap\n");
 
-	ret = aw99706_chip_id_read(aw);
-	if (ret != AW99706_ID)
-		return dev_err_probe(dev, -ENODEV,
-				     "Unknown chip id 0x%02x\n", ret);
-
 	aw99706_dt_parse(aw, &props);
 
 	aw->hwen_gpio = devm_gpiod_get(aw->dev, "enable", GPIOD_OUT_LOW);
@@ -401,23 +396,39 @@ static int aw99706_probe(struct i2c_client *client)
 		return dev_err_probe(dev, PTR_ERR(aw->hwen_gpio),
 				     "Failed to get enable gpio\n");
 
+	gpiod_set_value_cansleep(aw->hwen_gpio, 1);
+
+	ret = aw99706_chip_id_read(aw);
+	if (ret != AW99706_ID) {
+		ret = dev_err_probe(dev, -ENODEV, "Unknown chip id 0x%02x\n",
+				    ret);
+		goto err_power_off;
+	}
+
 	ret = aw99706_hw_init(aw);
-	if (ret < 0)
-		return dev_err_probe(dev, ret,
-				     "Failed to initialize the chip\n");
+	if (ret < 0) {
+		dev_err_probe(dev, ret, "Failed to initialize the chip\n");
+		goto err_power_off;
+	}
 
 	props.type = BACKLIGHT_RAW;
 	props.scale = BACKLIGHT_SCALE_LINEAR;
 
 	bl_dev = devm_backlight_device_register(dev, "aw99706-backlight", dev,
 						aw, &aw99706_bl_ops, &props);
-	if (IS_ERR(bl_dev))
-		return dev_err_probe(dev, PTR_ERR(bl_dev),
-				     "Failed to register backlight!\n");
+	if (IS_ERR(bl_dev)) {
+		ret = dev_err_probe(dev, PTR_ERR(bl_dev),
+				    "Failed to register backlight!\n");
+		goto err_power_off;
+	}
 
 	aw->bl_dev = bl_dev;
 
 	return 0;
+
+err_power_off:
+	gpiod_set_value_cansleep(aw->hwen_gpio, 0);
+	return ret;
 }
 
 static void aw99706_remove(struct i2c_client *client)
-- 
2.55.0

