Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607276;
	b=k/41TczCfOBgOJLIFqjp8z8cPHS8RuI1qcSeMhIIQSu9c4ehWtNO24cy/9sjkFeqMcX1
	 eDJKVW4gMtHpplwwMznb9RhGsteDEZYSVS3BbFQocy7xWvZMuMeGJl6cXU8CFKnQYH6TG
	 QkJC2rISA5OAxAJ1I761W0H8AOUgL5xQ8AjZ4+SzHXr2uc7zIn+Xh87dg2+GinngV6A/J
	 4X39z23NT+5orUjea8T4wduu5v7aHl2nTQUW53GBp0neROL6Zf7q08UncKAikbDEBiAAL
	 iHj6rng8pKdxEyv6Tk7RWhZ4/QO1hbOO6xj3gC3/MmlCglAdLKHisHvRlWGgMErXvLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ARaVpLDPpBDBUdMfTzOkhtjlTHYUOstc56pSAWHXzfw=;
	b=VrDrGUyzANdnUBh3sCqRujPNowRKFYydH19Ljbfdxzglz6kWKtQorZnW/QD8txYZGLSX
	 7xS3Gach/jxAWlr+8izMYaLq7RjfiKOFqycOmr+qoOcClN9W9sA8YKUECzlJQV3JoDgTu
	 sSRqexbn6t4eZDzXc/GE+JHGKpIBAG/2oMg5SGLbpQfwR9zYWWjT49olpm4Ovg/DsvIMU
	 c3phbRwy0cSr+1utWL9CkG0J8qGz7+XA+5zhf47/FDitrI+ZexckKuXhKEhtSWWL3J0f0
	 M0QBskoM9XiBeuzIVmUxCmtrxokP4T74LlwKMjI/j/pOhmgLHMvDAyzCh76qgoSiHOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uer2rydZ;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75C9A606A6A8
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:21:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75C9A606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uer2rydZ
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f4f5bf835dso15652555ad.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:21:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607270; x=1798212070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ARaVpLDPpBDBUdMfTzOkhtjlTHYUOstc56pSAWHXzfw=;
        b=uer2rydZ8RdNhiGHk5nFezwz86zndHeRiTmc/WomsDu/rKAROQWRosoDxd0Jf24cBX
         mSqYxNpq2F8r2GQhzA7VRQtuEqhDEfFgkSkbKscVaTNqRNKQ/H7ucUjJKqEMlVre2i/g
         uWZWSD1QZQyYVfMeVnKawxVMOvOYXvbP5fixrUFU8Pq0e9A40p838g2aZcIJpuP3GFwN
         6nfbkXyJfiC9AkV6W7sotMnCr9zeIiVBN6q6hgbvCPotLC2Y3kMCU+tCH5Gvkprn4b2x
         Q4wv71O+tVLSHYtwGGIgFJdLPBS6fkHhJDVnU6JPWCjYYHlWTYLn2+Dn8yoHFkHYbQwY
         8D4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607270; x=1798212070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ARaVpLDPpBDBUdMfTzOkhtjlTHYUOstc56pSAWHXzfw=;
        b=wPSBYp/JV1V9zCohHtVmXsuU0LnPAv3cIamR/RC7sH77sddrmJ+TuXxDNXGVl+hM2u
         YL5toFm/E0asV3/ZHQV3IOV6NOrKRWbnFr5BZLkeAn8xzdwnP2FCkfLJeMvgjyYIekVS
         IEzLtB4cQOauMtNw4JSSR6MdubQEi01XhU4rv0T4qnCwpaMdTq7MxWznH3icqYkIk1dO
         LnDXrNb9ZBhQkM3fxNS5W3kKkVP0lUG+JH0qxvG+ZNVDbfC0xaK7Wn+/HamuIoDvrJBL
         uLZMmQp9eDTez5ZZ4+pDh6rjRvWFLoA1hG75CeIrAZfatTZsWFBeT8sDWJ0I4Jy1M2CH
         ua5Q==
X-Forwarded-Encrypted: i=1; AL+hErHksXiHPOC2aVQqr2abkYepTYy4pOKMSKPNpq1NDxE3RNxvUlI+tOHdbmjRyvv92dcfr8dq4S1xdEug@vger.kernel.org
X-Gm-Message-State: AB4q+uEWyII8lZe33DrHKbjXYoBnX1IvVM7Btur5q5RHr6+8x5isw9st
	E2UsjxqMielpsC5OOkx3+42Wy8ercCRDHLAwx63XY4m6nR8ytWqCjuB/
X-Gm-Gg: AZFdTZfFs0ZVESrZNlX659r31+tqimV75SYvN77bUtrd8X/v8eBxPdZNcky7KTn5fIL
	g4POuWSzTadI4TfOehhe7HhLcYXfL+JweuGNLyF6ATp6ZB75gi+mM3aVDyCnQ/tCOiGUyuuMPdH
	V7JDEzkPQ6gSIuwK8CV09wVtOUYYtys7k2os+dz+RNeDCTxP/mOjoTHoqeJDHf39HmISaIO6sXW
	lb5LNq/W8GwUnIISlejXbuY8e2dte+pb8uvyxlTgUBqb8invTssl0NKG4M4nfT37RJ6rpEbyO/2
	2mZFrZ0WqanKns0kTr4y6de6dZb+Z5JWoE8cDiiI0pMNpuoBa7Y574jcUOnHkh0izKVz+7GdrU4
	7zCjsVvmwt0s4YyNdYURcu66gtT8WbSKD3UhW+E7P5PHsXute8tbVzDieyFJF07W7q9C1/2BBhk
	UuDLYH/RQYEmSt/t1JgjzC+BgAVGfR/rkhW7g+8mJEyaVBcz7dEcOpqmijvYLEo3ELv0RR2MDUR
	yZ6pU6aPY3E8YtGP1M2LqVcCyI/ZfWB5w7+yAMypIuO6Apl3q1J+AX1N3MkZRX29SZP0VJtpQbB
	bTQcsCbuQ/kN31CALLhZTtrtTQxmc8ef6BjqUDtuW4Zl2heH7pZprlBItvv/hYMiWq12xhbU9mD
	ZZcsnARAmgh8UvJ0rWY6oGNCBSYZDj7idU7JFRx9MqjC+tXHQuC7+jpK20BPvKNzecyQ3ruEfKK
	Q=
X-Received: by 2002:a17:902:cec3:b0:2f5:63ca:fd98 with SMTP id d9443c01a7336-2f56b6c1163mr22685345ad.65.1797607269666;
        Fri, 18 Dec 2026 07:21:09 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm99931605ad.39.2026.12.18.07.21.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:21:09 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v4 6/8] mfd: bq257xx: Add support for Southchip SC8886/SC8886S
Date: Fri, 18 Dec 2026 23:20:20 +0800
Message-ID: <20261218152022.13561-7-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218152022.13561-1-jerrysteve1101@gmail.com>
References: <20261218152022.13561-1-jerrysteve1101@gmail.com>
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

The SC8886 and SC8886S are register-compatible with the TI BQ25703A, so
they reuse the bq25703 regmap configuration. Add them to the I2C and OF
match tables.

The charger and regulator drivers select their register layout from the
compatible string, so a mismatch between the compatible and the hardware
would program the wrong registers. Verify at probe that the ID register
holds the manufacturer ID of the selected part (0x01 for the SC8886,
0x03 for the SC8886S) and the shared device ID 0x66, failing probe
otherwise.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop
---
 drivers/mfd/bq257xx.c | 52 +++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/drivers/mfd/bq257xx.c b/drivers/mfd/bq257xx.c
index 8fd3c859550f..8baeaba9845e 100644
--- a/drivers/mfd/bq257xx.c
+++ b/drivers/mfd/bq257xx.c
@@ -4,6 +4,7 @@
  * Copyright (C) 2025 Chris Morgan <macromorgan@hotmail.com>
  */
 
+#include <linux/bitfield.h>
 #include <linux/device.h>
 #include <linux/i2c.h>
 #include <linux/mfd/bq257xx.h>
@@ -87,6 +88,47 @@ static const struct mfd_cell cells[] = {
 	MFD_CELL_NAME("bq257xx-charger"),
 };
 
+/*
+ * Verify the device ID matches the type selected by the compatible string.
+ * Only the SC8886 family is checked; the TI parts are not.
+ */
+static int bq257xx_check_dev_id(struct bq257xx_device *ddata)
+{
+	struct device *dev = &ddata->client->dev;
+	unsigned int expected, manufact_id, dev_id, id;
+	int ret;
+
+	switch (ddata->type) {
+	case SC8886:
+		expected = SC8886_MANUFACT_ID;
+		break;
+	case SC8886S:
+		expected = SC8886S_MANUFACT_ID;
+		break;
+	default:
+		return 0;
+	}
+
+	ret = regmap_read(ddata->regmap, BQ25703_MANUFACT_DEV_ID, &id);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to read device ID\n");
+
+	manufact_id = FIELD_GET(SC8886_MANUFACT_ID_MASK, id);
+	dev_id = FIELD_GET(SC8886_DEV_ID_MASK, id);
+
+	if (manufact_id != expected)
+		return dev_err_probe(dev, -ENODEV,
+				     "Unexpected manufacturer ID 0x%02x (expected 0x%02x)\n",
+				     manufact_id, expected);
+
+	if (dev_id != SC8886_DEV_ID)
+		return dev_err_probe(dev, -ENODEV,
+				     "Unexpected device ID 0x%02x (expected 0x%02x)\n",
+				     dev_id, SC8886_DEV_ID);
+
+	return 0;
+}
+
 static int bq257xx_probe(struct i2c_client *client)
 {
 	const struct regmap_config *rcfg;
@@ -102,6 +144,8 @@ static int bq257xx_probe(struct i2c_client *client)
 
 	switch (ddata->type) {
 	case BQ25703A:
+	case SC8886:
+	case SC8886S:
 		rcfg = &bq25703_regmap_config;
 		break;
 	case BQ25792:
@@ -119,6 +163,10 @@ static int bq257xx_probe(struct i2c_client *client)
 
 	i2c_set_clientdata(client, ddata);
 
+	ret = bq257xx_check_dev_id(ddata);
+	if (ret)
+		return ret;
+
 	ret = devm_mfd_add_devices(&client->dev, PLATFORM_DEVID_AUTO,
 				   cells, ARRAY_SIZE(cells), NULL, 0, NULL);
 	if (ret)
@@ -131,11 +179,15 @@ static int bq257xx_probe(struct i2c_client *client)
 static const struct i2c_device_id bq257xx_i2c_ids[] = {
 	{ .name = "bq25703a", .driver_data = BQ25703A },
 	{ .name = "bq25792", .driver_data = BQ25792 },
+	{ .name = "sc8886", .driver_data = SC8886 },
+	{ .name = "sc8886s", .driver_data = SC8886S },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, bq257xx_i2c_ids);
 
 static const struct of_device_id bq257xx_of_match[] = {
+	{ .compatible = "southchip,sc8886", .data = (void *)SC8886 },
+	{ .compatible = "southchip,sc8886s", .data = (void *)SC8886S },
 	{ .compatible = "ti,bq25703a", .data = (void *)BQ25703A },
 	{ .compatible = "ti,bq25792", .data = (void *)BQ25792 },
 	{ }
