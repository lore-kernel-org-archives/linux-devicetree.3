Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554360;
	b=GNHyHHI752m/+zwqj0BmrzfQPBaZRLtgsTuyzpH+kD7qYqE2TS4N4BHA7WZfIlsevJlx
	 2vEwmVgEeLkL4BQH1oRDYqPDU/i1Nxmu39aTqlSN6L4Otxt88qSWF5Vkq6izuYyZ9bauW
	 J7BDcJUv1qFOP5b7kyKWu/CAig3vLQh1NtFZmSGWO2iayG9MAxN6/Spz4ZdxEM/JhvqN0
	 TxHArhzjjIkW5Yq7gMDO60GAdjx67lGtTdDWFidJ+3TzIJAfWsOGnOnkXQu+VwFrupc4t
	 LfwegKxyhcuDNdGNLmBGUCR0BvK0UH3JdA7FtTSoj+M8hBphLBOqahFYJjQELH8HTNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RWNU6w+sw535t8pRLijD7okWk5GRKzdv2qAoFpEzsAk=;
	b=AHMYGxTvuQw26KnF4LXOPEVM8uH4mHQDr6gMTTVWW9IJiFGUuDOy5x/n13teJvZW7wI5
	 NSe8RyDHF0xYZSSItc8+tcHbh8RCrKzwmynpAlL9DZH6ZSOC8hTRRv5bOat8UDdLJB+HP
	 uvVn419UBPuR0qrtswTCDobMyT/yB1bPMnNnGl1kZDivfFORxP8fNzRLIFvrr1Ntx0K9r
	 5n5YP3/cbfoekdAQ3+bBp+ayyHLKdpXNmGGRqaAPBOXcOpLFmoDOLgbt0R4cAuiv5EpIa
	 kLw2h/cbt+/XuSua+6XOJG3UXeLkFw+8lw4Be3vr3E4CeQfqCzAXuQI1N9UjMP+llaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R3YO6cgy;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 182FE606A683
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 14:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 182FE606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R3YO6cgy
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38adbe81e8dso7643023eec.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 06:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798554359; x=1799159159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RWNU6w+sw535t8pRLijD7okWk5GRKzdv2qAoFpEzsAk=;
        b=R3YO6cgy/rpqudSZWXNrBfusvEk1PBoG4g/mCYpTzDh693zF4t8/IhR9BMTrGDSM6O
         L8OFpRlppURLxDccKdknOPxbbQ3QpwuEjQEivc8COVfEoU1eAwNRZ5/RJpUvrHs6pd1+
         0SuLHyA1YrO/DRk/A6RW4nnq8+oZOwpjeDTTQcSAHbYVfyvcj861klh+nq2IYJBHdyZX
         Zf52RohB96Cpy8e6m71YaMXpU2AYm08MY+/7NC3ElbtNLB1UVDdIz/2CDUjKDcbLSHMG
         hOESl159afq9nxZE0SQqBv7WTBIxTOM7B+TPLxqSyWvDeClvfgm++01pZxHTr6IwYpKe
         GEvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798554359; x=1799159159;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RWNU6w+sw535t8pRLijD7okWk5GRKzdv2qAoFpEzsAk=;
        b=sL1qTMC0nkZeaQWLeEOuk4eDSj3xhWCcjoGrwYJLRFeJmGGRpd8K0Pc2nPd80ezNJR
         jm4qsyKfdqKoCdK12TgST5rz+2PAbbsnpXqusprV5eOggH8x/zE35aEW79p9GRBAUVTM
         wCX3BQjWy9CTqNSgJRQUvI64EU9zrmrCAnxr2vnCVlzNMen7tfuZY1Gcfz64a2gDdR1u
         +SE7W3lRO2MIOd+elDzbTtoMWxDh1ah6VHp+D33HbZ+7mWQto56lE+rTfWOwUd25jNzx
         Ya3zv2fFWqcg7duMx/Mzy9nnVOD0nDtJ+lJDj46pBYKMcKbcaFZmzY7U3UqxJDb0WeYH
         s6sg==
X-Forwarded-Encrypted: i=1; AL+hErHz3RMiwhua/l4MstGYh2QgZr7ZEuLHufIemaTq3IFjMH1UQy7k8GlwLCx9xHv8/x0gGTXlwN4tCJWF@vger.kernel.org
X-Gm-Message-State: AB4q+uGI8rNw5J5a+Y40gnfhMfK1luoPHs1Xjq/Op8MQR92ACu9VhgEM
	Fv367w0hErQvoBn2BrP/st2HAPbruI9591KIHFmuQUOBfNC5Ea06Zi1v
X-Gm-Gg: AZFdTZcZzEoAK0ztfDUDmjdFlYIGZnPtymXY6qI0eTcBVLEDLeFWkLy7m6OvYVpfmqR
	DvQSON8o2A/9QWmettDvA+00qYiCdXwiVfLxaHxtqH1iYzdK+saCHYIXr2aZ5cIRDmGfeqeREXZ
	tJzR586R7ZkQHToXqSZPCQ9H+HsGBp8fDq9GjPYKPD/Jfzk8J00frqfk/uK1iFnRv3QXdzfBC+i
	rjwQZBjEiyYu/jnQeI7ZGpp2poyFVPBk/2N9caRd1krIsaPm0fy4nEtZkwO4rTmbwJZuVv9jDpk
	aRJy0EmgVOFNA6f8fz5RD7VeAmswiY3WDiDlTQaFr7w1r3bU29dqHpQ04dUlMjIwarwe0fEBxOt
	pQ5trcd5EgGHTTA1WtVFUExMipTEazgQmjwbWlpRZupKQzMdE3sAjNiwX5rWxgwK4OwRmH01yZK
	bO6zGyHnsCDRsvmiwm+RencbVexvPsOFbMAUKj8d4EnZx3goiJzOomuCdfVe3iiEDKaX+FtZ1xq
	hfhnEbnYpUDOOvDu1ftBa3Lo4CEd7eyR85j9NQEDNxSmK2LVPbkzSmZ1iJKAeMzBhgt9uEHKGGd
	jxeBoANNEqickhTEmtPOFM3jrG68T8gyE/estcvvJ5jmvyDfEM0FZ7jDPAutQ7KxHWTGdnYjz+/
	n8Uxd
X-Received: by 2002:a05:7301:e8e:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38b277e6468mr38121771eec.14.1798554358949;
        Tue, 29 Dec 2026 06:25:58 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm74172698eec.0.2026.12.29.06.25.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:25:58 -0800 (PST)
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
Subject: [PATCH v2 3/4] dt-bindings: media: Add OmniVision OV13855 and OV13358 sensors
Date: Tue, 29 Dec 2026 19:55:27 +0530
Message-ID: <20261229142530.553993-3-123v.mathesh@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229142530.553993-1-123v.mathesh@gmail.com>
References: <20261229091725.345469-1-123v.mathesh@gmail.com>
 <20261229142530.553993-1-123v.mathesh@gmail.com>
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

