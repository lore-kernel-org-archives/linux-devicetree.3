Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872266;
	b=aHisVj9Kw/HyfWqGcsc1+h+AviGXoYdKA/XVoQgjOtcCwS1wP3WTg9ZLQfjl/RnkFJGd
	 qkfHYshx/lfqIt3lUPSjK4N39wkdhFAhkMGIoiPhGxHRRSP0DzA+xBhq4tS9M9xw5aHVQ
	 gwT1K82GYKZoKh65K7YTM0iA/839CQpN8i+aurd6CgIKNk3CG159wPEHHqrb7cWGEzJ4K
	 wfA32onW+i9K7jCYQnE4qsmNAXdOysabmjcDe6S56uvz/sT89a/TbISHKSr2GfJIpyYOY
	 nctOoLsQFxCmdL7/O0z6gj8jYQoePzr5kCvCaEdYAg1D7dwpcEcte1ThYqazCl/nkZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n8E00KM15RTQcpCON6TA/g9dJOQbEYiBwI1vtW2XUrI=;
	b=tv8euJ8lm+GjxxoLuixXsdQsi80Mm7ArHS/k+ONT5/w3zle8Fib/bn6JROVgn6qUa+A1
	 b/v0QE6WIRn8QMptnBnFpyp4jzU6M0r3Gx6CkmdU872vXGEwZbBsH0rKso5cCXye3ao5L
	 0VDTQrjSQLtVFQVed62bc9TF4dvRnUS8VtEWhpd2cEFnx0VMzgXKb2t2D8qktKZMx0igr
	 97WBN/O6oaARbTZIxX7A1TgjIM/bdKxb3ESPTfxIMAlZnM4onrWG7LZ3VHhd/LV9fJjlE
	 AsdVDxvO3NzRNAQYjpXRqEXn5ag3m0kU889Qw4+aFr7aG9tUqpFQQsXPTGThucyl5oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="U9AwH/TG";
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB9DB606A697
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 16:57:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB9DB606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U9AwH/TG
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-71dfdc6c0a2so2470958eaf.2
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:57:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797872265; x=1798477065; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n8E00KM15RTQcpCON6TA/g9dJOQbEYiBwI1vtW2XUrI=;
        b=U9AwH/TGKRibQFSb5g5Hv/b1MNppbNsQ6K7HliWnEPPxMyireOMjsf5v/NU/kkacWx
         Uzw90EK7e8vY7b8h69mAEQ34hCbiNVgRlIlXUz8NnRIo/Y/3bPka9DKNIwYVJniOGZtR
         C9IZEyDd8G48bGGV8VT0tOMe6Q81Lf+B/aRQCa4fL/WbaNckXPJkalUGpwcqKaqoiw3R
         pD7lteH/B91WTzlKlAGIBRTc8dnuKWXK4JLwWp2jVw5L1fCNPGbCIvHxPAaPNhqyoh4n
         b1ksMhO8o7QZoIN+HyRj5YdCr2UzW4u3VPp9qT/NGOkISx8KcGklUKcyOAHv1LIJ+fEb
         YhtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797872265; x=1798477065;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n8E00KM15RTQcpCON6TA/g9dJOQbEYiBwI1vtW2XUrI=;
        b=JZM7Fni8Nlx5/BKdsaSIKla0uAsw9gnfuUdJU2638w8O2xKWtkoO59ND6J1mnbIMAO
         sDf2uL6QxqrJCrPp/VHz8uPQnI2DsWQRTzV30+F97wZYK3pyWuL3VWm2q7eaceiam4AY
         kSaDjE2JyqkQs53jZxtbhCBdRUbObGrU7nRcvYhDAyv4s3ophlf8eOUmC7u3NtsAKdJ3
         Ob8Nw05kQE/w1g30FiiBOxxLdfR2Wq9pgtp4E3xOAgS9EWt4TpRc3mh5uj8gXbhDv66/
         WqFfl7k5GxuCy9MBBIM0Wq58VMqDrE1tnhQz3Amr38+l+FmmZTo2Ytj9/dUy+7iOe6+x
         k3Ag==
X-Forwarded-Encrypted: i=1; AL+hErE9xTmABftX9HOq4wm4DfpCJssnxvt8AV2oy3pcEmL1wJtVFKMdI/okcvB6hH50g59bdNmYDG+ewg12@vger.kernel.org
X-Gm-Message-State: AB4q+uGiQcGzuiSJ8POCmjq0tU22J3EfmD5cinYP30MW6U8Elx4PbV1F
	IyAt7gtzALD2wcuNfFfU0nSxlaU0KojPs6aGK2GXti2XZnHS+wEmfRCt
X-Gm-Gg: AZFdTZfuxLYDHKQIVF/J9DFnOc5uFnUOZUZOeo05E2RFklqaekHu5wy6UQ1+sZk+4Rk
	IGltYJf04gqCa/iS6bh8zQ2QFBmbIfwozt3Ba0NsHnm8ZsAdOb85AYN0XyIN44+fp3pyAoth+Xp
	wFV2nVPBH80wYvBArC0nBuSAzgfHQFyYcP/1msFqYOi9OYCVM9UezRdElWepkHgJbL5auU7eLUX
	DPBXvuRO/mCCdafnHI7B4q2JLL2P1Dp7MlIjYf3A5/0pxF/uHdwLGzXpX/eOKQq1QNJKMUB2pwN
	qDxotnR3wp7WTp+6fPQQx/1XkqBD1QZw/BneCnRnNYAPBBJq7a0kqy6GWfKPwG4GjuRYo+iLIWn
	CJAqJUtZ+Ck8Bd4jGBsWs9XCO/5udAype8BY9jxF7UJLFA0lqyCrdTKFWfw2nKKOMldJeyI7n6G
	I2YWJftdnz3ZOwsoKWjAlI5vmdNeYbM3tz8ZaiO2hgyrCslVBZucWODZ7NSBmiYHt6owBqd6LvG
	pMAChbUHvK1+PYBNBi+cDT9KIiMFnbt4QxWkFxCsGXJcvaM0GUAe0tw42S1I/Kz2FKK/b4szf0U
	snJnYaOXzSe9phu6b3DN2w9ski8BR9s+6BDiBg69KbeoY0hRjyk8QAPzENm/TpyLIzlERMigSAy
	umCvHhaZAs21c
X-Received: by 2002:a4a:ec41:0:b0:717:da:ba40 with SMTP id 006d021491bc7-72ec6a37acbmr5172847eaf.26.1797872264825;
        Mon, 21 Dec 2026 08:57:44 -0800 (PST)
Received: from hp ([71.12.40.102])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e683e5a62sm5685590eaf.7.2026.12.21.08.57.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:57:44 -0800 (PST)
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
Subject: [PATCH v4 3/7] dt-bindings: remoteproc: Add Allwinner A523 RISC-V remote processor
Date: Mon, 21 Dec 2026 10:56:57 -0600
Message-ID: <20261221165702.2096171-4-tcmichals@gmail.com>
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

The Allwinner A523, A527 and T527 (sun55i) contain a T-Head XuanTie E906
RISC-V core. It runs from a dedicated 256 KiB SRAM and can use a second
256 KiB SRAM and DRAM; a bit in a PRCM remap register shares a further
512 KiB SRAM (SRAM A3_2) with its subsystem. Its reset vector is set in
its configuration block.

Describe the configuration block, both SRAMs and the remap register,
the bus, core and SRAM clocks, the configuration, core, SRAM and debug
resets, the RISC-V and SRAM power domains, one message box channel and
the reserved memory regions (a pool for virtio, DRAM for firmware, a
trace buffer).

Signed-off-by: Tim Michals <tcmichals@gmail.com>

---
Changes in v4:
- Drop the crash interrupt: the A523 has no line for it. Reported on v2
  too; v3 did not remove it (Krzysztof)
- memory-region: the description says why the regions depend on the
  firmware, not on the SoC, and so why the property is optional and
  only the virtio pool is required when it is present. Firmware that
  runs only from the two SRAMs and does not use virtio needs none, and
  firmware without a trace buffer needs no trace region. v2 and v3 did
  not say it (Krzysztof). It also says which layouts are not supported
- memory-region-names requires memory-region
- mboxes: the description says when it is needed

Changes in v3:
- File renamed to allwinner,sun55i-a523-rproc.yaml to match the
  compatible
- reg and reg-names are a fixed list of four (cfg, sram-a3-0,
  sram-a3-1, remap), all required (Krzysztof); the SRAMs are named as
  in the T527 manual (SRAMA3_0, SRAMA3_1); the description says the
  remap bit shares SRAM A3_2, not SRAM space 1
- clocks and resets are fixed lists, no minItems (Krzysztof); add the
  debug reset. The msgbox and parent clocks and the msgbox reset are
  dropped: they belong to the message box node
- Add the RISC-V and SRAM power domains
- One message box channel; mbox-names dropped. mboxes is optional: a
  user can drive the message box from userspace (UIO) instead
- The crash interrupt description says the A523 has no dedicated line
  for it; it is the only interrupt, so no interrupt-names
- memory-region[0] is a shared-dma-pool; the example has the memory
  regions
- "schema" dropped from the subject (Krzysztof)
- Jernej Skrabec and Samuel Holland dropped from the maintainers; the
  MAINTAINERS entry moves to the driver patch
---
 .../allwinner,sun55i-a523-rproc.yaml          | 152 ++++++++++++++++++
 1 file changed, 152 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/remoteproc/allwinner,sun55i-a523-rproc.yaml

diff --git a/Documentation/devicetree/bindings/remoteproc/allwinner,sun55i-a523-rproc.yaml b/Documentation/devicetree/bindings/remoteproc/allwinner,sun55i-a523-rproc.yaml
new file mode 100644
index 000000000000..372665b3aab7
--- /dev/null
+++ b/Documentation/devicetree/bindings/remoteproc/allwinner,sun55i-a523-rproc.yaml
@@ -0,0 +1,152 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/remoteproc/allwinner,sun55i-a523-rproc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Allwinner A523 XuanTie E906 RISC-V Remote Processor
+
+maintainers:
+  - Tim Michals <tcmichals@gmail.com>
+
+description:
+  The Allwinner A523, A527 and T527 (sun55i) SoCs contain a T-Head XuanTie
+  E906 RISC-V core next to the Cortex-A55 cluster. The core runs from a
+  dedicated 256 KiB SRAM, can also use a second 256 KiB SRAM and DRAM,
+  and a remap register shared with the HiFi4 DSP shares a further 512 KiB
+  SRAM (SRAM A3_2) with the core's subsystem. Its reset vector is set in a
+  register of its configuration block, and it exchanges notifications with
+  the Cortex-A55 host through the message box.
+
+properties:
+  compatible:
+    const: allwinner,sun55i-a523-rproc
+
+  reg:
+    items:
+      - description: Configuration block, including the boot address register
+      - description: SRAM A3_0, the core's dedicated SRAM space 0
+      - description: SRAM A3_1, the core's SRAM space 1
+      - description: SRAM remap control register
+
+  reg-names:
+    items:
+      - const: cfg
+      - const: sram-a3-0
+      - const: sram-a3-1
+      - const: remap
+
+  clocks:
+    items:
+      - description: Configuration block bus clock
+      - description: RISC-V core clock
+      - description: MCU public SRAM bus clock
+
+  clock-names:
+    items:
+      - const: bus
+      - const: core
+      - const: sram
+
+  resets:
+    items:
+      - description: Configuration block reset
+      - description: RISC-V core reset
+      - description: MCU public SRAM reset
+      - description: RISC-V debug module reset
+
+  reset-names:
+    items:
+      - const: cfg
+      - const: core
+      - const: sram
+      - const: debug
+
+  mboxes:
+    description:
+      Message box channel to the RISC-V core. Each channel has a FIFO in
+      each direction, so it carries notifications both ways. Required only
+      when exchanging notifications with the host.
+    maxItems: 1
+
+  firmware-name:
+    maxItems: 1
+
+  memory-region:
+    description:
+      Reserved memory shared with the E906. Which regions are needed
+      depends on the firmware, not on the SoC; firmware that runs only from
+      the two SRAMs and does not use virtio needs none. When the property is
+      present, the first region is always the virtio vring and buffer pool,
+      a shared-dma-pool, in DRAM or in one of the E906 SRAMs. A region for
+      firmware code and data in DRAM, and then a trace buffer, may follow
+      in that order. Firmware with a DRAM region or a trace buffer but no
+      virtio pool is not supported.
+    minItems: 1
+    items:
+      - description: Virtio vring and buffer pool, a shared-dma-pool
+      - description: Firmware code and data in DRAM
+      - description: Trace buffer
+
+  memory-region-names:
+    minItems: 1
+    items:
+      - const: vram
+      - const: dram
+      - const: trace
+
+  power-domains:
+    items:
+      - description: RISC-V core power domain
+      - description: SRAM power domain
+
+  power-domain-names:
+    items:
+      - const: riscv
+      - const: sram
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+  - resets
+  - reset-names
+  - power-domains
+  - power-domain-names
+
+dependencies:
+  memory-region-names: [ memory-region ]
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/sun55i-a523-mcu-ccu.h>
+    #include <dt-bindings/power/allwinner,sun55i-a523-ppu.h>
+    #include <dt-bindings/reset/sun55i-a523-mcu-ccu.h>
+
+    remoteproc@7130000 {
+        compatible = "allwinner,sun55i-a523-rproc";
+        reg = <0x07130000 0x1000>,
+              <0x07280000 0x40000>,
+              <0x072c0000 0x40000>,
+              <0x07010364 0x4>;
+        reg-names = "cfg", "sram-a3-0", "sram-a3-1", "remap";
+        clocks = <&mcu_ccu CLK_BUS_MCU_RISCV_CFG>,
+                 <&mcu_ccu CLK_MCU_RISCV>,
+                 <&mcu_ccu CLK_BUS_MCU_PUBSRAM>;
+        clock-names = "bus", "core", "sram";
+        resets = <&mcu_ccu RST_BUS_MCU_RISCV_CFG>,
+                 <&mcu_ccu RST_BUS_MCU_RISCV_CORE>,
+                 <&mcu_ccu RST_BUS_MCU_PUBSRAM>,
+                 <&mcu_ccu RST_BUS_MCU_RISCV_DEBUG>;
+        reset-names = "cfg", "core", "sram", "debug";
+        power-domains = <&ppu PD_RISCV>, <&ppu PD_SRAM>;
+        power-domain-names = "riscv", "sram";
+        mboxes = <&msgbox 9>;
+        memory-region = <&riscv_vram>, <&riscv_dram>;
+        memory-region-names = "vram", "dram";
+        firmware-name = "riscv-firmware.elf";
+    };
-- 
2.53.0

