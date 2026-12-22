Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949947;
	b=NAxxvxgL9HFBuGG8f4q/vnqffFLFJXNkxAVJVXoajvjkQY8Mge/1MQa3RA8lfPUxeQSG
	 lr3aLaTQojx0g48/TeEFC1kwc/tOaFZ1rvILpPnlKNILwPgXZlFC1wkMJaGudw0TjKQqp
	 gAZOO3A3C3OGf66muMjzZd8KfMkA461c2GR4/ylOrsK0NnHbUL3C/R691o0T+JlD85QmB
	 4JJOlgdRXCWyz/x+8OjEYUQZTn/Epx8Pz9Bs4ZAzcHGvdba92hU5vHTH11Rsh/G/3IIxN
	 qCrPMCdTsChPO5cv3LhcRbNBwisWLFRDAv0WgdhJA/W0l5W1t+vouYJNZeLYIb2xHxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=fF4sHlNBiHOEqBJ8SZtqFfSwL21M974AoO4U1+gpvlk=;
	b=qfOOZJsRMk0p8u/YHXe2gT62+DBuQ+2a/jVNx/gg2udmdGXm4G2LxLcHAGEcqJJQaN+t
	 NjzXovf6GQDDHy75noOG39EOVAe2aG2lHctIEcs6PjGUU0/Tt3r9Dt9/g4/p37HElr1Jd
	 Fo1XeVm99JP6l8KBV+nBmpGeKXYYGAm12ZJ0oK6FvmrbTOo3wyZikZj8zEmNV9/YuUR/t
	 dDRMP0kxk0q7iyb9TRgXvDgeQI3hntwk6r9QFRFqMag8QofssHvty8TA+9QVhJDB+mqjj
	 JUbVuor9GiTgK/sR5Cwz3Lt2xheicr2dlWsut0ATxPuy827qLGHzEgNjDzoFdml1qEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b="M/Z17pww";
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BAC5606A6A9
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 14:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BAC5606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=M/Z17pww
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55995a9ca3so105505466b.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 06:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797949946; x=1798554746; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fF4sHlNBiHOEqBJ8SZtqFfSwL21M974AoO4U1+gpvlk=;
        b=M/Z17pwwS8DDtzweOrcbPftC+cpi9KltraH3cd7Lrs7jgyHlGTWzgIKT9ZfVRMWXhx
         pVk9t32mLCAWu9ojD0F/1iTQeCALkUk1Ahob+7AGKiuz6kMaXzjXXtxjGYIxrrCccqrt
         TsIPPqyfDLPqkMJitRCdAQdjslUIKIpJCL7ygwW0kFpoy+tj7R8MAw03pDrTpkEDhT2u
         fGdh2WWMEporj98m4lD1ZI0uu6hfUkOjUAdM5yJkrcnM4un08UfqnvwqRw8RZdFGRvmU
         VQZzo8SI+9U90YT0o4lVR8nfwzZi+RaOHzroCUTzsAhn0862jK2Y7clP+U1tsx5Rp7BP
         xWCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949946; x=1798554746;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fF4sHlNBiHOEqBJ8SZtqFfSwL21M974AoO4U1+gpvlk=;
        b=nBrnUha9xuS1R2m489c27ryOWjQ0mH9bR9g2Dxk6r1JWawyKITbE0Y8S2N0l1vdLfO
         tQmTs9/nZoSRFwLi0Yrv/TWipCG2luYIHaptHq5+pa8q7baofqlXESB+GfqgnzlzxgwA
         eKWeMSePGazMAMEp+foHsvkzdXtPwNXX3A8X0drFnkGgj5ZWJQ8Q0L0YxSpbo7CoSuoo
         gD6WkwOCYvAlxpvYii8k90F43yqUYky+cr+8umI8ctwap6xt5+BUAdEKV6ZbUL0qeUnE
         HiITidBqUUNJZdGG+nnsFriZLMQowBG6e8dKUt6NYibcyWpJpnSh9JIzOLlPPXn9p/IV
         QBQg==
X-Forwarded-Encrypted: i=1; AL+hErEAl+8uva4BAnOQ0VXRE6B9QQ2skG2MeDmRMAIQaZjkNd1MeHAIxsh5D6qF+rhOEMIRPRMAs3YgwnUn@vger.kernel.org
X-Gm-Message-State: AB4q+uGqhH7Nt1e8OCC41W0ijL2OwzXzIzqfFGnPegHGgduF9+rZ0wzD
	1XsuowZftJRRll10I2sK+jiw+ZE8UyeJVF2mFlhT0257z8yqLOjkj2tfSPIJIiHCN4Q=
X-Gm-Gg: AZFdTZeYuYJmhs1Xg85A8y843V823YlKXE0QtjXL4ilYOAu0nwUuEGrSwouDB6g/kOe
	Ih0xnXKnJCw5hrAAVPZc7VGhPj2E5ecMdh4TJOaSLjbfGweiP9GcGXoJXR9VnM2FEFqhj+F6IqW
	bpYV/OPU1PiiEC5dyfW7atEz9bWsY/wjcDJrFwv8BG6wItUA6cZ+x6QTp6TByssfNrJudnSxjwB
	fR4HtZGwXRjCvrld2MwyCfpeglKPSn6jQdkKLqiMDJw9nCdic5j+E6Ss6Wipa1Ob/T5pVqxQIEn
	/cv9ZlqU/oZS0s2WYqwc56i3fhXwQ/adv3RVNukZmzhsOCOmleMtE1JLB8CJ34Wp52lkbHl154F
	5VpGtIhXJR8WY5OL42b84XnGA+0H1genr+2auUU8LZeY4PDelwz7vxPcCH8E3Mt7LCKGkVS7++X
	QBU5wz+7YwYbRJbMWy2LqKtIyzCyC0y/IP+3KMTY8rojLaVN2GGuz313K9cl6m9nyKX0pdD2xCu
	f6b0/QImRQoSSRCGORA+DDLl2PNmRDb6BtAw/HFKpWc/3RYVw2VUxonXbov4kYy/L5iHheX/oct
	zMHhiTAxYvOUOob+EYS1f3Q3p9i+yBEzB6w4U6cEtPFvpDFihFQ1+e8VtGdc5RS9Mmq4TgEP/b6
	pbvqGZe79Ue+qgLUi3Lc+7M7k3GKk
X-Received: by 2002:a17:906:478f:b0:c56:bff3:7741 with SMTP id a640c23a62f3a-c59ea923795mr166164866b.44.1797949945676;
        Tue, 22 Dec 2026 06:32:25 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:32:25 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:19 +0100
Subject: [PATCH v2 4/8] dt-bindings: display: bridge: Document Pixelworks
 PX8618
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-px8618-v2-4-5b8052d07339@fairphone.com>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
In-Reply-To: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=3483;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=IyYf3RBIUB008JijrECAvqNTttiKCCR64IBkbhSCW7s=;
 b=sNmATVcfZC91lX6iZawW6OECB6P2kPPiluSSucy76K8VSzMuCegN/76njm5LTqozRfomaOJRy
 Wcr7nsc04ADCShcX5jN60FS4TFr+lL1R1ddKLEnorE4YoRFkr4n7Nio
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

The PX8618 is an IC that sits between the SoC and the panel to provide
adaptive tone and brightness, color accuracy and HDR upscaling.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 .../bindings/display/bridge/pixelworks,px8618.yaml | 118 +++++++++++++++++++++
 1 file changed, 118 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml b/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml
new file mode 100644
index 000000000000..34334fcb9896
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml
@@ -0,0 +1,118 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/bridge/pixelworks,px8618.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Pixelworks PX8618 DSI bridge
+
+maintainers:
+  - Luca Weiss <luca.weiss@fairphone.com>
+
+description:
+  The PX8618 is an IC that sits between the SoC and the panel to provide
+  adaptive tone and brightness, color accuracy and HDR upscaling.
+
+properties:
+  compatible:
+    enum:
+      - pixelworks,px8618
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+    description: Clock connected to XIN pin.
+
+  reset-gpios:
+    maxItems: 1
+    description: GPIO connected to active low RESET pin.
+
+  wakeup-gpios:
+    maxItems: 1
+    description: GPIO connected to active high WAKEUP pin.
+
+  ready-gpios:
+    maxItems: 1
+    description: GPIO connected to active high READY pin.
+
+  vdd-supply:
+    description: Regulator for 1.8V power.
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+
+    properties:
+      port@0:
+        $ref: /schemas/graph.yaml#/properties/port
+        description:
+          MIPI DSI input port
+
+      port@1:
+        $ref: /schemas/graph.yaml#/properties/port
+        description:
+          MIPI DSI output port
+
+    required:
+      - port@0
+      - port@1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - reset-gpios
+  - wakeup-gpios
+  - ready-gpios
+  - vdd-supply
+  - ports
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
+        bridge@26 {
+            compatible = "pixelworks,px8618";
+            reg = <0x26>;
+
+            clocks = <&pmk8350_clkdiv1 1>;
+            assigned-clocks = <&pmk8350_clkdiv1 1>;
+            assigned-clock-rates = <19200000>;
+
+            reset-gpios = <&tlmm 40 GPIO_ACTIVE_LOW>;
+            wakeup-gpios = <&tlmm 43 GPIO_ACTIVE_HIGH>;
+            ready-gpios = <&tlmm 47 GPIO_ACTIVE_HIGH>;
+
+            vdd-supply = <&vreg_px8618_1p8>;
+
+            ports {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                port@0 {
+                    reg = <0>;
+
+                    endpoint {
+                        remote-endpoint = <&dsi0_out>;
+                    };
+                };
+
+                port@1 {
+                    reg = <1>;
+
+                    endpoint {
+                        remote-endpoint = <&panel_in>;
+                    };
+                };
+            };
+        };
+    };
+
+...

-- 
2.56.1

