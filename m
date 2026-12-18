Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623368;
	b=E+oOidZGDMno10XmHfJFAvrTCzQRwt5PSc3jekIHeGwcOdcNOny1OPTeRrf4hSdXWVpG
	 ozwlp9xiCU7eqEb/OhYE+F0IJz/+cd8sH2ginhgDtPyRt6qsvh6/7xdaUyPBB3VNWK997
	 ZpPtdRIAmGSPE6zlRFElZUgzni4rxMv6j+qwgnQfejZ45kb46UqC7VztBwnONK3cHR+/h
	 TBKgkLsaTxib45f9O3UcwySMajMns8GqCBXDGDig5jefojl7V0Nq2dfHQv3/I4cCu1tzx
	 ydG1jRDqMZ7loX+gPV+f6JSAfS7XSRoCJmdZqRQMjhskRlROxmRBO6FL0PUts8uT8oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=swwTy2S9zexZNVfNqQpLJIi8e08WXcGvD0JSNLQjeRE=;
	b=CqHS0WhepziOJJQnVH3tk3+9qSlTZLJgXzVcAts3lZ+Bbfw9xWldaSSmIuAMedvMu7wt
	 f8Ng37y03Bj/mhsvTbdpoHzLBFbGwVxjwMoQtWrWOEq83rNPBAMK0MK9/y/pH3d9UF2eN
	 RNzYB/KY8Wfclhly0rSa0bZIL2UDo/ga+2p29CYpQQMlApFDcmk+XINomVvKFKEzswkBa
	 ciAjdAWNpUqxUyyhSMaP4CeaqcBmTm2OPg/dGU8gH0LWRLZm97VJNO1prQcbwS+f4dMzE
	 jlQxv5qWEGyNe9VHDO0e46ehcC24xHM3KqGAM8sJUVMZe4OKL9fNNkQxX9upzoGvy8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uXlZ070f;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 312E5606A336
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 19:49:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 312E5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uXlZ070f
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so8440925e9.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:49:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797623366; x=1798228166; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=swwTy2S9zexZNVfNqQpLJIi8e08WXcGvD0JSNLQjeRE=;
        b=uXlZ070fxmCGKTtwaSKdJXORqlws9I4sRhPVuXEK+x4RwxuRbEQGoF917vcfqPzTMr
         bB+DJHaTxXlUmuPuj3hJflszIpAtrv6G0yfqxjwacyRfWcb98OMJhIRbYYVQsC17GYUH
         yycuVydLyY2KdkiqWUeYfIG5I+D/qJJ9m7ptriSsu3XALgC35zfu6hPALN15szHoNR94
         tfiGAMA7MxdSKWh7yX9Mcnkku8G+MUjGq7K9F9Eyi7acq9A8Qk+uHhDO9FSOYzXfdsZ9
         sX9E2fD/GYzSZTrTzOeZiSgbfdGU40p6YIZtshW6eZnOIGVvrjO+nSy6zEDEtuS6mzBs
         IKOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623366; x=1798228166;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=swwTy2S9zexZNVfNqQpLJIi8e08WXcGvD0JSNLQjeRE=;
        b=T2PF1NFgTXcAj8uMQHnCy0iYvdXj6AUq7s2JYswuH01ugixxzni+NPllnvqDV9cZom
         RufH5Swae8TgZLiwaXpriBFOe6EJFCOkloFGy0o82GDpMd8C1t556y71CNMdbHB3c7Vq
         rezQpJ/kzfLqL0uB+0SR6PxkpL7+MwVrBM/VrY0wl3mXnZW9Uft/WX+O1DMqzoqwrDv9
         Mx2pbgnUTjLPCxNA7a+hO4v4dlJSXgHTQQlukCyW13etS+JJq4zwbAI/YmwqlJ3F4KYg
         ieJcBMwV2XsppvWSjST4hSadt74ideXor9uNZaAHd43EYtzUld/CpMSDwgbjv5uTsYi9
         87SQ==
X-Forwarded-Encrypted: i=1; AL+hErFVPYxTLCs41IVfk4pcIhMXSJS8MtRZ8P9yRW0S3RhjaeHBtr3AEHZP4jjZbTDuovmvjO2lZY8jfHQI@vger.kernel.org
X-Gm-Message-State: AB4q+uE81HMaiRxdr5MmHKHfPxPitfkOFB03f4d4k+/I0wDia37fWhIP
	6YjGGxrXzoYg1U5wgQhStX9tmbgn1s9O0t7E5Aml7ZEzr7RISwPiEr/0
X-Gm-Gg: AZFdTZf2GG0ddx9KH3hmwx99Y3pH74DDwv+Lc6CsD8/oNFdZaKWe3IK1SV74Vbr1I6a
	Teu0zmGQ5JPta+4ody0IDstLYIKsIen4E+Q4m4cAimNdYSUhNgCsN5tvaW6ij/hoDa9wymYGPWR
	Bv9UJb9WRBaMRiDb3CmLQjAaKHZHpIT4SEIRFameozOBxRtgQVIUALJuCY1ri4k1o7auikvj2pS
	istkACbNmXLAlk6lihqogOOozDWJSz2O3QVNTK9KSNeMH0NUfA3pZuU4q3CWta3+XrfxVRBtPRy
	GQF114nsV3CnokeKiJbbWaYJl5zjox6O+ZPj9cHQoA2iWLmBrxgYGkBktWtTu3oM5D76xKYfmPV
	B3SwxWaZdOYwq1+GXkda/LytoQcn77cY0XbvX2MQrC2L2zbtWc8f3hsFD/MD63KLUb36h0yzxiq
	8c+xfntYuBvQonFIAHfU9el3ur/BHItf7z2WVXkohhIM93uAsamSz2hYeI1GjYWW5o3+0mr4oAD
	ndaSmWjrQXAU01uebYLhMDaGTl9+nTHQWWqfgP2e02Qmv+0ax9Z12iLjT5G1O8iShCQsyDUudym
	JX9WZQf+8p3Kr6YWuLTmtD2k55wLqElfpnv7zgqNLzQKPLpR3fNSALJyiocMpZIpted718bb
X-Received: by 2002:a05:600c:45c3:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bdaddcd571mr21678215e9.2.1797623366312;
        Fri, 18 Dec 2026 11:49:26 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm17418485e9.0.2026.12.18.11.49.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:49:25 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Lukas Schmid <lukas.schmid@netcube.li>,
	Michal Piekos <michal.piekos@mmpsystems.pl>,
	Alex Studer <alex@studer.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH] ARM: dts: allwinner: t113s: Add CPU OPP table
Date: Fri, 18 Dec 2026 20:49:23 +0100
Message-ID: <20261218194924.2943690-1-angelo.compagnucci@gmail.com>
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

The T113-S3 dtsi has CPU cooling maps but no OPP table. So cpufreq
does not run, and the thermal zone has nothing to throttle.

Add an OPP table from 480 MHz to 1104 MHz.

The table stops at 1104 MHz:

- The datasheet gives no maximum CPU frequency.
- U-Boot already runs the CPU at 1008 MHz on all T113 boards.
- 1104 MHz is the highest frequency tested: 1 hour of load on
  both cores at a fixed 0.9 V, with no errors.
- 1200 MHz is not stable at 0.9 V: the same test gives data
  errors.

VDD-CORE also supplies the rest of the SoC. The datasheet gives
0.85 V to 0.99 V for it, 0.95 V typical. Boards in mainline use a
fixed 0.88 V or 0.9 V regulator. So each OPP asks for the typical
0.95 V, but accepts the whole datasheet range. Only the 1104 MHz OPP
needs at least 0.9 V, the lowest voltage tested at that frequency.

Tested on a T113-S3 board only.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi | 37 ++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi b/arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi
index 3ca0897353bec..766c1b4557dd9 100644
--- a/arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi
+++ b/arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi
@@ -21,6 +21,7 @@ cpu0: cpu@0 {
 			reg = <0>;
 			clocks = <&ccu CLK_CPUX>;
 			clock-names = "cpu";
+			operating-points-v2 = <&cpu_opp_table>;
 			#cooling-cells = <2>;
 		};
 
@@ -30,10 +31,46 @@ cpu1: cpu@1 {
 			reg = <1>;
 			clocks = <&ccu CLK_CPUX>;
 			clock-names = "cpu";
+			operating-points-v2 = <&cpu_opp_table>;
 			#cooling-cells = <2>;
 		};
 	};
 
+	cpu_opp_table: opp-table-cpu {
+		compatible = "operating-points-v2";
+		opp-shared;
+
+		opp-480000000 {
+			opp-hz = /bits/ 64 <480000000>;
+			opp-microvolt = <950000 850000 990000>;
+			clock-latency-ns = <244144>; /* 8 32k periods */
+		};
+
+		opp-720000000 {
+			opp-hz = /bits/ 64 <720000000>;
+			opp-microvolt = <950000 850000 990000>;
+			clock-latency-ns = <244144>; /* 8 32k periods */
+		};
+
+		opp-912000000 {
+			opp-hz = /bits/ 64 <912000000>;
+			opp-microvolt = <950000 850000 990000>;
+			clock-latency-ns = <244144>; /* 8 32k periods */
+		};
+
+		opp-1008000000 {
+			opp-hz = /bits/ 64 <1008000000>;
+			opp-microvolt = <950000 850000 990000>;
+			clock-latency-ns = <244144>; /* 8 32k periods */
+		};
+
+		opp-1104000000 {
+			opp-hz = /bits/ 64 <1104000000>;
+			opp-microvolt = <950000 900000 990000>;
+			clock-latency-ns = <244144>; /* 8 32k periods */
+		};
+	};
+
 	gic: interrupt-controller@1c81000 {
 		compatible = "arm,gic-400";
 		reg = <0x03021000 0x1000>,
-- 
2.53.0

