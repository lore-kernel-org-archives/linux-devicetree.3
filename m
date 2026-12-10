Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916401;
	b=DjYeu1shEqBwr5MC8qVrX9vGDbawIlCqipIk5f3IALrE2d2QjWq+OMgzuZ2arrp3uz4S
	 HcttOkOJT6cTcxcy7rMLw5SUX0+rxwDm02IbQp4hdJ8h3bC9n6LvkfluLwTd5P5/oPXSb
	 TAle7Wa6BcYHw+/Se9CXkeYwOVrBd9Iq8dNkYYrLHGMbn4k+mwkyMr6N+H/50szvTbHrQ
	 Fk27F2XvHKhKKzEzRV0ty/TrIrm5QoxlIVgbOrbq/+8MrN52Mtys15MNLXQttLlKR9b3V
	 GeJoPSHc/v3tC4MT2/lv4vabhppMmS8zLST0wl65HUxEo5QzMcEngDBQjaLsfjaUmqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aaYYH0U8wBj+tQloQ+XTHZPXo+UJDG075aC3sSwfHqQ=;
	b=utDAiFU+GFiN//vVJ+jiV006pOWOZ27EOWZT33PADsTi9jX4bvWqD1BbMV8dHOYJ0dBI
	 qj/tS7CB6+WVKPoMaCUuKcl6GEka7oSmo6eGDts5SdKZZ9vfiOoUVusfieAUXxI1yrJYN
	 MlSN7TqchNczSPPa6Eafz3fMps3GUuipqt6944/jlifWLCAAcwY9V27Q2k/wGkNr+mEmf
	 LLG1y20y6jF6wLSdj+L4HRi1i6WHqFzKp3dhxQoxNFvfr+e3vRbDFs0i1kRn+NuL7jmxP
	 s2MnNa5cYXpzTmq7QRvSImPbvlC8xnBtuc6NhPZFXVTb4xHpJxuHzkJUMV9NSAJ4Wsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o3bvui9c;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC03606A329
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBC03606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o3bvui9c
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so577038f8f.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916399; x=1797521199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aaYYH0U8wBj+tQloQ+XTHZPXo+UJDG075aC3sSwfHqQ=;
        b=o3bvui9cSS2pkrjetaeCqmr2iTnulnueCW05ACBxVdE70tdAA11qgZYiUXvuzJGRSK
         1q1dFOkz/JbUpGjQW/XsETVW0l7/Uikt2q6N6pI6kytgNsacQdmIJXifwoiOJ9f2LUs6
         1f0jUDEKB+yGd63zussu3jYjiqSSgU6ph47kXCCORdidshQwN78i1kpyPaSyJxlHWxrB
         bQOXe0ekjL9GxhY4C9eKC6oUI+QjUcqIusH2SfsFh9FSoORGoMTeiFEqUe9xkfeF/uXD
         4amTQU8vV+Mq8YyubcYoeNPysFWRK/Y4LWoB5WKjdnpwkNMK3NaOIV4HQQrxBeknzD52
         qTKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916399; x=1797521199;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aaYYH0U8wBj+tQloQ+XTHZPXo+UJDG075aC3sSwfHqQ=;
        b=sFz9sbeV2o3DxcbQ24HNHvJyUuDlqYtHmIw5cTs7EgVCYCQr5c7GC/E37H+q7eUOCf
         ZwmK+4zBimXRfTYJ7+SsqvP4X4NBivF8FUEDVD8M9O7mx87J9ISazmrEprQR2flV6SkN
         v3xonpcsmpXDROptFSBE1Ux0LOUG+wB9JKRH7McryIFoNlg0vEhPqHclxVmDLiL7FhOA
         syF6UyuuywZpDnsnh9Xu1QUlAq6G/IzPQeI/PtFualWsetZ4mFh0465s8bKZTreBM81H
         ZzSbl9qXbN0AZBvRQxuwm916LNtM/HF/P5lO4XdkMYB6wvqXRCBxl+/tZK9oqzel8wEB
         f00w==
X-Forwarded-Encrypted: i=1; AL+hErEZio5ExlMlzcInlK/4xes17TnybQTkD4JbX+zH+G9EnQ/967ESahR4XOEcyR0Fo/ZONTpDxv5yq/Ce@vger.kernel.org
X-Gm-Message-State: AB4q+uFa/9eDN0WfvFPKt0tcqu86yznUvGiwR0mTE8FZd4Jj72WoICfT
	3e23DNiVLBDkHSvHDZMRdQafNGi+9F1vOUAm7Xd1rLENXobyq3amz6Fd
X-Gm-Gg: AZFdTZexAekaql8fOC52pUvYxaXF6fQY1nxFgXaHnAAbCHtRODM1EgHrG6Eg0qH0Qdx
	2H6FiRnIUgsV8Gxe/pmM9q0z7V+2UgukfHqkD519UJ7FmS62ySelMjCnKg7+DeL/P/mfFmEWinq
	2LOoHFkMAXZ/Bz3/KnFssiRPc2PN6qXa/ImryE3QJuwHOvMd+w1H7LsWrAzgAn6FE03lrrNVTPj
	pJH0atQ3LQPG2VNAVVbzQmLaKqONeGozsAlPsxKUYQY/kljd4teyxAodDUc/gEWosMRpIWmf5sd
	BvxGHHJVWJvV/B4kAh4ykuwJlacJ6t3ENofkPV37Z7MsOWzwSTcxUqNBfQlWQkGqJlFo+V0lTMX
	UFtx9SKpS2xqc9Q+jfOnHIpfMT2eDMJvmkH5ZBeY2INm2dxTEtqXlGBhxt9JJfAxGIXSucXtqQp
	eUmv0N5LiotoyELV4DxivUItiA6WvWCQMFccyKVFm6KWK1efFhCjeO9swNXU/rGyefAAyLAJ7Co
	qpmkYpxTAVQ6q/bvMNCNsSCw5fvQPQqU2ddU/IbWLuOzdaE+MWqFG7fdgy3zRY0HJjaMah0eAzs
	BQ6bItnms1jz7slBY7R0yxJts/ln0+VFqaj/sY9fMgyifqEdBQPMrFb3xU/BDCPr5Esex6iXbur
	YyQupT1YX9/3OdvQk6azzaIFtbawVYRHydQ==
X-Received: by 2002:a05:6000:45ca:b0:4e1:3add:2d60 with SMTP id ffacd0b85a97d-4e13add2d69mr5433549f8f.56.1796916399228;
        Thu, 10 Dec 2026 07:26:39 -0800 (PST)
Received: from salem.tailf58dcc.ts.net ([141.85.150.43])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029006aa2sm13975001f8f.37.2026.12.10.07.26.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:26:38 -0800 (PST)
From: Lorena Tanase <tanaselorena3@gmail.com>
To: lgirdwood@gmail.com,
	broonie@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: patches@opensource.cirrus.com,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	daniel.baluta@nxp.com,
	Lorena Tanase <tanaselorena3@gmail.com>
Subject: [PATCH v3] ASoC: dt-bindings: wm8741: Convert to DT schema
Date: Thu, 10 Dec 2026 17:26:20 +0200
Message-ID: <20261210152620.11885-1-tanaselorena3@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Convert the Wolfson WM8741 audio DAC bindings from txt to DT schema.

Signed-off-by: Lorena Tanase <tanaselorena3@gmail.com>
---
Changes since v1:
* There was no public v1 so numbering starts at v2 (sorry for that)
Changes since v2:
* Fix .yaml indentation
* Add AVDD-supply and DVDD-supply, used by the driver
* Add #sound-dai-cells and SPI peripheral properties
* Drop the now unused sound/wm* entry from MAINTAINERS
* Fix errors reported by dt_binding_check and checkpatch.pl

Link to v2: https://lore.kernel.org/all/20261109165522.6663-1-tanaselorena3@gmail.com/
 .../devicetree/bindings/sound/wlf,wm8741.yaml | 77 +++++++++++++++++++
 .../devicetree/bindings/sound/wm8741.txt      | 29 -------
 MAINTAINERS                                   |  1 -
 3 files changed, 77 insertions(+), 30 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/sound/wlf,wm8741.yaml
 delete mode 100644 Documentation/devicetree/bindings/sound/wm8741.txt

diff --git a/Documentation/devicetree/bindings/sound/wlf,wm8741.yaml b/Documentation/devicetree/bindings/sound/wlf,wm8741.yaml
new file mode 100644
index 000000000000..299d1f1ee668
--- /dev/null
+++ b/Documentation/devicetree/bindings/sound/wlf,wm8741.yaml
@@ -0,0 +1,77 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/sound/wlf,wm8741.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: WM8741 audio codec
+
+description: |
+  Wolfson Microelectronics WM8741 audio CODEC
+
+maintainers:
+  - patches@opensource.cirrus.com
+
+allOf:
+  - $ref: dai-common.yaml#
+  - $ref: /schemas/spi/spi-peripheral-props.yaml#
+
+properties:
+  compatible:
+    const: wlf,wm8741
+
+  reg:
+    maxItems: 1
+
+  "#sound-dai-cells":
+    const: 0
+
+  diff-mode:
+    description: Differential output mode. 0 = stereo, 1 = mono left,
+      2 = stereo reversed, 3 = mono right.
+    $ref: /schemas/types.yaml#/definitions/uint32
+    enum: [0, 1, 2, 3]
+    default: 0
+
+  AVDD-supply:
+    description: Analog power supply regulator on the AVDD pin.
+
+  DVDD-supply:
+    description: Digital power supply regulator on the DVDD pin.
+
+required:
+  - compatible
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        codec@1b {
+            compatible = "wlf,wm8741";
+            reg = <0x1b>;
+            diff-mode = <3>;
+            #sound-dai-cells = <0>;
+
+            AVDD-supply = <&avdd_reg>;
+            DVDD-supply = <&dvdd_reg>;
+        };
+    };
+  - |
+    spi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        codec@0 {
+            compatible = "wlf,wm8741";
+            reg = <0>;
+            spi-max-frequency = <12500000>;
+
+            AVDD-supply = <&avdd_reg>;
+            DVDD-supply = <&dvdd_reg>;
+        };
+    };
diff --git a/Documentation/devicetree/bindings/sound/wm8741.txt b/Documentation/devicetree/bindings/sound/wm8741.txt
deleted file mode 100644
index b69e196c741c..000000000000
--- a/Documentation/devicetree/bindings/sound/wm8741.txt
+++ /dev/null
@@ -1,29 +0,0 @@
-WM8741 audio CODEC
-
-This device supports both I2C and SPI (configured with pin strapping
-on the board).
-
-Required properties:
-
-  - compatible : "wlf,wm8741"
-
-  - reg : the I2C address of the device for I2C, the chip select
-          number for SPI.
-
-Optional properties:
-
-  - diff-mode: Differential output mode configuration. Default value for field
-    DIFF in register R8 (MODE_CONTROL_2). If absent, the default is 0, shall be:
-    0 = stereo
-    1 = mono left
-    2 = stereo reversed
-    3 = mono right
-
-Example:
-
-wm8741: codec@1a {
-	compatible = "wlf,wm8741";
-	reg = <0x1a>;
-
-	diff-mode = <3>;
-};
diff --git a/MAINTAINERS b/MAINTAINERS
index c5519d67b6f4..62b7bf6e684f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -30053,7 +30053,6 @@ F:	Documentation/devicetree/bindings/mfd/wm831x.txt
 F:	Documentation/devicetree/bindings/regulator/wlf,arizona.yaml
 F:	Documentation/devicetree/bindings/sound/trivial-codec.yaml
 F:	Documentation/devicetree/bindings/sound/wlf,*.yaml
-F:	Documentation/devicetree/bindings/sound/wm*
 F:	Documentation/hwmon/wm83??.rst
 F:	arch/arm/mach-s3c/mach-crag6410*
 F:	drivers/clk/clk-wm83*.c
-- 
2.43.0

