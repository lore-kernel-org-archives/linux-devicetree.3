Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156285;
	b=mLBcDEYuZNe2oImANehuF9HNGiF4XkI/9/BEVX7QY4gfOli7EAbfxaocBvs7avhnh9bc
	 FPPlzrsucnR9mjIYHge+6XmO+72g1gnGZbWJrnfmdlwcQ983BhXCO1oc6yxAwVSGEqqJH
	 5+wFNYjR9PuNFqe2xSpn/qTUhoxaOyTL4j3Ety2maxk819Y9RGdGqSELCcJSN7QFnaKKO
	 KEe8F0/UnAcfDj47GdRYQf6No9kICGyCaLVhcvXuR8USPe0O0YKnKuPb5AlP/PX2iy6XQ
	 tIEMkDvdwY8J8ZjFRjHHqT8GrgoPjj8BB2Ebzrnwp3njG55u90dOaAbJSdVctQFwmUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156285;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KQOmj7h+JQpU093g9+Y25Yn1NX2xEHTXiXSFs64yfUc=;
	b=sePj7AbsyAmA7i1Vz7ZcsLuzvj/f+VlkrtX5HMB2q/eVq9jd5l7/GlOKZWxMy3jfX6fh
	 j3nrwtH9KPxc9+AlbFdzHtJIZs+kNthQYiYspwEA0FDdu+YuZipzXlnZbI/ey29dH4ilv
	 nlMspvohMO3CbGSl7xbUCTVQqfNTDlEipPK33UMO6T7cacnO7XexxEw6thbfqGamoKiNZ
	 XJSjCpprMiRW3xMZJuiFfZMXH4jEHy0w9DHCLQjaDO8+dFG6GX9aJNuDTozDk1wVu2AG3
	 ZKUEYHk7hUyrYuDrIc/e1AAmvxSl3oF5LhW+v19j+93AmX2BACbhHk+Ky5YK48oVBmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66E8460A2611
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 10:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66E8460A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so16370495e9.3
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 02:04:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156283; x=1797761083;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KQOmj7h+JQpU093g9+Y25Yn1NX2xEHTXiXSFs64yfUc=;
        b=QGWvaM9iP37oKMD8bbvWTG6dARv1Szz8jN1YxvL/CbF/hn54ddYI0T2RdPLDS9F2Bv
         gr6M3UIEz689QqvnPUEFUlpsDC+zp32AT2CUKRpT2RXfZZuGmF+kA+gnMxu3/E+t8DZu
         ssf0Pl0PMT8mOloJNL4Jht9vpLoAKOTnHac0Rd7o1ch+Hi4Upih5pj5lcxUG84OipbRu
         5uvARSiLfBiscULfXc3yuBKHq5p2+EsAWgcoVLz4t976awoaTDBQEiw6V+naQU9lL6xn
         OxWxVzKQEhNL4gAzIkDt++dhb4RoCdwfHnkvh5f5fUS94LG1vdQJ16qcOcWQqimK7wDc
         dJxQ==
X-Forwarded-Encrypted: i=1; AL+hErHLPpV1vFFplWTIOLLV5G7uEDB+Zjw+4BE/Co1YEMXrcnAGGKJlrYwCfrOF9R/6WYDiNpDUpiqujIN9@vger.kernel.org
X-Gm-Message-State: APuU4Z/RivwIG4hsujGiF/gxvdiTIQ9dXyzuWBMoqutXmKCTLGC1iR2e
	kyhceKxkMjjwT80Y1oDhTc06Nso2Q8l5I5Y3X5zJW9lCU8l/u68Nfwxa
X-Gm-Gg: AZFdTZclaRFl+DXly43YsiTG0UH0Yg8ENPzB7M215w5zte1qLi9lj/sYEdil0fFJM5h
	dYA7yboassQfIOTuRe6I2cBiygyxkyLaX+moe+lwPnrHB4N/nNgGGlB6aKoExNMBrUciBImUnhb
	4R3MEKJC0Xt8EWUQgOQLZUnF2RYRbD2q4tHphslfKWs/uIk0rMqjs5Z3fQv01TFdNjdwLjHLy96
	cpTOrfEMkIDKB1nGvdVpATu/BR8cq9UKpkIBuutbzp2ToKn+U/ZqMv4ZNeyg3KayGOAhoDysNxS
	bFczjmX7p4aHulaSlHK4wQdClFWR3Ufpe+YCRMQgMODmG6HIG+niUXbbJNoZ0duO+oWpWzMQAc0
	3ogkVlNqJnRVIJudY/2SUSmrEAruDjnZEUIfCGygJXlyhVnFRFz9OSnSzFSZNqEKTpmX3iCosaZ
	8CAKMcB9aaTOAEAiiyyTXwp3rZRFPfUTIoV0OMR54vpE0/1dBtIsKsBSlgODbRarD4CGu/FNEXC
	87XSPtIvxHthgSlecFV79GU0/Sswrm/9ClwX+I+WYA+Bs7BMUVpmk3TMDwmAvbEKl3BSRd95GXM
	9bN9r36HIP9k5gfAjB0H0SWY6VeMj1vWQJ4RUUr9OjFtMyoMrimCwu5kE6SqUGAIwpRnOJmypCP
	62vdASEpIS4cQ8+XkU4ckWvXD
X-Received: by 2002:a05:600c:1d23:b0:4a6:44b:2593 with SMTP id 5b1f17b1804b1-4bc368cc6a6mr51800545e9.29.1797156282899;
        Sun, 13 Dec 2026 02:04:42 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:42 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 16/22] arm64: dts: amlogic: t7: describe the video clocks of the peripheral clock controller
Date: Sun, 13 Dec 2026 10:04:15 +0000
Message-ID: <20261213100421.907799-17-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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

The peripheral clock controller node maps only part of the controller
registers, and it does not have the HDMI PLL as an input. The video
clock tree, the VPU clocks and the HDMI transmitter clocks are outside
that range, so the clock driver cannot provide them to the display.

Map the whole controller and add the HDMI PLL input.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..bdc519a49aa2 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -268,7 +268,7 @@ apb4: bus@fe000000 {
 
 			clkc_periphs: clock-controller@0 {
 				compatible = "amlogic,t7-peripherals-clkc";
-				reg = <0x0 0x0 0x0 0x1c8>;
+				reg = <0x0 0x0 0x0 0x208>;
 				#clock-cells = <1>;
 				clocks = <&xtal>,
 					 <&scmi_clk CLKID_SYS_CLK>,
@@ -284,7 +284,11 @@ clkc_periphs: clock-controller@0 {
 					 <&gp1 CLKID_GP1_PLL>,
 					 <&mpll CLKID_MPLL1>,
 					 <&mpll CLKID_MPLL2>,
-					 <&mpll CLKID_MPLL3>;
+					 <&mpll CLKID_MPLL3>,
+					 <0>,
+					 <0>,
+					 <0>,
+					 <&hdmi CLKID_HDMI_PLL>;
 				clock-names = "xtal",
 					      "sys",
 					      "fix",
@@ -299,7 +303,11 @@ clkc_periphs: clock-controller@0 {
 					      "gp1",
 					      "mpll1",
 					      "mpll2",
-					      "mpll3";
+					      "mpll3",
+					      "ext_rmii",
+					      "vid_pll0",
+					      "ext_rtc",
+					      "hdmi_pll";
 			};
 
 			reset: reset-controller@2000 {
-- 
2.56.1

