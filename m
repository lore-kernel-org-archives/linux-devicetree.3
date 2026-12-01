Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122965;
	b=Fjjj7y5VYi9wTZWmZClLpx0X9L5RMkWnhdmcL6PduVpocCbKIasV0yLxsBRXEnbULhCe
	 mbZ683d7uOKnK0W9FZVFcrszjWYChRiucXwbIXZ5jy2m6fji0ecU7Kqoi08Gsd330Gd21
	 Sw8z+9yD9xHhmQPGL6IRsoyZCl8pbFYeSNVr3v5hszeLlE724H2VbPohn9fBQb7av93Li
	 CQKWekmrShn0Aq8rphRbYYIN7NR3/8QDdWoKBxsmxyW+RokNVFhyg2AJ10geHBPFY14dw
	 f5F2hdbYowmqPxM2ciu7xSA+tQy/O0kAhZst2jWhEtvuniIWlRaHiN0XbDXZ1vK28PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gKweadrzr19q8jYO3pdqOaKAxxOrYwo1gZrhFbJK2yg=;
	b=x2to88vKPVByhKnWhX/JQgwfWBUhouHURlxcM8GZak8BdVOsExT4weXODxMyu/dTT+hF
	 i5//NeGvDM0YGnvNi+uvi6LfyAExUyhPSDsQme4h36sD8F0Ck4M7lpmgdTnwm2HXjJxLb
	 iVR2FGsBr+/kJ7FiMzsNcjuFEmk6kkW1Vr4fPkoOMmz0OsmItGjssOHvgvMS1wrlph8Jc
	 eGE6TVSz0YsoIdaUD6D4UgFEh0s72QHqIO2akRlAQRdVyCdcaj3HW/TDOLKFcyFEPvVFe
	 +RRpDsXb3aZMslwR7vCtG0TtSFnpPBSjh+IbjztOO0hLgRDzuTn0h5WYijTditkMsQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bgbB+m+9;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BEAA606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 11:02:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BEAA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bgbB+m+9
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f03f3631b2so57507485ad.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 03:02:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122963; x=1796727763; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gKweadrzr19q8jYO3pdqOaKAxxOrYwo1gZrhFbJK2yg=;
        b=bgbB+m+9jJ6Ljivdns6pwvqLpPJiVlagVZIQ+iUoc5/EnxvZFJw5p1Ew5zzSiK246s
         qYB3DOngeEpj0IuDzrPHxyaEzI9BZvbFC72SqxAhmXn9o4dNhcbZmpYl/WkvLWPz21uG
         0iqMvvRlEs5m/nhmom0xOTTF4oESJL+hc7PL9S/3gJGazAWt5jzzs4McJGr9bcsYAsFW
         Q/cWcBS9o+cpe2nAVoJplUy+I0/t0jbZ5LEcxQgc7KoivGVDZ8n798oyUOA4uApu+T3l
         ujJ7MuLfYYBMYtX8hcwpVM+9w8emAk3ZIH0v+0x2SgMy43DWeFyj6t8CItaj+icPJJx5
         Y3Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122963; x=1796727763;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gKweadrzr19q8jYO3pdqOaKAxxOrYwo1gZrhFbJK2yg=;
        b=vr5/xagbAhbR/l7Ff0K89Z8qzza/k0M7QisKf7V3pBobutdgnfVbXsjPpH7opJr/V/
         6u3rQnuio6uumvqfxPUWmk5UxpVm1S908WKdT6oGFCWgkxaWjP/FcmKNj/MTN3m9ilYT
         Di9JOGwFZReYnRUdzyg3nuh3BDQ/3pjUckRRgi5uqDN/eBV6DBVGtHS0c2WrGkrFkbmk
         I7TIeM6RYobmwRpnH6HTrfhKHudhDeY2Dgl7H05fXHadJ2gdUL8Xnqwp5sIUN5D1jxA5
         cQom5s9quAMjvYiQHZ2SEhw1mwsejJF2UtYVeTrT0X6d/k6VGqv3uViTciITpPM7sn34
         H0Gw==
X-Forwarded-Encrypted: i=1; AL+hErGcr5M21e9WkzQr9v+faL72IyiBRbFXR2d1wGk55kqpohD3TExn3XWNITmAo1HFGw21BOvbZX2/ahgb@vger.kernel.org
X-Gm-Message-State: APuU4Z/M3PaSaSVeJvEXYmaAVp1UYV/2HkPMwbcl+8inqz2ntdTJlP9g
	TdzmpGfBqwK11S/rwCM0Q4LIUECcuR3s9MBYWHPIushUpF8zGNuENcyd
X-Gm-Gg: AZFdTZdJ3Ayei6UIIEVfSjgu6RdmWQamJpuyaCOhFVYG7pbkQ3kY0z9DZJxe9+ovGfc
	/sGPZO++Ssv87m11aoYc4x6dxqKNZyymRzAClXwj4RTLJeNq53l0bvYqsdJw+d1hpg5Rr0p+CKO
	PgbqkV7z25jP5WNE17XXXCPAe2Yl4KRZVTBqQ3pz2Gb8MofnEzLyV1fOzcXbj9dSYhjK8ge5YW/
	+HMDnBdYQ1iPevtHl3qKQ8NdkAmPcHbXqXFLLPtWJkIHwVKoTfNJvYiVnmBJlOl0pTAGWDN2bke
	MpGGz/7gRHPn+bMLDz3hIya09AreoH5PQ3qoaEbG1Rp/f2GEkYre6h3Q3OaMGd49eEXRjRCgesZ
	sY6dAgI4BxktWvDa4c6KoVcdMXKXmNYg6YzPBtFPod4Fd7J9bePk2XzzBh6HDuya3jX0fadniyT
	edgvTgWaRkOCuSj+wvmMgW3Tyv2AOS0fiUhS/Z6R7wXMlI6QLGjOEYC6ZO6fD45IYa8yWbNa2Pq
	+/4UPxTVekBBSxTqk4CPvNurFc2TPrwya/YaQGs46TJJ4kzrWplTqf4Kq+cYXjAOVZNRLLYK/Ux
	xY0xviFClnlPlKIaI5G1KVQI+VD7ouUodr1kmAfU4BCn3wb6GR1XaILyR9sHeXa8dCIoTtGdi7M
	nn6i3fBT36yRYq+jIM/fAWnGSPyJe
X-Received: by 2002:a17:903:41ca:b0:2dd:ad73:c98b with SMTP id d9443c01a7336-2f03f215726mr346105205ad.35.1796122963534;
        Tue, 01 Dec 2026 03:02:43 -0800 (PST)
Received: from default-vnic.defaultvcn.oraclevcn.com ([161.118.211.100])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0ea7aca93sm94095575ad.44.2026.12.01.03.02.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:02:43 -0800 (PST)
From: Tuan Kiet Huynh <huynhtuankiet33@gmail.com>
To: linux-media@vger.kernel.org,
	devicetree@vger.kernel.org
Cc: sakari.ailus@linux.intel.com,
	mchehab@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	chernyav.a@gmail.com,
	hikmahgumelar@gmail.com,
	Tuan Kiet Huynh <huynhtuankiet33@gmail.com>
Subject: [PATCH v4 1/2] dt-bindings: media: i2c: Add Samsung S5K5E8 image sensor
Date: Tue,  1 Dec 2026 18:02:34 +0700
Message-ID: <20261201110235.3327189-2-huynhtuankiet33@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201110235.3327189-1-huynhtuankiet33@gmail.com>
References: <20261201110235.3327189-1-huynhtuankiet33@gmail.com>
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

From: Andrii Cherniavskyi <chernyav.a@gmail.com>

Add Device Tree bindings for the Samsung S5K5E8 5MP RAW10 CMOS image
sensor, including required regulators, optional reset/powerdown GPIOs,
and 2-lane MIPI CSI-2 endpoint properties.

Signed-off-by: Andrii Cherniavskyi <chernyav.a@gmail.com>
Co-developed-by: Tuan Kiet Huynh <huynhtuankiet33@gmail.com>
Signed-off-by: Tuan Kiet Huynh <huynhtuankiet33@gmail.com>
---
 .../bindings/media/i2c/samsung,s5k5e8.yaml    | 109 ++++++++++++++++++
 MAINTAINERS                                   |   8 ++
 2 files changed, 117 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/samsung,s5k5e8.yaml

diff --git a/Documentation/devicetree/bindings/media/i2c/samsung,s5k5e8.yaml b/Documentation/devicetree/bindings/media/i2c/samsung,s5k5e8.yaml
new file mode 100644
index 000000000..3aa50bd58
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/i2c/samsung,s5k5e8.yaml
@@ -0,0 +1,109 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/i2c/samsung,s5k5e8.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Samsung S5K5E8 Image Sensor
+
+description:
+  Samsung S5K5E8 is a 5MP CMOS image sensor controlled over an I2C-compatible
+  serial interface, outputting RAW10 image data over a 2-lane MIPI D-PHY
+  interface.
+
+maintainers:
+  - Andrii Cherniavskyi <chernyav.a@gmail.com>
+  - Tuan Kiet Huynh <huynhtuankiet33@gmail.com>
+
+allOf:
+  - $ref: /schemas/media/video-interface-devices.yaml#
+
+properties:
+  compatible:
+    const: samsung,s5k5e8
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    description: MCLK supply clock.
+    maxItems: 1
+
+  reset-gpios:
+    description: Active low GPIO connected to RESET pad of the sensor.
+    maxItems: 1
+
+  powerdown-gpios:
+    description:
+      Active low GPIO connected to the XSHUTDN (powerdown) pad of the sensor.
+    maxItems: 1
+
+  vdda-supply:
+    description: Analogue voltage supply, 2.8 volts.
+
+  vddd-supply:
+    description: Digital core voltage supply, 1.2 volts.
+
+  vddio-supply:
+    description: Digital I/O voltage supply, 1.8 or 2.8 volts.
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
+            items:
+              - const: 1
+              - const: 2
+
+        required:
+          - data-lanes
+          - link-frequencies
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - vdda-supply
+  - vddd-supply
+  - vddio-supply
+  - port
+
+unevaluatedProperties: false
+
+examples:
+  - |
+      #include <dt-bindings/gpio/gpio.h>
+
+      i2c {
+          #address-cells = <1>;
+          #size-cells = <0>;
+
+          camera@2d {
+              compatible = "samsung,s5k5e8";
+              reg = <0x2d>;
+              clocks = <&camera_mclk 0>;
+              assigned-clocks = <&camera_mclk 0>;
+              assigned-clock-rates = <24000000>;
+              reset-gpios = <&gpio1 10 GPIO_ACTIVE_LOW>;
+              powerdown-gpios = <&gpio1 11 GPIO_ACTIVE_LOW>;
+              vdda-supply = <&vreg_2p8>;
+              vddd-supply = <&vreg_1p2>;
+              vddio-supply = <&vreg_1p8>;
+
+              port {
+                  endpoint {
+                      data-lanes = <1 2>;
+                      link-frequencies = /bits/ 64 <420000000>;
+                      remote-endpoint = <&mipi_csi2_ep>;
+                  };
+              };
+          };
+      };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index f72ce07a4..10b7bf57a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -25013,6 +25013,14 @@ M:	Andrzej Hajda <andrzej.hajda@intel.com>
 S:	Supported
 F:	drivers/media/i2c/s5k5baf.c
 
+SAMSUNG S5K5E8 CAMERA DRIVER
+M:	Andrii Cherniavskyi <chernyav.a@gmail.com>
+M:	Tuan Kiet Huynh <huynhtuankiet33@gmail.com>
+L:	linux-media@vger.kernel.org
+S:	Maintained
+T:	git git://linuxtv.org/media_tree.git
+F:	Documentation/devicetree/bindings/media/i2c/samsung,s5k5e8.yaml
+
 SAMSUNG S5KJN1 CAMERA DRIVER
 M:	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
 S:	Maintained

base-commit: ccf78740d63813c452c035b57d17a650492562fa
-- 
2.43.0

