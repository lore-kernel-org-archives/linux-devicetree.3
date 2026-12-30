Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640124;
	b=3PcGLOU2A7S/BSv40p5Y/lkUYFotTUMl4accbB8vI+ODOpXE/ZCBVXjPOFUEyVqKU/EA
	 jvTs1KZ1A9l43dtXabHyyChUW6+2zDc827AXl4PscoNMr3kJ9KI1T9LZo+VOn41A6Jsdb
	 uDfYUUXFQEopl/dkgI8jtcqLPr+qNv3wR9JdgZVKpi6YnIkt/P/9ui49cmYN3/1fgtnu2
	 BQ5fUPJ7zWoCUNFohzLDycNgIXn9aHess+9ZtjyWHxr+h7SRt2NJvCEsC1NbCdriVde39
	 EGMDoYN11uOszYpVtctrFHLqqGe0cr3MAqn1rVnvgVXTRFi3HcBq2+O0aTDwAhd6m7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qSKpIB2B7U6sJOlPmioEzkFSqk+H1rv9tuBK0Wqy7Gc=;
	b=yqNby6wLcm9oaNntAHLOlxwBe3tWvpue0xvZ+xuPqpnjf13FZFvFZUAgsjK6E9Aigsyy
	 kaS04prvzs4Z51DvABefLZ5ZewcaShIJJHFW1M8ISna9/SaUDRRc/PM602aHsrB7DafXw
	 3zz46iOh3J2tfp2DhPXdhXClped7QjVfPxM3Fd82MROcwezt7Et6isxfmQ0gygltFui0P
	 Rghw+zPUQO/H8udFv/RJHyj6PKW2qDZRwAVsL7IilGlBtO3g14OGBQevRcSgDSivaAnmH
	 E4lo4uY0AibnrCRuMcim5UtLWAM2bqyfWdux9INOhNY3/usFjCDd04IcCaobDApWjJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTYjYz12;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C41606A684
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 14:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47C41606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTYjYz12
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a456f1491so2901308eec.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:15:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798640123; x=1799244923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qSKpIB2B7U6sJOlPmioEzkFSqk+H1rv9tuBK0Wqy7Gc=;
        b=OTYjYz129Q4DOvBfcwdkm4+xUU+ZYU2Qxk5MGLUrOltz65gxk5utxwbc5oPhKA/tER
         dL9pR46lU+una+w7KWGCE4Z0oMPTob6ohLfJAPUQXKdhR8dNI89qmq2XOX/O7c9QPrkD
         piJA1nzIURyJyLVRkWdxBLAn7QMqOFyJ5wIWRsxtVMAlQfKgIOuwjjUQxus/Ju2TxEeH
         M/1ciIDvVceru6OtXG6qE47BFmUFn3BSaOIHNuemjkpMQ3EqJDl/roX3t7Mndz1QvKWr
         EiPoDqMK4fZKgTjIQvl1eSfstHXg2viZBajQNZqPaxVibdExjbxPHxwioFT//vVL8PE+
         ePuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798640123; x=1799244923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qSKpIB2B7U6sJOlPmioEzkFSqk+H1rv9tuBK0Wqy7Gc=;
        b=oSg9ADyzh4zSdz7FkhE11qia4laRghSiLnzEXXWwTk53HVHjlKrmtH4JVPIbp6bu13
         Obb62qWxnbLz/KOd8URNNaDM7fNP4RlMH9dT3OQyOgSFAk60m4bx/igzlY6zKVtPnfQ1
         TaECGF+fghWe091TM7Stbqi+BiJ+teyuoyVNMZvvlIKFkeOMEun2ig6n3Twi2s7d1WYw
         ePnNq8x9wtTa+78afu+4p0DASl7BNJ/BQr1xDnREbjADSd/KbLe/7sjSPXaoCQbsoFBU
         7W9xCbWGa/XjAX3dFvNa6yXWv8JQICz8CsCrs+He9wi3C0SR/rll7ZjgF+awZT5JOy8e
         k8Xg==
X-Forwarded-Encrypted: i=1; AL+hErGTIE3eO5m/gN40VF0lgu9nZI08xasXrfMsgf+cis0BNtj3IaJLcVNLBum8wWHDsqmUJEeA5gHU7wS/@vger.kernel.org
X-Gm-Message-State: AB4q+uEzjT4zYYweXkTcVxe2iP23kOpEMBAAeV5YhUh26Ck6h9SuEHO4
	NYUej8phEti2nLh0PrfWj8mmFMs9bJqvmYcnLBXYIcvQjln8CAmxloC6
X-Gm-Gg: AZFdTZe9O9pjyYL+e254hpYT5glBMWYJK9BMAKsxvk9pFulwwMjf56WoRS21hVtoysx
	WEJv71THmUw6PZTzID7IMHtT1KNLsrbpC5N2SeYpbh/Jy8SXKOKrVi1gJKIAghwe7rnxeHaoHp7
	4lVFDd4t6mrrUzQ6y6TC7MgtaO55iX4uwMBSov7mLjISZhT4Z5FfgrOxTceXwimITyI/qOEA1rh
	bNOJAegPBJKz3pXwyrGAHT62sXs011XYnZ3mxxwLgThqtFPKZPipbwrzZxdhXY4W//VnxvCoAw+
	ZzyMU4k9/E9rJUE2aQ3Re/xJdA7DuraH1lnJeWpGIYqVXtZoaa/sosweZ9CqvvX/B+uyAruqH/y
	V/DDdJTPC30behD6oGKhmy5+tfG2jJXgJIi8yTYAtNHu7eI6qMy3/LPAYpF22/wxbDph6pLLVS7
	npL7Yqi+/6RTQVmHgAToq2hQNey3mFL3JzjF0VWo/KNs6cKkB/tYUR5bmzv7RUdcdVXaxSslNZD
	IVwI88h7LyF+S16MGh7wiOJccu3N44UdnadZs1sOnfwuq9+9KYSxR/L5EUJ0Tz3jVROrw3oHWg2
	lAluDy+j3TtQ9t84Fiemi/I1yaGkWjLuXRGLXvU0ecza4OU+6XwAB7jA4GA=
X-Received: by 2002:a05:7300:80d6:b0:386:8d2:929b with SMTP id 5a478bee46e88-38b1fc8a879mr36088363eec.23.1798640123163;
        Wed, 30 Dec 2026 06:15:23 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm87911856eec.15.2026.12.30.06.15.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:15:22 -0800 (PST)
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
	phone-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mathesh Velayudan <123v.mathesh@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v3 4/5] dt-bindings: media: Add OmniVision OV13855 and OV13358 sensors
Date: Wed, 30 Dec 2026 19:44:02 +0530
Message-ID: <20261230141404.155589-5-123v.mathesh@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230141404.155589-1-123v.mathesh@gmail.com>
References: <20261230141404.155589-1-123v.mathesh@gmail.com>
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

Add devicetree bindings for the OmniVision OV13855 (color Bayer) and
OV13358 (monochrome) 13-megapixel CMOS image sensors.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
---
 .../bindings/media/i2c/ovti,ov13855.yaml      | 127 ++++++++++++++++++
 1 file changed, 127 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml

diff --git a/Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml b/Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml
new file mode 100644
index 000000000000..796eb3f2ae87
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml
@@ -0,0 +1,127 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+# Copyright (c) 2026, Mathesh Velayudan <123v.mathesh@gmail.com>
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/i2c/ovti,ov13855.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: OmniVision OV13855 and OV13358 CMOS Sensors
+
+maintainers:
+  - Mathesh Velayudan <123v.mathesh@gmail.com>
+
+allOf:
+  - $ref: /schemas/media/video-interface-devices.yaml#
+
+description: |
+  The OmniVision OV13855 (color Bayer) and OV13358 (monochrome) are
+  13-megapixel CMOS image sensors providing 10-bit MIPI CSI-2 output
+  (up to 4 data lanes) configured over the Serial Camera Control Bus
+  (SCCB / I2C) interface.
+
+properties:
+  compatible:
+    enum:
+      - ovti,ov13358
+      - ovti,ov13855
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    description:
+      System input clock (XVCLK / MCLK) provided by the SoC.
+    maxItems: 1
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
+  powerdown-gpios:
+    description:
+      Phandle and specifier for the GPIO controlling sensor power-down /
+      standby.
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
+            items:
+              minimum: 1
+              maximum: 4
+
+        required:
+          - data-lanes
+          - link-frequencies
+
+    required:
+      - endpoint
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
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        camera-sensor@10 {
+            compatible = "ovti,ov13855";
+            reg = <0x10>;
+
+            clocks = <&gcc GCC_CAMSS_MCLK2_CLK>;
+            assigned-clocks = <&gcc GCC_CAMSS_MCLK2_CLK>;
+            assigned-clock-rates = <24000000>;
+
+            reset-gpios = <&tlmm 129 GPIO_ACTIVE_LOW>;
+
+            avdd-supply = <&avdd_cam_rear>;
+            dvdd-supply = <&pm8953_l2>;
+            dovdd-supply = <&pm8953_l6>;
+
+            port {
+                endpoint {
+                    data-lanes = <1 2 3 4>;
+                    remote-endpoint = <&csiphy1_ep>;
+                    link-frequencies = /bits/ 64 <550000000>;
+                };
+            };
+        };
+    };
+...
-- 
2.56.1

