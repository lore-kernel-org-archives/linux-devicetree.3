Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206077;
	b=mM76OdtodZ48GzWm566Lpo6cBV0tPgqTtDSyysftzB6/8hSNi/xzOsjLjScuraqOYFAY
	 IXEVW0GE5uBRxWYnf9wqS4KO3WBS51SdeHv9oaLkiSWdUZZKoyfVuktOMEFYQGIPlVG8I
	 kpp/8dzGDrVVYHaEyb/VrnHhVianjfcR5Q2Rbu3lFD8c7lzYJGhvtLVD4wnvsIxFqn5sq
	 IHLjC5rUytsTOcrWAHF0J+SOxdBugnIunLPypH9+h6y/gqhglcQqy91Mc1NFQnDthH+f7
	 TwMxi22zJzABTc//tFvjaZSTR/E0bJI+ma890y++yMdd4DwJZ05rf2un5d9jwqbWJ6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GJfn2kqjMbSnbyHjizZbG6xy/5ffyF+/P5tuT1PxlIc=;
	b=lC6YrGEIO+rIJgVcjrM6I5gje5ezl8Z29gjyJNaWo0EoaavqrCXwjFZzHkK5kSMevqQv
	 titWwQvvSHLC6CbwsF35KHZGyTtmReOXCfFP4R/GPFYxXWEOq/RNv2I40lK+JdN7tBz/a
	 ibMRqz0PnSVCKgwGZCC6foVIC3bKfNWbeEMiBVJ/xB9KOe4TSqEDzItE6KmI8O3pU/ecY
	 NPlj4VlQGxNg53+G9qqquiKzD+suUuT9/1mcFOlKhIgWgyoXkv4jv9+bklo+Vmvn/pfGu
	 ufJVnuLfl9jVxC9gOTNPvLNe4pn9gocCpqDbG62LYIfMl1WAe9WfEqAeXvBcdgyQMfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aj6nMlcr;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B39AA60A5BCF
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B39AA60A5BCF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aj6nMlcr
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48dee593f18so12246402f8f.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206075; x=1796810875; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GJfn2kqjMbSnbyHjizZbG6xy/5ffyF+/P5tuT1PxlIc=;
        b=Aj6nMlcrIWqkjV7i3AfGVLmnu1JhlRvjgYCBYLsWWpH9BOz6+Z4WMkuo9J1FSpyXrL
         7MbGZazfu73/2WweKhmmIyewQQ7ZyqLOPuymAwMzI6Y4GCT2KGgSdmdzjYQxn8xGno0w
         /xi4c+cvnCvIgBkoFX0VYTdei/WfPg5l7xZ5uIMhc8P2Ld+tLSTGwNWD4FJCn+xvwl42
         kRvIEYLb4tqBcXZdldOo2ghPQBxUnUwzZSPHjRVHWdML0gTR8T05v+7L+KtX0NqZAR3a
         LgTnHf82AaoXAffr3caf2bG9kSsVp/GDtrOSYAlGQEnG9USeDbNuZ6Ad25MRAL9umcVF
         CTXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206075; x=1796810875;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GJfn2kqjMbSnbyHjizZbG6xy/5ffyF+/P5tuT1PxlIc=;
        b=HEPBqpVx1SEwanGoiSXQ8/BFWB/KZ5dRaW1c2amM+gRptqUs+y2SAsip9yGvldWtN5
         CCkldzVxDHxbMfg+2CF8PB4vOZDoI6DuEx/Vyqa2jHg/MtWZfyvzBUuvQMHrUk+BIIvW
         dW8bkHgqGLs3YEhEZrGiI21Gfn/uijKDixhs3qkspqDAzSZ9K0KADEUmPUGhNGdTQP/G
         vj/GRBkpEV8WBNdwhwD8azicuKpKGjGSpjrVWAisSQziEDDXk9DOAPWR8wJXTD+lluQM
         QFaoGgadkhRnqBvZBNZlMxgrkQXb4jeXox/WeaRStVglv5/VHashhJgL95kif517SOGW
         V5kw==
X-Forwarded-Encrypted: i=1; AL+hErEYK7ykwt3n7nns8vW1BYSYSpYi/jKVr7kifkDA8UN1/0Cgfvfwg2cHtEpDWJUL+y32Jy9JcBbkSTot@vger.kernel.org
X-Gm-Message-State: APuU4Z8ojyHbFthvoC1r5NStAQ9mMxVmqrHnDO3ILs/ci2JQE2zkWrI7
	z6N8WZRnci2E4gbsBOZR41HSSgJF9/ddBxlnerDbIBjKBO/gY11RnjuU
X-Gm-Gg: AZFdTZfYpAH5urlsrWxPs6w/pTKkB3ajAqHDKe7C1W4XwQs6Pb4gynAgQbR+Wk05mFL
	/9yRKGgCj2qcOGN8V/QzTNd1pslZnNcgIkdure33danP0JU9uayrgX3EJ6S+cMvG2lYhw8n7lCL
	2i1GwtWkbWoSOOok0kud/LMZVwEfFHJI/VN5/s2nzQsxV/DysN9e7AprjNgP+zoPwbK4CvgPl08
	0cjEjr04l55/1kKyTt8ws+p4wmkRA9Is8JylCDePqtJIkz88VyRfli/7XpfvQyRS9rKYsdLkxFU
	41+hmkLWGcGG9LtceCP3gGATma7idzq6B+TJN2qnj5LHUNGzDAliCYx4pINT3CqLsHBNy5eZq+f
	eqiDkFb+GqoLsVkvaEbM+uaIfeotFUTVoyY/utdQ2g80HT5uQ6y0bn21JqMMGeQfXOW88KxpyPS
	jY8gKe+zW+zXpU8xFwkT7hx9/mMacR5j56XDB1atPQxjE4QvGcBo1tGn/YXJ7L+F/Us+iCDR/mY
	yFw58ubPdd/pfzI+lPmgdHoIlOgIu0z20ebXHrqBbUWkYk/+NGsqknzSSmy2YE3U8FhnJOlR8Zd
	rZy3uJ2tR6o7X4NuI+LYGL4dB9bj5lkaor1B2B/Y8WGraQ==
X-Received: by 2002:a05:6000:45c7:b0:49d:7da6:7d4a with SMTP id ffacd0b85a97d-4abb3956500mr50381566f8f.34.1796206075036;
        Wed, 02 Dec 2026 02:07:55 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:53 -0800 (PST)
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
Subject: [PATCH v15 17/35] crypto: amlogic - Add support for A1-series
Date: Wed,  2 Dec 2026 11:06:56 +0100
Message-ID: <20261202100714.115460-18-jnieto.alaber@gmail.com>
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

This platform data also can be used for S4 as fallback.
Tested via tcrypt module and with custom tests.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 08d89db14788..3a6bac10bb04 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -298,6 +298,14 @@ static const struct meson_pdata meson_axg_pdata = {
 	.support_192bit_key = true,
 };
 
+static const struct meson_pdata meson_a1_pdata = {
+	.descs_reg = 0x0,
+	.status_reg = 0x8,
+	.setup_desc_cnt = 1,
+	.hasher_supported = true,
+	.support_192bit_key = false,
+};
+
 static const struct of_device_id meson_crypto_of_match_table[] = {
 	{
 		.compatible = "amlogic,gxl-crypto",
@@ -311,6 +319,14 @@ static const struct of_device_id meson_crypto_of_match_table[] = {
 		.compatible = "amlogic,axg-crypto",
 		.data = &meson_axg_pdata,
 	},
+	{
+		.compatible = "amlogic,a1-crypto",
+		.data = &meson_a1_pdata,
+	},
+	{
+		.compatible = "amlogic,s4-crypto",
+		.data = &meson_a1_pdata,
+	},
 	{},
 };
 MODULE_DEVICE_TABLE(of, meson_crypto_of_match_table);
-- 
2.47.3

