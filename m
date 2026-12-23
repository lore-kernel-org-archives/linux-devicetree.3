Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798011277;
	b=ES2RwnSMjeKzJXtssI8vtb1/byjBQKxgUPpr1P3bbrlshcNYetmA3IQoALc8vyp5fLEL
	 6MT656LoCjTxBAgBoxh0GwUtyoNi8OczoEi9BHphCYIcjrXIqohXmqk5iiBaKxm12/fwr
	 YRH5pPF01isNLvmW74pvC+qMmE2p5PrNymqjWyPXoasIn9sW37ZI2D21/RYRdNriqDiGc
	 KhUePr7N5YtNqIfpRF64ejl+taAxy4/66nNEYlWWwMqUplrC5VdToUwa5hQOfwbedkLf/
	 Kg6jtQtkLTT/Ie2Pn7TADj+3wiLGpoLpRqWmg6ZtruCn7BM3j0XZDvuASlvhDA0P9Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pLOVKR2N2eSMhBt8tKuyHFEx28MDBwxnludwwPaJPTM=;
	b=wplpSxEHHaJQAooKkvpPTwJyVOEPHQ7LZcxhxyDXKOD6LYQwG9JfK1R8Mug/39Gicm3s
	 SgAY1+AXiXz/DHQlxlRSggStyNoki6gOa8fvjqENjDTbNVuCuHGu3WvIe9PrZniw+hvsj
	 BZm6hNYbMFCrOXWV0WPk7rnkZKNBQ0amLH3vJ6+hjjPy4poBn/HxYkiTDDvWjis7aEy5c
	 uY76WZp29xwqPiSWiQQkkvFA/MIRAvVCb5n7GidXobn1YqBGX0j4m7b8g0E34tZdTUoWj
	 fYbUw6GMt27VFFw/wNh5SUZEJ5fHb6MwXqGtzdcwilV6nYI+hWK2maGxvTUuRTtaqFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fYheuPpu;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 198C6606A334
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 07:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 198C6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fYheuPpu
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so1098612b3a.3
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 23:34:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798011276; x=1798616076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pLOVKR2N2eSMhBt8tKuyHFEx28MDBwxnludwwPaJPTM=;
        b=fYheuPpuxQCEoBYl3qSJv0Kj7uif84BaaHc3hM64rij/J5nxtVZhCP2rqHLhxjQqEc
         ROl4g00Cvkyjsc3vSBoIU5RPZk/n7YULFXYieqakT8q6bo5SJDNGp/6m3ynsz3cAOXn9
         1XZWdF7ie2Cv4ElFNy+uBLHmdKXiV+Hn1wp9jb1SRb10IotqYnNGMR/cCkIXIDz1wmWs
         Q+H2InYSlmSIDucA3JIL532Sr8+eviaDMLLCunJe1paYZ9zf8pebbzkF7TxMAI6JVp/2
         z4H51SbB6xm9E/lotgVmNw6f4Mt2XJRNQv8rzAnr5t1HWrs42Wrpa4DWU05L+QrhAeKN
         nNSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798011276; x=1798616076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pLOVKR2N2eSMhBt8tKuyHFEx28MDBwxnludwwPaJPTM=;
        b=hNVlqyIKucJUD+gGjErs6yTMreNGw8LA8vq4/m/VO2q2z2s3xg70OCoCGZAfRpCGTE
         NM+9YmV9ftG1npLV9cS6kz4thwbY5iWvjlXRU9WVus+5PUSyslHNYotCXuJ9L4i3mwwg
         GKNhTUF0HoYSGz7gn7Dxemarxqp50eE6ArUr7y0VSAjE3jm/09a2u4GieR+qvJ8i+qV0
         Wt36MWAoXjIF5U77U5URUdXLYW1wUcboU6zRJWqZo1DTBGvIwLDYP0o2Qk+96erJ8PlL
         CRK4+mLdAiZOnu0E/aC/5YbgOtTl0gS+jOucBjneM8sagg6/cl725H/nrBSmy5vlDm/o
         1jmQ==
X-Forwarded-Encrypted: i=1; AL+hErGodTikN1OVQfLKlSGXsxPR2/Or6I3cn0/uzVIBmJOpS3gPppMDjy/o6ojGlAICc6Hf8pIqhSuVcsgr@vger.kernel.org
X-Gm-Message-State: AB4q+uGdLwzUIFjVA9k/haq76NQYPSBpD/ISy2U7+es/ZWPIwJUGQK+F
	3zIRNbclcb/kL8z0DMLd4Y8Z6xoQkctTd+n6gKAzzpxnRBbaM1Ikw39I
X-Gm-Gg: AZFdTZdYbhr+leXACvjtQ38xIedqfK+U2CTg4xhpMAru8uNAM0XldEIKe0Zyc97bO1u
	KtqOHdAsqmCDFqI883pKRaj794j11xNQaiW58QsnVkwvRJOd919S1mc6flo/SOycF9XiEds9o0M
	6Pzx58m7JRf9LL6UxsK1CScSKcBJeRGdBDd3BBHo4aOuZ1zw9ujtvHSwh7/LFH4pdakreXqJaWp
	9Vkw3K1w6vibuD+13sItwYSrVq+8CHLfqdoQ571ybbOEr8GvosmmL6Zf/XIHI/1MvzogIRXk2Di
	+nEaX6a+bKE/2yNKHkfzOK8ztdBzCXYDxPivCr4zsjxAkz3CiZCYUVXrEEPRLJyy2tM4Jtx4rZF
	M+tPESbM4cOt4Ewcaubsz7QfHl7RRkbU2dcUgVAH5jKcMMmXM2OIhd6k+7FPJlu0x0x9+gajS4a
	A/WUl8bI6FXO2lKx4CPQHp5uN5lpnKCQV08/kfq4DfQHmHNT5fvtsrhNcOXFYD8kVVWSTdSKx12
	iJGvaRjgh5Ger6w/6SODe3KxoCdLq/+gXKQF6h+pV84bGrZqupswzlU3uZRRyVzLBbwl7b0lryC
	NVbUJCfpVFicGuzp9DjHRnwlybeEoh1g7OX4CVq1Ydy1OOWdePDob/KZE8Jqh3VOl2iuf+/jpAu
	Qm+kw1fR2fTiXqZe+54mINVcANE0LRtP/JX6cyANsp14Jq2cBZhsBUmMgzg==
X-Received: by 2002:a05:6a00:1882:b0:8f2:3854:ccd7 with SMTP id d2e1a72fcca58-8f274dc0437mr4223632b3a.54.1798011276336;
        Tue, 22 Dec 2026 23:34:36 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623a8b5sm10174763b3a.9.2026.12.22.23.34.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:34:35 -0800 (PST)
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
Subject: [PATCH v7 1/2] dt-bindings: dma: nuvoton,ma35d1-pdma: Document MA35D1 PDMA controller
Date: Wed, 23 Dec 2026 15:34:26 +0800
Message-Id: <20261223073427.4053504-2-shanchun1218@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261223073427.4053504-1-shanchun1218@gmail.com>
References: <20261223073427.4053504-1-shanchun1218@gmail.com>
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

