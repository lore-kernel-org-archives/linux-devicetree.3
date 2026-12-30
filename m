Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619082;
	b=TbT/RmoHhbxxcS4GBITINXu96tOH4RlvZGZUDe/ZZsun3T5Kl4Don0puj3YvxRos76K4
	 2XzbnXeZD7e0bAKFfp6wD5pk2gq7E8ICBMRGBfqXqKZz4UJtDF/hoTyzz2jfWQL4XD1CR
	 9Pj1aPR0NEspptBJEPluvxMnrKYFimksZYUVQx/jTdBIfLby7G5hj+wSxxPWt1OqkU3rB
	 4OWOQ5+dR+x3nsNfoNCs9bnUZaS5HJ99UhczNoNqISJDPCwwFhpBpL+gfkT8VoFTg+I4y
	 5XPWgg7q09VXAS0KXJOkTsEJPGAReEX9BZBdUbX+TGEBsuUW4TSqy+6EL2xkO6AjRSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8qhZJKJBpQKpAua/TmMUJI4GCKwDsllrJ1d7fy9euI4=;
	b=Wz/jOA+JWOAXugjot5Tdp+L1AI0PcokYkxATwfa6WU8wDEQWsIoZXlN81AitLxkSaNHh
	 aF2zTiF2SC6KigFpM4oMbIfarmngAfDe4lGx1rRU3FYWeZd8fokfqiTHPF9tDVqZVVXy2
	 QVwdvwbkzaEM0WqgHCUTVjxKLVOEnLE0SYGwNTQdVOCIr/LInNYsK3rpSTIH2PotXtfHU
	 sAbXBezvfP/1vv1bEi4Lysa8EPnw6rUo+QL/cSNOkbjnv/1jpaNsurNOKarvy+grD/xYP
	 xQbieGy0GlxpYjfq3IBN/yhAtKhv4m9NNxWH1fv9+1GKiE0Ing4pQfUPPSZ3akORfSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YeaveiD5;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3989606A683
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:24:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3989606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YeaveiD5
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f7309e15a4so57152285ad.3
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 00:24:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619081; x=1799223881; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8qhZJKJBpQKpAua/TmMUJI4GCKwDsllrJ1d7fy9euI4=;
        b=YeaveiD56YIwX6EIb4Qi7VWoi8VKM9dnHe35bRUqjd8ISDLpz5HoakmoW2BfHsstJo
         m5xAsQ59p256lFcGqkf9jqfG/6O+rP5LHcQQ/VuLQVy1t0wXyHOWg681BIyGw8FMhfy9
         Q05JXvninfiM1Lxz39179sQ/83ZfX2LMLBTj/bEDgPmG84TJsMEh/IJ75Sw+rQnDs6d9
         6Qg4WBLFg2gj07utmqRFOdswKbNqN+dCq2FVsVMkivIgajvCh4NVBe0yrvUs9cigOGFS
         /PUzcruBXrdOlb74z0PzexrwKJSJOunuwlJnHgDLnRAQrgvKfXGOPiqf5Ph48EkHK0qb
         tPLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619081; x=1799223881;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8qhZJKJBpQKpAua/TmMUJI4GCKwDsllrJ1d7fy9euI4=;
        b=lnQlUokSQVI6xOagZShJ6WwFKcmnZC5GLW/D0TBht0r42FYM+wsO86ptuAM2gKnhlV
         fiLiQW2cg4xqFqTkSW6VaqKHDxfgFZl4+HhR4O1TGYFj0HDW2maaW1TRKAU6IUq2Y4uS
         xevrPjELO8pZ0zOtkLxrZonxIdLJmBLpaysxGC93c4PY8kUYS5x632OJp6Y3vwKbwJEp
         qklKi66YOTQ2v7FsJP+xvZWx6WkApjGmN+eEVW4qycofdmVIft1WlfORxUe8zPfYXVSi
         Y/8o1C4mtgPJX4SB9FXhV5Ux1tm5dI99j25+tt8+MZyoVvskicTI4D14h/QamxZPgfGM
         UDYQ==
X-Forwarded-Encrypted: i=1; AL+hErGTK9NX8oTffabl6qFvItVZ5jbW29whLSlmPuCEKt84nvAk2ahgj0Qzn6DI3/K5Qq4rvekpcVthDXW0@vger.kernel.org
X-Gm-Message-State: AB4q+uHclYem3HE2H91aqLfZIgu7Zz/YR3BEwS0romfe6lw1H4OUM5PH
	S/Xqb6n6Ld4okhNt81lZ8mPsgDkgYZ2LRudqhczrs0Neg2QxrPnrb9/2
X-Gm-Gg: AZFdTZfMCnetIoidiCzcBlU8hAhOhZEGVQ7xYEZ6q29T36WcjmMeDBUCPIfaVq8OOAW
	xDI6oJ1NBaX/owYPHdGdEmBJ8tCyaCmar6B8IFr9KBj6H9yBJiT5oRIiHKqYwcIXhb6NkQ8sOwv
	Oq46BFHhZ7yIcaFcJpagPppcvbHE39gx1Lo41H7YEqC5WQfAATMwirRUYzLSHTDNnyBH2inzA9W
	lFhTZ62W/qkJSjONDeadEVTVdTpDof/Jx88JGeItezQeTj2ztsv+fgbLRRfAG8Y1mkyhIdezACN
	y/u+VQE5nxbbFciFf+dI+gCJydiOE+hLtm7zCDgKXKbBM5BTC4vIrsGkco6Zfw4HKH+wOd+kyis
	Lb1OL8bBxw9wvR+cxgGjZoDCoPaWuRS/M5i+5698knd04hQji6G/KWlt0v23o7AiXEVoG4G8bAX
	OcP1QYjeNoa3DP0smh1u0t8WcO8b9SuUyW6vT1N9HlcZVk9HL/MZCxx71VhrUf1xaVzV7ajqgHx
	qYQMvoE6C0JwMfq2AbDYaESsdy2cnq+ow602gxNPEhlvGk7etGt5zfgR5fxAsNSx2Q4rWqrdWLk
	yCnFdUyojsm5j9E9UsCD41qUZ/NFeurxScx7+fUW9uCLYJED+NtwwH3xf5+Bdb1V3J2Is7T7sHs
	KS4J+hOcfmAxu3qKbaADJ/A==
X-Received: by 2002:a17:902:e805:b0:2f7:4352:8b91 with SMTP id d9443c01a7336-2f77238f322mr220821435ad.52.1798619081005;
        Wed, 30 Dec 2026 00:24:41 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm213826705ad.28.2026.12.30.00.24.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:24:40 -0800 (PST)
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
Subject: [PATCH 05/12] iio: accel: bmi088: support INT1/INT2 interrupt pins
Date: Wed, 30 Dec 2026 16:23:26 +0800
Message-ID: <20261230082334.1664618-6-jerrysteve1101@gmail.com>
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

The BMI088 accelerometer can route its data-ready interrupt to either
INT1 or INT2, and boards wire different pins.  Always configuring INT1
means a board using INT2 gets no data-ready interrupts.

Select the wired pin through interrupt-names, defaulting to INT1, and
map the data-ready interrupt to the selected pin.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/iio/accel/bmi088-accel-core.c | 70 ++++++++++++++++++++++++---
 1 file changed, 63 insertions(+), 7 deletions(-)

diff --git a/drivers/iio/accel/bmi088-accel-core.c b/drivers/iio/accel/bmi088-accel-core.c
index ea4c4acc5eed..e428c0b52f1b 100644
--- a/drivers/iio/accel/bmi088-accel-core.c
+++ b/drivers/iio/accel/bmi088-accel-core.c
@@ -20,6 +20,7 @@
 #include <linux/module.h>
 #include <linux/pm.h>
 #include <linux/pm_runtime.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/slab.h>
 #include <linux/unaligned.h>
@@ -40,6 +41,7 @@
 
 #define BMI088_ACCEL_REG_INT_MAP_DATA			0x58
 #define BMI088_ACCEL_INT_MAP_DATA_BIT_INT1_DRDY		BIT(2)
+#define BMI088_ACCEL_INT_MAP_DATA_BIT_INT2_DRDY		BIT(6)
 #define BMI088_ACCEL_INT_MAP_DATA_BIT_INT2_FWM		BIT(5)
 
 #define BMI088_ACCEL_REG_INT1_IO_CONF			0x53
@@ -88,6 +90,16 @@ enum bmi088_accel_axis {
 	AXIS_Z,
 };
 
+enum bmi088_accel_int_pin {
+	BMI088_ACCEL_PIN_INT1,
+	BMI088_ACCEL_PIN_INT2,
+};
+
+static const char * const bmi088_accel_int_pin_names[] = {
+	[BMI088_ACCEL_PIN_INT1] = "INT1",
+	[BMI088_ACCEL_PIN_INT2] = "INT2",
+};
+
 static const int bmi088_sample_freqs[] = {
 	12, 500000,
 	25, 0,
@@ -135,6 +147,7 @@ struct bmi088_accel_data {
 		aligned_s64 timestamp;
 	} scan;
 	struct iio_trigger *dready_trig;
+	enum bmi088_accel_int_pin irq_pin;
 	bool dready_trigger_on;
 };
 
@@ -513,22 +526,61 @@ static const unsigned long bmi088_accel_scan_masks[] = {
 static int bmi088_accel_set_new_data_irq(struct bmi088_accel_data *data,
 					 bool status)
 {
+	unsigned int mask;
+
+	/* Map the data ready interrupt to the selected INT1/INT2 pin */
+	mask = (data->irq_pin == BMI088_ACCEL_PIN_INT1) ?
+		BMI088_ACCEL_INT_MAP_DATA_BIT_INT1_DRDY :
+		BMI088_ACCEL_INT_MAP_DATA_BIT_INT2_DRDY;
+
 	return regmap_update_bits(data->regmap, BMI088_ACCEL_REG_INT_MAP_DATA,
-				  BMI088_ACCEL_INT_MAP_DATA_BIT_INT1_DRDY,
-				  status ?
-				  BMI088_ACCEL_INT_MAP_DATA_BIT_INT1_DRDY : 0);
+				  mask, status ? mask : 0);
+}
+
+static int bmi088_accel_get_irq(struct device *dev, int irq,
+				enum bmi088_accel_int_pin *pin)
+{
+	int pin_irq;
+
+	*pin = BMI088_ACCEL_PIN_INT1;
+
+	/*
+	 * Prefer INT1, then INT2.  Without interrupt-names, keep the bus
+	 * IRQ and default to INT1.
+	 */
+	pin_irq = fwnode_irq_get_byname(dev_fwnode(dev), "INT1");
+	if (pin_irq == -EPROBE_DEFER)
+		return pin_irq;
+	if (pin_irq > 0)
+		return pin_irq;
+
+	pin_irq = fwnode_irq_get_byname(dev_fwnode(dev), "INT2");
+	if (pin_irq == -EPROBE_DEFER)
+		return pin_irq;
+	if (pin_irq > 0) {
+		*pin = BMI088_ACCEL_PIN_INT2;
+		return pin_irq;
+	}
+
+	return irq;
 }
 
 static int bmi088_accel_config_irq(struct bmi088_accel_data *data)
 {
-	unsigned int mask;
+	struct device *dev = regmap_get_device(data->regmap);
+	unsigned int reg, mask;
+
+	dev_dbg(dev, "using interrupt pin %s\n",
+		bmi088_accel_int_pin_names[data->irq_pin]);
 
-	/* Enable the INT1 output driver, active high push-pull */
+	reg = (data->irq_pin == BMI088_ACCEL_PIN_INT1) ?
+		BMI088_ACCEL_REG_INT1_IO_CONF : BMI088_ACCEL_REG_INT2_IO_CONF;
+
+	/* Enable the interrupt output driver, active high push-pull */
 	mask = BMI088_ACCEL_INT1_IO_CONF_BIT_ENABLE_OUT |
 	       BMI088_ACCEL_INT1_IO_CONF_BIT_LVL;
 
-	return regmap_update_bits(data->regmap, BMI088_ACCEL_REG_INT1_IO_CONF,
-				  mask, mask);
+	return regmap_update_bits(data->regmap, reg, mask, mask);
 }
 
 static irqreturn_t bmi088_accel_trigger_handler(int irq, void *p)
@@ -606,6 +658,10 @@ static int bmi088_accel_trigger_probe(struct bmi088_accel_data *data,
 	struct device *dev = regmap_get_device(data->regmap);
 	int ret;
 
+	irq = bmi088_accel_get_irq(dev, irq, &data->irq_pin);
+	if (irq < 0)
+		return irq;
+
 	ret = bmi088_accel_config_irq(data);
 	if (ret)
 		return ret;
-- 
2.56.1

