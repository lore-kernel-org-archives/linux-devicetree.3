Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206069;
	b=yDApLKBkwO01lElXR0Rb4J9wMIoZgU+QB7aebepVIWEZSqsYjQzkfMtvqOgXLsxay/cr
	 2tySpxvl9c9ozZsqKZLK2nAbsb+qINL/1OPfoR/Zot/yvKDdnVLxCbLoD8QTHljQSPAE5
	 NFei6TmNmhPO3F6HfEsW1ZF1oNR+5X+g4BeBFa+DvpVIZ5Dy0jHLvD71aSm7or2ifl2hk
	 JYKoxhdGnh9EL5boXjO52mRMVdP0gIFNUqJC0wmFKXRdqKVM1DeiSk6Ln/s7uED0SDcFa
	 bBhbocRxR4r+m/SCTSo4UPDIrDby/glDwnM/dZ5jzWBn7Yov7EDYXAHg0w2q+Gm+pdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2W0O+rrQNcmujuWeDjhjio7pia16U3RxCCpWxNH7ONo=;
	b=OfVwXtvAMVgHMCedryUQlTSdP7bzdyDaxIIbCdhwQP9/K7HIelrIC9UuPMg3zgIrNqrt
	 8tylK+VTZ8ZFsS7GwtqUC06rcUhrlsmk0uj5h/cEbCsZ1h7mZYZARt4PJuH9BUxgjX67b
	 YTgTqryavrUD6wdRkhwJ8hx9eF0DtxQqKoK6UqNu+4qMTmILA1MDtDEjc/v2dgRXa2VYO
	 WDr4twkxRxmhPrbODhzyghTlFryWFlPq1BZPu3qAli4cPiFumrwErcDE3kcKUbu5Wmo29
	 9iFWw+QymRoOLteK2LSvS/6142Lnx1f+9z1OcDwtKeoy+NKjLvl9OCFfGN19kTTeMXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GqBjZ7Ug;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31E5B60A382A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31E5B60A382A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GqBjZ7Ug
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so122571535e9.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:07:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206067; x=1796810867; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2W0O+rrQNcmujuWeDjhjio7pia16U3RxCCpWxNH7ONo=;
        b=GqBjZ7UghHYNqZQLHAkqiPn4eOnl1NzWAm5j+sE5pioh4tS1eTWzu1AwvWENR6lA/o
         /fGX1DK1He8kryLN9ZIKmjS6+y2gTWgnfxJF2oxlgn+7XhRQUaOBsyPolZh1MwymUKwq
         u/uACWKUoJqEbUH4zPXvlRfezH/jTrk19ia7IFua6PQfISIdN0FXC2x12T5z10G4gZnD
         36caQhZ0U3up7AmTh4K7CrxopXSBBkoiUTEbFAnLTfKRVyfuqq5Ks/soS+YVM/kZmCqM
         2LzyQJa/cC5QxB+2wUnCXkAfd88/3rnaskpeaTjprLhGJk/Cpxz9HPvSqAB4L59X7FAa
         4y1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206067; x=1796810867;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2W0O+rrQNcmujuWeDjhjio7pia16U3RxCCpWxNH7ONo=;
        b=oTtlmP6hRY/WFAAPGmCxeGLbZugXc7+QKm/BEuih4tJ41Fy0pZ4oSLtN3oQ5tKTzoP
         y1FcHbrEI35EMFaQ4UCrq+Fm2YoQYwTBkCMnm1DjA8ESnndtBKEbiBi9QtpS03A0nTaZ
         YMXJJ6cAaaSxG5cbFR1fCcezOV5PMxlGT4SfwRbbiSazqaS/3LO8m6GuKVMWs7Sp4hpM
         eYXM7FqLs/SwZP8ev/TV470S4veP2WLAJtkfh5XPUKaYqKCLr+Mr8Zn5wkVVWIaHEL6o
         oTbsV1tFg0GOCGmMA1T/UWrn4UC6D5KIKewZqnKuleb9kfi/AdkdnD2mcoSmJtAdBTqO
         BiiQ==
X-Forwarded-Encrypted: i=1; AL+hErFsr7K/opTASiIerYhf7jjbTAeBEyYT6n5+IheqlpCjzlTm4zO5MmRQnihWCrngtjn9W1A+/DK8Qv2c@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZT+Vcwx+kmyFNAGB177RduNjwXprTBFXcV3OV+qL9d7DAVbdw
	kXiaRmgoiIEnkeRDhCD9rsgSkSNWu3wmqUNKNQlJod6jgyFIMgYUnmf5
X-Gm-Gg: AZFdTZc7kbiNCW3lgrwo2RBy469XBRm4j0KwDPgRc93Z5nY8Hj4lZ50jkqadepL68b2
	Yrk0ibXvHAdCrSNRu9AJtfW3W2hsV0VfuTEKy2QBxEN4O1Djv7Xs1IBRYNeRdagms+85IrSVpix
	SWrl/QTDqR1JQMHDrssI72vbxR5Ceku/2GbcMrWgf6cDRDtuvlynqnhaTE30N0B3VYy/KLLn9UK
	8BKzdmlgl+DOzLFaSy64pUd6qWSNgNXSW8ryerb/5V2yCzM6gr34eS9B6jkwtRL/SaAQIHtaLKT
	8ouP+Sn4qUFWIgB41blV2gf34a/nI5b/O3YsGb2PS9qYL6aNWg2Ica2uAfkS9AyWcte09+SxMRp
	pE+/OCMr+pfoBEER3QaEN50TS5Q+vUfHK8lYNMuR6Rcak0E1U5lbzVTe9mVU5LrDoTWW7BFcQel
	G30wG80S21LzAu2VaNli4JbZRpMzLtmfw8NC9xHxnumO8ipga5sjoDjXNMdmwn718+FINPuuSW6
	yVrWIH15Q2zYIo87bdVHdJQfD5peAq55p0WjXVuF8GaeRBLgjokJS+T0f40x71lCfohmakzcSSd
	B9321Jsu106U8vCzhgRK2n/UflNq+aTjtKyKmf3NTTBAwA==
X-Received: by 2002:a05:600c:34d0:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bb889428eamr809375645e9.34.1796206067471;
        Wed, 02 Dec 2026 02:07:47 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:46 -0800 (PST)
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
Subject: [PATCH v15 14/35] crypto: amlogic - Use fallback for 192-bit keys
Date: Wed,  2 Dec 2026 11:06:53 +0100
Message-ID: <20261202100714.115460-15-jnieto.alaber@gmail.com>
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

Unforunately, not all Amlogic SoC's have a 192-bit key
support for AES algo. In this case, use fallback.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 7 +++++++
 drivers/crypto/amlogic/amlogic-gxl-core.c   | 1 +
 drivers/crypto/amlogic/amlogic-gxl.h        | 2 ++
 3 files changed, 10 insertions(+)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index df42940f1112..6070ee6b488e 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -41,6 +41,13 @@ static bool meson_cipher_need_fallback_sg(struct skcipher_request *areq,
 
 static bool meson_cipher_need_fallback(struct skcipher_request *areq)
 {
+	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(areq);
+	struct meson_cipher_tfm_ctx *op = crypto_skcipher_ctx_dma(tfm);
+	struct meson_dev *mc = op->mc;
+
+	if (op->keymode == DESC_MODE_AES_192 && !mc->pdata->support_192bit_key)
+		return true;
+
 	if (areq->cryptlen == 0)
 		return true;
 
diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 9676b86a5089..f530e238812e 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -279,6 +279,7 @@ static const struct meson_pdata meson_gxl_pdata = {
 	.status_reg = 0x4,
 	.setup_desc_cnt = 3,
 	.hasher_supported = false,
+	.support_192bit_key = true,
 };
 
 static const struct of_device_id meson_crypto_of_match_table[] = {
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index b092d0c89cd8..a44290fcf3a0 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -94,12 +94,14 @@ struct meson_flow {
  * @reg_status:	offset to status register
  * @setup_desc_cnt:	number of setup descriptor to configure.
  * @hasher_supported:	indecates whether hasher is supported.
+ * @support_192bit_key:	indicates whether platform support AES 192-bit key
  */
 struct meson_pdata {
 	u32 descs_reg;
 	u32 status_reg;
 	u32 setup_desc_cnt;
 	bool hasher_supported;
+	bool support_192bit_key;
 };
 
 /*
-- 
2.47.3

