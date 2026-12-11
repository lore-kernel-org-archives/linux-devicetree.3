Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001973;
	b=Xyi3lat+x7qYAE+DJsrNnmt8l0RPlEeRvogvN/gWuQynqGWiYyRHEAESAzsmtoNrcI4x
	 td37wJuROGXBswF1+2SEvXJ5eCxUO5nHeQNnWffSPLsL1vn/7dLTNkt07LGOVlGmtMS+7
	 TWGNWJ7gfiupY6wnse0kTFL494a0PPYeGwJP149NaVTO8dzd2T8wsQj+vns8unI5HsADm
	 K1+Sau4ijC0ogjIfneVCthFvjxyQ205XdHQKv7J2rEByUG/W0JRcOgpm9rcfo+ZxF90kg
	 noOpeJB9h/eJxaunWqYKbc6egU0NsvEMukiSQ9JvD3A9h0hxQiL3nqKoIwF+X9YwOmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DOoA1laA3VUT/r1a/H7v4lAfpWhhBY3ApyG+RELDgkc=;
	b=GcIg2SxAqLKKBQEr7tKqYIFG5ecZqbcgta9rGl3lq+kOSBNLzQ3bZSsymLD3exMK/Mr9
	 7pDnsJxzUg4zsQ9xx9Mqw2kV0/X+HeZx3wmd6izFv7As1puGi77FB1C6Vs3kgCPSXu43l
	 Cu8m06fbHVaky4bxaIiuK1t1tdZ5jojUHnLiPnhXake5R4uqYUhx4KJb4UHfsFgFyGrIQ
	 eKyfa1B3NYVKNmfnwJ8QFLXNp3sf7DSAzPUj5EJlXFf67UR7Xi/qU5FMmjnbZojvMnqRl
	 6YoDJbjDiINNijT6nA9LwzSq4b5GDIu+u28V5eKhX14Ig964a2YtBVWik7xFCdZc7mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bs2p6HoI;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88EE4606A331
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88EE4606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bs2p6HoI
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so563230f8f.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 07:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797001972; x=1797606772; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DOoA1laA3VUT/r1a/H7v4lAfpWhhBY3ApyG+RELDgkc=;
        b=bs2p6HoIWPDTPsficb3auqJehN9TdSDzbv/i9TKykmnaCdNJtomlwWji11kXOMHU/M
         o1+/xJGAWAC11dQT1LkAJpnSE23BLKnkQr6q44VSKbjpJh7i9qgmNx5MXuEFmgWSI4CV
         6ESTqxNErvQkmWEd4azPJHF0pztCNnJ+yPgpTRkmviF9SvIBLVlA9t+H4lzY9exIgbI8
         +TCLrKidh9/0paJsqacGbuISH6O3M35z9KM0HqPqA7rcPakQzhWsSBfqvFt0n4omgRLH
         czMgA6cvlxkIeAKHIm6RbwsKGZsmgzMiRyga5RqPMwxXDLpTua+4lVo65ktk9sf4QWui
         Axxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001972; x=1797606772;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DOoA1laA3VUT/r1a/H7v4lAfpWhhBY3ApyG+RELDgkc=;
        b=SaZJFI8KOGQMC9UNL1dFqffaL3uS4v/nmC1vqKCCGsZA3yPr8fk836H/04ylL4HhMC
         DRazrIuy2KHdomzar8zCf2sCqn4OwrK43bLSF2i554Q/A6b31DtBZ5CeVl4QkP9bBudb
         cOYlcTBAheV8w0GFSuFXIqT2vanSrfisd/XFNZwBBCp9M6xj0YdVAkKVjGFniiH9iFoV
         Js45kLbi5iLgZwGYDRBi7XooBlsCMChsHImU+Q4PIWQvdLyfI9CSMdG6L+7NJsI/Cb3A
         fDH3p1/Kg8/u+dC/ptY8lQMiEehjSUPBdUJO7pfcfyN4VeDHI68SFdy+gkpLKb9jVqrt
         Do/Q==
X-Forwarded-Encrypted: i=1; AL+hErF5Kv5TdOHp3sJq8mzvqUyLMM5P2dgdrvbgHUzmDJ3PNW/z0yxponjLk5jpKNNzcdS4YIbhuRSjKi24@vger.kernel.org
X-Gm-Message-State: APuU4Z+fz5+zOWjsjNgRX9T/1G+7cAs+Cy2mgmuyPsz9zIF/DcaFwXbB
	90EItc79WftY3VXKzXKPaECimNwlWhdAlWwV5KU+zqoyjRqou+wHQzji
X-Gm-Gg: AZFdTZfPn6hzB8cWEq6fc4fn0OBxb02+Kvb1vQGiz+fBPhhjCwY66hzrw5PQ2aqmvKa
	6/5tFX82bmhFIExtOIqQuZWgBDTz24oO0roPom/xJNSGaP9xxrbVlZkHCpFGxBMW4sgBAgUYJc2
	lRO4rLANY5mXPLzQOwRQhJr6BrOgDXnnyvtuTCixQaBMkmyvVq/SpwlWV6M6oOkcGHyRNS3kH58
	1p9PEdloFQZpvVxDdsJ6PJuIBkHr/W3I6enL1wzUjnNifr+eh/Zp7/1pxDOkfI28oD+vGF2tI8P
	65wLBt8RX4wGbQneDO8CD4j9JavHImZB3HU7kyBO3m7jv+vGujIlRMvjMM4I4zpwyD3AlCmLCTM
	lyews/bZNsosNWpaCjDYA2OaPbaV0RsCd3mgHNCA5lkTCT1HyvsOU7w/fKqfw5+bx+0xsCugTSx
	OEiY5FvPQ2HWw2qbK8MleT5dlLG3u/Lnu1E9R/Nvl7lzGluWAnkdZtZD5CASCCv/RYE2NLSMYPZ
	tjGE8895p/jynT24jp2iAAwxCKAUAaIBkcAui6TrqpNbBy688UOkzQAdQMFpRvLNLiIj2oEGwDZ
	Bhtaf56huZvMjA4faFy/I/P6pVJ6GTc7bGjiZSOQOiAaU8l5r8g=
X-Received: by 2002:a05:600c:19d4:b0:4bc:25d4:b8d7 with SMTP id 5b1f17b1804b1-4bc27be0f8emr56898765e9.29.1797001971760;
        Fri, 11 Dec 2026 07:12:51 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b1c383sm43403975e9.3.2026.12.11.07.12.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:12:50 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Daniel Palmer <daniel@0x0f.com>,
	Romain Perier <romain.perier@gmail.com>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 1/2] dt-bindings: serial: snps-dw-apb-uart: Add MStar MSC313
Date: Fri, 11 Dec 2026 16:12:46 +0100
Message-ID: <20261211151247.1591079-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Daniel Palmer <daniel@0x0f.com>

Add compatible for the MStar MSC313 uarts.

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Acked-by: Rob Herring <robh@kernel.org>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---

Notes:
    Changes in v2:
    - Add the compatible to the existing enum of SoC UARTs that fall back
      to snps,dw-apb-uart, instead of its own items list. Same schema, so
      I kept Rob's Acked-by.
    - The dts patches of v1 (3/4, 4/4) are left out. They go to the soc
      tree once the binding is applied.
    
    Supersedes v1: https://lore.kernel.org/r/20220324124402.3631379-1-daniel@0x0f.com/

 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index e2ca126d58ba8..c24225a02d08f 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -64,6 +64,7 @@ properties:
               - brcm,bcm11351-dw-apb-uart
               - brcm,bcm21664-dw-apb-uart
               - google,lga-uart
+              - mstar,msc313-uart
               - rockchip,px30-uart
               - rockchip,rk1808-uart
               - rockchip,rk3036-uart

base-commit: 0fc23d8d9db8e31249755a7954546703ae22b870
-- 
2.53.0

