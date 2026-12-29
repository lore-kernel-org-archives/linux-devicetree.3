Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571186;
	b=DKQOEpdYbMewuc2E7ioOdv4Hoznu8oTAEXziZvAgbkwmdA9fjb5Obyj2mdMB8ddYTmZZ
	 y5nYDgGusCC31s08CtOIPnLFcUBhE7XjZW1FWnNjlkrRV2zw97tDTnmL+U+ZlJcEPajxI
	 vfbdy25cj5ZasosjEI+saT2DeuQGRrP2Q6aGO0G6+5weggxDAlwVVcioqfgLkSX9KBfQZ
	 IX0WiHnHUN3pPlkjk1iwD7ExNgjqIfugaf7F0Ns96wDhCqAgR0R/sRPunyYEB4FLtOfYz
	 Nx9Xy411FFN9khVff2mI4RMEjieOnyFbv/0F2ZA8nu7khIzRyVmfDezJkkHbGeriC+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QE6J5bgduTtX/3MOGSwx7ot5V1d8fJrecUgCI03yDVg=;
	b=o+kzRXytmKrSTZC2TDd1nkncJcWZ4BVPh4Syi8UasWGZRKqlg2iSwfhW19y0tcHRGElC
	 K3xZMHA2cxA/Lq3OdsYtGdCyjCxJI5cavZEUPUfJk53K8DmvTq0OxE6U4N0x6q5k/q4Er
	 MufbTkQkcSUwJzLIBpL2iSE1BxGFVW6EUsAee139NQda5R4wPhvWE+K4FmlVYfsZnfSaG
	 OUP41+KmiWWg3K52pj5PcvAPOwQnX6P9e+76rjdh6MusBmAnO1qxpqqjlzgwjAgttaQYf
	 a0EHLUNgQfZFUQbmvE9fseLHbHzw/FJQj0Cklc39n5dICLBAiC5AWeCTjyN2TPrj6zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osURJu0W;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00424606A335
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 19:06:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00424606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osURJu0W
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso43202805e9.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 11:06:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798571184; x=1799175984; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QE6J5bgduTtX/3MOGSwx7ot5V1d8fJrecUgCI03yDVg=;
        b=osURJu0WuoJwfTbgEHKzD2hq4Y5xyhKT4SeR6uo/6lfipoEEJn0dFFJNt80zSaWUJ/
         ozx6fY8a8JBLI0GW7ejLgLULR/Do4U7OBwxRkxOqzyGjKuIw378Smt10AqoXGhjSIYyW
         l9oGz4f0R7DGY9GOjQItcZY0eMcQOeKJfmXp7ez4xX0s+robE2Bpexoks/eGeMTmrN0E
         vXH46rQj/9GTJAj9V84yBRaxq253kj3ffKBQhZooTVCx5abj9FFk5bVNKzaOZV5VXZ99
         QUGWph7I5YkHglJFo47oBsMfnl7DeLg8FOjxPGR7qr0W6RfGajBOpSSme1xqbIlPEyzZ
         m/Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798571184; x=1799175984;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QE6J5bgduTtX/3MOGSwx7ot5V1d8fJrecUgCI03yDVg=;
        b=ItrEAFbAuB5kcBBth16Zot5Vr3Fxq1URD/TaTuROyJtTND40G31/5eNcnBHYhRQVY7
         ojdzn/FjWj3zNpV0lJ5Jxh5OghELvnvF1rPRCWjj3mi+bmHx3lN8OeJc7XFxXDJgWWZU
         DSRg3+Zm22McRw99W5PJnp7aimwedrNwb22lr/gKfiQ/Ik0yq3yUCrYCBgH/b+oZL/6T
         /nkytnDYsKHOhstqp76H+yww5/voZn+YQl6OEJ0coEBX7mt086B4NQ790YIUf8KNBw6S
         x/cwfFYmz17BrracPqZW8oN6wkdcU7I75LQP1d8jWs7QPxJfT2z2DizgCsgrYJw94/6H
         Vk6g==
X-Forwarded-Encrypted: i=1; AL+hErHW3Y3KRfCZQjyOTia24fPTgPF7Jue3tKCNpt7CWD8ZmcBwqY7M1KKZ+MWdumh9CWx8N36iTBmWrN4h@vger.kernel.org
X-Gm-Message-State: AB4q+uHFJaenI2cwBFzxxHc3c5H1mvNhqzLqpN7zI77ikSDupDkkoeHL
	+W8uWxtBfqhSLiU7VaEyYp8RqF4MZFF+n56enacHXJRqew1Ol2zAaoRCyMsDxl6A
X-Gm-Gg: AZFdTZdvJ56dmZJJxCPlSZ9pMgVwP/M04sV1kisSP3BdqplV++09zRhMbeQV+rxoJJQ
	cZUFVUNRd9HN8jEJdGjIgw1Q3Kx9jDUz+wuAXeXhSDjHW+svI46KLoYzgGZY54a5VnvggjYHeBR
	qMbi7OFpe4Ft/y7w6O4Yp5y1BX81DcwOrIzoNSAS4/rw+pDQNYXOjY84dQPKKEGBWEIG1erniF9
	5BrlwiB2qWZTrpro9ZZ3vm66sTYqfO68qql4AougedxFzSuMrZKjuYNyMQYcjsBORvdiW7seZfh
	zbmQiMmdEvR9dCbFdBwA04UEhkQPdn94fr8HrK4IuklWUL6Valb5HpUG/2vl6ILejKQs9LIXVgV
	cKyJQ6v5GmS2v4PT/Xa1Y0hCENPk5d7VOpAF3y8vCfBrOU0FG4Pc92ujFXzi33tBvqodyhgLIRc
	vaoHgoaH0KK7x9gTCPjJYkMlnmILHcxq/LLU2YkNaKNR51SVkNx2+al2Vb8IMPWIWjN66W/SzYS
	WsYQbrfvYNznmgMfql6N77/Ynu0PRj0DRoyaLNhwCLlxFdUDmNVWrnQbRFlek5O+1GvlDbyECAE
	/DQAnoJKfRWAYwiZasf3DiMw8esB+4U24GXa6A84PzudAZJLss/eE6LNs3hwbBgkU7dR5ODlFg/
	t8Nw5xHxWP46OH5VZn8lBudj7Ka8eZrI=
X-Received: by 2002:a05:600c:c107:b0:4bd:ceae:96c1 with SMTP id 5b1f17b1804b1-4bdcf85bcfamr304025285e9.3.1798571184275;
        Tue, 29 Dec 2026 11:06:24 -0800 (PST)
Received: from rillian-arch ([90.244.140.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm811904285e9.5.2026.12.29.11.06.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:06:23 -0800 (PST)
From: Rillian Grant <rillian.grant@gmail.com>
To: lee@kernel.org,
	pavel@kernel.org
Cc: griffin@kroah.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	koreev.r@gmail.com,
	rva333@protonmail.com,
	sakari.ailus@linux.intel.com,
	andriy.shevchenko@linux.intel.com,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Rillian Grant <rillian.grant@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 1/2] dt-bindings: leds: Document TI LM3643 dual LED flash driver
Date: Tue, 29 Dec 2026 19:05:48 +0000
Message-ID: <20261229190601.231571-2-rillian.grant@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229190601.231571-1-rillian.grant@gmail.com>
References: <20261229190601.231571-1-rillian.grant@gmail.com>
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

Document Texas Instruments LM3643 dual LED flash driver devicetree
bindings.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Rillian Grant <rillian.grant@gmail.com>
---
 .../devicetree/bindings/leds/ti,lm3643.yaml   | 143 ++++++++++++++++++
 1 file changed, 143 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/leds/ti,lm3643.yaml

diff --git a/Documentation/devicetree/bindings/leds/ti,lm3643.yaml b/Documentation/devicetree/bindings/leds/ti,lm3643.yaml
new file mode 100644
index 000000000000..63c5f09f3bd5
--- /dev/null
+++ b/Documentation/devicetree/bindings/leds/ti,lm3643.yaml
@@ -0,0 +1,143 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/leds/ti,lm3643.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Texas Instruments LM3643 1500mA dual LED Flash Driver
+
+maintainers:
+  - Rillian Grant <rillian.grant@gmail.com>
+
+description: |
+  The LM3643 is a dual LED flash driver utilizing a synchronous boost converter
+  to provide power to two current sources.
+
+  The dual high-side current sources can be tied together to provide flash
+  currents up to 1.5A through a single LED.
+
+  Datasheet: https://www.ti.com/lit/ds/symlink/lm3643.pdf
+
+properties:
+  compatible:
+    enum:
+      - ti,lm3643
+
+  reg:
+    maxItems: 1
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 0
+
+  enable-gpios:
+    description: GPIO connected to the HWEN pin.
+    maxItems: 1
+
+  flash-gpios:
+    description: GPIO connected to the STROBE pin.
+    maxItems: 1
+
+  vin-supply:
+    description: Supply connected to the IN line.
+
+patternProperties:
+  "^led@[0-1]$":
+    type: object
+    $ref: common.yaml#
+    unevaluatedProperties: false
+
+    properties:
+      reg:
+        description: Index of the LED.
+        maximum: 1
+
+      led-sources:
+        minItems: 1
+        maxItems: 2
+        items:
+          maximum: 1
+
+      flash-max-microamp:
+        description: |
+          Maximum flash current through this LED. Each high-side current source
+          can provide up to 1.5A. The maximum current the boost can deliver is
+          1.5A across both sources.
+
+          Valid values for an LED connected to one source:
+            10900 - 1500000, step by 11725 (rounded down)
+          Valid values for an LED connected to both sources:
+            21800 - 1500000, step by 23450 (rounded down)
+        minimum: 10900
+        maximum: 1500000
+
+      led-max-microamp:
+        description: |
+          Maximum torch current through this LED. In torch mode each high-side
+          current source can provide up to 179mA.
+
+          Valid values for an LED connected to one source:
+            977 - 179000, step by 1400 (rounded down)
+          Valid values for an LED connected to both sources:
+            1954 - 358000, step by 2800 (rounded down)
+        minimum: 977
+        maximum: 358000
+
+      flash-max-timeout-us:
+        description:
+          The chip supports timeouts from 10ms to 100ms in increments of 10ms
+          and from 100ms to 400ms in increments of 50ms. The provided value
+          will be rounded down to a supported value.
+        minimum: 10000
+        maximum: 400000
+
+    required:
+      - reg
+      - led-sources
+      - flash-max-microamp
+      - led-max-microamp
+      - flash-max-timeout-us
+
+required:
+  - compatible
+  - reg
+  - "#address-cells"
+  - "#size-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/leds/common.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        led-controller@63 {
+            compatible = "ti,lm3643";
+            reg = <0x63>;
+
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            enable-gpios = <&gpio 42 GPIO_ACTIVE_HIGH>;
+            flash-gpios = <&gpio 43 GPIO_ACTIVE_HIGH>;
+            vin-supply = <&vreg_flash>;
+
+            led@0 {
+                reg = <0>;
+                led-sources = <0>, <1>;
+
+                function = LED_FUNCTION_FLASH;
+                color = <LED_COLOR_ID_IR>;
+
+                flash-max-microamp = <750000>;
+                led-max-microamp = <180000>;
+                flash-max-timeout-us = <150000>;
+            };
+        };
+    };
-- 
2.98.0

