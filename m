Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462539;
	b=peYBSsevG3BWoz+GFCKdympF7lf+B+O0Zztv8mR7t8l3vUzQSigeXuwN8E/UJu8LOGPH
	 6MtafDQO5TqHPlL1fZAPRU+H6SYHhnFZC6VGHAeI+TW9aWmV0HE/RwHWhzun5XO9Opnk+
	 OuOvMBWnYcb9tusZlRYLKk4iRebLZoyx1ya2Ebur9lRrkQYueeZI+Yo5GvScgoV21dm0B
	 jY/zvJY0Qnc3SmDo2hPz4z2ZHDXhY1WIitJX9yQbiTxtZQfVvP0HH6tV5R+QSgTrKk72l
	 w/7pg5xC9i/hTPC1lN+ptvdhrHNacS/+KYMt9LLs/em1KVR17FzzQgp48ox4rKDBwFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CtPUWDlOC5yF6Wbk8ecCAIt3xrImbZJiFbF8M3udRP0=;
	b=NVGhb85i9CzSyp27oSGU31rG9tOHTF3ZkZMxYDLwjHTqYEyuwujXak3O46VACCWy95SG
	 GSPGm0Z79dj94xvO3tWPGaKWu1rl+hQsYsvnUA3xG1gepAR/3F8kKVWfyhTb9dAbeP2/j
	 kKDjfZppmXC/c1tNLfRs6BHkjUwGJh55QdLo5pI6Nu0XYZOhYscOommVsgtHmTpRu0n1g
	 FrEhegIyFTEUzGgIXqiG6bDT3Q3HJePab0THbYfkORWwnwujJEilSFmpwLQO8QJoV7ZKG
	 lfKrSu5w3jZ5SF/WKslr2/TP20DoltloaHFGf6sz5L7DBJHiPmXkPoTI2A313LPOK+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AFPzTZ5v;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E21606A699
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 12:55:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7E21606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AFPzTZ5v
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso34757965e9.1
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 04:55:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462537; x=1799067337; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CtPUWDlOC5yF6Wbk8ecCAIt3xrImbZJiFbF8M3udRP0=;
        b=AFPzTZ5vec22VMJry3Sd45ctJAxUtnCgSSeh/70zeDVOfoiNra5srhAWiEZbZfY3f1
         FOw2F0KbKD9vOYlVGn5MpdUVcoe+XREEig3w3dC5on/p96E9nY1DxK50Bw57jTgxFBGp
         EA+P/X9KEVu6OARdrbDMBaH1zd9FxlfwZhnWmPUoPHcD8HAkk0POVu/MrQLoS5DhfoFy
         ERS6gQ0tmcbp6Q8C0yxsAFiKRO5ril8iiZVW9GfTuUru8MxCrVwft7bIDTOmvSB/YpAF
         A/Iu+Re2qcLVyev3jcuRuvOQbRjOqmCd5CrutPv6gv9m6LRbsMESzRQgiL+nYIYUWKEb
         G/0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462537; x=1799067337;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CtPUWDlOC5yF6Wbk8ecCAIt3xrImbZJiFbF8M3udRP0=;
        b=OIFlOjxXKGWqAuO0MB73umFEh5wgSUViGk1zTQRdhQ5TEx+k3OWWsVyubavEYY29lD
         meBS2y90qRnJM9K6fxP9yLoWWQRH4EL707P8StP6tUeu1/UW4z8cMh/I0UKi4uzhedzz
         AzZeWNMO2RyCux3OtxG+xGIsJpyIXuyeo1Z+CYHhajFFtWUu9oRXvh8iybXU2QK/sOhx
         ngPFkozw8OSyI53IyF4A285EQLkEAU6lQ5y+vS9BZmEc5A/dA+AWdYIXwRPa6wZ15Q8a
         7i6wNHJpkGMz6+TBIPwapdZHR8zw4YCIwe06qnhRbQD109cbnNePiXPxfmBtcqP115si
         L9SQ==
X-Forwarded-Encrypted: i=1; AL+hErF4dNLCLmE/sOPbucZIFAIVXXnnKk0RnhPGk+xlOTf0ec0X244ghSR1kTxPN+2ACzu73OvTT+Hg+Iwp@vger.kernel.org
X-Gm-Message-State: AB4q+uExjPemCa0w0uAYNUZrIGCeAVg6C+cx77gieNE6rVz0hfVriJvW
	49rn1z0sAXTeiSl8lJWnx9hlnw9nQNB/F7BhXUYCaS7dyqqJLHTODJlo
X-Gm-Gg: AZFdTZfSSukVTDSewRKBZGivpHekpD9Ofk66MjV+GotVRQLAS81oo1Sfx7MBF0tpX9W
	t+IT9JWOonXsnZJE+TgVrDXDKTG6R5JQQ+X7ERtvkiE5cmYKL14NZ5GoccN1l7wCF2Yab49iCjX
	11WJqLMT9nOubCGNl7tQn1akXVt3WQcOjtg8hZ88A2OQyX9mlQ5wAFqnFDbMTs0gi8DgVRxZPLz
	+Z0beq0CuuRp8NdmRuqXH2+r8+RBrVffJnGdNbCfALJObZlHx/w1RA2+2QlrNkGU97S3Dv3eLQo
	bOHu/pY8jK9HqzYwXzmLL+v2rnAp2QHI5ZxqJigw5ex2nQSrCpE+pvCEEGuecp/qxwi6gEUuI+9
	3BJChH2Cmewj+lLbrqinY+dbJaY9GKdbba/7ah5jL5QikR/WQkFUubAtPVrYOVAdpVzrA6QrzcB
	MDR0XdFFOVRwGoHD0fNTc2bNm7Q89sBTtUOOA906PdTf7L27pIP9cYVT8X35wdpDwOvRfo5FYYS
	cJpXeNoX/q6qfT0e+V4pKkR7yWdDHCGpxpEdsmH7ceXHUJcU8A0taWC5JPyKT+auG1tqSpVM+lp
	xxyB3bcwut661xbxEjmmgBRLqyY6ZSApxfmV2iG5gB1j9blFhL/SHWZDqEc6zOwZtQeejcGbYfm
	GFssxc3Ed3ByQM0ZM9jcfkn9LYUYMWBStFEDIPTbR1T1BFE7CaEeioNP4CY5e9hy9ZusCRqqqZD
	+nCpiJe+60dvm13Cblky9sOLOZHjECcEujTAkqOR/t0o/mk5ONXYnJBW0=
X-Received: by 2002:a05:600c:4e02:b0:4bc:3399:c9a6 with SMTP id 5b1f17b1804b1-4bdcf8bfbb0mr340878645e9.16.1798462537052;
        Mon, 28 Dec 2026 04:55:37 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-144.zg3.cable.xnet.hr. [109.60.82.144])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm503337965e9.13.2026.12.28.04.55.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:55:36 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v5 1/7] dt-bindings: power: document Qualcomm CPRv4
Date: Mon, 28 Dec 2026 13:53:52 +0100
Message-ID: <20261228125528.482525-2-robimarko@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228125528.482525-1-robimarko@gmail.com>
References: <20261228125528.482525-1-robimarko@gmail.com>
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

Document the Qualcomm CPRv4 voltage controller and APSS power domain.
Describe the IPQ8074 calibration fuses, including the speed bin and fusing
revision, and the APCS array power mux control. Describe the optional TCSR
register that reports the firmware-selected CPR mode.

Co-developed-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Robert Marko <robimarko@gmail.com>
---
Changes in v5
- Add Krzysztof Kozlowski's Reviewed-by. The binding is unchanged.

Changes in v4
- List clocks before interrupts in the example.

Changes in v3
- Set #power-domain-cells to zero for the single APSS domain.
- List clocks before interrupts in the schema and group the
  Qualcomm-specific properties at the end.

Changes in v2
- Document the speed bin and fusing revision cells and the optional
  qcom,cpr-mode register in TCSR.

v4 https://lore.kernel.org/r/20261224164554.970498-2-robimarko@gmail.com
v3 https://lore.kernel.org/r/20261223203117.1652562-2-robimarko@gmail.com
v2 https://lore.kernel.org/r/20261222191825.1086039-2-robimarko@gmail.com

 .../bindings/power/avs/qcom,cpr4.yaml         | 148 ++++++++++++++++++
 1 file changed, 148 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml

diff --git a/Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml b/Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
new file mode 100644
index 000000000000..25bc1102c330
--- /dev/null
+++ b/Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
@@ -0,0 +1,148 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/power/avs/qcom,cpr4.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Core Power Reduction v4 (CPRv4) voltage controller
+
+description:
+  Qualcomm CPRv4 controllers measure ring oscillators in a voltage domain
+  and adjust the supply within limits derived from SoC fuses. The IPQ8074
+  APSS controller provides one power domain for CPU performance states.
+
+maintainers:
+  - Robert Marko <robimarko@gmail.com>
+
+properties:
+  compatible:
+    const: qcom,ipq8074-cpr4
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  vdd-supply: true
+
+  '#power-domain-cells':
+    const: 0
+
+  operating-points-v2: true
+
+  nvmem-cells:
+    items:
+      - description: Fuse corner 1 ring oscillator
+      - description: Fuse corner 1 initial voltage
+      - description: Fuse corner 1 target quotient
+      - description: Fuse corner 2 ring oscillator
+      - description: Fuse corner 2 initial voltage
+      - description: Fuse corner 2 target quotient
+      - description: Fuse corner 2 quotient offset
+      - description: Fuse corner 3 ring oscillator
+      - description: Fuse corner 3 initial voltage
+      - description: Fuse corner 3 target quotient
+      - description: Fuse corner 3 quotient offset
+      - description: Fuse corner 4 ring oscillator
+      - description: Fuse corner 4 initial voltage
+      - description: Fuse corner 4 target quotient
+      - description: Fuse corner 4 quotient offset
+      - description: CPU speed bin
+      - description: CPR fusing revision
+
+  nvmem-cell-names:
+    items:
+      - const: cpr0_ring_osc1
+      - const: cpr0_init_voltage1
+      - const: cpr0_quotient1
+      - const: cpr0_ring_osc2
+      - const: cpr0_init_voltage2
+      - const: cpr0_quotient2
+      - const: cpr0_quotient_offset2
+      - const: cpr0_ring_osc3
+      - const: cpr0_init_voltage3
+      - const: cpr0_quotient3
+      - const: cpr0_quotient_offset3
+      - const: cpr0_ring_osc4
+      - const: cpr0_init_voltage4
+      - const: cpr0_quotient4
+      - const: cpr0_quotient_offset4
+      - const: speedbin
+      - const: fusing-revision
+
+  qcom,apm-ctrl:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: APCS global block containing the APSS array power mux
+
+  qcom,cpr-mode:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    items:
+      - items:
+          - description: phandle to the TCSR block
+          - description: offset of the register with the CPR mode
+    description:
+      Register in which the boot firmware leaves the CPR mode of each
+      controller. The APSS mode is stored in bits 9:8. Mode 1
+      disables CPR (reference voltages, open loop), mode 2
+      selects open loop on the fused voltages, 3 closed loop; 0 leaves the
+      choice to the operating system.
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts
+  - vdd-supply
+  - '#power-domain-cells'
+  - operating-points-v2
+  - nvmem-cells
+  - nvmem-cell-names
+  - qcom,apm-ctrl
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    power-controller@b018000 {
+        compatible = "qcom,ipq8074-cpr4";
+        reg = <0x0b018000 0x4000>;
+        clocks = <&xo>;
+        interrupts = <GIC_SPI 15 IRQ_TYPE_EDGE_RISING>;
+        vdd-supply = <&s3>;
+        #power-domain-cells = <0>;
+        operating-points-v2 = <&cpr_opp_table>;
+        nvmem-cells = <&cpr_efuse_ro_sel0>,
+                      <&cpr_efuse_init_voltage0>,
+                      <&cpr_efuse_quot0>,
+                      <&cpr_efuse_ro_sel1>,
+                      <&cpr_efuse_init_voltage1>,
+                      <&cpr_efuse_quot1>,
+                      <&cpr_efuse_quot1_offset>,
+                      <&cpr_efuse_ro_sel2>,
+                      <&cpr_efuse_init_voltage2>,
+                      <&cpr_efuse_quot2>,
+                      <&cpr_efuse_quot2_offset>,
+                      <&cpr_efuse_ro_sel3>,
+                      <&cpr_efuse_init_voltage3>,
+                      <&cpr_efuse_quot3>,
+                      <&cpr_efuse_quot3_offset>,
+                      <&cpr_efuse_speedbin>,
+                      <&cpr_efuse_revision>;
+        nvmem-cell-names = "cpr0_ring_osc1", "cpr0_init_voltage1",
+                           "cpr0_quotient1", "cpr0_ring_osc2",
+                           "cpr0_init_voltage2", "cpr0_quotient2",
+                           "cpr0_quotient_offset2", "cpr0_ring_osc3",
+                           "cpr0_init_voltage3", "cpr0_quotient3",
+                           "cpr0_quotient_offset3", "cpr0_ring_osc4",
+                           "cpr0_init_voltage4", "cpr0_quotient4",
+                           "cpr0_quotient_offset4", "speedbin",
+                           "fusing-revision";
+        qcom,apm-ctrl = <&apcs_glb>;
+        qcom,cpr-mode = <&tcsr 0x6008>;
+    };
-- 
2.98.0

