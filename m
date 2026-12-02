Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206075;
	b=3/JPvPTS7Fhsi+LoUqJx8nq9Gl12GYf2+qJp2aWAOAhGf+ZGrKXfs1MYuN4/BFpTRlt3
	 kv7QPWqAL5lkgbQTItWIHwjfIkyj+CnsNHyVpN/tfgNqInAlmIsakrepyNP/8uW/kLwo/
	 h/7g4zAHPU7jSBITcVPk7Fhu9IwFlLVEeosfSfHE3V2xGoEs0swWnchm4LO9245s9LYrv
	 SOrVLLUgp+uG+ZKfuiKkHyGEoVCdE+RhIaOFiwQbp0XOr/GoXaebwD4rJmLUXFJxExi6f
	 0y8lDey837beVIhJXwWzjDiY1px1oRPVsgunUYMZZGXKzKmFQOxJRq3lvyzggwF4AFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=stnQY5+oTTQf5/BI8TZe3V0BquXUHHmSwEugrMYRy80=;
	b=rAnBQfxO9yrk9Y9t8rouCpZ5vmPCi06Co9Dbp3ZeOTxsilqVasnP6d3HfItS1q/0YG7R
	 fYwiDww8znvkPlU1rvdHf2hy+h2ei7wbdxHKoh+4szRzYfBsdqKwwIWNw4TPpGVBz/rfH
	 2h2FHmzWj4P+12z0UOmL6WpidDtPsmEzUm+WLJHDERnuxNZ+ycarnLttHcHNPuO80mzdF
	 kpPXnNdfxXEiiCpOSV5l9FjBhTE88S79ThD2DYdHti86I+Cb0JGDfVID3TaeCfMiO/KE3
	 dXEapA+Bv3E9kl6ZxMcG+7eD0+6F1gdf1DkEHqkqJRIwzS43iJqbsdhHNW4YfDXa9Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b4s2ntyU;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7CDF60A2615
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7CDF60A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b4s2ntyU
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a32576da88so7431497f8f.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206073; x=1796810873; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=stnQY5+oTTQf5/BI8TZe3V0BquXUHHmSwEugrMYRy80=;
        b=b4s2ntyUATUbXQ7X0GT+LrvosemCJJJkDtOXLHho+WrfqJLCbn7e+TAobmoSoC1fvC
         4ZWRhnJaib9V2v+eX+eNWKmjYvBQ3rcIPY//bHOtQKM1pr+7Yd4ksOxjJka9NwWuMonc
         8oM/hD1jNUuQ0KzeqZnOANvL93ga/70fDMfyNMwrEkKA+4PZzhqblFHN4BsoyMwRYPct
         /Bx/ZB6WCUwpWVb/3Kp8qB0+cMmfacFDHfWrx8u+xC0/AhzNyg3Jn9lHsHqWpMBPY606
         hu9+braBp2kcjD/wVkCx8DyKr6aY/p0bMe5ZINVCyp0Oxbpe1HXEvLruLugV2xE3TfPQ
         ITxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206073; x=1796810873;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=stnQY5+oTTQf5/BI8TZe3V0BquXUHHmSwEugrMYRy80=;
        b=zJtsBv9LVNxyxw4y2+RKAD8MNdzdSXBMjZwdt3m3KW0uwrlVMB9ou16MTSOx9uLxu2
         Z929eMzL9kkKRVsBDj4q4uLuijbu+llkDXgZQNHk9W79bnbgW6wz3mYyUJbv9AqW6aQl
         drP4TtjB2coil82cbFhggTwv+yQkYSVD/zW8is+iMxgWsFwKGFgIKLz94h9LNxy7A+Xo
         XYxySI1icvYGm+8ZWy81xzkjzo4OtRT/E9uryo5xq3DzbDfipAQyljAWkzYQB+duo6OL
         XnNzEaZZogcSZI3wjRMfyGQY08RSJotSGlqb5xx/gDW4PY0gOMonSu7U280V20Tk+G/6
         Q3mQ==
X-Forwarded-Encrypted: i=1; AL+hErGDqX/wbngX/ngOLaywN+eWtYMpqcKEKAhsXyIFo/PfZjVmiimvwOnW1h5L0P5iQKThY0Jq5/nAJl2Z@vger.kernel.org
X-Gm-Message-State: APuU4Z80xi8klZ2HnrMyGqhQAzNDVKhhJgADyghhqxuZZCd/lBKdu09S
	DQQfta6EuBrHLxohMIYLfj7vQxJrYsmZBpXIO3G/lPwrTUECGkXyYf12
X-Gm-Gg: AZFdTZd7893u/Bmhn+Xz3IUEkIt+cLGGJLC7smLg2DjXSNOLDNrYgvQqvx7nFX9dzLT
	qYrhe8hQI1xfovx8Zt8MZ6jnTnhSOCUCtMvMFgcGuiYwB6F9a8mwi4lkU/i2zW+0nHMrVo/lTOl
	hit7vIV9ogkYJivl7MzJ+n3lkJ5Z6qoJ9ONQeEwk8YHO+wSxdcQIiPr3pxApC1IB7T38SwRo+s5
	/n7UFoaQoZwFW0RWLI5BqnbGU9wJhw06W/Bw6WrOEatWFkb+/VflWIUAyiXd64RezcZ+u9y3m3e
	OpEqI/Mhb23leeGdS9EkxyO1wgKUWCIalvAViCqYtihPx1r1O/WBQNgGa/6ELAAmCA9d/nW7mXN
	GxNXsDPJW1jXJZTppD1to9JammJdwJ/oQ7HHipM7PN8FK0Ea3zUmqkPfrYyjqpnnFLKQlYJ3GGM
	4x8SVk6Il88Hb9i79OMfF8mO1/15MzKhX4DDZh7WpWihvkNlQMVsk80nYJueQUBqvMvGQwLvjuf
	/IASlvi6rETRpfXGWTGgapCtBBz9VPfMEmucULlUV/R/LXZe+fuwh7RrNN63+5rJb6YdTo1nWUz
	DMaWxKcp9x5Lo3s1lDhSx+Yq721HbP3wxaaNpwcqFwg8tQ==
X-Received: by 2002:a05:6000:2383:b0:4a8:8004:5261 with SMTP id ffacd0b85a97d-4abb6d04250mr90832306f8f.44.1796206073197;
        Wed, 02 Dec 2026 02:07:53 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:52 -0800 (PST)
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
Subject: [PATCH v15 16/35] crypto: amlogic - Add support for AXG-series
Date: Wed,  2 Dec 2026 11:06:55 +0100
Message-ID: <20261202100714.115460-17-jnieto.alaber@gmail.com>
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
index 0fb0da20e06b..08d89db14788 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -290,6 +290,14 @@ static const struct meson_pdata meson_g12a_pdata = {
 	.support_192bit_key = false,
 };
 
+static const struct meson_pdata meson_axg_pdata = {
+	.descs_reg = 0x0,
+	.status_reg = 0x8,
+	.setup_desc_cnt = 3,
+	.hasher_supported = true,
+	.support_192bit_key = true,
+};
+
 static const struct of_device_id meson_crypto_of_match_table[] = {
 	{
 		.compatible = "amlogic,gxl-crypto",
@@ -299,6 +307,10 @@ static const struct of_device_id meson_crypto_of_match_table[] = {
 		.compatible = "amlogic,g12a-crypto",
 		.data = &meson_g12a_pdata,
 	},
+	{
+		.compatible = "amlogic,axg-crypto",
+		.data = &meson_axg_pdata,
+	},
 	{},
 };
 MODULE_DEVICE_TABLE(of, meson_crypto_of_match_table);
-- 
2.47.3

