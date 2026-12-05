Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441749;
	b=FMnJtrupRCB8H1aO+/tBrbx6omHDI+fAWvBlPjbObVRCkfKUzBIgMHEDBmsmyUuNtFZB
	 kdLlbBdBeJPxwduT4aP9lzZU4HaDPio0cPPTcynH9gd30VMHofEK74kdJyyzmJ5pm1v7l
	 r7lkQO/qc6Lp5DKEvq95EPue0KOZXAL4+kH5gufqLMi/SFgBVJROT5Uk+q4L0vrc81Tsh
	 qktzlYqmRfrQ9oMl0bn6GlswbuMXcPpZm7RuOJJuaonUPeP2qix1ss+SJDVLYTCUEC3to
	 GOR2nqKDJnduPEwHB2HH1P0nw0pB+8eRoKmD4hh3zqQFcTlDi2cmmtStlMCmeRcYiHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=qY0/PZZQfi9/4XkkuqusHb3N1mrZ4ZpcLQk87Yz42kI=;
	b=dOpNH1VShqso9rtYVEx312YUQhvcbO6FFuApESmx+h2jzDfKKJuqmwVbiSpWNK+Wurfe
	 tfKhgiMDIb+nLFt48u0TZqMIfHvjiCoLrKH7z0gQk8NGxioRlPJq4pnfps2OMHJ7yn/JW
	 5azovSHV9BVOR8mkPTNUZnJbdmVKshwzeCmj8n7T42hjkYNmPK+CYCOlVlIHQ/PFXYSrN
	 hx4wN/e72+NiZ8OtAv6YNnAMrOv8L2KvojLC5vHCnqNIIAzVG9vpOEllSjnd4jZmpwK2C
	 suSnRS1tHSZbF4if9z/kMZyF3UVqEGvLWUm6xPXRKXc1zH+b+5ICjJ9CmRg3w5s12zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GvaMmNAZ;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DB76606A333
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 03:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DB76606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GvaMmNAZ
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c50aaad19fbso211006566b.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 19:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796441748; x=1797046548; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qY0/PZZQfi9/4XkkuqusHb3N1mrZ4ZpcLQk87Yz42kI=;
        b=GvaMmNAZDS9pKPoBeLS0VwlUnesSeDHEASzmzPuP1NY++qyzP257UAFfzIaH7x/+PL
         v81PnlC7DaF0g0felDLBsIqfNAeJOBynEK0JELLQbRiv9MvS36k1FB6RmpZxxKCXhjtf
         fcl4uYL/soLuTRPLon3QnGRxFeW8DZWm2+PgOjplgXgFaZFYbOEstaQtRoYueWoegj2X
         ctEZ2SQOF2o0eXdnDcEgxWzhl6bf5U0/ELFS+7XYBwAKiTu2ZrBc4XyFekvdEQ/xkKwi
         fxGUFm2MVTyPuhYzzLnDNJqRu7RsXmdYHPhvAWetfqkINsFMIRsOFmSQuY21pWJvU8WF
         nDzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441748; x=1797046548;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qY0/PZZQfi9/4XkkuqusHb3N1mrZ4ZpcLQk87Yz42kI=;
        b=Qw9VBu6bqoUkpI1/9eNelRtTizqaqcjU/VJkhYrO3iikhjbhe/EtZUn9nlViIaZcNB
         cGnUBPmGzysXJ8r5xy8LyLPgQTcHGH9eXyBBXBA8kjDtH2rX0PWNYVK3Amb6M0PDE1kp
         TYmwO/GQYt8qC6nPj0eKT7YZak9DGkBoKjXYpi7U5b5cmdtxG+awJuwaYCKZxubaEytC
         lXVfJrQr0PoHauEFy89UrfsbteqrB85/Y97LmL7m9nuNWfjlkuFRLq33OevIr/f5VEIw
         elXrXX1npXmNmNJfKIHT8ixTDqdWdM6S0J4Z7WCFPqwFMZLyFMAK+IhfbNxDYbMHpiGr
         2sbw==
X-Forwarded-Encrypted: i=1; AL+hErHkGkvZMZWNukhTGjVRmk91JOgCTeBcG6FJB97TpaPHCFlQgf0fuvUiKr2VTvIHWHbmszOWg8OriBw5@vger.kernel.org
X-Gm-Message-State: APuU4Z/dUOpFjkR2YGlGk9LErbkEsKbtT4ZUnY8VzzkdelVT0cCUYTwZ
	+GOPg1Yv0vAQZbUfzNPE7X10NQCUBqxo81CWZVmg2lMCImpSmbrhHkju
X-Gm-Gg: AZFdTZc5sb5NKaBB3YRudahk5Ykz3AHK8C09Mx9HMXM+t6UGVQRi5EfI7vyEGSezSfe
	DXjtfr9Vb7k9kYZCgfqlFgAF4wqCme9w+rt3QkeAvY/AFIUxUdi3XlaQ/XZ7hLdF8tO4Wk2qQes
	JwcBgUsuI17woxbj4bQ9EqBqDawaycjtnMSNnHATn63O5tY1lumI4Zkupo3LxxFh/XxzTMkLcUx
	K9jbkFM0+xP/cetkpkqETMr5Zsr3JSrgXvJMDf9FazD20/pPdhoMN4bM2a6EJm3fYDQ17YHiglL
	/5V7I85s2NndAbIx+H2pdBUTxCBSZcKU8B9XHKfQCwNTEmV++s+iI5DGirI/cyVLVdumaF6sIR4
	Z4wHdnb1JVXr6iMk12f9SljcOPpe9arJABC+d4mV8IfoKumvdXSoC3Psq3RBIm/qsdsm2YKwtLC
	rXxcUMIcB+UFV7dtUjDMsfXBL/vXDJa0xgzBZ2nKFWUEz9pU9sPyCqCxgJpTmDglINbOJZ9SIGD
	OT1VhkFjnmoQTsUJnzJ9IYEApfcU80q9tKeZmN8hItK0GAxVjehejciFqtH74gc+Ca0edfkEc4X
	/8p9Wkub/n3zXtzjvcAC0c8FDd8L/k6Zkw==
X-Received: by 2002:a17:907:60c9:b0:c50:564b:c63 with SMTP id a640c23a62f3a-c5261ecb86dmr276839866b.6.1796441747720;
        Fri, 04 Dec 2026 19:35:47 -0800 (PST)
Received: from [127.0.1.1] ([195.155.168.196])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b7568sm199708566b.2.2026.12.04.19.35.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:35:47 -0800 (PST)
From: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
Date: Sat, 05 Dec 2026 06:35:40 +0300
Subject: [PATCH v4 1/2] dt-bindings: iio: proximity: add Imagis ISG5320A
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
Message-Id: <20261205-isg5320a-v4-1-a9bb8573c064@gmail.com>
References: <20261205-isg5320a-v4-0-a9bb8573c064@gmail.com>
In-Reply-To: <20261205-isg5320a-v4-0-a9bb8573c064@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 Joshua Crofts <crofts@kernel.org>, 
 =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
X-Mailer: b4 0.16.0

Add a binding for the Imagis ISG5320A capacitive SAR/grip proximity
sensor (I2C), as fitted on the Samsung Galaxy XCover5.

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

