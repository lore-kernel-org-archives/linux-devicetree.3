Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206058;
	b=qTD8mjAajzrf7/SE949gQzwV+CHzg0zy204TNAEQwrp6bibvc3NnUpmbmitNE71Icv4t
	 mtGlA0vCjDzqT0w8w5LffEE8ACtDCLLw4GCD22MgfOMgkwVUVWVxy3WcOy8OPVcLnhS2t
	 qnCPj8jZMAzsERJlqMlg+lotNUpgq922EGd61aIOgOhpHheHj2Mw3EIX9UvQxvslb7h+H
	 K9TFpCX3+R7y4wird6A70C81wvZHMAnsmJkwXOGgQ+msjSDxM6IOEjvgWyC19ECvzOh+l
	 UyO1KQMBDRM1MrhyP9VdGTXb7auT9hgRaF9lKVd1w4D1SCtOS7i0c/22jgxhE6dnXZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X8JeDzhJHnWOhoqjF2za0cnIeBJ1CpXJloLBRIoPMTc=;
	b=uMN9Gn11mSb144AmxUOhzusnk+AyNqGCzR5HuXlzjeOrPQbijjNg6QVDyspYAZGCtxZY
	 i8CldXpSbg+U4vtFsDa7RCONGKGGVCrR+4u7pv5zvqJO893d6VPrMd1UwblZt61R0U1h/
	 ohno0DhlbIJ4dXIruun2Pu5b210n+qzluiZrwQsUO+w7e/RhovVDhiUqZW0GbLOV7lGwn
	 nJDNrrUsbRKmh6/Gxyg3SU2y7gDXzFn8CvwHy2u3haH3SOnZ7HO6LivSyq4+7/PBrXzu9
	 CpGgKeDhEa2XYi8+pQMf87Y0Y7RVpQakEjybnQsoj0t9qFu3257fCHp/avx/I4YMiaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P/p47dzD";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7293B606A33C
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7293B606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P/p47dzD
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so7623572f8f.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206056; x=1796810856; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X8JeDzhJHnWOhoqjF2za0cnIeBJ1CpXJloLBRIoPMTc=;
        b=P/p47dzD+rbrnzeEb0Y7qDtC+Ab1Tmac6JJOa3JDbC86wMMxxoP0YmCAX1YVHq6fmz
         KqqU2SdtvabY7D+b7Ni/eBSuT1sZEIkYPgYnV+qeK3RV4mThewI86KILRiVSjdtOHvSr
         IovJsEz+LfuX2iAsXRhpqChAQzFumJtZf4dDhDEGa1jKuoRcHOAF1qCY+g1EubaBYIGU
         3UC6/O2z8YiLgmHE4p8X7SqwC9YPExlg7Y4uXWXEiKf0Hn2R4aihOPM21MHEidAdo7FO
         /1cRl7x3eYsMsV6UMr4Gmwz1qrNlS8h/sGeEF75+1dFkaxdFvD0THFz0F0hPBlFqtzw/
         jbWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206056; x=1796810856;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X8JeDzhJHnWOhoqjF2za0cnIeBJ1CpXJloLBRIoPMTc=;
        b=sFsUwToJo5/buYJatifQDpp+Cer8rgr5FKexsJFPA+iJAZ9EjCymAIrdpAPgFE5UV4
         DHjAHL7feTD1bbBvV7jS2LdqX9qCh237/Ni7aKElz5x4v4MBTrEDzF6q4s2AHBMjmEi6
         CB48SBDfkL3i9Z1BlF9oDXfza0ehKaPmZkmcFdzWJfMvv21MVtlM/HiMGJP3c5MI6dwD
         BDkd9iw1ZwlbAF85+sIUVLnhRfA7ttvsIJhIxXkiHj+BTCnswdGabNWBhczfjPT02i6x
         S7rRTwOsH4Ww2TcU+NFpESA3GbpQadpU8zUkhrBZzwhsP+mbrd8sMhBj5IfuRu92LXPJ
         OjcA==
X-Forwarded-Encrypted: i=1; AL+hErGgn4xQFR2QN4cMsrrjEW/QFjnSpDbhjwgurs4+echTbCqdIpFBnpTZsPy+tAmVue0D9apnvgQVktSH@vger.kernel.org
X-Gm-Message-State: APuU4Z9afeLhP3t3s6WZyLNBFojmAORjT+m61TVZXX1SKO/M7BXeaI0Y
	KHKtlrJX3OiJFLxaxjgxj2FJE/36a8Et31czQUj/wzDj7o8BJEtnINoq
X-Gm-Gg: AZFdTZcSAXLDLGozKG8jp/5ODcCZXPAmHKz1ZEgz8bHCgg8U001YNgrUGbBo0DI4BEh
	OLCsjmoYgVT+Nx1BUahD4IwjybEUqh/0n8aThA8x33VqkR7p7etGOk0kiOCIchJh34001wTd9XN
	vgiOCCJWzTQZ5R5rRLQJMCWNSGQaVpqUihKSZt1ZWYs5XF3gWPOvwIT3oobmWbob49JcsblnFDo
	gyk+ssfrHagbJLsrZQ7u6m4i1HUi9+w4S9APVvrgqc9Jsus0hK+CdQq/PXo/lWHfIO/ZdFUHmpc
	jmKhClZhUidQszsi5fxOgKVP5lgo4jngWYMbQ8jvbrLUl5bCFmv/YdHOuVU7Yi8tE3M1OOJcjc/
	BMqxy7ChLJsqaM7WR2oxbr414+Elg0ScGh5s1uSRijJr0vsuHvxg9LqTD8L04ELEIP+w1DUuB4q
	syDp5DyQ3gpuwRzhFp8p3SWQApSCx6tUK1we492SVdVSG+F+dWUD13lyN37eXOmD8STfav46N42
	xzjnTuw6GqxwhoK3rZrTD1AYP3fxdJRN+M/h1/6/s88GoaDAX5L+6as7EMrK8FzqpHNpUdh4kLZ
	dYt6CLIehk9bJe6x+436+G9Yb9/I9UG5cYYbWSnjMww2Ow==
X-Received: by 2002:a05:6000:420b:b0:4a7:518f:bec2 with SMTP id ffacd0b85a97d-4abb2ce47d7mr78270265f8f.28.1796206055812;
        Wed, 02 Dec 2026 02:07:35 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:35 -0800 (PST)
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
Subject: [PATCH v15 07/35] crypto: amlogic - Move get_engine_number()
Date: Wed,  2 Dec 2026 11:06:46 +0100
Message-ID: <20261202100714.115460-8-jnieto.alaber@gmail.com>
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

Move get_engine_number() function from cipher.c to core.c

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 9 ++-------
 drivers/crypto/amlogic/amlogic-gxl-core.c   | 5 +++++
 drivers/crypto/amlogic/amlogic-gxl.h        | 2 ++
 3 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index 62aa82e1cb5d..f6c13d8fcb47 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -17,11 +17,6 @@
 #include <crypto/internal/skcipher.h>
 #include "amlogic-gxl.h"
 
-static int get_engine_number(struct meson_dev *mc)
-{
-	return atomic_inc_return(&mc->flow) % mc->flow_cnt;
-}
-
 static bool meson_cipher_need_fallback(struct skcipher_request *areq)
 {
 	struct scatterlist *src_sg = areq->src;
@@ -297,7 +292,7 @@ int meson_skdecrypt(struct skcipher_request *areq)
 	rctx->op_dir = MESON_DECRYPT;
 	if (meson_cipher_need_fallback(areq))
 		return meson_cipher_do_fallback(areq);
-	e = get_engine_number(op->mc);
+	e = meson_get_engine_number(op->mc);
 	engine = op->mc->chanlist[e].engine;
 	rctx->flow = e;
 
@@ -315,7 +310,7 @@ int meson_skencrypt(struct skcipher_request *areq)
 	rctx->op_dir = MESON_ENCRYPT;
 	if (meson_cipher_need_fallback(areq))
 		return meson_cipher_do_fallback(areq);
-	e = get_engine_number(op->mc);
+	e = meson_get_engine_number(op->mc);
 	engine = op->mc->chanlist[e].engine;
 	rctx->flow = e;
 
diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index b972df44e8b5..58d56f352dd6 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -22,6 +22,11 @@
 
 #include "amlogic-gxl.h"
 
+int meson_get_engine_number(struct meson_dev *mc)
+{
+	return atomic_inc_return(&mc->flow) % mc->flow_cnt;
+}
+
 void meson_dma_start(struct meson_dev *mc, int flow)
 {
 	u32 offset = (mc->pdata->descs_reg + flow) << 2;
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index 64f2f0e63f12..e14cd5021add 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -159,6 +159,8 @@ struct meson_alg_template {
 #endif
 };
 
+int meson_get_engine_number(struct meson_dev *mc);
+
 void meson_dma_start(struct meson_dev *mc, int flow);
 
 int meson_aes_setkey(struct crypto_skcipher *tfm, const u8 *key,
-- 
2.47.3

