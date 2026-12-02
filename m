Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=63.250.43.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232669;
	b=jMyB41J8v7Cr8WZaYYD3R+6JHuwFY5Q5mo3zq2NyOTe9zyNbnWC6xF7mHJPM1VOvYchd
	 uWYsIufyGUK3LpmFEofKjSKBYKbEK5oco6BQqxwjg1M3aSMJNVCqrt5iVJOOGHSXtEcM0
	 Sepp1ew0/J5E6VYOqgPIWtMkCyam6yQS4t0jn7N7FS5ROzW2Bb4yt146H3j16cwnZ0ozn
	 kjxG5sgywTQIbAYReUqYJawkXFcp6z8oT80ZPOBAS2WHXyhSfW9l06EEuLxE2iWu5vEea
	 QJxOiM3JesNgXAaxZabEYblJW8xxnD05W8r/tNIvLobrQZBoseC8ZJceyEssbWNq7iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232669;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=WTSmgimmYhdLljHnkrGQg2PMrm+ibGoecXAJclFXoLg=;
	b=BnIdsi6X85KpqBBdN6gR6Xq8QF1cw9pMYvtCR0nCfVouuBcFWfXo2FeJDT9usGbKMm5D
	 jf9CvxYRvTBqL6er7PFO+KUcNoJT1/OhGqggMIZQtPZ15YGx7fpXBrvMUWaq0R6P1u1oe
	 hp6063Wy2zPQ3sMN8cYNs5mcbNlKLIXtSNrxKPoYyvaF3u7zcRZPX2V3Y57tEhT9ZjRc4
	 V+w7nIK6UlBtX3l02qb36qGRha8lbHOzfjtD74LGoCzV71DivdZ2UAF77W6wYnNDuWkj3
	 9IgwyR3lwNxif+JsvHsaL8ljNKNOu7HqoQ1jFSl0nx5BfPodkv2Pd02IU3enckBZp9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrispinetinega.com;
	spf=pass smtp.mailfrom=chrispinetinega.com;
	dkim=pass header.d=chrispinetinega.com header.i=@chrispinetinega.com header.a=rsa-sha256 header.s=default header.b=eGTrabmc;
	arc=none smtp.remote-ip=63.250.43.91
Received: from out-2uec-a91.jellyfish.systems (out-2uec-a91.jellyfish.systems [63.250.43.91])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F97606A325
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 17:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6F97606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chrispinetinega.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrispinetinega.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=chrispinetinega.com header.i=@chrispinetinega.com header.a=rsa-sha256 header.s=default header.b=eGTrabmc
Received: from mail.privateemail.com (unknown [62.8.90.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.privateemail.com (Postfix) with ESMTPSA id 4jflCL0K7Nz8sWN;
	Wed, 02 Dec 2026 17:30:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chrispinetinega.com;
	s=default; t=1796232646;
	bh=WTSmgimmYhdLljHnkrGQg2PMrm+ibGoecXAJclFXoLg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=eGTrabmcQdkSfMcZ5/J8MyCVgoEW6OjcW3LFUf1Xlz6HCveZJZY54VdeI/98icexX
	 cKIPifklZUcrLYLcdFUlCElj+Fyuhl4t8Ewpfcvs+ogSjGpcjXd64YIfMFIay9gVNQ
	 yeRdhG1UQd4kAlGKX3mwO+LGe1CPH2WD0L3SUJvE6qdPj+5XZtg5OWRqXqDXgfApef
	 4Pfffeuj2t2kHqGfQJMS5lmTBGyv6srjjbVciFp97VNAvsmsbeezMfdUE/4FkFTVv/
	 qoW//zrPvsWrxz78pWAid0aNBeCT+jXPwJTXLL0zBtbK8G5ANQ9x0akFADTd6MCqFi
	 +F4v6X79eLIEA==
From: Chrispine Tinega <dev@chrispinetinega.com>
To: Lee Jones <lee@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>,
	Tony Lindgren <tony@atomide.com>,
	Jerome Neanne <jerome.neanne@baylibre.com>,
	Markus Schneider-Pargmann <msp@baylibre.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-omap@vger.kernel.org,
	mfd@lists.linux.dev,
	Chrispine Tinega <dev@chrispinetinega.com>
Subject: [PATCH v3 3/3] mfd: tps65219: Keep running past the warm threshold when asked
Date: Wed,  2 Dec 2026 20:29:35 +0300
Message-ID: <20261202172935.1641341-4-dev@chrispinetinega.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202172935.1641341-1-dev@chrispinetinega.com>
References: <20261202172935.1641341-1-dev@chrispinetinega.com>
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
X-Envelope-From: dev@chrispinetinega.com

When the devicetree sets ti,no-warm-shutdown on a TPS65219, set the
four SENSOR_x_WARM_MASK bits in MASK_CONFIG at probe. The PMIC then
reports a warm die instead of powering the board down, and powers off
only at its hot threshold.

The masks are loaded from the PMIC's NVM at every power-up, so they are
set on every probe.

Signed-off-by: Chrispine Tinega <dev@chrispinetinega.com>
---
Changes in v3:
- Use dev_err_probe() on the regmap_set_bits() failure path. (Lee)

Changes in v2:
- None.

 drivers/mfd/tps65219.c       | 14 ++++++++++++++
 include/linux/mfd/tps65219.h |  6 +++++-
 2 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/mfd/tps65219.c b/drivers/mfd/tps65219.c
index 3af0020324b3..5897561bac36 100644
--- a/drivers/mfd/tps65219.c
+++ b/drivers/mfd/tps65219.c
@@ -507,6 +507,20 @@ static int tps65219_probe(struct i2c_client *client)
 		}
 	}
 
+	/*
+	 * The warm masks are loaded from NVM at every power-up, so they are set
+	 * again on every probe. With a sensor unmasked, the PMIC powers down at
+	 * the warm threshold; with all masked, only at the hot threshold.
+	 */
+	if (chip_id == TPS65219 &&
+	    of_property_read_bool(tps->dev->of_node, "ti,no-warm-shutdown")) {
+		ret = regmap_set_bits(tps->regmap, TPS65219_REG_MASK_CONFIG,
+				      TPS65219_REG_MASK_SENSOR_WARM_MASK);
+		if (ret)
+			return dev_err_probe(tps->dev, ret,
+					     "Failed to mask warm shutdown\n");
+	}
+
 	ret = devm_regmap_add_irq_chip(tps->dev, tps->regmap, client->irq,
 				       IRQF_ONESHOT, 0, pmic->irq_chip,
 				       &tps->irq_data);
diff --git a/include/linux/mfd/tps65219.h b/include/linux/mfd/tps65219.h
index 5a6be84e2c44..688173044510 100644
--- a/include/linux/mfd/tps65219.h
+++ b/include/linux/mfd/tps65219.h
@@ -196,7 +196,11 @@ enum pmic_id {
 #define TPS65219_REG_MASK_UV_BUCK3_UV_MASK		BIT(6)
 #define TPS65219_REG_MASK_UV_RETRY_MASK			BIT(7)
 /* MASK Config */
-// SENSOR_N_WARM_MASK already defined in Thermal
+#define TPS65219_REG_MASK_SENSOR_3_WARM_MASK		BIT(0)
+#define TPS65219_REG_MASK_SENSOR_2_WARM_MASK		BIT(1)
+#define TPS65219_REG_MASK_SENSOR_1_WARM_MASK		BIT(2)
+#define TPS65219_REG_MASK_SENSOR_0_WARM_MASK		BIT(3)
+#define TPS65219_REG_MASK_SENSOR_WARM_MASK		GENMASK(3, 0)
 #define TPS65219_REG_MASK_INT_FOR_RV_MASK		BIT(4)
 #define TPS65219_REG_MASK_EFFECT_MASK			GENMASK(6, 5)
 #define TPS65219_REG_MASK_INT_FOR_PB_MASK		BIT(7)
-- 
2.53.0

