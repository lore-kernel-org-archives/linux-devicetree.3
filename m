Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495756;
	b=BClk5jMobNhQ5xdVbgtssrG/FxBzNgBVpujdz/ensfiMWtOUAxWCL7L++c8qMPrLZgC+
	 EGs4Xr7ZhU/5cji2Z7kElFp0Y9rTYN4mIVyanus15WGQ/HkYsTjHUtY5tcwxrYhR+zaJh
	 CzQnIHAM0/UrWZCoU38pe1ZZKjDLcWQ5azyMhaGPrj8gQbBK4tn6Yqw1cEyPiNFBcw/93
	 aohXVxH9Ao0q8bK7UFtnFrf3XMqzAsjZ7KkkCzx+JXiaq5lU9M4GW7HK2IcFXXmMd1iFq
	 TdxU18EvG20Dafn6sFAARFrEdsC5XHHEWl+BKa23u0vxrj7HyxlPNIfX4Ql9dlcN3nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2Fzx0Qk0UC/dHxG9qELZ5WiADHzh4ICZy/XCqwOVhHo=;
	b=LKPLYG+in/vC2dk3AUOegzOnLNEKMJiU5zEXxLBYjaJjSpIpU/5IxHUHWspEKj7meePb
	 fFWEXTIHpYYAftQEsDZ2a5H2sJD9ZcL8Nn7uhxA4j/gxcmbHNXh/jd13Prhy+dT7DHxAG
	 XuZnMBx/oKF+pV3gOSvXDC/xK3H9rYzR0zuL9fpK1gjNWHOjh34E9ELjuyts4Ajmdhz54
	 qYtyhZfJXUfnn2eF+2xOJWsm8DE64ZDwquguyd/a5ixYPJDGojoCQdZaTn4dyKo2FoYC2
	 boWEEfCGlsPrYuTsc9Jx3E7SpVf5IL15D0RwPAqWi8FVNIyf5npXZv5LB9Vg+qIceLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zyPoogHJ;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 643CA606A32F
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 643CA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zyPoogHJ
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e12426e874so11089b3a.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797495756; x=1798100556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Fzx0Qk0UC/dHxG9qELZ5WiADHzh4ICZy/XCqwOVhHo=;
        b=zyPoogHJgx5Ap58kclBepD+1TOXpnhIs1+sMO9zxDzJCHaqC5wDKHKy5XUQaSEXPEQ
         uLER7jc8B+uQZstPDoioUyE8/t4Plf7UsLeB3yVDQHSBRBIot4ijq5qNyX150KcAFZ0p
         0k6LbI1mjVCX8IfTfW6piyYEEiQv+A5NP/uS9PMUsYTrMYrnD43dp7xIZysvUgHvfxIv
         axtmRk4vBeWSCdpVF93s5twyt0ruOYKyEdttMGMbZESCWYreMjo/pSYQ3Zsff4+YkD7I
         WQ83pikhKCUU730bqJfToIZcvsc3zqvBXOZuWiT+gTbuLJyv8nAP4uUu5A+U/KyGSqTR
         qZQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495756; x=1798100556;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2Fzx0Qk0UC/dHxG9qELZ5WiADHzh4ICZy/XCqwOVhHo=;
        b=DJJAQkPpVPD/EAToyzgw2gaijKLsmSW7pCyBIniPqGKi5lpivxYGtEw4ahyvwr781g
         1JY8mkl85RlQ0sn6dzLrK55nFBx7WimLOUsHP+PSToJuag2pwGGkO9STprzUK2dRKYIs
         jyaJ3WwdpKz6tO//t53CGcSVInbhC3Qzkjm7wXBz4i/kD2yCw1erx1YfV7yUvTK5mpGA
         u/KhtaJvaZnXnCYySjvpk1agZWJEG1v/hzkfZ0Gz1aFid4SrpbbUeBvb81ltY2HAznFC
         Hkq/Bq9tqi20ZTxXIVWSEz/MgKxMqQk6AuzKQB21pWoLD7YuJKFTcnZQziBBHu7rnXa6
         DKzA==
X-Forwarded-Encrypted: i=1; AL+hErE1tlhlE8IZap+11CtkWIkO5wWiqR9u7/V3J++wUPk1yltGK6RrYvYG5JkuECqr1FSMl7AztZdCoFKZ@vger.kernel.org
X-Gm-Message-State: AB4q+uFxW0XeyTbXpQT8MovTxfVa3jGXzGq8blkJKTcUdHoBFuBt56/Z
	DywL/09mE1hPdvGqG9//Ag2wtWXDi3VdtD3w1Ld0NerKWgLKcQHhRVcr
X-Gm-Gg: AZFdTZfIbu63hyeDM3uOVwxRXj3BEANJmJ4R0VvDw710LgkO03rCyJfYVSdh5gosLOr
	uellNHJXfRm6XRIzOULufkL4N0Oebmdg++q5zcAjUY9YuioUJbTsyRF7Lkhtex1KQiR4OU14UOk
	UvyWFZ3GIVzeFZmDMJcgV0mW7a/VaZwQRl2bFzFUL27Iiz7cUQvbSna6eXLBOGw74j7Ch+wt9pp
	GRI+qWZYMjCVvG0d+ev8XvhW11+lbd3+OWawnsFaF3Y9/Ud9aRI6SWhFm7nU9AZBZZOyrYRsn56
	o1w9EE4Un14R3R1qOWtjjtICmnQKDAPv1czvOqX2SXuTvevIzi65lySRt6oYTAvm4Ci9MQRgnxo
	SSYeezHjyAC3sbueATKAF37p3zsTxI1q2erh4qgWzJg2Vy+pBOIZa9BG/V9wW8y9szxqtpkaYG7
	M0luyQHaA++xIJHveIVraDzdh9ybg13PAwX4iK3MZOTdK3JO1R/kCaj2SQl8o2LrbzToltjYpCs
	ReYqdqYcOJybKNHGiYYjFtdQFr/AmpUwUz5o6xsN50qMtlY5vLzNxuRsgT8ZrYxNDgrdhcCbH7m
	k5HGKo9dfdPN+efq2alSlu58YIsse29Hmi63nkJWQtEdyKDnrDgDZw==
X-Received: by 2002:a05:6a00:c2c2:10b0:8a0:8863:4427 with SMTP id d2e1a72fcca58-8f210f2d2d6mr1007013b3a.3.1797495755563;
        Thu, 17 Dec 2026 00:22:35 -0800 (PST)
Received: from localhost.localdomain ([240e:36d:b07:b1e0::a60])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c3esm7417094b3a.11.2026.12.17.00.22.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:22:35 -0800 (PST)
From: Jianfeng Liu <liujianfeng1994@gmail.com>
To: linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org
Cc: lujianhua000@gmail.com,
	fshao@chromium.org,
	Jianfeng Liu <liujianfeng1994@gmail.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] dt-bindings: usb: describe the Xiaomi Elish keyboard MCU
Date: Thu, 17 Dec 2026 16:21:56 +0800
Message-ID: <20261217082218.451648-2-liujianfeng1994@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217082218.451648-1-liujianfeng1994@gmail.com>
References: <20261217082218.451648-1-liujianfeng1994@gmail.com>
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
a Nanosic WN8031F MCU hard wired to a USB host port. The MCU firmware
enumerates as 3206:3ffc.

Describe its 3.3 V and 1.8 V supplies and optional notification
interrupt. Use the common pinctrl properties for board pin states.

Signed-off-by: Jianfeng Liu <liujianfeng1994@gmail.com>
---

Changes in v2:
- Identify the Nanosic WN8031F MCU.
- Use common pinctrl properties, order interrupts after reg, and simplify
  the example.

 .../usb/xiaomi,elish-keyboard-mcu.yaml        | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml

diff --git a/Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml b/Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml
new file mode 100644
index 0000000000000..081270f488ec5
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml
@@ -0,0 +1,55 @@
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
+  The Nanosic WN8031F MCU on the Xiaomi Mi Pad 5 Pro is hard wired to a USB
+  host port and connects the detachable keyboard cover to the host.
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
+  interrupts:
+    maxItems: 1
+    description: MCU notification on KB_AP_I2C_INT_N.
+
+  dvddh-supply:
+    description: Switched 1.8 V supply connected to the DVDDH_BE1 pin.
+
+  vddh-supply:
+    description: 3.3 V supply connected to the VDDH pin.
+
+required:
+  - compatible
+  - reg
+  - dvddh-supply
+  - vddh-supply
+
+additionalProperties: false
+
+examples:
+  - |
+    usb {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        keyboard@1 {
+            compatible = "usb3206,3ffc";
+            reg = <1>;
+            dvddh-supply = <&vreg_s4a_1p8_mcu>;
+            vddh-supply = <&vreg_kb_3p3>;
+        };
+    };
-- 
2.47.3

