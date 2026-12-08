Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733729;
	b=amIRKZvT8wzvj7qltR4Zgb83X7fLwumu01G8IHCkBFecxCio1IRx8kcBmjmXj0l/LVp8
	 kj7h0mEfRAZ8gTPRjBhOymgOj4F75wTDQ7hxDAJTgIxGw5NNyuATuKK6gDzmu9ZzPi3oK
	 TlFY4d4NI8K7ppUcO9gFB4xlu9Iqw6xfnpt5l8ABrbFjEGnuRl+bAhlr8bgqfNm4shT4S
	 Y9i9e/6nVRG3G4h928VHRLSb8dE+GP95mAsmA55LgJl8rVWGwA2rKWWVhbwJBPe2//MtE
	 UFbbcuV7nv2hgrPhpZ3KYkFS4Pq+ZDWJNhyeEtp9Td4sLcqgTM4ed6MzcAVFGaoW0pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1z7RmYK1NjDMEO9+xJDI+w73bgLEkLKZ4jmIOyAvUDw=;
	b=QTZTLh36DCgrstkliNw7AswYCJGOLIqyqDmRW0vAylgaKEtv/mn04oxgp1r1znRDUojy
	 yobnC3NjaPLBMwUthDS1v5UeLUwJOzIoCOV+xXoT6PM5jX5FGMGtu/ftgmTfwxtk/ZY11
	 /kjxxD7eAzNnIn+reedwYTZofUoULxDy6WVi/1VPjtZCi8ZGpgh5SuSfL+2I8aogPIkfK
	 3YOTlt726h0rvDa/fD+BryhQGGeFzTuTXSclcDNVSkdQ1QCQ0nnw293eOe2Xq3BaQXhCR
	 ElYfpx6GCTSX+5IyRaRvpwSRePKv3Fv80K6FWZzOGnvcp91C1Uw+ToY14wf1I9tWfjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ltoKRnry;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FCC660A2606
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 12:42:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FCC660A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ltoKRnry
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5572edd73cso148771266b.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 04:42:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796733727; x=1797338527; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1z7RmYK1NjDMEO9+xJDI+w73bgLEkLKZ4jmIOyAvUDw=;
        b=ltoKRnryFy8JqH8y6ZNCx6KVZmAxtZzjmKndykiPSzRusmVC7jDI6mytst44rvIlfH
         woAaUbCayX24x/0rcTisYifWqTJOhK9Loony1tAtWzi3hCe3uvcCH5PMQ0YPClCNPV7z
         awHjxHD8QbbX+f/Ap/QrF6blhBHTTE7bCi7p9TGBeWSf0222nM2SUE81tBSHHhi10gwz
         CbCWNS1cNGV0H9F/D/h9w0gEFYkm374YISsMO0DGfRDBkhiZnJGFE4ZaDEpsrHNDGKzE
         IFtI3Lul1Y5lyhUNXC/oUi8ADHXnZ0hL3xqzaUYgE49kLLVzQew/pQ2Fhkcon5W6yWeB
         QuPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796733727; x=1797338527;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1z7RmYK1NjDMEO9+xJDI+w73bgLEkLKZ4jmIOyAvUDw=;
        b=QbVBUqDtTSwKeqkDGxSvFo0vw524U9HmPY9jO6BbMsXbcAVgv4GokTQbeLchv/0Mau
         9/gMkxuXlMLvDOpquDfBON97GpzkyQT7GPQJwtWNP+cNarea8apYistN/RUhLv5ShNcA
         cggDBIxq36z0WVg6+/pLKBjpfNNUh9SrWeUQrsPB/oWvOtQIrXjkg52DxWxXpuTzGHvP
         Xi02JyV7wvhGpO6jU0ShkZhN6SiTCin5OOSTW3H5qx4CZ20IR4AWkhHZSReFFOKykl/o
         gEEBTcUEHUShhWKJNPsa8wqKYQ9MRBU646yUZROzP8LAlZi/zc1rR0NeJeLI33JSfjnI
         WtVA==
X-Forwarded-Encrypted: i=1; AL+hErEaVAbg7ktTvzQbHXX6fS5mDNBLh8+BeHj7sUjom1axZxCecVjcYQwVuoIpd7nnFLSLx8M0j+s717zA@vger.kernel.org
X-Gm-Message-State: APuU4Z+UxboxvHLexFjNB/48xSfQ7ZR/BgMQgZsH35CpqwoTHClavEQJ
	pRN5N+60HnOZCJARxsA4nZ7Pn1oSBbJgmzpix2bvoWvkU0FT5y5aYNL2
X-Gm-Gg: AZFdTZcu06wvR5EKYz6mlxHKLxdJakXj1E3M+P+A9sWh0ac97LUYd3vTcFoUMnsPPpL
	T/koG9inmFSciEIEhYUOBheHmBTkRtUDePFhkvIniAbRtWr9Q6LiiD0wozDrRApoCs7Qy78vGgn
	H3Emkt4IP+agdGfgvVpkPebVmvFY/RPfAYCt/EALyqYhRbK2v6oZAC0ySpf6Bn9C7P6TzQzNkG5
	xYAaUYtH1rIOuOUoVoQz/AD+ABCXfGb9Z5XYglrivc8ymiEC08IwfnKYycQN2SAqFEHLnovwUZe
	AsHtqJ/YGZI8FX9Sz585ai2LJ5ErLKXwTHKuWDw6Dm71CR2ZMppSsQQfmhowyKPV+3OOFvBWTkf
	kXIvp8JV9M30cPbWoO0yfBHRdnMMZIyHCAUZvKz9qj/xM7mSiqa7xY7EH1wc//UnyxlAckbfuc0
	8WKZLVf0DL/t3N1kyg78nYlsME0gyhOyMxebamwOCplqE8zxRUnZruE6extwY4yJlDzM5Asmw0Z
	Pb2zJe1zhpByGOhnNj53KI5nKBis9Cb7j6Dfqk3ZnR3I+f5l5eDWGRlK4rKn2Ym+xUHuJuUDLbS
	gCI9lL764reeTJHy71O4XE4MaH7WRnB6Q7jTg7r7MT/QmIOFd6Z/hVF39GcbVlJldh2ZU5ZLvSI
	kP6jCLg3yPw==
X-Received: by 2002:a17:906:8305:b0:c52:75bb:c86e with SMTP id a640c23a62f3a-c5275bbd3e9mr547675566b.26.1796733726941;
        Tue, 08 Dec 2026 04:42:06 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b7624sm513146866b.5.2026.12.08.04.42.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:42:06 -0800 (PST)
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
Subject: [PATCH v10 11/12] dt-bindings: display: tegra: Document 8-bit CPU parallel interface
Date: Tue,  8 Dec 2026 14:41:40 +0200
Message-ID: <20261208124141.181932-12-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208124141.181932-1-clamor95@gmail.com>
References: <20261208124141.181932-1-clamor95@gmail.com>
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
 .../display/tegra/nvidia,tegra20-dbi.yaml     | 108 ++++++++++++++++++
 .../display/tegra/nvidia,tegra20-dc.yaml      |  15 +++
 2 files changed, 123 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml

diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml
new file mode 100644
index 0000000000000..6a34202f80765
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml
@@ -0,0 +1,108 @@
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
+        $ref: /schemas/graph.yaml#/$defs/port-base
+        unevaluatedProperties: false
+        description: Video port for RGB input.
+
+        properties:
+          endpoint:
+            $ref: /schemas/graph.yaml#/$defs/endpoint-base
+            unevaluatedProperties: false
+
+            properties:
+              bus-width:
+                enum: [ 16, 18, 24 ]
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
+                    bus-width = <24>;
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
index 69be95afd5627..a014bf0dd508d 100644
--- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
@@ -76,6 +76,9 @@ properties:
     $ref: /schemas/types.yaml#/definitions/phandle-array
     description: A list of phandles of outputs that this display controller can drive.
 
+  dbi:
+    $ref: /schemas/display/tegra/nvidia,tegra20-dbi.yaml#
+
   rgb:
     type: object
 
@@ -155,6 +158,18 @@ allOf:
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

