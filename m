Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607260;
	b=etEHQboL+NPKSvb8k/Vz1mG1asHYU+9L5j+yXYUfNUfb37BpvrGS0vLgFWTu/zO93WrK
	 WFGpUW/oFSer/+OrYdh+r3TKRiDWC0m2zbsScvjy7FD35n7eFpDPtbYaVt2AYe7m1mFPc
	 8COdGaaR4AnTzNAnIbbPEWm+WgIqYm1zZNpR/UAEbCekhPVspo66M6WuG2HrDSGqzslFP
	 aGIqzKAh5yJIIVvHZX/jBOLXi7i8euUVjWFHQrCPR9nn7OJEfq7T7dBkFy3IBuredXuiW
	 /ElYXQ1e74xme5FQta16+lNoBnAGIZUE1k728AGZfoI4JABQxSDn7LeTilKNFJELJEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X8bwmSuk+nAEODK0KtpML16rvnocoZ0ZBjGxD8bys9E=;
	b=lz4z7H4JurzSOkGUU9H7NQfGGboD3b5ImArejFmVZCYNV/TAoEQdABScb+yIOwnwoM/+
	 Y01RGTR9rnd1jXx572tvSsrK1+sqYiWLU6A0157m0X18xjHHDSd7xkEIm/TeN6vFJ5ilE
	 27aqPEeEYiogfV5o/HmFXLRR24YZSJTHOOBj/ZdSzyGrcDp9Jh81r/JVChQUNr7+K5sDR
	 MJbrq1nqcvehFRwgB0HNCNqpmAoeE3kxnd6AAq1TmuPgMT8A5MvgtDoFaybjDjOYnScV0
	 r8baI+P4+t8bHR8zh4q2czXNz44ogrVTCzE8hZbcSh5Xl5sNlBY+rLLSxBNYMz+Vi5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGZjXdEn;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77DA1606A692
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77DA1606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGZjXdEn
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f49f3fe7fbso11504405ad.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607249; x=1798212049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X8bwmSuk+nAEODK0KtpML16rvnocoZ0ZBjGxD8bys9E=;
        b=GGZjXdEnwqcUU0vOFHGXj7dR8wSEjx37/8UygoCFAAleeWdaYN69m2Wn5tQDH34KXS
         w+ypuyRswZqhBewdPgEQwg0i6XfXfpWEdzdfdf/NSppwsCxFqLHhp9o7pW92t5zq9vnC
         tMhooq/JvjzB4X6WtBAuOe8VeAyiAgPfat/l5eP3up/p/qXLLZC6hkhntuwQzajIe3Qh
         7ZxkSXeP+5d8CrujpFJYRNeVr7leWqWSWLsjPvPbl3EiyK/ustsQ52+osH9zhDBCmdhW
         z8ytZD/Leaf5Rqafoc/ZbF5gLEpHNy/sS4tqwCSugGPElAVC/Sdbjjs0K3FVXM6Q0Uzf
         W81A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607249; x=1798212049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X8bwmSuk+nAEODK0KtpML16rvnocoZ0ZBjGxD8bys9E=;
        b=GDfnwVXS2qFpKIP6w6TkRz7llNA9kgpgVwLFanio7a7yvaU6NOuwNiQUPskhMF7zCJ
         j03oYBPl99J0DkMHNH/K57LcCeGVJ3kBnhrqc0UNLrs2HbUJPHfb4sCzspaSyMnMjzbi
         yrazTFT4agyzJmEsfOn+GSQ1OyL8emWs7+8SleMaE2JcrCHShM6CL3yYsRzbFrMj9mNB
         F4Ghsy44bcPaB4ZmwdPw/VgDG1Rb0pt8iLQyoe+Da1/LoBZXK7rLWEX89M7mALaSeyZJ
         uhQDM+Y2XrsbaJedkwmrqfj7AbqQxObXzC2/nJhr0pTDkIVWXGN1E++RONh+ugKGZ2eL
         6+ng==
X-Forwarded-Encrypted: i=1; AL+hErHFCZqiPMCBiwrzDRekNWI/ky78+uCAT2e6wSgERF5ak3r/YkvmUZX2elV6iGdlxVFeiTwcM0Ako873@vger.kernel.org
X-Gm-Message-State: AB4q+uE0lA0jy7JbPqGfG85ZdPvpPZzXM7FpgvDkD+zGHNq7JF0sIcut
	KsrnKrUC8ckqdZXmaYMnLJ2++GjgwhymxwXPFjmFAmWt+fVCvAnuPSi7
X-Gm-Gg: AZFdTZf+RSoDicqFuD+qiXtcOvez8RXKMlmDJc9mdI+JB6V+luJAfeDRWqpuR/ijaiD
	oQE0/zvPF1dJ6xOEuI+BhNjBGHxLEMlhRQEYTYlNpWLGVzinYBcKfGn4tdd1TPG8klVQQ1Bo5Q6
	tRTEeqHoXD/AoOIMd5Ma7BenthF0eLr96XsDlPAvfbFLd2Px2uZPrwhwbtBsui/EmcSGCOsZNhO
	xGVrKI3syBmPzMGPce4XsMCLy7mtXpinF+Yo4GRYKjS9tr94YwIk12jqOVbH5EBQosIUXFt/yGi
	PF+SKBfJ5wH9ywbESk+XNbLM556K030DMVBhcNtJ2w67tH3KBQnNwGltTcm9+IsE/bBeb4z0MeE
	cGt+Ux+oAn4vYRbSPN1JgPMPzIub7JcTj+wH9bl8hsIVkQvl/uD8kHJSmD4U7vP32KcfVjki/mR
	+271GobGAvQjDXEx06F/Kr9XZTuPYVrhZDwA3798gb4+5+VkGX6xUd7/YuZtf265lppvpr+/1nb
	n8d4IxI570DulW/1Wzc2jurJ2ncIpQVivtwd+DENtJU/7r0UPWp+FCw34aeH+z5BiAwyBgsl19o
	M+HLiAyaBBexTQspr65/8e5QGYeYD0aqt2/eBZOEiQhvdS9DpB3s9Ng1T+GY7QTEzvWYhDHPO6n
	Os2Dat9EmWQpXnveiEYfyAkp40h0Ru3PlnYcvLAmdJcG4OXZX59fKg4ZQJD3BTjep+0Vj41NUxo
	8=
X-Received: by 2002:a17:903:3805:b0:2e9:6b5b:3db6 with SMTP id d9443c01a7336-2f548a2ed46mr52526315ad.30.1797607248837;
        Fri, 18 Dec 2026 07:20:48 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm99931605ad.39.2026.12.18.07.20.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:20:48 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v4 2/8] dt-bindings: mfd: bq25703a: Add Southchip SC8886/SC8886S
Date: Fri, 18 Dec 2026 23:20:16 +0800
Message-ID: <20261218152022.13561-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218152022.13561-1-jerrysteve1101@gmail.com>
References: <20261218152022.13561-1-jerrysteve1101@gmail.com>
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

The SC8886 and SC8886S share the TI BQ25703A register map. Add their
southchip,sc8886 and southchip,sc8886s compatibles and document their
OTG voltage ranges, 3.00-20.80 V and 3.00-24.00 V respectively, which
are wider than the BQ25703A's, with separate const conditions so each
part constrains its own properties.

The generic maximum is raised to cover the wider SC8886S range. This
does not affect the other devices: every supported compatible defines
its own range explicitly in one of the conditions below.

Link: https://www.southchip.com/next/tool-file/0b4d6e2e-4867-4dde-bba7-4eb980a4929f?filename=SC8886S_datasheet_v1.2.0_en.pdf
Link: https://archive.org/details/sc-8886-s-datasheet-v-1.2.0-en/SC8886/
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 .../devicetree/bindings/mfd/ti,bq25703a.yaml  | 58 ++++++++++++++++++-
 1 file changed, 56 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml b/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
index 607873e270b4..fe24d72b0687 100644
--- a/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
+++ b/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
@@ -13,6 +13,8 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - southchip,sc8886
+          - southchip,sc8886s
           - ti,bq25703a
           - ti,bq25792
       - items:
@@ -61,10 +63,10 @@ properties:
             maximum: 6350000
           regulator-min-microvolt:
             minimum: 2800000
-            maximum: 22000000
+            maximum: 24000000
           regulator-max-microvolt:
             minimum: 2800000
-            maximum: 22000000
+            maximum: 24000000
           enable-gpios:
             description:
               The BQ25703 may require both a register write and a GPIO
@@ -79,6 +81,58 @@ properties:
 
 allOf:
   - $ref: /schemas/power/supply/power-supply.yaml#
+  - if:
+      properties:
+        compatible:
+          const: southchip,sc8886
+    then:
+      properties:
+        input-current-limit-microamp:
+          minimum: 50000
+          maximum: 6400000
+          default: 3300000
+        regulators:
+          properties:
+            vbus:
+              properties:
+                regulator-min-microamp:
+                  minimum: 0
+                  maximum: 6350000
+                regulator-max-microamp:
+                  minimum: 0
+                  maximum: 6350000
+                regulator-min-microvolt:
+                  minimum: 3000000
+                  maximum: 20800000
+                regulator-max-microvolt:
+                  minimum: 3000000
+                  maximum: 20800000
+  - if:
+      properties:
+        compatible:
+          const: southchip,sc8886s
+    then:
+      properties:
+        input-current-limit-microamp:
+          minimum: 50000
+          maximum: 6400000
+          default: 3300000
+        regulators:
+          properties:
+            vbus:
+              properties:
+                regulator-min-microamp:
+                  minimum: 0
+                  maximum: 6350000
+                regulator-max-microamp:
+                  minimum: 0
+                  maximum: 6350000
+                regulator-min-microvolt:
+                  minimum: 3000000
+                  maximum: 24000000
+                regulator-max-microvolt:
+                  minimum: 3000000
+                  maximum: 24000000
   - if:
       properties:
         compatible:
