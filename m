Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798476394;
	b=PeaoRZoKZWNWoOmq2BszO8+6cUOUo2GsgF8HHMa+yetDVPDec4ZONmksXmqjV4hxppzb
	 oRCMkITqvZXjWz2BQEFAQCuAJaMimHDckmeT7oV5kmZkz+BJPM/ZHkhCVrYwsgxa0XVjf
	 iOge+oyXhQ7gGepSnSs8IhdJdUnt2fBWF8aBLYowZ7yj1jhwzEkX5Olz8Y61lBRo8wjv7
	 lajD8uostQvWYUDP18d2KtKgX7PdMibRIYGsjWS8UYhx76BBiunXY+6/62sEBnZSIPvmB
	 xnaR23XDmOvsW4w+caji4DfVCx+qd8AeVniKMBy0ifGTf4W9GQP2KFwyAg06sdPzsOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=T+oFnYa2hcnV+LbzHdLZGetBH4GcY8DPVdcez2cTkmo=;
	b=HheiKR/4oF4DeFN1K1ZiXmmz2n59b5L10MHtN4TEMlilQbsH8JrgvgSmVO/s8CPPw6DJ
	 x1MQiOPZLEXqoqBo3q/QwFCamp6wza5IQCkcGN246KBK2QPiztb3Niv5trtvuy1rhUb49
	 MvBvoCcIzpcGMuWyYL/+a/NT8hW+E3l9Pq0jlEuMT1/8QzIJ8bd15J7lATn4dcsTSy9WH
	 sy2rT+wyml0uIi6QaJhbDcucvC8bLZTH1/fuDEHk7nIGxlaBfwIYkB8p75oPrfznzZ7vw
	 21sgAQORzc2hfKaeq4Gs/xRIfEKe0iWzOiY3X+zEPwvYxlV4EVBxzJ51HYXIO/WpzHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pjL8GuBF;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E0A7606A335
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 16:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E0A7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pjL8GuBF
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6de3cd256a3so695755a12.0
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 08:46:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798476392; x=1799081192; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T+oFnYa2hcnV+LbzHdLZGetBH4GcY8DPVdcez2cTkmo=;
        b=pjL8GuBFHy2FFhqQCzsRD5o29U6Rq2NxQ1lr6g0IwD2Kihiksc4PnchslvGjgD3eWq
         8/7VMevKDGiAe0De85353TQrFUCaGT0x8kFVUn+W7t8kZ6EiNEnp3NSK5jhm2CiFX0WO
         mTycy4/3fu+dfv+2VisBNA+wKXtINqS3ZMx8Bl87JKv4rAA6tZyPfk05GQE6n0fZqU9g
         8W8K/npfNWQM2rbKN9279yLhZLgWSw5vXYVUYW4b2dGGh3vecdp254/vSaWHmsyLCdxK
         rhqdYl+VPL5yNIdYtLz4NkGkiccFCpghknQ3hrOyHAc616kltzKK/AcMS/T+DtfVr61D
         o4rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798476392; x=1799081192;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T+oFnYa2hcnV+LbzHdLZGetBH4GcY8DPVdcez2cTkmo=;
        b=H7TPBaoaTs4Db0RrxKuov08s6yl6SfgbAfHGynt8Qs2VnWNJe/8n8k/bFtMec+GM2b
         UHg43oCibTApOHGjKhjNihCPQCM327AEZf61BhR1zpvfNSEVkZn7Np/9cJt2Z6BR8jRD
         sc/R+N3jh33vGHvKT6g7h1ag5OiMI/9BavgYI0SYAvIcVHcy5oMZb9Z/pmi160WrJkMx
         iLFJM/m3nssoWmxS50lWwFkRWvRZn8LiCHu+cmDJw8lV9eUzWZbir/KkxLeqN4Tqgx3q
         HLaNC0UcjMTHCpFclk/3Ch3r1x5duIOFaAkIgjvs7zY0bRVma5qTtrksLiqg4qKYvIr5
         +h0w==
X-Forwarded-Encrypted: i=1; AL+hErFxK8+WCVJIoLRQYnb6oYV73EY4myyYbebRGhjaYk9akOobOWq01JA7uyhlUVkZnKBSkM2/iCkf+MBn@vger.kernel.org
X-Gm-Message-State: AB4q+uFCCrdp/NT4Kx7ool3kN/x8FUKEv6UWD+A6dq8bbtkvq/ZTCx9P
	zNrQdr+HTDfS1GCQrylKKXnp7bgb35SYK0u3StzpLIpxXDAQP9t9s+xwtpPCA3dEkKI=
X-Gm-Gg: AZFdTZc1tNevagnIw/67+FKUzSF0u7bQu56aFvfnJNeAmcAKx5xIKhVd2/RCT1U23i+
	8rReqWotgjXvS/WcLwNB+s+EpDr/r0WdTDR3M1CZrpvTgA08ZxWyqrOYyO7EoaT3/eYqwRI00JB
	N6r5iPTF6RZ47n8UYW/5G/fs+51MUkFmhSMz0LtZ1koFfCT3uwe0KyiXe2UBxAlEeBjP0GuOoxT
	ke9iEMWpONajavjly8XfnPBy/9csP1XDrN9VAhnzJPL1aUzE9XaQkkK8MXYkHkVMt/+710ALbi1
	0WYS39dRShkczNNOnlMFVs34OHYO5FD0EHVMQGC28l7fZZFfcQT+lT6kxT8Qwusjp/QMVWdAu5c
	1O4wcUsmrVeibhL7WecjvvPjNKf191Z/uD+wHsVg+C4KLtOFhUI0aFVpTN/OvHimX39vG+KTV4L
	Hf9aomBafhc+3HYcpg/tEG9ONEUdBpPYk7D4NTWF2PfUdNldSd2Lt+060DIVhosczFTapLWhpXY
	eHpAp4RO6Ice+WPDhVS15Yl7JPWKDSorR4IZZWBeYXoLWpPVRnh5KB201Hg+mvxsUfLqLrsyZ/u
	6ixsZwDP/qbUtHSlJD+VxwscDuCYsgu/a5LxYe6XxtucSTiCvvo2DFSXeOkXbiMs91MeYPhGu1T
	VRYYZStT7cydxB2f71lqsWu/IVzGsij8lsX+f1rM=
X-Received: by 2002:a05:6402:c952:10b0:6d5:54c9:146c with SMTP id 4fb4d7f45d1cf-6d554c91fa6mr4670723a12.7.1798476392337;
        Mon, 28 Dec 2026 08:46:32 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d5c4af2867sm4246729a12.33.2026.12.28.08.46.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 08:46:31 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 28 Dec 2026 16:46:27 +0000
Subject: [PATCH v10 2/3] dt-bindings: soc: samsung: exynos-pmu: split out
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
Message-Id: <20261228-b4-gs101-pmu-bindings-v10-2-7147996543f4@linaro.org>
References: <20261228-b4-gs101-pmu-bindings-v10-0-7147996543f4@linaro.org>
In-Reply-To: <20261228-b4-gs101-pmu-bindings-v10-0-7147996543f4@linaro.org>
To: Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, Ulf Hansson <ulfh@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, 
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

