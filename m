Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797057693;
	b=UwwU8Z6QIhMgQs+VnrLmCpVvHL4iCsIHTWtkOfIR5dPiWUbcyHHjfMMhvAXGaMXStgmo
	 ocS7clGmo4i0CiBi1Y2PLhbwJWLSsGxAxrV+dwIrvVL6NbsVw8zeY+ZgS7hhkdb+vhMkK
	 sqzeIdB/hwW7oLeyFYcxGCOfVavehvbTrNfOXoSZyPa++pvrUiUqMxNLUJTEpASua8NjD
	 onA+8mVdg5/D/ipnfrvx9+/8F1gY5H1ema96AcQ9M2TCsk7dkvJkjqjcEfj06jj26gzcW
	 wuU/hJr8THJlpLG3j0m8jhX8u48xbOu4m6wbKKU0iVLJEdpmqcinOBeuV3YvYxyf0Bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057693;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XhZ79SM4w5DrLotA+TsdHk+gkEAvz73SmQNOtqS9zbo=;
	b=ENzWqQCMaiR2Rb4qpW85tGYJEi4SVMfDn46WGiaReoM/GdXXNhBTk1AVX1HZR/Z6Gdzc
	 HsSVVSD04+tT3yJPzEFDweN8PyYN588MZn7bTRurgdW0zT4h6FOoYcBMhMWKeio8tjJHz
	 DF86F3elBcKofZNflD6A6d3Usnld1BNpgLeMTqoY6UiVOKIx48l2Si63uSsyVbgx6Hg3b
	 QK96+AMb01YuvRJbLmWUfPl94UM9KNU35RoACtC8JJjJ3N9z2CviSmYS1eJxrbI0iqjZ3
	 Bfu/pXuY/YuM90C0Q4yh6sWzomt534r6saSx5Qmta/Z8UeGSO2wggHoqFefO3q7O9Kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CB2eFvts;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5200F606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 06:41:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CB2eFvts
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797057692;
	b=ld5Uy9J36+YKdFXA3t5a2L0c1omRE/KOY3V4yY3TgsiMH+i0LV+SwRH92YHlatV56HHx
	 hnttqmAhbzELTA3ZiScFsBcs83Bq3WbbOIwxjcDmYLDw27O1dEmq0CYMxTgpMYsm4Pf2z
	 +cULWJPtCI1bLfbZ/rPh/QY57IL1lQWpmKN1zgEJSbYZ5UgAsr1p6ztP0PVPUbwovkshU
	 xvnTyHc2035bs5/d2s0ZQS4NHgmBSe2Sj10m9qS2ikk8rcP1Hs6xoFNB57vmfNcjzeORR
	 J7sl0JlzmwUsCmBDv16ETntT34EBJAJ7GEdjJksHuBvm/TrBRC/VNQPC+DG878o9/nA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797057692;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XhZ79SM4w5DrLotA+TsdHk+gkEAvz73SmQNOtqS9zbo=;
	b=xhkg0joWKVWNkvz643x5pKGM2u4RuVZTg9mfk0uOxwb+zBeWaU11aDDeCLhBe7tpluFJ
	 XIF/K/PIvpZcfoM6oAIyZHs0FM2Mqjf2llixm097DmNyy2BQy5rQVnnb7H6nWnJlxCrbS
	 JLoSINIE6/VSqBKjeOILhlsIrYayeTutS56W6odsbSNFxitrE6DqtRXWdIU4Fviyg+bRw
	 fnkRvBUBRRlX8pr01rDLhc17N7WBZxTqco/4Ser57wB0Pjrzc7h5YX6kO/dN6cQ1AgV8b
	 5Q9+MyEwnz4L/eYv/MNqPUs05q1u93DUs9MakOSTsLB16P+RzPBQCMdB2Qx1djWTJgg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1DA0A1F01562;
	Sat, 12 Dec 2026 06:41:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797057692;
	bh=XhZ79SM4w5DrLotA+TsdHk+gkEAvz73SmQNOtqS9zbo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CB2eFvts7Rultu8rUOehoWUq/arWR8pdXqCXPzLYkREqMUH4CoEBNF2X53QWZyZPs
	 9s5KL5vuutzwf6Y358qHrc5PczwpFTBNXCg1Dj0H7EV0i/ILE75J3MXOdF54UIN2tK
	 ChlLC487/wmMeWiQWtd4O56rczgEfg2Ig0/jQQS7TZAPVCVbhPZbzRF5vD2GU+8sfG
	 zCv+G4o3dcq7psyNFmewCBhNXRKCc4HscIS/Az2iswc9kGbsnyu2hKA0HMB1ZsV/2p
	 u6W8l7JOU+hLMaZeejV+a9L4wc8NJlMBYB+tJJbAOnE4k/jV0t6ls/NzELjNRNiZKd
	 xTvbi98iEmMVQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9C29252CE4;
	Sat, 12 Dec 2026 06:41:31 +0000 (UTC)
From: Shashwath via B4 Relay <devnull+shashwath.manjunath.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 22:41:27 -0800
Subject: [PATCH 2/2] dt-bindings: interrupt-controller: Add Apple AIC1
 binding and Makefile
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
Message-Id: <20261211-b4-n94ap-dts-v1-2-cba70d523765@gmail.com>
References: <20261211-b4-n94ap-dts-v1-0-cba70d523765@gmail.com>
In-Reply-To: <20261211-b4-n94ap-dts-v1-0-cba70d523765@gmail.com>
To: conor+dt@kernel.org, robh@kernel.org, krzk+dt@kernel.org
Cc: Shashwath <shashwath.manjunath@gmail.com>, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797057690; l=2628;
 i=shashwath.manjunath@gmail.com; s=20261212; h=from:subject:message-id;
 bh=4c+Vt81AGpSgDmnWJ7nUBFKgAOoMD2AkVvVcsu3ZEyM=;
 b=f5geoFd48vsmeoASNg9bWJb1jKnU7hLSpn64CnoFJk1yxisivIwq0sGggcTDjdTiRo2T796Bp
 UId8VgF8LxEBSVBzc0o/dyLZtqWTQVzRYYxZcmWxlCwNXpGfGC2A7nm
X-Developer-Key: i=shashwath.manjunath@gmail.com; a=ed25519;
 pk=OqQm/YEIYLuONoRtwHHf3VSE6Jg4wn21ww0OWzg6Wgg=
X-Endpoint-Received: by B4 Relay for shashwath.manjunath@gmail.com/20261212
 with auth_id=1852
X-Original-From: Shashwath <shashwath.manjunath@gmail.com>
Reply-To: shashwath.manjunath@gmail.com
Content-Transfer-Encoding: 7bit

From: Shashwath <shashwath.manjunath@gmail.com>

Signed-off-by: Shashwath <shashwath.manjunath@gmail.com>
---
 .../bindings/interrupt-controller/apple,aic1.yaml  | 67 ++++++++++++++++++++++
 arch/arm/boot/dts/apple/Makefile                   |  1 +
 2 files changed, 68 insertions(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/apple,aic1.yaml b/Documentation/devicetree/bindings/interrupt-controller/apple,aic1.yaml
new file mode 100644
index 000000000..12bd136f9
--- /dev/null
+++ b/Documentation/devicetree/bindings/interrupt-controller/apple,aic1.yaml
@@ -0,0 +1,67 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interrupt-controller/apple,aic1.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple Interrupt Controller revision 1 (aic,1)
+
+description: |
+  The first-generation Apple Interrupt Controller used on 32-bit S5L SoCs
+  (Apple A4 through A6X).  Found at 0x3f200000 on S5L894x (iPad mini 1 /
+  P105AP).
+
+  On aic,1 (P105 lab): per-CPU EVENT is at offset 0x5004 + (cpu << 7);
+  the shared 0x2004 view stays idle.  EVENT words are type<<16|num with
+  HW type=1.  Do not clock-gate PMGR id 0x4D while AIC must remain live.
+
+maintainers:
+  - Apple S5L Linux port <noreply@localhost>
+
+properties:
+  compatible:
+    oneOf:
+      - const: aic,1
+      - items:
+          - const: apple,aic1
+          - const: aic,1
+
+  reg:
+    maxItems: 1
+
+  interrupt-controller: true
+
+  "#interrupt-cells":
+    const: 1
+    description: Single cell is the hardware IRQ index.
+
+  apple,main-cpus:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description: Number of CPU targets wired to the controller.
+
+  use-ldrex:
+    type: boolean
+    description: Present in Apple ADT; driver may use LDREX/STREX for masks.
+
+required:
+  - compatible
+  - reg
+  - interrupt-controller
+  - "#interrupt-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    soc {
+        #address-cells = <1>;
+        #size-cells = <1>;
+
+        aic: interrupt-controller@f200000 {
+            compatible = "aic,1";
+            reg = <0xf200000 0x10000>;
+            interrupt-controller;
+            #interrupt-cells = <1>;
+            apple,main-cpus = <2>;
+        };
+    };
diff --git a/arch/arm/boot/dts/apple/Makefile b/arch/arm/boot/dts/apple/Makefile
new file mode 100644
index 000000000..39958e03c
--- /dev/null
+++ b/arch/arm/boot/dts/apple/Makefile
@@ -0,0 +1 @@
+dtb-$(CONFIG_ARCH_APPLE_S5L) += s5l8940x-iphone4s.dtb

-- 
Git-157)


