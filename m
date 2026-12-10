Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937505;
	b=u3khCn+XFYrCNy2Jt4+t/jUAsjpuJBi9rt8aBIkndKpC9Hzg8HRyYWGlSs2BSxp/IMSh
	 eI1JIkUqYdBoKCHdVkBrO3j+rfWdhuyVxe8UPLaMYf3SKB3Hj39Zl/kVUfU/rCvxRS3FW
	 E5BUrpaxRr7EXT55nbpBYN1YTazlN9YnqE/1ES/Nn4AIUO5aciy4RBesti3D2ImmwE2Tp
	 p2qsu7aND3y2ha0lUuZDIsnXwO7Y7o4vFrn22lzqM3IBLb2JtL6fiCc6WOFcn9y+Qt5Hz
	 F1KuXXhSsl4ugDZQ1srmlkc09TDO7yr+a8m/t7JaVUqFG+yIGWxwbdonxH3LRJ7V8+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=65K2tzDq/JcgoU2EUvjkZDpCwgOvvH/ErjXleERy0S4=;
	b=megt9r3Ga0bWYOhYl2fTWlUW221o8358w04b9r/GRWkiyhjG8JXqXtgAXrKrx6AswBHw
	 wQCRdl5Udk3ih2UWoElt3Ofd8HRncrmIJVGORKuZZrg7Z6XIOBaqMXpLCcZwCjB2bcauE
	 Z/u9KfhTk3wpM+f3aIuh063wBe2bLTFwdNpdRe4Jwfm6pIQxg4QvoWK467u4x47C9dxqf
	 RTQmbvN17+HmHrX57MXZ+EIdlQw2we0YeaKH0By2s82GJixqNq8YAzJLB8dw+3am0+nAE
	 /qVbN8r8z/SYWQJ6E5PQ/B6os7bQXrVp3xsfBNUU5ajPwqA67YLSvWq7mYumrRanjdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OHTiUE9P;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 061D5606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 21:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 061D5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OHTiUE9P
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3874e580e2cso36276eec.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:18:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937504; x=1797542304; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=65K2tzDq/JcgoU2EUvjkZDpCwgOvvH/ErjXleERy0S4=;
        b=OHTiUE9Pq6QyhoU8KFJbT1o+r+mw6EU7sSmk8abGg39PoGcj+Y4CajCGHKkR10zPwK
         0Q43doNzJITWXcrzLQOBKiF/cS1seSyBkAGg+UvPrOWAVFboDIbnUEQN6acJb7v+ySf5
         +kag5X9cO6XsZqbukvpXEqnJwYqfA5bbVxZcG1SL9LmNy55um4uAXKz/eyPONnuKwVWh
         tZOVSQEZsa0+5iZ/d6AWtArI2DmDcEqwbvqnvwUs2uRXN0uFpCvZ1GcpHyWhRm2RKuHJ
         HuxY9R/UZx+iMV8Uw6qG7Yrhl3eufBDrmTM4F7RP4KVmlkeAPYY9DiEr4FmLXM4fPLqS
         G+ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937504; x=1797542304;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=65K2tzDq/JcgoU2EUvjkZDpCwgOvvH/ErjXleERy0S4=;
        b=xmsSMvxlH3Gk6mbr2xBpdfqwfSt+fD9ToBo3PqdWdSmthx0yXNnN+tT56z4+Z+aokB
         VgPwmNejNrR880JgHYBGS64eurl8QEGH3mUaxIzWeb44P6VC81Oo62AhkYym/rwB/9Dh
         a1h0STmP528FgHuwRrYmpoa382ejcwV7aPqOUbBbJgo2ElZaa0fvGFEij1tu8mZxmr+F
         WQC/Gln49hEB7lL1Vs/PPp/VHa9Cm9QVmPQAUvMzXgU3DvAqIL7vJ20+JGsvJ3gETcq2
         K9cTuF9l7sEmhtq4PNpjeIgnnArR4PnAN2eZ4PCr/0+Fb1J3/ErLwbr/tUUwGeKWUYT9
         IVcQ==
X-Forwarded-Encrypted: i=1; AL+hErFk10pqD0RW74ogaBlVZb4xFJsDLk1scohmplm/HF60qXyoI+eBo5MLvA9jr3rod530m38qngKNA5KK@vger.kernel.org
X-Gm-Message-State: APuU4Z/LYW1cufSA0HL0m9fkBqtEUOWZMU8yziVVPtxsJJQI5cVK/Dck
	QNe6h9laN8xyoObLVzkGfWtuxNIkvNdv1Ao2HvnJEOE2wPOHsCuKrfbM
X-Gm-Gg: AZFdTZfjcrCroAsBjlU88M0bM/1AHztGxjuw/uGNoAPq+t8HiYYsoPxw5bbrOmckElr
	xrrdwCjjdPU7oV/odUWDk65tb4QVfpktsKKxWDTY+tdyefPrYpH6V97Kk/+Yz3rUiecTu+ox2XJ
	5eUuuJKwmsHGoN2DUtysQSPUY9heBJ5DNYRdZv5kudcfAp+L7VPljAfeZ0FCIDf2ZKj+XLkEzwi
	j+MWjlw1lNbcseWj5BLQw2bh969CtYFemXSQGvZ1UxxMLiJlvKmf0RbE52h/hAxHhmUiNtYsn/A
	Vp69wNnZaoG2M2ikImuc9P3tOb7vdygrF94gYhwEwADYSrwHJ6XPDmFRhABnDWILXtoAiWG3cYY
	Ew9q1e0lmBQ5VbF3AsPWcHe10o+b314rVKs50FY4Fh2YgxVlAbTDVH19pHeyGtASjv7ViPrVsk8
	Z6CPh/CNMzowm+XpmvlPeNQ3mg5T6tDtgrYLKca4A5G9FuwmsnTygW6Q+l1M4+Mp3uGmeETlKYv
	w7sKwGHgS4dqvBYpmMzPGYCrR2vuJHY6FiULHHtuBvfveAH9WvqBNwhuS14TM5kI7ci97FrKxTe
	5ZYpG3Ajp0iz+GUv9vLdDPGQK10DitmsVDfJ8LZJ
X-Received: by 2002:a05:701b:4503:20b0:1b5:d170:5b5a with SMTP id a92af1059eb24-1b6165f85e5mr203606c88.2.1796937503926;
        Thu, 10 Dec 2026 13:18:23 -0800 (PST)
Received: from [10.176.29.252] ([2409:40c2:504f:559d:d711:c943:3f24:265c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e46eb0a5sm232861eec.26.2026.12.10.13.18.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:18:23 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Fri, 11 Dec 2026 02:48:03 +0530
Subject: [PATCH v3] dt-bindings: remoteproc: ti,keystone-rproc: Convert to
 DT schema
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-ti-keystone-rproc-v3-1-79a2d54db07c@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33NwQ6CMAyA4VchOzvDumVDT76H8QCjg0ZlZCOLh
 PDuDk4cjMe/ab8uLGIgjOxaLCxgokh+yCFPBbN9PXTIqc3NoAQtylLzifgT5zj5AXkYg7dcoWw
 qJ6HSGli+GwM6+uzm/ZG7p7wd5v1FEtv0n5YEF1wJZ1xpqkYpvHXvml5n699s0xIcBLj8EiALx
 tVWtAacauRRWNf1CxZsdrf0AAAA
X-Change-ID: 20261006-ti-keystone-rproc-4e3b8f328662
To: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Suman Anna <s-anna@ti.com>
Cc: linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, goledhruva@gmail.com, m-chawdhry@ti.com, 
 daniel.baluta@gmail.com, simona.toaca@nxp.com, j.bhargav.u@gmail.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796937491; l=11291;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=heBNwd6xZNT3OT702GrZm1KBCt8EOevXpIhr/GPtSjE=;
 b=xm9Kbs2ajAqARwmboAiT1RbzNpuNq0/3GgVwwB1es71Ldg72Sk4YNNNBdwk7c+b1zzlrH8aBv
 aYVWuf+PcdmBPBspzY7nnlFxruzEJZFiiXbsjHu3p1D3n7ZWpMotjxm
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

Convert TI Keystone DSP remoteproc binding from legacy text format to DT
schema. No functional changes are introduced during conversion.

Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
Changes in v3:
- Rebased to latest rproc-next branch 
- Link to v2: https://lore.kernel.org/r/20261029-ti-keystone-rproc-v2-1-7fac1d72f4b3@gmail.com

Changes in v2:
- Removed unnecessary refferences.
- Rebased to latest mainline.
- Link to v1: https://lore.kernel.org/r/20261006-ti-keystone-rproc-v1-1-41f7f078b44e@gmail.com
---
 .../bindings/remoteproc/ti,keystone-rproc.txt      | 182 ---------------------
 .../bindings/remoteproc/ti,keystone-rproc.yaml     | 126 ++++++++++++++
 2 files changed, 126 insertions(+), 182 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/ti,keystone-rproc.txt b/Documentation/devicetree/bindings/remoteproc/ti,keystone-rproc.txt
deleted file mode 100644
index 94f4508c8b0c5..0000000000000
--- a/Documentation/devicetree/bindings/remoteproc/ti,keystone-rproc.txt
+++ /dev/null
@@ -1,182 +0,0 @@
-TI Keystone DSP devices
-=======================
-
-The TI Keystone 2 family of SoCs usually have one or more (upto 8) TI DSP Core
-sub-systems that are used to offload some of the processor-intensive tasks or
-algorithms, for achieving various system level goals.
-
-These processor sub-systems usually contain additional sub-modules like L1
-and/or L2 caches/SRAMs, an Interrupt Controller, an external memory controller,
-a dedicated local power/sleep controller etc. The DSP processor core in
-Keystone 2 SoCs is usually a TMS320C66x CorePac processor.
-
-DSP Device Node:
-================
-Each DSP Core sub-system is represented as a single DT node, and should also
-have an alias with the stem 'rproc' defined. Each node has a number of required
-or optional properties that enable the OS running on the host processor (ARM
-CorePac) to perform the device management of the remote processor and to
-communicate with the remote processor.
-
-Required properties:
---------------------
-The following are the mandatory properties:
-
-- compatible:		Should be one of the following,
-			    "ti,k2hk-dsp" for DSPs on Keystone 2 66AK2H/K SoCs
-			    "ti,k2l-dsp" for DSPs on Keystone 2 66AK2L SoCs
-			    "ti,k2e-dsp" for DSPs on Keystone 2 66AK2E SoCs
-			    "ti,k2g-dsp" for DSPs on Keystone 2 66AK2G SoCs
-
-- reg:			Should contain an entry for each value in 'reg-names'.
-			Each entry should have the memory region's start address
-			and the size of the region, the representation matching
-			the parent node's '#address-cells' and '#size-cells' values.
-
-- reg-names:		Should contain strings with the following names, each
-			representing a specific internal memory region, and
-			should be defined in this order,
-			     "l2sram", "l1pram", "l1dram"
-
-- ti,syscon-dev:	Should be a pair of the phandle to the Keystone Device
-			State Control node, and the register offset of the DSP
-			boot address register within that node's address space.
-
-- resets:		Should contain the phandle to the reset controller node
-			managing the resets for this device, and a reset
-			specifier. Please refer to either of the following reset
-			bindings for the reset argument specifier as per SoC,
-			Documentation/devicetree/bindings/reset/ti,syscon-reset.yaml
-			    for 66AK2HK/66AK2L/66AK2E SoCs or,
-			Documentation/devicetree/bindings/reset/ti,sci-reset.yaml
-			    for 66AK2G SoCs
-
-- interrupts: 		Should contain an entry for each value in 'interrupt-names'.
-			Each entry should have the interrupt source number used by
-			the remote processor to the host processor. The values should
-			follow the interrupt-specifier format as dictated by the
-			'interrupt-parent' node. The purpose of each is as per the
-			description in the 'interrupt-names' property.
-
-- interrupt-names:	Should contain strings with the following names, each
-			representing a specific interrupt,
-			    "vring" - interrupt for virtio based IPC
-			    "exception" - interrupt for exception notification
-
-- kick-gpios: 		Should specify the gpio device needed for the virtio IPC
-			stack. This will be used to interrupt the remote processor.
-			The gpio device to be used is as per the bindings in,
-			Documentation/devicetree/bindings/gpio/ti,keystone-dsp-gpio.yaml
-
-SoC-specific Required properties:
----------------------------------
-The following are mandatory properties for Keystone 2 66AK2HK, 66AK2L and 66AK2E
-SoCs only:
-
-- clocks: 		Should contain the device's input clock, and should be
-			defined as per the bindings in,
-			Documentation/devicetree/bindings/clock/ti,keystone,psc-clock.yaml
-
-The following are mandatory properties for Keystone 2 66AK2G SoCs only:
-
-- power-domains:	Should contain a phandle to a PM domain provider node
-			and an args specifier containing the DSP device id
-			value. This property is as per the binding,
-			Documentation/devicetree/bindings/soc/ti/sci-pm-domain.yaml
-
-Optional properties:
---------------------
-
-- memory-region:	phandle to the reserved memory node to be associated
-			with the remoteproc device. The reserved memory node
-			can be a CMA memory node, and should be defined as
-			per the bindings in
-			Documentation/devicetree/bindings/reserved-memory/reserved-memory.txt
-
-
-Examples:
----------
-
-1.
-	/* 66AK2H/K DSP aliases */
-	aliases {
-		rproc0 = &dsp0;
-		rproc1 = &dsp1;
-		rproc2 = &dsp2;
-		rproc3 = &dsp3;
-		rproc4 = &dsp4;
-		rproc5 = &dsp5;
-		rproc6 = &dsp6;
-		rproc7 = &dsp7;
-	};
-
-	/* 66AK2H/K DSP memory node */
-	reserved-memory {
-		#address-cells = <2>;
-		#size-cells = <2>;
-		ranges;
-
-		dsp_common_memory: dsp-common-memory@81f800000 {
-			compatible = "shared-dma-pool";
-			reg = <0x00000008 0x1f800000 0x00000000 0x800000>;
-			reusable;
-		};
-	};
-
-	/* 66AK2H/K DSP node */
-	soc {
-		dsp0: dsp@10800000 {
-			compatible = "ti,k2hk-dsp";
-			reg = <0x10800000 0x00100000>,
-			      <0x10e00000 0x00008000>,
-			      <0x10f00000 0x00008000>;
-			reg-names = "l2sram", "l1pram", "l1dram";
-			clocks = <&clkgem0>;
-			ti,syscon-dev = <&devctrl 0x40>;
-			resets = <&pscrst 0>;
-			interrupt-parent = <&kirq0>;
-			interrupts = <0 8>;
-			interrupt-names = "vring", "exception";
-			kick-gpios = <&dspgpio0 27 0>;
-			memory-region = <&dsp_common_memory>;
-		};
-
-	};
-
-2.
-	/* 66AK2G DSP alias */
-	aliases {
-		rproc0 = &dsp0;
-	};
-
-	/* 66AK2G DSP memory node */
-	reserved-memory {
-		#address-cells = <2>;
-		#size-cells = <2>;
-		ranges;
-
-		dsp_common_memory: dsp-common-memory@81f800000 {
-			compatible = "shared-dma-pool";
-			reg = <0x00000008 0x1f800000 0x00000000 0x800000>;
-			reusable;
-		};
-	};
-
-	/* 66AK2G DSP node */
-	soc {
-		dsp0: dsp@10800000 {
-			compatible = "ti,k2g-dsp";
-			reg = <0x10800000 0x00100000>,
-			      <0x10e00000 0x00008000>,
-			      <0x10f00000 0x00008000>;
-			reg-names = "l2sram", "l1pram", "l1dram";
-			power-domains = <&k2g_pds 0x0046>;
-			ti,syscon-dev = <&devctrl 0x40>;
-			resets = <&k2g_reset 0x0046 0x1>;
-			interrupt-parent = <&kirq0>;
-			interrupts = <0 8>;
-			interrupt-names = "vring", "exception";
-			kick-gpios = <&dspgpio0 27 0>;
-			memory-region = <&dsp_common_memory>;
-		};
-	};
diff --git a/Documentation/devicetree/bindings/remoteproc/ti,keystone-rproc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,keystone-rproc.yaml
new file mode 100644
index 0000000000000..79510abae8ea7
--- /dev/null
+++ b/Documentation/devicetree/bindings/remoteproc/ti,keystone-rproc.yaml
@@ -0,0 +1,126 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/remoteproc/ti,keystone-rproc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: TI Keystone DSP devices
+
+maintainers:
+  - Suman Anna <s-anna@ti.com>
+
+description: >
+  The TI Keystone 2 family of SoCs usually have one or more (up to 8) TI DSP
+  Core sub-systems that are used to offload some of the processor-intensive
+  tasks or algorithms, for achieving various system level goals.
+
+  These processor sub-systems usually contain additional sub-modules like L1
+  and/or L2 caches/SRAMs, an Interrupt Controller, an external memory
+  controller, a dedicated local power/sleep controller etc. The DSP processor
+  core in Keystone 2 SoCs is usually a TMS320C66x CorePac processor.
+
+  Each DSP Core sub-system is represented as a single DT node, and should also
+  have an alias with the stem 'rproc' defined. Each node has a number of
+  required or optional properties that enable the OS running on the host
+  processor (ARM CorePac) to perform the device management of the remote
+  processor and to communicate with the remote processor.
+
+properties:
+  compatible:
+    enum:
+      - ti,k2hk-dsp
+      - ti,k2l-dsp
+      - ti,k2e-dsp
+      - ti,k2g-dsp
+
+  reg:
+    minItems: 3
+    maxItems: 3
+
+  reg-names:
+    items:
+      - const: l2sram
+      - const: l1pram
+      - const: l1dram
+
+  interrupts:
+    minItems: 2
+    maxItems: 2
+
+  interrupt-names:
+    items:
+      - const: vring
+      - const: exception
+
+  ti,syscon-dev:
+    description: Phandle and offset to syscon device
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    items:
+      - items:
+          - description: Phandle to Keystone Device State Control node
+          - description: offset of the DSP boot address register
+
+  resets:
+    maxItems: 1
+
+  kick-gpios:
+    maxItems: 1
+    description:
+      GPIO used by the virtio IPC stack to interrupt the remote processor.
+
+  memory-region:
+    maxItems: 1
+    description:
+      Reserved memory node can be CMA memory node.
+
+  clocks:
+    maxItems: 1
+
+  power-domains:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - interrupts
+  - interrupt-names
+  - ti,syscon-dev
+  - resets
+  - kick-gpios
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: ti,k2g-dsp
+    then:
+      properties:
+        clocks: false
+      required:
+        - power-domains
+    else:
+      properties:
+        power-domains: false
+      required:
+        - clocks
+
+additionalProperties: false
+
+examples:
+  - |
+    dsp@10800000 {
+      compatible = "ti,k2g-dsp";
+      reg = <0x10800000 0x00100000>,
+            <0x10e00000 0x00008000>,
+            <0x10f00000 0x00008000>;
+      reg-names = "l2sram", "l1pram", "l1dram";
+      power-domains = <&k2g_pds 0x0046>;
+      ti,syscon-dev = <&devctrl 0x844>;
+      resets = <&k2g_reset 0x0046 0x1>;
+      interrupts = <0>, <8>;
+      interrupt-names = "vring", "exception";
+      kick-gpios = <&dspgpio0 27 0>;
+      memory-region = <&dsp_common_memory>;
+    };

---
base-commit: c99cabea3293fbd873eeaafbd6d9dad9bc6eabb7
change-id: 20261006-ti-keystone-rproc-4e3b8f328662

Best regards,
--  
Bhargav

