Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546849;
	b=TweNwG51TblR0Yoj28rrEkPuGpMC6BxiJBTNStgRajB34Xvb1KW6r++gEAHk9nceYhpi
	 XJvSOD05wI8WJItbNzP+te9Ebv8Ud9uc1tiYD7nHvrO1+DakYkNwZDki9tWTHThUTLiD2
	 ZcUo/0qCqd1uKgUvz0l0lqZVgT6RMb5RRKeRtPuvmCAXgK3X8ohXc4bZwjQiVce5CE+gk
	 PSXLrnZB6P/iN2P/v8uNFskJnMuCIwLwYMN/xG+ICuIJ4AKtUqNJ3yU1jEDLoUWCqg1FI
	 RgTW4ya5lEF6K2pkUAw7hflZjtm4uh0sHWW54A8xpY7uvC1IdoAXPOj/PwNMDEttJHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fI6MBUSalyXrnCV//QOeUI/MW694bt0UxIwlqqPVKQM=;
	b=heONPtWJR9RCaaBriosBif/RNWzth6xEmpUvmD+NTZV2VD4f3x8OQrJiIC+2VXxnkn6x
	 uSZvOHj6sEbUta/djaOQRB3y92oCv1jtcRwLS3+RF0mpHGjfS0MPYRPkKCXtD9hIsoqHU
	 qlPBHh3AqFOXnJwVC3FnxynyLPg1iHrXykNs9WEwUdxLqh4tU1gIyMnSKmpi5z0rv8Qur
	 6ZuzesDlGQL1lUr4uIn9pOwtctoHgk2sbIQTF7qF1ab2ZQXCu8jklq8KehG14osUCkBGr
	 NpIv8Sr/7r1dVCMPvZtQ3c8Bv1g+Gpv/v/XbydShCaaPI/V5NexKXtfQi2wOpgmUq1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BGeiJ8Mp;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE08606A332
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BE08606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BGeiJ8Mp
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c56bf0629c1so14224566b.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546848; x=1798151648; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fI6MBUSalyXrnCV//QOeUI/MW694bt0UxIwlqqPVKQM=;
        b=BGeiJ8Mpqp1XEEl/OtC6jZAXvJW12yYKXDTQBCkQCRuk8BgEbWeG2d+9h+J/LjbSQ4
         36hHOfc+2PqwLMqYXrtISgAPBBe1DJ6WiScXYRa6ARuHypNds9CcWvjXOB5Q9UEgRISU
         BG9h1gbIY6TS1NR/iT6z9/H/AtkTqL2KmS2e/1TZXPK2RIfD37NEfP0hWRXbS8F8p7JX
         FGon+NtB4i3AbODy6b2jFr77SDjlcp/JxBAcV8hutE1dT09Ci1EA/s1Iz1DJmu23uiwZ
         FDNsoPzn+undTA2w4WEf5JWrn+nHO3SSpno6bD1p2pIFmJLSN9xXL/nJr6XVdxgcskPm
         Ig6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546848; x=1798151648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fI6MBUSalyXrnCV//QOeUI/MW694bt0UxIwlqqPVKQM=;
        b=CuYW6XStxetvuHbUNSAGskqOf+WuQydtrPWg7xveakOVvoZOxbfY6Pg6CHu/ay/DJa
         hp3gxhBcg3oGTb8hqMLi4V4RRwtACZAxI1QzP/BAYwDhy1X1+fJ113K7UYaOX7ZyUqQT
         lzte3hr4/ivu+TgwsUXyZMBBUwQfWWYE2RiHB82GC6YuGPVwaRezuU7opHgbBUG5QGJ2
         SJ9sB653DfCoZ15pb4J8/ASoPacJPd3r/yjtoNrx5RxViwVpI9G2Vy+gsJlsxsC82Bnh
         cjeIoRUXyUEQpJjDsTqDow7xiFHhfH1qTguCQhV8dPhSENQySoRpMPyCz4Esqkv4+qlb
         L1MQ==
X-Forwarded-Encrypted: i=1; AL+hErGCobwGDZKtP0M4J2mgksS8+L8acWJJ9uH3KjRiTKIxEItIGsM5SxqR2rNoTULFSAbMR9mtirEktHD7@vger.kernel.org
X-Gm-Message-State: AB4q+uHkcdSmRCI3qgyfQf7eJO/8PIknTOwPvlS0L0d2+7PlkPYWeiFP
	GLEIdh3UyCRZoO36YmtXfzusulK6zcdnz7mPjr69oUhOUAmwo8DeQOkRx7PNmjo6TDQ=
X-Gm-Gg: AZFdTZfu4RyY0NFOGnaLp6LP2Ln4mHhnfg6mNWNOoeNGRXDdPn2iKrOQvNBpaAj4Pj9
	DK56ouKX8E3OwilUAxA4+GKncgZlw4B3uFbSv5+ou6V667EP1Nya2F7i46fjlNnvjytsz3pagrH
	YChPDDOjtU07Vn/OyF4ri4ckkqfhLzkxR0IMmiXfKLsfvRdjknjdAJWfh97PwVrWGWk2X7U8SGc
	SxTH+2yP1nvSyAaDJbVlbkytTwqJgPmiZSBi74/2b60fcy8PXApHtd4D9mY+Iyrl1qfH7zwVWWg
	W7KgV7VcuHfy70p8F+WsFOz9FYGq8J9iXd60qRbQot9KKBG3k+eYGwBRUYylMJsQBuTPnFj9PWu
	z6MUhLPWPNerZ2AsVOy6Wys20prwwjNxoCpvW/sYKw8C3apJE3/MEA1x49FfDSJMMFxyfiJkSSy
	oyC6rKOXPdvGAJJFluShz+mDVZoHkjOpr0a8x98W7XgeQdv16uwO+lU2mxJVhjxZZGW4+CfBhy8
	G8LkWqsLt1Ln3MwCzyWdcBD9OCV/6ZjVGcVX/j2AasL8DjZ8n+L6uiPK7IO9KrH7oUYJ3KrmpBf
	XZ2D3rui/ESqDxzC7G6zz9twj0AujBDiEie7rWwcE3oGtSZMVCIkKiqnqbthPUwiX4KmStupCgk
	HwqSCb18eujL0GdNB2Lq4In8Cwbrrk71fgEiKoS4=
X-Received: by 2002:a17:907:7291:b0:c55:a2bc:f847 with SMTP id a640c23a62f3a-c56a3071b53mr254688666b.0.1797546847989;
        Thu, 17 Dec 2026 14:34:07 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:07 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:03 +0000
Subject: [PATCH v2 02/18] dt-bindings: mfd: samsung,s2mpg10-pmic: Add meter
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
Message-Id: <20261217-s2mpg1x-odpm-v2-2-662d53412758@linaro.org>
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

The Samsung S2MPG10 PMIC includes a power meter, covered by the
samsung,s2mpg10-meter binding.

Add the power-monitor child node and extend the example.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../bindings/mfd/samsung,s2mpg10-pmic.yaml         | 29 ++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.yaml b/Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.yaml
index 0ea1a440b983..7c1815c64063 100644
--- a/Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.yaml
@@ -30,6 +30,16 @@ properties:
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
+        const: samsung,s2mpg10-meter
+
   regulators:
     type: object
     $ref: /schemas/regulator/samsung,s2mpg10-regulator.yaml
@@ -76,6 +86,7 @@ additionalProperties: false
 examples:
   - |
     #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/iio/adc/samsung,s2mpg10-meter.h>
     #include <dt-bindings/interrupt-controller/irq.h>
     #include <dt-bindings/regulator/samsung,s2mpg10-regulator.h>
 
@@ -95,6 +106,24 @@ examples:
             clock-output-names = "rtc32k_ap", "peri32k1", "peri32k2";
         };
 
+        power-monitor {
+            compatible = "samsung,s2mpg10-meter";
+            #address-cells = <1>;
+            #size-cells = <0>;
+            #io-channel-cells = <2>;
+
+            channel@2 {
+                reg = <S2MPG10_METER_EXT2>;
+                label = "vsys_pwr_modem";
+                shunt-resistor-micro-ohms = <5000>;
+            };
+
+            channel@b {
+                reg = <S2MPG10_METER_BUCK8>;
+                label = "vdd_mif";
+            };
+        };
+
         regulators {
             buck8m {
                 regulator-name = "vdd_mif";

-- 
2.98.0.rc1.299.g237ac43ce3-goog

