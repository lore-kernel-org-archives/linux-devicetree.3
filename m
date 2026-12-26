Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798288747;
	b=pJjJK30SN3B8bCzC2CsjUjGpWyfAuIMBfhu6S9NKvJCAmpsN/wuronYqEMncibmEBJOT
	 KpVosVR7BB1T6JkLwuVe+acVYHbsssYzmOCTED9z1mR3iFBCYEcgf6c3YFZDJ7n+UNNgc
	 CEnGlC16qTvRhd/nfg8Bi8r9wXyJM5CX54mutzXfmC6r2xCMoFGyNOaAPMqeZhwgJ8ToJ
	 jvB+d73btC+jl2E0/rBtfRfIXwCjivmJ75cb9T3p5fQBcMOzjYG+wqEiAZ17a4e5NK8At
	 YUm2T78pw62hvDw1eBQ2enY/PXshTAOCTPOh0DPgjCHS4KPFM/1DDqfZI1f+U4xs2sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798288747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p7BySNGK/kvQYZlfEoHRO1Tmt9NzIpATdtbuaQXJngY=;
	b=c7GXG5EVqlb1aX2BVctSozy8WXWxe7UTLpQg4SpCecIjkoTanncaba7vy2+s2Q4BuJWt
	 6gXVwxP+Cxs0n+5bMd035BthCHKl0stnsHum93rgyLMPqeRxqMcTI+7TT91HOFVjVnQ3a
	 Ruw7qEgkaGhXMwkji9kspuQXowG4CHhvUg26XwvC4GXNNtKf6xGrFOryW6X7iYtxnvCR4
	 cOi+Jb4hInRG9EUwBq/6UafEjLA2Zo9S+WnOPrzfM21K5Zoz4oHpryVtsoZe/RYWISneF
	 BqKBPbB6nXIdaOJjjV4Fx5w0V55KIIbC7ifyj4t02KvpEuGWmn1AiNhSWFe9LjJvm5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h32gifU5;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C6D606A31A
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 12:39:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50C6D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h32gifU5
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1d1abd4ecfdso2236454c88.1
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 04:39:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798288745; x=1798893545; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p7BySNGK/kvQYZlfEoHRO1Tmt9NzIpATdtbuaQXJngY=;
        b=h32gifU5n9M6j1AyQQqLZq6c+u9XFzwuvxEjV93MUYb/Ge0SmZ6v/QGfVAq7Eaq1st
         2e0kMsyKgqpzlkWsfAibiDXNEEXaEYInHxMVCfyBmVUEXqr+ViTPTAtGd5y2R4lI1iG3
         +wpW15PLhVysO+HfZzVpfj54SW5/rkOm/LLGHztPU3SXYl90GAFiyw9QPLBdGOYOlhVd
         kOq/gQ0zOLUiXUEmEXBeFw6Kf97bLNoPOr17bRHAsJ8oXiG5VnrcbTMcYbGyooPpqSQR
         +hpmDDRW8pDdxOPADcp7oq/FTR0ltsn6snlym7gGG5DItjQcU1CBp0857wnrSdnWUpWX
         /JDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798288745; x=1798893545;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p7BySNGK/kvQYZlfEoHRO1Tmt9NzIpATdtbuaQXJngY=;
        b=EtekV3RYZ7ZbQoodEL8irbkSKllw2fyxzKyMGnQo4np8y5f6ucgcpETozI8QXZC3H0
         aYVii/RJ7Ll8VdkTGzC6rQYJ6ZFoFByxsOMEzSasIh8LVPVS2UK/meNFqvgm6aWWODmA
         7GuaI7Xb49s2B3BR0TfTQ3ThZGwLDyDplxtCGy2siScp6C/0D7p1UBnKjt2qP5SxAx1B
         Jxt030rU/O3LOaoPIgXGPn2A3CNUvS3TQWnpftegpNaqTip73iiBg70aDkyaNfGonsty
         wPnn9MKoI8byQtYLWY99SK0aIMC4w1Z/gqZNmmSGX2F4vH6ksJ/lUpE7GOLqBchxVP73
         b1eA==
X-Forwarded-Encrypted: i=1; AL+hErHyCP2AsteS7PWh0qjB83Lk7ErZK6tMzRx+yPmRiWt1Ewpgwt/EqjVexi9Ff1geC8vKFDJiL63AaGzj@vger.kernel.org
X-Gm-Message-State: AB4q+uH+d7CDU3cwpuOM7Hl6HXSkaCLKO+1aQNdMfQqHDw3+1apVXQQJ
	zfnsFbmMvAI8rsM5SDoQTv5H55hvO3v1nUngrSZQMdlFqtfhvaPuv7Nb
X-Gm-Gg: AZFdTZc+SN+zIbwLHI1YODKgOJAHemHNb3IRE6K9O7nJgAta1NYZSR2P2PLVze+UqVR
	Sao+TvuysV12tuUYvBijUUeMxRKAIrVDMifsHwYColCA1aY6uxPbrpo3G8tGXuS4ZRrJmyYAu3P
	VqgBmuL1iN7sq32oi5l7lPmR7xQuZOrumHsYM+MzAfB8yyMnXTlwDXKqI9qzvp7ViDCMua2T8C4
	2B2rsC7lx2iGQgj4Bv6CdPBDgWRe9pyn/NkGHYeH+dk7C19DbwEJqP+7GzXCe12F4Au/gsGZDQn
	peYdyNKcQQ5+OxDvLZfOwvlDSY52Z1Ul+xf/IwjOUSK9C0fZHO9c+DU7QipTTc+Q2l/iBCWYs4V
	i9jWGQVb1IdyZF4nu2u7RFzEsoab9qghRa0L//tR5nrdR8fFqGLqav1sQFD3j5g2W/r56kBcJgI
	GJvX21FlcnYS3ZuhkCDG1jnR9jMwfiWd5BgzRGbLSlOTWeygJ/Y32fdXqcq7bTq95SwbL7cB7HJ
	We/kXxvKT/spFCwubLJTRJuA7vqcmNsicmo/OwKPuMmCyUp4Oag0KRhuN79uGlFAHOyU+dEDKVi
	7QFzhJ8ZIC4RNiw1TdzmNyY92VXxXzoFYxKqteIq9L63WK+y/sqq2M0oPqkDVHp80phmqKkR8O8
	oJhi/19JfjyXOoPLP116GVasuGinueqmjkbk9eHdKmMxDPcXwE4sImTnT4Bygyh7rJdIq/7Nkg1
	fbtxhrG2IK0bcHjIqv78Bl9F0=
X-Received: by 2002:a05:7023:c9e2:10b0:189:d6bf:7eaa with SMTP id a92af1059eb24-1c9b6b6c44dmr11895013c88.16.1798288745106;
        Sat, 26 Dec 2026 04:39:05 -0800 (PST)
Received: from localhost.localdomain ([118.69.116.162])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm76772181c88.11.2026.12.26.04.39.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 04:39:04 -0800 (PST)
From: Adrian Nguyen <thenguyen1024@gmail.com>
To: Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Casey Connolly <casey.connolly@linaro.org>,
	Adrian Nguyen <thenguyen1024@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 1/2] dt-bindings: power: supply: Add Qualcomm SMB1351 charger
Date: Sat, 26 Dec 2026 19:38:25 +0700
Message-ID: <20261226123826.63923-2-thenguyen1024@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226123826.63923-1-thenguyen1024@gmail.com>
References: <20261226123826.63923-1-thenguyen1024@gmail.com>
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

The Qualcomm SMB1351 is a switch-mode battery charger with an I2C
interface. Some phones use it as a parallel charger next to the charger
in their PMIC: both take power from the same USB input and charge the
same battery. On the Vsmart Active 1 (SDM660, PM660) the SMB1351 is
powered from that input alone, so it does not respond on I2C while the
input is absent.

The SMB1350 has the same programming interface, and the two can be told
apart by their version register, so the SMB1350 gets its own compatible
with qcom,smb1351 as the fallback. The version register of the chip on
the Vsmart Active 1 identifies it as an SMB1350.

Document the chip with the battery it charges and its STAT output,
which it can drive as an interrupt line. On a parallel charger,
power-supplies refers to the PMIC charger whose USB input also powers
the SMB1351. The SMB1351 can also be the only charger of a board, with
no PMIC charger to refer to, so that property is optional.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Adrian Nguyen <thenguyen1024@gmail.com>
---

Notes:
    Changes in v4:
    - None.

    Changes in v3:
    - Drop the Assisted-by tag: since commit 1e035297ffda ("docs: remove
      Assisted-by references") the cover letter carries that information.

 .../bindings/power/supply/qcom,smb1351.yaml   | 69 +++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/supply/qcom,smb1351.yaml

diff --git a/Documentation/devicetree/bindings/power/supply/qcom,smb1351.yaml b/Documentation/devicetree/bindings/power/supply/qcom,smb1351.yaml
new file mode 100644
index 000000000000..468899c15fa2
--- /dev/null
+++ b/Documentation/devicetree/bindings/power/supply/qcom,smb1351.yaml
@@ -0,0 +1,69 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/power/supply/qcom,smb1351.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm SMB1351 battery charger
+
+maintainers:
+  - Adrian Nguyen <thenguyen1024@gmail.com>
+
+description:
+  The Qualcomm SMB1351 is a switch-mode single-cell battery charger with an
+  I2C interface. Some boards use it as a parallel charger next to the
+  charger in a PMIC, taking power from the same USB input and charging the
+  same battery. On some of them it is powered from that input only, so it
+  does not respond on I2C and loses its configuration while the input is
+  absent. The SMB1350 has the same programming interface, and the two can be
+  told apart by their version register.
+
+allOf:
+  - $ref: power-supply.yaml#
+
+properties:
+  compatible:
+    oneOf:
+      - const: qcom,smb1351
+      - items:
+          - const: qcom,smb1350
+          - const: qcom,smb1351
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    description:
+      The STAT output, which the chip can drive as an interrupt line.
+    maxItems: 1
+
+  power-supplies:
+    description:
+      The PMIC charger whose USB input (VBUS) also powers this charger, on
+      boards that use it as a parallel charger.
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - monitored-battery
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        charger@1d {
+            compatible = "qcom,smb1350", "qcom,smb1351";
+            reg = <0x1d>;
+            interrupts = <61 IRQ_TYPE_LEVEL_LOW>;
+
+            monitored-battery = <&battery>;
+            power-supplies = <&pm660_charger>;
+        };
+    };
-- 
2.43.0

