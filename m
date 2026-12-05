Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796510806;
	b=Li6urFsPNjmDwfwkj0kxFk6i1Dj1M3lWT0O5TXiQTH4VvID0NqoqfkdhWAkgqyy5Lqx7
	 A8DjtdOaoKI5wpWj7lm3GLwrKauU0CA0ILd9pVkwn5NsKSMgBHyLCrlpLFQI39lEYLNNn
	 HO3YsbJ4lmg+jI2ALxTEeMImmKp4byBm2SDkVLSANrBIyHLztnpB9INUdSZvykrRL1V/9
	 gopaDRAPOTJZwMjrgAUBCxp2zesy0DCKEq7EllcfwwTODuMD4bzu7ClM/a/HZwK7JeATh
	 YGBWk3NLIUbt3u0i7EjTSwvhRnCOMdKkUBBWFgDA+Hh/RP142023T9T81aTkZO2qC8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796510806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i1gCOs5lMJhXPl114HVWDA0Fd2dFhs7R+W28evcNVQQ=;
	b=iqTSRpJueXywW36luGLrFEkySVsaGbFEeQFW4BJd125NUGkrsZm7optykM6th4QplxzO
	 uWXp/oSa2dY9K5lykhZI3LCqk1J5kK950/cwkcCNXt5gA3MfQzk8erCJTOqJ1vGnUhlY0
	 0kJXBdHBOiTqiwJWkyG0kzUWD/22wivAjBd2MrDjwwYn+DNyJ1NQ4i9/y9tDTfa7xr9hK
	 JZA+lyYwwequaVe0OHyjam7DWYaSZtMB8LOBsTNFrK0KNiuzfhkIwHH0oh/LhqjAwMhAm
	 H0OP1MfSA+VOAT1Xop4sVZecjqRMh2NSS6Qe0BN7IqOjgBaB2o+vUiHHKuEBhqfxFhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7LxmJLm;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9DD8606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 22:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9DD8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7LxmJLm
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a358881793so1137238f8f.0
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 14:46:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796510804; x=1797115604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i1gCOs5lMJhXPl114HVWDA0Fd2dFhs7R+W28evcNVQQ=;
        b=x7LxmJLmHjDv4e3mgvYEa/oCfkfUt5BzxRTVayo42wOWBjjp1r8N1Z4kskFQz5t0lD
         rVI1F1wek6Jc2ylhkl6l+oM87yyk36Yss+Pwa7LI8Z2KLytD/1arSMtL7cI7/oAbYYEr
         GXLYEtUjcYClJQ23vKKht0jDVj7FKU0eCyLnrKYKWOSV9h/nOyrKNhxqRAIk3z4uVMHx
         uURH+QUPALGFuAy6LDyP1Ueblme5Rk7gIx1YWj9YvujbQqRtgfj2PL9UBnp67NIAIlFh
         mXBZfp730NJaz5guJk+auQ+/bgnsyAHnVbruDzHrYHLGDlx9F4rNjTojyZr4t8ZIt8i1
         ub2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796510804; x=1797115604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i1gCOs5lMJhXPl114HVWDA0Fd2dFhs7R+W28evcNVQQ=;
        b=2CtkjkGrE6ui9um8uiWju86PlMGABzEoDhp9yiOu5IlQtLVsRA0ThuhkpoXru9bUui
         Ov6OCIRJAkAnGDnBjb7xXJVCy/bKIq7MeI+SmsmocpK9kC2m1JQ4PG7fBZrqb5ZLq3lG
         /x2Kq++FunS1wY9bBTt0Qh2Fnos+W5izRIgzVWIKjH7D7KzFL7Uh97E1ucB3aS8nxuI8
         hws1h0NK1JnuohOgF/agnTyYQFgC+Zxo7iczURQCL4vUL4qFpk25Ajy5BRWFOIB08kPz
         p7mQ5dQ5Ilo9ZOawIiqKoHUgtBRcqpfDBS9cfnLgJV72lTkRiDd1SVtKlPSo+ghzVlPp
         R45w==
X-Forwarded-Encrypted: i=1; AL+hErF0+ABJttd+wkMbghSUlno+SvIYwCeYspSstGAb/IrcziJG6EU4KyjSM29qCV5tSRXxDdnRv7DUbRho@vger.kernel.org
X-Gm-Message-State: AB4q+uHN//CnEumTf124OY+xd8WH2058w7uHwekXI/YePMoU5dvmTHd8
	1wnA+AtAdZRL+SuRK2wWbahjCgott/OqxzYmxh8CzOM/6acHY8UCcBv8
X-Gm-Gg: AZFdTZc3QbkGvGK2atPj3+1apeZPYDEZPjxW27Wl/ULYREqk+C8RcDSCif9XpNwchZW
	oq8mv4J/FFI5q1fmt+oH2iZUAgJYXrtU9hOcKI5xjeXIVquhis8Cy0Pu0UvIzM/IoQq+LqrUY2k
	xVF5CIKPDMYkC1NEIAVCVItBGJFk7ccpR0w9Oaxe6CjdTGOanHtEQ4Ze9KuiKMrY0JI2hw7Es/P
	5jcXFh7RyZd2HH2p8yLaiw0dQoBJwCCCmK/Gqlmh8JzYcB7OLLZ1MMA9sGOH7HtTzIty2W/1bC5
	CyNtWz46Vlo166K+oKOenNisEYAJrxiiooSgn1/V2Fy1wRoFvCJ5SJMo7Nc9rZ7NOu3okADu2U0
	tlxBgDgnc1U5WZPnjMnkBjqsxK1o3ZIYAFXYtrfQcE2rbCKMOEuIXm7guGqdcnNSXRBkScuFNfr
	RTko7Ifk4ZG4rsS2juO8KNiOn5MRLmPYZy/8zaD9UARScqirmXyDlJYezua4YNAoRMUFpJkVW0g
	xamv05o1aaaCOuvCDVwcIvCP3D3ZhVuYHNuzoLTXBzC/2Lx8vYPK5SUqznkt7T6s2RCCCGn5HH8
	Z5sPTLdVjec6sVVgt+M40dImCyjk155wzPjCBuHmp4Yuz38fBMw1
X-Received: by 2002:a5d:64c6:0:b0:4d5:a2ed:6764 with SMTP id ffacd0b85a97d-4d5a2ed6850mr4393121f8f.46.1796510804307;
        Sat, 05 Dec 2026 14:46:44 -0800 (PST)
Received: from vivobook-s16.fritz.box ([2a02:908:e843:d680:368a:524:e2d9:f797])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8ab8sm13345587f8f.20.2026.12.05.14.46.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 14:46:43 -0800 (PST)
From: "Ingo A. Kubbilun" <ingo.kubbilun@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Ingo A. Kubbilun" <ingo.kubbilun@gmail.com>
Subject: [PATCH v3 1/2] arm64: dts: qcom: hamoa: add labels to the CPU thermal zones
Date: Sat,  5 Dec 2026 23:45:53 +0100
Message-ID: <20261205224621.950012-2-ingo.kubbilun@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205224621.950012-1-ingo.kubbilun@gmail.com>
References: <20261205224621.950012-1-ingo.kubbilun@gmail.com>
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

Board device trees that add trip points or cooling maps to the CPU
thermal zones currently have to reference them by path. Add labels so
they can be referenced directly.

An AI coding assistant (Anthropic Claude) drafted this change; I
reviewed it and checked that all qcom DTBs still build.

Signed-off-by: Ingo A. Kubbilun <ingo.kubbilun@gmail.com>
---
 arch/arm64/boot/dts/qcom/hamoa.dtsi | 40 ++++++++++++++---------------
 1 file changed, 20 insertions(+), 20 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 443c1a5c212d..cc7a89a5afaf 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -9155,7 +9155,7 @@ aoss0-critical {
 			};
 		};
 
-		cpu0-0-top-thermal {
+		cpu0_0_top_thermal: cpu0-0-top-thermal {
 			thermal-sensors = <&tsens0 1>;
 
 			trips {
@@ -9167,7 +9167,7 @@ cpu-critical {
 			};
 		};
 
-		cpu0-0-btm-thermal {
+		cpu0_0_btm_thermal: cpu0-0-btm-thermal {
 			thermal-sensors = <&tsens0 2>;
 
 			trips {
@@ -9179,7 +9179,7 @@ cpu-critical {
 			};
 		};
 
-		cpu0-1-top-thermal {
+		cpu0_1_top_thermal: cpu0-1-top-thermal {
 			thermal-sensors = <&tsens0 3>;
 
 			trips {
@@ -9191,7 +9191,7 @@ cpu-critical {
 			};
 		};
 
-		cpu0-1-btm-thermal {
+		cpu0_1_btm_thermal: cpu0-1-btm-thermal {
 			thermal-sensors = <&tsens0 4>;
 
 			trips {
@@ -9203,7 +9203,7 @@ cpu-critical {
 			};
 		};
 
-		cpu0-2-top-thermal {
+		cpu0_2_top_thermal: cpu0-2-top-thermal {
 			thermal-sensors = <&tsens0 5>;
 
 			trips {
@@ -9215,7 +9215,7 @@ cpu-critical {
 			};
 		};
 
-		cpu0-2-btm-thermal {
+		cpu0_2_btm_thermal: cpu0-2-btm-thermal {
 			thermal-sensors = <&tsens0 6>;
 
 			trips {
@@ -9227,7 +9227,7 @@ cpu-critical {
 			};
 		};
 
-		cpu0-3-top-thermal {
+		cpu0_3_top_thermal: cpu0-3-top-thermal {
 			thermal-sensors = <&tsens0 7>;
 
 			trips {
@@ -9239,7 +9239,7 @@ cpu-critical {
 			};
 		};
 
-		cpu0-3-btm-thermal {
+		cpu0_3_btm_thermal: cpu0-3-btm-thermal {
 			thermal-sensors = <&tsens0 8>;
 
 			trips {
@@ -9251,7 +9251,7 @@ cpu-critical {
 			};
 		};
 
-		cpuss0-top-thermal {
+		cpuss0_top_thermal: cpuss0-top-thermal {
 			thermal-sensors = <&tsens0 9>;
 
 			trips {
@@ -9263,7 +9263,7 @@ cpuss2-critical {
 			};
 		};
 
-		cpuss0-btm-thermal {
+		cpuss0_btm_thermal: cpuss0-btm-thermal {
 			thermal-sensors = <&tsens0 10>;
 
 			trips {
@@ -9329,7 +9329,7 @@ aoss0-critical {
 			};
 		};
 
-		cpu1-0-top-thermal {
+		cpu1_0_top_thermal: cpu1-0-top-thermal {
 			thermal-sensors = <&tsens1 1>;
 
 			trips {
@@ -9341,7 +9341,7 @@ cpu-critical {
 			};
 		};
 
-		cpu1-0-btm-thermal {
+		cpu1_0_btm_thermal: cpu1-0-btm-thermal {
 			thermal-sensors = <&tsens1 2>;
 
 			trips {
@@ -9353,7 +9353,7 @@ cpu-critical {
 			};
 		};
 
-		cpu1-1-top-thermal {
+		cpu1_1_top_thermal: cpu1-1-top-thermal {
 			thermal-sensors = <&tsens1 3>;
 
 			trips {
@@ -9365,7 +9365,7 @@ cpu-critical {
 			};
 		};
 
-		cpu1-1-btm-thermal {
+		cpu1_1_btm_thermal: cpu1-1-btm-thermal {
 			thermal-sensors = <&tsens1 4>;
 
 			trips {
@@ -9377,7 +9377,7 @@ cpu-critical {
 			};
 		};
 
-		cpu1-2-top-thermal {
+		cpu1_2_top_thermal: cpu1-2-top-thermal {
 			thermal-sensors = <&tsens1 5>;
 
 			trips {
@@ -9389,7 +9389,7 @@ cpu-critical {
 			};
 		};
 
-		cpu1-2-btm-thermal {
+		cpu1_2_btm_thermal: cpu1-2-btm-thermal {
 			thermal-sensors = <&tsens1 6>;
 
 			trips {
@@ -9401,7 +9401,7 @@ cpu-critical {
 			};
 		};
 
-		cpu1-3-top-thermal {
+		cpu1_3_top_thermal: cpu1-3-top-thermal {
 			thermal-sensors = <&tsens1 7>;
 
 			trips {
@@ -9413,7 +9413,7 @@ cpu-critical {
 			};
 		};
 
-		cpu1-3-btm-thermal {
+		cpu1_3_btm_thermal: cpu1-3-btm-thermal {
 			thermal-sensors = <&tsens1 8>;
 
 			trips {
@@ -9425,7 +9425,7 @@ cpu-critical {
 			};
 		};
 
-		cpuss1-top-thermal {
+		cpuss1_top_thermal: cpuss1-top-thermal {
 			thermal-sensors = <&tsens1 9>;
 
 			trips {
@@ -9437,7 +9437,7 @@ cpuss2-critical {
 			};
 		};
 
-		cpuss1-btm-thermal {
+		cpuss1_btm_thermal: cpuss1-btm-thermal {
 			thermal-sensors = <&tsens1 10>;
 
 			trips {
-- 
2.47.3

