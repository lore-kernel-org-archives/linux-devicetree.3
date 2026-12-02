Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206259;
	b=ZsNfUWf2oKNVMLGVoYGzRxhJMMHKQzb4DEfWgCNO63SQl4AXGwTzXo0F2GrqjQs2D8c4
	 ncyyc85O+d1pHb6YGdE5ZKkq315o6Zupo5rpPO9zdWwCGoHqhX65E7nlT13TBUgCBB2JA
	 tuTwGGelpr3wtQHGJ3mQFusRX/N6Nbif0vkA2Mp6C1qX5qEjo5jS8PR3Yq41FvxZ87GqK
	 qQ3LOVbBKw+bTzH3+iqAOR5zzvsgfQ7/4k+4HyA+7LeD+v94DOAYtKB6vrmvnXR9Yqrdp
	 41MyZdVGE1LebPvnDogJm4jhiwc5EvKYTjT5/3eE/2mLYQwQRQJJg144771o2FtlZEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XZeii/VW214rh0vsKwtrU2Ok4yszGoZRil5bEJfNkjY=;
	b=D5KO7qtO1AHp9jdscj3uhFc5IB32Os//CKAhE2Quna8ok3RjbQxydvfXxtNk7B26i3M6
	 vZ0tGtiMwuXcPU8FNuMN9bP8uS/t3We5amWVFG9thVNel5epNX5zWUt3J7YoJUIBqjlg6
	 h2aIVdPBgp0yOMWjC8aK/bnQpFEd6bXZSuAV9D/5nH6USKe51IlyGzopoiSqtm1AeUB2R
	 1LCpC5x2ybdcqs9mmSGIFbGQB7FdCJnzAa9bRdr/BA/ikHD/lm8NnHqVNaR+zjU6QPBhr
	 VdGIpghxi2/qwQU7sPe4NX7+ZXENj6vZuG+DVP0bZYbcMJ2Q2UPclfEEUZl7JKSTFWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EfbG/G5s";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E8460A2609
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:10:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0E8460A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EfbG/G5s
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so77734615e9.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:10:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206257; x=1796811057; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XZeii/VW214rh0vsKwtrU2Ok4yszGoZRil5bEJfNkjY=;
        b=EfbG/G5smTCmK0rLQxAzLRk3Ynb+Ue4vaD1AEtHN7fubgZreyJWw57Je7rY/bRtS0y
         50VfqTJRumoiIEmj6rtr4gh5yk9MGfxy7fZ0tmv+IlO8mQ75Bw8cAv55VI0nDooCfOO8
         /zGc5BLhid7C2E+L9iGbXi/WMfCsxXnJCmG5yoWRhfv9kFhco8J/0GQi2IzYT5/ZlF5J
         rR5TCu7v3dnx/I5Zs5l+r30z3uyZVo6CfIQEXLem9RETNjdodZEqVbRPhFkDUV6i7Q5c
         3zp5KmbvHDCanK+nMRV8GnWQBFw7DNCYdztN7jjzL3m2NsIm+mUOA0tr9BehqjKK7uUS
         TLOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206257; x=1796811057;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XZeii/VW214rh0vsKwtrU2Ok4yszGoZRil5bEJfNkjY=;
        b=JZk7Sb9cyPE5BUJnd1q+KsW0EGS+0rEbOKHFTftZ/vln3G/j4WMqqaHR65pMvKxG2/
         QAd0gEDMsAa5fd/DemxcYHgFuzxpydpczYrnOu+KReBZyeBde2ZV0hrRe6ap2WUSHiVA
         NyH/xfHFhMkEXdeGz83s7kk28/QlbDm4QciecDYuXUNhTXLRBKH0sqpoVwOD1BO/WaVx
         yh8L2H4EN+F3LImcVJMEVoRKrPy2VvhCDg2uoyB+XbdDvNcZ6hex8GK6yk1wGCGzWXxA
         pYWr0tjTXq1cQsHfDj04RRRRn+jetQiLieTRMkF7RiYseA1NBITZkk4OdEclaQGa+kTX
         nt/Q==
X-Forwarded-Encrypted: i=1; AL+hErGX5b0E74fD46CRFesBMez6qDoNgXM1FaKC+u72rcWwsM/Q/yMxyZEXHDpoR8mbCaTskte2d5dmGuyw@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZPwuvbqg1yVB7oivAmQHpJ8Ma60Ijbi6DlPw+UWfrdfwXAEgc
	DObdWDPaFfqRjO+3ZRthGv96JxojOCEsrycIR4pG6yT0eJumZai6FqPh
X-Gm-Gg: AZFdTZf0vJsvUyDZ8j8SxlCoMWh4MX7rHjgfyyq6dc3kWzmx/KS/tEPYbnNuGCUTJet
	mBG92vscfuv/AogHUpZfRIbL2wWbnKGjetmHJDXQg0j+BQZIp+aprEmJ8p/xdGINEXWCK5o3AzE
	E4utBVXbln7ymP1aTS7++jouidO8BykCUIgaeQz2x6pUg21a6taoUAAe4Y1auYB2jV+4cj4a/H2
	Z1KBlbzgHaSsYWewr+jnPkI//oj9d6pR1Mi81JsYHCZATvHyV3J5tShUvQ+EPLu8W3YwyYJO36n
	E/n9bKHVY6bHi6C8jJplLPlqArp8OSXFl0m2qBTYf+1Zp+MTDJZAG2RMIDBqWlX//+yfHyJPm8g
	pfc4WASBy93SZQPvfc7OK4eZh6pvUwf6vRF2kglPur5s+Yb7uPOsDvJ0ECdhG+K4Sv7jrq/VkUZ
	v5DVSA5sF94HmrWViD22WaVNWpu8ATHtR2c2RS1e5VQ8r4WRrp99efOpN54d8DySZO5cywjkgCQ
	j/BB0VoCI2dYCGVmM2ahDga2QyTy1oqaXj5uDRBOD58K5wPLD0KRvoIs4dtGdYPy3YvZDMqAiII
	0J7n6EzI9Jluuf+gCwM3Wiq2HrZSuKuWEK4lDDqhDvKQDA==
X-Received: by 2002:a05:600c:e553:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bb94573c9amr560453265e9.2.1796206257201;
        Wed, 02 Dec 2026 02:10:57 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:55 -0800 (PST)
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
Subject: [PATCH v15 28/35] crypto: amlogic: drop redundant A1 platform data
Date: Wed,  2 Dec 2026 11:10:29 +0100
Message-ID: <20261202101036.116145-8-jnieto.alaber@gmail.com>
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

meson_a1_pdata is identical to meson_g12a_pdata; drop the duplicate and
reuse
meson_g12a_pdata for the A1 and S4 match entries.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index c11d7d8250ea..d11319425d5f 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -305,14 +305,6 @@ static const struct meson_pdata meson_axg_pdata = {
 	.support_192bit_key = true,
 };
 
-static const struct meson_pdata meson_a1_pdata = {
-	.descs_reg = 0x0,
-	.status_reg = 0x8,
-	.setup_desc_cnt = 1,
-	.hasher_supported = true,
-	.support_192bit_key = false,
-};
-
 static const struct of_device_id meson_crypto_of_match_table[] = {
 	{
 		.compatible = "amlogic,gxl-crypto",
@@ -328,11 +320,11 @@ static const struct of_device_id meson_crypto_of_match_table[] = {
 	},
 	{
 		.compatible = "amlogic,a1-crypto",
-		.data = &meson_a1_pdata,
+		.data = &meson_g12a_pdata,
 	},
 	{
 		.compatible = "amlogic,s4-crypto",
-		.data = &meson_a1_pdata,
+		.data = &meson_g12a_pdata,
 	},
 	{},
 };
-- 
2.47.3

