Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798772914;
	b=vRkNvWL0bvkVjH7iiwHn/wZFc+PRJeqSKFCqlz4KBqyoqOVzu3YDi/fTqzulSCLqmamH
	 dtZhPwfLn7Pqsfym8vvDSxjOyA/2wnb0fWm4h1aanBqRi1wbs2ulcDEid/KSyGqHA288/
	 +I/4wS2PT9w10y04w1kSBwFl1NSR4Upoz6vfXCjXP2xrhm1GTFS3QHXF55FbauhckhqX4
	 u0iwhvps47GW6Np7ZUY+9E9pl22jlx1b+8Pp9hZ5/XMl6EAyqzSBBAT4n/KzH4vhUX6no
	 nJizk/2AqevfyV9g6dyikE2GQXUQW7hlGJ3KdUQFu9l6hVrKlcmfX9ijx8MSffieJcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798772914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=XTWE59WOK2ivFhWvtOi3AAvITxQqexYJAQ43z57UXP4=;
	b=hd1PyledDf5faR9ZRmjOKOVMI1K7BZlBoWpEYIW11Aa1A4hPj/llAavOERhyj9TPTDQr
	 hMUsfUZQ0whxHVYx6IVRY6hgfVqvMO2x+tCYlHwoLyb3eHuRU8IcjzTTr9G+vn7zyzXsq
	 iMKqcyFUqWWYa1wrUBBz8BIFmWPxqWNg8Br794CwpjeO4BNAZnkpiLDToDCIPOwR+TkM9
	 LTdwzLNHTlIHQv9P9MLcYMOf+CIarFg06Pcau+9HTpSoerzNphYODoWTFKPGScR1uKnrX
	 0FhDNmSKvjnzq19PMKiFDi1ePfnVJzNbCBlMe8ATd4NuwaNK5uHMzBU8bWaVSI66eXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jRtkm2Tr;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B09F606A685
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 03:08:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B09F606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jRtkm2Tr
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso9718995a12.2
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 19:08:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798772912; x=1799377712; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XTWE59WOK2ivFhWvtOi3AAvITxQqexYJAQ43z57UXP4=;
        b=jRtkm2Tr3F3nrhxFYsfcmK+FMy36Es+Tcp1yY8k7bo3UdRIHDWkbBrkorYnW+9p7Ww
         t0yG7T2hs7PUJL8ay2Ya6YSRnfzs9wR2olONTUB267GGOQlk7fCmULO7vnEVesxOpot3
         d6UxDGBHhp+7Y6WQ4x0i5dMISODK7W1bN7nPiWtckTkNNvIyrAptaphsBKEmaXrBmXYj
         pn0cOYSUPCkEm3idZEozxX/YhaLRqnUWDnMbn04UWpxjgsf9aNUAw0Yjuw3e1oxib6Lg
         WthDGDPZFDHm9+wGvM1l9HLliyJirGAxyj3nU2EgdgkbWepqIF29r8QtUDdDfelkMo1e
         413g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798772912; x=1799377712;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XTWE59WOK2ivFhWvtOi3AAvITxQqexYJAQ43z57UXP4=;
        b=uWrw29fh9za1Cm0KBXV2C8sSSAOmCN2QaYU104beJOJXXmfZ9wV9iocZ6xRUM+gls9
         quoXXGhlZHgFDCXrlhFCaw5JQmo8sjFwcVg87Near7H3uHm2HKlLIFjPzbdVrW/5qqev
         n9s9jd5HGi+qXdrI/mf3XglxaybiR4wt22LUCaVmDj3uSbz/wr2SgRyYX8pMUqVeSJCg
         OTumukdffmXwZH77tL7EonOJjRtfxJaeKQkkUGMsg8qMgjGHFDlSBC39f9Po6soFeRJJ
         a7XIFFjRLYCxL+dFkkQ7AoKGn4xUL/yKLAPEMQFrBx1sms81ESRctq1uqpP4IxUCg2vv
         5ZBA==
X-Forwarded-Encrypted: i=1; AL+hErHpjQAtF0fdUCPyspAWeu1XzKgo9Ono4/Fej/IM2QjozSdsdkrKJUOXxv0u2+EA+R1CpVNArOkhyMev@vger.kernel.org
X-Gm-Message-State: AB4q+uEH85CKrct7Af9csORRlftgain4Nf8+oAXyNFLZY2SQkI3PQeOy
	NNFIX3eun2zbjyuLLpFW4z2F1pnrtlbKDwt8JyqMPKKTRmF/TmdiVExU
X-Gm-Gg: AZFdTZca0W2HKJJCTD42gwmi3BLWAynin7XuFQ020OF5TN4MmP+cvbvrqvYzlSbOkAs
	NtpRbvRURzxW6b/JD3jjv2o3M8hQb8+iEvXA49C5P2p6U633TfF+MM3+y4D60P57bJ1gbbea8dt
	GTJLX4OB/rgUU9XbWwUeNE6TLkNFuiPLXTotld7tQvSw/4YugLgXwjTJrEfHlTxkd8+nL2Nt4Vy
	Rq2XsEjVoMafNFoTaaD42w+zRx+tomxUeSGjaB3+fTHnpjwjFP/H3c9O+tkrk1Zg+8lvUzTublc
	Bcrwh98JFEtlq4CSHg7AQtGnZF0O4Zp8RS62Llg6UySyrOdu1xF+DA/JEJjwbVJw9Rm17v6D/7S
	PN69TyUR/pmFMCEEKhDDDmhaz65XEqc9Y2L4skto9JLGDowERfC8vV6P/KjMUWgfK/Y/Y+QXn6Y
	e5xZeGY2YTCLEVB0bzE426MTAtbkQPTqHarfVu6mdKnaJ8AeZ5xjp+P2bGUl74KePKrCQdyVis9
	hPIPHHqXtELmeQl2Mi/oXih2rsJdArvpGDjc2/e14sZxAapx8rxaSyKJnPySruYs9prwG0f6S0Y
	REFmV6oH/xjvhiG/p+mXRvtknjJ4E2lJoAHX6Bv725757JE/1RitsAg=
X-Received: by 2002:a05:6402:42c2:b0:6d6:47d9:40fb with SMTP id 4fb4d7f45d1cf-6d647d9435amr12626420a12.38.1798772912447;
        Thu, 31 Dec 2026 19:08:32 -0800 (PST)
Received: from [127.0.1.1] ([195.155.170.199])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d36e358512sm8866636a12.13.2026.12.31.19.08.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 19:08:30 -0800 (PST)
From: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
Date: Fri, 01 Jan 2027 06:08:23 +0300
Subject: [PATCH v6 1/2] dt-bindings: iio: proximity: add Imagis ISG5320A
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-isg5320a-v6-1-1b6733222110@gmail.com>
References: <20270101-isg5320a-v6-0-1b6733222110@gmail.com>
In-Reply-To: <20270101-isg5320a-v6-0-1b6733222110@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 Joshua Crofts <crofts@kernel.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
X-Mailer: b4 0.16.0

Add a binding for the Imagis ISG5320A capacitive SAR/grip proximity
sensor (I2C), as fitted on the Samsung Galaxy XCover5.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Adil Hüsrev Tepe <tadilhusrev@gmail.com>
---
v4:
- vdd-supply is now required; the chip does not work unpowered. On the
  XCover5 it is a PMIC LDO.
- Krzysztof's Reviewed-by on v3 is dropped because of this change.
- The example uses IRQ_TYPE_EDGE_FALLING: the chip pulls INT low on an
  event and releases it when IRQSRC is read, and the vendor kernel
  requests the interrupt as a falling edge.
- The example no longer sets wakeup-source. The property stays allowed
  as hardware description (the vendor kernel uses the INT line as a
  wake-up interrupt); the driver has no wakeup support yet.
- Drop the sentence about the phone from the description (Sashiko AI
  on v1).
---
 .../bindings/iio/proximity/imagis,isg5320a.yaml    | 54 ++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/proximity/imagis,isg5320a.yaml b/Documentation/devicetree/bindings/iio/proximity/imagis,isg5320a.yaml
new file mode 100644
index 00000000000..4671557ba58
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/proximity/imagis,isg5320a.yaml
@@ -0,0 +1,54 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/iio/proximity/imagis,isg5320a.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Imagis ISG5320A SAR proximity (grip) sensor
+
+maintainers:
+  - Adil Hüsrev Tepe <tadilhusrev@gmail.com>
+
+description:
+  Imagis ISG5320A capacitive SAR/grip proximity sensor, connected over I2C.
+
+properties:
+  compatible:
+    const: imagis,isg5320a
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+    description: active-low data-ready / proximity interrupt
+
+  vdd-supply: true
+
+  wakeup-source: true
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - vdd-supply
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        proximity@28 {
+            compatible = "imagis,isg5320a";
+            reg = <0x28>;
+            interrupt-parent = <&gpa2>;
+            interrupts = <0 IRQ_TYPE_EDGE_FALLING>;
+            vdd-supply = <&grip_vdd>;
+        };
+    };
+...

-- 
2.53.0

