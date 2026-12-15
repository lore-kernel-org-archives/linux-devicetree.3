Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349469;
	b=hBw3artFdJY8jmAbg++iXuGMcLbCUR0CYF1NHW93tvEr4uyqo/ksoLdfDgVWDpU2xGSz
	 +vpPzWwtOY5TZa+LOEPEFYN59nPnWNBtp+IWJnePLPo9+fiRWl2ufvpVCGmzn5GvtG1a6
	 D3ygqoziRkeV0m93yg7gDhbpCjgXe24Oq0FR6k6gIxWCCF2ggpYll++NAj65egQtYDuqD
	 Gz2kTFlJHZIZGcXpwNhelmE0qulPP2axC+I7SKI19tbjG04m15okxHPMPC8Kyv0T0MIuS
	 qMjBDweG2d/Mcvx2PRkyfSUMvStMAkhfQTRldlXQOA5AGLomrYfUgKM9jQOvwXdrYYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fRLbgZS2uoeK+fkl3z6lII15qrhTmC7ovw6Cnf+hp7E=;
	b=f6YVuiUgCiks0KnMUL4p9Z2X/cH53gRTcOr5UMCy8wKg9ZkYEYlfjdWuD6WLkkh8hyWF
	 vT17kV9arm1rBla/haH9rY+u4az9QnAt6PZeb9WxByXqLd2OTxttpvX5OaZ5ob7Yd8KTe
	 wLTmpwMaG/HdUGpwGERvcE62aQVggLJXJYDfIt/veDyLJKRZrGTDUflIWmMGcsVu1MmZk
	 ZekOXsldEq8jTZqkdUJ7XI2bVo+xU80pSlpI6sqE4zCT4HQLfHgkqFN9prp/NGcS+7wgq
	 FzpENF8bs0I1yp0R6cHGzpZEUJWR/xX/2ubLkuIdLCFTO2IdY8z3Uw7o4Mm2Fdo0bng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=V6YQFlf5;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E2B606A69C
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0E2B606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=V6YQFlf5
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso172054966b.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349467; x=1797954267; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fRLbgZS2uoeK+fkl3z6lII15qrhTmC7ovw6Cnf+hp7E=;
        b=V6YQFlf5Jg966upkSkiqGfcjGQ9AzkKVvbyYBU0LvFibGbWYua1/aCDZi3Rg1WkC7i
         SvVku30DlCjxtWSYtW471esMEfQ+RTaqaUfNnPWCvoIEMSzSj/FlclZTarAByUZw0c2K
         KE7gW4EuZc8iXKDfDsgwuAgUl+nAElvbjZ6bnlqLo7YkMmT2LdyiNnPMNaET2uyBOrz4
         xXRtH2Drs4yxeWR721D0ZOoHN1vyJ+IyIGSAcxOxngfGO4BxxXmhq6t2KDo5aPTZqbrB
         6iwbvubeC//0yB9xB52pVwpXCltkRF5MrELad867vMOt6pkZBHhrA6HXIqfGvZXUUYrY
         eGBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349467; x=1797954267;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fRLbgZS2uoeK+fkl3z6lII15qrhTmC7ovw6Cnf+hp7E=;
        b=gOhAB/IfYoCHBwEHa9ZPBjVEfVcBa1RD6YQGCS8rcEWiUiasXLBgOlejqIcv9CRPfy
         Iq5yPJgSAcS/FMJ//QV0l4PWQHy4wfrSxNeYPtKcVkvtiX6WiKoW/Bgm8LnrP1cjjHk9
         Z0VNRRK0isbIFiEkAlVLwuunMc3jUmOBeESQdoXjA+CzaviQDzvXdfpq+5JykHa1AIpQ
         mBID7b9eeyPg64qwTZxG8Zd+8JbH8jYE41t24GB26Se6URvFAlSP9rj1SnlSc84xSdkG
         7BVFS5AjhtHlDYb593x8qxhgJZaE9/YU2VMrC1eGujMBThJGJpkWpYtpoF9HQxyNSAoR
         UYsA==
X-Forwarded-Encrypted: i=1; AL+hErHp9S9BnhUS0zLq70kao1HhLlBeTlwqgWFOrhmzK6jr0pulk1QDM9y94qtTyQOz2+YZdi23kqh1q7UD@vger.kernel.org
X-Gm-Message-State: AB4q+uGDDPCJv87WtXPN0riy8OAd7m2IaMnvvPnIZyx5Rui55fuFyhhC
	+x5XTqNC7siLvuI+iON1YZRZwRmiERztozNpllB54YmUnc5GBklOXTW4m3F08g7BwcmACi4dsZ5
	3SzoqtBM=
X-Gm-Gg: AZFdTZffxGWoPpyoYpsc9nVdscfaTMqMZKxjt2I7aX47uugl3b5COpptiHbCZAFVoTY
	wk4t8VpYZGJZ7zMtKdOXxd1quQ3/kPYZteujq2HqMbGDTAs13T8q5scgwec5RCJxPthSeizSgzg
	3fx6BfHbH35CBD0Zn04al6c7f5uViTsTQR4mzpjYRqLOfXpyiuTrgh8EFns/hRgrPv/mCp4LTW5
	TJX18DW2Qb3FwQUnx5uT9BEHgZ+AiT3dOb+dz+mQPHD9EqCQ+plkkjBui/MiDN0AjfQEpeEDKpr
	wfAw+OfTNr8yt/LptcrdrLixgLlQGIdE0sBnN2BZg2vWx/j6Qwqo5ObuPRgo76AYa/xYx30mFic
	ZDHoWgaPu0wZRLzYdYTxoEwNHQoD6XdT7nDXyaWl8DuYuEBTliPMzUaXxh71FoE/L8cUp/y9XjI
	lT6iTBgqwWECT89k6J1Ntw9cQhX95F7HGzWLu041zbz2iNQLI0h43Zjc0RuOC/BtyjdRQkVkhR/
	hphmbKOBShdX/wbQcyK6hKKUBRjjtq0D4VKDeNz2mtboIen1/iY3rymAE4yP2vJ+Zp9n3PNTzU2
	r9oRfv5FEEPwu8RT9zAMwjhlAL49xuomOvclQHf0yzxPESSoBgS3Yexy2JCULNZsa2Wjq3XDwP/
	DQMtBFoKYxVpIbfimzCNwLAFk6bUNQ+Z8x+8cunBc
X-Received: by 2002:a17:907:3f18:b0:c51:5589:355f with SMTP id a640c23a62f3a-c55f363fa8amr693691966b.5.1797349467393;
        Tue, 15 Dec 2026 07:44:27 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:27 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:14 +0000
Subject: [PATCH 04/11] dt-bindings: mfd: samsung,s2mpg11-pmic: Add meter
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
Message-Id: <20261215-s2mpg1x-odpm-v1-4-4e28d6b77caf@linaro.org>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
In-Reply-To: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

The Samsung S2MPG11 PMIC includes a power meter, covered by the
samsung,s2mpg10-meter binding.

Add the power-monitor child node and extend the example.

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
2.56.1.987.g2ec0ab4260-goog

