Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436246;
	b=093Uej0VIHJZRtkteFXANcz2B0xHaJpDMpKTLpnAL2ii33S5MAfOyffdwmjQIN/VT+3r
	 DcMG0rx9QaLouZx8DNRLkxSZQPIVQgGpISZqGEI/iy8Xg47TU/n4FmHI1WkXCj91kotAv
	 gW9wGYIFtBeChl01l0dGTirht8/ia8Lgph8mLaDTdnWPyzHjpRVKgZvLUtVIckXsASwHg
	 QwJP3XFsPTjGd3nJOfZ/vY26PYhe84qBoVRPDQhWGSWpKMDpBxFQpdAmk3/+AWuM8l4no
	 8TLB6VHWp7fZ14taEfwdsOJy3l+n8J1Z3tIKa0okYNa2o0RO/CYI5uDY3X+1jkwKSbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/W8h/WdNXYIq71T+D3GRJv0e6o/o+mviQSbDdupt0x8=;
	b=q532JpX3NdZ8i8BZ5/avI3koYJPnGVmgOcEJdh5ri0nmRu9fNx7KQKEI1qyUa55kgiRi
	 arHrbjHeHC1IDAJInMHPMYjdMyb/RESrHCNR0xqdfw6ksIuooZ2dmC+0ic21EXE7cfTdU
	 FW4HTgF+AP6aqkiVKKSeNb8wgdkSY5j0uMa+LiGJRem1+9rzWvoc6mVijLKyStZy9RwTQ
	 DZ0tNQeNtQ0Q5t2VkZCMgpOGivvLSYs13fuyJTj4DDVlx7W6AOUCeER0j8OJvgKROY1CW
	 Gn5y/YCMd2KDH+/20EONrAXrCHyDCtd9EqrsypfoxPowDyWMxCvL6hVWgH6vlpkNzhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rdt9uTSg;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE6DF60A2606
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE6DF60A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rdt9uTSg
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c3a7a72f4fso1356764e87.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436244; x=1798041044; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/W8h/WdNXYIq71T+D3GRJv0e6o/o+mviQSbDdupt0x8=;
        b=Rdt9uTSgMqGmFPuaBCREn/H2C7AuaLx/EGj9k8U1hOVioE8aJsNKxoE1mTQ/8jbPK2
         5Jj6Liyv+OHoiL3nTcB59vRa138zbEth9i9bRX5PPfFMLyqPmy3PC9cQLBzPZK7SJsW/
         3kxVkeUe+bc1Uxgnie/HsGDCzJrYkT7Na2LCXj6QwjWz9V0BvBW+F1Ja3oK+E50mMZLF
         VDOdAzSepXQQqbZErP69IGyboa+XPvDCmVkR3FFBta5VnP2PP5YhwnwFDz55bM0HzoR8
         aI+03v0MF293xZjAFtydTjlUsD33Ayo+tuqOaxr/GBXmEV2EOGnRPClYsi0JhNOS6VGE
         YjDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436244; x=1798041044;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/W8h/WdNXYIq71T+D3GRJv0e6o/o+mviQSbDdupt0x8=;
        b=J2DkfiXTI8iDBbejphFz2g9QCd1OZj5lDo/SmL85UlGOpMgIzGvewgrTjmywvfPgjU
         Cwg6b7SipT8ju16KV8UZyqfmP2brtFnnr53kotRJiKH+YpsPgnuZzBYTQVR4wYmBhGEa
         6gF7KvhkijXG1wekwQyi675AdKbohussuNml8h3kCDwUk8aexHyOhtsZ01I6zNSzr1Vz
         NERlBngqqUnvNTCDgJMeePq3IE/zJBwsqcTrP5lSUubPgn8SQNi8QR2N61RDacl+5R9L
         YkAxgmfe7z0wpqLEhp7T5xIUR+kBYXLPvYz9zZ5rMCBoa6WvZbBWM5phyD2IZt2PKjNJ
         /Mxw==
X-Forwarded-Encrypted: i=1; AL+hErHOHAU9a/4SmJpNg74WnauOh5b+TUqLNvXGX7Y0CE3RgjITWWwbcVzpFMbAFusiPqDj9AVPXTWFHY2X@vger.kernel.org
X-Gm-Message-State: AB4q+uFy2qxvzjNMvw4Y1TZal6aMMZXqFlGxdzER4jC+1+KG430VEMdt
	rWkUXRj0uZwWtS746d4K9f8Bv+6/1eyNcNcijK8/6Q77XM2vrhRyFv+e
X-Gm-Gg: AZFdTZdKAV6uijvEzXqjknzchLybNB5KNWbiw65C/sy52kH9xcotxe/Te3Nm/Dj9g1/
	PD2Gk/RioJwa3vG2nI630p17X/Qj6rJBAKxFnZZgLUlUMS9jCRr676Tbpp64HVJfU44Lsrs6T9M
	Qy7Xtw77ST+Knk5Up/ucua3tt/JkB+B6iPtgCpA7WtWHnfpzprvcjw3GLkVkq5Db6c795MOJ4CX
	yMtrzTEoFxIZ0ZWtyAOLZZ94w1EsnGYVosOzqN2AEd90Yvp27hVaIxSl0wjkDSAfxOnbJiMa05g
	ocyioTxYVZVj92M9mEbSh4erOnVYoEuB6SgipCgQe7y+XJpLjUy8mN/cxrwsXoxr1GgRs8yy6Td
	1YN9ngliRAlAzzv0JTqMRtnJQMMDp5k+1sCOFCQmcbjW7bLouOPs0NW82KcLN3U3Mfe4Tim9/Nj
	B7uQG96L9nZZDYa+6MaPNFRM2nIo4TiPAHtoHgxIeM9pUSgZkzlo2b4qZP036nFnULZg/5VockM
	fQeU02fbayCC7o50ze4Gbhm8mMoQMrEh7/J0wuydHeFpnhcJQL9vF8nMx3sfYyGCxSd5WeW9WN5
	BgBBM2dFWgkhicia81rS3+8dFAcSXeFuXEU8L246CiWz84GuQqXgSjIqvjlbSnk/8PGZZkZanF/
	EDKiu87m+X8yNL48nZcYfmwK9WbKuXVI=
X-Received: by 2002:a05:6512:b92:b0:5c5:4a98:6b6a with SMTP id 2adb3069b0e04-5c54dbc1eabmr787627e87.8.1797436243786;
        Wed, 16 Dec 2026 07:50:43 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c555607d5asm75285e87.73.2026.12.16.07.50.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:50:41 -0800 (PST)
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
Subject: [PATCH v11 12/13] dt-bindings: display: tegra: Document 8-bit CPU parallel interface
Date: Wed, 16 Dec 2026 17:49:55 +0200
Message-ID: <20261216154956.405944-13-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216154956.405944-1-clamor95@gmail.com>
References: <20261216154956.405944-1-clamor95@gmail.com>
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
index 0000000000000..fff34e58756f2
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
+                bridge_input: endpoint {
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

