Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967117;
	b=u4VqDRiGHS5Fbm2lafNO0Mr/1zuXVCAiAtp5SUaQe8GdmBLvBCpuIR2pZIhHJ3j7OtuX
	 hzHuBND/b0EbHm0YNJZPVs5O8UOjLzFoNZc1/nUVs9rjPP8cEuQOIk6spGdFLI3qz7r2k
	 us8q1wdUWRhekh4Ja5KvP/JkWmxHaG59bLZVRBWgfzJGfY5RuhvGxmmyeqLb8UE1qmeWA
	 WtO1cf+EGnlkVTaMBDXakYlWMHwwGKx22m4iLv2uFrnj+SJMdWmCPa1oyVdxfHnM2nxtY
	 BsrHAsnEmgmRIbk17nb1F8Sn+HY2AER1tz/V82uvMyPHIEUmYmBKF6XyWyHfGyHwYkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hgrqLBzM05gfsJG04QlJaMZgglU0k56oZd3w5Q5ovpY=;
	b=hhKRBH+d+gjrMKhhXc9+MPaoGdHFs41IDjfIgjUUM0H9j0t7e2WHmPv8xNicpapCtADy
	 v+UnKqrBUjZCaBSCkr3H/RDEifYD8wMi1pOSIySizgahH46oW8hS5s1tl5UXqgzEzEFzt
	 L/abFb4X+ME7ufi3k+tsDgb65E9JxYuGtFP6zz+I/zUSyl4vZw26aknbI9sax5SiQEfIk
	 CSphjg2DEionLWtOVedHr1ytGM32K6RY2vFsvUoldkpRP60eSZ8yx7JqdsgCiwNjfXKeV
	 mLMIJejRcXlsNdoGjNDTKlR2ZAU4/P2ZpQw62n4CXmqG132MVTh9mKZSJq+6GUjxHCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jp01xDvO;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1FF7606A33D
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 19:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1FF7606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jp01xDvO
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso8468725e9.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 11:18:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797967115; x=1798571915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hgrqLBzM05gfsJG04QlJaMZgglU0k56oZd3w5Q5ovpY=;
        b=jp01xDvOTSBwrk8/R0dwFqUgJxGRMoS5PRvx4RBOBdooj2lR/tItVvzgBSvcFfHGC1
         VKihbcPbJ5HdWsP1LoiL959p6sUkmD5MnWKexpDaOQ1JyIoTOOnrE7jkgknNm9CXxGPc
         q7vfsM2rGSvpQwBlErN+QMKSWtEPieNsmmj33jO4xtmGA9OHKKIukLO7v80td8U7ll/p
         RtU2PPkdOK4tSMXYoTpbnCS6d5NXLedGYD2XQJOOPi6AkC4B7N3WcMhGV+kTNK+Uftin
         lyRpdyUAYaSfwLhh9K/+CMO199dC7j4y7KxV438zJWJLZ22fjmaWlE9E92hpn8bFAugz
         Qajw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967115; x=1798571915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hgrqLBzM05gfsJG04QlJaMZgglU0k56oZd3w5Q5ovpY=;
        b=ri39Z/4rf/8SYqX7iOUBR4zof+mz0FT2LsxcLTPpB13MWJsTr52pfXWLsKUi86iY9Z
         cX5y69DlDM+qPY5veSYa9bX3IgTNZhsWrK79PyJvfLZ9iwPB5N3uV5d2HdEZfTxuI3sM
         EvK9lbJsTz6SeSNT3LDSJ+WrIqQ1RQxXcuZjZ8etkfIy1B8TrE4a1SZ2mMVThd+LKKYD
         jiyiaJYBwWjVJm9CBGNsSdU08jRjH2ZN0dx2LQ+qiveup1uif4pvHF2nne3yijcMiTfJ
         MwCgwWNO/FO7WrpUjpRSKXPNkmjVYoRa23T3CgskIkOcmkIGSxPZGZ37Vq9sQdstUohW
         DGag==
X-Forwarded-Encrypted: i=1; AL+hErE7KeO6rAgY+LdcTxS9TvaQJCiHcAT7nlyzLZ8pzom5QINTt7cAKMDDkUGMTrUypy/epXm8StoFO5ef@vger.kernel.org
X-Gm-Message-State: AB4q+uEQXT5MnJScBI4/uC2h52xGU4zghTaJocoyrsw1/d/FOXYj4yIT
	xYPux9xdGnABXQtMCRhR+1/ronsrM/uNi2+2+EVboMv2XIzXkLGgNVuT
X-Gm-Gg: AZFdTZcc9QUGlYoD5i/sdZJvYl3h3Q4U1A5W/ebANzRQLOPRaYif2RioT1dX08SvTKm
	taPHftuQ3RB/MzCvRX7U6kWETv/fvfF+Cr5342v5mZuDdHpp7mx4X4xvhHOItzJohBEDAPxhRgd
	GZ+aj8niTtw/39vZ4p43uxeK2JRf34UqetHcoFIQkRJpQ5Z/ZYGDuVOI8bBi0V3PntHotWzaEGU
	RIXY0TtAFGPB6HeLJLxl+0m7XCK+c9qce69gvWU76UdTk8W72BISFuLMTeIK0PLFVRVlY05ExuG
	zSiRu1hcjQF0gfgi5Ph/RRUn06SSNPnUdC/JU7yh+LdaKqBsr0kGEhH+uLecoJch7GFJ6LA4j5c
	5DlAODVDZ+E+hs9eEOQJ//W3JONT6yKhZnaSwyZp+wmrP1Bc0TM2nI3ckQkyUBqcHlXmMOsW2vy
	5Ql25s0fbosWNszBDDqBPbeyYQPPAPb/uqAfPCXifB9s/cd9h6m7tytL10SiGa4Mj+qPa0rVsQD
	w6eFthWjYobXyAQZfWs1SMnpy50euOKlU0z1K2F7hzRQowPq55wDgx1GJ2GDtNmzd565OnTkIx5
	yTtqVRWt4g0IkDMeuXbcYB3aDgKXoNQITeTXuU10Dgs9MCMskaogL+m39G8WLK5EhaWZGwn5c/l
	yoQlsyIZOo0VZenJ2WyFhk7AlqXZFSxkMuAdBRgyPMFW6HJFhn+PN5YSDbsYYvaLTh28qDPbYNy
	p+lqO6BpZTHu479/rsTLFTbx9ndJvvtKTd/1vkRGj2qZaeEiqVI00q
X-Received: by 2002:a05:600c:1384:b0:4bd:d632:4302 with SMTP id 5b1f17b1804b1-4bdd6324795mr6159065e9.14.1797967115004;
        Tue, 22 Dec 2026 11:18:35 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-32.zg3.cable.xnet.hr. [109.60.83.32])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm9947526f8f.34.2026.12.22.11.18.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:18:34 -0800 (PST)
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
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH v2 1/6] dt-bindings: power: document Qualcomm CPRv4
Date: Tue, 22 Dec 2026 20:17:04 +0100
Message-ID: <20261222191825.1086039-2-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222191825.1086039-1-robimarko@gmail.com>
References: <20261222191825.1086039-1-robimarko@gmail.com>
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
Signed-off-by: Robert Marko <robimarko@gmail.com>
---
 .../bindings/power/avs/qcom,cpr4.yaml         | 148 ++++++++++++++++++
 1 file changed, 148 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml

diff --git a/Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml b/Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
new file mode 100644
index 000000000000..953dd75fd265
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
+  and adjust the supply within limits derived from SoC fuses. The IPQ8074 APSS controller
+  provides one power domain for CPU performance states.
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
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  vdd-supply: true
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
+  '#power-domain-cells':
+    const: 1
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
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - vdd-supply
+  - qcom,apm-ctrl
+  - '#power-domain-cells'
+  - operating-points-v2
+  - nvmem-cells
+  - nvmem-cell-names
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
+        interrupts = <GIC_SPI 15 IRQ_TYPE_EDGE_RISING>;
+        clocks = <&xo>;
+        vdd-supply = <&s3>;
+        qcom,apm-ctrl = <&apcs_glb>;
+        qcom,cpr-mode = <&tcsr 0x6008>;
+        #power-domain-cells = <1>;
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
+    };
-- 
2.56.1

