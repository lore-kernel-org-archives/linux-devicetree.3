Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255727;
	b=ACEIx19P2HeqEDF+rSQqNehtdSIMV5en6xZViD5s8XIzlWZD0vpFBRTc9b0tcet7mRsJ
	 OOM2ZlZ75F3fTLihnjHqLi9Zlye2qoJG4NieoIDqutpDqYXxUEz5/0ITMHFBTYHpDzxL+
	 xzgfhY7fLiIboe5uZmzlbztIsSy3DZO01UIVxmTy71/scV73YUtf0fWgGjxvv1TVaio9U
	 9uzhidjxAmNYrvYa/bAULsghBtYmXf0uCu5WKf6JREh970UrD0e/HMVSZLkLHQC4ROwAa
	 dq463+fV54tWBgcUsYUoeE11Vw5jWf743ESwS/0ZfAgpcNec+wPwBummk7VuxzT538w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5SuSwraB3A2rJ+eef524bz9/G9zBRh88zfM0uLgHn3k=;
	b=WAsUXzCtBZzr8czfvY+n9D3kss0HSy1ES9tuDr5PNstadbfcJdsIebienp6UQz8N7/tX
	 ry+exwr7Uz9pYR4f0XX8bBeLQXk2JEws88fWW6RtjMXaxCPBkd02G/QdgBHTRLCota5Kc
	 fv68VC2KeNadUKnQcBkWNDblTqqpqdcfHyZfrVMIeZU7+AbaKNN/R3u7A2rR2X/uKByWt
	 iPwUy6KjijDvQAsn1jyrMfK7qIlSotRQTGpPiUPgq+YmyTiWXpOeHqaGk3E4X4AcYAId4
	 8Bj6VymdEecJ3X/eONUgDKd70wFIbn4nt2PfFeLqFb/7WEmXY1sYQVUu0z752teSZHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iTy2TmDn;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5527606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 23:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5527606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iTy2TmDn
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so140813855e9.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 15:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796255725; x=1796860525; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5SuSwraB3A2rJ+eef524bz9/G9zBRh88zfM0uLgHn3k=;
        b=iTy2TmDnZjs/fRYTLhYzd3E2KXaWBRd2vMhZqX1fw9EBSOfoLTCpV7juKO/hMoo9wZ
         ZOGatfB4pRKVBpzskWefIMmCzxvkl+Agrjcm3LQa6ijusFIjcHr0Cn0j4/aMy08yLgmg
         KXlw4kBd5TkssAujbTpk7XZk5xoMfz8JYKEDglC8XKyG4Odd7boGDH4XGwl2ISVRUd/3
         MPVTU7XuhCHGL3HsfW/3GbRJ0ZMZr9jfJM4MkV9llcPDJkpfP4Z2IK8v1dosTEX1Mino
         5IZk98WP8nGPIgq/ceVhxTk8+Z6n9WQdkrIehOuQOnghYTtJxTxl+MHUZeHGHet/3o8N
         ekew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255725; x=1796860525;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5SuSwraB3A2rJ+eef524bz9/G9zBRh88zfM0uLgHn3k=;
        b=JmMNDlNhHbu5xV54hB/4TxrlqtW6Aclc9Tp3AIAe+9z+dP8OJHxPL47yBDF0kd2P38
         BGk6Nz7D8wOFvgFXiIjNbNtdaVncW/NSpCWF+KXohzncsCR3qRRczetlSBsVAGjmirtK
         oFiQaJ/007ZnhTmwOlWi9EEM4vmn3ODw7C9vULuGqGc4gUkixDWYcwKBFAlV+axCV9mh
         cz0SWjnMYq3x7mdXDP0pqA1oMFPGjC+wJmB7GknUQ4VWKT4Ye+xwNbnHwcPrg4RPICYm
         Ya2gQxe8n2E6PZg7riwxU/uhEjkHwMs8CY/my733u5m+hYW1b/1ONFQGCiZMc1DNGBYw
         XVdA==
X-Forwarded-Encrypted: i=1; AL+hErFz5dF28+JHIeri0OUNuZBrWfhMlzY8z4gjM31Vo4djp2HU/85lX1vqZcqc56PeMN0JI2+LcDk/T0Y0@vger.kernel.org
X-Gm-Message-State: APuU4Z8RlnnW2Dp5TF0Aio/9SpQsVpaOc0AB3IFAsu/RoojhlE1jxE2s
	pPJtUEY2KdpGol/8NCY5017acUPNnOz2zBqJOTLPUOuw30I0OISFYrU=
X-Gm-Gg: AZFdTZf85SaJDZmzeTdbNzukxO2NgtFIlDqR7aS0m2AMbGlVSN2Ck+Lu4MXaC7iyKWE
	q0H0I9RQxcmtLlpHsZIGDxd352+2SPsvxE1u3XaBAj+CuSUUCN5v5k8fKVj+CLq6cUcyt/M3+GC
	F7qgm2M/CSAobkmhnHK8FXY6TQlAqy/qyL8HLyEth5UYFqgY1DjVTub8AHhCWQvSy+HQ6y1ipXe
	Ml3PAMj9nGOGjI4aVanXdc/8oDXExGR+U2uCswqpFu5cg72vqRYiYnLxIi4wpHkdlCdyT1G+JHw
	0cmO2OlYNMt6QyeVFpEm+nchTgBvt0U9xvslTJg/KjwKNDdSqscDJ7m+d+wBGcn2rT8/QHxob68
	SuWE7ojkU+NmLZxUkk5WAd41TgeYh/4ju3LlPIuAX29zqk8rPRKG3bEwaPvr2P9sfLwQymq1DGr
	DD6+KjKFwhCLnlJ+4hgWwPKaUiVx+Rf5EvZR41IX+v0zoxd4ZBvBtMGqDptYBJN/zHM9g/V+/gW
	8OrE/pQ1Nk3c4nLqIBAyPH6QwV4Ik/fRf2VKPRfoMAPtFQZyXB8Sjv7G8EWwBjUHTIOx1cXsRpg
	/iomSsV/2e0EEP0apUsh8yGkak3Y2zfyxAokEn8wmNs6Sg9WJowLl/m+iqa4iYjz39w7HD//SW4
	BBsPaCokrkFFn3vs=
X-Received: by 2002:a05:600c:3555:b0:4a1:9663:7639 with SMTP id 5b1f17b1804b1-4bb8882907fmr856895435e9.34.1796255725203;
        Wed, 02 Dec 2026 15:55:25 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00daf7fsm25105385e9.13.2026.12.02.15.55.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:55:24 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v2 1/2] dt-bindings: display: bridge: Add Lontium LT9721 HDMI to eDP bridge
Date: Thu,  3 Dec 2026 00:55:15 +0100
Message-Id: <20261202235516.10007-2-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261202235516.10007-1-gianfranco.mariotti94@gmail.com>
References: <20261202235516.10007-1-gianfranco.mariotti94@gmail.com>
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

Document the Lontium LT9721 HDMI 1.4 to 1/2/4-lane eDP 1.4 bridge
device tree binding, including power supplies, reset GPIO, OF graph
input/output endpoints with lane/polarity remapping, and the DP AUX bus.

Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 .../display/bridge/lontium,lt9721.yaml        | 169 ++++++++++++++++++
 MAINTAINERS                                   |   7 +
 2 files changed, 176 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/bridge/lontium,lt9721.yaml

diff --git a/Documentation/devicetree/bindings/display/bridge/lontium,lt9721.yaml b/Documentation/devicetree/bindings/display/bridge/lontium,lt9721.yaml
new file mode 100644
index 0000000000000..88c5c75c0d49c
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/bridge/lontium,lt9721.yaml
@@ -0,0 +1,169 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/bridge/lontium,lt9721.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Lontium LT9721 HDMI 1.4 to eDP 1.4 Bridge
+
+maintainers:
+  - Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
+
+description:
+  The Lontium LT9721 is a bridge device that converts an HDMI 1.4 input
+  (up to 3.4 Gbps/lane) to a 1-, 2-, or 4-lane eDP 1.4 output (1.62 Gbps
+  RBR or 2.7 Gbps HBR per lane), controlled over I2C.
+
+properties:
+  compatible:
+    const: lontium,lt9721
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  reset-gpios:
+    maxItems: 1
+    description: Active-low GPIO connected to the RST_N pin.
+
+  vcc-supply:
+    description: Regulator for 3.3V analog and I/O power (VCC33_RX, VCC33_TX).
+
+  vdd-supply:
+    description: Regulator for 1.8V analog and core power (VCC18_RX, VCC18_TX, VDD).
+
+  aux-bus:
+    $ref: /schemas/display/dp-aux-bus.yaml#
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+
+    properties:
+      port@0:
+        $ref: /schemas/graph.yaml#/$defs/port-base
+        unevaluatedProperties: false
+        description: HDMI 1.4 input port.
+
+        properties:
+          endpoint:
+            $ref: /schemas/media/video-interfaces.yaml#
+            unevaluatedProperties: false
+
+            properties:
+              lane-polarities:
+                minItems: 4
+                maxItems: 4
+                items:
+                  enum: [0, 1]
+                description:
+                  TMDS pair P/N polarity inversion for clock and data lanes.
+                  The LT9721 applies P/N inversion globally across all four
+                  TMDS pairs, so all entries must match.
+
+      port@1:
+        $ref: /schemas/graph.yaml#/$defs/port-base
+        unevaluatedProperties: false
+        description: eDP 1.4 output port.
+
+        properties:
+          endpoint:
+            $ref: /schemas/media/video-interfaces.yaml#
+            unevaluatedProperties: false
+
+            properties:
+              data-lanes:
+                oneOf:
+                  - minItems: 1
+                    maxItems: 1
+                    items:
+                      enum: [0, 1, 2, 3]
+                  - minItems: 2
+                    maxItems: 2
+                    uniqueItems: true
+                    items:
+                      enum: [0, 1, 2, 3]
+                  - minItems: 4
+                    maxItems: 4
+                    uniqueItems: true
+                    items:
+                      enum: [0, 1, 2, 3]
+
+              lane-polarities:
+                minItems: 1
+                maxItems: 4
+                items:
+                  enum: [0, 1]
+
+            dependencies:
+              lane-polarities: [data-lanes]
+
+    required:
+      - port@0
+      - port@1
+
+required:
+  - compatible
+  - reg
+  - vcc-supply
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
+        bridge@33 {
+            compatible = "lontium,lt9721";
+            reg = <0x33>;
+            reset-gpios = <&gpio1 1 GPIO_ACTIVE_LOW>;
+            vcc-supply = <&reg_3v3>;
+            vdd-supply = <&reg_1v8>;
+
+            ports {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                port@0 {
+                    reg = <0>;
+
+                    lt9721_in: endpoint {
+                        remote-endpoint = <&hdmi_out>;
+                        lane-polarities = <1 1 1 1>;
+                    };
+                };
+
+                port@1 {
+                    reg = <1>;
+
+                    lt9721_out: endpoint {
+                        remote-endpoint = <&edp_panel_in>;
+                        data-lanes = <0 1>;
+                    };
+                };
+            };
+
+            aux-bus {
+                panel {
+                    compatible = "edp-panel";
+                    power-supply = <&reg_panel_3v3>;
+                    backlight = <&backlight>;
+                    no-hpd;
+
+                    port {
+                        edp_panel_in: endpoint {
+                            remote-endpoint = <&lt9721_out>;
+                        };
+                    };
+                };
+            };
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index c00d3612c9acf..707cd862d4fc4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15790,6 +15790,13 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/display/bridge/lontium,lt8912b.yaml
 F:	drivers/gpu/drm/bridge/lontium-lt8912b.c
 
+LONTIUM LT9721 HDMI TO EDP BRIDGE
+M:	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
+L:	dri-devel@lists.freedesktop.org
+S:	Maintained
+T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
+F:	Documentation/devicetree/bindings/display/bridge/lontium,lt9721.yaml
+
 LOONGARCH
 M:	Huacai Chen <chenhuacai@kernel.org>
 R:	WANG Xuerui <kernel@xen0n.name>
-- 
2.25.1

