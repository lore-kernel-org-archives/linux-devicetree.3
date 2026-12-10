Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898638;
	b=cqOnhgTeHHzWbxnqpra1ejKq/O22hOoMChR22rblLmmhGbTrmYa3UyeB7v+d2rkphSEK
	 m6PcZMs4pW5MscUpidl1sH+kPTqzscNHnD9RFtwW5r7ty1IJEEiyTCeBc+M6SFSj0tDwR
	 m9HJpkoozN4ZzqyHYLZaSRBfOqPlUbKisBHpw3Kl6ITetErh5xv85nADRCkdLaEc1XE+T
	 zEbDP3ij0Ooe2iZtOvXeC+OAALlVQric3UQvtMHQsOnJGmLP/8IiYWwa4/CNdHAh6//0T
	 1H2cGej21VVXl1C62TcTI61k9DCQB8KPm9IgrtUBa2zQ5Gm5I+UqRBoxW5btybjZF5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hL4agXKVNvcXFiE5KsHVPoqoFcqQXFAIA6Jr4g4PHnA=;
	b=AmUT2J9ETQCbjHl6f1+Z0obfIJu6fhKnjPKb97kE0nJh/e2WWSzy2RSbHeO4TkSwHtW7
	 bIjkTTnqTaLFMXGYwj06ZxrBn8Ll9eUaKQsuENyhXimLKnrASeXt7zygSNasn11uH1r5i
	 UiHEMNLNaPkcig/PbfvFKQIc4lrc08qfyy9g2blnuujTGESnIQiYnaZ9+I24lck300HGo
	 zNL7nOdcofMdU10LpAcJQfRz5cZGmDjLzmA472Okn4c50ZrulOi/joZV8z9dORJsWXibQ
	 I9pgtvlPbY/ac0IIf6+Hvprvc6WqE7U9PNrauUBH8mhAys8O9QpXHOzECkUmOzRhEcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M8JtYeUs;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFBD1606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFBD1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M8JtYeUs
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-35adc681e1aso636595eec.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 02:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796898636; x=1797503436; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hL4agXKVNvcXFiE5KsHVPoqoFcqQXFAIA6Jr4g4PHnA=;
        b=M8JtYeUsf1aAN9kHLShjWb4HCNHzFx26+jzjdE5BkXM/tQgQN+u+VBxok0WA/wYYmJ
         03BA0iWDcDV8reevwY4rKxRsOR0rJG3WucIWBQjtlsPPGvyA1S4Q7ihyinbB6obH660p
         YfA/YwA0vukOKnBkg1Gzb6/+kpqx6vmwfF34kaS1vlq2tCLGZd7ruaqeRnrPZtrakG2Y
         uuphcdJLRFxNpyJ2TYxYS8IqG0Gixbvy6y/GAD/dcsqTFlT92NTnanHA+N/KVvLxrp67
         dV1MB/fIH5IuMe1hxDT+AEqu7XlQc2TF0YeKofzvFYOWN556Yz0HY9/v1oVoxAJuLeuX
         gGkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898636; x=1797503436;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hL4agXKVNvcXFiE5KsHVPoqoFcqQXFAIA6Jr4g4PHnA=;
        b=PsAlmTgT5RuN3eSKM5Nydp+AMCJxQuSDPdd6tly5NfTyz1wS6V11CmLKMdmSjYTfu/
         l7CEJtzIpd/qjjXbmPpdDc1X9mmaJ5GRPFyDWy0vNGwzDC5cTJ+82reyNcl8xMPzNODX
         1hEh6KQfaaypSKg94M6TVrRMmddMEh64QBlFsKmQiwQOvKikLIlftVIfiC3jvDHy7Ais
         FPkUpUIGD+ieao2wf6LFgSOUTtUwALmvXF30pHGl+TmuVOvkjo6GWsSiaj29btsITtno
         FdOKEdXazsCr/3s2TmxiapIFh8bZP2saXg3YBEf7cefTWzj17vZ0yhzz5Ez//mniVbEo
         fWcA==
X-Forwarded-Encrypted: i=1; AL+hErFe0CU+9j/dfcQ6CGbAE/nVnZAA12blBEPUMRDlsoKHxEM4a8v2qwh/33cIH+1R6+azjaL+GEemvzDx@vger.kernel.org
X-Gm-Message-State: APuU4Z/9rVRFKHBhkWdX1Cj/Nx0bMIw7PqSBlsaOjeB3Vp7ulTDLX34C
	CEsP6+B6iSVhWw2QJmY4JKGj0nKrj1hHEwy76MDAI4cxQxmDFUrptmSd
X-Gm-Gg: AZFdTZc3E+TPJYY0wctA90iVDSUnbBLblfHZX2FLv+0F9l55YdQK6c0JDQPVQrHr3ps
	v+lg1NZHu30ZhrOkgz6FLc0wZ/2sm6tJ+CEc1g9Mgq1p5JN4GM55Sw85FiEQ6qzBQigTUDr5GhA
	RmQuSFBqWI3LBlhkhscyPs4J3fOqT/yIdK4bzgwqQ+lIWu1NRsrGCJ8F2juiKUq69D6owZ5O1pM
	izRkPjaHb7hl7XKmMD9z1m2no9cTAIYCxoV1vDaAmKcq9Dd85bYSrgBcvbx7XWGoRIczqREJ/zi
	UoiUd/Xb7urca0m1vPONlOWDHnhCkH69W5FImohUvm2Le1enYGe3aaULDFIya17Czg7nNWj3/v1
	v3ghrxTK4mfTvaueO0NWmomPfSaWKjFybLxr6LT7q34xY2BOV4DI0/Jd5naFH/qRXM+HDaEZMiM
	RURcZvnrmWPW7ZfqINlsrNEFWDCyGuEv4SvAerq0sAmzMRfkHPAdBXS6v4BvHgIzhANjCTxRuBs
	HAP7jD+ygryW0+AsZLAmDJBgcBOIHcrdxOXSsHgt6AR8x5ItEv2IUrxS2ZIU+0VGv7L4w2Bxhao
	t5957Ot52oL7l3DtgYjXIQgIocNJgD13Rs1F
X-Received: by 2002:a05:7301:1885:b0:386:e9bb:d9d3 with SMTP id 5a478bee46e88-389bc393320mr5478802eec.28.1796898636265;
        Thu, 10 Dec 2026 02:30:36 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becab538sm17997021eec.1.2026.12.10.02.30.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:30:35 -0800 (PST)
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
Subject: [PATCH v2] dt-bindings: i2c: i2c-cbus-gpio: Convert to DT schema
Date: Thu, 10 Dec 2026 16:00:20 +0530
Message-ID: <20261210103020.539494-1-ankitkhushwaha.linux@gmail.com>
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
Changes in v2:
- Fix GPIO specifier descriptions.
- Correct DTS example formatting.
- Link to v1: https://lore.kernel.org/linux-devicetree/20261210080256.479846-1-ankitkhushwaha.linux@gmail.com/
---
 .../devicetree/bindings/i2c/i2c-cbus-gpio.txt | 27 ----------
 .../bindings/i2c/i2c-cbus-gpio.yaml           | 52 +++++++++++++++++++
 2 files changed, 52 insertions(+), 27 deletions(-)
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
index 000000000000..47fd2f872419
--- /dev/null
+++ b/Documentation/devicetree/bindings/i2c/i2c-cbus-gpio.yaml
@@ -0,0 +1,52 @@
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
+  The controller is exposed through the Linux I2C subsystem.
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
+    i2c {
+        compatible = "i2c-cbus-gpio";
+        gpios = <&gpio 66 0>, /* clk */
+                <&gpio 65 0>, /* dat */
+                <&gpio 64 0>; /* sel */
+
+        #address-cells = <1>;
+        #size-cells = <0>;
+    };
--
2.56.0

