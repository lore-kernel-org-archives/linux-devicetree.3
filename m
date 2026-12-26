Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273525;
	b=gv7xXItrePW0HFm3SUD6n2ma0NvZyeWq3ZIJlu7i9CulSmUprcymnxsKzhRr5EqTgrDn
	 tHXJx248aJwUZ4ILNRa9V44wxWtt7947kIAmlfM3smTssVwmS+/Dj91NpHMiR0vyMUeJ1
	 dJrQQl0O54/kCxgPxVlwMyewl4pHKDEKAa/o50N2Sv7iqJKRU/4SlF6WZXuzYbtJLZ5K0
	 GVnsLR7Oo1f+Mq1FcmoMHVMWMxL4KBR40+auNoX752qse4OVJfozp0Bhw00PydMq3y7CA
	 HJYQlrat3S8hn0HNkvkIe/iDUo+lPjSmXExbtwrwBT+iqCoN2q+KqvRQyXXTd7sxJlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=T+oFnYa2hcnV+LbzHdLZGetBH4GcY8DPVdcez2cTkmo=;
	b=JNqEB6dfk8JXTFkMRzVkNm6y0Wnn2OPptj4gfm80vq1ZojawpafihIpsO/T2Z3dU2mzV
	 dvmR8G8r6n/lWKQivte74rm4733xi7q6x2wRD6bMeoTntNnasmSrkwf0MYYw7P3Kgfusi
	 RZO76cBRttpgLKm7EROvrSI5vvq/AsKxMy5uKcIHj/OxEwPGbQzUE8hdr33206E8iCyN5
	 DCGhQZkBdiL6KUEYBLMsVv7rDwtkm7U6kSZ96ut4HnlWtk3LubuRcs2t73Ljglbd5oUfe
	 oxqdeG8PV1AMZ2qUrN+RSZ/ehC1Z9Pta1JFGqhfuceALJR8MqkMlcsX3E7iQ0g2tXBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZV5k0jmH;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 476C6606A33C
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 08:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 476C6606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZV5k0jmH
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c566b9e2899so633791766b.0
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 00:25:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273524; x=1798878324; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T+oFnYa2hcnV+LbzHdLZGetBH4GcY8DPVdcez2cTkmo=;
        b=ZV5k0jmHc6OcPGPBMqTilrmfb6wXAOGB2oUJctcOD2B/G/5pfS7lAhWPZWxPxfwOvq
         /r+NxZz/gRFbjB8/xAyq4JPPbobfRz1VBnBkAUxset9CiV0NQNOWlGlmrd+uoXHbW8+g
         XeEL7OcdSPvCkwuTYpYzbU//FIH1cW5z/MXS0vux5V68J97t0vVXUFd67ktOyDAJwGrY
         50J/k+2TH+XvXHpgHntHFpIUJA6ISqslj1awOdmtkkGZolYkUIG6nR2Yxq7KvXJvNje+
         mbVeGlGesaHG3IrsfayNYpnXom5LxOmLOm7PobVhWYBO4wSMsKKxEebqy3M/DIjq14Zq
         3ogw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273524; x=1798878324;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T+oFnYa2hcnV+LbzHdLZGetBH4GcY8DPVdcez2cTkmo=;
        b=exq/xtHsET62RoPR+es1T99AFEJLN9NNN70W2c50OJRxiNIktJV9nqPJ2/bWSIeYhZ
         eAx7nK/jS5a8RCnlUzlcH+TbF/CyEHgBxlVhq7e/rc4XE49itzlBge29j2Xd2NmH6I5A
         0QQbqwJavFa67wEQjcuumzQJm0IcEw/StWZC2pF5MvpWfzua1JtdxOak0mNf/W5FF057
         HnFGmwqGbyWlApQ7PnQt2AJY93aUiTvVLXUlERDRKPukCeiRowujwIMcEn02ppNtyHmF
         DmAJD/HPKuN1c/5j9VKv/05ArtCqFykM8wJM6N9ISGX4ODvERv1SsEM/lh/GMFe79eVe
         aTEA==
X-Forwarded-Encrypted: i=1; AL+hErF/LQyW+Sa7GbDAYZ4zmPtQiPPfVgZEdQnBVHtxnj/JtwozQ4M1jrO4ElQBWwYhfc3fccyJB8wJhp5m@vger.kernel.org
X-Gm-Message-State: AB4q+uGqIi4LCMV/DzZGsl21BMA2H2pH8dgSMTJZPUsBFkTV83k/x/I/
	aZdabgUeO1K64Jje5jNK/MClubpYZbMK1nSqYISFkH6pYddVWK16JczYphN4FFaAoG4=
X-Gm-Gg: AZFdTZefXasSHx6LhnPF1q90b7AaPpkmSPb+vHtDzUtu3NZDLAylmCRilJysO71qTZs
	uuObSdt8YX3hngKMlNh33j6LriQveh+n1pextpf4R8/sQ9FMy9ynLF259w8DZmaMQ/RLe6TZ1nn
	GovVPYJCPsCrPmVL682oJpCLJSFfTL8eARxquak0VqzchX7ji7NNkUEzbPe4Ku47qFKh9irxCwC
	ffpiH3Hv22FbeUsbtVlvIJ7nWX4bwnaPmn/Ra9jpojxiIc1yTuYJHeUmDt8K+tdRJPivmwuXDfs
	1m0Du77TKRXfaKkDMcM5nLcFG7Tyzy4Gp9gLqK1NsllxS9NUTYe0qeIwt/eVkFRe816MJGBlAzD
	OUQLKSIjOVekBrJ4hvZ9/n0I7FyVBNqqIEKvEMoNwUovNCnJWfJa9RLzA5fCAKEDvWD/pCU6Rvd
	yvLipLhIXkb0tHtZiZerMPLRL9EwMS+TCMHIY2qAp//ZCbLb4CefpfAdhYxViydOUBz2OAjKHV9
	/Hxma6f/0v07umPNAfC7b4wd/aEwOTYOWApj4ZVmX7h51ya4AmGn1SLvccY1o2+lGzoutg0mfwV
	K/SwBqkifRaeaDEFQgy+rKdan/icZEHR/xUiiF3aTfZd+AyLM+IceVR/1qgzesUh/A14VnZpAh0
	+QBIrqa/mS3gR9FCDNNNSKy9wUw1G9eNU+siQfJU28zLp+pd2KDJmnkCYqicv
X-Received: by 2002:a17:906:478c:b0:c4d:4e5f:b138 with SMTP id a640c23a62f3a-c59ea818facmr874835366b.20.1798273523685;
        Sat, 26 Dec 2026 00:25:23 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ddd0sm579293966b.71.2026.12.26.00.25.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:25:22 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:25:11 +0000
Subject: [PATCH v9 2/3] dt-bindings: soc: samsung: exynos-pmu: split out
 google,gs101-pmu
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-b4-gs101-pmu-bindings-v9-2-838d7d490cd5@linaro.org>
References: <20261226-b4-gs101-pmu-bindings-v9-0-838d7d490cd5@linaro.org>
In-Reply-To: <20261226-b4-gs101-pmu-bindings-v9-0-838d7d490cd5@linaro.org>
To: Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, Ulf Hansson <ulfh@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

The google,gs101-pmu binding is going to acquire additional (pattern)
properties that do not apply to other PMUs supported by exynos-pmu.yaml.

Split google,gs101-pmu, along with its google,pmu-intr-gen-syscon and
reboot-mode restrictions, into a separate binding file.

Omit the following exynos-pmu.yaml properties that do not apply to
GS101:
- clocks, clock-names, and #clock-cells: specific to the legacy
  Exynos3/4/5 PMU CLKOUT provider and not used on GS101.
- interrupt-controller and #interrupt-cells: only used by older
  Exynos3/4/5 PMUs acting as a wakeup interrupt controller. On GS101,
  PMU interrupt generation uses the separate google,gs101-pmu-intr-gen
  syscon, and wakeup interrupts are handled by the ALIVE pinctrl nodes.
- dp-phy and mipi-phy: already disallowed for google,gs101-pmu in
  exynos-pmu.yaml (specific to older Exynos3/4/5/7870 SoCs).

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../bindings/soc/google/google,gs101-pmu.yaml      | 73 ++++++++++++++++++++++
 .../bindings/soc/samsung/exynos-pmu.yaml           | 27 --------
 MAINTAINERS                                        |  1 +
 3 files changed, 74 insertions(+), 27 deletions(-)

diff --git a/Documentation/devicetree/bindings/soc/google/google,gs101-pmu.yaml b/Documentation/devicetree/bindings/soc/google/google,gs101-pmu.yaml
new file mode 100644
index 000000000000..9974941af439
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/google/google,gs101-pmu.yaml
@@ -0,0 +1,73 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/google/google,gs101-pmu.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Google GS101 Power Management Unit (PMU)
+
+maintainers:
+  - André Draszik <andre.draszik@linaro.org>
+
+properties:
+  compatible:
+    const: google,gs101-pmu
+
+  reg:
+    maxItems: 1
+
+  reboot-mode:
+    $ref: /schemas/power/reset/syscon-reboot-mode.yaml#
+    description:
+      Reboot mode to alter bootloader behavior for the next boot
+
+    patternProperties:
+      # Negative look-ahead to disallow unsupported modes. The '$' has to be
+      # part of lookahead group to work, instead of trailing outside of ().
+      "^mode-(?!(bootloader$|charge$|dm-verity-device-corrupted$|fastboot$|reboot-ab-update$|recovery$)|rescue$|shutdown-thermal$|shutdown-thermal-battery$)": false
+
+    unevaluatedProperties: false
+
+  syscon-poweroff:
+    $ref: /schemas/power/reset/syscon-poweroff.yaml#
+    unevaluatedProperties: false
+    description:
+      Node for power off method
+
+  syscon-reboot:
+    $ref: /schemas/power/reset/syscon-reboot.yaml#
+    unevaluatedProperties: false
+    description:
+      Node for reboot method
+
+  google,pmu-intr-gen-syscon:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle to PMU interrupt generation interface.
+
+required:
+  - compatible
+  - reg
+  - google,pmu-intr-gen-syscon
+
+additionalProperties: false
+
+examples:
+  - |
+    system-controller@17460000 {
+        compatible = "google,gs101-pmu";
+        reg = <0x17460000 0x10000>;
+
+        google,pmu-intr-gen-syscon = <&pmu_intr_gen>;
+
+        syscon-poweroff {
+            compatible = "syscon-poweroff";
+            offset = <0x3e9c>; /* PAD_CTRL_PWR_HOLD */
+            mask = <0x00000100>;
+            value = <0x0>;
+        };
+
+        syscon-reboot {
+            compatible = "google,gs101-reboot";
+        };
+    };
diff --git a/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml b/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
index 5bd39876e3b3..48e48069be2c 100644
--- a/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
+++ b/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
@@ -12,8 +12,6 @@ maintainers:
 properties:
   compatible:
     oneOf:
-      - enum:
-          - google,gs101-pmu
       - items:
           - enum:
               - samsung,exynos3250-pmu
@@ -110,11 +108,6 @@ properties:
     description:
       Node for reboot method
 
-  google,pmu-intr-gen-syscon:
-    $ref: /schemas/types.yaml#/definitions/phandle
-    description:
-      Phandle to PMU interrupt generation interface.
-
 required:
   - compatible
   - reg
@@ -190,26 +183,6 @@ allOf:
             # part of lookahead group to work, instead of trailing outside of ().
             "^mode-(?!(bootloader$|download$|fastboot$|recovery$))": false
 
-  - if:
-      properties:
-        compatible:
-          contains:
-            enum:
-              - google,gs101-pmu
-    then:
-      properties:
-        reboot-mode:
-          patternProperties:
-            # Negative look-ahead to disallow unsupported modes. The '$' has to be
-            # part of lookahead group to work, instead of trailing outside of ().
-            "^mode-(?!(bootloader$|charge$|dm-verity-device-corrupted$|fastboot$|reboot-ab-update$|recovery$)|rescue$|shutdown-thermal$|shutdown-thermal-battery$)": false
-
-      required:
-        - google,pmu-intr-gen-syscon
-    else:
-      properties:
-        google,pmu-intr-gen-syscon: false
-
 examples:
   - |
     #include <dt-bindings/clock/exynos5250.h>
diff --git a/MAINTAINERS b/MAINTAINERS
index 5e5417a48d0b..44ec861a7733 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11615,6 +11615,7 @@ F:	Documentation/devicetree/bindings/clock/google,gs101-clock.yaml
 F:	Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml
 F:	Documentation/devicetree/bindings/phy/google,lga-usb-phy.yaml
 F:	Documentation/devicetree/bindings/soc/google/google,gs101-dtzpc.yaml
+F:	Documentation/devicetree/bindings/soc/google/google,gs101-pmu.yaml
 F:	Documentation/devicetree/bindings/soc/google/google,gs101-pmu-intr-gen.yaml
 F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
 F:	arch/arm64/boot/dts/exynos/google/

-- 
2.98.0.rc2.307.g244b56dba8-goog

