Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861034;
	b=YUmR7Sdk+8Y6PcdB4xJPJF7Z3Gjraf6YkLC3Zhdqacb0VAWU0GyYy+hwvlrO2fiUHWID
	 Uv7wMYZuBROrbBLx+TgM5f7aHPmThT5TZItJQjIERqJS/cZFPTGiX5c2dTLtXFRY3QzEi
	 Xh2m6YrwjDrVJZCQy6lEwXS6LMCUZwoarJSRf//c/cSBSRiQQAyc2G6W1iKLqNnv9Gl7l
	 Qdr0Br6W/9HownkFV+Ia9gK7+D9JiRIwnliIbwlBJp+hm2QPAnN7YIlsYfJKdl+1wi50R
	 5AOTICi4GQynacRqLmAnLeAfidKN+Ye+XTzP+7i0lH0V8rwoiGa+9DwvIdeYKflY8yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tjBxBXExyy9WLefYOQ4nHcOgOQ5o+ZNc0xlxhA3bZ8E=;
	b=IJYDUgGUu1bZSaG08exJXEO8ncuFk1koZMOzf1WqLwsnqkLuW4QLS4DTgauQFkDwZK08
	 QyvmGkxOEv212zOxNM3FCPKEZhAfMtd0SgFIqyUuyMkkkABYrJl2NewnvDBceN6kGlZ+2
	 XQN6x4fo5Vs5UCMMlu6NycsVlAdikn8lQzTx+KLiZpko/jiggltSDPYBGACW+eTVbhxzQ
	 ut171TD8uJriyn+JvveJDilJLN8n92qcGK54w5j7HU2081PPjd72I9jMEEShzNuN7TbhL
	 QGqKfiYwOF8oaD+hWlhr5faN6K1R8cvSYpsFAu14+Zx0EUvr5Urh+17wq4tN6wmGPMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwB9EIXo;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87DD8606A325
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 00:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87DD8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwB9EIXo
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b6b22be970so29863b3a.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 16:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861034; x=1797465834; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tjBxBXExyy9WLefYOQ4nHcOgOQ5o+ZNc0xlxhA3bZ8E=;
        b=nwB9EIXoEQ8h0Du5by2YkuymWkFCgt6RHK7Z0H2bATtHAej6Pp0g6MSSGqluKtBtiY
         Trfwzysij63Bgi7g5uUBlOQVcj9yk9des6tFKBLFakSFPty/uTvehyVuIvJKdjnIm2sA
         qJuJ+LY+O9BHfQs/oyahk8T0dLEa+wXnCrcJWGanyhZO+fLL/oI6HIodvtV16XzVo+l4
         7ZYfHpO18vbpNhBM16Ovdd5ShuQzPMoQKoM0mPV/qTMxMEiITprCfJ5NeUziIKAu+TvB
         E1p+nkzW4hXh6nMEE5nh1lIqSsjME49sueC7nw0MrzlmsCr4iHAHfzLNUbAqcVH9pZrg
         oHSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861034; x=1797465834;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tjBxBXExyy9WLefYOQ4nHcOgOQ5o+ZNc0xlxhA3bZ8E=;
        b=hTU53cNdZvFbWmPbs5QQRf2OBMpqbsf6c2l4YproELbEvGcoLC3BQFx3nwTLibVPLi
         nN5XokHkkBVllpzYfglrN4woEgijGMFyaEE8IsAXFaX6P0AjrCrqLo0ncXBltgmk+x7W
         y66uhgXlP/Lbfp2aqSRrLp8cx/HV0wjN08XrIAe/Zrd0lc7dt5VFrA050rXMAwi+CITe
         CFY/UKM/lZKyaQjZm6SJJGXO8RkmQ2ojs3MyyaXi/ASZgr8QKCwslIVp9A634R0paPgB
         OYFn/UfzTYWb/oks67tXtCvuteIuQ/Ugo6UDOr03GQrogcSqMbfQFxxTWSF9ClVYimV/
         BGCg==
X-Forwarded-Encrypted: i=1; AL+hErGxaWFu/ADPOYSl59bFwgY/aSGNyvEoA3p+gsOvZ8w8EEVY2yGgprcK7ijVcIZRsj3ZsuuvESxf16Yp@vger.kernel.org
X-Gm-Message-State: AB4q+uEj+l/8gTWuIsoTGhv/G2NMlbgZQeKwtvDw+I13qJGRGiV6QQca
	t1PrB4OSQm9hx6Qf9DDctBzYHWpn/OFAw3Z/qzmnkxaCdOAC3ECcyBwn
X-Gm-Gg: AZFdTZcvrWToTsv3UOTnkMwQ4TYM0H1DwB3/xYf4r4gipj/l5JECVhAeKsc6yrCHsFL
	KYsiCzS0TWvvVjkX9BrHmMCMRDe9G1oUq28cDJh50jWlsGv6u8Z2+8OtZgWfxUq9O7Z5/SvmnXX
	jD/Ax90kiPUJ0RSHZ2/pNlmdbG3129VGZlrz66yrndDRGLc43SStck4a3Oj5Q5QwgMpJw1gUSoi
	g3yA6COxyCjSzY0kYqpE40lVNd4HmBJVvfoJtyxGno5XTS3IydMnUJNfjShkm3EiBi0AVCQhdUS
	DzxY8SkUdbTWO69wEF+DOJhe8I5NQzv5aFL4tnqBBs8xazuoTEuvN2uSnmGBG8H9tE1FoCYm/Ct
	O53uPcC+U9f1BVBzKbDlJHHtQZyttamvHEOdGskPRNI1BPbvFEt2DiKGDe7tBo9O0nZ92tZIxx8
	YmLlD5dQnVP/bIarOfxYYzTLiR+8wf8B8MZlJ8blVescjodKwqPXTBT82tsZPf9ADc1ZBZUUYzk
	XEzgBBobT1B26uvQsHDKApU25PCKk78XCgL9+vHr0wGFrT/0QnkJzN81adu8hAUSUsikJc0OYH8
	oy75YTNMxN4XiHB3zAdY6Hw5RTdcjQLEbxAvH3dJY6qq9zvf9UvHmliYoEzC+V68Yk7iu0pgzTo
	wwbpx2xF4G/yc64I=
X-Received: by 2002:a05:6a00:94d3:b0:8e3:ff18:ccb7 with SMTP id d2e1a72fcca58-8e5003a2f40mr5136314b3a.51.1796861033712;
        Wed, 09 Dec 2026 16:03:53 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e63e9cb7ecsm845569b3a.57.2026.12.09.16.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:03:53 -0800 (PST)
From: Shan-Chun Hung <shanchun1218@gmail.com>
To: ychuang3@nuvoton.com,
	schung@nuvoton.com,
	vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	kees@kernel.org,
	gustavoars@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-hardening@vger.kernel.org
Cc: Shan-Chun Hung <shanchun1218@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Frank Li <Frank.Li@nxp.com>
Subject: [PATCH v4 1/2] dt-bindings: dma: nuvoton,ma35d1-pdma: Document MA35D1 PDMA controller
Date: Thu, 10 Dec 2026 08:03:41 +0800
Message-Id: <20261210000342.1841100-2-shanchun1218@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261210000342.1841100-1-shanchun1218@gmail.com>
References: <20261210000342.1841100-1-shanchun1218@gmail.com>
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

Add binding for Nuvoton MA35D1 PDMA controller.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Shan-Chun Hung <shanchun1218@gmail.com>
---
 .../bindings/dma/nuvoton,ma35d1-pdma.yaml     | 71 +++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml

diff --git a/Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml b/Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
new file mode 100644
index 000000000000..d05971662a5d
--- /dev/null
+++ b/Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
@@ -0,0 +1,71 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/dma/nuvoton,ma35d1-pdma.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Nuvoton MA35D1 PDMA controller
+
+description:
+  The MA35D1 SoC has four Peripheral DMA (PDMA) controllers. Each controller
+  has 10 channels and performs memory-to-memory, memory-to-peripheral and
+  peripheral-to-memory transfers.
+
+maintainers:
+  - Shan-Chun Hung <shanchun1218@gmail.com>
+
+allOf:
+  - $ref: dma-controller.yaml#
+
+properties:
+  compatible:
+    const: nuvoton,ma35d1-pdma
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+
+  "#dma-cells":
+    const: 2
+    description:
+      The first cell is the PDMA channel number. The second cell is the
+      peripheral request source number, as listed in the reference manual.
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts
+  - "#dma-cells"
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/clock/nuvoton,ma35d1-clk.h>
+    #include <dt-bindings/reset/nuvoton,ma35d1-reset.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        dma-controller@40080000 {
+            compatible = "nuvoton,ma35d1-pdma";
+            reg = <0x0 0x40080000 0x0 0x2000>;
+            interrupts = <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>;
+            clocks = <&clk PDMA0_GATE>;
+            resets = <&sys MA35D1_RESET_PDMA0>;
+            #dma-cells = <2>;
+        };
+    };
+
+...
-- 
2.25.1

