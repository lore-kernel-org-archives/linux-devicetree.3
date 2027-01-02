Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798883597;
	b=sJR15kUI0+OyAlXBHMhKtAjCi19AGL9AWLZCfFqtkAI8Uc3IhSml13sfSvE3HUBcBoB5
	 pFkAQ4/a+CkdyTnPx7i3CD705K/IYMpgVzMg0gF4Q7Z7ZWn7t0dTpX0Pgutv/59x11nOy
	 2O5A2MU16R04RDMfe40vGv7U81GgB41rjRKa0rGenggW/lugHKNFFPTMNcvIrMyi/de9U
	 ICcnRxKwSLH370KshdHb3icnWJMUIbwqHNYf+pKR0MaTXCu+L03gMS7lHlPBzBxbg4zrl
	 FcdhVy0DdsMWKFYnrlTugO86/zcOojic94JKadMS2lrdLH5Njlq1sRLFzPWUHZqnSUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798883597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TnwP+F08v9t4HnXKLEhbDxKUbOHOb47Ql0hlrXfnMk0=;
	b=VQkTLcvx6sQRMV4ooZoyVJA83JDXXAbj1qN+axFkG4/x/20kVnXp+VqOjDALYurhoF0c
	 QUdSJO4FSQ4BOu+5xAnUvqIDsLO8YQtsLo9vfwjIghehcBKW6rrWKusjug2yXsPNDclXv
	 1Vr7GMdV24sHxv7gkr69uORtXBKgtA/1tdW8OMz/+kR17Sr3tW2YThkQhdoHIadKGqLav
	 VPbm22XzO37vxWmolQNrDdo9ZCv8Ezm6TNNKzFY9giocoHsdqZ3sDzgUdlc5VJKD/bEpg
	 F77cSKhER9r8bksLaLcWf7GIwLurXEN5eB9BAsXSe1WC6w98/5c6khqiLN0sX6qlPRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Tx/Mh79Q";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27484606A685
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 09:53:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27484606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tx/Mh79Q
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f16b711e33so3381315f8f.2
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 01:53:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798883595; x=1799488395; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TnwP+F08v9t4HnXKLEhbDxKUbOHOb47Ql0hlrXfnMk0=;
        b=Tx/Mh79QUd/SlmKjjlBvRkdBJtp68DZzSlEtEuf+iYD/DsIKQtprN7jKwMcwi9Il9Y
         ZfLrixovV5q6BuxYFU/S49IuQgxvJQo4pHev/lirsIPgiYe61+Hf+t4hwacekOBQkN8C
         AT3wPdRIPOcU4oIRCwQPd6dmM2PfKagY7l2niatBkyNo/0n9FzjnZ5OdCetbDK5vqaU2
         Bt+p1UxSn83hzYwauRQndj3Wt/RS7VZga1yDq1mtjdTJQlPAMhPssBkEbQGb9D6olfqg
         ylY9y4KKlYXRvViU/TCxt/hmlb4/iowPDmh8YhyR11tVk3J6eXXJgLqViLis4H5dNYxg
         mfFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798883595; x=1799488395;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TnwP+F08v9t4HnXKLEhbDxKUbOHOb47Ql0hlrXfnMk0=;
        b=X+kb8lNYMGiJkLsspEIu1Gqk+PL6VJ+mpPi99YX7ehK5J+aqwk+ps35gPIQ6JBMnEQ
         cYEUF90kH5TfmGlM1ltVn/T9k1/9G0Eyp5z0BXQQ7X52w8GVqJP4t46bDe/hjvmfmJQC
         4CLgZZLj7gIPeRJH9W6Pqv43NPkV8yKlwvjOY1Tk5yCXbl6as6zWnoADbiLm7tMbtP0l
         LBu6i1MLyKZ5+niP5h5NZKRAO2fzccXd41UxbTf5s7iDJYJZfsvm7Ni6HwDbYFUTp2+i
         wJoWOdJspcPiZMZnmFIVQh8kdSsKPl68AW5v6k3wPz+LsQgQXIjtR9oTeTQ4tfZ7dra7
         QnQw==
X-Forwarded-Encrypted: i=1; AL+hErHJuoNqAIlC7R9NfGaadxrs1JY+qK+Zd7n9Yypf3U6Xj61hprE7VAdVpgLD7sgWeRRPCGp1L0EvXtXw@vger.kernel.org
X-Gm-Message-State: AB4q+uGnklyWRU5qh03k8jtlpMGETGC1ihQBPi4F/vLNpcKf/wWyvJyg
	ND5EqS5TOoijz6oyIjFASEcYNqjWIlfR7U5vbV/iXRxi6gz8wP4mZil/
X-Gm-Gg: AZFdTZcMrxitparaFnDRlht87TyumQMY/zaQTj6+GwxbTU+nQlH1dBtiY3l2pMQvxzE
	tPw5KzQlL5uWgDh3Lqo1sBBSuxLIAZtw/J71OByNHpcF2+XEkztE6aeKb6UAEmfPszP10C4EGj8
	dZHxbuZs6yf9+i8EfcWcDwLvrXRwESeEoHicR5a437w53IC0adFJHEovR2rdNuNDTGyi3u2kIFP
	tkJods407rYk9Ul9htwPOC88ESuIgsl0CyrriLGjlWqeLNp5baRx6Rq3EG+hispd6ks/u9VifJU
	+wloZ1qhZC/ajYOLadzj+0tXwbN4TRBbccnw+qc3qX9TNN4IMOVLBUZ0olgesbmWnkYXkjWSw1O
	x+VkoitYpQ2v6o+wqjok2K/tZfd5Px+mUjGOLLdeaFRXqoLdnP5grkCStt3vO85uymxwMKHbLIT
	wssR25yVd0cbS4H3+RaMbIwfeh8k9+a+jvBHUggpPpS6Gbe57IFdxStVqHCnv3Ulb19ljuXu/JF
	9lar1r0UYpdt68ry6LTein9ASxu3oY8SqILXxa7WCtdaBV5KCl6vahRwYuczToqd4T4D2ANSKXN
	U2GtFzy46Qjn7m891JGKiw0qFAH1/8/Y0LPlXMu3U9dQDvGmm+oqMvElUasa
X-Received: by 2002:a05:6000:4541:b0:4f1:6fe3:2066 with SMTP id ffacd0b85a97d-4f16fe3220dmr14010353f8f.22.1798883595418;
        Sat, 02 Jan 2027 01:53:15 -0800 (PST)
Received: from [192.168.0.2] ([197.250.82.197])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm84163133f8f.58.2027.01.02.01.53.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 01:53:14 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Sat, 02 Jan 2027 12:51:27 +0300
Subject: [PATCH v3 1/6] dt-bindings: soc: zte: Document zx297520v3 socsys
 controller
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
Message-Id: <20270102-zx29usb-v3-1-2faf7ef5fd8f@gmail.com>
References: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
In-Reply-To: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-usb@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8052;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=x4rY7JnopAxJSQSe3ATd8N7/CBBEx38mZGczJ03vQjI=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrOMi1+XcXnAXwPbp+/Z8yEMMep3g1y1cCRFqqj
 eOqJg1x4ceJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCazjItRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiI6/g//QuwfcHREu/gcsGyHT/nrVZbEncW1vrA
 g4oIfbdd84/md1i7t3fa7FhWQeL7eDrO8lSXgPqe+ixLdpe1wfj2+XFM+HBYM7e8MmjQZxn+YQd
 shLBgyT7CGOnTtVrjEkD3/g2nDFgOS2VGyOgiij6QnpT5yxWQyqjhkILF02nPFfN4UuEHSK9NWA
 H8j4n46MTcgivcpOgvM54EhNk3ZSAxrXbkcFbczS11v7kF3PymIyyzXZ5HGUlj7gk86i1A/GiFS
 iJX6smw8FW9tpk28PcdDvtcUaITj+7P2XxizhNStt3HPnBGdXcrCSsXWRtKumlOuU6TjpdzgbSf
 alGzHVKh7PvOWMsYEe8Vt2iawTJhZYnDJTd4k+KNIPe1PSXrbcbI41mj59/k6NMlj67nccIAAZs
 sdXiQwI/SFz5T/Y7Ptun9UJRHxvumdyH6BWgHsN9/7d5N9t4UjQGBbt76cCD7rLGpxEwipAR/XM
 unEFkiR8tDoF3usKJLMl9J4BkwgQ8C3e/V29v/t9L1l83x2YVqsROE9+J3Dp7QWd6gn0BH5rafK
 w04cjijs3o2hSe093Dbb1oDkdzqqXmimeF9bNaPASG83NLesBqqudBWhj8wAQD2ESmEa/M42Wm1
 5H9Gk0x48cRKv0T4OnyYyX0sRzOEGty1AjdqgNT2KZBQ/U1bF/F0=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155

The best way to sum up this controller is probably "misc". ZTE probably
put everything they didn't bother to put in its own mmio area here.
Documentation in ZTE's sources is very sparse and even the blobs only
touch a handful of registers.

The controller contains power controls, resets, DMA multiplexing,
auxiliary USB phy controls, i2s controls, the proprietary DSP boot
address and many others.

For power controls I could confirm that the USB/HSIC and a GSM-related
controls work. There are 5 bits mentioned in ZTE's kernel though and
there is a second register that is used in a very similar fashion by the
LTE blob.

For the Ethernet PHY reset register there are 5 settable bits,
but only one of them produces an understood effect. I am using
reset-cells=1 because it is likely some of the other bits have an actual
meaning.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Stefan Dösinger <stefandoesinger@gmail.com>
---
Changes v1->v2:
- Add include/dt-bindings/power/zte,zx297520v3-socsys.h to MAINTAINERS
(Sashiko)

ZTE uses the name "SOC_SYS" in their downstream kernel. I am not
particularly thrilled by that name, but couldn't come up with a better
one yet. I am open to suggestions

I do not want to commit to exposing the GSM related bits as power
domains just yet, so no handle for them is defined in this binding. They
are inside the RST/ISO/PWR registers just like their USB counterpart,
but the PWR bit does nothing and the client driver will have to assert
and deassert the reset to wake up the hardware. This is easier to do
with a reset controller than a power domain. The ISO bit kinda works
though, so I can't just pretend they are standalone resets.

The hardware behind the GSM bits has a self-arming watchdog. After
2.5ms it puts itself into a broken state and can only be recovered by
asserting and deasserting the reset in socsys. Like almost everything on
this board it is enabled on boot, so the client driver needs to assert
and deassert the reset before touching it.

How much documentation is appropriate in the binding .yaml? I want to
document the identified registers *somewhere*, and since the yaml lives
in Documentation/ I put it there. I do understand though if the Linux
kernel doesn't want to be a backup SoC datasheet.
---
 .../bindings/soc/zte/zte,zx297520v3-socsys.yaml    | 100 +++++++++++++++++++++
 MAINTAINERS                                        |   2 +
 include/dt-bindings/power/zte,zx297520v3-socsys.h  |  11 +++
 include/dt-bindings/reset/zte,zx297520v3-reset.h   |   2 +
 4 files changed, 115 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/zte/zte,zx297520v3-socsys.yaml b/Documentation/devicetree/bindings/soc/zte/zte,zx297520v3-socsys.yaml
new file mode 100644
index 000000000000..094409c72333
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/zte/zte,zx297520v3-socsys.yaml
@@ -0,0 +1,100 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/zte/zte,zx297520v3-socsys.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: ZTE zx297520v3 SoC miscellaneous system controller
+
+maintainers:
+  - Stefan Dösinger <stefandoesinger@gmail.com>
+
+description: |
+  This controller contains registers controlling numerous components of the
+  zx297520v3 board. It is poorly documented by sources available from ZTE.
+  Information about it has mostly been deduced by experimental testing.
+
+  The device contains power controls for USB and at least parts of the GSM/LTE
+  stack, a reset control for the Ethernet PHY, DMA multiplexing, I2S controls
+  and additional (beyond power) USB PHY and controller flags. To round it out it
+  also contains a flag to bring up the SoC's Cortex A53 CPU in arm64 instead of
+  arm32 mode.
+
+  The "include/dt-bindings/reset/zte,zx297520v3-reset.h" header contains reset
+  defines for this device. "dt-bindings/power/zte,zx297520v3-socsys.h" contains
+  the power domain defines.
+
+  The following registers are mentioned in ZTE's kernel and U-Boot code dumps:
+  0x0:
+    Bit 23: Boot ROM and sram2 remap
+  0x20:
+    Bit 13: A USB control "USB PHY COMMONONN", but without noticeable effect
+  0x40:
+    A mailbox system to read DDR mode registers
+  0x60:
+    I2S configuration
+  0x10c, 0x110, 0x114:
+    Power domain controls: RST (Reset), ISO (Bus isolation) and POWERON. ZTE
+    names devices "RAM", "DSP", "EDCP", "USB" and "HSIC".
+  0x120:
+    DMA channel multiplexing
+  0x150:
+    Ethernet PHY reset
+
+  The following registers are used in ZTE's power management and LTE blobs:
+  0x14:
+    Likely the ZSP rproc entrypoint
+  0x180, 0x184, 0x188:
+    Likely more power domain controls for LTE hardware
+
+  The following have been deduced by testing:
+  0x20:
+    USB PHY and DWC2 controller controls:
+      Bit 0: Force PHY into USB 1 mode
+      Bit 1: Unknown
+      Bit 2: DWC2 controller endianness
+      Bit 3: DWC2 DMA endianness
+      Bits 7:4: PHY clock adjustments
+      Bits 9:8: PHY electrical configuration. Setting them both to 1 allows
+                operating in host mode.
+  0x24:
+    More USB controls of unknown nature
+  0x2c:
+    HSIC controls mirroring the USB controls in 0x20
+  0xbc:
+    A53 mode controls. Setting bit 0 enables arm64 mode, others have no observable effect
+
+properties:
+  compatible:
+    items:
+      - const: zte,zx297520v3-socsys
+      - const: syscon
+
+  reg:
+    maxItems: 1
+
+  "#power-domain-cells":
+    const: 1
+
+  "#reset-cells":
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - "#power-domain-cells"
+  - "#reset-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/power/zte,zx297520v3-socsys.h>
+    #include <dt-bindings/reset/zte,zx297520v3-reset.h>
+
+    syscon@140000 {
+        compatible = "zte,zx297520v3-socsys", "syscon";
+        reg = <0x00140000 0x400>;
+        #power-domain-cells = <1>;
+        #reset-cells = <1>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index a6474e59d1e5..59fa7f469530 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4062,12 +4062,14 @@ F:	Documentation/devicetree/bindings/arm/zte.yaml
 F:	Documentation/devicetree/bindings/clock/zte,zx297520v3-lspcrm.yaml
 F:	Documentation/devicetree/bindings/clock/zte,zx297520v3-matrixcrm.yaml
 F:	Documentation/devicetree/bindings/clock/zte,zx297520v3-topcrm.yaml
+F:	Documentation/devicetree/bindings/soc/zte/zte,zx297520v3-socsys.yaml
 F:	arch/arm/boot/dts/zte/
 F:	arch/arm/mach-zte/
 F:	drivers/clk/zte/
 F:	drivers/mfd/zte-zx297520v3-crm.c
 F:	include/dt-bindings/clock/zte,zx297520v3-clk.h
 F:	include/dt-bindings/phy/zte,zx297520v3-topcrm.h
+F:	include/dt-bindings/power/zte,zx297520v3-socsys.h
 F:	include/dt-bindings/reset/zte,zx297520v3-reset.h
 
 ARM/ZYNQ ARCHITECTURE
diff --git a/include/dt-bindings/power/zte,zx297520v3-socsys.h b/include/dt-bindings/power/zte,zx297520v3-socsys.h
new file mode 100644
index 000000000000..fb54e5deea2a
--- /dev/null
+++ b/include/dt-bindings/power/zte,zx297520v3-socsys.h
@@ -0,0 +1,11 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (C) Stefan Dösinger
+ */
+
+#ifndef __DT_BINDINGS_POWER_ZTE_ZX297520V3_SOCSYS_H
+#define __DT_BINDINGS_POWER_ZTE_ZX297520V3_SOCSYS_H
+
+#define ZX297520V3_PD_USB	0
+
+#endif /* __DT_BINDINGS_POWER_ZTE_ZX297520V3_SOCSYS_H */
diff --git a/include/dt-bindings/reset/zte,zx297520v3-reset.h b/include/dt-bindings/reset/zte,zx297520v3-reset.h
index b21d5901a7b9..7146e479695a 100644
--- a/include/dt-bindings/reset/zte,zx297520v3-reset.h
+++ b/include/dt-bindings/reset/zte,zx297520v3-reset.h
@@ -59,4 +59,6 @@
 #define ZX297520V3_TIMER_L11_RESET		16
 #define ZX297520V3_TDM_RESET			17
 
+#define ZX297520V3_ETH_PHY_RESET		0
+
 #endif /* __DT_BINDINGS_RESET_ZX297520V3_H */

-- 
2.56.1

