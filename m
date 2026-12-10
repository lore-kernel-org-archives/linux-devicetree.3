Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914849;
	b=nj8q48iLUc2lF1PVE58c19MrFHbggm5dzj5VCMc9WDtN8J6TkHvm5LQfQEq1+Jh/cXOn
	 U81lwjwfkYDQM2tIhqMcQ0r2OylkiZS7HZqgx54H/4oScOQaow6mlcbVura0q0Z6YA2Uy
	 9zCdjw9TIAsKdakwhrMYtq9c5AOXIvDsbgKlKrL2H7PRORejhPHNhrAJBDcftaIiVytXv
	 5W4UgqGulz4nRAzDsPU45dF9dt0dQBPp0NTbZEhmHpB4wGmFSc+4857EFwAqJ+EpBik+V
	 7I22zJo2Y56IrzXkQ3xOAaHbCdFnLdrrKzGzLkIh86wDLfnUZqTn/2D2Tc/vyHPVAuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h0nsYy1jgI2C1RyLWLBxTh04XLVnzq6Jh35CfE/5uEg=;
	b=fkRjZPx9YW4T7nMirAcPC05OWdjcexb8fka9B4LE1ri7n3MaNphs7PSgZdfz/Zo07Qh7
	 AzQN+b6yaZ9aTdgXNymOEP2C/hUBztjrMfi9Gk5QPsUnUaHtTIcB1egc1NZ2MsxbUZsrJ
	 tM0pqERLWRXvVoIYLp2s5187R1bvdn/Yo8I8OxaQCrIy70ze9D1cikzl+wQPd90xZM4n5
	 GpZo2GZ0f/oHS9vlvuwl4m1M/tjkefnW89BI2gR6XPmixkSB8MyG3HQNseG6eYNo0CghG
	 THJ+ElE8qGS+6DhwJbmQzCDQZ+hyqrRFHVRleVZSfA45PqhZJcdPM546g7QampnDuvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QStzYzXu;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BCEC606A6AF
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:00:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BCEC606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QStzYzXu
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so385483a91.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:00:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914849; x=1797519649; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h0nsYy1jgI2C1RyLWLBxTh04XLVnzq6Jh35CfE/5uEg=;
        b=QStzYzXuJsPZixDCOQ2FYCDv64ySiI2rUhS8003HX7mF//wOVHkaE0+H7Cw6BnJyY3
         U1DaPQ/7kM/+xT5VlBglp0d+7lXSGBnz5awVOfcCqFTmewPuvW6f8dy1Sb8nm3rPM+Me
         o7X9cQhvBsXKzDNH1Etejz19Cb/nBATs33z1DxDRorKPHha072cClDwgRRImoAFaFQwd
         vUFigDI0Kymz7X+BTXZomuRzOt+EnQu9miJlvcHXRHD0DmNyINaimZ0W3AZsVdDgVtTW
         aQu2Q8DPxbUW72VXakKBXAV2dyGAxWmJFKSboEL0vt+fsZuD+rEtpLOjO1V8earlWwKh
         eYoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914849; x=1797519649;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h0nsYy1jgI2C1RyLWLBxTh04XLVnzq6Jh35CfE/5uEg=;
        b=hAF5IySjWWmuA9xsde8lm/iRUhqzdndE8qwrf2IGW6VDnGzHc+kkfO9j5b7Bb6bpO9
         s6VPr78hJ6PE+QW0QHuFbOy3d3QCnMAgboa2O5Vb8GpsVf9Ch9EshxIvrJNTyez3jw0A
         t7BqzoHJmaXlpZ5vXrsIrdTSwyMA6F0w+tpzN/hPahYJuyEZOuAEQuC9iL1CkJ6qMycL
         TNHwH5J1ZsBJLJuqwyP+0oXpxLkwmSxtu44QdDAcE3z1tbhXpvKi1xii3ihyq0uqYSKL
         tNQV3FC8FQadkooBzK8cKpAjxp3zOev4A0vC/YdUJsKd53v15t2aggbgCpeFmHN+UqQF
         vf2w==
X-Forwarded-Encrypted: i=1; AL+hErGHm/GA91zhz4sOs0LO1j39dhwlwzzgJUhpBZCYmgygwI54yHFUCf5d/nAj7Z1zVxKH5fNALIdRSvow@vger.kernel.org
X-Gm-Message-State: AB4q+uGTlTmVe9vLOuu+/8TDINb/ngRJUiKT6dvQC8B0IGlR/5/FOPn6
	pADsLiAoJnuIh9yMFYn9jI5SSrWU8L5bMgmcFRXPfDvyk1bknTKvD+DL
X-Gm-Gg: AZFdTZdASNduvi3KQ0s5zW+wmkZm/O0YAxhPfREy/e3wD64hTwd0Z5M0o8ohMgiv0qe
	cI14jMZbW6LfeJnGB/Sjc35WipHnJBvalfKo0KK9j9JK2j5iqip66OuYEEB9Ns8HgABZrWcJ22I
	pXu8JxpO+ngvDINaVvUXcUPx3BgPU+oB08N8kLTffGHqqRE5GnpfIVpLDmQyODjQjt6pIKlf38C
	60+alOXVMMgGZGby9IxfZv6N/pHask4tuDBZ+e9KEXwxVGyTGj+ko1i4yNHYPG9E5NCmMs/elNd
	5EYL2LWe0q7StiINBLNZI0hWIknVqc5qae1b4I3Kc7vxxsP30ODAsFsCeZUVBb+k91Zb+Brr9pj
	uZuT3PPh9Ce0lkU8BVjyKMmEy88rY7nL7aokhb91kYP9JylqZ/Xk/YsaQcvz3zX2LsUD0aQqOfK
	GYaSRysO3qiBCXr8Lwzku+yhYlXt5QKgtBTapdh/XPai82t82ilGQ3iZ86dLLRy35ktejbLLo/A
	dHLpKp/UVNl4mlHdLuShjW5kCVZgUB32NZptDTCWJkOsqCO76mZJ7oQ0O0Q41bfE+/IcZ4ovjTt
	Mtqf9nUt2XDA9VnyQRTWRsLw5LqlKv9F5FGFVfgLqRox8F5m0ydHm0fWzzCGmZCbBodnCKA4FY9
	S5HsfoShQEfJEoE34PPo=
X-Received: by 2002:a17:90b:3886:b0:3b4:52b:4dd with SMTP id 98e67ed59e1d1-3b86f85826bmr6476873a91.65.1796914848482;
        Thu, 10 Dec 2026 07:00:48 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm3782502a91.6.2026.12.10.07.00.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:00:47 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v2 6/8] mfd: bq257xx: Add support for Southchip SC8886S
Date: Thu, 10 Dec 2026 23:00:01 +0800
Message-ID: <20261210150003.853955-7-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210150003.853955-1-jerrysteve1101@gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com>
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

The SC8886S shares the TI BQ25703A register map, so it reuses the
bq25703 regmap configuration. Register it in the I2C and OF match
tables.

The SC8886S is register-compatible with the BQ25703A, but some registers
differ, so the two parts must not be used interchangeably and need to be
told apart. Read the ID registers and verify they hold the Southchip
values, failing probe otherwise.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/mfd/bq257xx.c | 42 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/drivers/mfd/bq257xx.c b/drivers/mfd/bq257xx.c
index 80811890ad83..d5d80bdbcd2e 100644
--- a/drivers/mfd/bq257xx.c
+++ b/drivers/mfd/bq257xx.c
@@ -4,6 +4,7 @@
  * Copyright (C) 2025 Chris Morgan <macromorgan@hotmail.com>
  */
 
+#include <linux/bitfield.h>
 #include <linux/device.h>
 #include <linux/i2c.h>
 #include <linux/mfd/bq257xx.h>
@@ -87,6 +88,40 @@ static const struct mfd_cell cells[] = {
 	MFD_CELL_NAME("bq257xx-charger"),
 };
 
+/*
+ * Verify the device ID matches the type selected by the compatible string.
+ * Only the SC8886S is checked; the TI parts are not.
+ */
+static int bq257xx_check_dev_id(struct bq257xx_device *ddata)
+{
+	struct device *dev = &ddata->client->dev;
+	u32 manufact_id, dev_id;
+	unsigned int id;
+	int ret;
+
+	if (ddata->type != SC8886S)
+		return 0;
+
+	ret = regmap_read(ddata->regmap, BQ25703_MANUFACT_DEV_ID, &id);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to read device ID\n");
+
+	manufact_id = FIELD_GET(SC8886S_MANUFACT_ID_MASK, id);
+	dev_id = FIELD_GET(SC8886S_DEV_ID_MASK, id);
+
+	if (manufact_id != SC8886S_MANUFACT_ID)
+		return dev_err_probe(dev, -ENODEV,
+				     "Unexpected manufacturer ID 0x%02x (expected 0x%02x)\n",
+				     manufact_id, SC8886S_MANUFACT_ID);
+
+	if (dev_id != SC8886S_DEV_ID)
+		return dev_err_probe(dev, -ENODEV,
+				     "Unexpected device ID 0x%02x (expected 0x%02x)\n",
+				     dev_id, SC8886S_DEV_ID);
+
+	return 0;
+}
+
 static int bq257xx_probe(struct i2c_client *client)
 {
 	const struct regmap_config *rcfg;
@@ -102,6 +137,7 @@ static int bq257xx_probe(struct i2c_client *client)
 
 	switch (ddata->type) {
 	case BQ25703A:
+	case SC8886S:
 		rcfg = &bq25703_regmap_config;
 		break;
 	case BQ25792:
@@ -119,6 +155,10 @@ static int bq257xx_probe(struct i2c_client *client)
 
 	i2c_set_clientdata(client, ddata);
 
+	ret = bq257xx_check_dev_id(ddata);
+	if (ret)
+		return ret;
+
 	ret = devm_mfd_add_devices(&client->dev, PLATFORM_DEVID_AUTO,
 				   cells, ARRAY_SIZE(cells), NULL, 0, NULL);
 	if (ret)
@@ -131,11 +171,13 @@ static int bq257xx_probe(struct i2c_client *client)
 static const struct i2c_device_id bq257xx_i2c_ids[] = {
 	{ .name = "bq25703a", .driver_data = BQ25703A },
 	{ .name = "bq25792", .driver_data = BQ25792 },
+	{ .name = "sc8886s", .driver_data = SC8886S },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, bq257xx_i2c_ids);
 
 static const struct of_device_id bq257xx_of_match[] = {
+	{ .compatible = "southchip,sc8886s", .data = (void *)SC8886S },
 	{ .compatible = "ti,bq25703a", .data = (void *)BQ25703A },
 	{ .compatible = "ti,bq25792", .data = (void *)BQ25792 },
 	{ }
