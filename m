Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611169;
	b=sS+T/H69EFMxxHoxZWwuZJd26mGCk7JY7Mlc2Sq6Tr4C3nCTh13ElwBLKgcXzrV6Asyr
	 PDOpSMwSNtG75c/p34reguF4yYXY4m+BtvLb0yBD0NcIaQ+WZHxvgZESKT5NCbkUO6Nma
	 ksHJs0+E4l4XNeroNOFlA2akSdM63hxG8FWrlpfIleBGodWmm3TDmXQETmyHaRr0H7AXc
	 akYw91D7adDiBWQ9cVbKeqxKP6y/56yz+1/TIYu2vz0xcXmABgWUp/5yHk/KukfO997mo
	 DX2o1IX3dkLEh/1VhREuQKrqMrJOATYK6C6kei2SQYDpPQjUUiSrgaurHgAb8wpD5mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UaknXzyRgWK9mSUoAF9j+HngEq6GFjVjxP7KzIammDQ=;
	b=KIC3fr/RABGaQ9ul0vki5j6eCYGsj1kWTRBSvxaFf0Z2KHPVK+XvWQOCLMIbGzvagfEh
	 Ede5/gcIKFcswOlWVvV0jTGFWVNkF2DHOGgjtLSaL0HEqHQtVDVRH8w6IYVvMlprFOWR4
	 I7jZM90O/AzQTlyNkCJpblrZMiMsT15714PltBjRrvUbOz/p+lRlaXg/QZI1tUxjBVwUv
	 mVPHh+JEOvTZj3i6fytnXjoL+AMnQQaQZPGd9rsijaAbGEoKd25oUb4UjzO176MK1ggVb
	 /KaXthZloaftgus0icXa+hXEJofXQEEcecgPA6GNnJuG+0+TCNLQN5KwpOfczwTiOaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hTMPfcdQ;
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBAE6606A684
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 16:26:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBAE6606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hTMPfcdQ
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3aff917a861so18104431fa.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:26:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611166; x=1798215966; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UaknXzyRgWK9mSUoAF9j+HngEq6GFjVjxP7KzIammDQ=;
        b=hTMPfcdQXssaB7r6eofvBa+isSJTL+iYc/Ds3kwTKfNAlp9AWjpDJ2J9OlyrtGmwXI
         8U4+5N8W/LroiLHc7QsOX7mLcOZmcGJI58kDfOzTPWv6QtQaDO85nh9ga2r2r3L96wy0
         WrpHQcX2jIpoE9lBdPdGUV02y/HS5x+mxU8bNdLmO7MMfzqF4RyStBCi7dPriXVPJ/Xn
         3MhQfmDGy8sDz1MyFQ4Mezi62pvFXWcaHJmrVo9nXTTtwv/sWU4H41CXZOQKBHPBIfUA
         SRnci0GA8lsvqN4cktuaAgH9b0x9A3gfuvju76lKXDsS+B1N++rKW3+Ukw1Iqy5TvQ+t
         56Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611166; x=1798215966;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UaknXzyRgWK9mSUoAF9j+HngEq6GFjVjxP7KzIammDQ=;
        b=wWkIlgZMeRmVw9cNdmlcM1rBfX5CEs+Npv/JxrsQAYeLue5Xyb8QPrpdXv1oN8lR1H
         smoXq9PTqubf295ND0iEWKiacMpsQur0I6JpxJfigat7KcXDKP/qViatgKvgpZq1EieN
         dcvqSCAGNlZxIIn+mIWKH0IfiCzdHwbz3+zV2uS0Ljh8d8TepNWSz/eGTLR9xPI46b6/
         95iHsKZCib5eH21bZ+zKpCquViJULhwIYeCyftgfZKtizP+3twZKnUm8STQoPAcad2uF
         HUw6oJSt0TrBz25Si/CQ1GaKcBTJ4ieuU7uQucvYDxN5ir6BCnqJmrQMKt0rhzFfQTx7
         ZT3A==
X-Forwarded-Encrypted: i=1; AL+hErHuJNgP20E03mPndLuWQHzrCJBfCWM7YHnIIxXGTcQ8flz7jZTY4RN6BD4fCJ4MQfvq3nAN3Vho+i+/@vger.kernel.org
X-Gm-Message-State: AB4q+uEgFprmmHvPM1Y1+4MpbIQyVMp8Qp3z7Prlh6sAXlIgPKpjZ5UV
	ck66Fq52MSQ4l2pP5oMh9gtfxmzafizAu9ysDtJcyprqEy/f5NmXzBnB
X-Gm-Gg: AZFdTZd6ZxLVW/WrIJK8TltarvuAwbJuNhFP8YZlqU60My9sPwdezlx0Rq9EVy5z+hP
	oYVIwU0IcExK0h60XtK1N8TxuV0T/n1LRmTK3BQxlfUQtGae3V0tWdVuH+Q9Dd7Lu+PORblrPs8
	D8Ty8+mIobYxkdFN/0kGr2lZRYrle5ugpRS5vn7f/CXmsaUWjWLyc6yNvIvGvzSG3Mumztcaiay
	lYaVp0y5jOfUGpPGFGVBx44oPcxtIjUIBKqHSPc1zCdw0AHz61i31alB74JX4gC83g537WS+Fgi
	5WloS6ET3M2WgensV5e7QNEBygL7kIrhP0kYrjlzkscNi6TXGI2Lr8d/OFbzpD2C0pyiDfYqyxd
	j+b96QwLCoft55v0IHwza3m2u+hNgEHlg5zWoLO97OuPfysjcy8znCM4B0teInKQQZUvOV25Bfe
	WEVV6Oo8ArnvFy9CEjDYUBbucusB8cCcLi2GzUrEQC4avVVlCChWfx7Vc0D022Vq0ohv1/xA3zB
	ztNUQRBi9meJUg+sH7WmULI9Bx1UC1ZEKv4BpSfLxTeW0hEhpBp6r8VW4VwZzmVNkFAB5tnhgPj
	Jm2Gw2HRdWO17ny9AH6mvJePWm4ZmAmPfLTsYplQcc/7cBqXNSlAEcMRl12Zj9D+2+3xxCyyQXF
	bX2WpgU36Bx1odhSvXz90wEhjKNh4UEs=
X-Received: by 2002:a05:651c:3135:b0:3ac:a2b0:ac56 with SMTP id 38308e7fff4ca-3bcdf897114mr8122541fa.29.1797611166042;
        Fri, 18 Dec 2026 08:26:06 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bb82c1183bsm12371331fa.24.2026.12.18.08.26.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:26:05 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v12 12/13] dt-bindings: display: tegra: Document 8-bit CPU parallel interface
Date: Fri, 18 Dec 2026 18:25:06 +0200
Message-ID: <20261218162507.144870-13-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218162507.144870-1-clamor95@gmail.com>
References: <20261218162507.144870-1-clamor95@gmail.com>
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

Document 8-bit CPU parallel MIPI DBI Type B interface provided by
Tegra20/30 SoCs display controller.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../display/tegra/nvidia,tegra20-dbi.yaml     | 97 +++++++++++++++++++
 .../display/tegra/nvidia,tegra20-dc.yaml      | 15 +++
 2 files changed, 112 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml

diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml
new file mode 100644
index 0000000000000..e657c9eb3b744
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml
@@ -0,0 +1,97 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/tegra/nvidia,tegra20-dbi.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Nvidia Tegra Display Controller based MIPI DBI Type B interface
+
+maintainers:
+  - Svyatoslav Ryhel <clamor95@gmail.com>
+
+description: The display controller in Tegra20/30 SoCs features an
+  8-bit SPI interface that closely resembles the MIPI DBI Type B
+  protocol and is referred to as '8-bit CPU'. Each display controller
+  provides two such interfaces, which can be used to send MIPI DCS
+  commands to initialize and control the panel while image data is
+  transmitted via 16/18/24-line RGB.
+
+properties:
+  nvidia,interface:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description:
+      Number of DBI interface used, 0 - primary, 1 - secondary. If
+      property is not set, primary will be used.
+    enum: [ 0, 1 ]
+
+  panel:
+    type: object
+    description: Node of supported panel driven by the bridge.
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+
+    properties:
+      port@0:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Video port for RGB input.
+
+      port@1:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Video port for DBI output (panel or connector).
+
+    required:
+      - port@0
+      - port@1
+
+required:
+  - panel
+  - ports
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    dbi {
+        nvidia,interface = <0>;
+
+        panel {
+            compatible = "hit,tx10d07vm0baa";
+
+            reset-gpios = <&gpio 175 GPIO_ACTIVE_LOW>;
+
+            avci-supply = <&vcc_2v8_lcd>;
+            iovcc-supply = <&iovcc_1v8_lcd>;
+
+            backlight = <&backlight>;
+
+            port {
+                panel_input: endpoint {
+                    remote-endpoint = <&bridge_output>;
+                };
+            };
+        };
+
+        ports {
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            port@0 {
+                reg = <0>;
+
+                endpoint {
+                    remote-endpoint = <&dpi_output>;
+                };
+            };
+
+            port@1 {
+                reg = <1>;
+
+                bridge_output: endpoint {
+                    remote-endpoint = <&panel_input>;
+                };
+            };
+        };
+    };
diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
index 77ed36ae881f8..f0609624e2fd9 100644
--- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
@@ -76,6 +76,9 @@ properties:
     $ref: /schemas/types.yaml#/definitions/phandle-array
     description: A list of phandles of outputs that this display controller can drive.
 
+  dbi:
+    $ref: /schemas/display/tegra/nvidia,tegra20-dbi.yaml#
+
   rgb:
     description: Each display controller node has a child node that represents the
       RGB output associated with the controller.
@@ -170,6 +173,18 @@ allOf:
             - const: wind
             - const: wint
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - nvidia,tegra114-dc
+              - nvidia,tegra124-dc
+              - nvidia,tegra210-dc
+    then:
+      properties:
+        dbi: false
+
 additionalProperties: false
 
 required:
-- 
2.53.0

