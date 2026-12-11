Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009367;
	b=5eFf/66Hwjmb3PtJuFiwSsQQbYyApfqxfMAqxtLY7J5bbWchvZ+dApLgHtP3p5uEaz+j
	 ABpGmqMrBmCfJzgRtUb5S31yrMpwC59SHU7g/RPqXeUJpLRA3s+ZIsCQn3J2toju5NvOG
	 qMa0eZJBzBdIyH2IcLLlJTT7q9gUojEhlWcRx44ubg6VzzgjK9zS/50JQ4SFzeGofIm5W
	 784lC4JgQofeKAO+WnnLxu+5FKZ9pk9WVNSQYY4WUhysz7V81GQ49Fo8A/FnuL2OGb1mz
	 KEzyF/YFv0zyd7j1EfGlS7Ofk8aCc2G2FZBuzxVmtRpBCfkXbv308NpLu8sAhSH3i2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SBVldcJui5ZVanI2MxBuog7Bh+td8l6BCsNDRS+rGgg=;
	b=Lc8Pz4Ruh+BxvaU0GPy83kPpDapkwrg29OVNTmxlCnIGfyfTxFd7T+SahEQU27DSlMGF
	 sSAqGMbFrvKU2XizbjCpt0t+xNFagznAXoUxI6NvryKh/YjnCRljXuF61jAe4kpM6XO3/
	 kqkjG6yLvqzE1PctfL5ocNQqOVcbhogVzYz+V7LBekFUxOLbZibakY7R4cCAcuvhZFgy3
	 uFJBGBace0SOOKtItZJCOpR6qHJ1LfcJI4OPnkQGY1rj0UCIfWUjeD6cDxYTcDk7cnIxE
	 5Fyrjn8o3h9Vq1TintaADnrEke5KwMVkh6jevqtMspTs+ZLdPKTs65x+ij3CbuGDyJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y+mBEcOF;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C05B6606A32F
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 17:16:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C05B6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y+mBEcOF
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so10961405e9.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:16:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797009365; x=1797614165; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SBVldcJui5ZVanI2MxBuog7Bh+td8l6BCsNDRS+rGgg=;
        b=y+mBEcOFUv5F2skaHt/mL9MOk0RPeBxi8JIwIp5/PrAyqi5CKDzD1rjeEExB1SA9NN
         yXjy/iUi8myixNmS9zMuNfdYdcxsgkb4PZOsV36RfnOFBOJLxtz6bLpvrOs8QhD5Yz9A
         UslRrBanQZqLLPh77FOu86CIIQj7FLpTXLs6MJFRcbv/oRxVOsTt6mbSkJtGuWwqfPyk
         33fkrs6N3bpZjjXh9QORi6/6RmlevtOCJcRYH+gE7od8E2fT/Ta0194vuIZmLbZMqFbI
         HtAyhxR6tP9E3ROfMYlV6yakl3IHLObjXVskO5sceEZe0Rh2xDbF41YrLrE20ZBm8oi0
         G9KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009365; x=1797614165;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SBVldcJui5ZVanI2MxBuog7Bh+td8l6BCsNDRS+rGgg=;
        b=UKSxs1pr7TXzBObn8V8CLN3uSlw3mPrv8oK662cVgCWcxbz8sKkb/n+tzNtFmtXMgr
         1dLkheyJ7mXVpfCNb2oCa4/QjVT0/o1WZnyB7/FJuv+b5szB4OijE/X2istnztksJzAL
         QyqcQrSYPqv37+19G6R6+UxBR7doWUKqrObW6hrrEC27Qt9xJw93ipXdGtgjfdLStjfC
         dyq5nbiN7GSKKmlsS/z1kxz053uLdYX/n1Y6aFBRjN3HhieVIp414LyE4p58g/MHtw/a
         fy3nHPDJyTk/fYmU4mMBnwszyJRL8QuS3Zd1XLmV51Tf8CturP3OYNQOeRwrdcER5tgh
         0bKA==
X-Forwarded-Encrypted: i=1; AL+hErF/l47FkOpgWMzXiDUfI8+9ZrkGr20DWvNQcp6RlowZTLm3szzj9w8MCW/J3+aGBQaTQFC07qxvKNtA@vger.kernel.org
X-Gm-Message-State: APuU4Z+u9K5qI2Qm3NzdcOFDiBiYZhoY1yntqICTcToUHkRLcnTEw0ia
	Dk+p3Gs9ncuQ2reZMLdxSSzGJD0TP4Qms3FN557+qnLJNdZm6ey9l9lb
X-Gm-Gg: AZFdTZciwOTfiWvHm9P5r3KL553p7GsCu6A8QM8pQKY/PMpGG46gt9XiHCvQ19WztJe
	SzJkC+9Cwr594lY8uRd7Qi2XYXEUP+t7KysDGtYYLYE1jFTDLMNVKwAs+Z4YVSmhC4L3s2s429Z
	koHih5rlM/6sjQt9Pk2/NcEWpXufLtQCsCi+TJtKhLkkxCc3+L9J3aAezVU1cypYXdAGIF+KQ4T
	VLVvJGmahvKr9Bhlr/krsStLwyYylts4enCTH+AAbYZFvzeIjlafHqN3nyrRA/+FjyhmbFRlDC+
	L/ufSHHS6UCsK1BW+qvs3AW1f8I5pu6tqRyfnK9GTeOKMw2z12qeVJoHye72nb2I0juYDL27jag
	c+hirZIaAtMDo/qHauijG8yWrC2RvQvb1KaD8PChse2/iI7c2DUpH6Ff8ECRpwvwxGu3raf3QH+
	hx5L3DD0603KBWIEf75brHdc5INyNWtTKPlUCwhvbbHtMSvAW3poceYqe/G4qHDYkd1m5+9DNAR
	PwA446lrrLK20EnrIciLA1QEjqWqda0Idw2F6zv4B5LGoAKEdVVxkSk/COBjwnHkcGAkdu4e8g5
	w6qMmwy/eovxbC3pFzMsWnvexxdu8RmzVIbum+aTioV8C+cAccq/
X-Received: by 2002:a05:600d:4447:20b0:4bb:d92a:6d9a with SMTP id 5b1f17b1804b1-4bc279f7fe6mr50149115e9.10.1797009365144;
        Fri, 11 Dec 2026 09:16:05 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d7a70sm51405225e9.14.2026.12.11.09.16.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:16:04 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: pinctrl: Add SigmaStar SSD20xD pin controller
Date: Fri, 11 Dec 2026 18:16:00 +0100
Message-ID: <20261211171601.2032235-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211171601.2032235-1-angelo.compagnucci@gmail.com>
References: <20261211171601.2032235-1-angelo.compagnucci@gmail.com>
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

Add a binding for the pin controller in the CHIPTOP block of the
SigmaStar SSD201 and SSD202D SoCs.

Each peripheral has a mode field that selects one of a few sets of
pads. A function is a peripheral. A group is one value of its mode
field, named like the datasheet field: UART1_MODE = 4 is "uart1_mode4".

Only the modes whose pads are bonded on the SSD20xD package are listed.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 .../pinctrl/sstar,ssd20xd-pinctrl.yaml        | 88 +++++++++++++++++++
 1 file changed, 88 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml

diff --git a/Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml
new file mode 100644
index 0000000000000..a59ba5bebb3f1
--- /dev/null
+++ b/Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml
@@ -0,0 +1,88 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/pinctrl/sstar,ssd20xd-pinctrl.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SigmaStar SSD20xD pin controller
+
+maintainers:
+  - Angelo Compagnucci <angelo.compagnucci@gmail.com>
+
+description: |
+  The CHIPTOP block of the SigmaStar SSD201 and SSD202D SoCs routes each
+  peripheral to one of a few sets of pads. Every peripheral has a mode
+  field: 0 leaves its pads to the GPIO controller, any other value selects
+  one set of pads.
+
+  A function is a peripheral. A group is one mode of that peripheral and
+  is named <function>_mode<n>, where n is the value of its mode field.
+
+properties:
+  compatible:
+    const: sstar,ssd20xd-pinctrl
+
+  reg:
+    maxItems: 1
+
+patternProperties:
+  '-pins$':
+    type: object
+    $ref: pinmux-node.yaml#
+    additionalProperties: false
+
+    properties:
+      function:
+        enum: [ fuart, uart0, uart1, uart2, pwm0, pwm1, pwm2, pwm3, sdio, i2c0,
+                i2c1, pm_spicz2, spi0, bt1120, ttl, tx_mipi, eth0, eth1, ej,
+                dmic, i2s ]
+
+      groups:
+        maxItems: 1
+        items:
+          enum: [ fuart_mode1, fuart_mode2, fuart_mode3, fuart_mode4,
+                  fuart_mode5, fuart_mode6, fuart_mode7, uart0_mode1,
+                  uart0_mode2, uart0_mode3, uart0_mode4, uart1_mode1,
+                  uart1_mode2, uart1_mode3, uart1_mode4, uart2_mode1,
+                  uart2_mode2, uart2_mode4, pwm0_mode1, pwm0_mode2, pwm0_mode3,
+                  pwm0_mode4, pwm0_mode5, pwm1_mode1, pwm1_mode2, pwm1_mode3,
+                  pwm1_mode4, pwm2_mode1, pwm2_mode2, pwm2_mode4, pwm2_mode5,
+                  pwm2_mode6, pwm3_mode1, pwm3_mode2, pwm3_mode3, pwm3_mode4,
+                  pwm3_mode5, sdio_mode1, sdio_mode2, i2c0_mode2, i2c0_mode3,
+                  i2c0_mode4, i2c1_mode1, i2c1_mode3, i2c1_mode4, i2c1_mode5,
+                  pm_spicz2_mode1, pm_spicz2_mode2, spi0_mode1, spi0_mode2,
+                  spi0_mode3, spi0_mode4, spi0_mode5, spi0_mode6, bt1120_mode1,
+                  bt1120_mode2, ttl_mode1, ttl_mode2, ttl_mode3, ttl_mode4,
+                  ttl_mode5, ttl_mode6, ttl_mode7, ttl_mode8, ttl_mode9,
+                  ttl_mode10, ttl_mode11, ttl_mode12, ttl_mode13, tx_mipi_mode1,
+                  tx_mipi_mode2, eth0_mode1, eth1_mode1, eth1_mode2, eth1_mode3,
+                  eth1_mode4, eth1_mode5, eth1_mode6, eth1_mode7, eth1_mode8,
+                  eth1_mode9, ej_mode1, ej_mode2, ej_mode3, dmic_mode1,
+                  dmic_mode3, dmic_mode4, i2s_mode1, i2s_mode2, i2s_mode3 ]
+
+    required:
+      - function
+      - groups
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    pinctrl@203c00 {
+        compatible = "sstar,ssd20xd-pinctrl";
+        reg = <0x203c00 0x200>;
+
+        uart1-pins {
+            function = "uart1";
+            groups = "uart1_mode4";
+        };
+
+        sdio-pins {
+            function = "sdio";
+            groups = "sdio_mode1";
+        };
+    };
-- 
2.53.0

