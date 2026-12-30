Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619087;
	b=c9icvPtWDmtxG3s+AxaGGgEesN7P1oJHteaD5KFpnC66RyC4Qu3KQZf8o0WVTsPX8B2f
	 B4CMcjH4ofJoOEtQdHDdcboLkOhtKs2q8tTUeuF0RII5XAq7dejOtDkn6FK2680W9W5N1
	 RLVvjItnIw3YMBpLipY9Tm39AeSivLdNBMDMebkd3XRikBCfMMbtPzagBBdwYevo/UeIa
	 jIcWEGG5RcT5EGfWiaRdvzsHcjKL5RzQ/zA1Gg03CH8/9n+s+3YM+6ijNy6oQpbUaVzAS
	 HX78tB9Qd2ftPnwscWLvsbBuggg73URyoPt3HYXahTug8n7vcVF9+dF0y9w8R8IwxkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I4apGqIeo/QNK4eJ1cAHcfI5M/VR3mpW6yY7g2GbMrU=;
	b=MzvBY+pZ8meGiWLij8xxHWgtXqt6ogJUSLmgBJgO0Chx62UowxVCZtTV720d6YHXjPrX
	 R7DRaXbJXttLjVnaZeV+3NYeyfHUnRrPuP2qYQUccJZBfx6DO8qS4fxj1sm9dfnJOe5ps
	 kg5meDGOKPUOXMfAJtHtSjb3O4fuq+q9sMTUIv2XMP6AzMa9C/5/oGTd/VCD1wzhhV77H
	 W2quxuZPqzoqQYBQPvFPeqU5q1XXwduhT5BlX7OQhTPGwsDJ3lcBJBZkdB2J/pnUMrVad
	 N3tKbleT1X6Yke/tQvRVSRmXuQZQ7GK5A/2p3NEE5mIigJYAOlstmGDbgfjB6fkv4nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8kBbGjN;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E01EC606A335
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E01EC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8kBbGjN
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f715e64388so42036705ad.0
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 00:24:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619086; x=1799223886; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I4apGqIeo/QNK4eJ1cAHcfI5M/VR3mpW6yY7g2GbMrU=;
        b=A8kBbGjNIa2S8VV4cll+HVYoKMVMMTHifhZ2ayhigdF47pMUiLRVtNAkIG+uZw8lZs
         gbaSD2wgxz+BS1uZIwf//EdMYTxApBO/p9tm0dlmLPoT2HYAwA5f+2KNZZqUyijejWUk
         CshpwuBT6D3JGmbEV7l/37swY2jkzdYUdmGKH34R8y1TsliCNdGnDUXcojTybnX+tpZs
         pJMZYtzacX+Zwq2wL0GNWkjiQpIOzceeQm2gubhxqCmvloD/m5T1NKtJUD5JdxewDJt2
         lqvGUTQ2oJihLTDoIVoQIt/efCP5a+62B8CphPFsdCTLuLp4s7RO7mvyX41SgYH8/eq/
         NqnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619086; x=1799223886;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I4apGqIeo/QNK4eJ1cAHcfI5M/VR3mpW6yY7g2GbMrU=;
        b=pfB4mH4EwAmecxa9j9uQx/nSDAhuxC4/YrhZjiBT8ko3+v4ip+DNE/xFuUHaEApaE9
         xukUbaB245Obc9LsXe3Qve3c/6awUsTeNtar7LOFdOAC5egwDl7xaDHG+1VP5qaQiKoE
         W1zkajwf2OcgrUyojxkqWs3iXCGvCbalcyZypv1WX648b8ZtOBcMbRrzQUQxHufhRXZ8
         lzUbbFdnrfwLzs42XO9PRt8LTFfs8HBs8WyIw38GqySdm6nFIE5a9maJtcN++/cru7G3
         xMwOuXLxwH9sahSTnYrorqCxdeBb2vYF0wp0sQywGxDymVmgMy90DVXmQzjHAwi8exj/
         ufGA==
X-Forwarded-Encrypted: i=1; AL+hErGsfjmgqcE7mMybGaige9C9a4zMEgGE14sgsd1Ycb8ojXxw95jLMd64AtT2zdrtdrp9Bs8t+JKvbCuQ@vger.kernel.org
X-Gm-Message-State: AB4q+uF7clu5jhjyTYciFPcs1x0LcuGCh2DGyoOlU6fwCLutrwzS1Ye3
	vWECZYKZgt58eS59e/HywRlydFM86PTqB7U/XvEOYMZcT8t2CF5DMMCr
X-Gm-Gg: AZFdTZdeBSsXCdslDjCEXEZdHfZOnv44nRNh2Qv5N72C3n9Jp0GnQ3YP/FQXrJ5sNGp
	8Ks9Yz2INfLaGwl4vGaiwkhcjg3Vw4t1GTR/eBX5upS0lHzOE7ZQqPQvuTq2Il7k+Gb1CyI6VQY
	dOi3pHZltNSgG4hqIgt/hg+8torWv1dg7ryxANPiM9yPivlOkBFvkm81t3o4aAAEYbRKEWMWwQ0
	dlPY3wLejdp1uXMzWFvXSpivKOI/cectzC808AxS7F7PqC1m2j5adbUYNid83Ih7IoS0VKWnfoq
	ES12YrbDLwH5EiVpra1ywLbhgf4xjBNRnHqdqKxSP1vsTT1HHEQyEDfOeCnsTUUMPJYJawtqekP
	hKFAhhXp9ogemtjpNAPMrOn3h6ii06xS51bZfN8KNK0/mihIByAlQsjBXgUv6iYedGAyJ0+GziB
	OR5BYe2as9BUNZybFrW+7lb+KZBxxHsJEQorW/lRQkFCbqirtKvhmiNb9akHvqJPHoVq2xh1Icn
	zu4I4JlnE6ewMSq+97zImoUNNkX01BXHRU3jwxpg/nOj22NXN2hvRct7fDtt9m4npyIYf2yIS2i
	EQeWXr4bREN6UiFIfKE9siZ/QsV4VPjSnsEjKE+DBr2Iz0T4C5vXJfNtUU5ivr1n6OS0jyh2NBT
	YNlzfhnEd+juqmLPSOIogXw==
X-Received: by 2002:a17:903:2f85:b0:2f7:58be:d904 with SMTP id d9443c01a7336-2f7722eb14emr216656785ad.42.1798619086163;
        Wed, 30 Dec 2026 00:24:46 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm213826705ad.28.2026.12.30.00.24.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:24:45 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 06/12] iio: accel: bmi088: support interrupt trigger type and open-drain
Date: Wed, 30 Dec 2026 16:23:27 +0800
Message-ID: <20261230082334.1664618-7-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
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

The BMI088 accelerometer interrupt pins support active high or active low
polarity and push-pull or open-drain drive, but the driver always
configured them as active-high push-pull.  Boards using active-low or
open-drain interrupt lines could therefore fail to deliver interrupts.

Parse the DT trigger type and drive-open-drain property to configure the
pin and request the matching IRQ flags.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/iio/accel/bmi088-accel-core.c | 48 +++++++++++++++++++--------
 1 file changed, 34 insertions(+), 14 deletions(-)

diff --git a/drivers/iio/accel/bmi088-accel-core.c b/drivers/iio/accel/bmi088-accel-core.c
index e428c0b52f1b..888ea7bd3b26 100644
--- a/drivers/iio/accel/bmi088-accel-core.c
+++ b/drivers/iio/accel/bmi088-accel-core.c
@@ -45,12 +45,10 @@
 #define BMI088_ACCEL_INT_MAP_DATA_BIT_INT2_FWM		BIT(5)
 
 #define BMI088_ACCEL_REG_INT1_IO_CONF			0x53
-#define BMI088_ACCEL_INT1_IO_CONF_BIT_ENABLE_OUT	BIT(3)
-#define BMI088_ACCEL_INT1_IO_CONF_BIT_LVL		BIT(1)
-
 #define BMI088_ACCEL_REG_INT2_IO_CONF			0x54
-#define BMI088_ACCEL_INT2_IO_CONF_BIT_ENABLE_OUT	BIT(3)
-#define BMI088_ACCEL_INT2_IO_CONF_BIT_LVL		BIT(1)
+#define BMI088_ACCEL_IO_CONF_BIT_ENABLE_OUT		BIT(3)
+#define BMI088_ACCEL_IO_CONF_BIT_OD			BIT(2)
+#define BMI088_ACCEL_IO_CONF_BIT_LVL			BIT(1)
 
 #define BMI088_ACCEL_REG_ACC_CONF			0x40
 #define BMI088_ACCEL_MODE_ODR_MASK			0x0f
@@ -565,10 +563,11 @@ static int bmi088_accel_get_irq(struct device *dev, int irq,
 	return irq;
 }
 
-static int bmi088_accel_config_irq(struct bmi088_accel_data *data)
+static int bmi088_accel_config_irq(struct bmi088_accel_data *data,
+				   bool irq_active_high, bool irq_open_drain)
 {
 	struct device *dev = regmap_get_device(data->regmap);
-	unsigned int reg, mask;
+	unsigned int reg, mask, val;
 
 	dev_dbg(dev, "using interrupt pin %s\n",
 		bmi088_accel_int_pin_names[data->irq_pin]);
@@ -576,11 +575,17 @@ static int bmi088_accel_config_irq(struct bmi088_accel_data *data)
 	reg = (data->irq_pin == BMI088_ACCEL_PIN_INT1) ?
 		BMI088_ACCEL_REG_INT1_IO_CONF : BMI088_ACCEL_REG_INT2_IO_CONF;
 
-	/* Enable the interrupt output driver, active high push-pull */
-	mask = BMI088_ACCEL_INT1_IO_CONF_BIT_ENABLE_OUT |
-	       BMI088_ACCEL_INT1_IO_CONF_BIT_LVL;
-
-	return regmap_update_bits(data->regmap, reg, mask, mask);
+	/* Enable the interrupt output driver with the requested polarity */
+	mask = BMI088_ACCEL_IO_CONF_BIT_ENABLE_OUT |
+	       BMI088_ACCEL_IO_CONF_BIT_OD |
+	       BMI088_ACCEL_IO_CONF_BIT_LVL;
+	val = BMI088_ACCEL_IO_CONF_BIT_ENABLE_OUT;
+	if (irq_active_high)
+		val |= BMI088_ACCEL_IO_CONF_BIT_LVL;
+	if (irq_open_drain)
+		val |= BMI088_ACCEL_IO_CONF_BIT_OD;
+
+	return regmap_update_bits(data->regmap, reg, mask, val);
 }
 
 static irqreturn_t bmi088_accel_trigger_handler(int irq, void *p)
@@ -656,19 +661,34 @@ static int bmi088_accel_trigger_probe(struct bmi088_accel_data *data,
 				      struct iio_dev *indio_dev, int irq)
 {
 	struct device *dev = regmap_get_device(data->regmap);
+	bool irq_active_high, irq_open_drain;
+	unsigned int irq_type;
 	int ret;
 
 	irq = bmi088_accel_get_irq(dev, irq, &data->irq_pin);
 	if (irq < 0)
 		return irq;
 
-	ret = bmi088_accel_config_irq(data);
+	irq_type = irq_get_trigger_type(irq);
+	if (irq_type == IRQF_TRIGGER_FALLING) {
+		irq_active_high = false;
+	} else if (irq_type == IRQF_TRIGGER_RISING) {
+		irq_active_high = true;
+	} else {
+		dev_err(dev, "Invalid interrupt type 0x%x specified\n",
+			irq_type);
+		return -EINVAL;
+	}
+
+	irq_open_drain = device_property_read_bool(dev, "drive-open-drain");
+
+	ret = bmi088_accel_config_irq(data, irq_active_high, irq_open_drain);
 	if (ret)
 		return ret;
 
 	ret = devm_request_irq(dev, irq,
 			       bmi088_accel_data_rdy_trig_poll,
-			       IRQF_TRIGGER_RISING,
+			       irq_type,
 			       "bmi088_accel_event",
 			       indio_dev);
 	if (ret)
-- 
2.56.1

