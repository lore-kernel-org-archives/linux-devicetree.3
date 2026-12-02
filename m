Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206074;
	b=2MmGGVzJMvmKLv02oHq23AGG56QhhIvjl5N0OUs2ttV2K9Vg83xDH9/S2/beFlQDQXJn
	 qG9gcXrYzl9AkrHsCRebCeUgc4vYHpYw1GdV1wtuQbjDt4vHD7tlb24FV4xnLC3Iy19kR
	 ykm130Fjxddmud1kzDsLyZ3DRFNRO359wbQa9bu+VtB2AYSDCNsDYGvcoZQYXrI4KxEAa
	 YTrQswcQeShUxiT3k29y8stgt+w42rjKTx9bEUKubGZgzKADxkZ92lK36ZuBxozUqPMQK
	 uwKa6XAZw9QG4obLaNWZ4fNcb6oeq20cXhLTHCyuwntBiFQnuPNhLX9C6WfsC+gx7pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gx6IAGUhIBTgYnVBk5xC30b8qvjEY8GpKnypWNAZ4L4=;
	b=FL+JCaJow4BN2DQDE1nrggH1y+sdd1Y4T3sA7jSLXOTWbNuSlJqQOIFMTplh9z0XpaJW
	 AJj8lOAzQyzFr6PVU49mly22bNqab0HrzzzAy8gYf/T1n0917zMbGzGYGJV4O9s2FLXrG
	 Op1b2PcVYwzPhB2mRbIS9bkA0IuESRcTVkF/bLaSNzaHzUrqmWvBJhQw3tJJ1naYWFMX5
	 3nC0usA1fCci9VAqs6TYwKR+SHHMds8AZqAauu35tHNkJwGz9JIq5615jO52tEqf8jZ76
	 iiqImmsTdCZJxKYQvT3fUzRBZWM/6j9tZj8a7YLVUYk3y0hfv5U59sNfjVT/4m6n/gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="h+m/q6w/";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9614B606A69B
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9614B606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+m/q6w/
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so9031503f8f.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206072; x=1796810872; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gx6IAGUhIBTgYnVBk5xC30b8qvjEY8GpKnypWNAZ4L4=;
        b=h+m/q6w/ssAD65pAgZnesQEgh4OSUWTlZQk8Q9GNFrkf1EWTcwThUtnTW4P8MS6wOj
         Q8MKPH7bs7dpED05FfB6A168Tmafn/D8+ygPq7sVJ58NryJhqI/wogLV1S6baR3dBL+n
         3hG+1hNwLQnBDI0n5ypua6Q+A9idw2DiJfGRoxnVbtUpDqFyWrdG6lQsfPY6AK2fpp8W
         T365fNRPXZZtmQ37Yt06URAGZVOnJS+H4WJFy02/+ltRMSL3fTrRNl0anmeZtdYOtzS5
         HI3B1/A9zGPDSkuhDpimmBOq/DQIeOrB+SJ5KCKrXfk5Ebe0wyn2gg+ubSemq10PuHOG
         AoGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206072; x=1796810872;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gx6IAGUhIBTgYnVBk5xC30b8qvjEY8GpKnypWNAZ4L4=;
        b=iAlcn6kTdyaPiOS39nldupXp3q93DGWvGxxtA9qj2gvgVeE0TMhe4D3Zz0p7WRyprE
         7t21LtoL8wzhOtm2lOaH7vh07H/0upHEyWOLyMI4SLaRRyjavjdJufgkkUc92W/gNgP8
         pgXWDXQ8T0wVtpStYYowY3oH+J90s/qrqFiPTts4zyvIj4WAneGyn1OlBAF3mP1JXj64
         6JcD33AZsm36ESItUyO3WYQ60fktESqFqWBBVszuaDv8X3cN06rNx9CottojWCG5kji7
         IEsYdG/njMxQ3oavutoG8P3gqXOH/OhGhFj5mk+4IkHrHrS1OaCqFXb1XZ4UcgM+L1V4
         6U0Q==
X-Forwarded-Encrypted: i=1; AL+hErFyG6w1QyNBCxpzc9rqjaZ25We1x33n0qXN0IVVqbXe4tJ+kJbVLW7dFGzCxdfe/Z83S1kCPsuEB/Sv@vger.kernel.org
X-Gm-Message-State: APuU4Z+B90CVLYW4ce91NVXgseVeXFzsT90/fTfaSZcU0g92Hmpy6qiw
	YmZVHhNdHWNhXGdsKwSL6z1V3p8ZIPGDnnp6NZKnRYMkCnc5vpynDiCd
X-Gm-Gg: AZFdTZe/OVcYD7HgyaFPzT1YXgmbq+BEHtKKZrmZliaDAT97pMyro3DgbujMKh8qOBC
	Kv9toTkhSoFwSiy/OyS0+hlS3Ektbmz1d1StBPkSjvZF/xtNm58f6KscrTAYj9FmSoiRsDEX3GB
	eCk0Szm2i8RwZDlmwqdvZ3NwgLER95WzlKR5bp9ZlKk4NhAF9geqQxpOA+ccZJ5l2HCLtdNKua0
	FNyO6GSeJlzUhWgHb/Lh8vottbmJPi2MbS+RcdqPCcO6UXPA3TYtglF4VCqAMShgPWTP2IbPNH3
	VexHfRuLB0uXa+Z6+eEzYccrEkkD1WhlpYlQJIl1dhmR9rwoOimVoUYcjJz/kBM1Vd7DbY6EokA
	jTQkbxFKPe65Oictv8Kk9HVEO/WCz1KpYt6OjjSm+X4qqRh9JsPDFx5lNcpIffPH5QgTxkd6prh
	dTMrdC1kpzhYNgonXL/ge1e/Y7qP9uvv+8BDiL2aR1M+ohl8jOlGh+YBac6ediq6liWYFQhsU5F
	rMJyLNwIJCozgmCF1Ov52ZGlfl7oEFtaVpkqckmSy/hT/7Ku1SEkV+loFNIzxRf/nkWvg2Gxpwn
	EngkfoS+KvS/PJsLyChbNKW5WBaAXrRFIak5P/7InCvcAA==
X-Received: by 2002:a05:6000:470c:b0:4a7:557:fc0 with SMTP id ffacd0b85a97d-4abb225fb4bmr75333173f8f.32.1796206071949;
        Wed, 02 Dec 2026 02:07:51 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:50 -0800 (PST)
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
Subject: [PATCH v15 15/35] crypto: amlogic - Add support for G12-series
Date: Wed,  2 Dec 2026 11:06:54 +0100
Message-ID: <20261202100714.115460-16-jnieto.alaber@gmail.com>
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

Tested via tcrypt module and with custom tests.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index f530e238812e..0fb0da20e06b 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -282,11 +282,23 @@ static const struct meson_pdata meson_gxl_pdata = {
 	.support_192bit_key = true,
 };
 
+static const struct meson_pdata meson_g12a_pdata = {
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
 		.data = &meson_gxl_pdata,
 	},
+	{
+		.compatible = "amlogic,g12a-crypto",
+		.data = &meson_g12a_pdata,
+	},
 	{},
 };
 MODULE_DEVICE_TABLE(of, meson_crypto_of_match_table);
-- 
2.47.3

