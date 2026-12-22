Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959117;
	b=qYVyjly84OtfhKIHOm+xL2Z5wF8+gVtcVmGCunJWo6Wm9CRwQIT9l0mBzuk52DzYkP/v
	 nRZfqZOzfUsEzVCsUmkMbnAdgBVKIBIlOL5kLkaC6iBznnVxkcDB+QGlIPqQbb91jj2L2
	 teyrftdexlRP3oQMSlqPgPgCUfybh2f9aKlVbS9Buy+wUyis5C22oN8Pa41FD1xuGZ0Oa
	 FthkPQh55TblhTbHuG1qBIrAvkCq/ENjWwShHAp7zX40SGA8gpaHATB1a2cWdeJjtZxDC
	 kp5U02lzKGsl2Fs5YYQlwDjEE/OgI7/PkPhqJsJ2Jr6lTdJqccuwvCLnIkkDyX5tI1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=dlZ/bpHdrYKl2Us8AO2uHlgO65uxRpUm+J4H6wFBykM=;
	b=GAzsBr9wWXujxpTNNzbXP4vtuC/yo4Hc0IrOSUu0xmtQ7oOBrTTrtSbOk8Tg17bgfIq7
	 eE8ZCPlL5OIYunCHzG6ENIa4RaD0XMFbT5/dxTa4Fr0l5goDZa/B+C+Q3uMF0sebSvEuj
	 gfeWx+Ye0W+/wACbRtsfuFV3L/N1oIP3+25eIzg0DoB9obPV5oiwGyhq49ylM2CJUvhLO
	 Jk1IGrv6wpPGupCNwbjEAL7wePU2zNYXV714nDSjE+bpcEGvXDX5MUUyD9Pi37nImi9JP
	 XoiUCI1+S/C+/dp9EhGLiVrNKVUZBarSEBDI0E/wy+xTsl8cfyu6fNNMPusPrxgVeqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=OUrT30Qf;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7726606A336
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 17:05:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7726606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=OUrT30Qf
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so9541975e9.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 09:05:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797959115; x=1798563915; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dlZ/bpHdrYKl2Us8AO2uHlgO65uxRpUm+J4H6wFBykM=;
        b=OUrT30QfN7GaDA/YB0kXc2WMBX4v4S+CJzLanGILccdU6WxZzcBulHhhIFvP4PiwdM
         JzpxDJgGSzbt/5mR/bomSsTBIaMICrfg2NdhLEQ1PlBQXysKm6lJKThK31DphSExx67c
         RrjkWrG7kM2/ckzVSCbF/QzNSk3zQ+B/g2y/oomcPgq3EjQt6JAwWnh08vyBHz8AKtUd
         sJ36X8zpUHzPyYwqpe5X6j5x0lwaf4reQn3qPVEGtXOQDrVgO6FFyi4Xaj0xZCpVuatA
         wsSHCfBjieZEu2N0K2LrRIa3O3y3IizjDruGYxzyhT8mU9/hcW5m/xchxMQCkogaEPN0
         AJ3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797959115; x=1798563915;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dlZ/bpHdrYKl2Us8AO2uHlgO65uxRpUm+J4H6wFBykM=;
        b=PiNEB9vA6S9gkYCsHeTj/nLpJ1eQcIFe6LVPAb/GLCml3PgS/S2XD1slrofgm4nxqu
         9dvaO3yHp4sseKtLz8UZ+6HPBWzrNEz0ojnR43pRSq59lwSPzo7vl6rWQofAtfK8c7aS
         caSu8RGEp0kpjl4Bb3pY65qofYj/cuhlFlVraoNFYZFVJXusXi9P8Tl6tXl4fp6W23fJ
         EsXQdY7Oy5uiVD0NbT33CsMpKVctenNyzsC7TSLnmBSvowR8RlMX+XxEvWzWUBD/5DTK
         q3vPOxtn3daI9ecrA3xbnCeeT2Y2NqfqeMMLPtVkijJhBFDq95qXdOGew8kAiVbU/KS5
         4R5Q==
X-Forwarded-Encrypted: i=1; AL+hErFtyoBGyPi6h3tPTg/k3LyaO/7BOKm4SYoq2VTF00nq4PwccTYeo9SqRAKuKtDzWHcwQYJjDiCYapqH@vger.kernel.org
X-Gm-Message-State: AB4q+uGRpPaLHwwvynk7w1mEWzBPj1jeqF2tCMnew836KGwijihe30DV
	8PJAFTNieHfe8FlqR3zAv8YGa+kFx90Tbe0o+9UZjIbf9B28utSsy4BUKqgrYm+YXTM=
X-Gm-Gg: AZFdTZe8dQDxT9iEot3huK/d6viq6ZmozhOf2pZlCgpYwNLBLBql0YKrj7zk7UF3G36
	2ACWSCZg8JiE8Xhbz6Ktg+yUS5dmwF2XkPzTv2sTbgwYURehT7OH3pkRdBmuN+Trfqh/3S6ht9O
	WFS9o5WqRg8jTOmpFJQbiEHLYrUwhtJXhXRNDDmOChhuEymUAkJ5M1sZDhCdeOlx1G8qV3iXPjm
	I8shDtHHYrA4VXImbpKGXBond1f1xK3fjQYfsBCHXti/QeejtmwUqm8IDmLZ+A7QaVH7cfKHc/P
	7vLVxm22JskHasKHLOPZMrtWj9chtS8DJ3ar7vcDW4mIzSnc554inRUx8E/pouDfrvrQLEwIaQX
	tzMAe87PE0Kx6xSrnpTrlLluKFGsJjyjLI3WO8xdaM/Q8tq9SiUfM/D0WWSngfDLHTHH7hyxTc2
	acBrDFuchlTxMNwedMEgi+BFVAKdlbQrne0e0Xo9tmiVNdVYC08Jq0X80n1PPpaaQhE+XgLuj/1
	aYK4+967GB7AKzS5OLRL82EG9N8S9AM8NMKq5R5n+C1mL4xywnNNVS9ZlKqy3JsvDOMBfKfLEqh
	75pLCuFiZQwXeZ0U0Lhf3lrx2YY7NOd5gBXFR/sxtkaDG7c=
X-Received: by 2002:a05:600c:8715:b0:4bd:84ee:f6c7 with SMTP id 5b1f17b1804b1-4bdcf8be67fmr49938155e9.29.1797959115083;
        Tue, 22 Dec 2026 09:05:15 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm21368686f8f.19.2026.12.22.09.05.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:05:14 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Tue, 22 Dec 2026 18:05:05 +0100
Subject: [PATCH v2 2/2] ASoC: meson: audin: extend regmap range to 1KB
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-audin-increase-reg-range-v2-2-b2a3fafd59ba@baylibre.com>
References: <20261222-audin-increase-reg-range-v2-0-b2a3fafd59ba@baylibre.com>
In-Reply-To: <20261222-audin-increase-reg-range-v2-0-b2a3fafd59ba@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Valerio Setti <vsetti@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=916; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=WIZu01LMqKvtqbzvEjmOkiZVj8J4zvJWQfD3OQIoYhI=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlaa0/8lmSQyrSZfmiCz8GaI9FHMi94bmeq+nU8ftKxh
 ba2143SO0pZGMS4GGTFFFlYpt/7XVCq9tA44WQBzBxWJpAhDFycAjCRVmlGhk3WlvfiNawF7/68
 vDk2wN+KvezgLf40hgWxZ0MWTL90eCnDf9f0prWlhdmfb5/QzXly9pCLk3ByWc3F6nrTBcnqoVV
 rGAE=
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100

Following an offline discussion with Amlogic engineers, it turned out that
AUDIN actually takes the full 1KB range. Extend 'max_register' to match
the full block.

Fixes: c8874647313b ("ASoC: meson: add AUDIN driver")
Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
 sound/soc/meson/audin.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/meson/audin.c b/sound/soc/meson/audin.c
index 808e7d4fd31a..88532dccd976 100644
--- a/sound/soc/meson/audin.c
+++ b/sound/soc/meson/audin.c
@@ -120,7 +120,7 @@ static const struct regmap_config audin_regmap_cfg = {
 	.reg_bits	= 32,
 	.val_bits	= 32,
 	.reg_stride	= 4,
-	.max_register	= 0x148,
+	.max_register	= 0x3fc,
 };
 
 static int audin_probe(struct platform_device *pdev)

-- 
2.47.3

