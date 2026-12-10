Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871416;
	b=usdTshWi8sCDoaY9gOfpHUbkSPuOf6giJQxx9sENaAW/oYwZSXL0YWelNy6XZQR3VOtL
	 ozGPWm6G2zsk6xbKBfzazInH0T6yz109FSyjguhaUzxwfkCFPon3JPGn67QJbVVz2v5DY
	 s/+zByphlXfxPQXMui6dONXBOqw1RD4nYGJivGGKT24VabTZMBcR3637M66xdOeVXuthL
	 HlzaRk7MkAWb+KWcMDD5RmTWqgR6iEODZBvsI3Bv8Lv2MtriSuJJyWRSwZpdW+55dd21r
	 udShF1vwKsHWuqJ0j8c8BbLC2Si4szDDUGDY0F9NDeElzaUt99cyYlsmzGOT0/zfE1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Eo/p9TzbyEt5MQuLWdmRFevA1H5mKBuwWlrkTXy13Vk=;
	b=M0HE+T5m1LktTuec6KXl/++mCYRnxBzYn7FEtAmlFvsilTlZLhN7PPjrNyNK7Wg8StWT
	 YIKiAQ7oOgo+sJvaAlpKvcvAGEaCDdHIgy1GG8pDmpWIw1PPSTaxlhJMTfD6RFyHoa6z4
	 w7UXVOBjRJx9g04v7DB/nxlBFXdBhq8h9URJGAIMCMi8pYe19qpvDvwmOUudPHdc7RNfW
	 Zp4Fj7PJ8YflbQMSb8AvMYPK0n7r5BYXOUMtYm7go9/Rco4HdLUDHWXOsOAytW/f3zEix
	 n6THCo99Ef9yEfiY3XjQttWkHfqv2i+Xirkp4AAVh/EIXnbj1c77fDRJFnIde+//LIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LM9Yq3CO;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E15D7606A32E
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 02:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E15D7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LM9Yq3CO
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f07de402dfso1727525ad.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 18:56:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796871415; x=1797476215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eo/p9TzbyEt5MQuLWdmRFevA1H5mKBuwWlrkTXy13Vk=;
        b=LM9Yq3COC2yZxsiruV+gyDEHFtgx0bDCKF7oYln56DBGvoJq+NUW/dEY/TKQfWoeL5
         A/9+W3uG1Iosgsllr+gMVCvT5aXgUBgdKhaqYN+ykyXDd5JbUq9bNLe4efJlFQEtHwep
         IfaCenCBXJc7qPai94hC11iavf2gWJECEyoy1FzJVqvdL7h/peF5U7vXQQkEAdIVH9l3
         Y9jAuWe9xuzKauH4Fa5j/mJLVrEPzs1vVX8JYHe9VVWNtsSdZAaNGDDU7tQEM0hc3ABu
         AgxByUTVXHveFzAxDUeTS5Di3ir11KFw8lpYU2o+p8YioQX2z25VKuGGbZR9lPXTQidu
         /2hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871415; x=1797476215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Eo/p9TzbyEt5MQuLWdmRFevA1H5mKBuwWlrkTXy13Vk=;
        b=XkrxIQ3jtmwHcj5PeKIZ0/ec0UZyZjC5qHLC9KFHqxhJT4cCaOcnofe4N5XbXtAIrL
         jW5SNNQDCV1ObfkHD+5gY7MzxaAVf0ZhYfMRGVhheoJ2vEFW6YhfFByvecSCbs2Tq8JP
         fPFqP9W48zixBSH7J1RiPHdp44FMxJciZDtASftRTx2jjxzlCklY2pG/CuvvZMM0UMyz
         JsBmZ37YubqBJxSSqLGVzq1RtkgZhBFKMpgZzR0zOUm4pGutEZC+PXos1f3CmRMNy9AK
         wDKcFDR06zo3SLTCvxGrcxMqnuE5so6BJdQwRSJluj+IzusINWT3csiQzxTZO1xbYeeC
         gJ2A==
X-Forwarded-Encrypted: i=1; AL+hErErYz4aJsLPTSYD3mcYPJT+VY3lzn3tR59xMmStVfKTiLH5KAiomzJr34qj1D2gzN/0Y4yY4ddjBXo5@vger.kernel.org
X-Gm-Message-State: AB4q+uHoL94FAEmC9gezhRFMx8Ed98Fv48W3/tyU4LVVCbSr9iPfn2mW
	AZKEl7kh5ymC+AT6LPDEzyQNMTzGG/Cmr6G3tQrhrdYJDYv77Q8BiprG
X-Gm-Gg: AZFdTZfNcA5zF9/rmz0fuSJOcQdjZ0wfOUrJJQciuMccZAvam8q413/7qEGFt3SIUQo
	pPT2h0dGg7O3oUA1zSygydm3EcFNc7kJ5gnix2gddBsMgiS0oLOr0lnCDpFGwF0jnH2wwhpRC2m
	QxjVHfgMK5PsorFwbT1drDydd+3fBv2IZ89YLxBdKOZBFIZbQIzszQzf33J0Wfj2i+8NPoBD/lM
	8QrmwgAB/IzfrEx0e0n4dxm6N+rDurdbszWE5Ilp6Gciifm3wuWoHWHj8RzA/Basvi6nacdCLhZ
	jeljArxP6VoufvYeYe+juJSqJGrPwvryoNeGwbV6KevFy7YeS9XFUlUSHLLRVo9kBWZMCe1yv4p
	F6R7l3qw0vpB+w2lGKPp7Mu5XX62naFdwWVttdN+DevOpowqXLqKmtC762mkRzirgogWQJ7zSVe
	fBuzgk5FwlxTLM1pFckg1S/BxwLyyZQf1heJIehv1Bsq0XahCUSRuRizkpoCIPZV7EJQf2jfTck
	FnoN1hvSmPY4ogs5lY0aESVDU71DUJiEoygnXpJtOYZwgh+x3qhR0IbJI6FS9JSwwS4+aqiLmW1
	VlbmuEkMSrR15Ygbaytv/zp/XSlwMTrw
X-Received: by 2002:a17:90a:c2d0:b0:3b5:29e:11bc with SMTP id 98e67ed59e1d1-3b88144af01mr4755365a91.6.1796871414944;
        Wed, 09 Dec 2026 18:56:54 -0800 (PST)
Received: from localhost.localdomain ([240e:36d:b0b:7850::a60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f5f2c04sm610627a91.0.2026.12.09.18.56.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:56:54 -0800 (PST)
From: Jianfeng Liu <liujianfeng1994@gmail.com>
To: linux-input@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Cc: lujianhua000@gmail.com,
	Jianfeng Liu <liujianfeng1994@gmail.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/4] dt-bindings: usb: describe the Xiaomi Elish keyboard MCU
Date: Thu, 10 Dec 2026 10:56:09 +0800
Message-ID: <20261210025628.3190701-2-liujianfeng1994@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210025628.3190701-1-liujianfeng1994@gmail.com>
References: <20261210025628.3190701-1-liujianfeng1994@gmail.com>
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

The Xiaomi Mi Pad 5 Pro connects its detachable keyboard cover through
a WN8031F MCU hard wired to a USB host port. The generic USB device
binding describes the port but does not define the MCU's supplies or
board signals.

Add a binding for usb3206,3ffc that documents the two supplies, the
default pin state for AP_SOC_SLEEP_N and the optional notification
interrupt.

Signed-off-by: Jianfeng Liu <liujianfeng1994@gmail.com>
---

 .../usb/xiaomi,elish-keyboard-mcu.yaml        | 69 +++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml

diff --git a/Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml b/Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml
new file mode 100644
index 0000000000000..9d675197f2887
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml
@@ -0,0 +1,69 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/xiaomi,elish-keyboard-mcu.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Xiaomi Elish keyboard MCU
+
+maintainers:
+  - Jianfeng Liu <liujianfeng1994@gmail.com>
+
+description:
+  The WN8031F MCU on the Xiaomi Mi Pad 5 Pro is hard wired to a USB host
+  port and connects the detachable keyboard cover to the host.
+
+allOf:
+  - $ref: usb-device.yaml#
+
+properties:
+  compatible:
+    const: usb3206,3ffc
+
+  reg: true
+
+  vddh-supply:
+    description: 3.3 V supply connected to the VDDH pin.
+
+  dvddh-supply:
+    description: Switched 1.8 V supply connected to the DVDDH_BE1 pin.
+
+  pinctrl-names:
+    const: default
+
+  pinctrl-0:
+    description: Default state that pulls up the AP_SOC_SLEEP_N signal.
+
+  interrupts:
+    maxItems: 1
+    description: MCU notification on KB_AP_I2C_INT_N.
+
+required:
+  - compatible
+  - reg
+  - vddh-supply
+  - dvddh-supply
+  - pinctrl-names
+  - pinctrl-0
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    usb {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        keyboard@1 {
+            compatible = "usb3206,3ffc";
+            reg = <1>;
+            interrupt-parent = <&tlmm>;
+            interrupts = <83 IRQ_TYPE_EDGE_RISING>;
+            vddh-supply = <&vreg_kb_3p3>;
+            dvddh-supply = <&vreg_s4a_1p8_mcu>;
+            pinctrl-0 = <&keyboard_mcu_default>;
+            pinctrl-names = "default";
+        };
+    };
-- 
2.47.3

