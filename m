Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198063;
	b=lW0SMQBitoiYH74ApB7iLkfd8t9HEOaaDOLUv3qHznDkKiMxV2f9TnElil/e/uUbx9TE
	 4nQjz9jEcozDiGddtDfhjNqZHAJYCt283fEsSW8Ki9Tz8ngGsaooFYzDUVxqIfs/M1Ylb
	 5WA5CCA73ysUiE6ACT4AiuO77tsYVMW5PS2I7X2E/HtN7y8UkZLLS87QqFj/++fo5wxP3
	 aaFC4Yha+9cS/eClYI0+h7bX9hAyO/kP6kaOyg1pMHS6Pq6wqkgdBpNua6TT/FPESpxIv
	 8nEFgENrJve/F5gWXjuWL6Nqn7JSTfoMY96j1bmdHtqDwBhdo/k+xOAtG3C3xAaaq5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=XTWE59WOK2ivFhWvtOi3AAvITxQqexYJAQ43z57UXP4=;
	b=IIw+oiqWicfJ3FHeHHJ2KYW8LuGbT/Ta8k45aDnO/sL952+5uLnIrwpsSsXSh1vgO8d+
	 ANO7l46a+a3I4EvJV7XW834RK/h4OMYV4OYb3XWlBxU3BNSBJbN0vgw3TL+ISxCxzxVs3
	 DQFhkDkYhiPq3PIdAgEnDNG958h51fDsXd4w98zowPszcwQtumrRRyuMVCLAFjl9RuIPC
	 9GJnX4v+Wn9YgqA4qLtfDWsysNCwGYaxOcclTyqXpHFiH0pCdZinIzj9rfUPt9/gufJtJ
	 apSljjIxPW1rR1hiW9wEk0f4Uu84V0yhFvqawxwQWMQOYLWxX6EksrkYo81Z6cYHEMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="B0Jk9tG/";
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CED7A606A327
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 21:41:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CED7A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B0Jk9tG/
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55e785b41fso282357266b.2
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 13:41:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797198061; x=1797802861; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XTWE59WOK2ivFhWvtOi3AAvITxQqexYJAQ43z57UXP4=;
        b=B0Jk9tG/+1ln8VGyS8UPgWGLYQekqZ3/cHDg/XRrzWb1dX9DE7ezwYC+zp1b6TVEiV
         uLhUZRd7KlCyXHkTozovJiWMdMrLXhKq+LeAGAnEhS+886OKUKSbPh0ppcZkG2pArarM
         XkKHsEdMK3DqZ+kgUKFt9KuYe66aBiGgdbLajAKsFWYSFTswHz4ZZjHml7tMj1xrJBE/
         UjQD1O5ytJtqsv2iVszaRdlDPW+7PhGKKj6dsDYU7Wgn4E8m/na5ZaDJGMf7u++9w3fC
         OazyegjVBI+Za+ClsJWfqu2t7gt+ZvU51TxG5tjlUGb/KdpKjZCAv9mnYfWdM5o+fdWd
         r39g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797198061; x=1797802861;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XTWE59WOK2ivFhWvtOi3AAvITxQqexYJAQ43z57UXP4=;
        b=HMGI3o3yUCopYZZEOmrBFIkmMBlpLgy/r5anpTV8CHhQff7BV7XcDMvBjuv6uB1NmV
         O3+7tV70iSlohCwleoHDJK1/uen8Gls9BCevww5gcvmRqnDCZIo411BkA3UacCc7jQwU
         NeZwQ6Qatj4nN369oDOlP/dp7MTScKvq13I9u4N+y36UT64bWWs1t3oJzTu3e6hpVkOr
         9NKcxJblcanbvLAxr+9sS5YX6zHw9SNVB9cnKfPBEx6Kire7ADd2+CfUFqEbkID60zCc
         ggyzxQb58yzQ/clZ1qG44vRmRzG2gRQIGJ7KK1JtmJweNVzz6H/zpgzsP7xnonysoDao
         8EFA==
X-Forwarded-Encrypted: i=1; AL+hErF2mSG1P7cV5bQC3h+W1ReATjLnqK2vYveGT75xCB85hhXxAg6sHUCT29dHW4RJQup3Dy4AU1Q0wjgR@vger.kernel.org
X-Gm-Message-State: APuU4Z/jF3uNRBAIOL4/12CL8L5aEx9rqo9s674TD/DX5IhWe4BoNme5
	YyUuwkL7FvQ6Yp1tYb7k6+eq4lzGBgvYlVo4rHKWFFBh1y8u8ghOi+9Q
X-Gm-Gg: AZFdTZcwPoA32M8ZjoRTNutLQP9BC/vZ1Qe6LdJiTy8l+PihluWT1MMX1oGhvcyI0BX
	VHPUJWyUhufJdyP4xYYZ/i+idJ6HzKTmICWYhzbgqj6zsExvLyL0a9APUAJycWnmPa6XKPefv8k
	qeE/fWYWyCgivpKtZPcEiylJAgCP4YQoee7R1W3HqfNS2fAEIJ8wzECUtWHGlychPIvTq2uUgpy
	x64Z2EfSAsIl1aybxMTatRyIfFdhoH2O14krYN0iVHXlsLShoJS7y3iTyZTUrp8yWyttm5rspS/
	W8eS7m8LcL2PvFnOQ2zbU90dAnh3lwYuWiULjcZtD0h/4z7X5d+x2Lm0gbgnjCgHRjOjDIAuXTO
	ebqlf9jKTs2KBiH3B5hZKP+mRtLYUb83AzOSNUHC4nR6Izs32m54tFT+82DEuA/F1BLGOvbP7jk
	3/9lsZtj0QKKvxxYjIXQXLG+nNj1SNUMSZL4QiXbyNke+AHyAYuyQXAdV3Nseym79AElK9kmBbj
	ZZtt6ihPHA0ZsluYPST1pCY3crHJ9JEon0015frIOsTptRxHRBrKr3qEZUjV102tsUKVN90YO7q
	S9OxsnpF+DXqO/k4Z0fpOrVBGDPWM5u5gw==
X-Received: by 2002:a17:906:794c:b0:c52:490d:70e0 with SMTP id a640c23a62f3a-c55edd6a9damr279409766b.37.1797198061117;
        Sun, 13 Dec 2026 13:41:01 -0800 (PST)
Received: from [127.0.1.1] ([195.155.168.196])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d04b794sm1386445a12.8.2026.12.13.13.40.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:40:59 -0800 (PST)
From: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
Date: Mon, 14 Dec 2026 00:40:50 +0300
Subject: [PATCH v5 1/2] dt-bindings: iio: proximity: add Imagis ISG5320A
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
Message-Id: <20261214-isg5320a-v5-1-de5c0b012d65@gmail.com>
References: <20261214-isg5320a-v5-0-de5c0b012d65@gmail.com>
In-Reply-To: <20261214-isg5320a-v5-0-de5c0b012d65@gmail.com>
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

