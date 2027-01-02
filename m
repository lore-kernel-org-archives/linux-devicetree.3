Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898729;
	b=0COp/n54SGJsSicIVFOLKdQUwKxDRO68f/Qcm5KmHwTwWkReUwHR/MbzPbIc7gjYpnGC
	 Nn/EvzW17uLNiMj/9CqWwNcnYvwsogv8u15+WY2NVJZ/LfqsSELdVgrqz54vmlW9G+6MW
	 A9KCs6btG4vtkIrj8xz+xUDskQ/u2rfXb6q4Z5dSUva6H+8ItPVc6J78N7TyiRt7cJh+v
	 LalsmHErnJHhWKTR6eoDEhiMyQ6fnU6vfLZ8fRHnlT+frLzC7CHCGRieEsB/hzbBIFcZ0
	 b4Zw1miSThdw8PYYHRYquHqBpe4Lps4NYc8sVGjKyCApZYgpjO7Uxgo4C2BylP8ph9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JKgMad+DV/p/NRhTQv38Jq4oQq3elaEVZd6ntMgEzKY=;
	b=WUVy+mW/zyd12m6HBKXnt2cTgIRjm+86+sSTZTjRcucClHocXqp3M3ihEWYVO+B+6a0x
	 XhZWKPXXJdF7ldi0p6UgU4NFg2tptb3E1MOk6wW/a2M638W1F2vG/W3/ijAo2ZTDET5Jn
	 cY+0z22I9kmfDKu+I9xWYjP9Or2k2Uz7d2OYw9zRwkq02upmQdZ4R997iRmThXv40l/1/
	 M1Q5azpO1e2umPJ8pk8par+uYtELjEzx6HgCfqf4m4gIw9Nv20ReT3a7YVdmsSbw/Jx0O
	 hHdhufo2ITao/3uNDy5lzT+9J5otCKk7k62kZho0s906ZU3KSj/h//vYH2yoNwfJCPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tgestAP1;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECC2D606A686
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 14:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECC2D606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tgestAP1
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso63245495ad.1
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 06:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898728; x=1799503528; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JKgMad+DV/p/NRhTQv38Jq4oQq3elaEVZd6ntMgEzKY=;
        b=tgestAP1zGawpBCiweu60KOP689vjcak8Awv/2hfEKHAWW3rO7aG4Aghg375ZDM3bD
         gZdnAiFkqgcD6S7UiglYWyNKb6oCYZ6/UkeTWSrt9O8851UFrYQOZ0F45G+temIGGpU6
         oKI2uxsT5H+Oq+LHKZr+sbdWcS65WwqGeKNryeIU1XVuie2O6L6ZD2sreO7HlhJddKGL
         SsM+rRgSf7a+YMHw4yIx+69+7KonZznaLfqGiY8jZabRFI4Kg8CUHAmQhoD6aL56yoPD
         1tMhP1XBZofn4BQE4G0NjTPRT0XRAAb2bxjMnkz8JabvzYpvKv2u1BvVa3ytNKVMEv2z
         XD/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898728; x=1799503528;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JKgMad+DV/p/NRhTQv38Jq4oQq3elaEVZd6ntMgEzKY=;
        b=OYeQOymsJTK/Lv9F1Ml6QvXFFReD78K54tj1/TkRnfJ1m3UefI0iyS3oSDhjtfcVGU
         y1ggMiImfnPdmY+qid5IcZmEoNZRtta7EqURrxH0Ok7BtomarYlNt2Ei5P/SEjOq122Z
         49dnxXvZM3ehj2aXzaxeArix8aQeSA+O9Lv7lNQwzX6836hMkbcZMCjZNY1n0RIZ9vsB
         Q/IFXVtq3GT9XqqwtMaVKA3ululrDx8rjY1g6N6S5xy1Ckk6OX/sx7M+6012NXR4UUSM
         AEntJuC18g1eCcDccxWWtOLa6DS3k0ys/1925symrs0U3kblkTulKT/YqEaQVSVUwafh
         8qtA==
X-Forwarded-Encrypted: i=1; AL+hErHTL0p/mFbJVyEW1QqaozL2ZjPDtovOQ0+mrDoNksKK4qvymfyFYF88odCPflo6B1Go6gT4wCLcu8vs@vger.kernel.org
X-Gm-Message-State: AB4q+uFrzHXtw/mo0wdRmkH+/QkHTDzfqhxZfvDt1cmy4+ciExH6fDSD
	bbb3+qzxwbwK1JAiN32aP65oeJ9NKPcSoClKL/Y4svenynFDqBBcWnaE
X-Gm-Gg: AZFdTZcjVS0vg+nc7kt8QzcCHMHIhln3Hka/cIid4lIN0WF42va0h2b3CJo75d5OfDs
	uGSlkJw9V1VKSpEayyvgQbMl3srsWcNr3dTRMUx9EN8SlaXYLuFOBdT4SiTewH0CXJRWFv3UQiY
	znb6+Y4YFxKTBaGiJSmE6/+iK0gTtUUBSTW5qd4JBgruyoAgr/Be9NfjmPyjIha0DSu6nE7FiqR
	AGtqg0NDah4mnyXoMxHXDAE0Ax0IpNTm23bDM74P4yGjPDM8oI2+U6pDt6RcK357PaHTRjjwW1q
	tOBjUgHxMaUBXZxjrVag93sBER6PjJBAmP1XbAXJbA/Lbz+vi9oYO8LBu8h6fsdDAIehrCdQY8d
	+no7naz5v/oBGW6Zs6eD//TbLisnuWJ+lau7mMosxdHHUbJk7keAp1UKbRTDAw2k2FvkEkb24F8
	0IcxwaXsniNOVxvH6A3Uua0YdhaVOgy1PIoyU5nhXabDOpLbNfFKiWrL9wekXeGFIHhZstYtpz4
	/iLHGkaIFA9PjsRBderrgAA+9qwBYWe+1Zesf23Yr+wcTcsEZtB2bSsx8j0nXRYaxddbigNClOy
	VM2yRlYtL/X17v8/QAUjTFYpfNvk95nAkjFXb9znkmoBOMLr31DLahlVLL6/Q6cQK+FZPitsEWw
	gXZfSZYrzGAPR/wEM6YLIeh7OReHGt2bcC0b/XPneN0u99ce4
X-Received: by 2002:a17:902:e891:b0:2f7:20be:acc8 with SMTP id d9443c01a7336-2f7722ff46cmr273049835ad.34.1798898728189;
        Sat, 02 Jan 2027 06:05:28 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm289341205ad.19.2027.01.02.06.05.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:05:27 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH v2 2/7] mfd: bcmbca-pmb: Add BCM47622 support
Date: Sat,  2 Jan 2027 22:03:57 +0800
Message-ID: <20270102140417.1204477-3-hjf3108@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102140417.1204477-1-hjf3108@gmail.com>
References: <20270102140417.1204477-1-hjf3108@gmail.com>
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

The BCM47622 has the same PMC3 keyhole interface to the Power Management
Bus as the BCM6846.

Move the cells to match data and add BCM47622 specific data.

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/mfd/Kconfig           |  3 ++-
 drivers/mfd/bcmbca_pmc3_pmb.c | 38 ++++++++++++++++++++++++++++++++---
 2 files changed, 37 insertions(+), 4 deletions(-)

diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
index b2cee8a493d9..e72ee103fca2 100644
--- a/drivers/mfd/Kconfig
+++ b/drivers/mfd/Kconfig
@@ -209,7 +209,8 @@ config MFD_BCMBCA_PMB
 	select REGMAP
 	help
 	  Provide shared Power Management Bus (PMB) access through the third
-	  generation Power Management Controller (PMC3) on BCM6846.
+	  generation Power Management Controller (PMC3) on BCM6846 and
+	  BCM47622.
 	  This driver provides a shared register map for the power-domain,
 	  clock, reset and hardware monitoring drivers.
 
diff --git a/drivers/mfd/bcmbca_pmc3_pmb.c b/drivers/mfd/bcmbca_pmc3_pmb.c
index c49bf3de8d48..f25b6b8bfc2d 100644
--- a/drivers/mfd/bcmbca_pmc3_pmb.c
+++ b/drivers/mfd/bcmbca_pmc3_pmb.c
@@ -18,6 +18,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/workqueue.h>
 
@@ -49,6 +50,32 @@ static const struct mfd_cell bcm6846_pmb_cells[] = {
 		    "brcm,bcm6846-pmb-pvtmon"),
 };
 
+static const struct mfd_cell bcm47622_pmb_cells[] = {
+	MFD_CELL_OF("bcm47622-pmb-power", NULL, NULL, 0, 0,
+		    "brcm,bcm47622-pmb-power"),
+	MFD_CELL_OF("bcm47622-pmb-clock", NULL, NULL, 0, 0,
+		    "brcm,bcm47622-pmb-clock"),
+	MFD_CELL_OF("bcm47622-pmb-reset", NULL, NULL, 0, 0,
+		    "brcm,bcm47622-pmb-reset"),
+	MFD_CELL_OF("bcm47622-pmb-pvtmon", NULL, NULL, 0, 0,
+		    "brcm,bcm47622-pmb-pvtmon"),
+};
+
+struct bcmbca_pmb_data {
+	const struct mfd_cell *cells;
+	unsigned int num_cells;
+};
+
+static const struct bcmbca_pmb_data bcm6846_pmb_data = {
+	.cells = bcm6846_pmb_cells,
+	.num_cells = ARRAY_SIZE(bcm6846_pmb_cells),
+};
+
+static const struct bcmbca_pmb_data bcm47622_pmb_data = {
+	.cells = bcm47622_pmb_cells,
+	.num_cells = ARRAY_SIZE(bcm47622_pmb_cells),
+};
+
 struct bcmbca_pmb {
 	struct device *dev;
 	void __iomem *base;
@@ -228,11 +255,15 @@ static void bcmbca_pmb_stop(void *data)
 static int bcmbca_pmb_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
+	const struct bcmbca_pmb_data *data;
 	struct bcmbca_pmb *pmb;
 	struct regmap *regmap;
 	struct resource *res;
 	int ret;
 
+	data = device_get_match_data(dev);
+	if (!data)
+		return -ENODEV;
 	pmb = devm_kzalloc(dev, sizeof(*pmb), GFP_KERNEL);
 	if (!pmb)
 		return -ENOMEM;
@@ -263,8 +294,8 @@ static int bcmbca_pmb_probe(struct platform_device *pdev)
 	if (IS_ERR(regmap))
 		return dev_err_probe(dev, PTR_ERR(regmap), "failed to register PMB regmap\n");
 
-	ret = devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, bcm6846_pmb_cells,
-				   ARRAY_SIZE(bcm6846_pmb_cells), NULL, 0, NULL);
+	ret = devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, data->cells,
+				   data->num_cells, NULL, 0, NULL);
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to register PMB functions\n");
 
@@ -272,7 +303,8 @@ static int bcmbca_pmb_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id bcmbca_pmb_match[] = {
-	{ .compatible = "brcm,bcm6846-pmb" },
+	{ .compatible = "brcm,bcm47622-pmb", .data = &bcm47622_pmb_data },
+	{ .compatible = "brcm,bcm6846-pmb", .data = &bcm6846_pmb_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, bcmbca_pmb_match);
-- 
2.98.0

