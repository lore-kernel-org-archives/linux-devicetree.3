Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267980;
	b=FUxrKTZcV3ZXfUfT00klEwMyBWVwWwxgLAp5MtvzTycFRoMMOJVAG43rZSTnGZNdn3ok
	 4nvR04HBvNjMBXZikKAvNzwkuqVZwQbYvH9qg5C9Hqhg+g3IW3unO/TAD1Zwp2c789tGi
	 IVG4L551otVf4b7WIwaYy9OAbd5nJR4GGW/nVhj4VOq/5g999yrwHhZMY55IzvkGN2Xsx
	 HiCdfbAVuyTih7xecB74dFb7Tw42KmM6X6cxRM2BvlOCQFIKOxrXn+CJKOzrSAxfmazC1
	 7kck4nLK5Ouz3RvxpZbEW9NRYPw0vvaOwPfxNOMDU6SjUxJDLNe8orw9FpGWkXs1o+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1OnUg7HU5AEmshJ/ka789dSErQnWiewuXr1vZZkWuqA=;
	b=EpWXnSBM6aZVmFCWGrEZaESmnhZ/B3J44PWoh2qaTs+hy3+7sFtwyTwiHqJkbiQV4GDI
	 2zih+ZjaqQNygdZCAttIKK3NpdI27PHhLqNFim/2MDjNIWqr687dIgHdZGq6jIcCABh3e
	 JrX/2lzB+UR6bDga+ahaTCm1euqzHCh/tvBzg7mRxFN3a21dF9MCh+NqFk2XM0kHil/C1
	 EDBvgBGAF4sad7/CbAIA4BeQhC9khf7lhRzq62VX89TtUSD6W6zgx4ANTCYMcG9ELcqMf
	 HaiP+u1fWpizawMJaMgoSM85J77RZgVXs2FBACwuYqKgtmHsYeqR04lSHwfgQa/1QsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H9ZDyIKe;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25290606A688
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 17:06:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25290606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H9ZDyIKe
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so2516915e9.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:06:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267979; x=1797872779; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1OnUg7HU5AEmshJ/ka789dSErQnWiewuXr1vZZkWuqA=;
        b=H9ZDyIKe5RjCGo+UzrOFjajf/NRswGhTvv10ihpGaa51OMbW4ZehTFeVjyKLR+w562
         z83kMjev8FWhz4hf95whMIxIGYuxtoDN4w79GtRH5i6/VG/VeW1F23TefkA5hpKikJxm
         YLntC+eOeT9eGIQLEcpBjMFSR1bXoeKgkQ/Ie831pOfU8kN1XqB+j/Kcb5AaeYVfCO9s
         sN5a/dz80Yd7bUEGiVx/hhmjxogiKPiCE+bO0dho9JZw5oSHWajlnDEul/8PVyUxaVPz
         231xibqVczwmmO/jWErXOyhD+V/TYijV2eF68+Z9XMuCcl2t63RkKUUKSfO+Y/RSjQHX
         asqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267979; x=1797872779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1OnUg7HU5AEmshJ/ka789dSErQnWiewuXr1vZZkWuqA=;
        b=Yx7SQ305scfQX1Noz+IQVM/CZEOZvIjKxk3oUXe320/XavzytVN2dBkz5CHRsKltDx
         OvxbknU3EdfFD4VYZjjAEffpvabBKbtIYS+Z98DRsBXr86IymHVQxjWP3V5M1iSxwoo/
         z6oG+CvDyXlJQYzSSQRYYmoEbDEm7VH5iNX4vXFRkpt9I+Q6t7c7kEIfT68u+9F9UCC7
         xs8kzyy5UOA4zLQvhgHe/A+8vWccbyG5lKSAnwJq21qVaY6A+qNkQVfUnlWam/PTtA96
         efGkH1l33u/srXHxkI4W18WzD1w8LZzJT+PFXu0YqSq1cLvuM4jmjJN8SikAKRY1hQDn
         4Ovg==
X-Forwarded-Encrypted: i=1; AL+hErGqzB7Z7BMwDy09t8fy/ZbbUKclOA14cSjtr/HRcQxL5Bkj2cZmhOnU1pmpTAu8sLR1Z0ra6MTSG+Ik@vger.kernel.org
X-Gm-Message-State: APuU4Z/gaeac1AQ4c6GgxS+0wCDl0SVwTwjIdsCpUpLRX6BLVmIGfBY1
	46ljdcbs8WriS/k5+GDNrU3CkyCCTc+VOhDa8m2dvyTHOv7CuMV5tec=
X-Gm-Gg: AZFdTZe8VEgkIT0UK7+Fq5roHp2hWbn+oTGRsh2TI8syFI1ZhGnPHcegZtdVj3EHsZZ
	6zYxcA+y75kJlq0myKcCj629mrMBBOWL7W28orUzffl3SFp3Mx5ZhUVr876keC0+95cJC44rSGa
	dGGxnMOQLhlVqjmBREdnV+DnV6jsdNbti3h5JM8k3TtM1Id+xdZbMhJ1qEDMcuF8nPNFW3cYHen
	fsAcmBYjJR2jLjHc8QFsD1+SUJV1QxlLQytv1s05QVm4YEldO0yMEpXUl3GlXXffefE+H1Tf6rQ
	kpCdlkQ3CU65j8VTWRaywaDAqPQOYUJvP+yMwduiPHHv8ICUIV9OMSfdCD8gNGg7Q2MZl5Wzgzj
	dbVa6e3EQx5l7bpFh90cthqUshjYDXrsuncwMpYg/ry9IuPJNkDEoSvJvdD2lpbr04UA+eIm/cX
	Gi9YxdrD1pIfBX7MI2d0r5MED7Otb9P5NBqQicnJFaVvT6eZKXT5oWw6shyYRqGP2HDzjHjggEF
	MsDdVhdeOP3d7WV7oQfJto7hQmXKW0LmlYC0mpVQ5O2QCRYCnLPFLBvSl9o66mh4hsKP+x1XzWS
	nQWyU2FqqgFEnntSq9/QuNRKdHLmeFs42SxHr31TaytgV+uZt8g5LYxw2VxGrNMpVAmdTFPjEm/
	mQyMINlc75CGLSEXmGA==
X-Received: by 2002:a05:600c:4896:b0:4bd:8165:d03a with SMTP id 5b1f17b1804b1-4bd896dc3fbmr9187415e9.13.1797267978473;
        Mon, 14 Dec 2026 09:06:18 -0800 (PST)
Received: from gm-5411 ([193.207.92.227])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d9477sm11242040f8f.28.2026.12.14.09.06.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:06:18 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Michael Walle <mwalle@kernel.org>,
	Emanuele Ghidoli <emanuele.ghidoli@toradex.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Francesco Dolcini <francesco@dolcini.it>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v2 4/5] gpio: fxl6408: Add pull-up and pull-down bias configuration
Date: Mon, 14 Dec 2026 18:06:02 +0100
Message-ID: <20261214170603.121255-5-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com>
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

The FXL6408 and PI4IOE5V6408 GPIO expanders provide per-pin programmable
pull-up / pull-down resistor selection (register 0x0d) and enable
control (register 0x0b).

Expose both registers in the regmap access tables and wire up the
gpio-regmap .set_config callback to support PIN_CONFIG_BIAS_DISABLE,
PIN_CONFIG_BIAS_PULL_UP, and PIN_CONFIG_BIAS_PULL_DOWN.

Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpio/gpio-fxl6408.c | 47 +++++++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/drivers/gpio/gpio-fxl6408.c b/drivers/gpio/gpio-fxl6408.c
index 7a5b078c395b7..05fb0a0d1eade 100644
--- a/drivers/gpio/gpio-fxl6408.c
+++ b/drivers/gpio/gpio-fxl6408.c
@@ -7,6 +7,7 @@
  * Author: Emanuele Ghidoli <emanuele.ghidoli@toradex.com>
  */
 
+#include <linux/bits.h>
 #include <linux/delay.h>
 #include <linux/err.h>
 #include <linux/gpio/consumer.h>
@@ -14,6 +15,7 @@
 #include <linux/i2c.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
+#include <linux/pinctrl/pinconf-generic.h>
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
 
@@ -33,6 +35,12 @@
 /* Bits here make the output High-Z, instead of the OUTPUT value. */
 #define FXL6408_REG_OUTPUT_HIGH_Z	0x07
 
+/* Bits here enable either pull-up or pull-down according to FXL6408_REG_PULL_UP. */
+#define FXL6408_REG_PULL_ENABLE		0x0b
+
+/* Bits set here (when PULL_ENABLE is set) select pull-up instead of pull-down. */
+#define FXL6408_REG_PULL_UP		0x0d
+
 /* Returns the current status (1 = HIGH) of the input pins. */
 #define FXL6408_REG_INPUT_STATUS	0x0f
 
@@ -51,6 +59,8 @@ static const struct regmap_range rd_range[] = {
 	{ FXL6408_REG_IO_DIR, FXL6408_REG_IO_DIR },
 	{ FXL6408_REG_OUTPUT, FXL6408_REG_OUTPUT },
 	{ FXL6408_REG_OUTPUT_HIGH_Z, FXL6408_REG_OUTPUT_HIGH_Z },
+	{ FXL6408_REG_PULL_ENABLE, FXL6408_REG_PULL_ENABLE },
+	{ FXL6408_REG_PULL_UP, FXL6408_REG_PULL_UP },
 	{ FXL6408_REG_INPUT_STATUS, FXL6408_REG_INPUT_STATUS },
 };
 
@@ -59,6 +69,8 @@ static const struct regmap_range wr_range[] = {
 	{ FXL6408_REG_IO_DIR, FXL6408_REG_IO_DIR },
 	{ FXL6408_REG_OUTPUT, FXL6408_REG_OUTPUT },
 	{ FXL6408_REG_OUTPUT_HIGH_Z, FXL6408_REG_OUTPUT_HIGH_Z },
+	{ FXL6408_REG_PULL_ENABLE, FXL6408_REG_PULL_ENABLE },
+	{ FXL6408_REG_PULL_UP, FXL6408_REG_PULL_UP },
 };
 
 static const struct regmap_range volatile_range[] = {
@@ -95,6 +107,38 @@ static const struct regmap_config regmap = {
 	.cache_type = REGCACHE_MAPLE,
 };
 
+static int fxl6408_gpio_set_config(struct gpio_regmap *gpio,
+				   struct gpio_chip *chip,
+				   unsigned int offset, unsigned long config)
+{
+	struct regmap *regmap = gpio_regmap_get_drvdata(gpio);
+	unsigned int mask = BIT(offset);
+	unsigned int enable = 0, pullup = 0;
+	int ret;
+
+	switch (pinconf_to_config_param(config)) {
+	case PIN_CONFIG_BIAS_DISABLE:
+		break;
+	case PIN_CONFIG_BIAS_PULL_UP:
+		enable = mask;
+		pullup = mask;
+		break;
+	case PIN_CONFIG_BIAS_PULL_DOWN:
+		enable = mask;
+		break;
+	default:
+		return -ENOTSUPP;
+	}
+
+	if (enable) {
+		ret = regmap_update_bits(regmap, FXL6408_REG_PULL_UP, mask, pullup);
+		if (ret)
+			return ret;
+	}
+
+	return regmap_update_bits(regmap, FXL6408_REG_PULL_ENABLE, mask, enable);
+}
+
 static int fxl6408_identify(struct device *dev, struct regmap *regmap)
 {
 	int val, ret;
@@ -126,6 +170,7 @@ static int fxl6408_probe(struct i2c_client *client)
 		.reg_set_base = GPIO_REGMAP_ADDR(FXL6408_REG_OUTPUT),
 		.reg_dir_out_base = GPIO_REGMAP_ADDR(FXL6408_REG_IO_DIR),
 		.ngpio_per_reg = FXL6408_NGPIO,
+		.set_config = fxl6408_gpio_set_config,
 	};
 
 	ret = devm_regulator_bulk_get_enable(dev, ARRAY_SIZE(fxl6408_supplies),
@@ -148,6 +193,8 @@ static int fxl6408_probe(struct i2c_client *client)
 		return dev_err_probe(dev, PTR_ERR(gpio_config.regmap),
 				     "failed to allocate register map\n");
 
+	gpio_config.drvdata = gpio_config.regmap;
+
 	ret = fxl6408_identify(dev, gpio_config.regmap);
 	if (ret)
 		return ret;
-- 
2.50.1

