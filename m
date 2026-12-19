Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674197;
	b=O2ElR7FGdjmzzk/hctPZXR84+zCBFw+uSRkKzyeAjb5+33W/jdFw7os/WG9ihYvJ73QE
	 QT1Cng6WIQ6iwTT0BbL7uKlLLXxPrKKXMZgI457XyIJdiCtEfaAEJgQgB82+OkyKDHzOE
	 QnHPW7AwJHQLlHuAySIkNt0tVfiD5HMWX3cKsoO0ZIMBFs3nhvgB2D65YvI5QXPbBZqfI
	 O/bLLUEQzpy5bujqqlFwRsDvBdf9GgIsS5kb2QYORIlOfMSd+mMYApVPxY/rds07Lh2vx
	 WJx2w4mKZqaOHvPIHze0JWqMwFOQrp80xcEBUuym2lvhhu5U+6ZJJQWNG0a3YkF8HCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=13Rm8xDMH4Hxi5Om2ZDHE4mriY0Yobph3OT8cn3McGM=;
	b=xOxH9ZiSGUzIJxhHwrqNz/dyXHh/WINnSMTSpoRAqFoF5sBP32AOyYG8VKHL/czHINx7
	 T0Ja74Kyd70nxIll+GpUhUrUWx85jU6XqmdvjqjaL4qR1d9W5tVYR8ovYIc3cw48BIKMZ
	 rWZwV2Z9dYRAF13w8DUOuVyS6sFJU8098dan4ElWMM3PiA1cn1EHEX6gn0FUsMniRbSbO
	 jEBXYJ/oRZwQTlFlyNn4bleU1qK9Og68KUsJtpgvnAjBvuHfiFGLg8oPSx16Hlq/mpp+r
	 23RrWpoGc5a/KxJly6bxyT9n4S4Y1SqJyNlf2qnloKOoDJnShFYDEmSAPvwC/Hx3cRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H0jLucFl;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DFC8606A331
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 09:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DFC8606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H0jLucFl
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f53bb01f69so15879335ad.0
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:56:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797674196; x=1798278996; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=13Rm8xDMH4Hxi5Om2ZDHE4mriY0Yobph3OT8cn3McGM=;
        b=H0jLucFlL0c/CECE9BvQLEw41Oj+Nj6dajKR7DTAAbscL4IpZHOI9+1vS9k33crqci
         ZK9S0N6flKtTOI11OxQEPQv6f4t7CZhK+BUwiPt84Bb/ZODdg8uDbPlh8aKz6dSLx1KZ
         nPF/uenjaT6jKj28AEBL1q6DX5mTlydcF33KKBR/ZNSl+63fqVhfNlcapMrioSDu3e52
         BWW/MaNoShmyMvMn1Q8E8lFBMW/lS3rls35cWEGH2AzjtyhROYWXKtvOE7NcvQEsWQGn
         V6fYJOXuc8gJTPI3twvVAq/Jtx1VHAXNgVa6loPJK/TBrq9UPOm9e5Cn/Bj+RXibqjiH
         73Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797674196; x=1798278996;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=13Rm8xDMH4Hxi5Om2ZDHE4mriY0Yobph3OT8cn3McGM=;
        b=KzowpWZd2DZafuFZD7KT4/dstAUI7fAXmpuHKBOCDA7PbTjI+8chlIMpTja8gVZkq8
         RNpwHDMLXsWBNwb2DwFNX0eUO0kab/TrTK6NiNjKNsuTdTdtqKmO29xrXg112E7Sbf0U
         kIBWHa+N1mNC88U4wxFMx3hp3VDeKXYwpVHySk6iMC1bkXx4MWXaI7r6fo1TBygVigbb
         2kcnvrt8fqcI8Cv68879YQicmrCkc0Sylgi6TKGAU2dqp2r32Jk5n07Wf2x9zd9U4MBA
         iKxn5YCtv3x5Dnk04/opU3eMIHGvsVjYg50AbOEeWYPVdEz807hAQCxdbZ60vF0YZpP4
         if3g==
X-Forwarded-Encrypted: i=1; AL+hErGMUL6vvro+O0XQDr/UcuEFDHeppwtWcrIzVO3onvgDcllAT5qkV5e335zjVvp8RTL3EiZZ/fnFd5xm@vger.kernel.org
X-Gm-Message-State: AB4q+uG4l+kuMWWcgxrv9fCoDXIA0fy82Wh40ir8KvU+pRGSuXwf1xWR
	N9/B9WhrInfYo78I4uDaOY/dP52VySHsaZwgV+amr2dOA4u7NojwoMjs
X-Gm-Gg: AZFdTZfhY2uZZw0zQ2ibA1OGgVX4WPk2QPj75PrwAcZnz4iEAYCODSqj8dJ2tNYx6xm
	5aJWVhLw5mA+EagZTqDhBjtR8mrHSPuMbHHBgUWNMFrLxZBgIkVta5VgOHrbao7xAFv0HaWJ1aj
	SENE3JK3nl7SSgTcc38FIoaQGg8uPngz7RVJRt0XQQ5u4avwotZwrRwr3C9o3fWCuWNoIN/cG3X
	4gqUVGUayHXM8YYT12dNuImAVqgqlVwzPP8hxXkqqDsxcwOXF61VMSglngT72orZurnkCuEwKSX
	spTwPXPxAKEW2jz/n4+Q8SWRk6Gd8qG9KcVKcD5Ji6MK4OKHKDwnJJ5HtP3SS/hdNdssezrYmRF
	6oIbvBA4xf1YPTfTPeX4ye1hPEJ/7i9pyyC7Bm0BQ2ZNSD84pw5HcdnQqW/3dDDOKGHngoHKcWi
	PbZynISZnmpXXdLvb7T9ngUc5K3uUjR8DFp6nw82D9nv8G8vz3DCQhrU+9zcgfqkyTlh8q7YGlP
	FxfBphylIphPsx1pPHLuKkduSudfCc+l9m4T95jph/t/PW+wDznhts3wPhlwxEB25BhoStba54r
	m5aKLldRuNffwwrCtDdB7JV8amciwJ0A2jxcd/pNsvf3lZH0sec67tzGTt2gmEewn/lGA6vcNN6
	5KJ/iV+Oj49gsokC+U2SOuL3z1jO7jzeMYHHoQKnuTasAEdf2kkoe1fGzfMcXy4p0V4mn2ggEd3
	w=
X-Received: by 2002:a17:903:2351:b0:2d6:f6ba:263d with SMTP id d9443c01a7336-2f58f946a0emr9799325ad.7.1797674195743;
        Sat, 19 Dec 2026 01:56:35 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21245fsm8357745ad.26.2026.12.19.01.56.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:56:35 -0800 (PST)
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
Subject: [PATCH 1/2] dt-bindings: leds: issi,is31fl32xx: convert the binding to yaml
Date: Sat, 19 Dec 2026 17:56:21 +0800
Message-ID: <20261219095622.112833-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219095622.112833-1-jerrysteve1101@gmail.com>
References: <20261219095622.112833-1-jerrysteve1101@gmail.com>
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

