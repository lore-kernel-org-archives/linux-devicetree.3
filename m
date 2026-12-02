Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206272;
	b=ygQrHKTFBnqwyzabwe4MycIIAI+hwgu/A6QsX8nA9/8s1t4yWIsfbjdTtEgdwxzrgpoB
	 +jxlrO+01+F3Gqo3Q9CZH0NCrhWb3cn+n7LJ4k90DG0L+crf6a6oWAuHamD4YzmnJMBF3
	 CgpjujZGSOgU5rkte8TJSq0nSTUQTttZ7dq8j5CbShkastE46UYmOa/1RQzqcQJoCQP1A
	 r/bAErO3jKKk74I9r2sM9e5oxzgJdAvWGhFjwxORk3W+w+5UVMc0yJF6uVkV9JdSSDAu/
	 boRX1zykEYlr45DVEMFkUlR/CsVKMX8ATA6C1wyFYU0CHTrRIeC2HKNT7Vyo7wQbCBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KvNEfCJ5vmed7JblC6CzGlYveYQBbcRCKMVX1I/zrtM=;
	b=TL6Kk4LnMc6+zYnG+JH3VwNr65A1UlAJlaHDZ2RnEAt14/Xekj9npPeoeUqst7D8yzPO
	 PwALMfK4xDVZ5AlLHnRlqlppsLl7QbP6WnzeEtUS60PwpMDA2HGCWjKfacl2m7ar6zA5o
	 KQ6AnK7litcPIixdIJoUazZFbAAV8v6PJCI4fc5OFIZhuE5Fuk4yor2O7kZNETxUTWSNI
	 1clRAGA8o8QLI8QhWMtA/Xw9Wlf1xwKYLId99J9ITTsVwLsaNETPOM0+HMLDwLMV1Dxbo
	 rTEdXGBWFwxw+m/sYr9ek0EY9V3RsxK1YehSi/5VWVmRCjZNZotu5NE04tmbe9DGSMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dZZfHZB/";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6E4560A6F48
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:11:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6E4560A6F48
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dZZfHZB/
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso99764155e9.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:11:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206270; x=1796811070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KvNEfCJ5vmed7JblC6CzGlYveYQBbcRCKMVX1I/zrtM=;
        b=dZZfHZB/6XNh8i1S1g2aYSdgHqBcVEo9kwRTTh4SRPTzqAVFAeJKwgXFSCj91/9H94
         mqix9DxzyqwhNoNKtg5kn7hThCk/pcsa5Ys7s9ZuavWJYDbw8qNzinSFRXj/iWybNZLo
         oi8deFSW/54G/oFTvuiJdFma8PTGV4+vpL5cpfSwIGMtAqaC4qcOUzcelxqcDIDXas3B
         ve1ZOtpE7nx9364QZzNdLcP2rPIgRDaLfAxWqbxPKcjISSwrPeuGmI2DpJ686yVI2CJV
         E1byXu3qSQIWAOoxIDEsP2Tq3mvFA4UNHPL2VBbPBDGaFkwcVabqegtxA0Nbeggl6HC/
         bECA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206270; x=1796811070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KvNEfCJ5vmed7JblC6CzGlYveYQBbcRCKMVX1I/zrtM=;
        b=KLemLxBs6dwbUrhvSQSTAG7LTLancXV5np156T5raEoqV+AQK7KfDmTxxs1lCwkiNN
         WzAAl1iQuRUaX2O1D31f7wpOVPrs8wPDwzbn73WywjpRj4pgoBBiy5cfczS1D3TCpYr9
         J+PTXOZcnMPLGa9/dO1IKvfigbZKqHmtEW5E/W991t0m0GPCdGefESs1fvTXaeizyniM
         OzO79NSlp2pPboPnRT7WymCJEzej02cR+YTTokmao1I0i3pWC1U3LaiUW0+CvNwzWCj5
         /I+0IpEnGnLQm5mhfFWVIgWadyjTFUKnmxKDEOmODQCt2Gm1wSKyQSBlvyPMhbfu+o0P
         2YIg==
X-Forwarded-Encrypted: i=1; AL+hErEOZnt5uEEaI3ZL+x33qtVhOhmtY0XSB9Y4L+s1fb688VBhiBRbv4sUpwyWZ989Q3yv0y5iH2QzJN7e@vger.kernel.org
X-Gm-Message-State: APuU4Z+e1pm2smW1L+UbD7xm2Hbeu47W5s1avj3rsq2+sBxI/1UMK720
	o2M0KVxks1XMbafNyx7gw8oepBxEXFxdWHygCZ4O3xVOVaDzySqXJBqq
X-Gm-Gg: AZFdTZcM25GbApzsuRB3M829xwyntxWUspUauML3BMlPnY2xLAA5iYhMoPq1iPF9bUB
	MWKTOhxmn/h1LS4umR5PVCe2JLh3JgQZAkG10bALtnF6Kfz8dl8xzXu6LR1ugeevVHQukdhfj/Q
	Ee6Uvi3acb93ILgLn2v8PqgTc5nT1UMYTugXybBdR5BIgK05u2PphvTTCvINyDkv8KbY5huS4UJ
	nJKjS9RPDmwN3SIpm3m+lyzGrThz3oA3+ol/Z/7gjhT7r0/FWVCQFco1rWWhfVLW7hCxpVf+4K4
	2sbqvdLIWStldOtkytVmeKCR5JwHJ9UtD4hHP68ONX4tycF7CdE8+dGtZ7rVmrqxCBoG9QJBBxN
	bHy5prgm/iLApGt4pDKRt8q4v/4P0pAYTFD56xqDEiLx4D1QXlkOyt7O7MIvgSn8wZhjqeDUGq4
	wloT+YhllF0MjoP5eZC4YPXEZdpBqiuUvq2tj31c39DZpw29DS44jRVyOcoyt8XBnEd8bRX9ZdW
	1Dm4qwL0sx9tXeeyZsGkzDJtIrtUY5HGs5N+MFMNHM0k7NN8t9OCxp502Y8R2Xy5Y5snpuqgzKV
	p01RIac0uVxPEe023wa1JL07Uzj/vsJszMormpaSovKw40a5DCW/+812+EjClqwbxbg=
X-Received: by 2002:a05:600c:3b9e:b0:4a1:cf60:dcc3 with SMTP id 5b1f17b1804b1-4bb88820687mr901268145e9.29.1796206269841;
        Wed, 02 Dec 2026 02:11:09 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.11.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:11:08 -0800 (PST)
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
	Conor Dooley <conor+dt@kernel.org>
Subject: [PATCH v15 35/35] crypto: amlogic: keep the bus clock enabled
Date: Wed,  2 Dec 2026 11:10:36 +0100
Message-ID: <20261202101036.116145-15-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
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

The crypto node lists a clock (clk81 on GXL/G12A/AXG, the system clock on
A1/S4) and the binding requires it, but the driver stopped claiming and
enabling it.  Relying on the bootloader or on the clock being marked
critical is fragile, so get and enable the clock from the device tree
again.

The clock has a single entry and no clock-names, so devm_clk_get_enabled()
is called with a NULL connection id.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 8 ++++++++
 drivers/crypto/amlogic/amlogic-gxl.h      | 4 ++++
 2 files changed, 12 insertions(+)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 18c1edad9475..02d831ae2e1b 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -9,6 +9,7 @@
 
 #include <crypto/engine.h>
 #include <crypto/internal/skcipher.h>
+#include <linux/clk.h>
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
 #include <linux/interrupt.h>
@@ -236,6 +237,13 @@ static int meson_crypto_probe(struct platform_device *pdev)
 	if (IS_ERR(mc->base))
 		return PTR_ERR(mc->base);
 
+	mc->busclk = devm_clk_get_enabled(&pdev->dev, NULL);
+	if (IS_ERR(mc->busclk)) {
+		err = PTR_ERR(mc->busclk);
+		dev_err(&pdev->dev, "Cannot get/enable core clock err=%d\n", err);
+		return err;
+	}
+
 	err = meson_allocate_chanlist(mc);
 	if (err)
 		return err;
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index 2a298763b99b..122578fd0ab0 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -12,6 +12,8 @@
 #include <linux/crypto.h>
 #include <linux/scatterlist.h>
 
+struct clk;
+
 #define MESON_DECRYPT 0
 #define MESON_ENCRYPT 1
 
@@ -105,6 +107,7 @@ struct meson_pdata {
 /*
  * struct meson_dev - main container for all this driver information
  * @base:	base address of amlogic-crypto
+ * @busclk:	bus clock for amlogic-crypto
  * @dev:	the platform device
  * @chanlist:	array of all flow
  * @flow:	flow to use in next request
@@ -113,6 +116,7 @@ struct meson_pdata {
  */
 struct meson_dev {
 	void __iomem *base;
+	struct clk *busclk;
 	struct device *dev;
 	const struct meson_pdata *pdata;
 	struct meson_flow *chanlist;
-- 
2.47.3

