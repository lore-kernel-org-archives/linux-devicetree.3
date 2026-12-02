Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206062;
	b=JYX+Umj1k6QUgDvMzC5QN/R1Z1vJo2JooOULH6TSt+KIS2BmY000T8o/bNiWtnQCywJp
	 HtBEhTuy8Qk2HLpHjuN0yzCnjiJWSymhsmNDxrcD7vKM7yi9TZZT1m5ZIZLBmRw2MTETo
	 RubMcE8NKNjXkq2NkaqxzU6rjYoEj9Xk8R8GydgjrGUlhoddpe5whiuRywnu/k0biJVRp
	 K2U7HHdcEkuncNHPGMBLMhf/eb7+4zBUKM5NUdUHvx33HEzYMCl+aA8f0BRRDMMFMlKOf
	 +0GW/DOxTxyz5EAF8/hmSwOS3JHcet/i/0ATsdp96N746DJv/xDjhK4b5lI4cl3jajg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8caqw5VOHObHa9i6jaNTfn3l3k3FsQZTUOVIpve7oUM=;
	b=I90RdckOSoLt8Bsf4F45GylqjESGpuOY27oCcl5RHRwT4jui5UhCJBScrHqMR5OKJJGk
	 JwUXrRaaFSQUJpEIsnG99MOA94HiKxOgWIOWQUNqEQhQfzIBMG6JHaN6C7Ib22chX3xxN
	 +jtp4Gsq6kksR3n7rSlQUXqlLv9hicPy2D2m5oPZPguv9nsGlKWIU3bMbLDLiyTt6OkB3
	 fqIsfdSVJoLl7wDipTkZRqdcj1lTCYNa5mAr9NUXGoOUuwP2XgPXwp5q14HdlZ/tiN1Rg
	 xG+f5BZiNVR7WKvfOrX+M51cZt6SsHiB4sJ2VfpeWmNYNE7kR5KLh04uBwhsOAhEYsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSpKwmpQ;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93CDC60A2638
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:07:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93CDC60A2638
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSpKwmpQ
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so11774265f8f.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:07:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206061; x=1796810861; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8caqw5VOHObHa9i6jaNTfn3l3k3FsQZTUOVIpve7oUM=;
        b=pSpKwmpQ/nyyZtwAPsdKTElRcUPxL0eHhW7a/LoKWO0uGSwQgWW1fd6/m3cwzYDCTU
         Ni+8+4qZ5WpRJC6WJFwauPMNyAPilYl2vWFOkeiv0Eeis9owR9K+HeiGOy8JPSUH+ZDE
         Kw9DgG9rM9Jz22yLyxBNnyERkgLCLlnbsI3yEF5D2uoJXfIK54vnq2MGmAQzsapu4LS5
         Wtkn9a+NjpyymsyJs91YKBw/1CuXPTrGBFEkDCIePtoRb5ikiWRiL3OJeViV9F1GaJ9N
         nP7IWswcBqq/ic3/rRwXGwCgxWkWrJYOtlbxVRq0F9YRw3JvOReLtrLv9mQZrwBm6d64
         46yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206061; x=1796810861;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8caqw5VOHObHa9i6jaNTfn3l3k3FsQZTUOVIpve7oUM=;
        b=Yx6LbLFZY/BQ2S/yUUK0CNJ9sUP99OWGynczmPH5KId0xS9g9Y9epm8L+aHakZt9KF
         rYb/73J19dmnaOLzP0rlH74QEU5gBGnQzzKbNljOOh/RWPaIWZ+w0ohDWpYgCnWSdU+y
         oBn9fHknp76JIDrx7oIgf67zJzMcDdY2Q/DYP8zQBg0Yg0Avbet4AUdQBN6FB2M84fMp
         11lKz/tE7BQ0ElkasXyhqQfRmMrbsqXjsx47X91HAhmkR0K6iMFi93ebx8I/v6X32AQP
         /Wz8hMMaFHi3b5hsGv/8/d921PE66LQBzo6RuQQQOPE9mTINdWh4OPeqC8ePYfz/A4Sb
         JMjg==
X-Forwarded-Encrypted: i=1; AL+hErE09bUEFdNiMCC0PDBOZSdCjlvHOFUF1tVn5IfLvjLrmHfgksVJ5dkxUf/eafwtenBJhcIwRRD7w9tr@vger.kernel.org
X-Gm-Message-State: APuU4Z9uw9OH3Or0ZWq0XeNTR4J+8nINDOmCQj398xZqJAMORP1COS5y
	tT5RteCi2xXhhVAUPJoEy/WnURs+S8Xnnvc9aY2UUzZIg/ga0EvmrEpv
X-Gm-Gg: AZFdTZdMfx3yzbI13p6GixZ69CEa+9qaJFf0VFg0hT7IVJthg7MFvxzOvrDloTAsHvI
	nQLOId2hGJkYLVQaEwPc+nXXPgEDwTQOZX1s+OeGfB8SRSFAm6gpncwWZ2J3aSQHlkLGXO5Y0/u
	B6l2zVWTZoNuU7xktbCu2y6Q1a9Htb7/gwuIeHAvYFiFtansYPaUW/46OyAf2f78QTa+j480zcf
	qfqYIhe4qonNvmXi6Ga6BRFIbGN3+e3C5IRk84GU343DS5A7obkKmjoyYAjq4cGbCM0tpIceWDt
	43F/XLeWFgSbHhSd3AUDZ3PaB4XxBXWF8dtaQY8qEAC95Maly+RoH644K3IZrwhKfKhgBD41X/R
	mvwqFC9D5xIv/gpt7BVEl/T980MQA8sT5xtgckxkeDFS9l6w67XL5EJE0Pov8gcmEacs2bFrKeX
	N63otXj+e+KXj15Y1oYUbyqxhIbvYjyFeWTYYbOgQP4nGlzmrHzJwT+xW7YSgS/5STXy7A4Y88N
	DBvlxpVotUymhMvrxy4sr8DydWxvgvnzK0UPOutdsVacdMw6ik6lJRNtBG7RXKF2p/sAdi6dPv/
	JMq3o5Wyboms+YbTJQMEOVz/baxW+WyeBl/mdLmR8HehZQ==
X-Received: by 2002:a05:600c:4f15:b0:4bb:6861:657d with SMTP id 5b1f17b1804b1-4bb88923954mr933681195e9.21.1796206060766;
        Wed, 02 Dec 2026 02:07:40 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:40 -0800 (PST)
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
Subject: [PATCH v15 10/35] crypto: amlogic - Cleanup defines
Date: Wed,  2 Dec 2026 11:06:49 +0100
Message-ID: <20261202100714.115460-11-jnieto.alaber@gmail.com>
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

It is bad to use hardcoded values directly in the code.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 24 ++++++++++-----------
 drivers/crypto/amlogic/amlogic-gxl.h        | 16 ++++++++------
 2 files changed, 21 insertions(+), 19 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index 00d3247ebea1..c17ce5cc70a8 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -141,8 +141,8 @@ static int meson_cipher(struct skcipher_request *areq)
 						 ivsize, 0);
 		}
 	}
-	if (keyivlen == 24)
-		keyivlen = 32;
+	if (keyivlen == AES_KEYSIZE_192)
+		keyivlen = AES_MAX_KEY_SIZE;
 
 	phykeyiv = dma_map_single(mc->dev, bkeyiv, keyivlen,
 				  DMA_TO_DEVICE);
@@ -161,7 +161,7 @@ static int meson_cipher(struct skcipher_request *areq)
 		todo = min(keyivlen - eat, 16u);
 		desc->t_src = cpu_to_le32(phykeyiv + i * 16);
 		desc->t_dst = cpu_to_le32(i * 16);
-		v = (MODE_KEY << 20) | DESC_OWN | 16;
+		v = DESC_MODE_KEY | DESC_OWN | 16;
 		desc->t_status = cpu_to_le32(v);
 
 		eat += todo;
@@ -214,7 +214,7 @@ static int meson_cipher(struct skcipher_request *areq)
 		desc->t_src = cpu_to_le32(sg_dma_address(src_sg));
 		desc->t_dst = cpu_to_le32(sg_dma_address(dst_sg));
 		todo = min(len, sg_dma_len(src_sg));
-		v = (op->keymode << 20) | DESC_OWN | todo | (algt->blockmode << 26);
+		v = op->keymode | DESC_OWN | todo | algt->blockmode;
 		if (rctx->op_dir)
 			v |= DESC_ENCRYPTION;
 		len -= todo;
@@ -363,14 +363,14 @@ static int meson_aes_setkey(struct crypto_skcipher *tfm, const u8 *key,
 	struct meson_dev *mc = op->mc;
 
 	switch (keylen) {
-	case 128 / 8:
-		op->keymode = MODE_AES_128;
+	case AES_KEYSIZE_128:
+		op->keymode = DESC_MODE_AES_128;
 		break;
-	case 192 / 8:
-		op->keymode = MODE_AES_192;
+	case AES_KEYSIZE_192:
+		op->keymode = DESC_MODE_AES_192;
 		break;
-	case 256 / 8:
-		op->keymode = MODE_AES_256;
+	case AES_KEYSIZE_256:
+		op->keymode = DESC_MODE_AES_256;
 		break;
 	default:
 		dev_dbg(mc->dev, "ERROR: Invalid keylen %u\n", keylen);
@@ -388,7 +388,7 @@ static int meson_aes_setkey(struct crypto_skcipher *tfm, const u8 *key,
 static struct meson_alg_template algs[] = {
 {
 	.type = CRYPTO_ALG_TYPE_SKCIPHER,
-	.blockmode = MESON_OPMODE_CBC,
+	.blockmode = DESC_OPMODE_CBC,
 	.alg.skcipher.base = {
 		.base = {
 			.cra_name = "cbc(aes)",
@@ -417,7 +417,7 @@ static struct meson_alg_template algs[] = {
 },
 {
 	.type = CRYPTO_ALG_TYPE_SKCIPHER,
-	.blockmode = MESON_OPMODE_ECB,
+	.blockmode = DESC_OPMODE_ECB,
 	.alg.skcipher.base = {
 		.base = {
 			.cra_name = "ecb(aes)",
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index 608ce75f027a..15b4335942d5 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -11,19 +11,21 @@
 #include <linux/crypto.h>
 #include <linux/scatterlist.h>
 
-#define MODE_KEY 1
-#define MODE_AES_128 0x8
-#define MODE_AES_192 0x9
-#define MODE_AES_256 0xa
-
 #define MESON_DECRYPT 0
 #define MESON_ENCRYPT 1
 
-#define MESON_OPMODE_ECB 0
-#define MESON_OPMODE_CBC 1
+#define DESC_MODE_KEY (0x1 << 20)
+#define DESC_MODE_AES_128 (0x8 << 20)
+#define DESC_MODE_AES_192 (0x9 << 20)
+#define DESC_MODE_AES_256 (0xa << 20)
 
 #define MAXDESC 64
 
+#define DESC_OPMODE_ECB (0 << 26)
+#define DESC_OPMODE_CBC (1 << 26)
+
+#define DESC_MAXLEN GENMASK(16, 0)
+
 #define DESC_LAST BIT(18)
 #define DESC_ENCRYPTION BIT(28)
 #define DESC_OWN BIT(31)
-- 
2.47.3

