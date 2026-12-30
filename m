Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624549;
	b=4G8hulZtgW6LI1jOGtMMPCclIi+eZyForxlIy05N8+CdeOS3Fst81+c8ZG4fBiQI2ssL
	 epkuveLaqU1F18fAsavpDMuq3gsnP7Pyd3r7uPxfshTWb0RxVfs4NkAmBq6q+LI9Afky5
	 PkzMPnFITd2y25g5Oe91Uc5nUj6a9K0yp7VZE4lJ9s260gWTzCYmhxiah7dbT3me250N8
	 Feopb6HIvWzgYrYLzNO0ZaS3r32SCtT2fG6OGK1xRq3l79VhfSLUtCa16+CBOQ1IJIuea
	 f4Bv3la/0teZFIVa+azc/Kc9kNvfU3pFZ9uK6ePu3ZpmfITQg/AR15k7yWEe6h5TDYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pHn+MpZBhCGXWRtRO9k3FluBWZViRUsHr+V+uhjrYi8=;
	b=ARnfsDbqT5XzZAPhkejKVfcxWEqnk10ZB7HrF1RSaWTCZPS4f6OvRn0iuiyRrA0r7UqX
	 M37xQlsIIuGQb2DlSzclRoQUK1PpgZrul/j1Q2nC5j4PjzBAMWn6I+kjL/GEsAzJsmT6r
	 U0HxVYyfJZRJx90AG9F5FxjowN2Siskwv3bVojBYvUp/Hu3eijEXKXHYAWNNmIFNyL2Yp
	 lDYPzfRsaCuWhJ5cgcOkPBuugmVdnZdPMfoNHxQybDhgtftZw47gqyoTPkV8GecjfVUB1
	 R39UzNoSzOz1k2pPGm92mnWuLjfc8ufadE9+nOGGGSE5Pg521/ya2LZSRtDGQ68Ukgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gYMlfq0I;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B139F606A684
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:55:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B139F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gYMlfq0I
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce41378f809so5405223a12.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 01:55:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624548; x=1799229348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pHn+MpZBhCGXWRtRO9k3FluBWZViRUsHr+V+uhjrYi8=;
        b=gYMlfq0Incn+VZQhHkqOlrBipHRkKpgp4/HTBDU1NMU7TD1F2J6vRZmp3Ibj5zqpOQ
         bqPKoFJQhqmnkEWKfLMj0uvzw8Ggt2Xf1ttMxT2Huvc5vqywjwXA0gM+jXb1i2VE5cMa
         fGQJ1zjFo8IAn6UEETyZpMJCPN13N3ugwF6fdk/bv5vr6HILpCxVY9OU3opBttPkCCaI
         AE4Yg9eTC85sNM91hFQzABA6gTSu9yih3Zas9ONu+J2itsHbZKGk+sOsKdINgUb/XINU
         emLoQAFRo87oKamXsDqtE6dZHlang6BM2abJRT+Qrxu56rO6vpxfZXMWkiO7F+4OtdkC
         oemA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624548; x=1799229348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pHn+MpZBhCGXWRtRO9k3FluBWZViRUsHr+V+uhjrYi8=;
        b=qZyXqQUi4L5lKOMUVy1EzVToePy338aOw2jUYoMXAru0XRX8ReHlldXO5OZCtfQgTS
         d+eSnaIQSRzvuCGlvc+smYJEIQ51Zb25dx5niEzeLpP2BDYSdOf8dmASr9Mjl4WqWMGM
         cYrpESDAYT3l3UgSEtzdgkiAwFAut5XbS+vr7SoKzqUBzSZT7U1mKceT27wMdvEttTPH
         z2xMeIk5o6T01/YcXJ8fz6dv7qg3sL8F9xw4M3ng8wFM06UkO7uGhq5n3xCWwV95p7sm
         feOKrVxPwEAUvaeFxXwUnPDoy9/PDmL/uTJG3cnAxq1DnjZE19rycJ5lTjPnXJWAjr4u
         tymw==
X-Forwarded-Encrypted: i=1; AL+hErGahl9fFajqg1mF8MVi/E+jZs/5qqTindJPbEo7AGPjBTyAtXD8fsGz381JPp5SPKIZGrS0+HP4Gu/Z@vger.kernel.org
X-Gm-Message-State: AB4q+uGUdOjNKkYMn7zU0nZLtdvEzJzg0Oo8McDEmvFcfl3VTnuNjjFX
	q+3xtLCnHadFC6WC5W7MOrxtiePodrB9Z+xN8TkjoAVUQovxgsZZhA9m
X-Gm-Gg: AZFdTZdh9xS1QWaMLLun9bwNnkpp6RwApTXtimexoLokN0bW2pAjkOj8PzUY36UM/8X
	GOJE7wMLxvCEZJEEspLBDVAmemrbDb2DmdZ33423E+Q5gd+FySv3m9V7Llw1JC28WEQ+qzraTqc
	G89VBqLt53RQ4x6vTHxy+zgJSKdyUZgs/ZZJv9sKqPzol0JUSOuyT/ppT13f6lcoden+WC9mm2q
	GWPOolNZZAyg0jjIWpLSHSlnoGboQsI2YOcsaJi4cmSCgtLSIo4qsBS3LE2QBrXy75bcOwbZpyo
	8Gi7TW8FZmmUiPcg/uUTg9NRl0f/mSRU3AVYsYHOJPyX+QBDZWzJWOMm7CwJxCf15XqDDQLlLYh
	uS+GI2yjcQ0pIXib4NO/hGLCjdgPmAFdh6AqZMOTsxrnYp3B5lhQx0MyNK66pj+77P0dp04WVOE
	fYzdVqjMlSE499Egz7BjxpYE7xUoTXWbu7bTCShp6hoOjbMM7tv8t0ExBug5223A9CZC4jW5m8z
	jjl02M6+V7YAnyZUqhJnRVAgO2yMrNvkykDfPh2+mj5srTYb3zvuz0T19YYXH64VBSnVUW/pBxA
	RCqiTKMFam1aBa9ny999XYbdd0VtePnYCZuzZetze0D6g7j0MhOVz49LXSOP6ZZqO9G6Y1EH3s5
	b7k7G/iQZ34IlV/4KEL5GU1zCWjI=
X-Received: by 2002:a05:6300:218d:b0:42e:5291:126a with SMTP id adf61e73a8af0-430e05cff87mr25060170637.65.1798624547878;
        Wed, 30 Dec 2026 01:55:47 -0800 (PST)
Received: from fyhsueh.. (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d12a258sm23676408a12.8.2026.12.30.01.55.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:55:47 -0800 (PST)
From: Feng-Yi Hsueh <fyhsueh4linux@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	ychuang3@nuvoton.com,
	schung@nuvoton.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	u.kleine-koenig@baylibre.com
Subject: [PATCH v3 1/2] dt-bindings: input: Add Nuvoton MA35D1 keypad controller
Date: Wed, 30 Dec 2026 17:55:36 +0800
Message-ID: <20261230095537.99535-2-fyhsueh4linux@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230095537.99535-1-fyhsueh4linux@gmail.com>
References: <20261230095537.99535-1-fyhsueh4linux@gmail.com>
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

Document the Nuvoton MA35D1 hardware matrix keypad controller.

The controller supports up to eight rows and eight columns
and generates interrupts for key press and release events.

Signed-off-by: Feng-Yi Hsueh <fyhsueh4linux@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 .../bindings/input/nuvoton,ma35d1-keypad.yaml | 75 +++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/input/nuvoton,ma35d1-keypad.yaml

diff --git a/Documentation/devicetree/bindings/input/nuvoton,ma35d1-keypad.yaml b/Documentation/devicetree/bindings/input/nuvoton,ma35d1-keypad.yaml
new file mode 100644
index 000000000000..ff4f94166f0e
--- /dev/null
+++ b/Documentation/devicetree/bindings/input/nuvoton,ma35d1-keypad.yaml
@@ -0,0 +1,75 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/input/nuvoton,ma35d1-keypad.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Nuvoton MA35D1 Matrix Keypad Controller
+
+maintainers:
+  - Feng-Yi Hsueh <fyhsueh4linux@gmail.com>
+
+description: |
+  The Nuvoton MA35D1 keypad controller scans a matrix of up to eight rows
+  and eight columns and reports key press and release interrupts.
+
+allOf:
+  - $ref: /schemas/input/matrix-keymap.yaml#
+  - $ref: /schemas/input/input.yaml#
+
+properties:
+  compatible:
+    const: nuvoton,ma35d1-keypad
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
+  resets:
+    maxItems: 1
+
+  keypad,num-rows:
+    minimum: 2
+    maximum: 8
+
+  keypad,num-columns:
+    minimum: 1
+    maximum: 8
+
+  autorepeat: true
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - keypad,num-rows
+  - keypad,num-columns
+  - linux,keymap
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/nuvoton,ma35d1-clk.h>
+    #include <dt-bindings/input/input.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    keypad@404a0000 {
+        compatible = "nuvoton,ma35d1-keypad";
+        reg = <0x404a0000 0x10000>;
+        interrupts = <GIC_SPI 79 IRQ_TYPE_LEVEL_HIGH>;
+        clocks = <&clk KPI_GATE>;
+
+        keypad,num-rows = <4>;
+        keypad,num-columns = <1>;
+        linux,keymap = <MATRIX_KEY(0, 0, KEY_1)
+                        MATRIX_KEY(1, 0, KEY_2)
+                        MATRIX_KEY(2, 0, KEY_3)
+                        MATRIX_KEY(3, 0, KEY_4)>;
+    };
-- 
2.43.0

