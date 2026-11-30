Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796009052;
	b=l/GAOTbAH/kAxSVqClFfmHUK5ufFj+JhhXTzVT/eYAl2QfkyBLso992tGMLO++Jra+h9
	 3cQmOaFenNw0e0zEnVxmHR6vIO4qMu2ayymyHfWxV50qh7f7HdmIXJYgFHX83IeMazzlk
	 2fKBjXAoaF8vHqS4LFvuEPk33B0aSurZfJuz4KkhJU0re6wZ3OZ12QZcYbStlAtjRTaOw
	 n1TD5huUZHmquJseMeGGytBqUdUouNSYcYuPKPSRpLNf/1tPXbHD2lOt9J5/lWvzh6y6i
	 V1dhyzMkG8BPDTk6cKW6ugLstsBAZsnLAAnWJGxnQem/ot/0sOUu6sN6ohGdXZZ1rPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796009052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W2FqaMzaGINgzjJOw7zufrrcqxjVM6pp3g9UOy5lEX8=;
	b=MLn+hma+NPoTeT/7bUwcN8dav24+gGT9NMkZ4OYEtwQpQHYa6MHZ08MSwaYYqyqtXoi/
	 xkX7oln0tMWJBLqo59m7AYUnmr+pbGCS33kfJiI8/fl3j3GKJNKPGXPU1/KI/LBNw+IoC
	 BlgcXDZ8M/nEFLpay25Om6dw49nvB2XK9o2FvK7fFTGC9Q/qoZsKt84Npg0HYZoJWFCIW
	 keh8fAh4HdQwhqIzvYqp+gULqavifNpC61CddnfnQ0Vjt7g4hIuNmIC/kgngyShGYbFid
	 6w+g6p99VJYmxYlT+Pa3BTozsDOJggYuCbDW6Jee13xw29Ikjd1RQJxYitjzn+c5Waw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SpFm+TUa;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0989A606A31C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 03:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0989A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SpFm+TUa
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cdb1199bfd8so4556268a12.1
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 19:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796009051; x=1796613851; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W2FqaMzaGINgzjJOw7zufrrcqxjVM6pp3g9UOy5lEX8=;
        b=SpFm+TUagjwa4Ql1KYl8Vx7af8A3XP3wSK0DJFyT7DD5iJ7yDdW3MyzTFSTe719YZn
         Uj1B/tVWNuin4OE4F7b4WJN0NYV6sv/GikIM/3DeSUSI+tDGj96tzB3BS7+pJSe7utYh
         cSzzENz2yKfAX1U29otEZm9gpYi5CMgNHhVydUem+P02uD8Psu7I5hGE6wJ8TdfVb/Z6
         rM0QgmVTD0LLjUUozf2EWS8qt6bmS0sXd4EqBNz+Hzz3rL1n7PyAGwnLmJDskAlt2j7v
         HlkhCYkpP6uWJhyOooFD4fN3IfAYlG7dAr2YiClxZXrZD60qj3EuPRiNNZIEy4J1Vk/b
         lKZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796009051; x=1796613851;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W2FqaMzaGINgzjJOw7zufrrcqxjVM6pp3g9UOy5lEX8=;
        b=kkwWDDfq1kIwcb6hflZWptjiE20QD05j+gy5nWEMcp++26y0oczov20Sp+fKY+kGEa
         WRTGdjAdIkL8b1+mHHt7nT59SDk54WrmaCOGbNZYf+ucchZ0hTPUVzpOHg2oGzPUf01/
         sJmYvlGWgf8ve2dQFiumhTr8aTDgckJ5pgT4Bz/cl2CoaBWVlu94edXsfSoRXZ3oRM3q
         JmmJ6PXn39MEpMrzlJP1wz6A2ABsjeETWa1ehg2uV7uYKL2zCTcIsot6Q+qEPqG/Px7p
         cPs8Gp2FwUEX5oMzcw6M0u1s5O48rSmQDWM0aXWNVOaddLCxItd3SoXS+NNS2kuW7rYi
         jmkw==
X-Forwarded-Encrypted: i=1; AL+hErF5WiWhL/zZNeFl7D34gxQE+uHKwNvVH6IxdgPfXAQi9mgHgsLF9YR8Mcf6LcM8iYMpkRxfJHOL+Xpf@vger.kernel.org
X-Gm-Message-State: APuU4Z9i0265LD8oJ/Ir6JolP4sM3vMd5SHm/HHBzg1Zi4IvbwzHXjHi
	tzVaiVEGyLg52T2G6hw8ParTrZswN8R9xy/gLXNSCDWhceX5DYcsYARl
X-Gm-Gg: AZFdTZeUreW/mXAEVNtCEdYPgm+uvOnEbYlZFOW2O8uI3ZadHhoZc4Fwz1xLmc7LHaD
	azQzr8HbmAhQX8rEdtljPZtZ+Dm+K6juRXIbqbtEUhNCrNgTMrWkGiCdgH9LKRx/F5OlRJwfAmT
	3wauEPXVz76g+JGD5v208Lhc3KHMfkz7A+7VklbWP/CxVS2eSgbpZNRDevvVTwfCFrJ97sKzBt/
	0eagkM0nsszibJmJ2RHjLoEwHgB/JxWCWfMWRLoVbzVh2HHeMWGnvtYCSUabGkZ/V9qqcuKwix5
	zxaj7leMOQuno8vGKAtlOdnWol3MnFTFZZyt7aRL1JWTeYRDuZECJl4mcBG84B/NtjbFLCnB3EQ
	lGmNBfcNWo6VfYOv5qGcQOFcWoauSWEOQ47dXKSlH7cCWsov2BdNsECJajVSgV+9LiDMVlGOSG6
	jbARjW6c6yi1YCuDhuN0mARaanCeWoxUV41gr3y/z69vpv09tk+z60fDj5OjpgeBE1LDveXQlIa
	KibYKm8OBTTsn7YYRO7u1YXV7OvA5FiEBmkXLaKMY1z22K8KmTUWMzXFz9+C1rkr4htezWR9Mgh
	c0WxLn/i7PLJDkH6yPe3lR0FlPu0HCmyvyXusWeYeM9fCr/r1MRTETPtjiPZbxkGu+DJENIRhAM
	9McLXTQhQ3gI=
X-Received: by 2002:a17:90b:4a48:b0:3ab:2d17:51c5 with SMTP id 98e67ed59e1d1-3b41c7b60b5mr29738962a91.6.1796009051375;
        Sun, 29 Nov 2026 19:24:11 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b409330ae8sm53207150a91.7.2026.11.29.19.24.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:24:11 -0800 (PST)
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
Subject: [PATCH RESEND v12 1/3] dt-bindings: i2c: nuvoton,ma35d1-i2c: Add MA35D1 I2C controller
Date: Mon, 30 Nov 2026 11:23:44 +0800
Message-Id: <20261130032346.1720769-2-zychennvt@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130032346.1720769-1-zychennvt@gmail.com>
References: <20261130032346.1720769-1-zychennvt@gmail.com>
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

