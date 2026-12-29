Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535916;
	b=VTiFyLbZiT6hAJ0JBT4zCglYsolGdRdetz8VIdYU4pzL+1ZrWHfVIIH1612FTV4WvA+b
	 f56JDyt0PYryzeD101A3zmDce1Tq4e5xrFDuAJFBKlBCo6huotf5vHw2QYi5uYh6Sv/AG
	 v+9M0RVgigf+QcsPN5NQNEF8k6A/54MQkaJsdrJT/OA67YkM1YO/MPlrasYRbTkrb7irf
	 qsvIDGAmTv7DweVfms5UxqmTgBtyf9q1bRPDqqINnxHilFuNpRe+vPeYX9dkXyN4QjtKl
	 Tdp4PfmjHuDWBc67CWZrXR018BPT5oVsSmQ9JrvTYbygn7SsUiznOfAIVrK+M1X8HgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EZnU+M9ZhCiTPoOrUNrhlqxNkL5ddCFKpToTXr+TCd4=;
	b=NEK+PikR9vMmCZ5atsq77wJD3La/ZeVj/woIwsjqPrDj0MQuZZJlEeJ099kpis3JMThj
	 H1GYIqlewRobIonI2od2SiUhRdhc4ObSVcPwD5oDep4VGuN4xHcIKEjjOKtPnJBWHnsP+
	 W0X4dx4jKEe9B/wG3nHjH9MxBjqXzHzdXGg1w+QUUcRXR5eXNHtmM+jRjGXNr4qDnE4DO
	 wG5W4yhrnCNruDy9unNdpCAPjOuDKTTjWyuW6SQOKEKr0rLcI043/eySkV/7IyMPrBsxg
	 aNNGujKq4vUcTCOzWyvbvoa6tgPeEhQEesFcodLDYrDPN6IDWVCthM2bmx+x++uKRvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qoBYaikB;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44FD6606A330
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44FD6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qoBYaikB
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1d46385cc95so3233199c88.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 01:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798535913; x=1799140713; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EZnU+M9ZhCiTPoOrUNrhlqxNkL5ddCFKpToTXr+TCd4=;
        b=qoBYaikB5micBZB/crevWXNQ8DdVYXRBZrTWe+vYaIv53Ud0c19KQZkIX4QXpPNGzA
         Cb7zxeGLx4XP8Tu1ehsf+DkmyeogHMFGQVqBPlvsSR7nD4un0he1rYU4zhyIBIuBzvkK
         /Jlkn4r4r1LvSL/M83hJRFVEeF1tOHkErvZsKkfHibLvqpr8qH6cYNBUy1qWJUneanr6
         EZTra7Erm4JyXsrdUfChjX9+HXk9P/aQiSDkurpHny+pPYwcg8jIzeEgchPOwIgav8bV
         RKHRuDfX//3+ZWBJRpiMm+WhFkjK/d69HqNt4AGw7Q0Nl/vmQL0VCZz3hvDQFdok1XQ6
         trmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798535913; x=1799140713;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EZnU+M9ZhCiTPoOrUNrhlqxNkL5ddCFKpToTXr+TCd4=;
        b=qyTALVfDrgWIg3CwoHudmPXZRyvJR4YXbRQxsUZWyMd+Je3Wdwrf58A+Q1LDKKcAA8
         MSfLKa6AQj5Tcy2aXW2CgqY6nNfOGUzVuluZpL91TiQ3DGvP1cmqk+MjT/P1SSHnbKiP
         OSYRt5t3EgRKweM3m4bab5rLVZZQ8yZisWkqlZA7kDDJQNYLBMjrM/GCZk8a49GSPKdo
         0VSPZQELHm2Yj3SQkiKZsMxi0jtt55xZceq1E3cxkJ55ddP3UZzdS6e0JGuKhYGnUEK9
         pALEO6N5kT/uPQpbmkI3YnzdgWZjCwBGy7WBMbyZBH6SVd0XmlqwhBtHR4KI01UunyBh
         UQgA==
X-Forwarded-Encrypted: i=1; AL+hErFGzBM26Y6cBlshyzoxAnhJVd7mGEvL3CIELAhydllM0U/ghdc2NkFFGsh2KUvnBO/gLJIEbSjpVjJH@vger.kernel.org
X-Gm-Message-State: AB4q+uFIkdyf1Jwz6kXl/eAcAXkvp7Paog6Z4EPybZD9XZZRRw8yBixp
	Ird5iPVwNk/BdBb+0bTr+D4ET4sxMpQZUavHUWxiDnhKCOpy9OhEzbI5
X-Gm-Gg: AZFdTZcOXVablJUCv1ShboPZrfBhNrJY5tdeUtIQhoF9B4tDLmBVNsdWu6Rut/QeZP4
	ia3wshqhvt5K/1T0A7ptkLnoX5D0FtOy+qiiionoFtLfEf53Vs/hyNbxIgjhQ/Fk+3GLo8OhBxw
	C6x4bCfQsI0QAXfG2PuepuHhFf+uibmp7+AfpMYXrR7e1NsEzQk88MCYbjiQivjcMK7ipvCiGiF
	cS2NhIwoBwIRVsz9fTRfwG0zOVi7cWxjEZnGbmoiRHVoOiRPCUbQRVgjFP3uSIAyk8OhXM/UKEI
	glc34uylkzD1U6skUlszShb8pE7OfjnxZSrGR6txEeY0XLvisb2P9KFpG9ORjl1JRERUqQQ4JCy
	KBmc+5T+fPpUktgjNe4JZ1xDQ5p0hSPv5IwRIbetQHu8T6//q6N+Cn8mslvIpwMkN5OPCM8DNmW
	sTYNI8Q2+26ttNJW26S8Wni0PySvEiIDm2qEfrj0jJIzXDkULKP2eHR1srUXBvKFShLZnvHpZDS
	F61JEFFOYV38mXevG73BK0tEAxiONqdqagTfLI8Y6iS8LAkRHbfRGJiWyCJ8eeffuOLaUgcL/TE
	0x9pv4IZmCdCxTA+9hgqhC3ZpUFg3R4Xai3j2qDvZQrx/c74pW3NSPW+A4E=
X-Received: by 2002:a05:7022:787:b0:1c6:a641:1b77 with SMTP id a92af1059eb24-1c9b8c29458mr34255198c88.25.1798535912990;
        Tue, 29 Dec 2026 01:18:32 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm88894516c88.14.2026.12.29.01.18.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:18:32 -0800 (PST)
From: Mathesh Velayudan <123v.mathesh@gmail.com>
To: mchehab@kernel.org,
	sakari.ailus@linux.intel.com,
	dan.scally@ideasonboard.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: git@apitzsch.eu,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mathesh Velayudan <123v.mathesh@gmail.com>
Subject: [PATCH 5/6] dt-bindings: media: Add OmniVision OV13358 sensor
Date: Tue, 29 Dec 2026 14:47:22 +0530
Message-ID: <20261229091725.345469-5-123v.mathesh@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229091725.345469-1-123v.mathesh@gmail.com>
References: <20261229091725.345469-1-123v.mathesh@gmail.com>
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

Add devicetree bindings for the OmniVision OV13358 13MP monochrome CMOS
image sensor.

Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
---
diff --git a/Documentation/devicetree/bindings/media/i2c/ovti,ov13358.yaml b/Documentation/devicetree/bindings/media/i2c/ovti,ov13358.yaml
new file mode 100644
index 000000000000..7875b8d88515
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/i2c/ovti,ov13358.yaml
@@ -0,0 +1,119 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+# Copyright (c) 2026, Mathesh Velayudan <123v.mathesh@gmail.com>
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/i2c/ovti,ov13358.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: OmniVision OV13358 CMOS Sensor
+
+maintainers:
+  - Mathesh Velayudan <123v.mathesh@gmail.com>
+
+allOf:
+  - $ref: /schemas/media/video-interface-devices.yaml#
+
+description: |
+  The OmniVision OV13358 is a 13-megapixel monochrome CMOS image sensor (the
+  mono sibling of the OV13855) that delivers 4160x3120 at reduced frame
+  rates. It provides full-frame, sub-sampled and windowed 10-bit MIPI CSI-2
+  images (up to 4 data lanes) via the Serial Camera Control Bus (SCCB / I2C)
+  interface.
+
+properties:
+  compatible:
+    const: ovti,ov13358
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    description:
+      System input clock (aka XVCLK / MCLK) provided by the SoC.
+    maxItems: 1
+
+  clock-frequency:
+    description:
+      Frequency of the xvclk clock in Hertz.
+
+  avdd-supply:
+    description:
+      Analog voltage supply, 2.8 volts.
+
+  dvdd-supply:
+    description:
+      Digital core voltage supply, 1.2 volts.
+
+  dovdd-supply:
+    description:
+      Digital I/O voltage supply, 1.8 volts.
+
+  reset-gpios:
+    description:
+      Phandle and specifier for the GPIO controlling sensor reset (XSHUTDN,
+      physically active low).
+    maxItems: 1
+
+  pwdn-gpios:
+    description:
+      Phandle and specifier for the GPIO controlling sensor power-down /
+      standby. Optional; when absent the sensor is taken out of standby via
+      the mode_select register.
+    maxItems: 1
+
+  port:
+    $ref: /schemas/graph.yaml#/$defs/port-base
+    additionalProperties: false
+
+    properties:
+      endpoint:
+        $ref: /schemas/media/video-interfaces.yaml#
+        unevaluatedProperties: false
+
+        properties:
+          data-lanes:
+            minItems: 1
+            maxItems: 4
+
+          link-frequencies: true
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - avdd-supply
+  - dvdd-supply
+  - dovdd-supply
+  - port
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,gcc-msm8953.h>
+    #include <dt-bindings/gpio/gpio.h>
+
+    &cci_i2c1 {
+        camera-sensor@36 {
+            compatible = "ovti,ov13358";
+            reg = <0x36>;
+
+            clocks = <&gcc GCC_CAMSS_MCLK0_CLK>;
+            clock-frequency = <24000000>;
+
+            reset-gpios = <&tlmm 40 GPIO_ACTIVE_LOW>;
+
+            avdd-supply = <&pm8953_l22>;
+            dvdd-supply = <&pm8953_l2>;
+            dovdd-supply = <&pm8953_l6>;
+
+            port {
+                mono_cam_ep: endpoint {
+                    data-lanes = <0 1 2 3>;
+                    remote-endpoint = <&csiphy0_ep>;
+                    link-frequencies = /bits/ 64 <550000000 275000000>;
+                };
+            };
+        };
+    };
+...
\ No newline at end of file
