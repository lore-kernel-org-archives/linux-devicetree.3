Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206056;
	b=DP3fl3yvPrwm1gH9DzkoEdF3w7F2DYbYR4SrcR1owZ+qSls87T/t/6ioR2nAPF9RE83P
	 P9boxlPR8DLz9S8x8zLiZzbTeuAJSg24H5Fv0J+z4k/GUn9CU5N/RxRtqmz862l005n/2
	 GECIjPZaWpupzgPh3uHYzPCvXd7b8Zq1vgQu8o93lxdJ8yNnjY0SazdGoicGzypWNmmiZ
	 HJSx9FJJx40WW1HNIPtYtbrjNpvASjnVvO031i1I6kGPEO1wqMPRCJj/ZialfziacyQVy
	 1pkgcQX6qyzENjhSYxdROA+8Uukex2itdqoeyPg27ZW3FtLEplDhhCwUEH3IN27eiiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PdOxqoS3IkgTc/YWMViumYP5wfOQ117N2SViVjkY960=;
	b=J6h6r+zF5xI40/IRy0jeS7pfyPKciE4HQMlVFgZ1m6heyTT/zyNWeseQemGYPz/2cbhS
	 zCNF0TBJYVHqW6jdQnsff5aFOSVVKwbYMRxiAQ+SpFKRUzNw2j5E6gyGze/YdsWpWMg7p
	 ArrKKHfem39tq8LHnyI4lUSBxiuwWoZWAnaSKSAaCNmd/3va1j0Cm/FAkv4l9psnag6Cp
	 pL+3+uTkcTeNxQ7imwqn+cAeyJc1k+B1bCebg2u9T0prKvpAkbqc9X200HGGGVlOcyA8L
	 HSk/gzsIFPjRzbwpmTh1EBP+FPh9glO2R//BOEyk/X2/iu8QwsyY8zUnEqR2BCQ2oEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EKGbbNwQ;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D60C7606A683
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D60C7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EKGbbNwQ
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-498f5fa5103so7668749f8f.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206054; x=1796810854; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PdOxqoS3IkgTc/YWMViumYP5wfOQ117N2SViVjkY960=;
        b=EKGbbNwQIyHw93EBWoj50UyvHeQ9AJ39YM6+5s6anK/3axHP89DdbU7pDg3meX13TC
         jevx0b+3eSag/M5bhwe9XhVkArYWkxRTJtmcpVAsHtr04A/0XbW0+LqqFRc58eDtB1uZ
         A7fwJ3pge2rH6GGmXtuaO6sAQrIQZk7PEkY/VbsKBHtwhS2HESUaPgxzTPyG0pYnOT/v
         HxXZubyU+7waFtdiqIle/QtW0g/Oq0esotP26c0EqfT7OZYZ+kARVKteE5Zrpx5fTZiS
         c/XKcXREXSUyxHJnJ94yBFOvQVuQtQ1CvTzIv6V0/ROXAONJympmpbjpvxSho2dEFLF3
         9Fbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206054; x=1796810854;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PdOxqoS3IkgTc/YWMViumYP5wfOQ117N2SViVjkY960=;
        b=R7KS7t94XuR/kxKr3z9mSe+mor4nZqW3BmbsEltof08kC7nwOAQQGvoCYFBijllAeT
         RgoGMkvtZ0n1jpmZ7iorbSuliH7jtoBmLY4lk3TIjQxE/I/SO8eJfiABgOudRpdISPYs
         wnJNNlV+Q3fjskDNrBdnuDkNwA69jMNL+/aynvatyfb+zRLFKUCPEjNZZ9w42j+FHWDG
         RBUAmgHteb5Wm/bLIgsTAMMUYQv9gOQ2pbnX+/g6mXn449YsztRQgRNSBYWQYUvof42G
         AJni8eKQTJvuKIr9EhTD19HrfZ+JtnD6ZVY4EVZKJ3edVwXqqopijJuLIW87PSbDSSi3
         raWg==
X-Forwarded-Encrypted: i=1; AL+hErFkxE7SsaARvj22CA7x0bg+e9B93pDT/ugWUtfWEeq0OploUxqIh8vPGcEcRjkkK0fJNstHR07nJIyy@vger.kernel.org
X-Gm-Message-State: APuU4Z/B50T9e80fTa3lqoE4uoi0MlSaJzilq6lo1ge/Z6sF0MP/GTvY
	oCRZKcxUQCyR0hR0FaSX3enLbLtmUzrs4h0h5QFU03reYbs2au10tdKE
X-Gm-Gg: AZFdTZf4kOR3DlQyZv6rhKGlVlKSw62y1LmmxkioGLUspWdY7/GsaN1w7fa9YXMagfw
	FyIyLxKqFfSS1Yjk1tZBpxq45HP9SfMr/cJDpdbhLzT26xjTJpolApxunDWWL4gMmZ/V9gZ3Iug
	TG0qjjyIse3C1/JYBfXrUYQSqroxIxNt5xqptFl2wp6b+CjmLwCvVXmW14PxT4zGM4TEhbHBjFv
	kHfjIZU61QPUlGfuh6uoiUFKu+lPwktV3Wf0YO8INo+vxBg+R/0nwBdlukblij2fvJfDtvG9ovI
	gRptA+Dy2xGE5pl5Q89hcX+jgMST0E8H8dWXkNi2Z6Og7nlEFAUHCXweExXHaJd/MUq/RPJxU8F
	jaPN+kp3aiyuJPu0uZ84Sj6ODLE/OeF4A6hzGBuHXA72D18MW38pBazT+nqWEeXmSLpd4pkDTJY
	V7UWLH/z6KpJy48nLzWurD5hMwuodsqlQJdFPKsqb514AwZQauzW5m2CQNWhMwr6QrRjhdlvZh9
	xXU7OKjPqJuhsDTQUhusArYbikvEPH3myVJN9haFWn5Enh7POLod0p32GqUs/TSiMYWUj1J9tlv
	bdjkMKPDCIy+QjL1Xsu4WcZRxGajGGb1k/t/7oJZCGhmrw==
X-Received: by 2002:a05:6000:616:b0:4a6:e1ed:771 with SMTP id ffacd0b85a97d-4abb5db73c9mr88423500f8f.34.1796206054207;
        Wed, 02 Dec 2026 02:07:34 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:33 -0800 (PST)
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
Subject: [PATCH v15 06/35] crypto: amlogic - Add MMIO helpers
Date: Wed,  2 Dec 2026 11:06:45 +0100
Message-ID: <20261202100714.115460-7-jnieto.alaber@gmail.com>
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

Add MMIO access helpers: meson_dma_start() and meson_dma_ready().

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c |  2 +-
 drivers/crypto/amlogic/amlogic-gxl-core.c   | 24 ++++++++++++++++-----
 drivers/crypto/amlogic/amlogic-gxl.h        |  2 ++
 3 files changed, 22 insertions(+), 6 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index c458548f29b2..62aa82e1cb5d 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -234,7 +234,7 @@ static int meson_cipher(struct skcipher_request *areq)
 
 	reinit_completion(&mc->chanlist[flow].complete);
 	mc->chanlist[flow].status = 0;
-	writel(mc->chanlist[flow].t_phy | 2, mc->base + ((mc->pdata->descs_reg + flow) << 2));
+	meson_dma_start(mc, flow);
 	wait_for_completion_interruptible_timeout(&mc->chanlist[flow].complete,
 						  msecs_to_jiffies(500));
 	if (mc->chanlist[flow].status == 0) {
diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 37224d75edfb..b972df44e8b5 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -22,18 +22,32 @@
 
 #include "amlogic-gxl.h"
 
+void meson_dma_start(struct meson_dev *mc, int flow)
+{
+	u32 offset = (mc->pdata->descs_reg + flow) << 2;
+
+	writel(mc->chanlist[flow].t_phy | 2, mc->base + offset);
+}
+
+static bool meson_dma_ready(struct meson_dev *mc, int flow)
+{
+	u32 offset = (mc->pdata->status_reg + flow) << 2;
+	u32 data = readl(mc->base + offset);
+
+	if (data)
+		writel_relaxed(0xF, mc->base + offset);
+
+	return data;
+}
+
 static irqreturn_t meson_irq_handler(int irq, void *data)
 {
 	struct meson_dev *mc = (struct meson_dev *)data;
 	int flow;
-	u32 p;
 
 	for (flow = 0; flow < mc->flow_cnt; flow++) {
 		if (mc->chanlist[flow].irq == irq) {
-			p = readl(mc->base + ((mc->pdata->status_reg + flow) << 2));
-			if (p) {
-				writel_relaxed(0xF, mc->base +
-					      ((mc->pdata->status_reg + flow) << 2));
+			if (meson_dma_ready(mc, flow)) {
 				mc->chanlist[flow].status = 1;
 				complete(&mc->chanlist[flow].complete);
 				return IRQ_HANDLED;
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index 5149dc6e9f60..64f2f0e63f12 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -159,6 +159,8 @@ struct meson_alg_template {
 #endif
 };
 
+void meson_dma_start(struct meson_dev *mc, int flow);
+
 int meson_aes_setkey(struct crypto_skcipher *tfm, const u8 *key,
 		     unsigned int keylen);
 int meson_cipher_init(struct crypto_tfm *tfm);
-- 
2.47.3

