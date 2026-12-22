Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945942;
	b=AW8kusApGPH8EY4UpkGOuZUaLYSecDGHTHgEXGCk0dhtkDZRwE97/Su62yEkW7evPQV4
	 xLC9gd+7MUY297V49/wOlECCkN39/l3fE7+aW4lLGn3NFC+njM01gSyRopt7XeM0WXV76
	 cyd3f4/MA19o3UVmLrXiZbJRxcPIhTZcZ0ofeyV/qdXZSg6y/7f/hrYkyOvrxCh3i4jMU
	 5hr98XpVk2wwoAhmWbt4i+iCBk+d3JvbWERHMBzML7sT/RULef+iFTndVuJ8lGKHb7saS
	 pKWRoh0pwmre8FuFuAxhkENDjf19UOcxhzIUP85exON2YSAEMkVOq9t/ueXn5y1enFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=13Rm8xDMH4Hxi5Om2ZDHE4mriY0Yobph3OT8cn3McGM=;
	b=JHQYqgh/VDbqf5dyCAF0Xh8iYi1Hm0nn3J0pPvJ5yrGeeW9yjqF6Dm6tQkU31NR6S/BC
	 Akk8XNA+LhC8kKmG5O7ZG0K9OpF6vgWqgFgtsRezQCj7fN7/YOWDIqj6iEOwRq2WLLHBK
	 ahHw1PmbSdSHpRXgslFdksrK/7XjCKo9fMXeba/BPu65v3Nbt1HJirs8UDbgrHI7mxujS
	 gjwN+YzTBn43f2mP4wmYJ2M4YHfqzYnxdwwIeRXbxMueCqu1ChxcMT3n4kSlzlD9yYjWe
	 He1ZFWtf84N9EhIqGxHMa0ocgv7RHxKNXvuROJ+K9NKaOZc1ixnKcJuxBcdnyVD3KlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P+9yemus;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6831606A33E
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 13:25:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6831606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P+9yemus
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bb88bc379dso322025a91.3
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 05:25:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797945940; x=1798550740; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=13Rm8xDMH4Hxi5Om2ZDHE4mriY0Yobph3OT8cn3McGM=;
        b=P+9yemuswJXBfAXp4jQq61hUfIWyM5QtvoT6dd9LVz8+Eu1DEkX3dHwQ5wy8aQnrlV
         mL+hKc9kg568BJ8XwkYp2KZlnWOf2/35Xk4c6LlVOHW+TfNt7JlL+siDMDeUxOSYpQxT
         ijduvpPzrIWhtM3FcfsFPLSzW8D2R+U9DgNCbTHMxvxqRU04V2jQgeScGGP9mTvcVRih
         7qsicW8XgMemg9QnZ8b+a/Uf62KRpB9cR1KOETA4uF2i+7pXd41LSDDgffjHj5RulObT
         wcEoggb+7nqc0mivnCwRoVvJP0p15hdv/Kk1i1yfRbTNuj0a4MvvymDIV787yZP1X1WK
         1A/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797945940; x=1798550740;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=13Rm8xDMH4Hxi5Om2ZDHE4mriY0Yobph3OT8cn3McGM=;
        b=hD38wf9u30WjnBoqRK7IplZMiBv4aVxeY82Wi+3zcD0nbv3IfP+kUtOYj0lS0/tSqY
         GLfjuGNGukvjOXI6kgXTw9OQN1t3x6eTX8hrGTtGLsifxxMxKR00Hb3V9LRsyMXFf6JU
         C7tG03ri+FaoThqrxzgKKMzOfsY9OaPYd22RYihWff4jRaUK3Pcln6vQ3HlyqI238/nr
         jjBJ2An+c9wTqWRH0CBTc9tEWqqZA7LbVKvck1O0MFRGXrZD7nKAscZMmDnNuKrDyHeZ
         VXsauvj3mZARf2fZmDf7sibGauy0UVW0NBAme+kLjQWnj4xeOxa2v+z6OXamauVCtvwg
         Ms+A==
X-Forwarded-Encrypted: i=1; AL+hErGeXXSclYYmD2dRuNgIwZKotng8ag+eWIiRT4TqVFIquvgedtZ9SEiUfDLBHUgmA2IRnEpePoSd6GhI@vger.kernel.org
X-Gm-Message-State: AB4q+uGflmuhq2Zx5q3JVUBpLC5StczjmttnfjR82rK5gAOLB+jvlPsi
	rnr/Fw4NCxzGbXeiawNnhNi8JQQGoF51SnGV4s4eobnG/7k1Ic3N8vcVqqoiShPlncSbNg==
X-Gm-Gg: AZFdTZc/QlA9P5/Zf7Id578uwpeqiSt5rVsvqFjyuPznYOpD98RZw13ya55nwONsKgp
	iCdC/e22wD8KXy9rMoESjzqCmIMTgnNzvmvilJ/dgOldpydzxt6BszeYN03m8t91ouhfwwkyJXw
	UaxL+meg2aKIw5IA0KN4OBm8OO1KK+pE8OWq3lh0F+N2hv+5juDpCs6OwN7Yf0Shi2ae4EIsuIW
	5domOi6BjSm4pDItxn2fP5JJyLhXfVdMDnqqw2HchMfSeA8Fe1ZgpzkGC5btvvdrmxmGo7WmGaT
	SqxP1+1jMzAbWYcthIuGc+LMRuMdZdd9AMrs1MiR6h8fsytAJxGMLl/muxG+gFMZGkswYO5QCb9
	LmcnEbUHXQXESQW+U1RH6QnUh4pGJVUTu9ZNI6kTIaxPYpiIaUVEFGEnJW1I3xTTaQEvrypEyhN
	7Nt2Mzw17nkchmpxJS1S9hufA8nUzTKjztcQIn/thcyVlmzqtMpBspzsPBMWw5ZgKAMjD2/7Uor
	+TMUBWKr7sIsLvHrXtqu6mXHO5vMKTjNDW2Y/2nUqoYW1G62/gSsYh2QVZmnCmZisaCn5+sQc39
	fvP7R2+1fIB1Ygm69TKOMehb1PlkPVAoNtCHeB8Odxdfc63Qn982fi8mTB4SzTXpMyb0uh/XtQJ
	dZR787QzdVPYxsu1k16rihM877oWdo7dO33vGPYTfLo5pwHL2DTwomCOvd/ZkHjUVmPe70kS1l5
	YX
X-Received: by 2002:a17:90b:1c09:b0:3b9:be5e:2bf with SMTP id 98e67ed59e1d1-3bbbb0e8995mr1835853a91.10.1797945939144;
        Tue, 22 Dec 2026 05:25:39 -0800 (PST)
Received: from arch.localdomain (ec2-18-166-215-70.ap-east-1.compute.amazonaws.com. [18.166.215.70])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm9091501a91.3.2026.12.22.05.25.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:25:38 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lucca Fachinetti <luccafachinetti@gmail.com>,
	Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Subject: [PATCH v2 1/2] dt-bindings: leds: issi,is31fl32xx: convert to DT schema
Date: Tue, 22 Dec 2026 21:25:05 +0800
Message-ID: <20261222132506.337248-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222132506.337248-1-jerrysteve1101@gmail.com>
References: <20261222132506.337248-1-jerrysteve1101@gmail.com>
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

Convert the IS31FL32xx/SN32xx LED controller binding from text to DT
schema format.

The LED child nodes now reference common.yaml, the product links are
updated to the individual chip datasheets, and per-chip constraints are
added for the maximum LED channel number. The example is updated to use
color and function instead of the deprecated label property.

Co-developed-by: Lucca Fachinetti <luccafachinetti@gmail.com>
Signed-off-by: Lucca Fachinetti <luccafachinetti@gmail.com>
Co-developed-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Signed-off-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 .../bindings/leds/issi,is31fl32xx.yaml        | 167 ++++++++++++++++++
 .../bindings/leds/leds-is31fl32xx.txt         |  54 ------
 2 files changed, 167 insertions(+), 54 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml
 delete mode 100644 Documentation/devicetree/bindings/leds/leds-is31fl32xx.txt

diff --git a/Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml b/Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml
new file mode 100644
index 000000000000..79b3f73c84e1
--- /dev/null
+++ b/Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml
@@ -0,0 +1,167 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/leds/issi,is31fl32xx.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: IS31FL32xx and Si-En SN32xx LED controller
+
+maintainers:
+  - Lucca Fachinetti <luccafachinetti@gmail.com>
+  - Pavel Machek <pavel@ucw.cz>
+  - Jun Yan <jerrysteve1101@gmail.com>
+
+description: |
+  The IS31FL32xx/SN32xx family of LED drivers are I2C devices with multiple
+  constant-current channels with independent PWM control. Most variants
+  provide 256-level (8-bit) PWM control, while the IS31FL3293 provides
+  4096-level (12-bit) PWM control.
+  Each LED is represented as a sub-node of the device.
+
+  For more product information please see the links below:
+    https://www.lumissil.com/assets/pdf/core/IS31FL3206_DS.pdf
+    https://www.lumissil.com/assets/pdf/core/IS31FL3216_DS.pdf
+    https://www.lumissil.com/assets/pdf/core/IS31FL3218_DS.pdf
+    https://www.lumissil.com/assets/pdf/core/IS31FL3235_DS.pdf
+    https://www.lumissil.com/assets/pdf/core/IS31FL3236_DS.pdf
+    https://www.lumissil.com/assets/pdf/core/IS31FL3293_DS.pdf
+
+properties:
+  compatible:
+    enum:
+      - issi,is31fl3206
+      - issi,is31fl3216
+      - issi,is31fl3218
+      - issi,is31fl3235
+      - issi,is31fl3236
+      - issi,is31fl3293
+      - si-en,sn3216
+      - si-en,sn3218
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
+patternProperties:
+  "^led@([1-9a-f]|1[0-9a-f]|2[0-4])$":
+    type: object
+    $ref: common.yaml#
+    unevaluatedProperties: false
+
+    properties:
+      reg:
+        description:
+          LED channel number (1..N)
+        minimum: 1
+        maximum: 36
+
+    required:
+      - reg
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - issi,is31fl3293
+    then:
+      patternProperties:
+        "^led@":
+          properties:
+            reg:
+              maximum: 3
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - issi,is31fl3206
+    then:
+      patternProperties:
+        "^led@":
+          properties:
+            reg:
+              maximum: 12
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - issi,is31fl3216
+              - si-en,sn3216
+    then:
+      patternProperties:
+        "^led@":
+          properties:
+            reg:
+              maximum: 16
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - issi,is31fl3218
+              - si-en,sn3218
+    then:
+      patternProperties:
+        "^led@":
+          properties:
+            reg:
+              maximum: 18
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - issi,is31fl3235
+    then:
+      patternProperties:
+        "^led@":
+          properties:
+            reg:
+              maximum: 28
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
+    #include <dt-bindings/leds/common.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        led-controller@3c {
+            compatible = "issi,is31fl3236";
+            reg = <0x3c>;
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            led@1 {
+                reg = <1>;
+                color = <LED_COLOR_ID_RED>;
+                function = LED_FUNCTION_STATUS;
+            };
+
+            led@5 {
+                reg = <5>;
+                color = <LED_COLOR_ID_GREEN>;
+                function = LED_FUNCTION_POWER;
+                linux,default-trigger = "default-on";
+            };
+        };
+    };
+...
+
diff --git a/Documentation/devicetree/bindings/leds/leds-is31fl32xx.txt b/Documentation/devicetree/bindings/leds/leds-is31fl32xx.txt
deleted file mode 100644
index 06f85a1c6aaf..000000000000
--- a/Documentation/devicetree/bindings/leds/leds-is31fl32xx.txt
+++ /dev/null
@@ -1,54 +0,0 @@
-Binding for ISSI IS31FL32xx and Si-En SN32xx LED Drivers
-
-The IS31FL32xx/SN32xx family of LED drivers are I2C devices with multiple
-constant-current channels, each with independent 256-level PWM control.
-Each LED is represented as a sub-node of the device.
-
-Required properties:
-- compatible: one of
-	issi,is31fl3236
-	issi,is31fl3235
-	issi,is31fl3218
-	issi,is31fl3216
-	issi,is31fl3293
-	issi,is31fl3206
-	si-en,sn3218
-	si-en,sn3216
-- reg: I2C slave address
-- address-cells : must be 1
-- size-cells : must be 0
-
-LED sub-node properties:
-- reg : LED channel number (1..N)
-- label :  (optional)
-  see Documentation/devicetree/bindings/leds/common.txt
-- linux,default-trigger :  (optional)
-  see Documentation/devicetree/bindings/leds/common.txt
-
-
-Example:
-
-is31fl3236: led-controller@3c {
-	compatible = "issi,is31fl3236";
-	reg = <0x3c>;
-	#address-cells = <1>;
-	#size-cells = <0>;
-
-	led@1 {
-		reg = <1>;
-		label = "EB:blue:usr0";
-	};
-	led@2 {
-		reg = <2>;
-		label = "EB:blue:usr1";
-	};
-	...
-	led@36 {
-		reg = <36>;
-		label = "EB:blue:usr35";
-	};
-};
-
-For more product information please see the links below:
-http://www.issi.com/US/product-analog-fxled-driver.shtml
-http://www.si-en.com/product.asp?parentid=890
-- 
2.56.1

