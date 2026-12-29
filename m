Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798527664;
	b=0WagIi4DHHlmdp69vRRVbmh+NOmxWZd8QrH6St1+Ey9O1vanvo8lTTmyhTV7FNUXG484
	 sFk4SLt9HB19flyAWas7MgA+0PhRq+TWlgzMFoZ3soWNHHX8Zb67PWkHYwpgoIHsdMHwe
	 Gbz1+fcYbuYaY1fH5SYFhbOcx6pO5kaTTF50msz1kctNk0z2DX+LRJzW3WB0TyOUh20QO
	 O1Zu3tt3w76Q0folJ+ehl/OPtHnCwr7cvv1WJd1vQGdkGmdmYgeELVDtC30qFTrvDxtaX
	 pQg3Fntqc5Zc8x6HaIid88ULNwCGTjuPr7sA1LeurdBJBHa6Z8q8Ahbv6GhoZVQF1SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MPKF+ZEafZ6VoGKvE+2qWRxWNiOKHH57FMH9cvPCC40=;
	b=tGWSF0e6DyuJC1AB+I0SDmIBHCq7f+X6zTf18QnTMusFQyrIZ7KxAD10nJgYklGIlYLf
	 GcNqOBu/muquL82H6r97V2Su+JyOo9LnZjvZcUMsvHHa0triV9xUCAM2pIyJrxJhIOc10
	 aEParLhY6MNVWvr/HxEx1YARqkmL4qmJitHZh7d3et2MGZ9P9eJMp1RH8s/Fkj5/uVks/
	 B2FxLgYO4C5gT91KP3JhO2jgP8scI1N53faLL5RMfE9g7Wst6IhNZBKvokfbsiG0ubXOz
	 ABuCx8CSY+WbMiWiqF2HX4T/ZxLFlYgbrJdoPFOE0mPNTLSA8tZo19vPegcRL+1yTMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ifxaziwP;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70ED6606A683
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 07:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70ED6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ifxaziwP
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38ab327ff1bso3895469eec.0
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 23:01:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798527664; x=1799132464; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MPKF+ZEafZ6VoGKvE+2qWRxWNiOKHH57FMH9cvPCC40=;
        b=ifxaziwPTqEXkCVkziJOjJtbL0XZaY2rIwJMIuGDlKnhKUDZWxMkI/ygKOxPaow144
         keRpj4ixYb+Qkp9rxnqZomfjrGNKghAd9lRtUvZJvAvNPnveQcnyRoiRwx0RRBBpgHVk
         PAlggYTViLehDownh+vV0HHLMNomdFvXjxyUSk3XhuJWsy4e8n+RNdtPB0b1xRZrH6wi
         KEEzzfq9DNFzLrpex/FH4SDwwXHLZIoVKfpatrDt0WAHNkbiN56IwOXOytjrE4xPk6vA
         EkSl0h2W1I0rCkBuOdS/6p8p6eryKHXkOMnDZz0dTdy0rroFurv71Ahcez5zUwfD3r7O
         AKqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798527664; x=1799132464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MPKF+ZEafZ6VoGKvE+2qWRxWNiOKHH57FMH9cvPCC40=;
        b=1NqEsjpWoNiKW7OeM/SGJETuJEqoC+d290WKtdAAVPpgrT+kp/v2gtBFF8ti5dFamO
         YNtucr1Ns0NOJe+d0i8vqg62VQmUledoStAKt4Pd6lQ9/yIsFZH+tEBPz8XOGeIc3cYS
         NNaav0u+v8Rhv7GN3AftpGsyrFrnMl3fHA+Re8bYA+gmqMPsvatGmyxchswRFGtHuxEA
         eleXpMkH8Jo0EulJJPkgzkNKpoFwEqT2yvPxqO80/02AhCrhqwgmgQDTpaDFywmPxMWq
         cQrt5jrv6m2lDxHUZ10JmIf/LekiURvln8+bK+Y6cid8b7MEOBEca/iGTEZUMGDSFR9M
         jInQ==
X-Forwarded-Encrypted: i=1; AL+hErFiKi+3aHvlusEHiFW1frVKX8mDSGJx9+EEQrsi5l8SALZyq7sWg5dceNiLGldZAYLAwWCedgL0es+T@vger.kernel.org
X-Gm-Message-State: AB4q+uH2IXdAGbzjxilqdeHxllFq0uORGEJD75py/ywj1sDVLEjNyEu/
	JhhsniNjJJNvdpxv62JEBKEOS86cATE9b27EHvfVb/hbpJbsYCp7vTA5xaQyDq/R2DOqFoDN
X-Gm-Gg: AZFdTZeQ2994eWNsaBMwAZIUBNC0UPoe2+0TOzXsYn4t2gtkhLfghx6pJX1OGXQYGj8
	GvNsxRA3sik6Nm/dDyjVZRsruDVBJ9a2fJwhuRIBvuIt2epSHmHs+lVIa8UYH0eW8jZJC0o9bW9
	mQe1gqVNKSLbJk1FKXP+3+Y6Lbl4d+L7vZku9zSiDa/WfMmzLYAA6RIDqT9nuZqsQgvK3lpEg/F
	zX74R8yQMXL7pPK4E8k8xKh0XFo1nWqIVzCrhbSmmKvvdNFMK5aGyThOyQ5bg0iRtu7z10KFYmY
	jWeAhNq6hArNaTm7WhedFQDia6n30Mi9LC0zOHd1pdpifmmZA8Ym4LjvWVZnFGfl4055A1TD1pa
	U3NJb9j2i0Yytkgn56N6CaEBBJzkeNdvbdDG5JaAwAYi+LQEZxrOa8owZFAIPHuuXaacRrbV0XO
	AzvN9CLc9kLmn6paAGLloCj1JIsp2dDAS9q4UKjPYiEIxOXK1dLWfcgW8AFZB6mWaClvemjHG2M
	ilrb68sPxwS2bri2H74NN4V9cYbHFla3Pnjz7Zh59pM5vx4W6xFz1z2y0RjBNGuuGg2KI4PRqP2
	re7REhraKLcd6qlOKiRX37sU8Seuz/0xFuNRTYb72TOURM+fM8/DIOdGLm9RFA70OgQ=
X-Received: by 2002:a05:7300:a202:b0:38a:c2d4:6025 with SMTP id 5a478bee46e88-38ad4a71408mr24797180eec.7.1798527663304;
        Mon, 28 Dec 2026 23:01:03 -0800 (PST)
Received: from aaron-m75q ([188.253.120.162])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm95240158c88.10.2026.12.28.23.00.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:01:03 -0800 (PST)
From: Yaozhong Li <yaozhonguwl@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joseph Chen <chenjh@rock-chips.com>,
	Chris Zhong <zyw@rock-chips.com>,
	Zhang Qing <zhangqing@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 2/3] mfd: rk8xx: Release power hold GPIOs in power-off prepare
Date: Tue, 29 Dec 2026 15:00:24 +0800
Message-ID: <20261229070025.647-3-yaozhonguwl@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
In-Reply-To: <20261229070025.647-1-yaozhonguwl@gmail.com>
References: <20261229070025.647-1-yaozhonguwl@gmail.com>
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

Some boards require the SoC's power hold GPIOs to be released before
the PMIC shutdown write. Request the GPIOs before adding MFD children
so a deferred GPIO provider does not require tearing them down again.

The final power-off callback runs with interrupts disabled. Release
the GPIOs in order and wait for the optional settling interval in a
blocking power-off prepare handler. Register it only when GPIOs are
present. Leave the PMIC write in the final power-off callback.

OpenAI Codex assisted with the driver changes and commit message.

Signed-off-by: Yaozhong Li <yaozhonguwl@gmail.com>
---
 drivers/mfd/rk8xx-core.c  | 46 +++++++++++++++++++++++++++++++++++++--
 include/linux/mfd/rk808.h |  4 ++++
 2 files changed, 48 insertions(+), 2 deletions(-)

diff --git a/drivers/mfd/rk8xx-core.c b/drivers/mfd/rk8xx-core.c
index 058cd4ed..7d887b68 100644
--- a/drivers/mfd/rk8xx-core.c
+++ b/drivers/mfd/rk8xx-core.c
@@ -11,6 +11,8 @@
  */
 
 #include <linux/bitfield.h>
+#include <linux/delay.h>
+#include <linux/gpio/consumer.h>
 #include <linux/interrupt.h>
 #include <linux/mfd/rk808.h>
 #include <linux/mfd/core.h>
@@ -667,6 +669,21 @@ static const struct regmap_irq_chip rk818_irq_chip = {
 	.init_ack_masked = true,
 };
 
+static int rk808_power_off_prepare(struct sys_off_data *data)
+{
+	struct rk808 *rk808 = data->cb_data;
+	unsigned int i;
+
+	/* Release the power hold lines before the PMIC shutdown write. */
+	for (i = 0; i < rk808->power_hold_gpios->ndescs; i++)
+		gpiod_set_value_cansleep(rk808->power_hold_gpios->desc[i], 0);
+
+	if (rk808->power_hold_delay_ms)
+		msleep(rk808->power_hold_delay_ms);
+
+	return NOTIFY_DONE;
+}
+
 static int rk808_power_off(struct sys_off_data *data)
 {
 	struct rk808 *rk808 = data->cb_data;
@@ -766,6 +783,7 @@ int rk8xx_probe(struct device *dev, int variant, unsigned int irq, struct regmap
 	struct rk808 *rk808;
 	const struct rk808_reg_data *pre_init_reg;
 	const struct mfd_cell *cells;
+	bool system_power_controller;
 	int dual_support = 0;
 	int nr_pre_init_regs;
 	u32 rst_fun = 0;
@@ -851,6 +869,22 @@ int rk8xx_probe(struct device *dev, int variant, unsigned int irq, struct regmap
 	if (!irq)
 		return dev_err_probe(dev, -EINVAL, "No interrupt support, no core IRQ\n");
 
+	system_power_controller =
+		device_property_read_bool(dev, "system-power-controller") ||
+		device_property_read_bool(dev, "rockchip,system-power-controller");
+
+	/* Request the optional GPIOs before registering the MFD children. */
+	if (system_power_controller) {
+		rk808->power_hold_gpios = devm_gpiod_get_array_optional(dev, "power-hold",
+								      GPIOD_OUT_HIGH);
+		if (IS_ERR(rk808->power_hold_gpios))
+			return dev_err_probe(dev, PTR_ERR(rk808->power_hold_gpios),
+					     "Failed to get power hold GPIOs\n");
+
+		device_property_read_u32(dev, "power-hold-delay-ms",
+					 &rk808->power_hold_delay_ms);
+	}
+
 	ret = devm_regmap_add_irq_chip(dev, rk808->regmap, irq,
 				       IRQF_ONESHOT | dual_support, -1,
 				       rk808->regmap_irq_chip, &rk808->irq_data);
@@ -872,8 +906,16 @@ int rk8xx_probe(struct device *dev, int variant, unsigned int irq, struct regmap
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to add MFD devices\n");
 
-	if (device_property_read_bool(dev, "system-power-controller") ||
-	    device_property_read_bool(dev, "rockchip,system-power-controller")) {
+	if (system_power_controller) {
+		if (rk808->power_hold_gpios) {
+			ret = devm_register_sys_off_handler(dev, SYS_OFF_MODE_POWER_OFF_PREPARE,
+							    SYS_OFF_PRIO_HIGH,
+							    rk808_power_off_prepare, rk808);
+			if (ret)
+				return dev_err_probe(dev, ret,
+						     "failed to register poweroff prepare handler\n");
+		}
+
 		ret = devm_register_sys_off_handler(dev,
 				    SYS_OFF_MODE_POWER_OFF, SYS_OFF_PRIO_HIGH,
 				    &rk808_power_off, rk808);
diff --git a/include/linux/mfd/rk808.h b/include/linux/mfd/rk808.h
index 7ffc904c..eda111e4 100644
--- a/include/linux/mfd/rk808.h
+++ b/include/linux/mfd/rk808.h
@@ -1459,6 +1459,8 @@ enum {
 	RK818_ID = 0x8180,
 };
 
+struct gpio_descs;
+
 struct rk808 {
 	struct device			*dev;
 	struct regmap_irq_chip_data	*irq_data;
@@ -1466,6 +1468,8 @@ struct rk808 {
 	long				variant;
 	const struct regmap_config	*regmap_cfg;
 	const struct regmap_irq_chip	*regmap_irq_chip;
+	struct gpio_descs		*power_hold_gpios;
+	u32				power_hold_delay_ms;
 };
 
 void rk8xx_shutdown(struct device *dev);
