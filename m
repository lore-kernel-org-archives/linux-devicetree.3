Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206245;
	b=aq501KRGG3A7yh/E06W2+9D6XJTKftdgRSvMS8fXq0wAyayDLk+QbGzhORM80tWiTiHy
	 BVLo80zC4MlLu0GTBkYwrDq4TbYGE2WR4doITjY/YyrjDrgwLJnJJdxF1xKzMGyj0+0be
	 FByYPifY354c51GGbQTbJpyCfXuaK/6xNAEjYQIPoxznzOPoWU3gC0Q088IA8M49s9IU7
	 ncqWImyvXWJ+EQR+yZMSXuuVEu84IBO4ecpoDMdc972yohE+VlnxFmhxbG4qOeS0LVTMQ
	 SjcKhR8vrTF9oSVG5mzJUHU4vdaK7pT1uWbx6zpL6YewMHspTRI6lJYkDJFm4dWUXAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WetCINs9vQreDa0SPPdyDVDR5et5VeuCMNibCAFpLac=;
	b=Ir4tTSX5tte1Xx3ah3NGi+7SyLYGXRcVlANyuDyZKhsuGEp+VEMWgVfZLZs+h6vgwgXf
	 1ZtAPQR0WA9tFX1tdP7L8iQGG15t6PmtkayyHYJKEKmb9fS7ILgQXOIWx/eUqzzkAUGPF
	 RM/i88BkOymxKBFb1Dqr3IOCVbT7IQVPQTkuD9EPgTIHEOyRdKp0wFtKz6P8lzRMX09ve
	 Zxz5lBRpLNV191SdAqCjw30hAF5axPx7lkbsOV+dq/dg+Z1q9LuPGrBRhb1kiFaEtUt/W
	 ArddFV0oZOYWdx/qybj4HtOxl8B0T5GQAYBCOtcTRkCxZUxeksCBq/hl9XxDW+zWK6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tcZ+eYJg;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B58AE606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B58AE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tcZ+eYJg
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so18738735e9.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:10:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206243; x=1796811043; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WetCINs9vQreDa0SPPdyDVDR5et5VeuCMNibCAFpLac=;
        b=tcZ+eYJg8Jl103v0XUmkmnedP11vBNz8QyBtVQda5yz9SG+S5pP19Etrt4k2RXE9rP
         FxHg2Ttb/OsmT2kSf6J6mGcnmKdH4ZtZcVDrq3UkV32tVH6nALHWJD8JOOfDR7lKEZIg
         jrH9E5iF1VJD21jDuZBSO5lPUpFFaQ6HVsH4nKfzA2RlbADiWW2eoKeohr90Fki0NG8J
         rj+zrvhK7Xs/Vrdyjkp4MGmlKFRv5uXR7v+kER68lUwmiNPN6NWP2EItPzoGrFw4BGge
         mqPS1IOjeLJgT9kDzx1SsIVYP3a3vDNA8f6W4ubtLtlv52ioHmfFWht0tthNBCVPuDMn
         0C4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206243; x=1796811043;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WetCINs9vQreDa0SPPdyDVDR5et5VeuCMNibCAFpLac=;
        b=MOg1Ikjv6KQAicXOjP5nJjRXwMdQoTlNhhRIYEVM27/aioaVxcEJDcGIGQYSkJV7sN
         xUNZAHZWv3dnL5IFZvHxSS0awdv0u2eDLtPLmR1xfzVsaUBzGBXmvjIkLqkI/pzkWJSX
         7lejxjS6TmRn75g3E5MAjoeT8vmMKnZnir3ZGrWgl9tPKjKiDit6Jf0ULqk6iyGv0NVA
         f+0BIX5peAl8Xk+sctYiEJpDbrAAoYWbiGUzVhfl3LshIjgbSa+0eyoGyh4lYfSaFbFd
         iH4glCI5kOf6PCFeRl8/BbFvF/Sndmr1fI0L2IE0mPLZhEFyyM5dqzSI2LcXlha72iJh
         hQhQ==
X-Forwarded-Encrypted: i=1; AL+hErFlQfTCvQe8MLJ546lKt6SpU78VAFrVoSdhSt2LuV9td9LGWEJPzwVk2HMBgF3ntWCfj0Ul+0NE+C2e@vger.kernel.org
X-Gm-Message-State: APuU4Z8Bc49m7gkRRTT3k3AOW70YVnUm7Rgj45NFNa0PbIdXtGh7Zcz7
	JX6LFl+H2km/uQHtpOWSFcDRlfvlBNKD5cGjR1ULQ8SlOR7oJQu7Zgpf
X-Gm-Gg: AZFdTZeCVxYRqS2pycxy00yWflTGGTf+cLjAK1kVVVdJvOCJD4hZZbpn2A7QTigdzUx
	szXjHM72x2fKxI2oKwgA2vNrTE4EoPubzjbFnc9pBWwS31e7HZLEXmoErWcrnGfYUXADKO7E1Zt
	Y4uZ+ZOMULIatsMnf6NeEBs7FpHC2yKEN4cCQmTVpnc/PQOpdaSNxYGD0fW3PmDHgiPlnN+uqj8
	yS4FpNNtDIeeqKR/QAXH/f1Q26x7+uFRCg+akMkVDQZHIoCNYEqRrvhCyWFrrBWdCibRGsTE2tn
	xWckXz/V8fkn7ShDn4cIFd36VGfUHrpahuMw7t9VQloTvPPvwiFVAhB3hvcHuX356+JJOMRQSaE
	6BAxlQaC8zQ7abeYtXUzR96G6bvaRilXDNNrfX9sv22Xn19fB5hErAuhXqOAvIoT98Gz0KHXxbI
	4A5bHiz1HdcccZWfdOnQsoX+Q+OydHvta5Oa8f8J7HxLXDgzF306xFNOh/IMaNmGpxhOrCUJVjq
	PzqalhQm+P8ntqzgte0ffvARpGS5FCLS8BS3XWmpyfuCsj0p19Jp2PrfNl7LeDzNhsI0JmlJNUl
	xEQROB9yKZdHgk5yQqDA/IqTrhmPXSIE65ZGLkfxWlGFW6NXAtmFKXgBKklcGcU9ivY=
X-Received: by 2002:a05:600c:5303:b0:4ba:4928:8aec with SMTP id 5b1f17b1804b1-4bb88807d7cmr726701655e9.9.1796206243116;
        Wed, 02 Dec 2026 02:10:43 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:41 -0800 (PST)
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
	Alexey Romanov <romanov.alexey2000@gmail.com>
Subject: [PATCH v15 21/35] arm64: dts: amlogic: gxl: correct crypto node definition
Date: Wed,  2 Dec 2026 11:10:22 +0100
Message-ID: <20261202101036.116145-1-jnieto.alaber@gmail.com>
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

GXL and newer SoC's uses the DMA engine (not blkmv) for crypto HW.
Crypto HW doesn't actually use the blkmv clk. At RTL level, crypto
engine is hard weired to clk81 (CLKID_CLK81). And remove clock-names
field: according to the new dt-binding, it is no longer required.

Also, GXL crypto IP isn't to seconnd interrput line. So we must
remove it from dt-bindings.

Fixes: c4a0457eb858 ("ARM64: dts: amlogic: adds crypto hardware node")
Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 arch/arm64/boot/dts/amlogic/meson-gxl.dtsi | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
index f257fe3860f7..5d0bffda8f19 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
@@ -68,10 +68,8 @@ acodec: audio-controller@c8832000 {
 		crypto: crypto@c883e000 {
 			compatible = "amlogic,gxl-crypto";
 			reg = <0x0 0xc883e000 0x0 0x36>;
-			interrupts = <GIC_SPI 188 IRQ_TYPE_EDGE_RISING>,
-				     <GIC_SPI 189 IRQ_TYPE_EDGE_RISING>;
-			clocks = <&clkc CLKID_BLKMV>;
-			clock-names = "blkmv";
+			interrupts = <GIC_SPI 188 IRQ_TYPE_EDGE_RISING>;
+			clocks = <&clkc CLKID_CLK81>;
 			status = "okay";
 		};
 	};
-- 
2.47.3

