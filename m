Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419927;
	b=S1MkqEu5htrf0/lNrnfVIQjMHl1fBlj3+BtuySxjUHi49BhM4LZdL4vjH9Eg/NntOVzT
	 jP+uIwZ3GfE3JV+B542LWHYmS8EjLgRI8NektSsOAskzmLISPQlHBQmsQR5iC0P3Q/6Mp
	 mEAfl+S6pepH3CkpUehvu9tBC7qzyLUtKY5uFBaihSsDzpAYO/2y2jWnqU36LFOw+gJQ0
	 AmjAv2UL2K4J1J25RoIhirNVpqlakeIT+Jebq43Mb0LK0ss29VNIYnz4VZGpoSu5h2G7O
	 Vh+7PywHLC+tnQbqG5RhPNRBFAyBNSKWF/B4tvQoS1l8booIPJ9gZ52b7kAnoFIAiWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5KkvIhEGNlpj6jm3YH92Lx+l4M514UnxC08I/d29yXw=;
	b=pFBn+daNXLNXANlKrmNySXE+l0CSkBq4CzK29eZVnbNSSI1S2KSD8Z6AOOmZp1RoY3cO
	 XoTGq/rcJuUyFMTDWz+AWCWD2GJ5Q0pWEtFTQ6lXK0KMBIbrDwQZeKd+4eZK8SvSWKUgB
	 mWCKbJCYBlEyaeV7wWYuqfzbDEjQbONs9te8ZoV2kx4Kb89dIvlhTtArFQ1R0JcPB3wEp
	 SWxQjc3ew4dxVaXFGmQSIZUfenBU4D02gGuh+UMWRTi+g3m3MvaKEPmpxYtLl1d2SIpIa
	 86lhULgqDyiGVtzRiuE25gq5MYFzBmF43/hRZRbNOLq9UO7/yJH1m4eZvGQlRnU+bjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GN+W0yan;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C3E8606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 21:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C3E8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GN+W0yan
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so739098a91.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 13:32:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796419926; x=1797024726; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5KkvIhEGNlpj6jm3YH92Lx+l4M514UnxC08I/d29yXw=;
        b=GN+W0yanCsG2Stu4f6a4SfceugEWZzvwif0KLu/RZTUYC+Qo4PoUq8NwwViT32K8mc
         0kOVeywj+I6ZW0hBiemUI1sPExjk1wGoVbXzhOFkggbmfWAFRd96pO584Sc9huObez5U
         GuWpuLz2BiIZ2rdc0GiHQyvU7HViCQCMYJekyrBPnt/eiQpdy7EW3DA35def1Mz3fXk/
         9JblDM3PSpsOJ3EJ5dNcGkVewOaNaJq31849+WLSEKM4JUAO1QoH3O4kaaxj3F5WejQm
         UVKHib5jwQ/V/fyQfaYMsVixk9j8NElfnxyRIZ2QhUcOTNrm1RTCyiNJFUFDhs/qYxRw
         MvBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796419926; x=1797024726;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5KkvIhEGNlpj6jm3YH92Lx+l4M514UnxC08I/d29yXw=;
        b=1JD5JaPdXPchF+aqLoFbora2ZAur+YotE+xqCbO4KXk5B82DvCxEb5xzBhsvwQMlUD
         40oOk9Dpq2aNLPkIS/Uy9QeWQ1po0sOevVnHS6LefvFxSs3cjA+6tIpDtPwrpLK+ULsm
         lT+SPAsCIdz7SGLyN5nHrkFed83Envlq1O4sJWRKizAyrulpZOd1OuyOfpcwnElRdLUM
         6IT35Ct6Ozd5y9ZIfX1XXB0cDFwclna1Y3YEWjtVm2tzC15LRKGtoP9UgqEOo74aCFCA
         H1PpPe2eZv+at8d2aq7WQek2b6cTLsVmEPsQvu2/M6hPoVuRoutlGIA2pZe8xWumoUR6
         cP0w==
X-Forwarded-Encrypted: i=1; AL+hErE+PqnV9l43O88mAiGgvWHBi+xaQocYAZoK3dS1ttfC2ESAq1atyKCAwjglM/XTaw23BDxuqwb78Ona@vger.kernel.org
X-Gm-Message-State: AB4q+uELmzu6lYHV0Y57Mm1JJGLH0TFlGKsiJT4JucjTuoB008hnpdZD
	oehXjPByXav0pxOERq6TqN85jXPdCppjzv1VLZb6kW9g0EDxsCghi5NB
X-Gm-Gg: AZFdTZdgbdfg8qbfaeYELRdC28oLPZR1eUBtilvSFMeUGGns4vf3ZblVEt/XcYS9akv
	9UaTrguG+04pL7PEdElAHsEsT3WMO064rWgrDQOroQeta6NpFIWiPVjnlo4dsQiyEgoCcfHJhh0
	CGX3KQj4jNoVxc2uERK1MUPjv7yhRt/Oa3U1etP8DWihWZ9JePMssEfrn+ReGCv5xCfrIZdXeaf
	/N356aHpxqJgs+fmSaNJs2zWS30m9juJjvoPiaW+CE5WtR/Ip0krZzOAkv/VRZkJ5hNzVucFbBX
	y14ES/ykAms+foGZwlNvEGh5du9DXuEVZDIOuXCWIrFEgC0w10+Xk7oRg3tw9j/UnGMN6T7gN5k
	8H9Atp9i3bbOi3DIqoFPYb2Jm6vBl9UJwaW7pZY1dEd8z6E0/E3hqlzJc/89TXN0RXVPDBqa5Vr
	sBUYIC8qmWqP5hA/gt5Ksxvvc+2svDLHtFnacmix6kmSFLOTbekwnP9QD9SCka1JEk3zhbt31Hi
	gxFAHPCtaPHukNWGIbd/mWnt3JFxocoBjKFkk7RXlAoxrtxtqUPFNNtatwGuTpfDBYSyFmdnpcq
	9c4UGirQQkGxm+cRgCytYLkKuGg+2W91zLfaT5KltrykHh1MqalH9DZDaGTC0kKQt34osp2Obuo
	dkXIniQ==
X-Received: by 2002:a17:90b:580f:b0:3b1:3e7a:6d8e with SMTP id 98e67ed59e1d1-3b5e06241afmr2842005a91.10.1796419925773;
        Fri, 04 Dec 2026 13:32:05 -0800 (PST)
Received: from shaunak ([103.48.102.122])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc54888sm5588927a91.11.2026.12.04.13.32.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 13:32:04 -0800 (PST)
From: Shaunak Datar <shaunakkdatar@gmail.com>
To: lee@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@tuxon.dev,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Shaunak Datar <shaunakkdatar@gmail.com>
Subject: [PATCH] dt-bindings: mfd: atmel,at91sam9260-smc: Convert to DT schema
Date: Sat,  5 Dec 2026 03:01:15 +0530
Message-ID: <20261204213115.366227-1-shaunakkdatar@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Convert the Atmel SMC binding to DT Schema format.

Changes during conversion:
- Add the "atmel,at91sam9260-smc" fallback for sam9x60, as used in DTS
- Add "simple-mfd", interrupts, clocks, #address-cells, #size-cells,
  ranges and the ecc-engine child node, as used on sama5 SoCs

Signed-off-by: Shaunak Datar <shaunakkdatar@gmail.com>
---
 .../bindings/mfd/atmel,at91sam9260-smc.yaml   | 105 ++++++++++++++++++
 .../devicetree/bindings/mfd/atmel-smc.txt     |  22 ----
 2 files changed, 105 insertions(+), 22 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.yaml
 delete mode 100644 Documentation/devicetree/bindings/mfd/atmel-smc.txt

diff --git a/Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.yaml b/Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.yaml
new file mode 100644
index 000000000000..1c439b7081e0
--- /dev/null
+++ b/Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.yaml
@@ -0,0 +1,105 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mfd/atmel,at91sam9260-smc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Microchip AT91 Static Memory Controller (SMC)
+
+maintainers:
+  - Nicolas Ferre <nicolas.ferre@microchip.com>
+
+description:
+  The SMC registers are used to configure Atmel EBI (External Bus Interface)
+  to interface with standard memory devices (NAND, NOR, SRAM or specialized
+  devices like FPGAs).
+
+properties:
+  compatible:
+    oneOf:
+      - items:
+          - const: atmel,at91sam9260-smc
+          - const: syscon
+      - items:
+          - enum:
+              - microchip,sam9x60-smc
+              - microchip,sam9x7-smc
+          - const: atmel,at91sam9260-smc
+          - const: syscon
+      - items:
+          - enum:
+              - atmel,sama5d2-smc
+              - atmel,sama5d3-smc
+          - const: syscon
+          - const: simple-mfd
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 1
+
+  ranges: true
+
+patternProperties:
+  "^ecc-engine@[0-9a-f]+$":
+    type: object
+    description: PMECC engine (still a .txt binding, mtd/atmel-nand.txt)
+    additionalProperties: true
+
+required:
+  - compatible
+  - reg
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: atmel,at91sam9260-smc
+    then:
+      properties:
+        interrupts: false
+        clocks: false
+        "#address-cells": false
+        "#size-cells": false
+        ranges: false
+      patternProperties:
+        "^ecc-engine@[0-9a-f]+$": false
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+    #include <dt-bindings/clock/at91.h>
+
+    smc@ffffc000 {
+        compatible = "atmel,sama5d3-smc", "syscon", "simple-mfd";
+        reg = <0xffffc000 0x1000>;
+        interrupts = <5 IRQ_TYPE_LEVEL_HIGH 6>;
+        clocks = <&pmc PMC_TYPE_PERIPHERAL 5>;
+        #address-cells = <1>;
+        #size-cells = <1>;
+        ranges;
+
+        ecc-engine@ffffc070 {
+            compatible = "atmel,at91sam9g45-pmecc";
+            reg = <0xffffc070 0x490>,
+                  <0xffffc500 0x100>;
+        };
+    };
+  - |
+    smc@ffffec00 {
+        compatible = "atmel,at91sam9260-smc", "syscon";
+        reg = <0xffffec00 0x200>;
+    };
diff --git a/Documentation/devicetree/bindings/mfd/atmel-smc.txt b/Documentation/devicetree/bindings/mfd/atmel-smc.txt
deleted file mode 100644
index fd62add38a79..000000000000
--- a/Documentation/devicetree/bindings/mfd/atmel-smc.txt
+++ /dev/null
@@ -1,22 +0,0 @@
-* Device tree bindings for Atmel SMC (Static Memory Controller)
-
-The SMC registers are used to configure Atmel EBI (External Bus Interface)
-to interface with standard memory devices (NAND, NOR, SRAM or specialized
-devices like FPGAs).
-
-Required properties:
-- compatible:		Should be one of the following
-			"atmel,at91sam9260-smc", "syscon"
-			"atmel,sama5d3-smc", "syscon"
-			"atmel,sama5d2-smc", "syscon"
-			"microchip,sam9x60-smc", "syscon"
-			"microchip,sam9x7-smc", "atmel,at91sam9260-smc", "syscon"
-- reg:			Contains offset/length value of the SMC memory
-			region.
-
-Example:
-
-smc: smc@ffffc000 {
-	compatible = "atmel,sama5d3-smc", "syscon";
-	reg = <0xffffc000 0x1000>;
-};
-- 
2.53.0

