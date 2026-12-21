Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872263;
	b=fyhkvr+Tru3aulpsDxLc4rljSGSHRLvpGY1323JZUhKfKWEWhHv0a68yN3TPuTdNJHOC
	 aqmRCbHG+i19ZqQn9sqqPkJbXAJ/4/UUwKV0Ps7cgSL2kU+QuUJXvGVw83rh8ZIDUaLbq
	 IB+OUj3oYSiFERzlR9UbFbvyV4Ln2MHgT5IrpfNGAfp0c+i9gUVYW5WZyF0lRUHg/y5jw
	 RrmZ4Us6MG3hzq+2liqtj7OGU/9gu5wHUFEKCV0ETIRgfK4QwNNzYpO03nIFNz8rlKkMR
	 nN97Ef7eSIFl29V+/okVVtxcAEUozdxyQxxBi2o+rWh0QSxTOx76IYHcDZ6AfFF/ZIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+ihcRcF5rY8PERCQ1lvMVGuD5PWVdeDYRCIoF6g1x0E=;
	b=AeDwNaEQPT5Ld0Mq3dW4NXP6kWv/vj668febY6KEUMUatO9RYRlKByyJ//i+zD0Eyht8
	 HkibO8zat0Ow6UQaDH6AtEbXPjmPI9roiLmKKmFA1Yef5QXDjO03aTNbtcpdjKBcuPUBh
	 +miO7Ys95TITGHzRIrr4Bqibu9LLRqUdUZZJFvkYG1OWYTHIVxucw9x0XaEYIhVVIaWJm
	 +wZE0Q6lB7UEZxEByc6sEl6SZU0nqgBqUp4NEWJo3pf8pLLQL3fIbcozknZhoMECL/p28
	 Jpru9l8psLTatM4QfwH3tKPuETUVxmDaiocbETghLbujcu2CG2E6UXlMp7aA52vajwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dB2SJV0a;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EAF0606A684
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 16:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EAF0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dB2SJV0a
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-71d96a19c28so1778049eaf.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:57:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797872261; x=1798477061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ihcRcF5rY8PERCQ1lvMVGuD5PWVdeDYRCIoF6g1x0E=;
        b=dB2SJV0aKky1koYcRCwOS3RD4ckN8pZYf2GXAG80YWhhDV8u4/Ri/Z3/oHxZVr+2Nz
         pUNOODyYpC3ERTc15xegdnGdzwrTMD5E1hSXcRQcAIrhnns3/1ezdXeDQrtBjC6+r4/P
         IUyTydITDuO8AhkXffg28zWwozMtN33M27RyhzS3Gnr1zCv5G6T8UHaz8+b0ryku41XG
         M9IJfEFGflituD5mRD8/IPjLVjLW7DYDUBMzpeqSlFAIuGw1MKTW3giiN3gj0eWdmUbQ
         CB5mbXWfTX9N/3LKvynjY8LMr6SvGfJj5mW/7RGk0rtydhmhX9PTwRZCJoc+7cm8vbbp
         vpZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797872261; x=1798477061;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+ihcRcF5rY8PERCQ1lvMVGuD5PWVdeDYRCIoF6g1x0E=;
        b=26EgfkKWutIBZ8e042vEigkL7CODKw+Fs7hBpmlKoslZ6OoTBtKR9EbgifOseKumKA
         4dbC2j0Sc/jhsUWNCfV/oh01UGuSE+d6pYh/coTd1vov4LXVS7camsmBO6ybPa05Zeuc
         6hyXSgvThVOU6V5n9C62U/McVxclrN9QYfRsqnlIEq3frCBPFzFFf8Jp0jiPgMGBt9vQ
         RdjuNsbY8UtoATnn65ZRrjnpT8lLKdWdqdjDbmCMM9QAlEKmoSlWqmD/gfkd4pfdWYVA
         CKcA8A0hd5Rpi9gtIZgeF+C0fjrv3gdyBCVJZtYVTkuudpFx/F5KWaz766ZccmSrv465
         Gdjg==
X-Forwarded-Encrypted: i=1; AL+hErF9I3/EAQJ6jiB/0i59EqPvA4cujsNChvhzstEVcVPh1IeAM5G1i63tnoNj5qC0n+0TdTVClWLNyC1c@vger.kernel.org
X-Gm-Message-State: AB4q+uGk9i2tk9MYTlwFWHOuek1DwGVB0NU0QJZLE/4KGDFqtU5okECc
	iH8Rphswdn6d8XJ8AqiDK88wXRxTSeop2uUTppRh3+IjZS4f1YB8GXmC
X-Gm-Gg: AZFdTZejYoBWWe+245XNlz9fCL4DXGaNWtUEQ5l3pzar1JDTr/9Ahh+XPMSux/AAXNq
	I+yPOBLcGqigocOsJqYXuxqCOE7+fG8QTa6Kx7Y8KoFhHj8T+09vChNy6kW0Ki5d3NCIBCjPC2M
	S6qUZniVMxW0lHhIXlKKB1m4XBjFv+AS82j38RHZ9KDH6M8O4WMDt1f0K40TSAxuZxcjBmD2sNA
	tJU8UJEpq1D3vpuL20tll0zEvhPtH5JqGZ98MQX92aK5OWjb3d151r+EP2kcj62On50VlztYvph
	yLUSdLw+vXHtbD3SLlxwS5LpiuS+B028CTMI8hsfo+cCM4MdPOeBB3FHdmUjpr6552mTFlQ+oLE
	ycsLe/vJcsjP2rbCDOE3dfDzMgZSXsJAyDenrQ3kA+8TN5ybOv+YEObu7TVQzV6dma3xdw1jhsP
	Qch5JVs3BM/UMn8mn6is3WZabKdBgiLsBSBpISusO+kLygDP8xCG3RbooDqxhSO1H7LRMuzDOZg
	Pm3nJqxIihRYsztld3jybele1o0su037MPv0bJf+NxTFQOWaZEsz63R8o0FZ0E8x6qj8veaKWSW
	FV0l8aaWmcFPBPspuwhGpC/Gz3kI+4jRIHMPY7uM0P5b9lJVQcKXY9wP9yWAi31AD9/CV4axu+L
	U0UxEBMOPTHpl
X-Received: by 2002:a05:6820:1356:b0:721:7aa6:b09b with SMTP id 006d021491bc7-72ee187ed33mr5557397eaf.61.1797872261448;
        Mon, 21 Dec 2026 08:57:41 -0800 (PST)
Received: from hp ([71.12.40.102])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e683e5a62sm5685590eaf.7.2026.12.21.08.57.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:57:41 -0800 (PST)
From: Tim Michals <tcmichals@gmail.com>
To: Jassi Brar <jassisinghbrar@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	linux-sunxi@lists.linux.dev,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Tim Michals <tcmichals@gmail.com>
Subject: [PATCH v4 1/7] dt-bindings: mailbox: Add Allwinner A523 message box
Date: Mon, 21 Dec 2026 10:56:55 -0600
Message-ID: <20261221165702.2096171-2-tcmichals@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221165702.2096171-1-tcmichals@gmail.com>
References: <20261221165702.2096171-1-tcmichals@gmail.com>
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

The Allwinner A523, A527 and T527 (sun55i) message box connects the
Cortex-A55 host with the HiFi4 DSP, the CPUS power management core and
the XuanTie E906 RISC-V core. Each processor has its own register bank.
A sender writes a message into the receiving processor's bank, and a
channel has an 8-entry FIFO in each direction.

The host bank has 12 channels, four for each remote processor. The
binding lists all four banks, since the host writes to and reads the
FIFO status of the remote banks, and lists the bank interrupts in the
same order: the host bank read interrupt and the write interrupts of
the three remote banks, which every A523 has. Each bank has its own bus
clock and reset, and an unclocked bank drops writes, so all four are
described.

Signed-off-by: Tim Michals <tcmichals@gmail.com>

---
Changes in v4:
- Drop allwinner,tx-done-irq: it only chose how the driver detects TX
  done, on hardware every A523 has (Krzysztof, Sashiko)
- The description covers only the hardware: the text on how the host
  side uses the banks and the channels it exposes is removed

Changes in v3:
- One compatible, allwinner,sun55i-a523-msgbox: the A523, A527 and T527
  are the same die; the A733 entry is dropped
- reg, clocks and resets list all four banks in a fixed order, with
  clock-names and reset-names: every bank has its own bus clock and
  reset
- interrupts and interrupt-names are a fixed list (arm, dsp, cpus, rv),
  all four required: every A523 has the four lines, and
  allwinner,tx-done-irq only selects how TX done is detected. This
  answers the v1 question of how an interrupt can be optional; no
  free-form text (Krzysztof)
- Remote bank interrupts in the example corrected to SPI 181/174/205
  (T527 manual, Table 2-15; checked on the board)
- reg: the DSP and CPUS bank addresses were swapped in v2
  (0x07120000 is the DSP bank, 0x07094000 the CPUS bank)
- Add allwinner,tx-done-irq
- Description rewritten to describe the hardware; "schema" dropped from
  the subject (Krzysztof)
- Samuel Holland dropped from the maintainers
---
 .../mailbox/allwinner,sun55i-a523-msgbox.yaml | 136 ++++++++++++++++++
 1 file changed, 136 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mailbox/allwinner,sun55i-a523-msgbox.yaml

diff --git a/Documentation/devicetree/bindings/mailbox/allwinner,sun55i-a523-msgbox.yaml b/Documentation/devicetree/bindings/mailbox/allwinner,sun55i-a523-msgbox.yaml
new file mode 100644
index 000000000000..f661f701394f
--- /dev/null
+++ b/Documentation/devicetree/bindings/mailbox/allwinner,sun55i-a523-msgbox.yaml
@@ -0,0 +1,136 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mailbox/allwinner,sun55i-a523-msgbox.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Allwinner A523 Message Box
+
+maintainers:
+  - Tim Michals <tcmichals@gmail.com>
+
+description:
+  The message box on the Allwinner A523, A527 and T527 (sun55i) SoCs links
+  four processors - the Cortex-A55 cluster, the HiFi4 DSP, the CPUS power
+  management core and the XuanTie E906 RISC-V core. Each processor has its
+  own register bank holding 8-entry receive FIFOs, four for each of the
+  other three processors, and a sender writes into the receiver's bank.
+  Each bank has its own bus clock and reset, and writes to a bank whose
+  clock is off are lost. A bank's read interrupt goes to the processor that
+  owns it; its write interrupt, raised while the FIFO has room, goes to the
+  sender on a separate line.
+
+properties:
+  compatible:
+    const: allwinner,sun55i-a523-msgbox
+
+  reg:
+    items:
+      - description: Cortex-A55 host bank
+      - description: HiFi4 DSP bank
+      - description: CPUS bank
+      - description: XuanTie RISC-V bank
+
+  reg-names:
+    items:
+      - const: arm
+      - const: dsp
+      - const: cpus
+      - const: rv
+
+  clocks:
+    items:
+      - description: Cortex-A55 host bank bus clock
+      - description: HiFi4 DSP bank bus clock
+      - description: CPUS bank bus clock
+      - description: XuanTie RISC-V bank bus clock
+
+  clock-names:
+    items:
+      - const: arm
+      - const: dsp
+      - const: cpus
+      - const: rv
+
+  resets:
+    items:
+      - description: Cortex-A55 host bank reset
+      - description: HiFi4 DSP bank reset
+      - description: CPUS bank reset
+      - description: XuanTie RISC-V bank reset
+
+  reset-names:
+    items:
+      - const: arm
+      - const: dsp
+      - const: cpus
+      - const: rv
+
+  interrupts:
+    items:
+      - description: Cortex-A55 bank read interrupt, messages for the host
+      - description: HiFi4 DSP bank write interrupt for the host
+      - description: CPUS bank write interrupt for the host
+      - description: XuanTie RISC-V bank write interrupt for the host
+
+  interrupt-names:
+    items:
+      - const: arm
+      - const: dsp
+      - const: cpus
+      - const: rv
+
+  '#mbox-cells':
+    const: 1
+    description:
+      Host channel number. Channels 0-3 reach the CPUS, 4-7 the DSP and
+      8-11 the RISC-V core.
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+  - resets
+  - reset-names
+  - interrupts
+  - interrupt-names
+  - '#mbox-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/sun55i-a523-ccu.h>
+    #include <dt-bindings/clock/sun55i-a523-mcu-ccu.h>
+    #include <dt-bindings/clock/sun55i-a523-r-ccu.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/reset/sun55i-a523-ccu.h>
+    #include <dt-bindings/reset/sun55i-a523-mcu-ccu.h>
+    #include <dt-bindings/reset/sun55i-a523-r-ccu.h>
+
+    mailbox@3003000 {
+        compatible = "allwinner,sun55i-a523-msgbox";
+        reg = <0x03003000 0x1000>,
+              <0x07120000 0x1000>,
+              <0x07094000 0x1000>,
+              <0x07136000 0x1000>;
+        reg-names = "arm", "dsp", "cpus", "rv";
+        clocks = <&ccu CLK_BUS_MSGBOX>,
+                 <&mcu_ccu CLK_BUS_MCU_DSP_MSGBOX>,
+                 <&r_ccu CLK_BUS_R_MSGBOX>,
+                 <&mcu_ccu CLK_BUS_MCU_RISCV_MSGBOX>;
+        clock-names = "arm", "dsp", "cpus", "rv";
+        resets = <&ccu RST_BUS_MSGBOX>,
+                 <&mcu_ccu RST_BUS_MCU_DSP_MSGBOX>,
+                 <&r_ccu RST_BUS_R_MSGBOX>,
+                 <&mcu_ccu RST_BUS_MCU_RISCV_MSGBOX>;
+        reset-names = "arm", "dsp", "cpus", "rv";
+        interrupts = <GIC_SPI 0 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 181 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 174 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 205 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "arm", "dsp", "cpus", "rv";
+        #mbox-cells = <1>;
+    };
-- 
2.53.0

