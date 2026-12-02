Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206048;
	b=fN7okmp9W/vJu5zqVKPNbQqFoZQ+ozcAmCZCdXOsbZm78ayKfKO7B26+Cw1vc+mQE//9
	 pKmc+VSMFvkCGQd4TxdoidWu41xpu9CcL+kjFn7mf48YH1ENWyCf9eY2xli4NlNgVmnWx
	 E3abn3loYmJO89Y6OK/T1IONhp1AiXyOSa6s0XW+yMg5S2G0KyWfgU/vC070h3VE2/kJG
	 3hiRmbdUQV2QKHUEMpeilx5+u2fojaH8j8rq+dvtEpg3/Fd7WIJrxe+g6j1FZzkvq8zsx
	 E3LPqP8WBgwd9M0xouaLHYRX2rudzw5QBVMABGK8BL4BnVvl5GyRtnVVc4J/c75A6pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xnIclJCg1dODuaL5Rb9LtavMvY/G7TkpSjjLxXARS/8=;
	b=EGWCc92PD/ckMyHCp7MtSbpyUIrYzCJjTkdcvUyBPcPCcWt/wqrSw+NyecKyNZ4LE6zj
	 TICkM76Zhf3JbWyvzdnB9LS6MewZy3CPXuEOuu15XBbJqNdlwKXGeuBbdMyk73LcU4de/
	 69eI0x526q8S6J0CHPDPXE4rUOb30ynO+7Upwc2neB+n88hfh1yjJLswBABPxKNSCXPPO
	 rfekx12/lrEqexyQVEcvzLIo6uMHbNSmmE/rbopNxQgbxDe2xwUFiFrrB7g4MKBJdB+4b
	 LbAHbWDl2dU/6isG44nyWZwupys3JX1P8Igq4sw9S7+gSop7i73sSXxTZlVtzeY7qtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zGEFdZvH;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3244C606A684
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:07:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3244C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zGEFdZvH
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso5984897f8f.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:07:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206047; x=1796810847; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xnIclJCg1dODuaL5Rb9LtavMvY/G7TkpSjjLxXARS/8=;
        b=zGEFdZvHMg6H1PA0VzzOXfkUpImmBlHqyOQ/lzstSd89QK+tojy2wa5gpw3P5Q6Ghl
         Kxe/PJOlAqjKVpDJUJPXDA8HxIVNgFZJ/1STyDfJRdY8DoomXfT4l3znc49moLDhGnw+
         vkC9skOpI3GvKIS4MLp+7ouQYdffZ24xfWexjCrCoZBKOX+yaId61h1mgl2y2Vg8JJID
         Lf+kkUfMDGi6XxOP5SfVW72tjAhnpdXx3iINggLMZwiWiFHu6jG+RgM3ENkkpNacYgEp
         u4ff9U2ZpHUCtKpY5BdegH82wzfAc+AIyaSgnW3/KDCN7Sdy9ehl5zZpepJT/xT+y9Qj
         uURw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206047; x=1796810847;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xnIclJCg1dODuaL5Rb9LtavMvY/G7TkpSjjLxXARS/8=;
        b=efUlA3h0mJtMlfx1SPDQer9scEeBdtNjkI8O8U5q2diKHVuFde+iFW1so/emp5HKbK
         lTfk0umHW1Zm9afLCp+BYF3ecE3AttQbc6M8wxVq0FB2trpR50LB/fpF1MYWjcWWZDmK
         R/CS+WYuuf/UdYGdIWjqQghCcbfw+7hokudvw1j4OgivUAam+qjT7aQgmQmTKWZP4xFW
         EOEG8A8FfmqrQSmkp4rlZYowi1ztbBea5P7zQKsq1cHuJgHmOIC/D09iYQVMCtZhLVJy
         MPpi+vSArgnkW56/Efx7Wf1bBN7LsKxpvYXlhLIKuFPUiJoeYwfLnZ1Rbyb4M1vTO7on
         q2wg==
X-Forwarded-Encrypted: i=1; AL+hErE2x2wVNhQ94Z7Qic5WzdI204r5V6HxfJJoyzQcXSHIUZN4iK6tUedjnLjjwkl8Si+xjTL3F9RJVExy@vger.kernel.org
X-Gm-Message-State: APuU4Z+1UewfhfVR+vX7RwA1dXls6X/plHPVrrnQ+gZr+kizomTLqTy8
	MgDHK01H53QQ6WH6b1DNjANb6O0p9aee6KBQ/L1O1vA45jGexU+BnEJp
X-Gm-Gg: AZFdTZczLRaxK5leJi7zm1Jqy9odHtdAsXg4eKECFUDCm3TU69FexJEth2XUNfTHTrF
	vPEN9k/+PnyDRAW5+EchtDNCQmnZamCawaGn4dVzJUdKRHN59q8xQvUbFbWLBG/HJKor4/VqOGO
	Y529ScCy2n9KumPtyqtKXQOnBoWwcBv8i21EDHeRSk9MleCi1ra4t2GfgnD3AqKnDlbory64oXq
	pPHIJ7JdfIMsWXjb++c+ZGX4MMtzKjfVBVkOotpKm9hp1mSZr3N6JIYz3Pwig0JBO0Qc5oXfxf9
	tijlyG0db3cmEno9s44ES0FNE0/LA5diA+d8MvZo23LAKmrTS808LDMtbfebBHkADoiW/7Tiigt
	DCxTFxjcikOQCr37UfsDLurqET77DaOvcvLM3vfPzKoPn4BIjHnyJejNRTNoznFN8xjD5EzyerA
	PTBbLLJ+udAwjhUSeoum/YRMbm1S2exM9OHi3QDWoFwgafTvIB9B/CiLgLm9tyW+mlT8KUvYsvs
	2b47yqMdSuZzKK4YTJ/x1ky5xnGLpcJsikGb9OrlwLkMd3pvkle+S2rjDoE2PP+/vP+D0KsqP7z
	iWdt6gnTv3Fejze7HtUgyozsHiU1eFjjzUZJ0zL0iiQZe3uHk06080QlCd5eGYtoTWY=
X-Received: by 2002:a5d:5f92:0:b0:498:364d:7509 with SMTP id ffacd0b85a97d-4aa590a4fd2mr88592864f8f.24.1796206046574;
        Wed, 02 Dec 2026 02:07:26 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:25 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexey Romanov <romanov.alexey2000@gmail.com>,
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v15 02/35] dt-bindings: crypto: amlogic,gxl-crypto: support new SoC's
Date: Wed,  2 Dec 2026 11:06:41 +0100
Message-ID: <20261202100714.115460-3-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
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

From: Alexey Romanov <romanov.alexey2000@gmail.com>

Now crypto module available at G12A/G12B/S4/A1/SM1/AXG.

1. Add new compatibles:
  - amlogic,g12a-crypto
  - amlogic,axg-crypto
  - amlogic,a1-crypto
  - amlogic,s4-crypto (uses a1-crypto as fallback)

Difference between this compatibles:
 * Different registers offset and the number of setup descriptors.
 * GXL doesn't support hashing like the others.
 * G12A/B and A1/S4 crypto HW don't support 192 AES key.
 * GXL, G12A/B and AXG require a reverse IV key before processing.

2. Add power-domains in schema, which is required only for A1.
This is specific vendor design: in old SoC's power domain for
crypto HW was not configurable, but in A1-series it is configurable.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 .../bindings/crypto/amlogic,gxl-crypto.yaml   | 24 +++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml b/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml
index fdc39797a2a9..106a9d1fed69 100644
--- a/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml
+++ b/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml
@@ -11,8 +11,16 @@ maintainers:
 
 properties:
   compatible:
-    items:
-      - const: amlogic,gxl-crypto
+    oneOf:
+      - items:
+          - enum:
+              - amlogic,s4-crypto
+          - const: amlogic,a1-crypto
+      - enum:
+          - amlogic,gxl-crypto
+          - amlogic,axg-crypto
+          - amlogic,g12a-crypto
+          - amlogic,a1-crypto
 
   reg:
     maxItems: 1
@@ -24,12 +32,24 @@ properties:
   clocks:
     maxItems: 1
 
+  power-domains:
+    maxItems: 1
+
 required:
   - compatible
   - reg
   - interrupts
   - clocks
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          const: amlogic,a1-crypto
+    then:
+      required:
+        - power-domains
+
 additionalProperties: false
 
 examples:
-- 
2.47.3

