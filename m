Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403865;
	b=LIemWuXB75eNSjiqNYglLvJblvN4dD562Fmud94bh5cViS7awaxhHGCPUQi0Qq4ZSj0q
	 Otd64ubJ8LiBfEjv9DNXoJ4x7vlxkAw1cxE0T6OvbV6raeu4Lbmi4m6AONGlzI1A1ibET
	 mzRiAXAcm3gRPWXQnZvO7e9xNxD+/WofvppYG2X6hWpnwXJBHdZbShCjbXKsaEfQYDPl/
	 slUGXGeYQYPtgkkedzhORY9BIbSYFkN6s5H6WDgv82h0kmZvv+NEKHvAs5CdfWM2OU7wL
	 RTzoSNWAT5NuaGnH34WsUjmQounZZDTwUk8qe6EWobJr0UT9JhCtcT1nv1bCYPWZcUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pLOVKR2N2eSMhBt8tKuyHFEx28MDBwxnludwwPaJPTM=;
	b=ZcivvGzk8BXZOHaxJqPt9S5wDJ7eWn/otRA2ZRMQmKla6dZsOQZeE766apseambwFua1
	 WIXBcLziHITi3qJRacDpPVb3rW4TfUehignE/JBA3/DT1LGiWKjDfqpmI59fseYltypCB
	 CwDpEEcQz/x0O6FFfROPfDC88LBZuNbro7OywIZ2KaqldvKQCa8A7nSqn6UEOVxMDec3x
	 HYwEQ6RJWCbq1yoykrvP2HMejA2JfbjK3bx0osJ5s6r/iZUdsVAj2UIdukFQMi1kDVBiQ
	 gRj7NgwUhZYN+CBtsZ7IJlGoi+0qWS46TTal91KiwRxHLD8+p6E3E+UGGcakl1lg4Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u3ZrZZHK;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4428B606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 06:51:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4428B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u3ZrZZHK
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b8b7bc139fso775319a91.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 22:51:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797403865; x=1798008665; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pLOVKR2N2eSMhBt8tKuyHFEx28MDBwxnludwwPaJPTM=;
        b=u3ZrZZHKFn+X2YjWTq5LJZHRGkhb7imZFdkGSwD+fCbsyjNaSY0gXdhJElOKd2uoA5
         VaRE4N2/hccXDFnKXprwD7jA1HUspvdcZgd9HN4IcWYFi7SxBFk4+HEfoaAUePKZc1RR
         lMY1ljo21Nsjp7Svnunqve6etPVj3wcXvjyx9T/7r2Fe8Q+GXj1o2cEvztQm+B7oxLDu
         sPJ0rO9Rz6yCZAL8Uu5W81OSvdBDJ10i6DNyMq8rHf5grmB+V8kSxnpue5kikncc9mvJ
         k6ofJxYHY4zU1m2/90qicX2SVVYmtzwMlnjCJTj60t6POXOkGYFqX7noYUVMwkQ/0ZwE
         /bVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403865; x=1798008665;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pLOVKR2N2eSMhBt8tKuyHFEx28MDBwxnludwwPaJPTM=;
        b=dsDFNfdVuyAWV1fsy/AnHXlt41v/Xi1fQ41op2m1M7H0y6P3lz/A6X4/B9Pt054Eqx
         dyyCL2owG4nqDO/LWsktC98kvaFAdhUkeGehnC6/M7QjZi0xHAtnXrbr/oyiPph8o4Nv
         CHTC5O8zqNmx1S9TkVpWcRwwhhXr4wM4YgaViv1UIF2gSaa2B45uQsH0H3KZg13Gs+Bt
         3uRFMcg4fkbGz0DjKFo+jDpCAybHVcKa9tyK1lwIRckVPQf5Ljcl8bB/I7/POOuRm38W
         mwCvUWMVmo5UQqX3FZsCg7QDzU1dDPLQ3LpsHW5rq8hLdPp3hzw1HisBwqcCMhjYTw4N
         W7TQ==
X-Forwarded-Encrypted: i=1; AL+hErHp483Mz59P8T3yHDmvOMxyhMiBF+xq0hHrnP+UFMbtwF4ZOhcHlcaxGN5PIlcNz/WZPV/teUw0xAoe@vger.kernel.org
X-Gm-Message-State: AB4q+uEPZiYpjIHzF1s2+PyGLUXU6kVEuZbUOunzHYKbv8PQWdrJQ8VY
	d3PWyyUX9q/r8PIP9iblKQEvLpY3UHeFGcBNSGbWASPhtTWS6HuN4HzN
X-Gm-Gg: AZFdTZdZMYDyL4aFUpgNCPZe/CHdj/v5xPONNFhrpqsQc/v6rT0avlllTpEWE8c6/Pw
	PD2pUtZTSHdF3N1JDdJAnk7R+JkqsKEmm6MDN+cQxsnDBTGQyYcrzoPZv/R30b3U7sxs/3IglxF
	KIJKsqsj+Q/Vhk+uFR0ubivssFagDQOgyCx33FtgdOCmGTWVc09+tMNo9J4HI+ZjWlVhh2+d5xb
	xK9UNv6AhpgYSqP5mphZSbFTMFNZkvC9dFaVQbS5+dfAkeFZxmye4jySk81R0dhRdwHdqAfGzUN
	GVRbJAsKsno4ukOUGbmQ8GCR484Gf6RBKLyKuvYF7uX83bDZhQg2wE/0lQVHJtdxOtYwj2nA3jC
	+Jlo+9IsybrJ9qLoyVI+5wZtY4aB90dqYF/MgK6RUSsL1IrWJNc7Z8nyHt6NkoH8M1C5AQ7I0v1
	75y/8zGa9milcGB5RBJypFqiyISY74VTx9y1fJbsP30z9AwHKlFg5JVrOjYICJV6OZkZBSTPLk4
	OlYzTYky0gecNCUmPclvvZeA0yWOha432pm+nUjITWl5cRHq0CTLREehNW552QSh/MJki4OlJ40
	o6DFYIWz/Op6WDJ4sL7aPLA15fUEPSGNZ6+YbY805IKmSSa6PKlQl8c5jGRHYCRlmFpShiR4dL6
	moKqHGZinFWO/Q0FSOiS5D7akqQ5SXgbQp8+T
X-Received: by 2002:a17:90a:d342:b0:3b0:ae41:2711 with SMTP id 98e67ed59e1d1-3b946078850mr1161764a91.24.1797403863506;
        Tue, 15 Dec 2026 22:51:03 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f511ee0c82sm33339885ad.45.2026.12.15.22.51.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:51:03 -0800 (PST)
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
	linux-hardening@vger.kernel.org,
	Markus.Elfring@web.de
Cc: Shan-Chun Hung <shanchun1218@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Frank Li <Frank.Li@nxp.com>
Subject: [PATCH v6 1/2] dt-bindings: dma: nuvoton,ma35d1-pdma: Document MA35D1 PDMA controller
Date: Wed, 16 Dec 2026 14:50:48 +0800
Message-Id: <20261216065049.2006988-2-shanchun1218@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261216065049.2006988-1-shanchun1218@gmail.com>
References: <20261216065049.2006988-1-shanchun1218@gmail.com>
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
index 000000000000..eff843a0dea4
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
+            clocks = <&clk PDMA0_GATE>;
+            interrupts = <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>;
+            resets = <&sys MA35D1_RESET_PDMA0>;
+            #dma-cells = <2>;
+        };
+    };
+
+...
-- 
2.25.1

