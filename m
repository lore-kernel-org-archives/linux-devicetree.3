Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796705010;
	b=FdQgvRrhGLxxxh0d9zYS2i8AkqVUKCdTcSO4paOnsVOBXy20qCiVqik0SacuQXhqaby2
	 jUqcZJMEP4rxlKhjHGvH52KPnhTlXKXEKTeeNZk8Vz11PcrTeQ+HROZsf83C2ranKZw+z
	 ZlhKNMnlsQiG1iUYoSRm3OBWYo+Uqz7wlRkI0Wqmts0tDVxzqjh97WNwSXl8NnS2xMnJh
	 NI35UXG4GQuZeooGW+wSliNzk7r1qv7NKd548bFemkIRnCF/3pT6AS94lCnEdJs8OMFZg
	 42ttXVKTjvfX3lz0wbd6igYZgyo8leAD1BT0yXtoMfsvizg9jtvLwV/0dVfX+C+OBjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=XPOHhlvhkT42p98v4rMoKzdf0m7paOoqqxicQPupT9E=;
	b=vx8eJcEEnp/8gzsn4hWtgwz36PezDDRlmhAOccd8flE+JvhCUqLGwDPj1Q2z5SPCM2n6
	 4dAHh41aa/Q9Hn+pYBAc4aWbJ/0ku1pMSLCM6bPog5TnNeMLs3ugGFUeDTkfPwhklMFeI
	 vk1ZMpaEZkEFuDVJTcqpfho7Tvle7X9rigZl4/GTtEOlc6GZ8y1NJ2MTJPfot+I/jE1Z9
	 LSITCR56Sl8iBVKt5BG73tNMlZk8uc6gVAABBJz2zDj4vdOkDj172rX9LJMp73hLGT2hk
	 EbccaWou1mJzP/NimKw+ImlSmPiFD8Rn47aud6YcDFklLNiA/Li9NgCe5dRf/UElohw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QvdJUCvs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8ECA606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 04:43:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8ECA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QvdJUCvs
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso546280a12.2
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 20:43:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796705008; cv=none;
        d=google.com; s=arc-20260327;
        b=s87rnnsPGFpX5dpnMfopyj5O1i8YrGpNY3refrjXo6/GvJ6oQUxmtxJEPnLdFf9Y7h
         Aqx0JrPHCsPutZ93Ska3mzl13F5p6XsLq9aHgPE2aOVj7VkAGALfjBvp+FQo08wquy9Q
         0vdajsNp0Y42OaiSc8tC2XmvYPm8Jf8qJvzIfjmx9rw/cmQ2CPr3ZyLJ/vuq9Ot0WamH
         0tGPdIqApHmFcAf4Z+Xil/nSBgWw3/afuxXJAr1fxcqYQ1FBykaYbuXiLQ++6qTP2J4z
         ZEA0qh7pkueuWWBmiEV/PZdD6tsExaDaY78DMRV+G1NzND2TOKqTFDoUGjuTHF3nShgM
         rQxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=XPOHhlvhkT42p98v4rMoKzdf0m7paOoqqxicQPupT9E=;
        fh=3iCj1r01JgoTQNYmUqO4K0hKxt+gibysg9BFyaR107s=;
        b=CKDoQnJPSBpde8b/68DFsViKAB/QLeo90XaT1u+Lw1W9iqdT3E3MHr9hWolC1Muu4D
         Zo3sFZELcEMqUYjo1k3bPgoDG92kOGR4PrRdhvTPytpnzJf0nJkCOigDQxksL/fwCUaA
         USv9LwfADLDb4tekRzET3AD5mnd7Cty3bBPd8XgaPFr0RsXYbOqvFjdGiLlAyn7QGDCP
         SYoTfU3jn3K2gDlcBichLilZm13g8XO4GTrMgDp1y1ASTQuVuQxWUw6wp67lHS7taXIO
         0tcxmzuArVL35Ja32xyF3/m1BFQtqFgtnWpGTr6EisFnZSYKY19ng7bKR8Pw/OGo6A+S
         51zw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796705008; x=1797309808; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XPOHhlvhkT42p98v4rMoKzdf0m7paOoqqxicQPupT9E=;
        b=QvdJUCvs3fGfsgr5Lij4sArr8jVaaw8AsVH/g3LwrEpHIUwJ0uF8gPgnadGQN/oWRI
         YCPzbZr1RQ+Vc6WHbx4txxZ1yblMe9b9KpjSGeejC8/WunNkGSKqtlR4loKHTNFQMQ04
         ZhKp4cpSG1jdUHbn3AZq2RlHXHWE8aDvvXtgWw7DJ/vloZTYIc5rP7pdf9kgmpLqeFXO
         xJVeSfPOh4MRvYgHdNtP9MounJM2UCaKOdxH7vl1t7SZkPOHtLpXFR36zXWu20MAp0eq
         4pZHXPzVYStHJcuIJRLwNpQN6yuDifaXAM/MCI2xQFbc+4tYypPMLF5KM2kbbYWfBm/P
         9BRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796705008; x=1797309808;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XPOHhlvhkT42p98v4rMoKzdf0m7paOoqqxicQPupT9E=;
        b=yRlewy0OTJkcq+Dos4fPI/X2uTF1rK7Uh744kKJxZsaCZpNezLBqnL8Ky1lRNTvPRF
         R6MjY6nR37RzhzQLxRu2Pvp30E62qqkHfmegU4iEgC974G7S67vM216TQIYgt/7fgRkk
         MPIf9AhuFH8+/yjfUuh7NV2SGmB9u6E5hSbX3cvt09DOpmVmvPubwMeGDb+MrYk8dMnH
         S/CIN2m85dPOYKa7LQh0xdIhgrAa93BJcf6e6HseL2yf8O4QO1qAvMgXG9vc0xxVpNDr
         Y5RGnE3m7CojlmTbj3ixwwBCRRFfLaRXViCbabwn8+pTGbBMxoO9fddK8zO320631NdC
         VwPw==
X-Forwarded-Encrypted: i=1; AL+hErFn4Dr3z9pZn00uCg/ISdpiDR3ZnllDiWJSWojY0gNOF8t55WwMuSdJmzOhE8Wf9I6gqTS8eQkfms3o@vger.kernel.org
X-Gm-Message-State: AB4q+uGhfc4I9vPFcm+qpczdbnO066Ds8EvVYfD4ekpYtDPsJI58Zji6
	rHDsQolrIP3fS+HNtUcxuxl+51xaIGg5DDZmHA1YsQNoR2OKcVb+QKyuVq3QmAl55w0aghEwbbg
	yhgRilgnEnoc77PDFIu6e2Y5hw1poMWo=
X-Gm-Gg: AZFdTZf3XjwCsdaWmSiPF1/EGRT0TgtgTWj7NTA/1Tb2HJF2g7Lb2IJrSJyXsps7J94
	ktdbsOX3uT2lMFTCVm6TTU6bhre76N2wWBhgy0QukfIz9ciMcmfA2/c9jF5lqwKVdUQqOUcTS90
	jP/tftpR5TnoEvDszwIUd6Mv5We6nl6ZOtOiu2Af5f3dCgLLYK3hJKGq//WXWQDwdJkEtdFGsXm
	DoPFOgDh1+RLSn9bEFpooAytZVWwxcoq/iR23pNQhLLU+4xlILHElnV0bOharf8z2qC4c+yk0cX
	TVEIMKc+uif8eydXbGe/Kbg5OjR+smn7C9PAiIzqNmWlxq4fX8KBgjeKUmEP7ou6tim1YtwJoaB
	N2Eii5PindvhoKTc/EFPX768mwes3bs8uXoYUd8QQNl1TgQHpguGfIB2lZh5s3SCmYu/dQ9Lx6N
	JeB5iMaSb18kNf0Rmh4RzQMO30Y97n7GuNQltFJPinItn6N0apnWghhPig038fjtG8pN/ZDQ==
X-Received: by 2002:a05:6402:2350:b0:6ba:860b:b544 with SMTP id
 4fb4d7f45d1cf-6bcc1c156d3mr6689620a12.15.1796705008240; Mon, 07 Dec 2026
 20:43:28 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Herman Semenoff <germanaizek0@gmail.com>
Date: Tue, 8 Dec 2026 07:43:51 +0300
X-Gm-Features: Aa3M54o5f0tAL8AJTwrBNhjNv0yVzUJcfp9dmZ3wmium0Dk42RqIXgerUov_bBs
Message-ID: <CAMnMt5ZJLXV9SeE2v-SAreA2CFcKizh6RJ6_Km_jrW4YsJvNkw@mail.gmail.com>
Subject: [PATCH] dt-bindings: mtd: add MediaTek MT7620 NAND controller
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Herman Semenoff <GermanAizek@yandex.ru>
Subject: [PATCH] dt-bindings: mtd: add MediaTek MT7620 NAND controller

Add Devicetree schema binding for the MediaTek MT7620 SoC NAND Flash
Controller (NFC)

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 Documentation/devicetree/bindings/mtd/mediatek,mt7620-nfc.yaml | 64
+++++++++++++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644
Documentation/devicetree/bindings/mtd/mediatek,mt7620-nfc.yaml

diff --git a/Documentation/devicetree/bindings/mtd/mediatek,mt7620-nfc.yaml
b/Documentation/devicetree/bindings/mtd/mediatek,mt7620-nfc.yaml
new file mode 100644
index 000000000000..111111111111
--- /dev/null
+++ b/Documentation/devicetree/bindings/mtd/mediatek,mt7620-nfc.yaml
@@ -0,0 +1,64 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mtd/mediatek,mt7620-nfc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MediaTek MT7620 SoC NAND Flash Controller (NFC)
+
+maintainers:
+  - Sergio Paracuellos <sergio.paracuellos@gmail.com>
+
+description: |
+  The MediaTek MT7620 SoC includes an integrated NAND Flash Controller (NFC)
+  supporting 8-bit raw NAND flashes with 512-byte or 2048-byte pages and
+  hardware 1-bit/512B Hamming ECC.
+
+allOf:
+  - $ref: nand-controller.yaml#
+
+properties:
+  compatible:
+    const: mediatek,mt7620-nfc
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  clock-names:
+    const: nfc
+
+  resets:
+    maxItems: 1
+
+  reset-names:
+    const: nfc
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/mediatek,mtmips-sysc.h>
+
+    nand@810 {
+        compatible = "mediatek,mt7620-nfc";
+        reg = <0x810 0x54>;
+        clocks = <&sysc MT7620_CLK_PERIPH>;
+        clock-names = "nfc";
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        nand@0 {
+            reg = <0>;
+            nand-ecc-mode = "hw";
+            nand-ecc-algo = "hamming";
+        };
+    };
-- 
2.55.0
