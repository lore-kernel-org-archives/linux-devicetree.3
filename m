Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546850;
	b=WL+RfyQehZRHAF6hp0Xkw+oTM3N8xJ2qdoIYI+pQU0o9u2mVtaGIY2R6+goMn1lnJlI+
	 TBUTPfsQKOsnN9XM4yyrBc5f24JopNLuANkRizoZCPQTx4UVxVSFq6KlcomTffFMqq0Cw
	 55uWtTh6jrw3YKSnFakowhpIAErkQXUVPOrtXNlyeKHuBp461KI0zyvyOrfp0ihAgfp7/
	 OYww0lNJmeu5t4UwrAdMQF1DJGCzoskam6FXapTUtIsQ+9WN20+bsBfIvdLoaqeiQIuJ9
	 Plbbxhfmz/QuTDXFrO22CRsyybplNmPg1mWntM72SNpJk2ruUQbDYqph0FexMyCsz5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=iJFMhT6EX/6Fu7yf8X6MiAu8cuov6/RPU/9Q3Jhu9Jw=;
	b=DuGMyk4aeceg3bX5WzpAOBOl9KXynfKTh4PffQ5Wa2xetZiDdhcK4nUmQ3WXHQXwPWZ4
	 5tbOHl1hrPRk/WHCsn1mTJFOvCABA5LI7927U78w7cCfY7yjKYWUhto+2PJoHWL1F3olp
	 MFzQz1xvQYEZnuY7rLBOCKZx283qCcj8AlBA9BRuCP9dEMYE30UXVfQJfO9WWi7KX9KNB
	 uUJfPKlXS1uuDqwJPWJ8XiX7DASxbVvPQZrcblBrc9qodNny86cPDdUFXs/M0xNVG6s+p
	 vqNPgFFb7/lnqw9ZM16wOg+l5EYnwV/unHly1DPuyTXZCRp52a/8n8tYFNlPyCl1FjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nzCKYlnt;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7D78606A33F
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7D78606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nzCKYlnt
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c560b2eaa55so188908366b.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546848; x=1798151648; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iJFMhT6EX/6Fu7yf8X6MiAu8cuov6/RPU/9Q3Jhu9Jw=;
        b=nzCKYlnt6fmOVk56GrTeJMWvkYhzvfj1GZdT7FFDHRhxUe8dJs+fFKb+VFnG2q1cSY
         dI2yVD5Zkcx3ulMbd2n4TCXVio1iqobUbZVbmRt2AiKbF6gxO9lFYpdkGcuT7nzX3M3X
         5V6693fCDJ5wMYjYeLLX+WY4r04IJsFo3Igcuz+xIwK4MyqBsH8vAFoJK1t+o1DMnqk1
         yrEmGrF7my6qYChfFc226NIy+4BJd0uNY+87TVnJwuBGhYKSRSi+4hIYK3fzD6QLSkny
         hRi4nAJVI2Z/i93Y0iFxAlyCa4KvHYVtn876Q2og6lReJ0x0J4YfhWEasF7U8nA6QyTC
         d50g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546848; x=1798151648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iJFMhT6EX/6Fu7yf8X6MiAu8cuov6/RPU/9Q3Jhu9Jw=;
        b=x3oM05GnLDog0OCO1eA8DpE21rXVckr0Ah9jtC+sjMTLSm73KLSR+ekkjdbBLTWovy
         S735iP71qaMq6GbV7Xy1LV5W6DU1wDioNhRj4XbIZvC6iBVpRb2wtDyZfbgZDY1F0XnM
         jhGJjzmok3GecYyPsK445WlAkQMNwZcjNAO+pFER6HFeJz0Exd42dw7jndM6JL4ZdPdu
         IKFNzOCvStNqUZP1wIh2Hx3fn3o5Gfs2pTL4CoV5ACA42OAnCIjM9GW8S/uAb2oyb4nc
         NjjIiyMqpWT7wwQZ7PVXGUSKigBUCrb/rGxXT2moUs4s90g2KgAR2vn0MR1r8Jw20Bm9
         6doA==
X-Forwarded-Encrypted: i=1; AL+hErEPx82TLTKT02gTqub1D242tfjp//56+4+XCvFe6ct0yecV4kXuCq0Wjh1ou4N71sKdYqTp/Pwflvpx@vger.kernel.org
X-Gm-Message-State: AB4q+uFVGns4CEEEkpt5AHZDFPrO4YB93C3aZXCAwOGo1DyR+31qFG7x
	vXfxfJQhiL+akAfjkiS34ZPHQ+WXYmYQB9/I/oIHdr3LSlToHodUGoSjSzFClNBOWvc=
X-Gm-Gg: AZFdTZd5JRGQvlwhiScFHQWxBbL40D2saeokuzRcS6NfJODUXeg1TG4ODUtMd58VSHL
	gef2SOr582gcO6KzIOJr3taqvLG+JlhUsSieHczGenY3uhLipLZtIrBeyfQ1KFqWrB2hjmdX/LU
	0NdqlKpp4iwUXFcHruL/qrojgZXtOyqXHv8eilshzdAZBxUyc+Q+kmEOrUrQDcxR12DWCawn7hJ
	bE/pX2VT7W/5cAsEgZUU1erArYflBxjAQSLAmYopJM0EcyKS+q5kf+DmFRSKxP9TXQlJbdO+gzm
	ShVMiHkJzKRZF0ZKLyTuWopLvBkShTT96mceFu1xMHSax6sRAX7RZAlMsZK1XeWIyqEdPNF9U+I
	BaBbt8FRClBMKDN/g/x50CRS5cLddB6zu0HLQvbves1N7bdiO5tAaLuOBIikrMO48QnBHIx5L2L
	R2ebtXOEPBye5KOT5TwLkLqriNlHMe+PoQyzHMs+qw9UG9FVTCrR2QvUn6UPej24KFcBm12cI23
	LX9A7HR9PznpD3ii6pGOce9lVEfCh+pqxcdpWL5g6fkFcFKSiao52Ohj6EipCMIdTgdbf8EA+7Y
	+Qk07DZuzGvcirfKj5495LIbu2SjVtvt1xcEZYsaHW574JiY+kRM55z5OnnFTKxyaJOmEawvuRK
	r2VI4sPth02BXV1MVdq1yPmophRtYzeHEeYZw9Dc=
X-Received: by 2002:a17:907:9344:b0:c55:8b4f:6245 with SMTP id a640c23a62f3a-c56a3789da0mr227986066b.49.1797546848454;
        Thu, 17 Dec 2026 14:34:08 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:08 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:04 +0000
Subject: [PATCH v2 03/18] dt-bindings: mfd: samsung,s2mpg11-pmic: Add meter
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
Message-Id: <20261217-s2mpg1x-odpm-v2-3-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.15.2

The Samsung S2MPG11 PMIC includes a power meter, covered by the
samsung,s2mpg10-meter binding.

Add the power-monitor child node and extend the example.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../bindings/mfd/samsung,s2mpg11-pmic.yaml         | 29 ++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/samsung,s2mpg11-pmic.yaml b/Documentation/devicetree/bindings/mfd/samsung,s2mpg11-pmic.yaml
index 62cedbbd9d8c..625b01ceaa9f 100644
--- a/Documentation/devicetree/bindings/mfd/samsung,s2mpg11-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/samsung,s2mpg11-pmic.yaml
@@ -25,6 +25,16 @@ properties:
   interrupts:
     maxItems: 1
 
+  power-monitor:
+    type: object
+    $ref: /schemas/iio/adc/samsung,s2mpg10-meter.yaml
+    description:
+      Child node describing the power meter.
+
+    properties:
+      compatible:
+        const: samsung,s2mpg11-meter
+
   regulators:
     type: object
     $ref: /schemas/regulator/samsung,s2mpg11-regulator.yaml
@@ -64,6 +74,7 @@ additionalProperties: false
 examples:
   - |
     #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/iio/adc/samsung,s2mpg10-meter.h>
     #include <dt-bindings/interrupt-controller/irq.h>
     #include <dt-bindings/regulator/samsung,s2mpg10-regulator.h>
 
@@ -77,6 +88,24 @@ examples:
         vinl1s-supply = <&buck8m>;
         vinl2s-supply = <&buck6s>;
 
+        power-monitor {
+            compatible = "samsung,s2mpg11-meter";
+            #address-cells = <1>;
+            #size-cells = <0>;
+            #io-channel-cells = <2>;
+
+            channel@1 {
+                reg = <S2MPG10_METER_EXT1>;
+                label = "vsys_pwr_display";
+                shunt-resistor-micro-ohms = <10000>;
+            };
+
+            channel@10 {
+                reg = <S2MPG10_METER_BUCKBOOST>;
+                label = "buckboost";
+            };
+        };
+
         regulators {
             buckd {
                 regulator-name = "vcc_ufs";

-- 
2.98.0.rc1.299.g237ac43ce3-goog

