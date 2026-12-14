Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262336;
	b=Ngs+sNmUIXTsxJGwJiD+naAUQEhb+8gd8tNZ2oI9Z5fzC4kfF+OzxlIx7Qchc2iGyHN8
	 /8l3pD2k/fH+V4iGVQlWHu11bsMIWYjFlrtQwatXUYbCMKp129S3Hkr2v1aGBEFoofxNv
	 XOzyC4GRaWW6GoCAbKVfCCqlVV2zD+AAxP/M0b06f1CmRbcxIa4/Pthlg4Sa+8hRX60U+
	 YsRAG3vUzD6xdhlFwLHLy0t7XM8e4Kw+be035WzdOj0C+ppFdaVhKpQzo5XsvH/QdVAZQ
	 wk3QQewx71sO51s4TNI9TJegdyxSiHkVVbY5/cYwaLfPo8/S2GiZEx1Ro8O7ZNgqcZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=soKKBGA5MFRglaRBhLwEcQtS4Zm75JxYe4GqU+EhvLs=;
	b=IAaIB3RKEkbLYeZ+JoCSy7L1m170ovNXpzCWXB6dDV0YjNk1Fg5Caa1MaatKRuyk6foj
	 faIFInlhilH/+B+61dkA8MP7eRt9baRiakGOza7WRBWkAdm3XcBskQRoHloJ7T5MoXtJP
	 PjpGAhrAoIlUr1NyTZ8SBf5UcnOS+mw0chxTL5GyWTXTd82SApMQ7cOrkRn/qK9SviRUz
	 Y+LumX2H+FX/JNWKLrlLaUPmKCrBzRd3xiXAKdR+JLMXPJldb+nmYeQMkT75a0888AbdN
	 yvuGxVVgy3bvWTVr07LNCtCuQvHPZ6Wj1T0NK7LCtalaNZe2rjZRWAqZKJd4KRvlpzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=NaBuRQ+6;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720EA606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:32:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 720EA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=NaBuRQ+6
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b503e2a87bso33499747b3.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:32:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797262335; x=1797867135; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=soKKBGA5MFRglaRBhLwEcQtS4Zm75JxYe4GqU+EhvLs=;
        b=NaBuRQ+66A0IkoCncXsUlA4OVG9m4A5O+CFfY3cBShRgXSWEIcIjN27lvQkYgH/8lO
         rLQX/W7vH0jwwVbl0VkslyIQF8/jn108Rvwjcz1vvaxVDJz6sYxnuVmq88Drgrs1+IGQ
         dpl0CuIeUG3gkxjoqcLFuHvnLOqys7Ia6OrP1l9qYOwdTArpVz7mzQqmeQHbKK9OU6Q6
         3Y2c1xlhUrN4ht+z+a1mJVVHU2WoJ5pq90DRmAoM/ieIpDT1vVEewSqycpqiyCfqB1IL
         r83weCQJU3oni8/h60I5sUZVi0BB5HDmUmnJHay/6uMCCSJVKZM8GMAAa4LMV3cI4nRH
         Mqqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262335; x=1797867135;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=soKKBGA5MFRglaRBhLwEcQtS4Zm75JxYe4GqU+EhvLs=;
        b=E2fasSzH7vTm7eEx4UZQZ77uAoooO5EnJaVPZPNbFMn7+8NcZMlTQp0AuwFXQMPXay
         O1/oxkLkx+ArG2pmtv38qChqDmnAGR2GnGCi/v2dY/K5V3pRX7WhkwAu9XLKd4+89xez
         WtNnMDGkN1y454Ps7ewCs7KL2/yM4//RJIhejYtAEy5AdB18MDDIuPD44kTY3RQMVEr+
         QHnmGkqpuyeWqGxPBlyy0F0v5psQhl0INfD+cqtwZv69GhJ3IUZaBnbSTw55NxuO9tSb
         PWRMeVVsFoWVaLDr+sV6Q9UcEEbX1RC5Fnfq8ll7X02JnKLpztJbLHFQcXzp2wPOL4wv
         FN7Q==
X-Gm-Message-State: AB4q+uHraHgL9TLdIPcF3DVQh3wmHd9CRph17qiPsH0amiy53F13f39s
	gd5mwCaH+0Hrw98AWnT/CNLiLPUZWzoldU1EQhvjcfXQhQlVzqDuUftHdgLHViDl4RN1/v4np7r
	9M2kCILUChQ==
X-Gm-Gg: AZFdTZdabER+K1CtR/l39EEKpK8OidHsth2QYH3Yq4gNG82GCVA4HRx97FWbACuFyOV
	BEMf5Al6iJmQUVLpEe26UCOhCxM/MPKI3eV7H2DrC6p1ohmRcURfGaysUxmCiAZo+ZmLFnllQXE
	FpiZEfXf9O66x/mPlEoOBT7xPjOmUYc4Ng9KVbV2187HYMYgvo3hXUWe0RQ2n+T4RwWh9jF/4Jk
	+Q0zztHRzavPq+5AE9yFirILlmA4bLJx7+CGPe8+H8jGzxfnKPfqLqFznw746XKcQ2/lzLhally
	oFb3TNeGUs0/DrI/UL6ffX9qtiYJJSpcoUVNyLwNaEBrqB0J6Ngq6YQkOKqESTfST0q76KnVEt7
	/X3JghfCIoHewZYqFgPlML7sVQPjIhsR75xOQAN3u0M7SPNdjwsIt2C4t0JFHGNVLuSRACvV4Hd
	yu3JAZePs1+T4IEK4VjdZJ21PB220hPMgGxqNi3I9aPbNOhvnL0lQiiX2Jb7+/2kpQ57R84Ahc6
	JuIJ8QP3gpvryEJY2Oy4YXXRQXJIBCh/UEyoTWqhL6f6bsmVuEkGXOD7d19wFr4xmWMbVqKBNhf
	E0JuP9QdozhB00YtEoifFsAva+gpoFby
X-Received: by 2002:a05:690c:e3c2:b0:8b4:cd96:e2e1 with SMTP id 00721157ae682-8b7724be622mr35224727b3.3.1797262335529;
        Mon, 14 Dec 2026 07:32:15 -0800 (PST)
Received: from [10.0.0.41] ([2001:1308:2636:dc00:b270:c094:9396:69b2])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b848b3dsm26515837b3.35.2026.12.14.07.32.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:32:15 -0800 (PST)
From: Daniel Drake <ddrake@baylibre.com>
Date: Mon, 14 Dec 2026 11:32:10 -0400
Subject: [PATCH v2 1/2] arm64: dts: amlogic: meson-sm1: Fix the NPU
 interrupt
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
Message-Id: <20261214-vim3l-npu-dts-v2-1-5d6f92845a08@baylibre.com>
References: <20261214-vim3l-npu-dts-v2-0-5d6f92845a08@baylibre.com>
In-Reply-To: <20261214-vim3l-npu-dts-v2-0-5d6f92845a08@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Daniel Drake <ddrake@baylibre.com>
X-Mailer: b4 0.14.3

On SM1 the NPU interrupt is SPI 186, as confirmed in the Khadas VIM3L
vendor device tree (mesonsm1.dtsi in khadas-vims-5.15.y).

Override the interrupts property accordingly. This fixes interrupts on
the SM1 NPU and allows NPU jobs to run to completion on Khadas VIM3L.

Fixes: 18b542e544d3 ("arm64: dts: Add DT node for the VIPNano-QI on the A311D")
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Daniel Drake <ddrake@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/meson-sm1.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-sm1.dtsi b/arch/arm64/boot/dts/amlogic/meson-sm1.dtsi
index 8f5b850b1774..dae336d5f820 100644
--- a/arch/arm64/boot/dts/amlogic/meson-sm1.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-sm1.dtsi
@@ -587,5 +587,6 @@ &usb {
 };
 
 &npu {
+	interrupts = <GIC_SPI 186 IRQ_TYPE_LEVEL_HIGH>;
 	power-domains = <&pwrc PWRC_SM1_NNA_ID>;
 };

-- 
2.56.1

