Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267979;
	b=OnMEcdCbW1O5Xd8t4u43cDJPLU7aT5UT0wkzVNXomaHLPCE6ra8R38zSOoPr+GK3+7kZ
	 yT9r1BCQSDKT9rfEHks2U1V7OGH4kFQ+1pQeQu+CTO1ZxfIl2STMniyV4kOCeL6vKel4O
	 SG7XK8+VAAfKAo/hHK+J9duIfSaeu+6fJsPAccfq0Qwlf+ZztofFMgDlPlsMr/acaEgrJ
	 YHWeCzlWQByDqKZyizJy6najC2IJbsRkcsVampQyMoMaLgAFOgx7Y9JCKVWniiyfWRlXL
	 59Mqd1TaYFGiZMOBprTnVzKp/MoGubKDINTxo/iqD8q23puTqwFLnK7dysho/xGUwSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jGJLSMs1y716YdvO5b8FSvKVvuoIj1o9wovBrm9hMxc=;
	b=5T2dfIEOkWVzq1pCO+rJd43LwaFn9S51QHbsuhML0Fzx/uHQ74uP3LbJ0vb1ECIegaGX
	 9CZQmI+kCLosbJl0YVTiuU680rpkVpVt++xAmopGO9LcNfLFoaWLBoHUmDwUSi6XEnb+g
	 Eb0ZdOftwxq1/sYa8BpdGUvBLTJPsFrF6GCuY0CLX9lkWFC1qjcug7Eox/IbQMrQLY7bG
	 MGNIIuE3ToN6fuBthmIrZgBLgvB4l6vuX64iukqDW27To21tREoFQWPGk4lot1/F4Y7vy
	 Dqtm9+8QgkOkw3ytqf0UPgf5M7BNAe6CtaDWLbI/syh1mGF4t3cs/L5Xj+RPenxV1MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QYLyW/kf";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70F2F606A688
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 17:06:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70F2F606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QYLyW/kf
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a42b34e930so2673456f8f.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:06:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267977; x=1797872777; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jGJLSMs1y716YdvO5b8FSvKVvuoIj1o9wovBrm9hMxc=;
        b=QYLyW/kfhBqYRPwnCLyuNzhG7GldYokiPk4CvIrEXqXlBxMSvPfUOtCgYZwFIRp2pz
         T7VNWHnhgs5ohDUabrpgO8CBzbpN89pQ+bMNBNQfIk+FlAQZlAb+oW4rBiPBxFX+3Kss
         KvXFoqmdGIgGxZKrjRdTR66kd7qN6bwdp4LSfW/7PHnKcfSKVOuJJITm7/dunRF0U0aE
         V1Vpt140j61ySATc2xLxIsuDJGYzEjKUnKb2Ld7y2agfEXihMwS15ULSIQbQzLPfAr+w
         /5erOrBLeg6+YxND1ULI+PmNxrLveKs7T/TsITm/KeaNF3RTfn0RHCJ2qqQ1NN2JYfI+
         229w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267977; x=1797872777;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jGJLSMs1y716YdvO5b8FSvKVvuoIj1o9wovBrm9hMxc=;
        b=s8QBNoWR4HWOo/es93I6437SqbPgKPOuxum5fTFFfpNNefWqsIXFnhzVV7xIxZTyL8
         K4li1szKqi1i9ZO/TV2rZvxv85rEvzkURI6zfWiwhrMQJJ7+ihogpG8IRL9WfKns4faA
         XpMim02lgsJI3cU+vhKIcNOPlRIUugaS5JudQkKUNkjzmMMtK1u1pGLArsDbDy9PpZwh
         BUBq6JZPEaz14pRKHm0w46VWHX9qkp2oY2h7TFdEYQYgQQst6W+LKLJXULGq2Mj8Bcvx
         09YKcIWPyRtC27V9FE+YOa6u5rQK4JmXD2cLXFglSMRop83ggh82UuiePIeKnhDRf9ax
         Zcdw==
X-Forwarded-Encrypted: i=1; AL+hErHEUpzjAACAfFB9w3Luo43jHOiAXD8FePercWky1X8InDyR7WTAURqzws7F1DFnlTmHM8bKv0SE/qiv@vger.kernel.org
X-Gm-Message-State: AB4q+uF5IrqTzCB+kFwPT/nQd9Ba7BUik08r8tr+5O3B0bfQpt7XlXUd
	4MikqiB+BDQAmnL03gAA3zTVNHE22Y8HM86ExlTAfXKilgmD7vSE/RQ=
X-Gm-Gg: AZFdTZf7C2dzsvoxeAXJ4CFNGXDfEHD+5hl3ZHghBJMFHpA6RImgJzwF7hPLHrKpftK
	/cXTQh25r51qf0J4A8Fg5GDjHP1ng3qZ/gt+JIm0vUXJdtRngEZ10G0r+zEsdebWdskzlzJRfEK
	EPvNc69WUqPnPxadx+B5HZ7J7H01uvgN6fWhy7Fj1n1mks0ZArGxBRyO9RF9rRHTNIsIyV4nfam
	b0Zfye2PvRnbmtwf+KzP/sSbR+kyAqsVqqaHkLMkr0RxHfxtR9Lger93pcmqCEU+u1BVtpEguEZ
	vh4mI4Qq4IXGqA+K4Y0rSofQWsk562z/dCHptjZ8jolyqjGrv+M7vLbELrVuHK0qC1vCGCJR6/p
	aD348gi/gWSkY+TH/6vI7QmEIHOOkJvZAlLGK0cZ9+ZamaAnAhiET23iF4W7IrEeOB8FyA4XA+6
	iR4RNVB+yPKHS2N3zYVzwPFxXqDoXyuUdO2Cu4deR8oYsoHbx9fzrjhjMUTeYRFxiG0mPx3eQoe
	i+XGvbG2nY1GrU9O5eIiwe/QR/9aIfEPRJ1D3BZT2xEO6bXk7+jFHNomiQAFcUHcuLYnpBPG/kB
	Uh7mmhkysDbgnVAdBpl0KIwZBMuVVz4BcJ0n2ZvEC9Hmt52PKTMwi+RyVF08+c6n6RbGoznb
X-Received: by 2002:a05:6000:4211:b0:4c3:5e14:c4 with SMTP id ffacd0b85a97d-4e4e5586cd6mr14555840f8f.11.1797267976480;
        Mon, 14 Dec 2026 09:06:16 -0800 (PST)
Received: from gm-5411 ([193.207.92.227])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d9477sm11242040f8f.28.2026.12.14.09.06.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:06:16 -0800 (PST)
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
Subject: [PATCH v2 3/5] gpio: fxl6408: Support optional power supplies and reset GPIO
Date: Mon, 14 Dec 2026 18:06:01 +0100
Message-ID: <20261214170603.121255-4-gianfranco.mariotti94@gmail.com>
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

Enable the optional vcc and vddio power supplies and pulse the optional
reset GPIO (minimum pulse width and recovery time of 150 ns according to
the FXL6408 / PI4IOE5V6408 datasheets) prior to initializing the I2C
regmap and reading the device ID.

Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpio/gpio-fxl6408.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/gpio/gpio-fxl6408.c b/drivers/gpio/gpio-fxl6408.c
index c82a5242dcedc..7a5b078c395b7 100644
--- a/drivers/gpio/gpio-fxl6408.c
+++ b/drivers/gpio/gpio-fxl6408.c
@@ -7,12 +7,15 @@
  * Author: Emanuele Ghidoli <emanuele.ghidoli@toradex.com>
  */
 
+#include <linux/delay.h>
 #include <linux/err.h>
+#include <linux/gpio/consumer.h>
 #include <linux/gpio/regmap.h>
 #include <linux/i2c.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/regmap.h>
+#include <linux/regulator/consumer.h>
 
 #define FXL6408_REG_DEVICE_ID		0x01
 #define FXL6408_MF_FAIRCHILD		0b101
@@ -105,9 +108,15 @@ static int fxl6408_identify(struct device *dev, struct regmap *regmap)
 	return 0;
 }
 
+static const char * const fxl6408_supplies[] = {
+	"vcc",
+	"vddio",
+};
+
 static int fxl6408_probe(struct i2c_client *client)
 {
 	struct device *dev = &client->dev;
+	struct gpio_desc *reset_gpio;
 	unsigned int val;
 	int ret;
 	struct gpio_regmap_config gpio_config = {
@@ -119,6 +128,21 @@ static int fxl6408_probe(struct i2c_client *client)
 		.ngpio_per_reg = FXL6408_NGPIO,
 	};
 
+	ret = devm_regulator_bulk_get_enable(dev, ARRAY_SIZE(fxl6408_supplies),
+					     fxl6408_supplies);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to enable supplies\n");
+
+	reset_gpio = devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_HIGH);
+	if (IS_ERR(reset_gpio))
+		return dev_err_probe(dev, PTR_ERR(reset_gpio),
+				     "failed to get reset GPIO\n");
+	if (reset_gpio) {
+		fsleep(1);
+		gpiod_set_value_cansleep(reset_gpio, 0);
+		fsleep(1);
+	}
+
 	gpio_config.regmap = devm_regmap_init_i2c(client, &regmap);
 	if (IS_ERR(gpio_config.regmap))
 		return dev_err_probe(dev, PTR_ERR(gpio_config.regmap),
-- 
2.50.1

