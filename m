Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160947;
	b=bdBcbF54R2eyWrd92pDvXq2FQf7AI5BAA/u78LQpcdbdZ9CIlptWUEDJCPFOUqQb5eFZ
	 b/n1obnS77/gMf6pLneyzAVOa725zrZMxGA6bCDL8EtbSD0lxXELWxIYD+6HRopAXhlp0
	 h6oYP+pSygW/WBGEEPtkU2/xUdOYkz8tq3fpF8tr7Cl9lVOAe+YanmOLwqCSnMCv+yqFJ
	 Dcg7UwpxJwIPoBQhtsApREjNT2RdLAAMeEpxP65YBHXSKkU72G9H+G7kjHYK1196My78M
	 pyBwiGjb7wRrf/p35U6twT3DJGE21PpjnBF+WNkfhqZCNks7G1jaKPSzN16ZH1zLnfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QVbjVJgB+zhRgdY3Jr2dYS1pmsNznW01/MKc26bWNGs=;
	b=mAqgoORKop4OAGeWlAlkY8j236Bltoj//pGXVXQx/JqtrCatGUWNO8secdn+LmzMN8pM
	 9ZahPVioyoq3VCUUiNWszCZJpNfSBaMcuEXtInDdirRJM13x5qG8GBaVsnkmfFyp94w1U
	 F0YirjOl0y4jrVLGCyOkVbknetg7bFgyOal+tRGJudqFE0pUc62rhkaMYK/6a+Cuql5yU
	 ChSWgAUBnithCqd92+PVYaJMexKy3TWd4H5Clx4CNDubomnGkLapVY6fVlhvi+9/KOTiD
	 hbq66I9jRychhIuDI+2rBHoqaGCduFUWuxNm++ixvzCmx/3p8K8Tvg2KroJtqF+BBdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v0FPRoUK;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FC8C606A335
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 21:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FC8C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v0FPRoUK
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so110596795e9.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 13:35:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160946; x=1796765746; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QVbjVJgB+zhRgdY3Jr2dYS1pmsNznW01/MKc26bWNGs=;
        b=v0FPRoUKzyXEa7hp7ZjHsUH92gBafcS0dGgYeQbfOiSrs19F9n4braS13dQE386Dm5
         4PUmPFLmK1KADKm5VGM3ILf2OUIRVDy7ivubcfGBGlFHMDa/6r+x+0ZVbJ52IUezwbe2
         ZIxv9v1dD6OCp+32If0FE6BYRRI4i73zLk5sLYVjIGUV2VTSYg8kLf7wCdp1neZvlb6M
         IzUlu77iG4aO+FlqQUAjyUM1c9f7OLGbJTMS+uRer89eQiwBCptQuZrcPsROUHPSGMfQ
         GqZkk7eL/Gdv/2eqnZYBSe6jKZJYwhiNHbYak+jWFofwei7uu4vP06oV6TcdNX6tgMt1
         IvTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160946; x=1796765746;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QVbjVJgB+zhRgdY3Jr2dYS1pmsNznW01/MKc26bWNGs=;
        b=2aX/EN7K86v44uUYfBo2+is7/pn2vZdfkujx+0G4focjgPzsRHtv2k0zuRGJC6uOaS
         pwSRwSHaCVXvbwRLl+cyXkH4WtHTSVx+QYq6wqNfBSVQLGbOBFWPdDIKB7+wPg1udE8h
         O0hJj4i9KQEgOmvohlClCVymUW8/Q7d1mkdylxA4QTZDW/bZ99WdsLFdl3/HiVmVJEeP
         tBdIjT4jZLVfg/ET7DqujlNiYfBBkLfNVktO2PwfrK1OxVjpnSDYB08h2cFZ7CCINoH7
         TXQkTfFdSaVAbwz04nGv+PbgMLcbJ2aUs5isXrY7oBWGyegDpnaLbe4hoAsaJk+KAj/p
         NOFw==
X-Forwarded-Encrypted: i=1; AL+hErEg2S1B/PQFFEyoLPbte2whK9poJA3vxmlQ3vgtX4ZmRKnMeYRL78PF1YrWolIwoPriFAFXdkeM7d23@vger.kernel.org
X-Gm-Message-State: APuU4Z+pQOWATsc9r+w/q3FvRrfS8uyGbEMP6PND8bTUlyEmGl9+jtsf
	hcZQLgwrIIslquVevOowXwiUJqxMlWg44CC2To++4rRo4dcbiZlUrFLj
X-Gm-Gg: AZFdTZdqtSzPxnZOq4NKQPIVmSEC2dqzwkLA5SDnBXjKHU+AgQgc6U9LN9Sy6ox5N2u
	5mbZ8h2qBPndhcwkajOuSulJRdU6RLGGSYOE3NBgwJBmr4S2VkLVmdaYtormV5egXSsy9CbuvLk
	aZW4edxbGyuFv+NPpagCNo1hnG4iJJqPkOKdSc/7jwhd5hdzcIMajVVUmpYRacJbzFsB1RS6oAh
	CNiJumFOhIxxdbw+gZUxQ5A4tyKqn3N5RSffRgaLjD54kTbWjVLc2OEvBLgogIzIPTBO3TJlDpZ
	b9mZtaFhNIi8K9HtKqJEepYHA2GHtsk1oCHSKWfNZjOvNPLRvHbIOrxTMqAT3X9H+dzkDXI5Jld
	y689pHLCLex8YPkIvUu5wgKdiOQN+z7YvmecaVjfQKnEwccTEjK+riMsnZEKlMCnu5lTKDp0zNZ
	Ttz8/fjRC+f237ua63rwo5xMQ1KvjW+QxuYBrndaJXMqyuUBC06fhytG54z18NGJ/AIB15fjx1M
	jNrzo2My0v1UhIfYhmtwGfYDAkxnxne7K7Hvn9gncXQbuvZIhjw++I0zdfjp/iNLmN6EvTKxF56
	3am0npVXLqWjOtNG4hL8PTBVvtiTgfJEDYpWNCv1xb1bRc2UHJzEUIdqRz/DPD1ckpqmwxazpmv
	tlen2qp8mUcG3CvrrcvR5pNM5wigKbgd0TDFcgzWbr18oIqBGY+Pl+SbIakaY/DPrOHZyEaVvPD
	iqLG6cmmFuIxXlqrBmU8iBvq6T4Fi4LsIx
X-Received: by 2002:a05:600c:64c9:b0:4bb:8701:bb14 with SMTP id 5b1f17b1804b1-4bb88804d1cmr804323775e9.5.1796160945870;
        Tue, 01 Dec 2026 13:35:45 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-214.zg3.cable.xnet.hr. [109.60.83.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1283651735e9.6.2026.12.01.13.35.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:35:45 -0800 (PST)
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
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH 1/7] dt-bindings: power: document Qualcomm CPRv4
Date: Tue,  1 Dec 2026 22:34:14 +0100
Message-ID: <20261201213534.343361-2-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201213534.343361-1-robimarko@gmail.com>
References: <20261201213534.343361-1-robimarko@gmail.com>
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
Describe the fuse cells and APCS array power mux control used on IPQ8074.
The binding can be extended for other SoCs using CPRv4.

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
 .../bindings/power/avs/qcom,cpr4.yaml         | 127 ++++++++++++++++++
 1 file changed, 127 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml

diff --git a/Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml b/Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
new file mode 100644
index 000000000000..c8f4c54e8020
--- /dev/null
+++ b/Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
@@ -0,0 +1,127 @@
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
+                      <&cpr_efuse_quot3_offset>;
+        nvmem-cell-names = "cpr0_ring_osc1", "cpr0_init_voltage1",
+                           "cpr0_quotient1", "cpr0_ring_osc2",
+                           "cpr0_init_voltage2", "cpr0_quotient2",
+                           "cpr0_quotient_offset2", "cpr0_ring_osc3",
+                           "cpr0_init_voltage3", "cpr0_quotient3",
+                           "cpr0_quotient_offset3", "cpr0_ring_osc4",
+                           "cpr0_init_voltage4", "cpr0_quotient4",
+                           "cpr0_quotient_offset4";
+    };
-- 
2.56.1

