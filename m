Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206052;
	b=4/4l7/yy/5Soa648N9CJlh6ZGohd7ZGih0jyuIqcDO7grwC4z7HbPYGcWn0UAp5vt+JB
	 NKq0f7aHRDuPJ3QQUgZEnR+RU9dpCV+UilAJYcmouCrIGIOHZLf3EMRO9v5AssBvJibT1
	 HVkjYrTi6j8eKJ4Cx2SHHE7SQ39DutcU6jdesOKTbmMxRWP0Ia8DfrN49w3e6iLm2US5O
	 d4c5+t90HdpNttV/CVrRaPLzeNt7zB/vUM+HYVZaGHKYF9wnnHSS2oPHeg8+ipFv8vv3k
	 D4nrORStw1snWqSVBMyi2tgnPqFn55ngPR/iEop5QklZfMUYroN+bviO3ThYWkPKx1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XqT27+GBtpfCf7ztgs/y8u3mQaQEef1xuXCdlweX9P8=;
	b=Xw9AnQFQgzQ5RFsImU/R2WmIf/FJ3eK+8m4ZjcnSqajbcIzwZt/RHZ+jBHLVijcymmyl
	 z0hfn36erB2iKIl02cuVRFP1FX/B72p2+//jGSL9Uqo+deT+jh1vtNq8iLhTQJ2YraF4/
	 BRBbeKK/RZZYN4MZUyx3tC7kFfnzPfxqu0U5e5HychqWPZhGSIwXEr5h22jbvyo0YRe+w
	 S6Us9hE64Xf+cj8lXLf6JNi3A20v0OaagXb73zFEBZQWaQgo0zY4uO6EWOKlZknS2+hq+
	 fGX+MtSYKruk5uO+2Cch3OgkkgIyRNs6f7B2NSA/UIxl6uAZc0Rq9Zkcdd6MBdc5Puw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECFQTd6Q;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A9D0606A69E
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:07:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A9D0606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECFQTd6Q
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a42b34e930so11387726f8f.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:07:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206050; x=1796810850; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XqT27+GBtpfCf7ztgs/y8u3mQaQEef1xuXCdlweX9P8=;
        b=ECFQTd6QpLc5DmNTQPb44kIgpReBmV0SQOLpyPPG7UFRSBvRC6w9F0StucQ4qwurRb
         EnlNpIsT9N21EtcrAoUZyeYGrKKFd0ED/HmkJLdYahiu+aqlvy3GDVatXiVT8SKP7wMl
         q5PqmMxaupgU3oicmOyP2jWAt+vMxD+XfutqJJZosOUizXw/QssLfHSQtrzWEbgOZz9v
         Ewcmaep//FeBtRbv6ct3AY0U6ZYfAXwrq/RSPeBBDejOyyR6U1u5HNOMuNneqfp6oW5R
         2eeDR7I0j/q8YUiH2y9AOQSNIio0LjwBrK8Z2HMd5XNgiJFaNDXb83daMecGfhebZNUT
         A74A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206050; x=1796810850;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XqT27+GBtpfCf7ztgs/y8u3mQaQEef1xuXCdlweX9P8=;
        b=NgliDrEVqMnYEvfaNaMNmbv631YZE/gYhBSWrJJerumbUf7uH9J8oqRs9iJmxvCDz/
         UIic+TBZHI7sDgxPWjznDZU1nzPeccHaqtMxloq6iHDCgFQAgAhldGZwWQhJgj3gC4zz
         FP3apy6ueiSkM9O/4uSDlHuPjoKDvAGkkxFNJaT9IXJHRPaPlKYffreJjhe1SK4XiYXf
         wqefFeUMH3/zqxbunpuMRFERpBsIR1vj+M0LN0ksX+pgqUUqGhT2WhUnu5wwRJ1A2LDg
         riMDWNrSFrRJsDI7Yxb0QpU1+ZJPs+2fM1l9DOiJHE59nOvoyxZCmzeO6xUjEPAjue/P
         q8Hg==
X-Forwarded-Encrypted: i=1; AL+hErHch/hqbg0yriEIP04H2MjOimzzNn4WEXhF5c3nbcaFqzTyjQaZbh0ZpOzk6Zl7P0qj7FaT2PRiAXSU@vger.kernel.org
X-Gm-Message-State: APuU4Z8AurQnxeEVWhEv4k/nYqyrdtz0ca+d/eYeJD2JXHl7crfwkZYL
	VddFXs/Cq31t/UeSn60PtaptwpK7OEe5x3ZrZrl2goRhaR8K7mqs7/Mx
X-Gm-Gg: AZFdTZeRg4afjyGDyk9zRbgzpP9CmT/OCJemPksIC3KXlpLZlI0n7nfCnGLM/qJXwz6
	HmEoAd4GbvJk+PLiIx8tnHy4kCjD2KGj/+xcOvR7pCtuqr3t7t8UAXZyXjjldTgwdBe9dPf5/s6
	7sbD2ePeYMJmmEVW3rApniUEaZpVU8fwak1sqxt9kf8pO+en28B2lwfB/DH7/ZiGeOmiLILKdVx
	idb7IpAoCl4b0jnZRnIxLAIxasG8NARUtH7+kKT8wHQGDUBqDuykWnE4JzTxDyRLDsXsN71h3yS
	UkWnrpSkfhKNP/Nm3OZeawfloNv/mL+SxodJWjt5fND/PHV5lDKkTeZzFZZVAQlGEYxVlBKTadj
	dactSZDQPhkH9EMZ1ASlN7v7aOJxX3NKcMwVxwOeqcBtQHMiZ5iH6RlF0w3jEmOcQAtZ2gTVW7/
	vpTHgHNlGGCoUfh4Y5J2gX7WPRMb5UYKGGMSb8hhLDH89Poe2JZOQCQMxEpqwIdCarrJZpTsRqQ
	jcumkzWwdQrh2SatfL1mPmm1wfd4AwfHzqaAJhiCYT9svuHCGAbuntVOb8vsDoykubeRKSIzk+5
	+LcIQoNnxkHLrEDeJjbj4u53s3+qrLE7HVNu6dwbnKD2eQ==
X-Received: by 2002:a05:6000:4013:b0:4a7:d4c9:ea03 with SMTP id ffacd0b85a97d-4abaac57bb5mr72729992f8f.6.1796206049837;
        Wed, 02 Dec 2026 02:07:29 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:29 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexey Romanov <romanov.alexey2000@gmail.com>,
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v15 04/35] crypto: amlogic - Add platform data
Date: Wed,  2 Dec 2026 11:06:43 +0100
Message-ID: <20261202100714.115460-5-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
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

From: Alexey Romanov <romanov.alexey2000@gmail.com>

To support other Amlogic SoC's we have to
use platform data: descriptors and status registers
offsets are individual for each SoC series.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c |  2 +-
 drivers/crypto/amlogic/amlogic-gxl-core.c   | 22 +++++++++++++++++----
 drivers/crypto/amlogic/amlogic-gxl.h        | 11 +++++++++++
 3 files changed, 30 insertions(+), 5 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index bcaed2f413d3..c458548f29b2 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -234,7 +234,7 @@ static int meson_cipher(struct skcipher_request *areq)
 
 	reinit_completion(&mc->chanlist[flow].complete);
 	mc->chanlist[flow].status = 0;
-	writel(mc->chanlist[flow].t_phy | 2, mc->base + (flow << 2));
+	writel(mc->chanlist[flow].t_phy | 2, mc->base + ((mc->pdata->descs_reg + flow) << 2));
 	wait_for_completion_interruptible_timeout(&mc->chanlist[flow].complete,
 						  msecs_to_jiffies(500));
 	if (mc->chanlist[flow].status == 0) {
diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index b6933be39a37..24ef7d5a5607 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -18,6 +18,7 @@
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/of.h>
+#include <linux/of_device.h>
 #include <linux/platform_device.h>
 
 #include "amlogic-gxl.h"
@@ -30,9 +31,10 @@ static irqreturn_t meson_irq_handler(int irq, void *data)
 
 	for (flow = 0; flow < mc->flow_cnt; flow++) {
 		if (mc->chanlist[flow].irq == irq) {
-			p = readl(mc->base + ((0x04 + flow) << 2));
+			p = readl(mc->base + ((mc->pdata->status_reg + flow) << 2));
 			if (p) {
-				writel_relaxed(0xF, mc->base + ((0x4 + flow) << 2));
+				writel_relaxed(0xF, mc->base +
+					      ((mc->pdata->status_reg + flow) << 2));
 				mc->chanlist[flow].status = 1;
 				complete(&mc->chanlist[flow].complete);
 				return IRQ_HANDLED;
@@ -254,6 +256,10 @@ static int meson_crypto_probe(struct platform_device *pdev)
 	if (!mc)
 		return -ENOMEM;
 
+	mc->pdata = of_device_get_match_data(&pdev->dev);
+	if (!mc->pdata)
+		return -EINVAL;
+
 	mc->dev = &pdev->dev;
 	platform_set_drvdata(pdev, mc);
 
@@ -307,9 +313,17 @@ static void meson_crypto_remove(struct platform_device *pdev)
 	meson_free_chanlist(mc, mc->flow_cnt - 1);
 }
 
+static const struct meson_pdata meson_gxl_pdata = {
+	.descs_reg = 0x0,
+	.status_reg = 0x4,
+};
+
 static const struct of_device_id meson_crypto_of_match_table[] = {
-	{ .compatible = "amlogic,gxl-crypto", },
-	{}
+	{
+		.compatible = "amlogic,gxl-crypto",
+		.data = &meson_gxl_pdata,
+	},
+	{},
 };
 MODULE_DEVICE_TABLE(of, meson_crypto_of_match_table);
 
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index 9f1ef87333ae..e0bc5c39bf2c 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -78,6 +78,16 @@ struct meson_flow {
 #endif
 };
 
+/*
+ * struct meson_pdata - SoC series dependent data.
+ * @reg_descs:	offset to descriptors register
+ * @reg_status:	offset to status register
+ */
+struct meson_pdata {
+	u32 descs_reg;
+	u32 status_reg;
+};
+
 /*
  * struct meson_dev - main container for all this driver information
  * @base:	base address of amlogic-crypto
@@ -93,6 +103,7 @@ struct meson_dev {
 	void __iomem *base;
 	struct clk *busclk;
 	struct device *dev;
+	const struct meson_pdata *pdata;
 	struct meson_flow *chanlist;
 	atomic_t flow;
 	int flow_cnt;
-- 
2.47.3

