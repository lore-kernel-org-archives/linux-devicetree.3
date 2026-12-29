Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535905;
	b=UGqiRs4KvVV84Y91aBe8ecPbwldyywnaGQsPCZXZBv44Ej7diKsD9pPSsufmJE66n0Kz
	 1/rFYds+hYVDdGzEuxNBumGj879hO1PqtFd/CULzdMvrjCJlZgemZpNqb4dunJMs4mcB0
	 DZN5UyUca3jzXZVjOgBA4RrXTlHQh1RLCfZBFApi7B0xIVe4FdutjYp43x+AeDEJJawjH
	 CP9tfIwraKu8GwzY/HY1/ho3ndsw4XrmbwF7eRijf25uGLY4NJW8QhhUkik8Dbyfg9dYX
	 21oekt/+LK2xdwmv36WNzp4CVNw/G14GdcwnM8brhc+/AF1t4WSSeRHJ5aPeiJ5ioWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sn8/oM+aIco7WMMLT9VEa59k4QDWuXX5boUXgn0/MnY=;
	b=wPSOU/fiy60w7KvH//TKjIO7XpKDk3lON3pO1VjP5soFcQ1q0V2cBCIf64ZwvtLTMNlT
	 cnQTvV2jOQV++catSMkx9KKQYkjKkFL3uOaGHiOKB7lfwx0ZHw6CvH5K6atYfVbeVuCnd
	 7RHH3j95al0veQnfgY1CPUpWyP8wwGMtdEe0YIwH8T+gLPH8fGrjawCqUkltWl0U6JnnL
	 Yakoceo20iUbeCgqGR/Y5v61A3WB0oXQ79U+etTcfLJOxrRfvSRMYqcDSqBijhQbIF4az
	 i6zA30OLuTLY6ilEFg2q0DkP5/FS8E9mOCyWHtHxYvWi92iiNBRxjMPjfXTvlNIxaMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LznpwzIG;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D49A6606A335
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D49A6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LznpwzIG
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1d6231bbce7so6086719c88.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 01:18:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798535904; x=1799140704; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sn8/oM+aIco7WMMLT9VEa59k4QDWuXX5boUXgn0/MnY=;
        b=LznpwzIGFT0Vzu3JrzuiinaHpVqF61Ix7xAICAfwjjq3RLtO9PvFXTZitz4ZJ1KxFZ
         uEYWM1HiBTPTuBiylEz0+4LalqGZrfxKivwFgBUVVfUNG6HUWuDXNr74YBbpl1ubctbC
         0BJo5UkQszYq4Wr3P2/bqLwWNxMibPScMZlXjBxh9r3e0nI34upQm0660oNUAvWtwpTz
         UgdLfN9b+RiJSOfsdz0kv7zlMKtPHHwFqjqZXVhqPY/P0a29w4zgbj52dpxksGbBA2hA
         uvByknOQqI+YUWrGnkSpmg3mB78+5mi/UmugOYe5Gn69gJNnh5kP/je6MP98g79Wi2IU
         6PjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798535904; x=1799140704;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sn8/oM+aIco7WMMLT9VEa59k4QDWuXX5boUXgn0/MnY=;
        b=ATHIfwhWsMqty+6WS9dIypPR1xC+R3stvnAFXtU3cgx7M4sGuEO/56vy5HD99QqV0d
         tApuYv5IbkUyK9xPyQOEE6053YCfthcBV0vZpPJfXshE4dXLWozitpXa3cezn5hWmxg3
         QO2k/dKSzZG4o2cOxh9WlhqWq+c0JA/UGE49N+T2H5ym7I3y0RH+/mGdIHQ/4kQ+G2TO
         32lMzHHrz1bUdpbzktv0juwdKiiO5UYoO1Nq9txgikdYP7mwL3d5JJ3yMzobbmUBkHvR
         NAloQd05VY1t8ozXoxcqt9Ws2O90dHnMiRTaslUvg3j6AokwFwGfuDqgL6RU2Nj2HOrq
         LI8Q==
X-Forwarded-Encrypted: i=1; AL+hErEN6D7BAUHBZrFNnZmfkrARLFEaLdSQeNEkfNKxj9V5dN46a5+khne30qbVrwbOoRBbWzhX8KpPJx2v@vger.kernel.org
X-Gm-Message-State: AB4q+uEa5dOqTmx2sxAvvRcAPacAKMsFZygltrEJX6YPJ23XQA77nRtb
	GhC5CWQ13M/PJwpu0TfytmMyYf9B5s1+ogfAEyYwit84Q+Rg2pmWML2N
X-Gm-Gg: AZFdTZel6GMd4AI8tPvePytXfXVuBTq9gatjfZFOQ+SEjIbfTSDou1yfmfUNzSix4bZ
	rz/EpMAycsNzk7G/RuzUvl6qbJC8BcNY0HtYjhQIR70ZY0xdO9jHBnDDgXqO8jNfmYTUIu7eRT8
	j4eBmXK3rNaDeAedCtjbCeoysOT/B7u8i5yN9hc6B9OLgdYPpoSN0ZSN0NvdaSDKK0c3yLcJeaZ
	JKgexV54AxtkMZhulyGF25q0MeRkI+L7CCWZfd50B8cfXTxMuhJjF+VZ2liBve7kpImBa7JGz4q
	1S4UHDASDAE5A4SxF8knMfGcjlfiIIRA7K8anotj3tK7/S5oaPbERGHD7IK/1nf16Ldq4WDLf4C
	CdZLR6HZA/Ad+lH+lddopTMe7xhRXJxAMv9Shpv4V0IVxjsdFizM/7CJg/02Z1O7NajGSIwJfKM
	bZ4KTKpseG6pcZM4pLoAFbBb8jaJCe66JSSk09A9mkaCOxB5gNeW2UXMG9a2+HVwI+GlWoVg1Ss
	RCMTRGnF6+fxWi0P/quvXc5D32UdBBTEdAApLl8y3CdQF8uFSQ0Tia/voReLgycG39Hx42eaPcI
	nm2rPY32XjGLO4OjHC6xFCxb0RT8Wu35W5mt33R76RMdEhhmKS27KmiyGTg=
X-Received: by 2002:a05:701a:cc22:20b0:1b5:e9d:c641 with SMTP id a92af1059eb24-1c9b7db27f7mr24751191c88.18.1798535903970;
        Tue, 29 Dec 2026 01:18:23 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm88894516c88.14.2026.12.29.01.18.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:18:23 -0800 (PST)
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
Subject: [PATCH 3/6] dt-bindings: media: Add OmniVision OV13855 sensor
Date: Tue, 29 Dec 2026 14:47:20 +0530
Message-ID: <20261229091725.345469-3-123v.mathesh@gmail.com>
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

Add devicetree bindings for the OmniVision OV13855 13MP CMOS image
sensor.

Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
---
diff --git a/Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml b/Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml
new file mode 100644
index 000000000000..cefc3ecfbc24
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml
@@ -0,0 +1,118 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+# Copyright (c) 2026, Mathesh Velayudan <123v.mathesh@gmail.com>
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/i2c/ovti,ov13855.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: OmniVision OV13855 CMOS Sensor
+
+maintainers:
+  - Mathesh Velayudan <123v.mathesh@gmail.com>
+
+allOf:
+  - $ref: /schemas/media/video-interface-devices.yaml#
+
+description: |
+  The OmniVision OV13855 is a 13-megapixel CMOS image sensor that delivers
+  4224x3136 at reduced frame rates. It provides full-frame, sub-sampled and
+  windowed 10-bit MIPI CSI-2 images (up to 4 data lanes) via the Serial
+  Camera Control Bus (SCCB / I2C) interface.
+
+properties:
+  compatible:
+    const: ovti,ov13855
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
+    &cci_i2c0 {
+        camera-sensor@10 {
+            compatible = "ovti,ov13855";
+            reg = <0x10>;
+
+            clocks = <&gcc GCC_CAMSS_MCLK2_CLK>;
+            clock-frequency = <24000000>;
+
+            reset-gpios = <&tlmm 129 GPIO_ACTIVE_LOW>;
+
+            avdd-supply = <&avdd_cam_rear>;
+            dvdd-supply = <&pm8953_l2>;
+            dovdd-supply = <&pm8953_l6>;
+
+            port {
+                rear_cam_ep: endpoint {
+                    data-lanes = <0 1 2 3>;
+                    remote-endpoint = <&csiphy1_ep>;
+                    link-frequencies = /bits/ 64 <550000000 275000000>;
+                };
+            };
+        };
+    };
+...
\ No newline at end of file
