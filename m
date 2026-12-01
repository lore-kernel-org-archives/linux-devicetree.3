Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136173;
	b=rs2V4E8JMIeoS/2P2Jy3XQ9fKlRxFv6uYjVn15Hu/wZk+4I6meayboMjzcPSINIE3iok
	 SE/lrZt544wksmwmzwv58XOrmCkgbIweQ/j69tnkIIk4HAX2g2NQQjnPUxHXLMisWBTTp
	 WXL0DbrTL/vJ+v7bGvLoOlfCzoK4nZRxJHaaqKrlivyZII6Ae0Ir9TwzeetgiSDYeIcJo
	 JrZuRaO5N9/OAVixIellq7mTJcyZSUEB5bJWlNdSE211zC4wzDt94V7D+1fuQWZTSOotG
	 32CiWE7K8d9B3mW09v/0ZXvc/nfXkt4ty+3JOTAfYUSgmaoK3DC1Fb4nxchLhDgMUqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=q5Oiy95hyiGhYRBVTHhMqFeOvd8To9SM3yapoNwitsw=;
	b=c+GuPOifbCt9VZHORwF44AfgDouk7i1fUHSUN6JxblR1185K+YNtCFF+NcspMgHC0isA
	 hEGkJxnkZIy6oBQjPl2WRPcWGr2OqRr3RI//G2ozFcVRdAtGxXzXQ3qt4EUYiGEWm0PqS
	 GrNINb5FO6UsOXh/5gunpXV4LjfbeLn9fWvvRddCdgeqpuOK2oIgzh9IdfLIF/KVou6je
	 dcqIZSs8bnbHx+ah6GfZ7ck40mfdC83aVPlwROZkZj1ltuws4UjY/luXJKO0KB01UzjE1
	 4/bZqXI772cTKN2BWXHVtz8lQHTwLSXp0B2zCFW7BeMpcCCoTqgImgnbltszRXogZLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JKWCwITD;
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E8E606A32A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 14:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30E8E606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JKWCwITD
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7d2c8141dc6so6199014137.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 06:42:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796136172; x=1796740972; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q5Oiy95hyiGhYRBVTHhMqFeOvd8To9SM3yapoNwitsw=;
        b=JKWCwITD4gCMuaNSe4ndlePvPGpIiFVnIT7UDXC72Vv0SvGlPLY39SPDA1VAbZCGJr
         afgjdTpFYxunlt0D8ZQTLtqGhRYD6dRGPuVdE1NIDerTQcSQfQbzR++NUsFnVh8PSE/J
         M3LEbGQvS44cviGc1mtTNTqn0+Jn8e7gwe5sRRioZC8goLwC22qgU4OOAJ+qGAs0ZmwR
         O7JJuHeqaMvcthblLeIdNYD7jbtmKTeO/VnuAWqbPb27me6Rsu1bTlCPodzLz3Lqas6L
         /wKSm3Rxsm01kPeOOhstjxq2CSzUdks2q96b4oNyPaHd9BwS2wznqmwtwGK1RggrsRBf
         HXPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136172; x=1796740972;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q5Oiy95hyiGhYRBVTHhMqFeOvd8To9SM3yapoNwitsw=;
        b=uBL+Md9v4GBFD4xl1gVgEx1n+i7d9xv/L+HNHQcROwNzPZlQG5dKciBt/pVJP1eMy0
         +7vm7iTNGZifpqIVHB8WTTN0iyDU9/oltRC5d8nhRRDayY++VnuTeqEBvXJoDDRefsmi
         +lBXqUzjiQr6cYzmHEJR9wEF59GStyzUD513e6dxekJPMLcglUyhcAp9uUnnYPP1c4SR
         Wtsl5/3cGe4bQ/2C8JCAvvBNPTwYOHgMJtvSiXMEYwvFbJNO9hqBrNGoEvq03MFVEFri
         rfX3jtrYNuHjkZVkPZv+lgD9ePy+KBibZAml+N1iGMl416sFsD/ee3559ZcZVGxiaEfU
         xvKQ==
X-Forwarded-Encrypted: i=1; AL+hErGipXVelB0gf+fKzDUhFG/VH2vWAWSAgg/tiD8ZNdbp6uLt20gHrhXSVuhTnU4jE+r0PYvLKNZWiw+S@vger.kernel.org
X-Gm-Message-State: APuU4Z8RgTjgf7c3o2PrjSWitVE2b2YUacr8h39rXnt+7Q1DJX1nKRZE
	XblOCxmpDMMT+3nUYc9IsvqeBltNqJ0lyu3PtpB3YrHowuqBnuIn8CvPAN9BFhk27Tk=
X-Gm-Gg: AZFdTZdxM13V2IXqodHr7hdX9esQZLk3fTfEZ+55GFSipXyrM1LzbIPx3e6h3U3WWwH
	MdrcucEypnS7rD/3NbmQJdKdobzPaISFox+7Zav63XjP4/HPoiWZyo+GMJdyUKJhRNqAfUff4pa
	CHwOWAuf5al8lxRuNSX5ST80goUQG5i+ooN508ySCnOUBz1MAh6Csl+HUZesC3xzRe1YLB9lYrk
	MP6HBhBQaxhW0lzBOOgcbtm2gc0b1ZLkvjpnXo2z3UvuASX1/G1hQK3tlPuabb7JDfu0DtYrRJd
	wOmY5pnczfzV229IusYLf3qD1biT8Lv2/F4Fuj6y744O7YH2ohTT1nSyXxFym/WH552ckUtXoOM
	aOBQ9kwPwtZWr/PAzXt8Rr8GyaTvZb3eMPd1j34g7YmfS/OcbaA1fSR/g7Bw3iBxK/kAU7pzYJY
	4exJfhrIfCTDOlhcmY87wCc4JlMczN3+bV3zPMS4DK5+a62LDOPjKzPjZrVLV13vXjAxRiDE7fA
	UGK3nJ21jOpa1TuwiGRNHrLclu6S/ZtKHOMqNICheNdsLrM+5s9vQ/Ed2ozQmO0WUKaXGpwl7RP
	8eJkHa37qF7pSXKGjbMCWDCaRtEvvBTXizj98pNIaf0RcEr7TP8zDiUZTYIP/LR1CbdXDc7BeZd
	bpniZcw/oEw==
X-Received: by 2002:a05:6102:54aa:b0:7d2:8999:7393 with SMTP id ada2fe7eead31-7d72b340e02mr25484974137.2.1796136172084;
        Tue, 01 Dec 2026 06:42:52 -0800 (PST)
Received: from [127.0.1.1] ([2804:14c:4c5:8bf0:2981:b589:f3d:704d])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d8dc6cfc97sm18513522137.5.2026.12.01.06.42.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:42:51 -0800 (PST)
From: Hiago De Franco <hfranco@baylibre.com>
Date: Tue, 01 Dec 2026 11:41:42 -0300
Subject: [PATCH v2 3/3] riscv: dts: sophgo: cv180x: add PWM controller
 nodes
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
Message-Id: <20261201-milkv-duo-pwm-v2-3-8878b93f0db9@baylibre.com>
References: <20261201-milkv-duo-pwm-v2-0-8878b93f0db9@baylibre.com>
In-Reply-To: <20261201-milkv-duo-pwm-v2-0-8878b93f0db9@baylibre.com>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: Chen Wang <unicorn_wang@outlook.com>, linux-pwm@vger.kernel.org, 
 devicetree@vger.kernel.org, sophgo@lists.linux.dev, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org
X-Mailer: b4 0.14.2

The CV180x/CV181x/SG200x SoCs provide four PWM controller instances at
0x03060000, 0x03061000, 0x03062000 and 0x03063000.

Add the corresponding nodes to the shared cv180x.dtsi, so that they are
available to every SoC including it, and keep them disabled by default
since the boards still need to describe how the outputs are wired.

Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
Reviewed-by: Chen Wang <chen.wang@linux.dev>
---
 arch/riscv/boot/dts/sophgo/cv180x.dtsi | 40 ++++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/arch/riscv/boot/dts/sophgo/cv180x.dtsi b/arch/riscv/boot/dts/sophgo/cv180x.dtsi
index d2ec70fd515e4dde0bead6dea1a2e521613942e8..c478e7eb549f1f204b1fba7a85b80bd99fe55285 100644
--- a/arch/riscv/boot/dts/sophgo/cv180x.dtsi
+++ b/arch/riscv/boot/dts/sophgo/cv180x.dtsi
@@ -160,6 +160,46 @@ portd: gpio-controller@0 {
 			};
 		};
 
+		pwm0: pwm@3060000 {
+			compatible = "sophgo,cv1800b-pwm";
+			reg = <0x3060000 0x1000>;
+			#pwm-cells = <3>;
+			clocks = <&clk CLK_PWM>;
+			clock-names = "apb";
+			resets = <&rst RST_PWM0>;
+			status = "disabled";
+		};
+
+		pwm1: pwm@3061000 {
+			compatible = "sophgo,cv1800b-pwm";
+			reg = <0x3061000 0x1000>;
+			#pwm-cells = <3>;
+			clocks = <&clk CLK_PWM>;
+			clock-names = "apb";
+			resets = <&rst RST_PWM1>;
+			status = "disabled";
+		};
+
+		pwm2: pwm@3062000 {
+			compatible = "sophgo,cv1800b-pwm";
+			reg = <0x3062000 0x1000>;
+			#pwm-cells = <3>;
+			clocks = <&clk CLK_PWM>;
+			clock-names = "apb";
+			resets = <&rst RST_PWM2>;
+			status = "disabled";
+		};
+
+		pwm3: pwm@3063000 {
+			compatible = "sophgo,cv1800b-pwm";
+			reg = <0x3063000 0x1000>;
+			#pwm-cells = <3>;
+			clocks = <&clk CLK_PWM>;
+			clock-names = "apb";
+			resets = <&rst RST_PWM3>;
+			status = "disabled";
+		};
+
 		saradc: adc@30f0000 {
 			compatible = "sophgo,cv1800b-saradc";
 			reg = <0x030f0000 0x1000>;

-- 
2.47.3

