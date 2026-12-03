Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796259070;
	b=gelk1MGcFNsErrx/XQihfbrmH4NcVCIn/Z2YSyPoZpDhr7UGNoWAVdm57N5u3iJOP8wl
	 K9Ph68bo7ohqYwjBFhwJ6/p49v2xpUDyao6gvYo64WQbkR5QRe8vDJlrQwsJgksbSXXMA
	 +Tj6JgXpLXpJfomo06Z/ycC6xDvm3WVGUzSSpflG2VS9SV4CSDmzYBg85QZgf3dYe2Lzr
	 d2tjEKO1//cn6rPXzP9ZrF7tEELeu1OxI3xiT2jp/fe4JXmYr76N0FXDpXch6LfbojYs9
	 bHKAjIDVmPBTWUffSxgaSkXVlsaSexTG3AKBpwDgjGVuDilNh8YgBNI9KD2PNqQBUXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796259070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PeUJN1ZzqDqu2hvkvEeAR1Hb1sDu7PauMiwfe4aLH1w=;
	b=5LWy2FDLezjvH1YFcZgGOO+PKAWx7Auv5KH39U5jw2X6D7A28ctTLwLTFFARlwUZACBI
	 outU4HuLpRx9CMzL9tCNoiNjM7fVXrltn8DdqI2zylknXAKPYFBnKPawvQA+4rwW15bWL
	 yFeez1cZF/6Y2by1vnczgozAAMtOaijbFhcLPZT9FZqzHTOT7qytHdRDqo2+wZLug11v/
	 EefYLWv/3UkNqFzeHKMWN0t26CEO1YGs0pZdFOyZGHLbOeA6ycUOE5CAgx/Mu0S/42Pzt
	 zGIDYNC8DW1UDEMtDkvDseetmG0SCaUAOzj5z9hCghHQTcEtN7qWIEG2xWYBo50yECg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+3F4cCG;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1CCE606A336
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 00:51:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1CCE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+3F4cCG
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5cd9b3131so68634c88.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 16:51:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796259069; x=1796863869; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PeUJN1ZzqDqu2hvkvEeAR1Hb1sDu7PauMiwfe4aLH1w=;
        b=a+3F4cCG0EekjujOwrecNIz7nfmh9WU1howyZaRNBtyI1qc5eH8wCqFkxLgyZLz3Xe
         d1w4Zc+vP7/nACplAnVZX8Vf2cxvBs158mTaE2yZFMTYwjPYlDifc1qZavew10tXdhmb
         3m5zhLwDSU9CJgAfiqDCgpv+iilkhuwpG9DFLwSZ2d/MGSjC2KoDHBxNRDaGYoOkvhdU
         K9SSONCabrH/xY0PRyvCL9jZYvR2M3q3ORgkZxDu4mlH4PePudETYEJ2T/ypkFy7YWP2
         WR2jNTPIYr5WIudKh5dZu4ZjwFS4IZvr2euFGN4Kzj0A0gjJ2GziUrHwU+JO2jos4oLe
         Ir3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796259069; x=1796863869;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PeUJN1ZzqDqu2hvkvEeAR1Hb1sDu7PauMiwfe4aLH1w=;
        b=jNt0UEyr9WHQDXXHdqiPw3MMSZXFSsCg71v+kTUpTx5rEgycaL4ciINPe8X2Gxy9oQ
         G5Pc1aF7RAyOshTuXjRVKCr2h3UTLJahkBEtZ/P/im4i6vsFYXDhVXlbMRyGkV288dQs
         Bua7DuY5UAW2+IVb6Ybs6o1edIggdpbuzpeT+OUP0YPllXx9ROzXlFeOKIoOrJWtyVSC
         QS82qXP8QcUMOkRPTCG0BZH12tEswLTZcUrjmDHxMTpRjmqUfPl6OWWRPk2hzd7dmxGv
         SpQJdZ5sT6brEHp0Q10MUC9IPLM7IN/QfTqLwuhJBVpbcsBHDe19EN3YKUvBxpmNeRCN
         r1Zg==
X-Forwarded-Encrypted: i=1; AL+hErE5GuWNDz2C7OH1fzr29Frpfu31EEmeBIZlZ/1FQyKYy69h6dJOKbI01b8PL773OF58NP6aqGwlpvuJ@vger.kernel.org
X-Gm-Message-State: APuU4Z9xyfR1aHJok8gTaRaAxmPE32M9T7m9HNNXTgwcRvpsaHZ1qJy4
	OBubyDoQeCxTE1RFUKaWtMfgB9iS9MWV59oszdMWtzZrtCQSVqsH84o=
X-Gm-Gg: AZFdTZeAPDBUIQXSDbTD2V7LxRDds3+LTKqQta7HvCAe27SDJNYzv0Ygn/s41Fi9OAk
	EDN4z+i0HBiI5kWvxXCotcvXtuNCpC0j3v9vgNLyQELaDZdJJY5+CdOX4Au1mHUo65p7fNRHVRZ
	7CgPvn0P5Dd8aFJBGW+mFFi0XwZw195q6nCrARSBJYB+xmoZE8Gz4ofLc6aed8zSyVkL+1Bld9z
	zfy88mrLMp+JlOuNNu0vqlrB38UZ5+LThzgPK1NjUUz7IqGtpfzEtZzKUUqSVzPQDP213xC49rc
	f2csLxU3V/ZnsQt9ztW3aAhjzXSNBHYkKEgLFsVY7Zlrvr/h2aCy75S69xaqUsDWw601ZA2nIBs
	jLtmKlVcLHalPGywNEjczlkFFP7jsPbA5/iv7MtV7vW58q78XXL8NvP22sLujfMk/PSYo2FlHMD
	KBBZG4q9fxhkI1KlKuZPCrp/nOm/VHzPYzXrhqJz0hBeYWEV4xXPDbH0wv47W/mXwG41LQrFm+t
	UWDPmf6e95VGzka1Vr3U27JeDmC/B/Ot/hxuFWQwhVRhh40O0t1kSy63lrgl2ZUIgpAgC9imF0z
	9T4CT5f5ryiHipRHj2HrldkjOMN74h6mb6peHCAUBHhryBlKzfaIB78dDF5Np7P7ZXAJSY7NHf1
	t2RM=
X-Received: by 2002:a05:701b:2089:10b0:181:6b8:31f1 with SMTP id a92af1059eb24-1b5ced83aadmr452745c88.10.1796259068689;
        Wed, 02 Dec 2026 16:51:08 -0800 (PST)
Received: from ydg-Zenbook-14-UM3406GA ([2001:2d8:822f:1401:ab9f:7461:de8f:c16c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm93787266c88.4.2026.12.02.16.51.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:51:08 -0800 (PST)
From: Donggeun Yoo <donggeunyoo.kernel@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Donggeun Yoo <donggeunyoo.kernel@gmail.com>
Subject: [PATCH 1/2] dt-bindings: iio: proximity: Add ST STHS34PF80 infrared sensor
Date: Thu,  3 Dec 2026 09:50:54 +0900
Message-ID: <20261203005055.26666-2-donggeunyoo.kernel@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203005055.26666-1-donggeunyoo.kernel@gmail.com>
References: <20261203005055.26666-1-donggeunyoo.kernel@gmail.com>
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

The STHS34PF80 is an infrared sensor for presence and motion detection.
It has an I2C and a 3-wire SPI interface, an optional interrupt output
and a single supply, vdd.

Datasheet: https://www.st.com/resource/en/datasheet/sths34pf80.pdf
Assisted-by: LLM
Signed-off-by: Donggeun Yoo <donggeunyoo.kernel@gmail.com>
---
 .../bindings/iio/proximity/st,sths34pf80.yaml | 86 +++++++++++++++++++
 MAINTAINERS                                   |  6 ++
 2 files changed, 92 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/iio/proximity/st,sths34pf80.yaml

diff --git a/Documentation/devicetree/bindings/iio/proximity/st,sths34pf80.yaml b/Documentation/devicetree/bindings/iio/proximity/st,sths34pf80.yaml
new file mode 100644
index 0000000000000..a46bc65960421
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/proximity/st,sths34pf80.yaml
@@ -0,0 +1,86 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/iio/proximity/st,sths34pf80.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: STMicroelectronics STHS34PF80 infrared presence and motion sensor
+
+maintainers:
+  - Donggeun Yoo <donggeunyoo.kernel@gmail.com>
+
+description: |
+  The STHS34PF80 is an infrared sensor that measures the IR radiation
+  emitted by objects in its field of view. Embedded algorithms detect
+  presence, motion and ambient temperature shock and can signal them on
+  an interrupt pin. The device has an I2C interface and a 3-wire SPI
+  interface.
+
+  Datasheet: https://www.st.com/resource/en/datasheet/sths34pf80.pdf
+
+properties:
+  compatible:
+    const: st,sths34pf80
+
+  reg:
+    maxItems: 1
+
+  drive-open-drain:
+    type: boolean
+    description:
+      The interrupt line will be configured as open drain, which is useful if
+      several sensors share the same interrupt line.
+
+  interrupts:
+    maxItems: 1
+
+  spi-3wire: true
+
+  spi-max-frequency:
+    maximum: 10000000
+
+  vdd-supply: true
+
+required:
+  - compatible
+  - reg
+  - vdd-supply
+
+allOf:
+  - $ref: /schemas/spi/spi-peripheral-props.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        proximity@5a {
+            compatible = "st,sths34pf80";
+            reg = <0x5a>;
+            interrupt-parent = <&gpio0>;
+            interrupts = <0 IRQ_TYPE_EDGE_RISING>;
+            vdd-supply = <&vdd>;
+        };
+    };
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    spi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        proximity@0 {
+            compatible = "st,sths34pf80";
+            reg = <0>;
+            interrupt-parent = <&gpio0>;
+            interrupts = <0 IRQ_TYPE_EDGE_RISING>;
+            spi-3wire;
+            spi-max-frequency = <10000000>;
+            vdd-supply = <&vdd>;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 02015eaec312d..09318d3f9670e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26594,6 +26594,12 @@ S:	Maintained
 F:	Documentation/hwmon/stef48h28.rst
 F:	drivers/hwmon/pmbus/stef48h28.c
 
+ST STHS34PF80 IIO DRIVER
+M:	Donggeun Yoo <donggeunyoo.kernel@gmail.com>
+L:	linux-iio@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/iio/proximity/st,sths34pf80.yaml
+
 ST STM32 FIREWALL
 M:	Gatien Chevallier <gatien.chevallier@foss.st.com>
 S:	Maintained
-- 
2.53.0

