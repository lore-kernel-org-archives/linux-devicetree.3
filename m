Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798087614;
	b=ht9VJ7VoOKttmd5wyGnKsio9kjtbX+bpVhMFaXcQp5I2kTrwqGu89Qcjss/PuMVHASeJ
	 4DbARJyQBWCMnN7i4XqJT2Zbw9+Qv0nNKUjOYD45COZ4ymr2+x/bsq5zDGOHV4foybouO
	 FcfH/J2Qf+C/x/zuxWVUxHMY1HRuhHf8urbFvEAPOIMkusCndpURjaPXAW3rTQ04YlDRH
	 EIWT4vJklos9fFOaU1nZ0R0W0lBfqe3Y0yFE1wPnv2GhV4CxfqsO6RPNnB2X8StYlgBzm
	 Q2c8HD6sYKiCMzYaJcQoS+4MqY40tB3xmLziGvknVKjbXBWCvC0HBfs9IAQcx7H+ggg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798087614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=trGAJURB8q3W1EWAGfzuM+L1y7VFmAz2CMmYlOCje2s=;
	b=Y1Ty80CSGCpPA1o5U5INMC4AzJ8IrQ2hMZlqzS/5Jt9Mcuxt0RgrChzWlTlq68vNRzXD
	 Mgu7+zo5aiDNyUgfc3z9QuiZmWEySGJV3ELzDCrP3/pH5xrHCg68mzI/ck8DOSTux0djG
	 PZ1XmUU8mbq67CY3ocyG5DMA20ndUfTaE21uul4Mz9npBwc1zkTfjUEQuMvRNt8CIvo1r
	 WEcl+Y7+B1213DkziHE2C0qtv2xApyeb3vCtRA6IzzOf8lk6dVXjSeMsFKbjAISCPOyqk
	 oMra1Uezn+JDNwxF10AehQh2JCpJ0BEKsOPiIgPb+u5xwx55Bd0dXDjRjp3+OmroiWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMdQyLRj;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C87D606A336
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 04:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C87D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMdQyLRj
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38a757dabf8so853355eec.1
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 20:46:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798087613; x=1798692413; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=trGAJURB8q3W1EWAGfzuM+L1y7VFmAz2CMmYlOCje2s=;
        b=FMdQyLRjoIR4/Z6/6swRWXZ7gdU8j0U2WWh3bNsi1pnd2CTIVr2dHWQ8v4gJlMS2Ji
         eY/Bld7HHIaQ4FxTZzMW4VDU+V8TpHhBvyu8Mo25G3RAwK/vZ+5N4ps25vYfGFsAR93R
         wyOQgIEnddHTyIkqALd3P4GrtbBbMTXh0WyI3jIpt8G618+04ZPbKB4HVx9b4+Be3VM5
         tkPpGYbKcR+ryHE/rXUQI4nBGDzGk+ClCnHS7SnCqNXeoM1jj40mnQQrklPfE0D0ga4B
         z5J/X3UhHQ7LW2EkO5bezmhaeINs+imZcaY2KxIzCUYJ2/GukaAROzlffMIsb7hWf8+Z
         txRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798087613; x=1798692413;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=trGAJURB8q3W1EWAGfzuM+L1y7VFmAz2CMmYlOCje2s=;
        b=BwSxNlYQQY5b7ibJAJgvABxAg03z1PJ/4OHmNbDQip6+L21cfqzj6a8LHlIU1jMeIc
         HCoQNcswOdBgfkndie8EAs+E5iKqqqV5H7y05Fj6S7nXVOIb+1RjMM53fMuB/O1DUgIo
         UTIlRNNqFO9f9PdXN4DV7CGq04EGmpKqQDJLQoSbQSMJV19Vu0FP2axSV5bUEMm5yX5K
         GLLdYqJCJ03rIbgNRWxyzYhUKjAdYQTQehGP7H1z+qZK7BN46rjqjIlMy0XjveDWeguz
         QnrjUoh66u6XrzjmE08ApF4GENRcxKG5vXlo53zoWNVIuu8gcx4ptNNTop9UBmziqmke
         eEXw==
X-Forwarded-Encrypted: i=1; AL+hErEPYoBKvYHWe1ZFgVQmevOl+ut8ttY+eS8rzwrP51u5SFdz7pQAEPqfwu2g1Jw9vXQ6ccOvA6wOEsoU@vger.kernel.org
X-Gm-Message-State: AB4q+uFqci0wL+aa/CXaPj9E0jOwROA3rTLbJethzFyiJRBTE3DMNinS
	11zdmR6iFTKaX72q1SztSKtQ4wh4ahQ6t2zT++6B92a4UxqjbmAdpJvW
X-Gm-Gg: AZFdTZfb6NYrkjfbE74Nv+AVd2Jj504yre7i0qxHH/DPKkIeZMA+mqRtD08KYzpZp3x
	2x8u0iTysrPqTBiEasI033k2JKYhoP4AkJ0CX6RYOaCPFpf8/FSSgg0WjD6YaTByX4v7xRd2FKX
	K8+S6N5qk2w1LCXSSCEZRgBkn6mVa6HXfkWHTDfVmYwHbI5vKpa764o/0a4Xr9R1rRO7APCtwX5
	p1LTeL9GPSaIkj7XRQzjlLzU1SZUxHi8y+RMRXba1HfVgdDyZdLbCOrC/7eu1899YF/2Iv6ZHSp
	G/gB6gRgmRgdL2vj0XFmzhIfs6KuDVcx37GForlYKq2PyB2dvpx1pwXkpFYbHhI3OgRm4srNnM1
	X5coJLunrmj0pIsF4p7FfeiN+DZ/zkzeMwhVIedzKIplaJPdnxoPS2v/dHVn4qdVxS6tXDYUPp4
	jbvD+X5A7LTdap0sa+tAca6ysxgvETeFQ3kb8sbFFKEPksK3wQ5V7haeDPFobatcl1REGa4gHpt
	uOQF12yxOtz98HnU7kawvRfD/+8rNndAwJ3ZbgT9fBqW7OautD4vHRtklxzYXDCnSGdMhT9WfsJ
	tbIdgrGHbt79KSfyAUdXAkfWpSUB1yA3eLpNtevCPVySy3yTe9MS2q31/w==
X-Received: by 2002:a05:7300:80d6:b0:389:cbf4:eb31 with SMTP id 5a478bee46e88-38b18345007mr10009134eec.8.1798087613161;
        Wed, 23 Dec 2026 20:46:53 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm22867004eec.15.2026.12.23.20.46.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:46:52 -0800 (PST)
From: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rahul Bedarkar <rahulbedarkar89@gmail.com>
Cc: linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v2] dt-bindings: i2c: img,scb-i2c: Convert to DT schema
Date: Thu, 24 Dec 2026 10:16:34 +0530
Message-ID: <20261224044634.40757-1-ankitkhushwaha.linux@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Convert the IMG Serial Control Bus (SCB) I2C controller bindings
from legacy text format to dt-schema (YAML).

The clock-frequency property was listed as required in the text
binding, but the driver(i2c-img-scb.c) treats it as optional and
sets to default bitrate when it is absent, so it is not
marked as required in the schema.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
---
Changes in v2:
- update property order in properties, required and example node
- add Rahul Bedarkar as maintainer (maintains Pistachio DTS, which uses this binding)
- Link to v1: https://lore.kernel.org/all/20261211122116.279507-1-ankitkhushwaha.linux@gmail.com/
---
 .../devicetree/bindings/i2c/i2c-img-scb.txt   | 26 --------
 .../devicetree/bindings/i2c/img,scb-i2c.yaml  | 60 +++++++++++++++++++
 2 files changed, 60 insertions(+), 26 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/i2c/i2c-img-scb.txt
 create mode 100644 Documentation/devicetree/bindings/i2c/img,scb-i2c.yaml

diff --git a/Documentation/devicetree/bindings/i2c/i2c-img-scb.txt b/Documentation/devicetree/bindings/i2c/i2c-img-scb.txt
deleted file mode 100644
index b6461602dca5..000000000000
--- a/Documentation/devicetree/bindings/i2c/i2c-img-scb.txt
+++ /dev/null
@@ -1,26 +0,0 @@
-IMG Serial Control Bus (SCB) I2C Controller
-
-Required Properties:
-- compatible: "img,scb-i2c"
-- reg: Physical base address and length of controller registers
-- interrupts: Interrupt number used by the controller
-- clocks : Should contain a clock specifier for each entry in clock-names
-- clock-names : Should contain the following entries:
-                "scb", for the SCB core clock.
-                "sys", for the system clock.
-- clock-frequency: The I2C bus frequency in Hz
-- #address-cells: Should be <1>
-- #size-cells: Should be <0>
-
-Example:
-
-i2c@18100000 {
-	compatible = "img,scb-i2c";
-	reg = <0x18100000 0x200>;
-	interrupts = <GIC_SHARED 2 IRQ_TYPE_LEVEL_HIGH>;
-	clocks = <&i2c0_clk>, <&system_clk>;
-	clock-names = "scb", "sys";
-	clock-frequency = <400000>;
-	#address-cells = <1>;
-	#size-cells = <0>;
-};
diff --git a/Documentation/devicetree/bindings/i2c/img,scb-i2c.yaml b/Documentation/devicetree/bindings/i2c/img,scb-i2c.yaml
new file mode 100644
index 000000000000..457c5cf0dacf
--- /dev/null
+++ b/Documentation/devicetree/bindings/i2c/img,scb-i2c.yaml
@@ -0,0 +1,60 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/i2c/img,scb-i2c.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: IMG Serial Control Bus (SCB) I2C Controller
+
+maintainers:
+  - Rahul Bedarkar <rahulbedarkar89@gmail.com>
+
+allOf:
+  - $ref: /schemas/i2c/i2c-controller.yaml#
+
+properties:
+  compatible:
+    const: img,scb-i2c
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: SCB core clock
+      - description: System clock
+
+  clock-names:
+    items:
+      - const: scb
+      - const: sys
+
+  interrupts:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - interrupts
+  - '#address-cells'
+  - '#size-cells'
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/mips-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    i2c@18100000 {
+        compatible = "img,scb-i2c";
+        reg = <0x18100000 0x200>;
+        clocks = <&i2c0_clk>, <&system_clk>;
+        clock-names = "scb", "sys";
+        clock-frequency = <400000>;
+        interrupts = <GIC_SHARED 2 IRQ_TYPE_LEVEL_HIGH>;
+        #address-cells = <1>;
+        #size-cells = <0>;
+    };
--
2.56.1

