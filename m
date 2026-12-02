Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206059;
	b=BiiYfZIyn/NBLys54iQBecJICjjQjDpjU3gYTI8pICltiYQ2ucBB/5n3ob6Dbs+BAmO/
	 uIWezO6FzITDbrYgNzwwdOSTIujwQ/3z0eCrNlHdL0RQIZt6p4VDoe6I5dzB9TukjDqlC
	 T4yWcYJPdRhzQBPwwKtDUOXJi2z8nZusWjzFAd/7WNep5E0zUyaW0Ux/NtCpHI6BcGLOe
	 wLKXs9IVcjrhPlH1En6ZnnUTuvi2Nc3nL1lYPaDNGr1cXTN83Yx7bAV7q2938Qh2ZCfWJ
	 /oVb3ctnT0GNit/NmRURPIhJQjaZrLFKDo6S+KJnUeuuirSCqN4DAJwlUlMnEIicpjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h1zk98mqcUoAw2+sqvpYDcg3iCyW4wuZtoKEL3CGKC8=;
	b=NlRQgZREdz+wKy/AGQnyk3dC2Zn7suoVaGxrswVcIviTYmPaHGKXhrFpbde+9KH7SjTv
	 3ZEowS0qAdrmTCHQwWOjpq/TjZOAhx//GACIBSZzA9jOhwqAF62DHXsevEy+z2E/TXnD6
	 y/t3AG+Qdhm3dZyLnLoaPlzYgbT5RWPUuHtxM6/q2o0BkkBxOkOzmVUGXAZrI+UMNVLyP
	 EOTJQTotImBZ1AbrogHkdMtjPzNaaZL/OTaIu4eEKv2BaSK4gajp6cUCB9eDg4uxFxl2F
	 biBgpbSJkJavlMLlsJpMeFElwEQgi9ja7yGWjbcx03y4xcuXbiJxjPT1hoiq496JaFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2MeN3SE;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0965B60A261C
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0965B60A261C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2MeN3SE
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a9be758734so8175422f8f.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206057; x=1796810857; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h1zk98mqcUoAw2+sqvpYDcg3iCyW4wuZtoKEL3CGKC8=;
        b=V2MeN3SEDtJPOP5LoTRuvJmW7oCMI1HMoObY8F6qXUUgxZ9c5mmG3svcYDfzrRhcv+
         ZhWNHMR09aNYZlyBc5I1RsV7EkpW133o+S9b74lwtQhCtTNbfxwhPOmWdmsNmqOSrJAP
         SjUDoL0ho13hHijSuHlqgg58JdblM2Bo08zBSS0NePGJ0WJ49kLLP5KKleSR/fcKp+cE
         O8LbD1XvYW9Ng/xxDMVJFjF/IjWn7mUtrN4WxzPcdxjR6vgaGbWalvwJmnEJ2FV6xiBc
         P1t5HWnrkV9D4Ir11gahdAE/89B5HSOmm97myX1POJqhhw+kFJw8/2bwJ/ShPAKiyW+w
         CwPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206057; x=1796810857;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h1zk98mqcUoAw2+sqvpYDcg3iCyW4wuZtoKEL3CGKC8=;
        b=i7JjOBwVGeewGKfo8LdN/SXRfQgkW9nLUjdjauNDfw7Pwuq8FatE6opSyzvLRoEXPg
         EnYxpGEpnzl60P7NpUsJrP8sujyz/pYS9HWJdi8sm07okujicwqnGzLKWjr3p5uETP7f
         Wx+jBIfVcu/B1KYjwbYQfYhBiVnbOo9d1PZs4KLEZd0glJSbADytWwkgsIjE0PwK/2La
         YQqDigaP8U+YDjfc8weurUmQ8duLTYRs6C0fGZ4V5x4SH9QpDpDR0tEgzNLR/PxBEiDd
         yVo8APOd9JyyJMbHID43oJ+E/WWnKVlAHZnrJYMojMOaOMNgWB17thuZoZqmml1mhZu6
         xG1g==
X-Forwarded-Encrypted: i=1; AL+hErGdbQuTWELWPXgaHezohVZ9jBMoOwMeeRjd0q6WbErku9IvhL0RP8jkf1Mm5zaDhwy1wFcqvvKomwGm@vger.kernel.org
X-Gm-Message-State: APuU4Z+Gh4+PACTQWBejuIZucta9O++CEDZgye4ePjRZ4Sfw9AFzzhWO
	/TYg7JWbTF2pTmDPY7f2K3A5ogOfxTRiy9IZWKMYiosVlJv2ilz7lnC4
X-Gm-Gg: AZFdTZcR8uDGpo1G0mzCoTcdSc8a3ArkfzbDEnPhcgoyX4lBTjoN7/a1VCXB0NsFUBs
	teEkUvSxdf0b14j///7C6k9Dw7NBzL3pJ9bc5PDLE8v2U8ShLH4nW+lkosq2AFBdVvkro4dYtpg
	KgcENDsIGXgtNEpeP45f6/+VprRc0Wm+b612FFLYYH2hljl2cqYVn7r1s3h4MPNyf6J1FNjrvEN
	ywmIZ6eRUwZl3b5hS6K2FykUUnCQacuee1pvVppAqJWgiLAN7VD5HMgNKIr9gVt5nw3tIp1d7N2
	KHVsn09SWa2j+ZtRZQeNq6Eytl4s4UkFHuONi2TTEnINPbPVD7ewXgjpP3t603tAUKkgs/AajMf
	/mz8FixgrE9LmsvDvNL+UdRmApNB0rCQVpQ4IVd1+hfEdh5gGL0Tb0c58B5m8SiizAJVb78RWwu
	rLawoxbzeCjbhZS9gEEUTb02SaS4dCYP0U9OwvubR270CnXIdW5mQTM/LdGt7YYF82Y8iTyv5yF
	3vT5ivbX/QUitwqqiP4GTfIy++TDBsHaZ1zZMahJlMK45j6MACIx+oFAxYtDJGKhdTN02Lq1Ypm
	VjygajACHkvybmg2fQeI9kPVeGpudzgxw72fF7Uoyf9O4w==
X-Received: by 2002:a05:6000:2dc5:b0:4b3:71c7:42bb with SMTP id ffacd0b85a97d-4b371c74483mr61839647f8f.19.1796206057424;
        Wed, 02 Dec 2026 02:07:37 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:36 -0800 (PST)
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
Subject: [PATCH v15 08/35] crypto: amlogic - Drop status field from meson_flow
Date: Wed,  2 Dec 2026 11:06:47 +0100
Message-ID: <20261202100714.115460-9-jnieto.alaber@gmail.com>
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

This field is used only to check for timeout. But there is more
convenient way to achive the same goal.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 13 +++++++++----
 drivers/crypto/amlogic/amlogic-gxl-core.c   |  1 -
 drivers/crypto/amlogic/amlogic-gxl.h        |  2 --
 3 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index f6c13d8fcb47..cd94296e4d9a 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -228,13 +228,18 @@ static int meson_cipher(struct skcipher_request *areq)
 	}
 
 	reinit_completion(&mc->chanlist[flow].complete);
-	mc->chanlist[flow].status = 0;
 	meson_dma_start(mc, flow);
-	wait_for_completion_interruptible_timeout(&mc->chanlist[flow].complete,
-						  msecs_to_jiffies(500));
-	if (mc->chanlist[flow].status == 0) {
+
+	err = wait_for_completion_interruptible_timeout(&mc->chanlist[flow].complete,
+							msecs_to_jiffies(500));
+	if (err == 0) {
 		dev_err(mc->dev, "DMA timeout for flow %d\n", flow);
 		err = -EINVAL;
+	} else if (err < 0) {
+		dev_err(mc->dev, "Waiting for DMA completion is failed (%d)\n", err);
+	} else {
+		/* No error */
+		err = 0;
 	}
 
 	dma_unmap_single(mc->dev, phykeyiv, keyivlen, DMA_TO_DEVICE);
diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 58d56f352dd6..81d0e8731ab1 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -53,7 +53,6 @@ static irqreturn_t meson_irq_handler(int irq, void *data)
 	for (flow = 0; flow < mc->flow_cnt; flow++) {
 		if (mc->chanlist[flow].irq == irq) {
 			if (meson_dma_ready(mc, flow)) {
-				mc->chanlist[flow].status = 1;
 				complete(&mc->chanlist[flow].complete);
 				return IRQ_HANDLED;
 			}
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index e14cd5021add..cf07c5fbc5bf 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -59,7 +59,6 @@ struct meson_desc {
  * @engine:	ptr to the crypto_engine for this flow
  * @keylen:	keylen for this flow operation
  * @complete:	completion for the current task on this flow
- * @status:	set to 1 by interrupt if task is done
  * @irq:	IRQ number for amlogic-crypto
  * @t_phy:	Physical address of task
  * @tl:		pointer to the current ce_task for this flow
@@ -68,7 +67,6 @@ struct meson_desc {
 struct meson_flow {
 	struct crypto_engine *engine;
 	struct completion complete;
-	int status;
 	int irq;
 	unsigned int keylen;
 	dma_addr_t t_phy;
-- 
2.47.3

