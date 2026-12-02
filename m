Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206078;
	b=4YwFzsej7g69tEOREsUq74TDOoFDknVQeAAeKGd0H2SUyJlWHnA0liHpRZSnjhcJY/F4
	 cbHVGhO3uHNjjSREIREmH/Rn+N/GBFZfFKKVUbXF/mebJJkJ/ClfF5dMkZDVVqx8HMO2r
	 OVLxVn7bixuFDBgSVl9owahKHktwe4hIUnuZ4kmKKulppx/AiayqAvrVXieRZrM3+5yhy
	 3zbsjuo6zO6EIdy+9rDVw3lz+v6i2pd8+ktanCAppYTrmN0AiEcg4IAj7SRn9CggxNdCQ
	 fY0WXrr2IJHsKubeNOlMh8heSO8lCwurAhYQ1PJLnr1CpHBqVtaY1f5zA9R4UQpzgOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6o5PkBcDr5mo9vn6AHRcwo7DgEVc20BXfKxW4pDcM60=;
	b=UarGYkOwYDkCt6L8JyPWvA8ibwiWOQkAJxAmaHuYND8Hoy3TpKYs6tzIdN965JPaDKHZ
	 WgBFjdB4K5OrUU6Ptj4qmL7TAAJXYjozlY33uzuC9kbwR1rQHoJ1PG8FCN8B9xRTi01Ao
	 Ul01kmqyGqWDh/iPhrQwWD545/Bowu9vomSZMmgtHeFPfJCJA++NM8bOb0iRIwOn3kQo9
	 k/nnaDqGgMI2r9Unxf92vGpBVAnUoir47RRUEOK+e65a/aL1p4gdun1C15nW/G+WO2XnZ
	 0r5iDV//4e/U6PXKNyo3ruoNtdcmAIPqeA4d02O9wyLnxu2t/2VQOr4OWSdNqpJ7b1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GeDG2qJN;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 842E560A5BDE
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:07:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 842E560A5BDE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GeDG2qJN
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4aa5833c263so12270589f8f.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:07:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206077; x=1796810877; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6o5PkBcDr5mo9vn6AHRcwo7DgEVc20BXfKxW4pDcM60=;
        b=GeDG2qJN8M+IjgvJbJzP9K4oJhjPu+pm4P+QmJjr5JqqI8hPtj/67aA+5jhABegiZk
         0gcZs2FGbscIf3EHLm+HM4rBEYYyWz2XRysVHuy3yK2rIYKJcR+BOs1bMt3jUNnSiptW
         iZw0X1VYW1ggjKBdIDwMtTShp9d6sZBcTIlyAi4sSsIb0yxgFSb5au6A9rK1NPIqV/o+
         l9SnfoAJkRDJzcUO+jy/cg96eJi6qEnv0NsMUAlPStROeo2Rx9Ygay0dNRjDgzxX76c1
         Ltjtm73Lg0wjBjpOebdRBQvZawdFSvVc41fc/Rx1HS6JAGjyek76XWZ2/L7830xnUpS7
         Awqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206077; x=1796810877;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6o5PkBcDr5mo9vn6AHRcwo7DgEVc20BXfKxW4pDcM60=;
        b=uSQQjY/8XyESUfvY40xIc491I+6btA4AGuAxDaRd95GNqHaDYKJDwtDmF3JWUOkEH3
         6Cw9hlfQZUMMulHfNew234uIdYP3eds3GYNlk9qyWp6xOdCijwj+Z2LAjnq+5L196iSj
         PONS7bpq1ype5oDEGG5qHvSn79T/Um/tFdegnNwH23ulkl7akO2pzRU3RIVpFwxcmsAg
         CTqfEe9JH3N7HSfWrCsJzFIVaq7QSB9o9pr2LlkgTgFjt2nFGzc/75Ljzw8FpcIL0ZIE
         rF6W0p1KIMRrTKZFQCKKCKfra7USK0pEsBJOErVNYhh8GgV599N0hU/0ek1v24qhhQcn
         em/w==
X-Forwarded-Encrypted: i=1; AL+hErHSWzeOkaAtJD2exEgir0V7fsRvMm3PmND/VkhbLK/0FcgAGYhsLlmTNWsBFWoEFKfr+6uZYxQkEm4y@vger.kernel.org
X-Gm-Message-State: APuU4Z/Pyb04CnBolzWGyixtWBem4ReAYeqaZYe2mBCz/3URPySgoDwX
	1MiMUAUiEtZSBj+P3q46an1wDlW1ThIX7p4vXbE9gngK2QwOc+s2Op98
X-Gm-Gg: AZFdTZfy2ciJk7xDgkXSXciDS62y1v78oYpZx6EHlRR+0Oj0bQuX3Ta4URJNHqg90oU
	DKRn1MawzexJT50q7E8g7ucgKVZQf6wmpdhP14TK4fuog8T1cTfo8DG45KgFzVb9M5FFcQoCXi+
	ToASWa0rvh8uJMmEh4Yb5M6F5NbzkLnxa48J5swSWNSTcMz1OxLkf/YkcuRTLMiWa0iilE3aR5r
	17+bVYMoHkGt1Jk1LQFvR9GG5kJl1Kr9vDjuP94S7f35PitlTS5AChKiJDyKRMlVQBqKymqpARH
	oHZf94AbNfMU85NigP/1L0Eh0FLUUHkD7AccySec/qBTplLDdeh8ufazeoxQgbgDLJiSb7SPZtV
	h9ri86dc18xOxspHfbfKdc2CC8jugNYcwQTkSvGQnUe42qjm4UbZMF5+RJ/Es8crf7c7Sis+7PU
	1g7xxM4pX/Q0BZ7n4LW0J4stoT82MbJw2aBigY8KY2OQWdY0B5mxqPdM9w2A3l6QLeTNjBXNNuu
	3T/mFbmmHS6D4TS9jVvdO4Xbm1NJ4VgC1LjpmRMhl51rQJgJeCUmH9guCzpB5+w0HznMbGE5C4T
	MpnuoB+DoEfv4Zf+zAo6V6C8WHzhlPT730q3x7uDph0DRg==
X-Received: by 2002:a05:6000:2887:b0:4b3:e5d7:215a with SMTP id ffacd0b85a97d-4b3e5d72317mr63392472f8f.24.1796206076867;
        Wed, 02 Dec 2026 02:07:56 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:55 -0800 (PST)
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
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v15 18/35] crypto: amlogic: g12: drop CRYPTO_ALG_ALLOCATES_MEMORY
Date: Wed,  2 Dec 2026 11:06:57 +0100
Message-ID: <20261202100714.115460-19-jnieto.alaber@gmail.com>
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

The driver queues requests to a crypto_engine kthread and does not
allocate memory per request, so CRYPTO_ALG_ALLOCATES_MEMORY is stale.

dm-crypt allocates its skcipher with a mask that excludes
implementations carrying CRYPTO_ALG_ALLOCATES_MEMORY, which prevented
the hardware cipher from being selected.  Dropping the flag lets
dm-crypt bind to the engine.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index 6070ee6b488e..72892fdcd55d 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -498,7 +498,7 @@ static struct meson_alg_template algs[] = {
 			.cra_priority = 400,
 			.cra_blocksize = AES_BLOCK_SIZE,
 			.cra_flags = CRYPTO_ALG_TYPE_SKCIPHER |
-				CRYPTO_ALG_ASYNC | CRYPTO_ALG_ALLOCATES_MEMORY |
+				CRYPTO_ALG_ASYNC |
 				CRYPTO_ALG_NEED_FALLBACK,
 			.cra_module = THIS_MODULE,
 			.cra_alignmask = 0xf,
@@ -526,7 +526,7 @@ static struct meson_alg_template algs[] = {
 			.cra_priority = 400,
 			.cra_blocksize = AES_BLOCK_SIZE,
 			.cra_flags = CRYPTO_ALG_TYPE_SKCIPHER |
-				CRYPTO_ALG_ASYNC | CRYPTO_ALG_ALLOCATES_MEMORY |
+				CRYPTO_ALG_ASYNC |
 				CRYPTO_ALG_NEED_FALLBACK,
 			.cra_module = THIS_MODULE,
 			.cra_alignmask = 0xf,
-- 
2.47.3

