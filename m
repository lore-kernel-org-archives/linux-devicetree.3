Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900491;
	b=zXh41vvs+V2qy7uV7WGJJMl8Msm+JlgFeIsJEQy+29uIbwcBnWLuYDwJtuJHB8mbfBv4
	 nxlrjQ52UUUJLBHqHXjyWOcN3hzbIqAFMkJJe92EmNfYI8zZUvuGxk9qDlxZRbHw1Q0yz
	 foMQ9JGS88KUpxvCZR32zTx3EWZOwQmqoQ0M8v6AtkFBP6zuyyPqw8dkrbsXIJ4/R31cP
	 wju1t+Wiq2ETwAE2I9pA8hViNI/iglqgqHR0SpwQhPobtwQdOuQX9K+cS0NvGUA54XWuj
	 qGMgWGDgVOT/iWNX1/Yc+8gtGqBJrKMHmTPI5RX8VSbSNW3o3jWPvVavw/3hj75Xzgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZLzt/fuyLFBoArzdr+faOY7CNQ819Ld3ThJpxEXrS5Y=;
	b=c6XSTsvjBFY7OP90LUEuZe1HgHIKdxKoTzIvcsXBvrsjoM7AHX5Iqir3VYTL2ZlXLGlQ
	 /WIwk/j3cCa7D4XdW4cXua22RoPN4m08IW87jzhA59UBQQFD1nxo0L4sbWPKdjc/+wSBF
	 QwnrHnkeTxr983TCHuFQidDm9vaL1eoILmQ4x3X3Ugv81RR/k6mha5JM9yzEXmtfCsexF
	 cPe0RZ5/85ZOXntAYg49sEj43alrG+fLCaV1q6oEX4ADcuuYxK7PrfsbNbDBY1Vv81Gmh
	 2Xj/nS3mkVQPLxh4vOS5rwzz1bnQKMz6exnzOufmYq0o3+ozLLLLMwqoAly1Tnl6XuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0X33sQEK;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B73A606A329
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B73A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0X33sQEK
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-35adc681e1aso673756eec.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796900490; x=1797505290; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZLzt/fuyLFBoArzdr+faOY7CNQ819Ld3ThJpxEXrS5Y=;
        b=0X33sQEKweru5+6lcCwILIhbaqtZHNjaciutv1dr/S0y/9NqUJs7Yo6ToT7hM42c8T
         PiifE1W54GroycF67dr+mk0afAzjL9z3wa2uedMFq71XgNNyjE4AEvH8qKN/jVW/8Uzt
         3wb/c6WgvwA+vVGbqAbm52SqKUBdAa1bz3kD5KthyBEz/MnoJX5qsU7ICEiWHJj2/kB5
         4W1zaKv6EJnBkqRZ5qf2Mj3xtjppsdQZs4pzm7r66RwXE4fUryjCQLqcLcxroMg2bpky
         EZKDmZNXMFf4ZmjHI/Y8vbN0XiXEz8Wl/uEOzB+dOfM0gtOdTeqVYriM2O3gLnO4HgNe
         FFeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900490; x=1797505290;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZLzt/fuyLFBoArzdr+faOY7CNQ819Ld3ThJpxEXrS5Y=;
        b=XmEbt+Fa/3wsB+7urb8AoDCeL/QEpKXWujcCDaHMvoPoC5LiEH+HcADVI+14upoB0B
         vGteOzXIVrPZOFZLg2BJctDN+9m6UyVjO7pu3PVuBDYn896EFUFK7HD/I84MIQN6NQQh
         iCCwPWe+ZyGLf+QLkeOIP7B2mbrH5+PZ9rDgRiDENIhNuKEbZQuKsZKRPDXwDHnUxn51
         CBOPUJJRziLp5vGWBr9dGiJjVxyRA01mTaJLDifCNimOC68p7U8QDeqX7Gxy+LiGpwyF
         JN2kx+jWfOFn0kmeVe/xB/B4ZLMRSACpcY8lVP6gHIN4nQ557ecBT7xApk47gHUNOOF2
         MbLQ==
X-Forwarded-Encrypted: i=1; AL+hErELXDzNeLIIfwb5j5cj0PzEyqVyosP6MLbXJUC+csYcw0+yx799sXLlUD427Bn/gP+U6rZiGOGpoKiw@vger.kernel.org
X-Gm-Message-State: AB4q+uHFwMPajY7+MaShfaV70cTxD8Zzo1uCNaN0qxm+CYYkFe51K52S
	ZkfBzthfDEjkL/g7e3kjqGbXLHpcK+7Ip/Y2OLLt9jfht4k7Zb7Jb8coThO7o7Wi
X-Gm-Gg: AZFdTZcy5q2KCbrKi1VZ+oNjYyrRc0Z8PeKnf+SjD3xRdDiFt7LMHPROhZ7sXmspMTI
	vZMaiQVoVdM0XLI1VQns++oiEFExI5ryb4wGQIxMtUQeDlJVehf5PfQcSN5JlWzfF+lE1BGN2uy
	VW71zQphoQIMkkKFZpoOjTxZyfWPYx61okwHNe0tmQHCjkdJvDRFUxGINg1mjeHxeOyyESwqBeq
	RrBQM42/InwFBZxgci2qlNCAFmzT+QZ9d5ocmjpSdsreK7joqxcRd0sHTfk1BvR79E2Row0drx3
	q8r1IQja1zyvsA/2OnNV3k9UU2v5X9QZ4l1ZZiD1ikYivuqJTIGG4zRZBpYo7Yr5goxrRThJ/gM
	f8tdZTpZLqHZiz4UHPY6dj6ULrb6lli+Vr5gAYLk+o8ARBY8oZX9yBiluH6HNz3oX4TsRqp/+r9
	M8erh73nV9rv3s8EPRlU7pGtWCYZTCK4k3WywXBCp9PXIS40pLLq1maQTUHTgsuJ8jAXZHRdoLl
	87nSaxV/+Gd8mkaDUHRCPLBUSl9oqCuh+eUqdOGUAwkHu5VeyekhMUcSgWHkDO38OO01C+55f5d
	G/yAc1W1x0im3k/wqr+RZIDePkdznlsGfzDk
X-Received: by 2002:a05:693c:810b:b0:386:e4ce:7524 with SMTP id 5a478bee46e88-389bc3b2b03mr5568744eec.36.1796900489953;
        Thu, 10 Dec 2026 03:01:29 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b06bsm19567266eec.12.2026.12.10.03.01.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:01:29 -0800 (PST)
From: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Aaro Koskinen <aaro.koskinen@iki.fi>
Cc: linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
Subject: [PATCH v3] dt-bindings: i2c: i2c-cbus-gpio: Convert to DT schema
Date: Thu, 10 Dec 2026 16:31:04 +0530
Message-ID: <20261210110104.552414-1-ankitkhushwaha.linux@gmail.com>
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

Convert the Nokia CBUS GPIO controller bindings from legacy text
format to modern dt-schema (YAML).

Signed-off-by: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
---
Changes in v3:
- drop linux reference from description.
- use GPIO_ACTIVE_HIGH instead of raw 0 in example
- Link to v2: https://lore.kernel.org/linux-devicetree/20261210103020.539494-1-ankitkhushwaha.linux@gmail.com

Changes in v2:
- fix GPIO specifier descriptions.
- correct DTS example formatting.
- Link to v1: https://lore.kernel.org/linux-devicetree/20261210080256.479846-1-ankitkhushwaha.linux@gmail.com/
---
 .../devicetree/bindings/i2c/i2c-cbus-gpio.txt | 27 ----------
 .../bindings/i2c/i2c-cbus-gpio.yaml           | 54 +++++++++++++++++++
 2 files changed, 54 insertions(+), 27 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/i2c/i2c-cbus-gpio.txt
 create mode 100644 Documentation/devicetree/bindings/i2c/i2c-cbus-gpio.yaml

diff --git a/Documentation/devicetree/bindings/i2c/i2c-cbus-gpio.txt b/Documentation/devicetree/bindings/i2c/i2c-cbus-gpio.txt
deleted file mode 100644
index c143948b2a37..000000000000
--- a/Documentation/devicetree/bindings/i2c/i2c-cbus-gpio.txt
+++ /dev/null
@@ -1,27 +0,0 @@
-Device tree bindings for i2c-cbus-gpio driver
-
-Required properties:
-	- compatible = "i2c-cbus-gpio";
-	- gpios: clk, dat, sel
-	- #address-cells = <1>;
-	- #size-cells = <0>;
-
-Optional properties:
-	- child nodes conforming to i2c bus binding
-
-Example:
-
-i2c@0 {
-	compatible = "i2c-cbus-gpio";
-	gpios = <&gpio 66 0 /* clk */
-		 &gpio 65 0 /* dat */
-		 &gpio 64 0 /* sel */
-		>;
-	#address-cells = <1>;
-	#size-cells = <0>;
-
-	retu: retu@1 {
-		compatible = "nokia,retu";
-		reg = <0x1>;
-	};
-};
diff --git a/Documentation/devicetree/bindings/i2c/i2c-cbus-gpio.yaml b/Documentation/devicetree/bindings/i2c/i2c-cbus-gpio.yaml
new file mode 100644
index 000000000000..7f1882f774ea
--- /dev/null
+++ b/Documentation/devicetree/bindings/i2c/i2c-cbus-gpio.yaml
@@ -0,0 +1,54 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/i2c/i2c-cbus-gpio.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Nokia CBUS GPIO controller
+
+maintainers:
+  - Aaro Koskinen <aaro.koskinen@iki.fi>
+  - Andi Shyti <andi.shyti@kernel.org>
+
+description:
+  Nokia CBUS is a serial bus used in Nokia Internet Tablets to communicate
+  with peripheral devices such as the Retu and Tahvo ASICs.
+
+  This binding describes the GPIO-based CBUS controller, which uses
+  three GPIO lines for clock (CLK), data (DAT), and select (SEL) signals.
+  The controller is exposed through the I2C protocol.
+
+allOf:
+  - $ref: /schemas/i2c/i2c-controller.yaml#
+
+properties:
+  compatible:
+    const: i2c-cbus-gpio
+
+  gpios:
+    items:
+      - description: Clock (CLK) GPIO
+      - description: Data (DAT) GPIO
+      - description: Select (SEL) GPIO
+
+required:
+  - compatible
+  - gpios
+  - '#address-cells'
+  - '#size-cells'
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    i2c {
+        compatible = "i2c-cbus-gpio";
+        gpios = <&gpio 66 GPIO_ACTIVE_HIGH>, /* clk */
+                <&gpio 65 GPIO_ACTIVE_HIGH>, /* dat */
+                <&gpio 64 GPIO_ACTIVE_HIGH>; /* sel */
+
+        #address-cells = <1>;
+        #size-cells = <0>;
+    };
--
2.56.0

