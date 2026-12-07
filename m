Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682008;
	b=dpsOLPjGe2fRjvdFDEIl1BaZOL0Kc4Rs6nyFXy5J24Mvir3ZG9EeDbYRnWLEnGMLaD1x
	 bzr67JWCyz2fTAaQsVTfeJVn4/bTFWjACgK665nsa4ekq3VOIOGjvJiRFxb3YqKokVmKJ
	 tbSbgb8HGKnY9En435kbFHi22dcfILHBfM3S5nAuM9n2Rg3aQWktayuicUxSSeyjCd5pL
	 HJsdzWdNW/rCqHK15czsgNgBB0qygOMjoKHBbNps7u0XY9DJpM1wCUatk9VaLU3HdLvL6
	 k0X1Jlq6r+eTYuk/+0L2rchRrPwzOiRTa5sTOM/hC1FmKju/HYwymxHIYasIpXMFggw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JoBKAT058uQpVEGdb5MZ59jfN5y7OWKCkUeiRs9Wr0o=;
	b=QZtbzpn3BaLnIdfajWPl/Nr9SFcZK8Bzd5If+T/2a7PzFGRf09apdS3iaUkGGQfzq294
	 nG6rs7pNsReP939iJakIo48VKBj1wbQZueHma5k87o+35/BPsNwhmf7U+gWrTl+qPsEkk
	 YJs3QNjxjbTay60NWgQXWtgGFxRrwRDGF9WyzZcMIea+MGiOeo+PHr74s4d53zGYYK0/t
	 xFC6P//z6EX/UMNKvqiZJC1paUzq/QgmJ61n8+XWeIsakZcynIoIbJHs/zrfvziY5FtLc
	 H65gxYGQZnY0TbCGX0Z7VKYgqkw6GwDa/SACrCwR7ZA/S42cwl32yZLVTx/HVauRkeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uPS7DTt3;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E91F9606A33E
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 22:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E91F9606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uPS7DTt3
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386c336eab8so374105eec.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 14:20:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796682007; x=1797286807; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JoBKAT058uQpVEGdb5MZ59jfN5y7OWKCkUeiRs9Wr0o=;
        b=uPS7DTt3nCv3DqxOEdBJBb0CxJUfteaY4JyqRvwXNeDJ7U2qEgycN2fxRh//n1LK0+
         aycj45xcztkyCrb6v19qFbnVTHyjJhGKH0oA7zyf4KhkznHeS0rF+9rje6g4JjLNonX2
         DofwtEXBnvF/zldl+PrTdwNEqlKPbjnAuKxZPb6Lh5ZdSdOfRx7tHnHcsTlB7gXrYMCu
         5Qi31Kvc5zAZXSSHTl7EVPBUCg7wUOUM5JQdxY1/T7/1qc2aCxN9biWFNBjD2BUbApVV
         6CYCKzc1KJ/c9E6wtuPsHTvPaLTKcmLz5KyEwl65Ie7ZfYiWuUxkFXt98Q/edlx1LihO
         2pwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682007; x=1797286807;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JoBKAT058uQpVEGdb5MZ59jfN5y7OWKCkUeiRs9Wr0o=;
        b=cJUna5dGY5geb7Z6tVLnDIxh3hqRo1RH4MswhZlCz0EHkpED1Y29PPtW3qwdStHXwP
         1IKcMjnVL1YHpIRv7sLVLgYTRMLBSReN9+BoDM7q9XShBDAsdZKzRTLCbR/IysCE/re7
         2JDcB7SesuCID6sd5jYGilc6NqURolBBC5yJhyQ4P9k6u2T8biNg//CShrolRZoA7hd3
         AovK0ZoVo0zj8Ui9HGUTHj9E6ARUAWd16yDuq6usp5ZhPZsm0R4K1QeCQtUVjzvsrVD7
         ky/MpQQXtQXOi0sg7/x8sQkswFC24tO8bB5uHnECNDYBVjin7LxSrkRK2nPHUKDlisHa
         SpkQ==
X-Forwarded-Encrypted: i=1; AL+hErG2S1+Baj+4ndE1symKXqn666vQUssybMewxK2sjkb2QpYi9gP2lM1CHh5LEt1GKkoAoWmcMSsmQgCu@vger.kernel.org
X-Gm-Message-State: APuU4Z/NUwxYpdUsWapYtrQD3mtEdlHuOmaw8xAZx/+sUfsz74AeZHgp
	mk5t/Kqufkj/GUL/Avq15Ihli7fOZdpP3/Di3ycVGkUVnvY0pko5EX7O
X-Gm-Gg: AZFdTZdn1B89S7xXGVzCoE8VEhlXH+Tsi/8WzS+V+5T6ToZRmkEQbnR3r21+XMGDaDl
	ibvHxfwiEovXUAshiA5aqvOztXI90CnLz02EOH6nthe9Vx8gT6X/vOmWb4BQXN9GmI1KoNuZ13X
	ob+fuCsut/CaOTQ3HDF2KGL1tNf3IoBuFZ/9mnULu7SqkktwYwNxI1x1TaoctAKI6eQ2iMEfYWA
	xsFQbuXC2suYbZU3ztRysULe7tYoPIiR72XQ7zYuI9GpgXjyv/4Y7To+P4P0kCHiopDiqP3EU4n
	mjN2s3ONVfUE15BqzdQuNlfIkqsP4/AlOocRRox32EnjyuoMcxuHdRKd15vtGiy7sig3L/izOjJ
	VmAQYH2GYVVQzUaVlkQJx7FiQjl6PdMXCnT/tP1NJR8aDifQEQS3E6AsP7Q7eESXu0rK4tiPX28
	+n+GV/EHNghQsfskS6tNsy3s04ZRrP8YVuAwhCeb1KkzYbwhSEE2zwaBtiG5LAjNx4ElEbDiA/A
	u5n31tHSjgnrBkFPW5qsBrmuUemEBQqSezzcRnKK5bfgq9E6gNGNrfa2llZD02OHmj8Wgi90up5
	Yz2L9DsClbtIN4ZsPIEThJXMFwX5X2AkRv/bjWuOKsVYBnc9VvnBUQmwYJ/0nuliTpI4FclkuiK
	eP2Polg==
X-Received: by 2002:a05:7022:284:10b0:1b2:6b17:28e6 with SMTP id a92af1059eb24-1b5f37785cdmr862036c88.9.1796682006965;
        Mon, 07 Dec 2026 14:20:06 -0800 (PST)
Received: from shaunak ([103.174.30.139])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6480265sm40004447c88.14.2026.12.07.14.20.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:20:06 -0800 (PST)
From: Shaunak Datar <shaunakkdatar@gmail.com>
To: lee@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: aaro.koskinen@iki.fi,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	Shaunak Datar <shaunakkdatar@gmail.com>
Subject: [PATCH] dt-bindings: mfd: nokia,retu: Convert to DT Schema
Date: Tue,  8 Dec 2026 03:49:02 +0530
Message-ID: <20261207221902.425000-1-shaunakkdatar@gmail.com>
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

Convert the Nokia Retu/Tahvo binding to DT Schema format.

Signed-off-by: Shaunak Datar <shaunakkdatar@gmail.com>
---
 .../devicetree/bindings/mfd/nokia,retu.yaml   | 52 +++++++++++++++++++
 .../devicetree/bindings/mfd/retu.txt          | 24 ---------
 2 files changed, 52 insertions(+), 24 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mfd/nokia,retu.yaml
 delete mode 100644 Documentation/devicetree/bindings/mfd/retu.txt

diff --git a/Documentation/devicetree/bindings/mfd/nokia,retu.yaml b/Documentation/devicetree/bindings/mfd/nokia,retu.yaml
new file mode 100644
index 000000000000..f3570cae4ff3
--- /dev/null
+++ b/Documentation/devicetree/bindings/mfd/nokia,retu.yaml
@@ -0,0 +1,52 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mfd/nokia,retu.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Nokia Retu and Tahvo multi-function device
+
+maintainers:
+  - Aaro Koskinen <aaro.koskinen@iki.fi>
+
+description:
+  Retu and Tahvo are multi-function devices found on Nokia Internet
+  Tablets (770, N800 and N810). The Retu chip provides watchdog timer
+  and power button control functionalities while Tahvo chip provides
+  USB transceiver functionality.
+
+properties:
+  compatible:
+    enum:
+      - nokia,retu
+      - nokia,tahvo
+
+  reg:
+    maxItems: 1
+    description: CBUS slave address of the ASIC chip
+
+  interrupts:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - interrupts
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    cbus {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        retu: retu@1 {
+            compatible = "nokia,retu";
+            interrupt-parent = <&gpio4>;
+            interrupts = <12 IRQ_TYPE_EDGE_RISING>;
+            reg = <0x1>;
+        };
+    };
diff --git a/Documentation/devicetree/bindings/mfd/retu.txt b/Documentation/devicetree/bindings/mfd/retu.txt
deleted file mode 100644
index df3005dd3e3c..000000000000
--- a/Documentation/devicetree/bindings/mfd/retu.txt
+++ /dev/null
@@ -1,24 +0,0 @@
-* Device tree bindings for Nokia Retu and Tahvo multi-function device
-
-Retu and Tahvo are a multi-function devices found on Nokia Internet
-Tablets (770, N800 and N810). The Retu chip provides watchdog timer
-and power button control functionalities while Tahvo chip provides
-USB transceiver functionality.
-
-Required properties:
-- compatible:		"nokia,retu" or "nokia,tahvo"
-- reg:			Specifies the CBUS slave address of the ASIC chip
-- interrupts: 		The interrupt line the device is connected to
-
-Example:
-
-cbus0 {
-	compatible = "i2c-cbus-gpio";
-	...
-	retu: retu@1 {
-		compatible = "nokia,retu";
-		interrupt-parent = <&gpio4>;
-		interrupts = <12 IRQ_TYPE_EDGE_RISING>;
-		reg = <0x1>;
-	};
-};
-- 
2.53.0

