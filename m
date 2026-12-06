Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796545528;
	b=KGP0+U30+0GWtEgCtqBnq/ASsjyMyCqtmXFCfHt19aT+UioD5F6h2eHPEGdqd4RHmqEG
	 2bdZ6g0XyoWQI5ZO3aTzTHICP1PVFTceSb9iCfuzvTAa8yjs+ZcZPbznGD3BqdQlFXHV0
	 QoIr3JNWAaoqneFG4CbYQCnOdZSRCMuH63BEiuHMCt2250MuC5pmPJ7H61tb/+Gau+cde
	 +5Sk/9Z4nW8ih6o1AWf5QmDM9MDxa7DPjdCihF3RM2WyIhoLEKhrXSfG5AD011aPV05gZ
	 AnZPgZVKYNsthnGVXosffipXyCKk0RsBSYEL9RDXWsDW+W4ooDtJydvWP1ndS/GTfFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796545528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Sp4Nsu2vApA3LwwQ45cG/m5J+W6n97rqT1l3jB7Jv+g=;
	b=uaCjgI49tCs44METZ1WlyGNCy/Ip2ASB6Rbd/Y2U6PcRy17VxYXDNXqBcDMd/Mq7z277
	 fNoJK6FhpjgVJpiPy8HW7lNbGu1nkJTTlHaao/BkdvbYNbfdBwf3NIfX0FaHGVt2wL82L
	 h9SbaOlI4s5v8Y96v5Wm3CMxbcX9aF9ZS42RJ6Hi4Ox/bVOWFbpH6fCGbKfKQYgUfHELR
	 OWExjVgrAvbunp2NGQEjdDJOqD86blNeFbaXDCxc0IjpBrkQnNGtoRsgMqzM73T1rMM7I
	 mTqk66a45rwlZGVbwNOs9dkwJd2XLILuRBHSHYO9BEGqzgSESwlZ2J4TEscxC2i9pyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="c/3DFYnp";
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B34606A321
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 08:25:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08B34606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c/3DFYnp
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5e3f5d4b7so364035c88.0
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 00:25:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796545527; x=1797150327; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sp4Nsu2vApA3LwwQ45cG/m5J+W6n97rqT1l3jB7Jv+g=;
        b=c/3DFYnp5iJa6/zHhzXAkHvipwuWnizPy/hhaxghQJDN8/+3FYRp8bIHhjANS4HhwB
         ZULDV2gJ4fnMzsSLI7nB1xWmb2f/tjtOglvHYbJPDmyraVVWrcezSNRU3446EsECIBNb
         e8hb6Kl4dl4EfbNssRzSHR4Ue9vkdZWqqSr4rs6f5Rr+pSu3xE/gzIVcLi00g3ZWFTeP
         Z/HfPyLP67MIKvidqSxX4fDviFf+S93MCfhGNByh8AJau2Uon3UL8GpFbSdpubupKuLC
         YgeUsFSJ5QN5Zofj3JwWF/uu6IKBIycS76G8nS7QF6YJZw3UY9wA2FZOuPc8L059hOyT
         l7Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796545527; x=1797150327;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sp4Nsu2vApA3LwwQ45cG/m5J+W6n97rqT1l3jB7Jv+g=;
        b=lfS9kS9bCrUvD0ZB8wcQKua6uY88r3OFjrHihtUFEPoBKLFo1URK+GYrqmL2l17E5C
         cLpGUq6/LcfOt2lbSLVJxwRyRc5p4dhD5ozPE5SarfOajJ2MUcvIU1tx+mf6L/ZlrVYq
         2QJ/zkZ9YljwK+hfN/p4V48HWSeBkxtr/n41rQ6y0PAQHRyAihQYUyPHMeQnvJ3SYnRF
         jmfo8p5dw2RJ12AbQCdISCRrR9W0HpDB+sb3rfpcIMwbjfA8/jRn/Y7LCpLMwBuha2oV
         87kD2zDq7I/73sBK5CQMO4HJCemCb3LOVSqGdKFSDU8LOMe1kmy/cCs1VtTH/wEC2U+j
         3bNQ==
X-Forwarded-Encrypted: i=1; AL+hErHsB/vHqQr7r6UJE6N/FyMIwLD2/dTKbT8Xdzx7eHDHF5hOpFHPoTPSLMchO1caceNB5rNxb/9nXG3y@vger.kernel.org
X-Gm-Message-State: APuU4Z+385O88cjvhZ5mE3sjrGnbIuqZ8Vo8SyDvABYlFYgKN9RRn6Zh
	qB8V7CIPnpHQBc5V1iuH6B58zNcUXklgdw1iAeuQswutR4fpC4RY9/FG
X-Gm-Gg: AZFdTZdPNFp/j9yLO2Pq0YEA0S3aoJ53d8j6VSMpVoWeEcsvtiYbvzQwPv4H4MbrG84
	nbFCyUKnyp2jBKuGwRtIHwnqpNTKWH/tyzLXmK5k4qSl9Tf4hYOERZy1hvUDAcucfAKo+zdGoDN
	tp1KEXjUMozMKEPjDOqIUIuOi7hx3sUK6hMk/7zwPK62kzNMn/H58EmwMDgBkkwI3+eKDJlXXBX
	J5B/uMYgSloO5WoCDJju/I37dc/Ci7ASEGUYdnTYJhGw5S2qIExWyeUj7LIb/o/GRARP9gNFdth
	JzhVU80P9VyRY+bLGNyuYdSGDcp1DWT8WvH+y1W66Soiy4H2b1KqbqQNdlBriXvKTJVa3KwVGgS
	eMBTzgU93siHPhOxbXlAHzsEyiM/zG8/AkRzfduolasW+XYQraI2oRBHJ6pTVjcL00tbhEF0I+s
	G/VTyiwToRCnQDC72ekWyzksrKS/MNu7kSbV9+zAeL34acxl69pOFuKRqpRgRCklcsaZzjaT9Pz
	8Olx69AZFF1nZAQijeJ7i5GrSDsAUC4ENdWeGR0IHKWWLb2c9IfJABym4t870jl66I6DLl19qX7
	5l/TIUCFaovvcR/iznvyPL+hOAHBryScSiT90vss7A9JDCbHER+4Wxh+FA==
X-Received: by 2002:a05:701b:4181:10b0:1ab:90a8:87a2 with SMTP id a92af1059eb24-1b5ced893b0mr9174756c88.11.1796545527158;
        Sun, 06 Dec 2026 00:25:27 -0800 (PST)
Received: from DESKTOP-0MCCH07.localdomain ([103.240.170.43])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm23353219c88.7.2026.12.06.00.25.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:25:26 -0800 (PST)
From: Prachoday Sutar <prachodaysutar7@gmail.com>
To: sre@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	pali@kernel.org,
	afd@ti.com
Cc: linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Prachoday Sutar <prachodaysutar7@gmail.com>
Subject: [PATCH v3 1/2] power: supply: bq27xxx: Use i2c_get_match_data()
Date: Sun,  6 Dec 2026 13:55:00 +0530
Message-Id: <20261206082501.10506-2-prachodaysutar7@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261206082501.10506-1-prachodaysutar7@gmail.com>
References: <20261206082501.10506-1-prachodaysutar7@gmail.com>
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

bq27xxx_battery_i2c_probe() gets the chip type and the battery name
from i2c_client_get_device_id(), which looks up the client name in the
I2C ID table. The OF match table has no .data, so even when the device
is matched through a DT compatible, the chip type comes from the I2C
ID table.

This only works as long as the two tables are kept in sync and the
client name, which is taken from the first DT compatible, has an entry
in the I2C ID table. A device described with a fallback compatible,
where only the fallback is known to the driver, gets a NULL ID and
probe dereferences it.

Add the chip type as .data to every OF match entry and get it with
i2c_get_match_data(), which uses the OF match data and falls back to
the I2C ID table. Use client->name for the battery name. For every
compatible in the OF match table, client->name is the same as the
matching I2C ID name, so the names seen by userspace do not change.

Suggested-by: Andrew Davis <afd@ti.com>
Signed-off-by: Prachoday Sutar <prachodaysutar7@gmail.com>
---
 drivers/power/supply/bq27xxx_battery_i2c.c | 76 ++++++++++++----------
 1 file changed, 40 insertions(+), 36 deletions(-)

diff --git a/drivers/power/supply/bq27xxx_battery_i2c.c b/drivers/power/supply/bq27xxx_battery_i2c.c
index 63bfc868a6d..8e54dbfee2d 100644
--- a/drivers/power/supply/bq27xxx_battery_i2c.c
+++ b/drivers/power/supply/bq27xxx_battery_i2c.c
@@ -157,12 +157,16 @@ static void bq27xxx_battery_i2c_devm_ida_free(void *data)
 
 static int bq27xxx_battery_i2c_probe(struct i2c_client *client)
 {
-	const struct i2c_device_id *id = i2c_client_get_device_id(client);
 	struct bq27xxx_device_info *di;
+	enum bq27xxx_chip chip;
 	int ret;
 	char *name;
 	long num;
 
+	chip = (uintptr_t)i2c_get_match_data(client);
+	if (!chip)
+		return -ENODEV;
+
 	/* Get new ID for the new battery device */
 	num = ida_alloc(&battery_id, GFP_KERNEL);
 	if (num < 0)
@@ -173,7 +177,7 @@ static int bq27xxx_battery_i2c_probe(struct i2c_client *client)
 	if (ret)
 		return ret;
 
-	name = devm_kasprintf(&client->dev, GFP_KERNEL, "%s-%ld", id->name, num);
+	name = devm_kasprintf(&client->dev, GFP_KERNEL, "%s-%ld", client->name, num);
 	if (!name)
 		return -ENOMEM;
 
@@ -182,7 +186,7 @@ static int bq27xxx_battery_i2c_probe(struct i2c_client *client)
 		return -ENOMEM;
 
 	di->dev = &client->dev;
-	di->chip = id->driver_data;
+	di->chip = chip;
 	di->name = name;
 
 	di->bus.read = bq27xxx_battery_i2c_read;
@@ -266,39 +270,39 @@ MODULE_DEVICE_TABLE(i2c, bq27xxx_i2c_id_table);
 
 #ifdef CONFIG_OF
 static const struct of_device_id bq27xxx_battery_i2c_of_match_table[] = {
-	{ .compatible = "ti,bq27200" },
-	{ .compatible = "ti,bq27210" },
-	{ .compatible = "ti,bq27500" },
-	{ .compatible = "ti,bq27510" },
-	{ .compatible = "ti,bq27520" },
-	{ .compatible = "ti,bq27500-1" },
-	{ .compatible = "ti,bq27510g1" },
-	{ .compatible = "ti,bq27510g2" },
-	{ .compatible = "ti,bq27510g3" },
-	{ .compatible = "ti,bq27520g1" },
-	{ .compatible = "ti,bq27520g2" },
-	{ .compatible = "ti,bq27520g3" },
-	{ .compatible = "ti,bq27520g4" },
-	{ .compatible = "ti,bq27521" },
-	{ .compatible = "ti,bq27530" },
-	{ .compatible = "ti,bq27531" },
-	{ .compatible = "ti,bq27541" },
-	{ .compatible = "ti,bq27542" },
-	{ .compatible = "ti,bq27546" },
-	{ .compatible = "ti,bq27742" },
-	{ .compatible = "ti,bq27545" },
-	{ .compatible = "ti,bq27411" },
-	{ .compatible = "ti,bq27421" },
-	{ .compatible = "ti,bq27425" },
-	{ .compatible = "ti,bq27426" },
-	{ .compatible = "ti,bq27441" },
-	{ .compatible = "ti,bq27621" },
-	{ .compatible = "ti,bq27z561" },
-	{ .compatible = "ti,bq27z746" },
-	{ .compatible = "ti,bq28z610" },
-	{ .compatible = "ti,bq28z620" },
-	{ .compatible = "ti,bq34z100" },
-	{ .compatible = "ti,bq78z100" },
+	{ .compatible = "ti,bq27200", .data = (void *)BQ27000 },
+	{ .compatible = "ti,bq27210", .data = (void *)BQ27010 },
+	{ .compatible = "ti,bq27500", .data = (void *)BQ2750X },
+	{ .compatible = "ti,bq27510", .data = (void *)BQ2751X },
+	{ .compatible = "ti,bq27520", .data = (void *)BQ2752X },
+	{ .compatible = "ti,bq27500-1", .data = (void *)BQ27500 },
+	{ .compatible = "ti,bq27510g1", .data = (void *)BQ27510G1 },
+	{ .compatible = "ti,bq27510g2", .data = (void *)BQ27510G2 },
+	{ .compatible = "ti,bq27510g3", .data = (void *)BQ27510G3 },
+	{ .compatible = "ti,bq27520g1", .data = (void *)BQ27520G1 },
+	{ .compatible = "ti,bq27520g2", .data = (void *)BQ27520G2 },
+	{ .compatible = "ti,bq27520g3", .data = (void *)BQ27520G3 },
+	{ .compatible = "ti,bq27520g4", .data = (void *)BQ27520G4 },
+	{ .compatible = "ti,bq27521", .data = (void *)BQ27521 },
+	{ .compatible = "ti,bq27530", .data = (void *)BQ27530 },
+	{ .compatible = "ti,bq27531", .data = (void *)BQ27531 },
+	{ .compatible = "ti,bq27541", .data = (void *)BQ27541 },
+	{ .compatible = "ti,bq27542", .data = (void *)BQ27542 },
+	{ .compatible = "ti,bq27546", .data = (void *)BQ27546 },
+	{ .compatible = "ti,bq27742", .data = (void *)BQ27742 },
+	{ .compatible = "ti,bq27545", .data = (void *)BQ27545 },
+	{ .compatible = "ti,bq27411", .data = (void *)BQ27411 },
+	{ .compatible = "ti,bq27421", .data = (void *)BQ27421 },
+	{ .compatible = "ti,bq27425", .data = (void *)BQ27425 },
+	{ .compatible = "ti,bq27426", .data = (void *)BQ27426 },
+	{ .compatible = "ti,bq27441", .data = (void *)BQ27441 },
+	{ .compatible = "ti,bq27621", .data = (void *)BQ27621 },
+	{ .compatible = "ti,bq27z561", .data = (void *)BQ27Z561 },
+	{ .compatible = "ti,bq27z746", .data = (void *)BQ27Z746 },
+	{ .compatible = "ti,bq28z610", .data = (void *)BQ28Z610 },
+	{ .compatible = "ti,bq28z620", .data = (void *)BQ28Z620 },
+	{ .compatible = "ti,bq34z100", .data = (void *)BQ34Z100 },
+	{ .compatible = "ti,bq78z100", .data = (void *)BQ78Z100 },
 	{},
 };
 MODULE_DEVICE_TABLE(of, bq27xxx_battery_i2c_of_match_table);
-- 
2.25.1

