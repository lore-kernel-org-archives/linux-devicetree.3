Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843927;
	b=P5Nql/a5pWbw82u5sWYqrZ4BVMEtf6lsOHDAjz2u6I44GYFbCzznmWDYOy/CRw2EDC8O
	 lI0A3POGTjEnFjWOff3yErk2EsWYA+R9lApuK+cwPdYUSUzO3nWQ89mJqZGMOBOl8O5W0
	 7a4DZ568lERkp6moTsLw7soLKKF2QDp+dD1LVKRKZtPPGY6RxfcHoOXp1HKGjxfVT5cYX
	 k//v4Tky9k2sqjqE9vvyqv58kgKwSrhf8Fw2krewPD2spvQu2Y/bo2K0GLp0RSL8eOrVX
	 Dfim37qYOJ2OP4fUDlW9g3I9LiqhQE4MFEoLcaTyEq9MMJykFZQpuJgeFMl43rIH7kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=4fI6y/TGA8Dnaf+ELtF+o/yQqHfxJ+d/CPfV0/I8bzY=;
	b=IxsJ9zIWqY908iG60LwwS23YBn2GmAfke05jygv8wKC6hK2gU6PmF1dGehYpYOe4AYxE
	 WdMoe3ZhfrkbtXoZxgWy6jCCSLvdvdp+GrxIicmRiYLFQwEyJdB8Dqor/0cYm75YEnvql
	 LoRl2nUMsKzTCGnPXhso5dN3rMbk0qAQwuZWon4M0hiHBmYCiUHonF/Fj2RLGfTPAuF3C
	 8sm1fEw12boIgoyohv59HAlq7NYZ0Y3upcSzn/Ui5R0bSE5MFgSRSef25+eOyk0Sii+t+
	 ZdF0CtHyc6yIhh9DwS/61vnEsN/rdtgHYfFaJ98OGo/QVSfWU9Ymj+hFuZ9UaE3j30g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wV7qHca+;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4006606A699
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 19:18:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F4006606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wV7qHca+
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c39f13dde3so1105347e87.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 11:18:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843925; x=1797448725; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4fI6y/TGA8Dnaf+ELtF+o/yQqHfxJ+d/CPfV0/I8bzY=;
        b=wV7qHca+5HJsFFLkXqchU2gLk5Z0F2L2KFnzsfIuZV1mn1L7WGgMKTbJ1JPsf3x0Lo
         TG5muM5i8KiXonpKwYpi7J6ZipIlQK2Nn7vbzGldCcpaa07daU1dZq9Ul8BDI3i/29X+
         C9QnCHZd/15QjmIJFSYH6eUQkEftkWzX8RjBIyRHFKofDQ7weGPJ4IER5wDv7HFKYCyE
         QG4/anvwaLSv1Wo2hx9YL0V3ZL/QIQI5m2lAAiP69nb6T72208JPDGuicR7z94ATu6uD
         WLOv4TW9A9QCNN0JF/Ry2aBX4/4QjwjFJ+rzaKccs7VBoE0ja2fyP7Sf/U09qocVEq2L
         O+xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843925; x=1797448725;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4fI6y/TGA8Dnaf+ELtF+o/yQqHfxJ+d/CPfV0/I8bzY=;
        b=GC1EoXCZ4fgI2bH96p4s+GcAzEHXkFWbtIyjwKXWepANyrDIGUYd2aDVOeW3un9NuC
         zySLzniT68mnFe0zTdWPMvV8Sxa+fEji334cRk9H7ZxQ+HVM1ISQHifIYZrUWm7m39QT
         KXJPJf91pPYZkim3Ukv+FXLbkeunKzDOfbnH+xlT9lKpdu07lEnT4uNMBNEaWzx9+w1f
         Ju6DkRfZ2c+p+SYY96q0VpTQcrv1ZFSEkGxIbVBR47T8En8k+0b0selfFPOR3NlBbn1a
         /FGRHoRdWiI6zrljwiLN6foGVLJ+pQ1aPbTakdn2lumxiiPb+iaLvG9XYAOsmOjJJLEb
         Iu+g==
X-Forwarded-Encrypted: i=1; AL+hErGN6IaapqVjvCqsW96k/Bsv5Na7b0VUcfTmh24Ve7Ndv2j0EVrJYa8occlYAcrZdoTOeIpAngOvAr7K@vger.kernel.org
X-Gm-Message-State: AB4q+uEililGB+VcblkoCUzcpHlhbiQzdcH/FzL3H2g/8O83LsNWSyFz
	xJeQpdosojfZuT+BpW1PGFFT17FbxAN5v3FdwgmOk8kWk42/YsF5PWpGxzMeUsdI9ZHzog==
X-Gm-Gg: AZFdTZdpOY2OTBoAI4+waIl3ULo6Kao/8ntBwFK831WOjbKBXlrJSVU9xgmJhRK/Ryn
	zz23ZhxIUVf2ZYibcTertiPdjb/HCzxVx7+Fc3n1KQeKRvxxZ1R7LBD8pp2Yp+zg3Wc2CTAUTAS
	6cN5hy7yIvS0c/20Rm518SfRIBT9w/4THHvvUBwseO9U2IGGt//ehkOCkb9YeFcD7FwEIYi+U/8
	ogg2t06f1iT3Gc6RTjiuN914/Wq3SETWuyrCbA097GJDDXAInAWUJdfSDB2a9EQ8HOGp9x+qWTo
	WNt3lSt7X56qD40Sy75X2LtkcBYaMasHaT7VULHruqqR32XZjshT2Wg2EQFbYtYo8DXwdiP/W0L
	MKf+dBki0dV/wwxP+Uukx0R4nQ5l+Szq4QMK0eUD5FDKrK63hk3rYPlbAIBsZy8P7jPobhke1aO
	e0yPfr9bJCWIAdS6uxSQAa7JdJoDrX6e81R/gukP+n1a+9Wz+mqRsASk9cd5EGUj1t/HE+9vpvj
	weThDbL4JpirdJ5bexZ7u91R5tTJph01cOWco5hmm/6ptQfwMkdDXVTcRicvC+xkCS+oapQr1o/
	G86nKf+6FcSNJjK5h+fNZmRQIIZt8UOJvxG7yZZxyvxdf9VQfz9/lJ8=
X-Received: by 2002:a05:6512:1103:b0:5c3:9c93:4a2d with SMTP id 2adb3069b0e04-5c3b4bdf961mr885113e87.19.1796843925155;
        Wed, 09 Dec 2026 11:18:45 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b462d1e9sm719681e87.83.2026.12.09.11.18.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:44 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Linus Walleij <linusw@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Russell King <linux@armlinux.org.uk>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Drew Fustini <fustini@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
 Jason Li <jason.li@cortina-access.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Fil Dunsky <filipp.dunsky@gmail.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 22:16:10 +0300
Subject:
 [PATCH v10 06/10] dt-bindings: serial: Add Cortina Systems CS7542 UART
Message-ID: <20261209-cs75xx-platform-v10-6-157c730d7a41@gmail.com>
In-Reply-To: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
References: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Add the binding for the UART found in the Cortina Systems CS75xx
(Goldengate G2) SoCs such as the CS7542.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../bindings/serial/cortina,cs7542-uart.yaml  | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/serial/cortina,cs7542-uart.yaml

diff --git a/Documentation/devicetree/bindings/serial/cortina,cs7542-uart.yaml b/Documentation/devicetree/bindings/serial/cortina,cs7542-uart.yaml
new file mode 100644
index 000000000000..62f80d7220b1
--- /dev/null
+++ b/Documentation/devicetree/bindings/serial/cortina,cs7542-uart.yaml
@@ -0,0 +1,52 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/serial/cortina,cs7542-uart.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cortina UART
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+description:
+  The UART found in the Cortina Systems CS7542 (Goldengate G2) SoC. It has
+  transmit and receive FIFOs and a 24-bit baud rate divider running from the
+  peripheral (APB) clock. Other SoCs with the same block, the rest of the
+  CS75xx family and the Cortina Access parts, are to be added with their own
+  compatible string and "cortina,cs7542-uart" as the fallback.
+
+allOf:
+  - $ref: serial.yaml#
+
+properties:
+  compatible:
+    const: cortina,cs7542-uart
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    serial@f0070110 {
+        compatible = "cortina,cs7542-uart";
+        reg = <0xf0070110 0x30>;
+        clocks = <&apb_clk>;
+        interrupts = <GIC_SPI 6 IRQ_TYPE_LEVEL_HIGH>;
+    };
