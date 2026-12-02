Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206257;
	b=VYNfvEGBEFktI476uyFdi3RNEusB5uFkkQGr9cF0FZUCb1/rY30sKmpLiCZ4dMr8yG67
	 o+oHX5bcPoCla1CS+3pz0nFUWD6NB50y5TIDUY8NZDSfBd7Yp/X8uLGN4XvX17QTcB/59
	 DipXv8oMkoRLLqW9V+Z+B/3XoUdG+V068wRiNoOwuNKWXzufZlR4u7Y9i07aI6UCArt2s
	 dP97ElvwN8bBwhDHOYrmuuuVYbA8IknbV1MzTVB6sfqES/Jt4I/PT/p2ubfKwUfnhMbFq
	 EkvM9uCSdqfROPEXNsyk3ZhytqS0oFVgWC+Cs7hAgcIksVv4ZUDJ41zsH7IYp6dpFmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P/zm0au68m57Hq6vfLAu7YErRpN2OWQzOgDKVXe4cXU=;
	b=4b09gRRwu9zGzqhvJGioT5gqeaXkulk2PgAGCrLyUPdsOMGFjhqDeaa5jgvpPT0B+LKJ
	 f8Bag+i8fxfLbJR+COzdb3pEuhqAparPcC3/cDwOvhPLYaKl0jwbv+6dSZokyWeh88qsG
	 ZYwbSBCIPUsNo8LhKbeG6jl6dtiOfOOExTwqbHjmIwv7w9Bu43pjm4sU48wxrx/RuCTkK
	 djxHazOM0+ANOyrdVs5WgW+Irr8ANX4UZKre2R0GJecTu5/wf/cAZMl5EUG2ZIwgivCmx
	 y40lIVV7bfSZ4jrCqT9U5owYGt/QT0iN9XTB4qzmKjRUfcLkjlkkiDQs21093oRaTlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h56ClwF0;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5B7160A2601
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:10:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5B7160A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h56ClwF0
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso11910575e9.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:10:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206255; x=1796811055; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P/zm0au68m57Hq6vfLAu7YErRpN2OWQzOgDKVXe4cXU=;
        b=h56ClwF0MbhkupBuQHkSQXRDAh5RIRZamibw2C1NgQnae5jnmSaCPIyjodRRisuWMI
         QMMRhDJcRsXTLmXsEYc4LJIDYLEjhdOYXUN6sZeUMB6CGpIKm/QHyODFS6TfEbEZwygD
         DHgk6V9TjDf4oB10xKUolhji5+g9+TflGlyumlLLle0duQJSfaEoYT7Bm+AkSaB2iay3
         Vh1WqaJvKuuxjXYbIGCjVOCfFKm8NT4yDUBprNycYOEvV93/nTb8varLOBFeuKzFxUtX
         l5IbTIKRrzcmGNj3xkYO9r49KqnYp0nRljXBaPfA6a0b4C6WS5QAUPBV2tV8Y8+ffn9x
         RO6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206255; x=1796811055;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P/zm0au68m57Hq6vfLAu7YErRpN2OWQzOgDKVXe4cXU=;
        b=vpugE5cjw4GA6N4BjC18RU0hbN7clWKf+VyWlcVLv/wolN0rPnh9X+qRxSeeEF5Dv9
         oCjlyzFF1ZkFXN0rUyYYh49x4Es6+zubxzxongzNSaawB1WtDE3psBkY8iZGfBSs27xa
         SJ2fZsvR6vB59SNzDIt9PYMPOjtnH1sXI9s0jmsT3adnq7e/mf3QhViHoDTISKnXoLPO
         UUQOdoKAhZ3In2dr1HxUv9/GtEZr/a2UUjarTWheQbZ7IWNL+1fzweX/HGL/+ZMmyGC+
         65mS2zaf+V5GFef9ulytyxqs7khKpnEwT47ZKQ8htuAlO27OtdE5s1kAMA3Naq/guYH9
         fFYQ==
X-Forwarded-Encrypted: i=1; AL+hErFlP0y/5rXJX9kFwbWaSvCRAlyGCuFl5a6ryJPmAI6YOA7AvARrelSV60QWCbBKoXSR6HbMpaQ/YVAw@vger.kernel.org
X-Gm-Message-State: APuU4Z/LJKP6SEzx3tXTuawXsChCyuPfk2VLlDomHFb3wHHB/1bhVe2P
	8F0Sf43GFQbMuR0SfUWrX7zrdLvPXQBCNq7K1RYbTCCwDFmAZXfFLZoK
X-Gm-Gg: AZFdTZdsZw8Ns0aHvq8UkHFr2y/g5qQXc7mp9YiDC2+c2zjFmDtudoPlr0LiZEER1ws
	/9B/In9HYXlKcyvPL08rq3In8LioswPL4R9KqaJb/aq+6Tl7HtQHHDS1F+cJhzfg2naGwmgkmqQ
	1O9GcYmsx9Omdh+dIGzBUlsJK/fXRaWF320Lev9mC380t/HivUw7Dt1AVj8hUGgu3SKt/8M8YJL
	hh3wBgnH7Frs1Y3ywpFYSG8bfOsX/pa2aVLw/Oict7w9uIMN97BQipqyEKd73huhUE36vJV6kYV
	YKPZ7CNcGDSgnztR+QBDFyXpDa7Q23cYzUUHWTE746Bcub3MbgL9W7wMZTQz64olwqUoHFlN0oo
	LxLTQ9jZGuAJ2j2lLtu1jgpEoBpewqZ09/93M7B21zmhxUvLPVg2KAARj8hkKEUkzNyY5ZdynFR
	aTQIdOgld+AgXLc5RHM7R4ICT5c38ie+eS9iwCvziBOcbMZMJ82uEJQvFEvW03GnqQHswvKfg3F
	HIXsV5fKOcEcDb1vDSaDU5hp7tYW/sEx0r1wqpDIvuoTgSVmbIPExSjC8hn2JSClIuz2VjKJMVQ
	AxL1Kn4FB/3sQ7EvRE+1ir3LO9YQTsJxHvga+kmH68pyZA==
X-Received: by 2002:a05:600c:19d0:b0:4bb:65ed:b55c with SMTP id 5b1f17b1804b1-4bb88824b18mr785452965e9.33.1796206255092;
        Wed, 02 Dec 2026 02:10:55 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:53 -0800 (PST)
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
Subject: [PATCH v15 27/35] crypto: amlogic: fix setup descriptor lengths and CBC IV reload
Date: Wed,  2 Dec 2026 11:10:28 +0100
Message-ID: <20261202101036.116145-7-jnieto.alaber@gmail.com>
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

The key/IV setup descriptors were misprogrammed after the descriptor
refactoring:

  - meson_setup_keyiv_descs() always emitted setup_desc_cnt descriptors
    and set each length to the full key/IV length, so on the
    three-descriptor platforms (GXL, AXG) the later descriptors read past
    the DMA-mapped buffer.  Emit only as many descriptors as needed to
    cover the key/IV (one per 16 bytes, capped at setup_desc_cnt) and set
    each length accordingly.  For ECB this yields one or two descriptors
    instead of three, avoiding the out-of-bounds DMA read.

  - The CBC IV has to be reloaded into the key/IV buffer on every hardware
    kick: a request can span several descriptor batches and the IV is
    updated (chaining) after each one.  Keep the CBC IV copy and DMA sync
    in meson_setup_keyiv_descs(), which runs once per batch, and drop the
    now redundant copy done before the loop in meson_cipher().

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 13 ++++++++-----
 drivers/crypto/amlogic/amlogic-gxl-hasher.c |  3 ++-
 2 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index c11ccbaf920d..53fd339ea7d7 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -154,6 +154,7 @@ static void meson_setup_keyiv_descs(struct cipher_ctx *ctx)
 	struct meson_dev *mc = op->mc;
 	unsigned int ivsize = crypto_skcipher_ivsize(tfm);
 	unsigned int blockmode = algt->blockmode;
+	unsigned int desc_cnt;
 	int i;
 
 	if (ctx->tloffset)
@@ -165,14 +166,18 @@ static void meson_setup_keyiv_descs(struct cipher_ctx *ctx)
 					   ctx->keyiv.len, DMA_TO_DEVICE);
 	}
 
-	for (i = 0; i < mc->pdata->setup_desc_cnt; i++) {
+	desc_cnt = min(mc->pdata->setup_desc_cnt,
+		       DIV_ROUND_UP(ctx->keyiv.len, 16));
+
+	for (i = 0; i < desc_cnt; i++) {
 		struct meson_desc *desc =
 			&mc->chanlist[rctx->flow].tl[ctx->tloffset];
 		int offset = i * 16;
 
 		desc->t_src = cpu_to_le32(ctx->keyiv.addr + offset);
 		desc->t_dst = cpu_to_le32(offset);
-		desc->t_status = cpu_to_le32(DESC_OWN | DESC_MODE_KEY | ctx->keyiv.len);
+		desc->t_status = cpu_to_le32(DESC_OWN | DESC_MODE_KEY |
+					     ctx->keyiv.len / desc_cnt);
 
 		ctx->tloffset++;
 	}
@@ -328,10 +333,8 @@ static int meson_cipher(struct skcipher_request *areq)
 	if (ctx.keyiv.len == AES_KEYSIZE_192)
 		ctx.keyiv.len = AES_MAX_KEY_SIZE;
 
-	if (algt->blockmode == DESC_OPMODE_CBC) {
-		memcpy(op->keyiv + AES_MAX_KEY_SIZE, areq->iv, ivsize);
+	if (algt->blockmode == DESC_OPMODE_CBC)
 		ctx.keyiv.len = AES_MAX_KEY_SIZE + ivsize;
-	}
 
 	ctx.keyiv.addr = dma_map_single(mc->dev, op->keyiv, ctx.keyiv.len,
 					DMA_TO_DEVICE);
diff --git a/drivers/crypto/amlogic/amlogic-gxl-hasher.c b/drivers/crypto/amlogic/amlogic-gxl-hasher.c
index 978cdcd8a4f9..710dd413bd51 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-hasher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-hasher.c
@@ -253,7 +253,8 @@ static void meson_setup_state_descs(struct hasher_ctx *ctx)
 		desc = &mc->chanlist[rctx->flow].tl[ctx->tloffset];
 		desc->t_src = cpu_to_le32(ctx->state_addr + offset);
 		desc->t_dst = cpu_to_le32(offset);
-		desc->t_status = cpu_to_le32(MESON_SHA_BUFFER_SIZE |
+		desc->t_status = cpu_to_le32(MESON_SHA_BUFFER_SIZE /
+					     mc->pdata->setup_desc_cnt |
 					     DESC_MODE_KEY | DESC_OWN);
 
 		ctx->tloffset++;
-- 
2.47.3

