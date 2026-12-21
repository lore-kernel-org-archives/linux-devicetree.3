Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797889889;
	b=NUdjaT8q5BE5eEOC4cCK27OY6COnWsN9qUEPjVED03ETLNmJyFRoT4JUeDMZyq//pQVV
	 2622p/BKasIuMmxxT7scNjHjRoaZFjark4sQdGpsSKY4QgnaVqrN/twK4AXEfTuqlgIJe
	 fzhzRuRNUM4Do+ho6wVF9apPYMjd/UfmB6fiEYv1fEcszEZ/kOHHPKfM1PeP1Jr4pTVLt
	 XX1/MlE7brFU3Kz9khElFQFGuPF2BlLd0aob+Td/C3AmcHNOiwvyYZEyqx8cH/wdLpU29
	 UaCiI6Vei5+q9v6C1RNVFSvcBJVsA/bj0TVZo1KE3otl04QHoqzyzYkzRuGuhyES1Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TnwP+F08v9t4HnXKLEhbDxKUbOHOb47Ql0hlrXfnMk0=;
	b=UqVd7NBC7mvOJfm5/Hxj1n/nW64UkFEdLd/uGWAhaG/vumkkNKtJEP5OAu30SXZohJN6
	 3vZCVHHh0uVcZOYCDPNyE6It5qMaLVJIchkDZW0GR4CqcGw4Fh13VSd9FrI/0asW8XM3x
	 DrDuWdwezXHrnlFmJw8mOCd1VQSa02JwfE9si5IHoJvLTH+8ZIjsilaaiak8d4WNsIHgH
	 BuxqX136N8ct6M2XhLq0ZC6/BSfikhooz2H3jrvrai7s05qLjBvrnfcSfwlMU+2Vvr7lW
	 ymjBKlr3nJ4WDDzVhoG79B8IHIrBu3MgqZgi0VmFMIhdOgmgvKihjL7rgHzlKed+L3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2cvjemx;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC65606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 21:51:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EC65606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2cvjemx
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a2761c69fbso298379c88.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:51:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797889888; x=1798494688; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TnwP+F08v9t4HnXKLEhbDxKUbOHOb47Ql0hlrXfnMk0=;
        b=d2cvjemxsZc+WGUXYw8333iygaa1n/pnKHPg6eJNkV87LHRfIeBhYozO4w1c+B/oFq
         xUMEC4zWRJ3ZPmZfayIRtHQPTr9euJzPIlxECx83DQ0pl69E5WZQzjouce8TLsLc3JKL
         bPfm5O7UE0XS4GvozGxMUWbJCA+j6vJmfxJX5aCF7bGRewZSSVTBaeDr0q/Hq6hkFrHz
         rJtW7WsnYHla96c6ava8WnrV8kLEVbtSrF5NqVzbx+I+5rpH78DGuJHmz8OKbO+P2glP
         kfJOCWcauWXaGfsJhhWARd6hWqDcEIn2HLRIzLaHnbymM48/w7PmhUszZFfroPwWT2Qg
         KisQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797889888; x=1798494688;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TnwP+F08v9t4HnXKLEhbDxKUbOHOb47Ql0hlrXfnMk0=;
        b=ODvH4u9vG6SMq89e3yuLPxTJYTutJ+aUIF51eG48KQRTcZ80vrTIjQJv4r3hM2gK0x
         ewEVi7eyXIILfqcs87AnduXihmEVT5LajdAvZr1hVW3VcUlUN0fuh5EZGU8vDCbH5IAm
         qtE2k6zuVqbr4sR8fpHFrAP/gLjqEhAkSYt/nt5IMTBNHd6Og5d9u5AExi/kVZyDlSeP
         SpQf6a6pYE6r/fDCGUuODFtYqfg1lYo7thpHtvt4XaKRzfKj1aJ/bwS0vf2SCYB0QfUS
         NXo7bmxcmqfI1+T//8GXZS1SlPpPKtu7tnjpf/jItLOpqiVfQsY7SWrFjmBO3UKjRL/r
         hozg==
X-Forwarded-Encrypted: i=1; AL+hErFKtTgnLgmjwsESdMbOSqMiBonVaT5McJl0YghJN/Av+nRoe1y6OGPBIRcaq9ltnqzMSpj386okdjml@vger.kernel.org
X-Gm-Message-State: AB4q+uFD5I2MS9PGNVh1r0h0RIyaVl7p61p63RXzZ9Fapb+aQzgyIy5i
	4fczlRoaX92NdJv0c0A9UNd+Vzo41oLbs058d+crQD8CuN/kUd/mJlpZ
X-Gm-Gg: AZFdTZdRBM7PKixpuNsYBrYnqBzTxVq/NbcWcVYEC50RXs5mi94VJ0jcWPACWsofPa/
	Pvw4vSp4mdM3FEPb+kW/gt0EqlJyAbtqNgeSLtX2Te9eMAut7kiZNiLD3QRGo7KEhtSsM0VL2EF
	WwDmGClENARQbxDmjoHOmjWYxuWKDTaEV3QSLh2PoPn0zWiVszKzzEL/gmh6VKmXUctsIADNxgM
	kEolcEm4AEzJk4jrhFexkP9ZC/5rvNq+Sl/Ggf+eesWLBRb8UG/ObbSB5CV7gpNhOX8iWwx3HQK
	Nqm2eBhcZd/TSAKqGD6691lsJeEZkLCWzI4iVtuLyR25k0np5tL7RH180+/ZvhFnAq4MesHw4sR
	8tRN6oKL+r4+UZlVXnKbSVZauHcadHF0M2aTB7xAdBOkaMxVUZnKmTbILRUkqPJFd0VKt4+PKYF
	8URl3vLL/Gqhayf1E1El+w72vwdV46Ox1StpPLkUqb9JRLpcciLiIiz933h0Vb7iF2NY5OIO9AR
	FlJzOE/PjnAwRpWyXR2BokuAckZBdVUrFPOveMqUGpJiS7lfs1O52oi77STbLrSdBnj5B78+58V
	sgsalJziIs3gzQmHyvUSOvTCwn0/F4O1imh4oTa5DSFOg/KUVZ23fWG0hmg=
X-Received: by 2002:a05:701b:4190:20b0:1b5:d483:8351 with SMTP id a92af1059eb24-1c14ef993cemr8949841c88.14.1797889888032;
        Mon, 21 Dec 2026 13:51:28 -0800 (PST)
Received: from [192.168.0.2] ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm28206745c88.0.2026.12.21.13.51.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:51:27 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Tue, 22 Dec 2026 00:50:01 +0300
Subject: [PATCH v2 1/6] dt-bindings: soc: zte: Document zx297520v3 socsys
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
Message-Id: <20261222-zx29usb-v2-1-24b72874c3e5@gmail.com>
References: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
In-Reply-To: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8052;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=x4rY7JnopAxJSQSe3ATd8N7/CBBEx38mZGczJ03vQjI=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrKZ8c2bnFsPV/96LNWEhbjsSuGHyNneGQWOhg5
 HyVxBlCQ5uJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCaymfHBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiI7nA/9E/49BHinosFyYNf5m0kQNncb1shEFTq
 iInciwss5BwAGyyGUK7kaiOeUu6tgX8mQcH+69UNPeQ4MmlKVWKo4bYuwg/spGRS+ZWVSrTlrlK
 H22FIQATEcvFGRlelfd3CmJXV9oIX6iE4MWD5VzhJ/8DZvfYWDz5Ke2h6oCBV9DFxWhBxZeP8L1
 8chqmOsmb69pcU0t2OignP8ETsrmQmYJbLXR2os+Gmj4WuorIq8zoqquoXlmdl3FTeFmmPmPMw3
 qnp4q7ArPOF9ieU7jQiUIgAY2hYjAC2Fnv7dcw5ClkNMttFoJjn3cbJ3f+aXgg03QZTnsmKdJmh
 ZNTukYsadHjsaL8mo3LzMZGlIPMs21QaE3HiJ/XMS+R2n1GQOdDmdL7DHbcSrteuV1geijRIvdp
 3UzRdN0wDNnAMXtgFEk50UlxPZgqkacUQuJO/9auIRr9u0t3c8GMVhSPH/ABNZxDcWvWTTXmsoa
 W97zZIqbkze5qxvy+YimgPn8gKgBx2/XiMcQlUDaFTDQc3OVrN88WcbLFpE4KI+Xgl2HzbENwDC
 l1ZhPi2ZNzMNXM2P4DfIMS1gCYYFJPi+WeEmhrRL59Htdots+r6gH//CyTOTZE3HEKIG3YWp+wH
 WvWxE0U+IrQeBIDB5C/dujF/p/fwvKIXe8wAknswJieND76dgTvU=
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

