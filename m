Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005566;
	b=CIN2sjOudNmIyF0o78rEm4V/Ll8uXAJA7nY9HckkCJ6nXW66WW0R7T1vk2LtCO6cshb8
	 hvxXuvYOKQV5QNrUGkgU9fEb1e7GIp9Gj7xkbkpZP0CaPCqM2xQjj3IP/nZemQk67vQFl
	 jM9keyilCAPafaT6l5yU4okrjsZqA5xySvpmqyazVt4hLLBklul9Lhl/tS3KerG7wA1ne
	 ZdBdedmXfOLLTV0uEQ4cpb4KoO3rKoNX/3UMAsgFdj0sdrRhRZbvQCfcbOcaBJYQ28H05
	 8sEnb48VYuTRsAw8rzSoqcg2eXhPz8N/weHMbxOgsRxkUCJoXvcYH/Myy0WF1bbjO0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iBjczfEdBNoacNJhUDv+0bR6v1qX72/+KG76fQ7YoIE=;
	b=LZUvY6QnaieUvXurnp2RxaMLNZVddHiq5A8CvcvCVWhCwVL7S5oNi9YgtSCjIkbZRR3G
	 fwYvEtjgvlM0kK3OZ88rxzT4ip5aL+l9cNmp0gJCdfos9+BjDKiG8UPMi3hyJpIfB3E3X
	 /WGdcmdAn2Mz+k9IJ++p05lNbJU40I0hR1erLGR9cyWQYbNOo1JdVh+NhZETj6LgwZnYc
	 oiGYYsMP5qCXxSWYxpqbVvcZD/Km2x+DcuDqqFkJpAZESbC9rXRoyAUsc5HXmQvY03LF5
	 0B+uZtuLhH6b4K5IJn4gatxntxZ/4xed1nqZE+uFeYtqqSKEkbJ3kZ5pwuEPHIU9yHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=X+tgIobD;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7092606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 16:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7092606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=X+tgIobD
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc28257948so10135815e9.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:12:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797005564; x=1797610364; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iBjczfEdBNoacNJhUDv+0bR6v1qX72/+KG76fQ7YoIE=;
        b=X+tgIobDrFO4vNnx2zyeZ7oUVQPmBDC8TBq6e9YoX8ika2I1H/qEiC1oxXet78wJxJ
         WRIAV359lVEhVdyV4l8vC8HQXDPTOPvJE4Sucex7XBRAVd5GSFQChlC0OaHv8phz1vJW
         kji8R1ZqtNQ5J2b6MQS5AF61meF4e7SJfL4EY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005564; x=1797610364;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iBjczfEdBNoacNJhUDv+0bR6v1qX72/+KG76fQ7YoIE=;
        b=Z8KpU6gRTPU6vHQ4QZTgb8pGZ3aIiPVQWUCGRNVwNU0MdJjIuNBWSxiHeua89WzIlV
         KFprKqSf9pIsG2QRbfgOczFX08seJUaCI+WfXBgpyjN2Nw1V2LOOGxc16kx/HYLIyjUn
         IoHwavscnRgBiIbKt4F2blCDdShBS4Hl9hQ7OycdGbDXFbdoe6Zylouq3HNASae1AkZr
         sIdfCDMbGGskSQhTY++P1USFpsNBKVP5uXFE/MmWaG9x/BuMym2wr+IWvzhuebFVabyy
         aj+4pSlCs/3YJsxAcqBmDIE3qhZ4XLAxDFP+6mexDG8TXUrlkBkeDpetOOuPFNHWcHf+
         H9Ig==
X-Forwarded-Encrypted: i=1; AL+hErFDdL88JDjnDa8tOpvaJ7+Dij+4Gklpv2mmJDF1J1dTeFjURDarn3HO3+fm/c+KNps97JYVWVNoM+kj@vger.kernel.org
X-Gm-Message-State: APuU4Z89WZQFFPfzXH9y8WPio6mKx20uMUNlaNx3wbHj6diGoIb7rwg5
	Rd7Hnkazu0CtuKxPkwIzOTMO6SxSdepWr29KZhs9gKvVb2CIrp+TU1Opp2bcFbmIub4=
X-Gm-Gg: AZFdTZeGHGvbNJ0B5jw7A+tQAF2seiu3TrANJ+PGMSA48y6uExPkvKTgAcNWpxT1vok
	c325PhYP+87F3XEQNVzYrOS5ZvTRLvWWuCNpnHk8dept8lEtRQF80UhbPKImbUr2BGUY4qi4DCF
	reMD0mgAJUZOtL3/nLDMHVQeBIQGtYRHWi8ZnFOdSOZAZ6JrPI/yuGB0/4pSh+IfRha80q+wml5
	/OxOexYif4fEtAtRWtibMKES5Nh3VM2glo2IZRppADmnmXa9JTQc3pn9EoyRs7Uk9Zr7YgXLsq4
	hCPNRChY82FeosLFGboMPS7KxVojXArDRuh+djp7iRS/zIVEDDXNao0ZBTlq94drePViGbRueOz
	CrJLo3RsQrql4vO1DWJqepgmeTNvJg697uwKJxiU9clqono4ctmjSEEkLZMVhPIFLDddFLH878R
	djBZZClx4LuJbrXQfc9lJIr9Eq1+CWWcmyXFpM7AxLulxZcskAEbfhlXMlJLsv/OQdDwom0zsYq
	03nfIxqU8Vyz5N8UbOC+lN8q20xgrF6u6vQ/c36oJseJ1RB/tHxs/11YOsNS9KB+Gu+lXqt/B+Q
	7bcPHZHNRfPnoBXD7CoEgaujVgCBa5lifSupKIIUNvmKm3CrMCTMJTw9rZIyFcic0gj793Zv8F0
	mo5hDqCKr9JgdYG7OyZxBgnbx7KlgPKxBXG9hCUbieMA+HXz5ZcwXWJGJmMQIuUGmnUEoZWJQPq
	uTKflxvNOj2UtCRetw2R0C
X-Received: by 2002:a05:600c:354b:b0:4bc:1525:74a7 with SMTP id 5b1f17b1804b1-4bc27a4d99bmr60131335e9.35.1797005564212;
        Fri, 11 Dec 2026 08:12:44 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-50-146.pool8288.interbusiness.it. [82.88.50.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342348818sm6568922f8f.33.2026.12.11.08.12.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:12:43 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Yannick Fertre <yannick.fertre@foss.st.com>
Cc: Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>,
	Gabriel Fernandez <gabriel.fernandez@foss.st.com>,
	michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com
Subject: [PATCH 1/2] arm64: dts: st: use the LTDC kernel clock on stm32mp235 and stm32mp255
Date: Fri, 11 Dec 2026 17:12:33 +0100
Message-ID: <20261211161237.1651668-2-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211161237.1651668-1-dario.binacchi@amarulasolutions.com>
References: <20261211161237.1651668-1-dario.binacchi@amarulasolutions.com>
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

The "lcd" clock of the LTDC is a fixed clock, so with the RGB output
the LTDC kernel clock is never enabled nor set to the pixel clock
rate, and the display doesn't work.

Use the LTDC kernel clock as "lcd" clock, as on the other STM32MP2x
SoCs, and drop the fixed clock, which has no other user.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

 arch/arm64/boot/dts/st/stm32mp231.dtsi | 6 ------
 arch/arm64/boot/dts/st/stm32mp235.dtsi | 2 +-
 arch/arm64/boot/dts/st/stm32mp251.dtsi | 6 ------
 arch/arm64/boot/dts/st/stm32mp255.dtsi | 2 +-
 4 files changed, 2 insertions(+), 14 deletions(-)

diff --git a/arch/arm64/boot/dts/st/stm32mp231.dtsi b/arch/arm64/boot/dts/st/stm32mp231.dtsi
index deeda0a252ce..44503977c1dc 100644
--- a/arch/arm64/boot/dts/st/stm32mp231.dtsi
+++ b/arch/arm64/boot/dts/st/stm32mp231.dtsi
@@ -58,12 +58,6 @@ clk_dsi_txbyte: clock-0 {
 		clock-frequency = <0>;
 	};
 
-	clk_flexgen_27_fixed: clk-54000000 {
-		#clock-cells = <0>;
-		compatible = "fixed-clock";
-		clock-frequency = <54000000>;
-	};
-
 	clk_rcbsec: clk-64000000 {
 		compatible = "fixed-clock";
 		#clock-cells = <0>;
diff --git a/arch/arm64/boot/dts/st/stm32mp235.dtsi b/arch/arm64/boot/dts/st/stm32mp235.dtsi
index a3423c247df5..ad4fa972683c 100644
--- a/arch/arm64/boot/dts/st/stm32mp235.dtsi
+++ b/arch/arm64/boot/dts/st/stm32mp235.dtsi
@@ -7,7 +7,7 @@
 
 &ltdc {
 	compatible = "st,stm32mp255-ltdc";
-	clocks = <&clk_flexgen_27_fixed>, <&rcc CK_BUS_LTDC>, <&syscfg>, <&lvds>;
+	clocks = <&rcc CK_KER_LTDC>, <&rcc CK_BUS_LTDC>, <&syscfg>, <&lvds>;
 	clock-names = "lcd", "bus", "ref", "lvds";
 };
 
diff --git a/arch/arm64/boot/dts/st/stm32mp251.dtsi b/arch/arm64/boot/dts/st/stm32mp251.dtsi
index bf1542818be2..17026b40fda3 100644
--- a/arch/arm64/boot/dts/st/stm32mp251.dtsi
+++ b/arch/arm64/boot/dts/st/stm32mp251.dtsi
@@ -65,12 +65,6 @@ clk_rcbsec: clk-rcbsec {
 			compatible = "fixed-clock";
 			clock-frequency = <64000000>;
 		};
-
-		clk_flexgen_27_fixed: clk-54000000 {
-			#clock-cells = <0>;
-			compatible = "fixed-clock";
-			clock-frequency = <54000000>;
-		};
 	};
 
 	firmware {
diff --git a/arch/arm64/boot/dts/st/stm32mp255.dtsi b/arch/arm64/boot/dts/st/stm32mp255.dtsi
index 4d4d100d3f89..85998ec9036a 100644
--- a/arch/arm64/boot/dts/st/stm32mp255.dtsi
+++ b/arch/arm64/boot/dts/st/stm32mp255.dtsi
@@ -7,7 +7,7 @@
 
 &ltdc {
 	compatible = "st,stm32mp255-ltdc";
-	clocks = <&clk_flexgen_27_fixed>, <&rcc CK_BUS_LTDC>, <&syscfg>, <&lvds>;
+	clocks = <&rcc CK_KER_LTDC>, <&rcc CK_BUS_LTDC>, <&syscfg>, <&lvds>;
 	clock-names = "lcd", "bus", "ref", "lvds";
 };
 
-- 
2.43.0

