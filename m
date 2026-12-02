Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206270;
	b=a9NsdYSz0r7YB+iQ7uF7p0PW1HRqmCBiCeFyMDzoOEc9Dapuzcy2WRIFr/5mKUQbImqr
	 JM0zRVamtg/UxYQucoG/qdqfkycJcQLA2/ucqRcE/hlfBUIkIqNOmT/4ncBetDaivWKSF
	 6v51NF564Pc9AFxYO1VJLP004ISTK6jwjdSEG7icqmbvd8UzJOqRmxKBZGUwJBludG+vD
	 kto2z23qGa/CNZ/WleS7XzyMDCZg8ck+zA3UL8tDjPsOkm4QLHbMJFme4nQkXTOU73860
	 heL4buBXZDXpLxgyMmHq6oKlEoge2x1NUlZUqI/zb1kfKdMSmomcCnHzg9SrL3gvnNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jo48R/rzPU0am2rQpuYXg3SJslqV2Kyaq0H7/Wb2Q9o=;
	b=nizVuGb1Q0yupjZVQIcB00NTu7GS9pgHf8H2antfz3dqr5gGc8KLEnX7ytXB9h/tlzB3
	 SSZiLAbOlF+ZOqXD2wLMx9PawYN7qzkdN+mZOwlM6DLnuMwmtB+u921OEJREyW1FN4SJd
	 Pvm93LP87Kb7W7XN2+jRfxJtTv4h4gVDMSkadWtlq7CCJT0WVE3/fzykleaUFQXkUNm9C
	 s8qYMpE5lyAtzm8L5DMH7+t1YAFgPMRKxS6zejxjj4Xx7DSnjlv7zJTIOoXUS6Jp2xnxL
	 Eqag5P3XB5q1wXNaV4dN5AW1mT0QEOqTjPH0FLuIcsBD2UatakUTL7LVhRkx0tpy3bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XKMr0b88;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDDF5606A32A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:11:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDDF5606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XKMr0b88
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso68060975e9.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:11:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206268; x=1796811068; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jo48R/rzPU0am2rQpuYXg3SJslqV2Kyaq0H7/Wb2Q9o=;
        b=XKMr0b88DgS+8Ku9kDUWTsCASzEqCBmFNpXY7Yn5OVRtGLAz83KSuwFpWT1Or55HLg
         uC6mI1xsFBxPClWp9JqQoKEyHz8OrURAbti58NpaZyWwBoMOrdCT6q6uOlMvBaiNoc4j
         5f2g9+pnDbWbHgFp7IpnbZ/d9VlJO9aAMydaPw5/x/6U7Y96nmUlgQ9mxiAvHVPjyg5v
         xuk+8M3nogj/OvpyfjqRHA7xLevnoS8ukIB4BNbsFdBQWBgWBvSSAuAx2w2XWhwfufgo
         VcRHQDpeKQCFmZ6xdIvCNGcII05UuXYHAgh30MatIflegbOjyQF0hNXSp1yrIqYQbt98
         NC7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206268; x=1796811068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jo48R/rzPU0am2rQpuYXg3SJslqV2Kyaq0H7/Wb2Q9o=;
        b=E72odYUyCa4S++7j+fpyxcvmjkNlnyMOnllapZ9Ii0R0PQDtDx9wUVu6HsgJtztUC7
         2/QIG6LIqtgZ6Z9zKKCvGwvJz8xSWAnh2hwj+P+9ghUDfRXDb7AQwGjzBoQBo58eeVjq
         MKmax94Vp8VVBLCZHz6ImfQZMUuO191ZAaNYel+3ARTJoNnr3BsY2RBIajPoEKUrzEoD
         E21hzQ9UwT6QoCzgj1J0whHWhHI8nXfN+crQfFKVzq2dWqxGgZ3NOkXvCXUeQQCqKbPO
         XVaftzbqBF51iUJzGJeVS6xw5V5KQZ/2/T1EyXyYpNcN7u5wl0IdwqvzQYViMnAw1UBm
         pJXA==
X-Forwarded-Encrypted: i=1; AL+hErHSzvOJ82zC5GQ1LNuC4RSTG9KecDp+4EM7Wlu8IJFHmTNhW3r12p8vaOgoZv8jrMu8wAMRbcPnNGPr@vger.kernel.org
X-Gm-Message-State: APuU4Z/RmMAjKOYlnU07MsIdMazYN+vuFPGkQpPlJx3QIkTFSybW9kyv
	NzFChDwvuTt92zM4xamaGg2bH//gz6OfU6X/U7M9pwJd6aHqL2f2rO0V
X-Gm-Gg: AZFdTZdxPWpbxqscmV0PNNmLFToXsaYaOtuDPaH1TthyrGgMQUeCjXx7al0hIrv40b7
	3XKuhfOaeV/PeDW6Vyqab46uZX8DZc3fRx6LrUCPlv6H44qnuduFFj1LKWhwOrV3JoJlidAM0Bo
	KqXywHP8//rp5HwyCcTFecbHDTjoJUv2m5zZ4OB9zd8hf/3jaicH397HBb0+sEcgq8kynE1k6dA
	AbQuSdOG9aKFYXE2tvV+IenPMVQpx6P/wMChRi3WGcPQJLn0lPJJmFFHKgiYxpwksCX4C/KK3P/
	sLNvATNVclGC+I4/Sl1PEN4KrAgN7hkK+Oa5wqQD7RriZ67tahaP00y0MyM3xHBKS4RaDE9/34V
	/UN06myhByBgmh8mNoKu+YzI1xC6TuWSX//S9eCD8ZtKXngVbjsk7KBUyOij7hy7f4LO7c6z2Cn
	3wCSZIwJN58XLLcWEssLrqS94wNb6Fqp9wVUl0GWFF13KRaYRLrcJhXSF2cTn3Xw9Kni10RS+kV
	X34qbOohQrjKaeQ8qhk6zdeo5zhAS3VZJuIIenDQjiJ8XaLxZ7Mkm8CNoNQMEehO+kfTsBzxQUJ
	gPqqSf8GPxO9ROYY4zyL11+QPSPePMm/c4S9pp84UGF18w==
X-Received: by 2002:a05:600c:4755:b0:4bb:7033:de79 with SMTP id 5b1f17b1804b1-4bb8881dd02mr826355085e9.35.1796206268157;
        Wed, 02 Dec 2026 02:11:08 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.11.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:11:07 -0800 (PST)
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
Subject: [PATCH v15 34/35] crypto: amlogic: keep the cipher key/IV buffer per request
Date: Wed,  2 Dec 2026 11:10:35 +0100
Message-ID: <20261202101036.116145-14-jnieto.alaber@gmail.com>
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

struct meson_cipher_tfm_ctx is shared by all requests of a transform, but
requests are dispatched round-robin across the independent flow engines,
so two requests on the same transform can run concurrently on different
crypto_engine threads and race on op->keyiv (the CBC IV is rewritten for
every request).

Move the DMA-mapped key/IV buffer into the per-request context and use the
DMA-aligned request context accessors so concurrent requests no longer
share it.  The per-tfm key is still kept in meson_cipher_tfm_ctx and
copied into the request buffer.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 20 +++++++++++---------
 drivers/crypto/amlogic/amlogic-gxl.h        |  2 ++
 2 files changed, 13 insertions(+), 9 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index e3a0b75c7daf..3264264514f5 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -64,7 +64,7 @@ static int meson_cipher_do_fallback(struct skcipher_request *areq)
 {
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(areq);
 	struct meson_cipher_tfm_ctx *op = crypto_skcipher_ctx_dma(tfm);
-	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx(areq);
+	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx_dma(areq);
 	int err;
 #ifdef CONFIG_CRYPTO_DEV_AMLOGIC_GXL_DEBUG
 	struct skcipher_alg *alg = crypto_skcipher_alg(tfm);
@@ -145,7 +145,7 @@ static void meson_unmap_scatterlist(struct skcipher_request *areq, struct meson_
 
 static void meson_setup_keyiv_descs(struct cipher_ctx *ctx)
 {
-	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx(ctx->areq);
+	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx_dma(ctx->areq);
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(ctx->areq);
 	struct skcipher_alg *alg = crypto_skcipher_alg(tfm);
 	struct meson_alg_template *algt = container_of(alg,
@@ -161,7 +161,7 @@ static void meson_setup_keyiv_descs(struct cipher_ctx *ctx)
 		return;
 
 	if (blockmode == DESC_OPMODE_CBC) {
-		memcpy(op->keyiv + AES_MAX_KEY_SIZE, ctx->areq->iv, ivsize);
+		memcpy(rctx->keyiv + AES_MAX_KEY_SIZE, ctx->areq->iv, ivsize);
 		dma_sync_single_for_device(mc->dev, ctx->keyiv.addr,
 					   ctx->keyiv.len, DMA_TO_DEVICE);
 	}
@@ -185,7 +185,7 @@ static void meson_setup_keyiv_descs(struct cipher_ctx *ctx)
 
 static bool meson_setup_data_descs(struct cipher_ctx *ctx)
 {
-	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx(ctx->areq);
+	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx_dma(ctx->areq);
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(ctx->areq);
 	struct meson_cipher_tfm_ctx *op = crypto_skcipher_ctx_dma(tfm);
 	struct skcipher_alg *alg = crypto_skcipher_alg(tfm);
@@ -228,7 +228,7 @@ static bool meson_setup_data_descs(struct cipher_ctx *ctx)
 
 static int meson_kick_hardware(struct cipher_ctx *ctx)
 {
-	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx(ctx->areq);
+	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx_dma(ctx->areq);
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(ctx->areq);
 	struct meson_cipher_tfm_ctx *op = crypto_skcipher_ctx_dma(tfm);
 	struct skcipher_alg *alg = crypto_skcipher_alg(tfm);
@@ -301,7 +301,7 @@ static int meson_cipher(struct skcipher_request *areq)
 {
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(areq);
 	struct meson_cipher_tfm_ctx *op = crypto_skcipher_ctx_dma(tfm);
-	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx(areq);
+	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx_dma(areq);
 	struct meson_dev *mc = op->mc;
 	struct skcipher_alg *alg = crypto_skcipher_alg(tfm);
 	struct meson_alg_template *algt;
@@ -336,7 +336,9 @@ static int meson_cipher(struct skcipher_request *areq)
 	if (algt->blockmode == DESC_OPMODE_CBC)
 		ctx.keyiv.len = AES_MAX_KEY_SIZE + ivsize;
 
-	ctx.keyiv.addr = dma_map_single(mc->dev, op->keyiv, ctx.keyiv.len,
+	memcpy(rctx->keyiv, op->keyiv, AES_MAX_KEY_SIZE);
+
+	ctx.keyiv.addr = dma_map_single(mc->dev, rctx->keyiv, ctx.keyiv.len,
 					DMA_TO_DEVICE);
 	err = dma_mapping_error(mc->dev, ctx.keyiv.addr);
 	if (err) {
@@ -395,7 +397,7 @@ static int meson_skdecrypt(struct skcipher_request *areq)
 {
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(areq);
 	struct meson_cipher_tfm_ctx *op = crypto_skcipher_ctx_dma(tfm);
-	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx(areq);
+	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx_dma(areq);
 	struct crypto_engine *engine;
 	int e;
 
@@ -413,7 +415,7 @@ static int meson_skencrypt(struct skcipher_request *areq)
 {
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(areq);
 	struct meson_cipher_tfm_ctx *op = crypto_skcipher_ctx_dma(tfm);
-	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx(areq);
+	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx_dma(areq);
 	struct crypto_engine *engine;
 	int e;
 
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index e76576f05271..2a298763b99b 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -125,10 +125,12 @@ struct meson_dev {
 
 /*
  * struct meson_cipher_req_ctx - context for a skcipher request
+ * @keyiv:	per-request key/IV buffer (DMA-mapped)
  * @op_dir:	direction (encrypt vs decrypt) for this request
  * @flow:	the flow to use for this request
  */
 struct meson_cipher_req_ctx {
+	u8 keyiv[AES_MAX_KEY_SIZE + AES_BLOCK_SIZE];
 	u32 op_dir;
 	int flow;
 	struct skcipher_request fallback_req;	// keep at the end
-- 
2.47.3

