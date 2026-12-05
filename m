Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796484122;
	b=08vFJ25JTl1jAC4JvE4i3pErmvFEro6lDYu2F6CH5uVB6QGhdGcPHeqJxP70xT6j2h35
	 dCOXKLWgP3Nocw4cWP+J88cFuQTkIHGk5gycShKLS7mZPYs1BqCiwT4HeFbFgXQZld/JM
	 9MfeNMMqr6e14pCzQCTXy17eycdUekr7MA2UBs7l3UfsL+GSBgzQhM4pODaggN3UtS4Hr
	 MB0zLIqm/Ljjwh+e3SAoy1IzKIZPmut8piUo5veShQJDwgIVqMaB1Ns7n1p5f9kd5gq0S
	 15PNKbYnJT9rjao8NoN5bVxRLr8qM6O4bW+y4phO9CtFme+KsIm0aCdAXLCOYLcCPWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796484122;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=VW2TJn01SJZ04VouIkGfQIc6XSgn4t/qLxSYp4ievdU=;
	b=tKyhpRZ9XjnHHcCzYEALrQDE7eM0PaabIZPd+lQGHu+CMOysDpXMGBZB7dpJJc+sCcMd
	 LF5bg6E5x/RsKUHojxh6fFPKFx0tHDFqXJgBwhUrleqPNrz714qEqKQ8HjuYlcU2N540B
	 ejbZ6RKpEyeOD1m54ywMMXzKg+2hZn3n2nCAo62KAC8vbdleJHjSQEwiVjaLoJFH21kBJ
	 Va7SkZ8duZS3IH5ocKm5ruc29on3sabL5itai6ECPplPwqgfZ32FHwInkG7HAf3SzpuTp
	 rbQpuJx5d5qf8ud2xyK6WD7FACw6PIWrv6HiYv1oXwy6b8hMQ/5hXy087Og8HB51cSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b="CFK0l/zQ";
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2A42606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 15:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2A42606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=CFK0l/zQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=VW2TJn01SJZ04VouIkGfQIc6XSgn4t/qLxSYp4ievdU=; t=1796484121; x=2111844121; 
	b=CFK0l/zQ5lqM2xH6tG0kH1mBpHaeqNwooLTSTk+KajhWN84qN90ojoJEJheeEoXnCkwVgulqr6o
	X3U/FetCfLV5MqNiA7OkdOkCVS5zMUtI1z9owg591AlxUJ+p6mo9jRSLMlhjecAY3h0iY7LJ6Ode5
	y3DmIuReTv0uIi3tJ8fnxBwHbesbCsdSLkH5u4JL1062L2zqmakqviZ1HqvZ6cCnYnZjc4+H56Y3U
	59WlRVKYOLyZ+aEQw7bgFVKaZuEzkcW14gRWxFIjnVSQ1BYn2KQRmXK2m45/PDDDdinp7H6u7Z7s5
	gdmcdcWqzKmuZ5cGfTUjy/vWBXsLY9BYhivQ==;
Received: from [179.105.94.163] (helo=[10.0.0.1])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <mcanal@igalia.com>)
	id 1xZraJ-00000002TiJ-3BgS;
	Sat, 05 Dec 2026 16:22:00 +0100
From: =?utf-8?q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>
Date: Sat, 05 Dec 2026 12:21:44 -0300
Subject: [PATCH v2 2/2] dt-bindings: gpu: v3d: Remove BCM7268 and BCM7278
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
Message-Id: <20261205-v3d-remove-33-41-v2-2-b87873c45c88@igalia.com>
References: <20261205-v3d-remove-33-41-v2-0-b87873c45c88@igalia.com>
In-Reply-To: <20261205-v3d-remove-33-41-v2-0-b87873c45c88@igalia.com>
To: Iago Toral <itoral@igalia.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Melissa Wen <mwen@igalia.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Nicolas Saenz Julienne <nsaenz@kernel.org>
Cc: kernel-dev@igalia.com, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, 
 =?utf-8?q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4091; i=mcanal@igalia.com;
 h=from:subject:message-id; bh=svVN1JR9tsqb7K9tR5Uu+IiY0zv5VZfRnSbl7OArnXk=;
 b=owEBbQGS/pANAwAKAT/zDop2iPqqAcsmYgBrFCwLzo+QT5B3hhfsqCe+PwdJ0miUgaT43v6J+
 J/oDNILMBGJATMEAAEKAB0WIQT45F19ARZ3Bymmd9E/8w6Kdoj6qgUCaxQsCwAKCRA/8w6Kdoj6
 qkucB/9re9Q++KvWJJ+j7lX7LrAIPnldbLfo/PpMYZBR4oYDy/fdoN/6iiv3FRzs4g/VRElibyl
 H4aajW0Nmf1XXxfmVMx9HKpS+Kh3YmWG82CWbc+bxU8/Jr2tGyhQy0oRrkTHpoFMzarUZ2+YrYz
 BHift8wiigMyd392GqAYnaxE8l5/kjyc3i0Pya53JLc9P7WqA0p6pbmLqzbPZ9XA2AwoAtGGohC
 dWis/HsflYJqNRp16+we2R1/hrj8p/2jXpoY4GckiH/8q3iLb8vrhBhBgRdguPeXHvFOW329JCi
 lix22u7dub8OgltOb/Sce8i+Vl95rgpzIooHIYngyJU1FjlF
X-Developer-Key: i=mcanal@igalia.com; a=openpgp;
 fpr=F8E45D7D0116770729A677D13FF30E8A7688FAAA

V3D 3.3 (BCM7268) and V3D 4.1 (BCM7278) have no in-tree or out-of-tree
device tree users and are no longer supported by the V3D driver. Remove
their compatibles.

The remaining SoCs, BCM2711 and BCM2712, reset V3D through the reset
controller, as they don't have bridge registers, so make "resets" required.
As their register lists only differ by the SMS region, describe them once
and constrain the number of entries per compatible.

Signed-off-by: Maíra Canal <mcanal@igalia.com>
---
 .../devicetree/bindings/gpu/brcm,bcm-v3d.yaml      | 87 ++++++----------------
 1 file changed, 24 insertions(+), 63 deletions(-)

diff --git a/Documentation/devicetree/bindings/gpu/brcm,bcm-v3d.yaml b/Documentation/devicetree/bindings/gpu/brcm,bcm-v3d.yaml
index 43c6d2d72456..9138c7d8d027 100644
--- a/Documentation/devicetree/bindings/gpu/brcm,bcm-v3d.yaml
+++ b/Documentation/devicetree/bindings/gpu/brcm,bcm-v3d.yaml
@@ -18,16 +18,20 @@ properties:
     enum:
       - brcm,2711-v3d
       - brcm,2712-v3d
-      - brcm,7268-v3d
-      - brcm,7278-v3d
 
   reg:
+    items:
+      - description: hub register
+      - description: core0 register
+      - description: SMS state manager register
     minItems: 2
-    maxItems: 4
 
   reg-names:
+    items:
+      - const: hub
+      - const: core0
+      - const: sms
     minItems: 2
-    maxItems: 4
 
   interrupts:
     items:
@@ -49,6 +53,7 @@ required:
   - reg
   - reg-names
   - interrupts
+  - resets
 
 allOf:
   - if:
@@ -59,13 +64,9 @@ allOf:
     then:
       properties:
         reg:
-          items:
-            - description: hub register
-            - description: core0 register
+          maxItems: 2
         reg-names:
-          items:
-            - const: hub
-            - const: core0
+          maxItems: 2
   - if:
       properties:
         compatible:
@@ -74,65 +75,25 @@ allOf:
     then:
       properties:
         reg:
-          items:
-            - description: hub register
-            - description: core0 register
-            - description: SMS state manager register
+          minItems: 3
         reg-names:
-          items:
-            - const: hub
-            - const: core0
-            - const: sms
-  - if:
-      properties:
-        compatible:
-          contains:
-            const: brcm,7268-v3d
-    then:
-      properties:
-        reg:
-          items:
-            - description: hub register
-            - description: core0 register
-            - description: GCA cache controller register
-            - description: bridge register
-        reg-names:
-          items:
-            - const: hub
-            - const: core0
-            - const: gca
-            - const: bridge
-  - if:
-      properties:
-        compatible:
-          contains:
-            const: brcm,7278-v3d
-    then:
-      properties:
-        reg:
-          items:
-            - description: hub register
-            - description: core0 register
-            - description: bridge register
-        reg-names:
-          items:
-            - const: hub
-            - const: core0
-            - const: bridge
+          minItems: 3
 
 additionalProperties: false
 
 examples:
   - |
-    gpu@f1200000 {
-      compatible = "brcm,7268-v3d";
-      reg = <0xf1200000 0x4000>,
-            <0xf1208000 0x4000>,
-            <0xf1204100 0x100>,
-            <0xf1204000 0x100>;
-      reg-names = "hub", "core0", "gca", "bridge";
-      interrupts = <0 78 4>,
-                   <0 77 4>;
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/soc/bcm2835-pm.h>
+
+    gpu@7ec00000 {
+      compatible = "brcm,2711-v3d";
+      reg = <0x7ec00000 0x4000>,
+            <0x7ec04000 0x4000>;
+      reg-names = "hub", "core0";
+      interrupts = <GIC_SPI 74 IRQ_TYPE_LEVEL_HIGH>;
+      power-domains = <&pm BCM2835_POWER_DOMAIN_GRAFX_V3D>;
+      resets = <&pm BCM2835_RESET_V3D>;
     };
 
 ...

-- 
2.56.1

