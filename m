Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364389;
	b=gv1kFnRDJsKn6CLzEXuXytwCC6vvfCin/rofcwfTfDKapKtpuep8JKBkM31TLaDXnxAT
	 oS6DkXSsUr18bgvOtAFxdpzUcnOzvyQvdvUyA5dLRe8gccOtDaRVSebbDve2QDT/lLuec
	 alyB3cw4UHoKKbIbV2wNRed/YCAFhmDxaN6e8MkbueEY6GUg+Iv7SamftVvNlLyi1oHiz
	 //rsKo9mR+CKREBOHqJZySmtf69zKR7QBxTkNLWvvvvYu1LvWR+LWzZQfSpgmzonzVObJ
	 TMqUSQZHN8ONCtaNCtm01yNeJSNf1jgUCE26LUC6rg0eh59M3G00z9U8/UPjwRL2cTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o49Az/X7nnRMbCTvuIgrTpIjxf+w39CY1NNO3CjBfDA=;
	b=Pj0C7HwrU/Ab5mSzS1KBp4qlCllFl21aaBkDHSRAvIfMFFdj9cpR/2j6OQ8fEQy+xz5Z
	 Cw1kWgytyd7/h+n19oHoIzJb/cQfs9OGX9FQ/j/IiOdOEYkeXAKfPz69C3jUfIIePN2sO
	 /5KJ1+5/DxRw8FskYixCQ6jRHJsLOYAirtNklYlXNdRKWzkos+BvPnrDa6RCF1skXEyZu
	 +Cd5CRkwxdtHcyB+Uu5/Zr/Og6gzGzhPBC7Hl3YtvCi5n6BwPOOHdeEoWyNJeyjkBnXK/
	 YaXP1S+O0DcWE4yCaXMAJm7pCXzPADfr6Xe2YK/QSUOGl7I3rmxCv8Y0jC6Zyfrfeyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K+CSUroV;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B275606A336
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 06:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B275606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K+CSUroV
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c3369bdbd4so286621e87.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 22:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364387; x=1796969187; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o49Az/X7nnRMbCTvuIgrTpIjxf+w39CY1NNO3CjBfDA=;
        b=K+CSUroV5l9v2puknTQt4w8pbFtMPmR9kj5WbIxT5iiwGQCmrGOnIUaZV5MsJWh0AX
         EZGcdte8I2W5euDLvRFWk3VhB3RrrPqk1UVDjNFoVqsVfWfuIUOiGqV9VJ++bE9rMJ7Z
         K8869jpPrOhI3n3NEI1RfxhGXdYOTZVaWJAG9KCHC9jybxvew6/m5l1CR2HV/v9V31P9
         wRRRqWI9zRnMtSjtGBvzzsGiAKohs5w0gk1qA9mO4G4L09hPHV4bGr6WqjHy749rDYxt
         tnnOel+Yj0zT4fNBgMb2en/iUtP8MBJSHKLAcrIzSPlFaBZ5JMSu1GbiGIhxp9dD/HWE
         /OvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364387; x=1796969187;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o49Az/X7nnRMbCTvuIgrTpIjxf+w39CY1NNO3CjBfDA=;
        b=rSpVofb8Lc0SBL7mO1XeFFci/VvMfqfkl23moHvcmV/qZMFTgICMJmt9JZOVmP6GIk
         3BFza/b/yCJ+pbfr1pFy1DE88IoNVXxfuS1T83BP9DfTFptIVvrjjbCLKoKHWoMzgnNp
         UAaa98825wg1sAT1H8e/+4XDGZJ7benPDiCPfCI7Y7RcrKKFtSZBzyVdYtg28x30EWzf
         m+iLh0VDHxk15Ryuwf+cdGWODIVTx/HzyF2WcUtcfaGsp6AC4gNH2YClxKjFM610qXv+
         9VFVvh3hDHTtqQkKMOD8R6wySK5/fa21HAwWblpdxm8zZJIImvJzfPVJoQ01XklEauQF
         IlXA==
X-Forwarded-Encrypted: i=1; AL+hErE16mgFL8llAwDfe3pllABRkYEC9UnZUHs/q3KS/nlC/el7kOPw9psK1bk4FIpOcJcGYsUHdOyKEk/9@vger.kernel.org
X-Gm-Message-State: APuU4Z+cUC8LFCQVq6cQjrkGq6w6At8GWX7IP1fRQM3FOQIXJrJsNKS7
	cGF5TH/89injDGVHydsVLT8qWHxADHdJ4Bf1+Hqfg25UAIVz7s8uB4Jw
X-Gm-Gg: AZFdTZcYCojgS5jTgbrgLJ8DVcBJamLGFGOrbFa8QHHCaUhwbULNBpUFjVCJaog4pwu
	c6BCf0t45H7HhaO6VU5/KDAVVCY8Fc4KRzZiYJmkAnSFEadeKsGARUwuugZF4zjSio+Z5q8FLs5
	gtH0c+P8UfJLi05je2RxCDEwSfkZF5arS1KkKqBBZXWdUyM03+8lT2A85wDdiBAmLOSfZwh3JTh
	t/9u1YVLciUL/+PBjxmrBK1wcA3ECt1EdqsxYYOv4c+FJwp4FB6LY4MzRH4BSw4vAgHlpkicG7g
	h41Cm3NV5V5Ig+nIhjiUdRGXmAXIFhgeFgb/mhdJV/9RY0Mkh/E6Or2G54hjwGa8xazPUKVgIQs
	IbXnXyUYkIWbhmxEUWgM5KKwi1xVDgd/e9iQbzCGZv7nKPM6pSp4C51W32hSfVDK4wqmCjMGjnH
	/qSfZwZ/yuL0dRV8KdyLaPl0R4OAIJmZV91ml9rQ7YoFaUZ/4DNEQ1gq8Y0j4tz+TR/9IL/QrW5
	g4t7AAMenItw4NSRX1X2leFCfi2avzY6HbctVwDy7K/c0msZbnIJ2aKdcXgEOjoaVehmc/+krZi
	8Mq9iDKtHo1p5Pxn1DE5BAFAJIE/Ns1cLs05xUybmK9fjJIjuvPR4wl/8naVgIDDW5jhMBiuaeC
	zsASlY07GDw==
X-Received: by 2002:a05:6512:b0b:b0:5c0:d7c:7a1 with SMTP id 2adb3069b0e04-5c386168e53mr234768e87.25.1796364387464;
        Thu, 03 Dec 2026 22:06:27 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa35a4sm340857e87.69.2026.12.03.22.06.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:06:26 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Daniel Thompson <danielt@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v8 1/4] dt-bindings: leds: Document Skyworks AAT2870
Date: Fri,  4 Dec 2026 08:06:02 +0200
Message-ID: <20261204060605.20688-2-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204060605.20688-1-clamor95@gmail.com>
References: <20261204060605.20688-1-clamor95@gmail.com>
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

Document Skyworks AAT2870 LED Backlight Driver and Multiple LDO Lighting
Management Unit.

Reviewed-by: Daniel Thompson (RISCstar) <danielt@kernel.org> # for backlight
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../bindings/leds/skyworks,aat2870.yaml       | 124 ++++++++++++++++++
 1 file changed, 124 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml

diff --git a/Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml b/Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml
new file mode 100644
index 0000000000000..3f3f3058af52d
--- /dev/null
+++ b/Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml
@@ -0,0 +1,124 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/leds/skyworks,aat2870.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: AAT2870 LED Backlight Driver and Multiple LDO Lighting Management Unit
+
+maintainers:
+  - Svyatoslav Ryhel <clamor95@gmail.com>
+
+properties:
+  compatible:
+    const: skyworks,aat2870
+
+  reg:
+    maxItems: 1
+
+  enable-gpios:
+    description: GPIO connected to EN pin.
+    maxItems: 1
+
+  vin-supply:
+    description: Regulator providing power to the "IN" pin.
+
+  backlight:
+    $ref: /schemas/leds/backlight/common.yaml#
+    unevaluatedProperties: false
+
+    properties:
+      compatible:
+        const: skyworks,aat2870-backlight
+
+      led-max-microamp:
+        minimum: 450
+        maximum: 27900
+        default: 27900
+
+      skyworks,channels:
+        description: layout of active channels, where each bit represents
+          one of 8 channels.
+        $ref: /schemas/types.yaml#/definitions/uint8
+        default: 0xff
+
+    required:
+      - compatible
+
+  regulators:
+    type: object
+    additionalProperties: false
+
+    properties:
+      compatible:
+        const: skyworks,aat2870-regulator
+
+      in-ldo-supply:
+        description: Phandle to parent supply of regulators populated under
+          regulators node. They all share same parent.
+
+    patternProperties:
+      "^ldo-(a|b|c|d)$":
+        $ref: /schemas/regulator/regulator.yaml#
+        unevaluatedProperties: false
+
+    required:
+      - compatible
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        led-controller@60 {
+            compatible = "skyworks,aat2870";
+            reg = <0x60>;
+
+            enable-gpios = <&gpio 139 GPIO_ACTIVE_HIGH>;
+            vin-supply = <&vdd_3v3_vbat>;
+
+            backlight {
+                compatible = "skyworks,aat2870-backlight";
+
+                skyworks,channels = /bits/ 8 <0xff>;
+                led-max-microamp = <27900>;
+            };
+
+            regulators {
+                compatible = "skyworks,aat2870-regulator";
+
+                in-ldo-supply = <&vdd_3v3_vbat>;
+
+                ldo-a {
+                    regulator-min-microvolt = <1200000>;
+                    regulator-max-microvolt = <1200000>;
+                };
+
+                ldo-b {
+                    regulator-min-microvolt = <3300000>;
+                    regulator-max-microvolt = <3300000>;
+                    regulator-always-on;
+                };
+
+                ldo-c {
+                    regulator-min-microvolt = <1800000>;
+                    regulator-max-microvolt = <3300000>;
+                    regulator-boot-on;
+                };
+
+                ldo-d {
+                    regulator-min-microvolt = <2700000>;
+                    regulator-max-microvolt = <2800000>;
+                };
+            };
+        };
+    };
-- 
2.53.0

