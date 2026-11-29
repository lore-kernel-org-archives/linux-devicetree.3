Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969297;
	b=jqchWOItOTiQXt0r1a/M3vdLT4PyJ0ICcxORhlNeZCmdFBgeCvPEKoZUlFHMAzlKJ6Wn
	 vUPoKjhAmMSze0bxiMyHGnlO9D60S1SmAKvKSCYTZYikU6F05NyWX25Emd3A/aSzorY/7
	 1gPuyKiDE1U7sR1mZa7GuYyVNlUwUcTe2FbOt8zmSbRYaTFBYIJUGI+pAt0bMWf5JR3yz
	 AxO63yJegSVtFMAKiv6tibetJmmZ+K6eQ0AZFzEc4HNB34HQWQPJXA+PqP0jdqNpc5NdR
	 qFz+ImpDDWFqdhEESdiHF9AZ0BD7jrgYB0Sx6WFIgi5FUAPsLtu83B+VyKseudkziMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CkoFsCVOv+AkNvYvsUu1UAEVmfetl0BTfqSFjF8gu68=;
	b=NmRKjIt21tkP9YNra81X1i3IT5ckj0QVri0/4h1FZ11CZta1v+IMqhxvLVv0hnCZnfnp
	 AAoZ3OO/QPLpbobjH5Kws69jWcbBPYCTIT0JKXbRnD6n120/QlSqRgqKKAIicOa5yql93
	 +ZzvxTZtvIyKmxP1ukjTZU4hEH+pYwkcsYrNvcmDJV4rVOV1+e4nK0YMk2tUdXXQIAzZt
	 fGD6QDYhKsquDpZO/czU2F2M7VasdPUdXuQKsDzfQFbUvYbyXYjo7Y2zCMfGwnOc6Xedb
	 7xrtyUUPvm2xObgeIh43MS7YxhMEhIFLqqchr7ajni8NHk9JljLMaqJyzErf92f6RSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=embeddedlinux.blog;
	spf=pass smtp.mailfrom=embeddedlinux.blog;
	dkim=pass header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=eyuIEtXH;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40A02606A323
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 16:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40A02606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=eyuIEtXH
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f04b676219so51745495ad.0
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 08:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=embeddedlinux.blog; s=google; t=1795969295; x=1796574095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CkoFsCVOv+AkNvYvsUu1UAEVmfetl0BTfqSFjF8gu68=;
        b=eyuIEtXHB9ry9SuPRoYKti4EIuBzh9pMLWwwUEglglVlnCivQOG6jxtKUUKeaTzGwJ
         SX6J1Ur+7E6cr+SJUOEPPwIXG6XIsx+yQl9iuWtYFGK4QkTvuX+fYLjn9+ekaGIepfDO
         7MXAx8AV2mqolTpc/4WOAQ/MiA36NjG1zAF1Yg6NZHzOt1zZ51e5fMULrrtcqnihvSp5
         ZqQYuBwLliJ4iSqi+qZA1zNUXEvr7oqcHWhP3ldcUUf5qzAiO043I6r6Wy1qMhZMTJmj
         jDzeYjkWEeQOCvywbEDZj+cU7+aC21ujsXhdViSJ3+fYTHq59k1Sk7BgdD+iPvBGWuGF
         kyyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795969295; x=1796574095;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CkoFsCVOv+AkNvYvsUu1UAEVmfetl0BTfqSFjF8gu68=;
        b=NFYMbhd96MRi9ZW/obuyeBv6j3e0TS2K20awRlVIpVdnbwD1Qj8tam8docMQtVB1Rh
         z5W5Fe7fZwgN/UYEJvE3UKJ29Uz0hqOJ7/fXlB4vys33LjEOAayiOAS4s06MSVXe+Yor
         ImyRrf9zxTm9mKvDTA/qej+pwkow5cA90jv4GQBiaem1HV0D4hWMYKPjAuhHG+4rSR/9
         tt8rHM5o+jPI0ZdTf2v5h44uXPeezPoKVNVoo8sK/YM73dkxgKADbQM4Fi4VQLNAO2Fz
         MdETH4NFP9pM/btW7Tq6uh0vMe7cXLgfM9JAVg18C1Gg4hywLlVeJ6wWziqNiik9micX
         uRFQ==
X-Forwarded-Encrypted: i=1; AL+hErFXx2kjieDqMYzB9Q9qEHUocttbBPNfVPh/lnLpW2JMhCFJrgeLKxlbi8u8NXPUH8XujQADx500SVrH@vger.kernel.org
X-Gm-Message-State: APuU4Z8CajKmvAwj+E2SSjLTDtdq45WG7yXpdZve5ODT3C89CKHnXaZZ
	6zp6MRpTpi0YaE1gY51Aq3PHvrGOSLABM+agn16V2GHiz7KbnhzlL1ftvYnlsEifbE1C
X-Gm-Gg: AZFdTZd5XSyUIslL2iw7f8wvG8AneGMoOEuUUVkKl2lXMhIhD6m0vDIJ9swzCeBbj3p
	3xoNWC2WKwiZZi4iUWk1GTz4D4KYQxg0FWc/YQTIPQiRqvIf+hqYbAuKvwbdB0Tb8fYsLgZy3fl
	jDz8Q2EYBZva/WygZInvqfNsZQ2lZK31StvjUF3RsVXalykREY07/y7ThBeuteXsYWRQ/efxva+
	cdjGhmb91345GivDhyXOx7NDXbEodp/XB+T7cE9okiGy4wU1ldLo4N21Cdpp32qB3BoPaXvFBXV
	sr279/tDEu3cDdRnQH40IW9EB3PkRJdjM/h5AT+Q8DaUMsOSMwJO/gpoAc718t8EeuiovpZugP5
	8fGT7xurORvHRHt2PXU2Q6YZJdaqvdBiSwJNOd3kMnU/NO3CRd7MCQRhRZVEtTfw1069UcY6dMM
	RcxAsIliRrFKl7B+MtTSS3Mu8s903VsrsTtx1f1HwhLHetv2KyYrriWivMIIS+HMajTQnvwlISX
	BPmBKzRr/3KhpvZyXDH4NWDfhJ1g0OqWbkUqJJ0veOe+VBzKDzL3XISNwbIkFN6oiSsXuqMoaWV
	qyCYMM0jLUFRLRrPvwzehZSpecaax8VlplyqBJVehw==
X-Received: by 2002:a17:902:ea0c:b0:2ef:f3fc:e610 with SMTP id d9443c01a7336-2f03f1cf406mr361997835ad.57.1795969295496;
        Sun, 29 Nov 2026 08:21:35 -0800 (PST)
Received: from ltu.. ([171.245.23.133])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c6e50sm151622885ad.13.2026.11.29.08.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 08:21:33 -0800 (PST)
From: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: linux-watchdog@vger.kernel.org,
	Maxime Ripard <mripard@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>
Subject: [PATCH] dt-bindings: watchdog: sunxi: add Allwinner A733 compatible string
Date: Sun, 29 Nov 2026 23:21:18 +0700
Message-Id: <20261129162118.4157045-1-tien.nguyenminh@embeddedlinux.blog>
X-Mailer: git-send-email 2.34.1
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

The Allwinner A733 SoC has a watchdog compatible with the one in the
A523: the control, configuration and mode registers sit at the same
offsets, with the same key fields and timeout encoding, and the same
choice between a clock derived from the high-frequency oscillator and
the 32 kHz one.

Add the A733 compatible string, with the A523 one as a fallback. The
A523 entry is already in the list of IPs with two clock inputs, which
the A733 watchdog has as well.

Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
---

Notes:
    Tested on an Orange Pi Zero 3W (A733). The sunxi_wdt driver from
    next-20261127, built as a module for the board's vendor 6.6 kernel,
    bound to the watchdog at 0x02050000 through this compatible pair, and
    keep-alive, magic close and the expiry reset all worked.
    
    WDT_CFG bit 8 was measured on the same board, in interrupt-only mode
    with a 4 s interval: it fired after 3.906 s with bit 8 = 1 (the
    32.768 kHz clock) and after 4.094 s with bit 8 = 0 (about 31.25 kHz,
    from the 26 MHz DCXO side). That is the A523's assignment; the A733
    user manual (V1.00) describes this bit the other way around.
    
    The node will follow on top of the A733 .dtsi under review:
    https://lore.kernel.org/all/20261126-a733-cubie-a7s-dt-v6-0@gmail.com/

 .../devicetree/bindings/watchdog/allwinner,sun4i-a10-wdt.yaml  | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/watchdog/allwinner,sun4i-a10-wdt.yaml b/Documentation/devicetree/bindings/watchdog/allwinner,sun4i-a10-wdt.yaml
index b70a6b45a..c49abea74 100644
--- a/Documentation/devicetree/bindings/watchdog/allwinner,sun4i-a10-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/allwinner,sun4i-a10-wdt.yaml
@@ -34,6 +34,9 @@ properties:
           - const: allwinner,sun20i-d1-wdt-reset
           - const: allwinner,sun20i-d1-wdt
       - const: allwinner,sun55i-a523-wdt
+      - items:
+          - const: allwinner,sun60i-a733-wdt
+          - const: allwinner,sun55i-a523-wdt
 
   reg:
     maxItems: 1

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.34.1

