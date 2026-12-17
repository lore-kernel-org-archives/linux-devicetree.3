Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550333;
	b=MmN3L7IojhPprsgvAvh6GaV1Obok7TTcYr30KKUEVahcBGQEpyjihqGD10LlUwlXSjaQ
	 4NEx+mOA73ASE4yPH/iVC5W2v4ZAFo2yCbaT1/S76JecA6x4E3Tck44bNEtyq0bxEpX/o
	 wQ9HqLmOTPpLFrR+bbAgH/mhtssUH6ImtrKFxM/LqEznZibK7m8szG67uGdhPm2gsBEuF
	 Lvn5JLFTkCk2cC3tPxKx+rZkj1VoknU6gv7QAa9QswP/rWHJUz5D/XyvYBlR++D9y2cWT
	 Imdfn9nSoEuukBexmLWzNhGcirhAMT8wmCCpcOFgdx0fvgBJk+QS3H3p/Ei1LA7JxnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=9MP9csQuu9CaxsXiuvr+3YhC89jaPUCmpanYtjHpxfA=;
	b=os1XUPJcpw4eowVi6KBayuHx4J5IHA7esb9OkbQG/3Dcd/YfnuTQyqbkX1S/UmOlObwD
	 7xhj4bQjpUjUHoL/aiRenRReKLjBb10gXvavEk9BBntG44GYMf1zUW5oWO/oPtJa3xMaz
	 RHGux1CV+802P7hIRMw/8exn2mx79vC1yDGDKqJnCkcYvmG63i+2Z8ZWEODbtLClyHPPO
	 LesOnFzYvPdRuO64iLO1+5ASsbzcR/8xCErY0jYnNZAuVwnPqkYBPlHmA8k65l/U4Qor0
	 F1rZBDPqaYmlYOw0JhPoUORoisyPjVuE6nEzS10KO9GWhSihJL/hvU/KdWOiODRdN6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="Dv5s/JUq";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93B8E606A32C
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 23:32:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93B8E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Dv5s/JUq
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4eb1151b3easo954903f8f.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 15:32:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797550331; x=1798155131; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9MP9csQuu9CaxsXiuvr+3YhC89jaPUCmpanYtjHpxfA=;
        b=Dv5s/JUqMZUN+fA9NDBV6ouiuAE2OG7xXZ2bCnxp0E2sU314AtMGXW2EVfInZI1eEv
         eq2Cf2XAPh0OMR30mJ2pQUJsYHU1Xjy7HMzzYmnlT/jQtkH5/KrxyPAe145tMdP33aZ+
         c3cuprCk1zdelBNK2UBy1ROWO+0Hj53UWsa13n3UlMfM9RXZgUrTBO/KrNHC+ymnnrg2
         Krql19DDFLtTHrNwItPOFEOrUz4Lbm/IUnBikyM/WepFXSk272m2+XUJa3kPuoQEfxQJ
         4Kv3USZTfvgXrD4HUMraPay2JQK3bjY1XYgXPqsO4n5NNp+bR6ucDHRtO0VI7jv3Vluk
         0FYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550331; x=1798155131;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9MP9csQuu9CaxsXiuvr+3YhC89jaPUCmpanYtjHpxfA=;
        b=W+R62I1zNeHg5FDK2lU9qLKqLARxAuXkvMNK7wPqMSNfhL2UsuIt0qsiNFb5Agq5SU
         yZYMPuuJHTJv6lNJcsCjIkG4d/HTLRDYU9+fh42Zq2YPrOp1VVpjrvAPVHH7m9As7Mx/
         fAjAXsR5M4vn+u5i5+QkCn6JKUMUl7HQW/SWS0APqxqUgx5oHsoawN9pNdV7hfcktdEi
         r/JNBcdoEKLlVNp6yogCLEqup/b6dDi7mccZGjkFgLwNYGaCLBpji/rLYwMpxsLwl5cX
         MI04JVxuJU78sAFSsQfN9OG3xzOXySx0rQZDIGKYFKM7Z5AIdNQVUCLSQ9ijihKh0Glk
         pf/g==
X-Forwarded-Encrypted: i=1; AL+hErEo5uItU/qnc/iqWBuoTaOT+N2+wy1uyQTJpzH1LkDeAH2W5K/VnhScTwYe0WIQoYc5gXZOzBOx9Lkz@vger.kernel.org
X-Gm-Message-State: AB4q+uGERh2RMGwpIlUIYo2a/VVbeMlVynlk8sIIA2Ch2/VreyWYLsIn
	qWCNTMA/V7GdWsXV2+pa4/nw+MMAr3H+XlWDgXSIrmzfMcyAy5up3WhsIcfa+gfTZsXViIxSgcZ
	bnZ8bW7I=
X-Gm-Gg: AZFdTZePRHRED4UEkzQj81fBLXWSNzAucu09EMuz6c5zsp3ngwXsKxb4dw5LdPS12bs
	jcVce4KCWrPHjGfX3/PAktSd0g/2CUuJ0uLaQ7R/WGWWbaCLFzZgmUHpUwzMWWEecAD5Xk7/tUm
	DTcv7PXevnb5G20YxyEF8ELm2W2AyqJ68RGc0XccvXU2rpFO6ZDgj5ngUFmsbDfqnGFZVw+L3A2
	TuMvz2SQiNXy7Kz+UG7jDlwPz6RTv2n6HJTTXwMspoECKUoGJZtdsK9h0SrGG62ZTwGHenAAOV0
	aKCewnQB+trcgl5wM9/eQbjxU61WM/XUJU8HqCrQnMzc47u9t3Dkpx1RTK9dQrrymN15XD5hrqb
	lQqXI7yNMpO3ZCWHE5WQ+Kskr+d0jK/3iM+NthrGdMfV8YPWydvYivLCOCrKeU/9Jh/nXHoVz3L
	bHYCneLsN58DzqN97cWKJJMxJmb5J6taHgGvJC8UdvS4BiYvP/9/dNYZDe0+tMWpW7Su0O7J2P6
	45t5J+yZP+1dAYJo41jY8+uCeH09R22IWk36tWJnkiqf6NXYw0hqHsgFC6pPt6uOa5qsACD+R15
	egavs2BOGBSrDueGJWOyJNZy9Y4PgGc0N6pcy5lVUkWBT4XkfESFjRml28u11+ZjDDLIWJO2syR
	u8A==
X-Received: by 2002:a5d:5d86:0:b0:4a8:647c:f963 with SMTP id ffacd0b85a97d-4ec1efbf6e7mr6681927f8f.51.1797550330943;
        Thu, 17 Dec 2026 15:32:10 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm16111036f8f.40.2026.12.17.15.32.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 15:32:10 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Thu, 17 Dec 2026 23:31:58 +0000
Subject: [PATCH v2 1/2] dt-bindings: interrupt-controller: Add MT8196 SMMU
 wrapper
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
Message-Id: <20261217-mt8196-smmu-wrapper-v2-1-d96223b83c43@baylibre.com>
References: <20261217-mt8196-smmu-wrapper-v2-0-d96223b83c43@baylibre.com>
In-Reply-To: <20261217-mt8196-smmu-wrapper-v2-0-d96223b83c43@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 Alexandre Mergnat <amergnat@baylibre.com>
X-Mailer: b4 0.16.0

On MT8196, a MediaTek wrapper holds the integration settings of the
multimedia SMMUv3 and merges its interrupts into one GIC line.

Describe it as an interrupt controller, in its own node next to
the SMMU.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Alexandre Mergnat <amergnat@baylibre.com>
---
 .../mediatek,mt8196-smmu-wp.yaml                   | 70 ++++++++++++++++++++++
 1 file changed, 70 insertions(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/mediatek,mt8196-smmu-wp.yaml b/Documentation/devicetree/bindings/interrupt-controller/mediatek,mt8196-smmu-wp.yaml
new file mode 100644
index 000000000000..b841d9d0e3fc
--- /dev/null
+++ b/Documentation/devicetree/bindings/interrupt-controller/mediatek,mt8196-smmu-wp.yaml
@@ -0,0 +1,70 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interrupt-controller/mediatek,mt8196-smmu-wp.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MediaTek MT8196 SMMU Wrapper Interrupt Controller
+
+maintainers:
+  - Alexandre Mergnat <amergnat@baylibre.com>
+
+description:
+  The multimedia SMMUv3 of MT8196 is integrated with a wrapper block that
+  collects the interrupt outputs of the SMMU into a single interrupt line.
+  The wrapper latches each SMMU interrupt and keeps that line asserted
+  until the latched interrupts are acknowledged in the wrapper. The
+  wrapper also holds integration settings of the SMMU, such as clock
+  gating and system level cache attributes.
+
+properties:
+  compatible:
+    const: mediatek,mt8196-mm-smmu-wp
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  interrupt-controller: true
+
+  '#interrupt-cells':
+    const: 1
+    description: |
+      The SMMU interrupt source:
+        0 - Global error
+        1 - CMD_SYNC complete
+        2 - Event queue not empty
+        3 - PRI queue not empty
+        4 - Performance monitor
+        5 - RAS critical error
+        6 - RAS error recovery
+        7 - RAS fault handling
+
+  power-domains:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - interrupt-controller
+  - '#interrupt-cells'
+  - power-domains
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/mediatek,mt8196-power.h>
+
+    interrupt-controller@309e0000 {
+        compatible = "mediatek,mt8196-mm-smmu-wp";
+        reg = <0x309e0000 0x1000>;
+        interrupts = <GIC_SPI 477 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-controller;
+        #interrupt-cells = <1>;
+        power-domains = <&hfrpsys_hwv MT8196_POWER_DOMAIN_MM_INFRA1>;
+    };

-- 
2.43.0

