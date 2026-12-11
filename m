Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991696;
	b=R9ZywvG7iPPNymZnswZO/V3gkF/bRNu+Vuu6hop+NJOQC6JIMPASmxPEjxMEHyxXUmsu
	 CRAL8rVyCQd1/Su3AIC77+Q5PlOZa0IMzqo5W2tAdTtKcvh0zJ7/jeDA23zoCnT/LKbGY
	 zuwX1WKBQvEifANdbmryVkpaAZ5HZfsK8iYeSqIMGEcvvbJN6nH9aacxmnsSAP93Vo2qV
	 cMYBtRNgsX7SIRvlX4lEgMXSC5lhBRQArIyM6GLFU4bTSJtbY/uqd63bmqOQg+RXVPegD
	 /Gu5wRYi6XN0GtJAWHE8hnkK+c/qw3asUyVeCyRBX0EgTmE+U99YxwQud+G0S3OikyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=420rWnK8P+3YGnIeOmkZ4Q9GwVzk9PFDCiiW8hSrsrA=;
	b=DxeLHDfwoE2OCV/NQA2GlA96zqZ+Za+5u/raGyKSSIUfF4ExYHyyrxIzvJuXgzbOBuek
	 alzamwi4DEp3ejM+Lo7D95PzdWeEJVw+s+qE/B1F2kjzBamstQBaPWmwgvwC/saK03Elp
	 +G72cd5vpDufpW5wwWRcyanpvv9IDiIAathJqFkrzZXkXO5E5DZaDto3hfso8DFt57l+1
	 s4X5TBN4gSuxDqo/a/GVJeGpCJ11OXdRrNgAdiuDueG/A6Dzpt/+5qDs6EqUoRkzidhyq
	 14wu+2LMlynLqOrnjfvxppJabMTHOLjbsc7II/Z3Cpji7NkEGvzUnRlq/38Adg5OjsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f/5faPV1";
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B984B606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 12:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B984B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f/5faPV1
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-389ac2a1c91so240970eec.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 04:21:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796991695; x=1797596495; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=420rWnK8P+3YGnIeOmkZ4Q9GwVzk9PFDCiiW8hSrsrA=;
        b=f/5faPV1uXnS9B5sStRkRRkgzqusMCqq3kVqd1TFAqMd3i8ib/P94tsw3ZIayxWJ/W
         dI62lN6dGf+FCe1oEuFiDJbdGPJqlMK+PxzuWJl4U7WC/vG8BqV+lm24hL8J8+7rZNW4
         HaRmBAYpHV5lNyWulCqtDLXqM2nRzv8zY7SNfbvKTBBlUiIQQN2i9EecgpkV/BR6d36T
         mVj+gGjWWpLJCNDB7b71mYUF1vmG/exRMQEgbRL5INVJxMUlEb+rNlVrML4lbPxs1mg7
         z1BPAC9T348FEDgudmbXrsn9DswnI7yfd6TzUwzBwO/7GVKriarIhNf9hwxu0zcWowtX
         YwTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796991695; x=1797596495;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=420rWnK8P+3YGnIeOmkZ4Q9GwVzk9PFDCiiW8hSrsrA=;
        b=ISQukDRVeURwc5HyDukhzDhrojytPDASBHhMwvpWSC4iZsszZN6KgEeNU9b/8rFJcZ
         IqzTdXCHQOCM2hkk2OesHWODuHZONFV46eccjRFgKxMcAY38gqPZr5rDYGPB0eGSxlwI
         Qh+Q7Drg2bKu+JDlcbE1s4lR+yfahX3tSiyskhDJ4G2GovtO4KQLFf1b4ZuIn6L2vrRY
         DxYyKcyLq6c+Y4wjbkiSvuw6otjH9srZwKw3TGfzgnsS36wsAqU1k7Xc4fvZqGahqZLw
         waYBbNBD8etKTIi/eFd+9J++6R1BZmfpb8sRmEGLia/iYoKstpfG0mmsmzxPfHi7+H3x
         rJrA==
X-Forwarded-Encrypted: i=1; AL+hErHfXvYRv7zVGh47Hiu7n9JCU3+7Rtror9zDhSiC3ClGhaTKJfo6Cuh1KU6Q8o8/VIgdGlF66JiT38/y@vger.kernel.org
X-Gm-Message-State: APuU4Z8I+CC40FmVul9n5RtcO11TTkYWyGIR+qOsRWa8CkQLoYQtEj7u
	GVrberfMjUgx9oH7rsMMkM6e/aG8wk4O+nRQVz2QIg1+p9yDqXzXE3Rx
X-Gm-Gg: AZFdTZcwL/XaigXN7V2paIxG2vYva1Jgen+LiONFAa3zcIzG6CSYGpVj14um81FfeES
	mMPtIbsKydsCN6LdvXqMbmqH91HWh0/beXMa+eSQ8jZYs94t58EEfZaRSgw5OXlH1gm9uFTKQ+P
	l19NGdBUvlR+m2g5xE9Q5S9+AoCXwRkg8YQ3VadRtUr6OHe0WjSVJRzYqq6YniTf+0jNzJXfjLx
	zaAv3XAFQSQpOhE2xlguyyRgwDR3WBwghCBZdruSm9AkMsPYWjAHoOp1b1DESTwZepysPIMe4+G
	hsmV8olRozitbqe2VDUynqdc8cGgBS0I8fodB/Xp7L/s8WiLyVORoyqPaxxONGNPlXLQ2aY0Qx0
	cMfWT4JVoZO6kPShn7IDw6qjWlCfo5rAMUENXFcFxpwKTajbh8OmZH5NZZWJfaKbbq1vEauKEcp
	m59pnGCvN/kYzMyCRu9UVF8eExSLvCuIS7eW3aNJEstZUkvLNBnFaeMw/GL30jb6shKrAPW4k3c
	tjIl0zKDeZmtu37NduDfkbiSrCdZCASJHj+8SoEQlWiBzGkbv/DPBAklRB0XmLd+DkDyp/PfCaM
	I06X49Y0pw3gIEqPZxxF943I6EzYHVzu1leu
X-Received: by 2002:a05:7022:b15f:20b0:151:2e62:fe6d with SMTP id a92af1059eb24-1b614e3b41dmr2098621c88.22.1796991694611;
        Fri, 11 Dec 2026 04:21:34 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c09b34sm4921003c88.8.2026.12.11.04.21.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:21:34 -0800 (PST)
From: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
Subject: [PATCH] dt-bindings: i2c: img,scb-i2c: Convert to DT schema
Date: Fri, 11 Dec 2026 17:51:16 +0530
Message-ID: <20261211122116.279507-1-ankitkhushwaha.linux@gmail.com>
X-Mailer: git-send-email 2.56.0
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

Signed-off-by: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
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
index 000000000000..64c2c8972d88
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
+  - Andi Shyti <andi.shyti@kernel.org>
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
+  interrupts:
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
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - clock-names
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
+        interrupts = <GIC_SHARED 2 IRQ_TYPE_LEVEL_HIGH>;
+        clocks = <&i2c0_clk>, <&system_clk>;
+        clock-names = "scb", "sys";
+        clock-frequency = <400000>;
+        #address-cells = <1>;
+        #size-cells = <0>;
+    };
--
2.56.0

