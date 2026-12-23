Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797988056;
	b=FqOLumLruhZZ5dSHOvHS28h60hiK4Je43arWtEcmVUo7BE3SGlIKLdpBbiKCDAxebtsU
	 lq29X3REu38VUlK4lxR3jcMYpDXep5Tz0qukA/ph3xkBaktJHcx7ScXS5lAqrvdHMZfF4
	 vndFRGLWw6pusuI5BMfIt0l8X41DHE2QaidIEh0x3/uRat4meKfMMmXGFAYp0Oi/R2iOb
	 JaPkvDEesWwPqC4ph0XQY0NZ2vc1ZkCsvbJwWSp+o1eC2QB7ZW+L7C+eZGenpwdeLp7Ri
	 icBArjkvI4eWnO4J27gKXzX+BJ2SS3yesQRMuKiTVrxmZ45UnWvYJfx6jtLn/MNvZgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797988056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qujmctlCzvSNKgPzixltXyfkyIaIvIzawfe4roMYoFo=;
	b=hCVSbEFtmmBAnBsLwYAVz/2R1cvrKoNtV8G55T7XVF43LFER8zWb85Bk0w8VembRhlbL
	 xvoTO9Yhw62ic6tdsxplxHcokBSBuH2iWNugtpUG/hWxMiSIgSIQYqMlqTx9iZ4xun5ws
	 mJHySDd3bb7GCC9XNfwN7ZOMN4LhKr7tBU6lb+vGhRvB7gw0OKbkyPkisLx8a6pYOzaZK
	 mygKLxdhVDRDeSsio7vkIrtwsjHUMMPpxyhP0NVibWfqXIMow13ToBc1R0eBLn773+2kE
	 6p7ejdRClfRwa7bSnfKKo8IIOrnwyTrbcOZ7vZuQdAIPscPtl5u4/EpXRC9zGm73p9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="QBDQNvo/";
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32434606A334
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 01:07:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32434606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QBDQNvo/
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c566b9e2899so223768966b.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 17:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797988053; x=1798592853; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qujmctlCzvSNKgPzixltXyfkyIaIvIzawfe4roMYoFo=;
        b=QBDQNvo/MhUcPOYaU62TkaT8Hu8KUr3WW6Zb0F4gOmAy4gll+ysdiJuanhpOFnHspo
         4gFVRmZQosN7N+1ENkn+xfEqs0za2BopmoIVDABnhpPNWrNulw1r/JuSOz1usKuvDysz
         jJ78EzRYlS7G8VQFbZIXPTiyTRctXdfKMlPpMTqKcyJpJuMwZ9STavwDFzdJjgynwzHv
         T+AwvSX5EUGUzxTxXpeDZPBIC4Hf/WX6GAenEWZyVu7/5we88GH2UA93reqCKRKyhap2
         2/URvAn8Ir0icKatzzFzB06v/zMDW975bZQ9+nC+ocLEmPEd77wSWuoLGalcvnNkFORg
         sCpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797988053; x=1798592853;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qujmctlCzvSNKgPzixltXyfkyIaIvIzawfe4roMYoFo=;
        b=RElapVsV8IX8C4yycsUB8OzATZdUqqpeRBDngzEY859vPZMsxnAtgPsEikuI399sDK
         zd4BngpFEOyLXVaFViqwBc3TEAiVnMWK9o9JtsJBAFvLt8nrOkCPFcvfDjxoxjaoGymE
         XP97+ytTlBdg2i5qzebZ6IcjrrJHPYLZ6uf3Wjnl44iHrA4rZuoMbaQ1ky0Nb5YO/XsU
         vujIoRl74l1xOLWZ/iA7l/ATIJ+ERQA0NFsaPDn0u6ZU/FOyo59Kh2yTUL67KpBxLVfc
         /QMSUg+dMH5PuVDDjbxP1YbWAUuCECU3feALFM/wLLqstIBUqEc7oTcgZpS+k7Mb0NfF
         vJ/g==
X-Forwarded-Encrypted: i=1; AL+hErFBX0mEXru7+hsBMpFCVwHxPIS+Hf/MAked52IXWnR8zWHN7fkquCq3QlVblcP3X0KjP+cDSWjDTsDT@vger.kernel.org
X-Gm-Message-State: AB4q+uEk3s+XA0OpgsTNbVDkCMC2T6CSU/iYpVoWG+irWmnWBYFA0E49
	FiPyl3UQAbIxybMwe41nDBPRaIFWKCHXYIBteRDndge6iYt+W7WaHsvV1VUb0ZPyKw==
X-Gm-Gg: AZFdTZeHOT2b9oztOBK8C+EjJLNFXfUf+a1HUgehdWU/50Y71Yr353BdE8AwCV0VyOc
	TOmEu+1cyFQfMDn9oW2QAB81mfQi6f7XFTknnEovh7s7T2giwtiSvtBtT2NgRauFxiOX8OXWK5F
	4ZJ83oKmna7/vn/gx4NgraA7N/Lo87ctKubdrqIaV+VIjMKfr58OWyVxqJxnwTJUQjutVs7X+rz
	4LhZToYwg2dpswvUHoFFJqZuqnqWpZHMlWYDlQpTMrZg2CMVMla6GT17eM9OU4sLdbSQIu7zzdz
	OSXtpUKQtf+ZwHqzpxJDVfms5FakIbtQzU5pArBLXX/Uld7M/xrWsNV26jpGDHvTxIia7opo5vL
	5aeQgDKyBtajYPw3dWRBRA7W73e5V2Ug7wKojKyEJR2Sq4Oy4t3ZvQ1QfChJY0g3a0d5lvcsPz6
	+xmC1mYNx82efaNzXnJJTbd5l7LOGj/+ubimIjomA3CBKtfwyQAIzyy7eyvnPBZUbE7JVi1VuY2
	rdspAl9D/VF4dYBsRgefZ6eRPvqxzoN6WFyQ0dDQmfiZbq4W+XJ4iaYpBfLw59wp3pUVMlhIjwY
	55KFoOa/k6o0N2pB/aZSI2Zq7LOa35CW9kSq/Qtk4K5y1cBG1DfXch4ao1yLaE3ZCrCkkMYdVeu
	aEA+ETN3LSxhaoMGF+wabPIzmTe5lHgb8X1/V1/pTx9i/MQ5ScIGP4Yp2GmggvQ/p+O3UZl0U/i
	Y6eX7dpSd7u8TEt2VaKjmS0DFVoHcNP3LBq9DB611ZdE+M69z4ytLGOgMV6fMxPDm9cz+7vxTnX
	HIKbKWz4j9cQNTny3aIPTABEiyc5lPeMSMHtb8yyjtVUn4OfdIbkPglRt2096bd3YKOVECOcCzz
	ojCVpaFXNK4TYEOJvifAiLNlrSKDgr6szayHijXLDgvjbnQFCP38UFI=
X-Received: by 2002:a17:907:94d1:b0:c59:8903:41e6 with SMTP id a640c23a62f3a-c59ea949ec3mr245680666b.41.1797988039177;
        Tue, 22 Dec 2026 17:07:19 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm290722066b.1.2026.12.22.17.07.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 17:07:17 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexandru Gagniuc <mr.nuke.me@gmail.com>,
	linux-remoteproc@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] dt-bindings: remoteproc: qcom,ipq8074-wcss-pil: convert to DT schema
Date: Wed, 23 Dec 2026 02:07:15 +0100
Message-ID: <20261223010715.2061076-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

From: Alexandru Gagniuc <mr.nuke.me@gmail.com>

Convert the QCS404 and IPQ WCSS Peripheral Image Loader bindings to DT
schema. The text bindings incorrectly implied that IPQ8074 needs only
one qcom,smem-states entry. This is only true for QCS404. IPQ8074
requires both "stop" and "shutdown".

Signed-off-by: Alexandru Gagniuc <mr.nuke.me@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
[julius: require the resets like the text binding, accept the single
 smem state of QCS404, drop the sentence about an example]
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
I resend this for Alexandru, who agreed to it. It was 2/9 of his IPQ9574
series, applied in July and dropped again. The failure that Rob reported
came from the example in 4/9, which uses clock IDs that 3/9 adds, and 3/9
was not applied. This patch passes dt_binding_check on its own.

I used Claude (Anthropic) to help write these patches.

Changes in v3:
- Require the resets, as the text binding does. The driver does not probe
  without them.
- Allow a single smem state. "maxItems: 2" alone also sets the minimum to
  2, which rejects every QCS404 node.
- Drop the sentence about an example that a later patch adds.

v2: https://lore.kernel.org/r/20260109043352.3072933-3-mr.nuke.me@gmail.com
v1: https://lore.kernel.org/r/20251219043425.888585-1-mr.nuke.me@gmail.com

 .../remoteproc/qcom,ipq8074-wcss-pil.yaml     | 161 ++++++++++++++++++
 .../bindings/remoteproc/qcom,q6v5.txt         | 102 -----------
 2 files changed, 161 insertions(+), 102 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/remoteproc/qcom,ipq8074-wcss-pil.yaml
 delete mode 100644 Documentation/devicetree/bindings/remoteproc/qcom,q6v5.txt

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,ipq8074-wcss-pil.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,ipq8074-wcss-pil.yaml
new file mode 100644
index 0000000000000..87073a599aa45
--- /dev/null
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,ipq8074-wcss-pil.yaml
@@ -0,0 +1,161 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/remoteproc/qcom,ipq8074-wcss-pil.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm IPQ WCSS Peripheral Image Loader
+
+maintainers:
+  - Bjorn Andersson <andersson@kernel.org>
+  - Alexandru Gagniuc <mr.nuke.me@gmail.com>
+
+description:
+  The IPQ WCSS peripheral image loader is used to load firmware on the Qualcomm
+  Q6 processor that exposes WiFi-6 devices to the OS via the AHB bus. It is
+  generally used by ath11k to start up the wireless firmware.
+
+properties:
+  compatible:
+    enum:
+      - qcom,ipq8074-wcss-pil
+      - qcom,qcs404-wcss-pil
+
+  reg:
+    maxItems: 2
+
+  reg-names:
+    items:
+      - const: qdsp6
+      - const: rmb
+
+  interrupts:
+    maxItems: 5
+
+  interrupt-names:
+    items:
+      - const: wdog
+      - const: fatal
+      - const: ready
+      - const: handover
+      - const: stop-ack
+
+  resets:
+    maxItems: 3
+
+  reset-names:
+    items:
+      - const: wcss_aon_reset
+      - const: wcss_reset
+      - const: wcss_q6_reset
+
+  clocks:
+    maxItems: 10
+
+  clock-names:
+    maxItems: 10
+
+  cx-supply:
+    description:
+      reference to the regulators used for the booting of the Hexagon core
+
+  memory-region:
+    maxItems: 1
+
+  qcom,halt-regs:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    description:
+      A phandle reference to a syscon representing TCSR followed by the three
+      offsets within syscon for q6, wcss and nc halt registers.
+    items:
+      - items:
+          - description: phandle to TCSR_MUTEX registers
+          - description: offset to the Q6 halt register
+          - description: offset to the wcss halt register
+          - description: offset to the nc halt register
+
+  qcom,smem-states:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    minItems: 1
+    maxItems: 2
+    description: States used by the AP to signal the remote processor
+
+  qcom,smem-state-names:
+    minItems: 1
+    maxItems: 2
+    description:
+      Names of the states used by the AP to signal the remote processor
+
+  glink-edge:
+    $ref: /schemas/remoteproc/qcom,glink-edge.yaml#
+    description:
+      Qualcomm G-Link subnode which represents communication edge, channels
+      and devices related to the Modem.
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - interrupts-extended
+  - interrupt-names
+  - resets
+  - reset-names
+  - memory-region
+  - qcom,halt-regs
+  - qcom,smem-states
+  - qcom,smem-state-names
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,ipq8074-wcss-pil
+    then:
+      properties:
+        qcom,smem-states:
+          items:
+            - description: Shutdown Q6
+            - description: Stop Q6
+        qcom,smem-state-names:
+          items:
+            - const: shutdown
+            - const: stop
+        clock-names: false
+        clocks: false
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,qcs404-wcss-pil
+    then:
+      properties:
+        qcom,smem-states:
+          maxItems: 1
+        qcom,smem-state-names:
+          items:
+            - const: stop
+        clocks:
+          minItems: 10
+          maxItems: 10
+        clock-names:
+          items:
+            - const: xo
+            - const: gcc_abhs_cbcr
+            - const: gcc_axim_cbcr
+            - const: lcc_ahbfabric_cbc
+            - const: tcsr_lcc_cbc
+            - const: lcc_abhs_cbc
+            - const: lcc_tcm_slave_cbc
+            - const: lcc_abhm_cbc
+            - const: lcc_axim_cbc
+            - const: lcc_bcr_sleep
+      required:
+        - clocks
+        - clock-names
+        - cx-supply
+
+additionalProperties: false
diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,q6v5.txt b/Documentation/devicetree/bindings/remoteproc/qcom,q6v5.txt
deleted file mode 100644
index 573a88b606773..0000000000000
--- a/Documentation/devicetree/bindings/remoteproc/qcom,q6v5.txt
+++ /dev/null
@@ -1,102 +0,0 @@
-Qualcomm Hexagon Peripheral Image Loader
-
-This document defines the binding for a component that loads and boots firmware
-on the Qualcomm Hexagon core.
-
-- compatible:
-	Usage: required
-	Value type: <string>
-	Definition: must be one of:
-		    "qcom,ipq8074-wcss-pil"
-		    "qcom,qcs404-wcss-pil"
-
-- reg:
-	Usage: required
-	Value type: <prop-encoded-array>
-	Definition: must specify the base address and size of the qdsp6 and
-		    rmb register blocks
-
-- reg-names:
-	Usage: required
-	Value type: <stringlist>
-	Definition: must be "q6dsp" and "rmb"
-
-- interrupts-extended:
-	Usage: required
-	Value type: <prop-encoded-array>
-	Definition: reference to the interrupts that match interrupt-names
-
-- interrupt-names:
-	Usage: required
-	Value type: <stringlist>
-	Definition: must be "wdog", "fatal", "ready", "handover", "stop-ack"
-
-- clocks:
-	Usage: required
-	Value type: <phandle>
-	Definition: reference to the clocks that match clock-names
-
-- clock-names:
-	Usage: required
-	Value type: <stringlist>
-	Definition: The clocks needed depend on the compatible string:
-	qcom,ipq8074-wcss-pil:
-		    no clock names required
-	qcom,qcs404-wcss-pil:
-		    must be "xo", "gcc_abhs_cbcr", "gcc_abhs_cbcr",
-		    "gcc_axim_cbcr", "lcc_ahbfabric_cbc", "tcsr_lcc_cbc",
-		    "lcc_abhs_cbc", "lcc_tcm_slave_cbc", "lcc_abhm_cbc",
-		    "lcc_axim_cbc", "lcc_bcr_sleep"
-
-- resets:
-	Usage: required
-	Value type: <phandle>
-	Definition: reference to the list of 3 reset-controllers for the
-		    wcss sub-system
-
-- reset-names:
-	Usage: required
-	Value type: <stringlist>
-	Definition: must be "wcss_aon_reset", "wcss_reset", "wcss_q6_reset"
-		    for the wcss sub-system
-
-- memory-region:
-	Usage: required
-	Value type: <phandle>
-	Definition: reference to wcss reserved-memory region.
-
-For the compatible string below the following supplies are required:
-  "qcom,qcs404-wcss-pil"
-- cx-supply:
-	Usage: required
-	Value type: <phandle>
-	Definition: reference to the regulators to be held on behalf of the
-		    booting of the Hexagon core
-
-- qcom,smem-states:
-	Usage: required
-	Value type: <phandle>
-	Definition: reference to the smem state for requesting the Hexagon to
-		    shut down
-
-- qcom,smem-state-names:
-	Usage: required
-	Value type: <stringlist>
-	Definition: must be "stop"
-
-- qcom,halt-regs:
-	Usage: required
-	Value type: <prop-encoded-array>
-	Definition: a phandle reference to a syscon representing TCSR followed
-		    by the three offsets within syscon for q6, wcss and nc
-		    halt registers.
-
-- memory-region:
-	Usage: required
-	Value type: <phandle>
-	Definition: reference to the reserved-memory for the region
-
-The Hexagon node may also have an subnode named either "smd-edge" or
-"glink-edge" that describes the communication edge, channels and devices
-related to the Hexagon.  See ../soc/qcom/qcom,smd.yaml and
-../soc/qcom/qcom,glink.txt for details on how to describe these.

base-commit: 7ad834322f1d5d4dc923aa6399346b4bfaab19a9
-- 
2.53.0

