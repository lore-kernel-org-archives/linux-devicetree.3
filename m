Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802294;
	b=OjTePjfSjBuxHomaw1nnR/ObxiOSJV8UYquu3Jeb6egythEU+JJeCfs4iCQzWGgGjiOI
	 /pwlSVQgUFauONgPRM2izTVg458oiXVbFTP4aSktZXp3JcedLxRlBMNhvF94wc2lB4uja
	 ywfqSsconSL+R8RqOgnNxkF6iysRHXJrpmyig749jGIBU4EB+EqsO8dICooL6MEvLkvu0
	 TAJQnLq95FNnhzeBy4g1qech5znu48RQ2cHXpA5ESunARV7iQKwWwzrop0SoxdYzHdrAQ
	 JFIeDWZtYR2PXXQ2P3aOKb+16H/Q9P/72U+tHAs94QbfYxv23KFUSUrMw4EFr1LBU8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W2FqaMzaGINgzjJOw7zufrrcqxjVM6pp3g9UOy5lEX8=;
	b=sdHd/GB7svIMkOW9qKUDmcXuQbQd99LYag5bxwbVpkn2g/vv/Y4C5SsN76zzHat1+VHU
	 1FsoJB1Jlb3hCgx7X+bacqCCIZDEHoo7rBT9GIIOKyIUKJusRbUxtpP/YVDdM43j3AAH4
	 CxCNlJuh9Ij5fp90yjY3yCUzUnufA0CU7jgF8aaUeCoTQ9WiUBRPc6dolp75e8puPyM6g
	 ZnBoU2xJ007477CJK0u80mDJLhNoTS/wj5VWLpcTDiylcW2ZUHj0Qg/ax4My3rrhiF/c0
	 6O7hn2Fq1v3gQ9cQQNeynpHeB/YMLCW1OssD3pZ2LRT7134EtnhHPF9lK7dXPFfbCaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SwOY7gDF;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8669606A32F
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 07:44:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8669606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SwOY7gDF
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f04fab527eso6341855ad.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 23:44:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796802293; x=1797407093; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W2FqaMzaGINgzjJOw7zufrrcqxjVM6pp3g9UOy5lEX8=;
        b=SwOY7gDFmMJe1TSzjpmv1fnST3qg+SmkM++nlYHbEYGTH/1uB9BSWwskU41gylBwaB
         rQqGTReAaIdl9hGdeRbQwuVyN3HPh8GWt/XJqGrhqgTP9rg1hQuAHf6KH/6uI5DsXW82
         ewIiARPG0lQhHR1givXrR60E/yS+4MBK5H5E2WCc64kTGMSq4cv3hBRgks+wZv66G3V5
         99ANQupobeu3pBSCrsFBoCq8sX3PrKxiENd/qunRLZAbZVmyTxPOVCgAxyfiFpAw3V9m
         ZgQmiAuP+k/QweBwZZooWwiD3rxwzLUNJigrEoOKUJ+5Eq7BUIGn+s/djsHKsAq4cx7u
         Jz4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802293; x=1797407093;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W2FqaMzaGINgzjJOw7zufrrcqxjVM6pp3g9UOy5lEX8=;
        b=2SgTTLRBXHVA3fvoMVxd3mwatjaREyzwUmbBMs49TwBH9CJt6wGZITXXXlGIw9B208
         W5w0Yu4Hw9bsPX/XCVhuQbRtPzYq/MmA6O5TJ2rSTNNnM/QjpJ2qwAflWVesnnFqQXxF
         3Gqf4hOd7GaQ4+9gqwVOHKz0DlAmF7TZw/VdN0GgyxX/lFio+M//GF3i321lM7rD6hTE
         pl0/imytj5MPaRDJpIaBao4LhfEuv61PAj3q47csrWAcjIA1zj1S1pmoQ+TKRV+FCgjG
         b7beyT78NaaL/0psPTB6ypWkbR1XUHJ/1SyrbbdIRhR0hC4p60QrM6jNvuyQGWw1E6Cw
         N5ew==
X-Forwarded-Encrypted: i=1; AL+hErGOvDfiunTBv7YhU1Uh2D6S5yBz1D1xfKcIISRcg2UOHyiA6JhHil166SJSAlKd6QI0JSFZOQEho81X@vger.kernel.org
X-Gm-Message-State: AB4q+uFVs/5HHDIhfXWzSw4eVjmYrNo9ZWfpGc2NcgVIeYA2YAyBzP00
	oOxUNe/cF5QAouPtGGGbuLOgixW/0zJsSSEkpN+b1GoxW2FfAzTwHBD7
X-Gm-Gg: AZFdTZehf065jbeqZcg5QAcYsynQUTq1gZS+/PT41yEOhnMv+ozNMz/HkSso8LcvRTI
	Szt0xNZhEw4VKPM2zWNdIP1S2M/oXyxQB0dCmaZHGJ8nsvT44ZWLWZulBhpNt44QWQE61RNmhhG
	CRXMTgy6LZ4qJB8xoP16+NErPrWzH7UZrZu2rNMyhltk8Nw6MiqmmHatpQmkPXsKbXWRiVQ7DP/
	kxyXnhArYRoZP1HlNjsW4Al4ybC6pQiA+m+bWV+gop/dL1VFXWhlRw3sBIxaHD3QoiXNsRaIFgl
	4DF3D+2VruvBocwJaVrDHt07LowvMlPBlBuu66tol5SrjOUx8dnEYuB2RhHcuC+ty94xZPz890h
	ulvAsxlphmdgRZmfK3n7hsGx0V1gOvyJvFrZR2LQ//aMLIPjlQu91SOW+V1nfN839NsP9+SCfHO
	Sf4jT2Y4R8SkLt92FTQpjbP5Z93Q8dIpHaskRdJd9Vr3bZwRQ7eD7t3Tn8N6HZEt/t0dyh1ecAO
	uFep7EPqudax5YCzqtORXVI9Qn3cMOnktWigwiHOt8FVHwk4H3Dl7EAC3Bb1KVWzhGGBtx7+xrf
	WeHf1nSzH1Inyi09rEJN+Y8cKnM2bFnIWVZQRkllf1zM/LDL2WQ1xQqBfXew2ViBna/djdQ5Jo/
	wxEogv1tZI4c=
X-Received: by 2002:a17:903:906:b0:2ed:916:2a98 with SMTP id d9443c01a7336-2f42c53ab42mr23777765ad.45.1796802293206;
        Tue, 08 Dec 2026 23:44:53 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3de2f9sm10265935ad.45.2026.12.08.23.44.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:44:52 -0800 (PST)
From: Zi-Yu Chen <zychennvt@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Zi-Yu Chen <zychennvt@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v13 1/3] dt-bindings: i2c: nuvoton,ma35d1-i2c: Add MA35D1 I2C controller
Date: Wed,  9 Dec 2026 15:44:39 +0800
Message-Id: <20261209074441.2726458-2-zychennvt@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209074441.2726458-1-zychennvt@gmail.com>
References: <20261209074441.2726458-1-zychennvt@gmail.com>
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

Add device tree binding documentation for the I2C controller
found in the Nuvoton MA35D1 SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Zi-Yu Chen <zychennvt@gmail.com>
---
 .../bindings/i2c/nuvoton,ma35d1-i2c.yaml      | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/i2c/nuvoton,ma35d1-i2c.yaml

diff --git a/Documentation/devicetree/bindings/i2c/nuvoton,ma35d1-i2c.yaml b/Documentation/devicetree/bindings/i2c/nuvoton,ma35d1-i2c.yaml
new file mode 100644
index 000000000000..0713e1c1ecb8
--- /dev/null
+++ b/Documentation/devicetree/bindings/i2c/nuvoton,ma35d1-i2c.yaml
@@ -0,0 +1,63 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/i2c/nuvoton,ma35d1-i2c.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Nuvoton MA35D1 I2C Controller
+
+maintainers:
+  - Zi-Yu Chen <zychennvt@gmail.com>
+
+description:
+  The Nuvoton MA35D1 I2C controller supports controller and optional target mode.
+
+allOf:
+  - $ref: /schemas/i2c/i2c-controller.yaml#
+
+properties:
+  compatible:
+    const: nuvoton,ma35d1-i2c
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  clock-frequency:
+    description:
+      Desired I2C bus clock frequency in Hz. The absence of this property
+      indicates the default frequency 100 kHz.
+
+  resets:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - resets
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/clock/nuvoton,ma35d1-clk.h>
+    #include <dt-bindings/reset/nuvoton,ma35d1-reset.h>
+
+    i2c0: i2c@40800000 {
+      compatible = "nuvoton,ma35d1-i2c";
+      reg = <0x40800000 0x1000>;
+      interrupts = <GIC_SPI 13 IRQ_TYPE_LEVEL_HIGH>;
+      clocks = <&clk I2C0_GATE>;
+      clock-frequency = <100000>;
+      resets = <&sys MA35D1_RESET_I2C0>;
+      #address-cells = <1>;
+      #size-cells = <0>;
+    };
-- 
2.34.1

