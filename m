Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975659;
	b=IkrsobICC8TJR5Endjhkw57BmtNEgcHwJt9Tkntws9dDdCl1E6KDLSHhbdA9MbVHnmqa
	 Rbz+qTjyryRt0Qp7V0duJqfW1cE/5iypA+w/LASoaTRclaOA8Kz2VOTASmoWuzJSKRw4J
	 aYGmt8GJAevjl5ReuuV2PTtL51ZGks0OYI3NmTpIBTDtFryM709caisBGFl/dncPRv0wC
	 vmS3SvDsCkdpD2ERWibY+TGqdfRi9NnBThrH/g67QeMC6mV9MKeHHAbf9qmRE3bcZHYTi
	 6cer8ySViDiFL+a5WWlxgrULlVqCfZHMg2xQlrR3vVCowd/7EPOnQln2RKEvOGf1cQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7hr89yFt6FZZjkvgQiBg+Hojrtk5HapYcLmpFXVj2XM=;
	b=W1Sg6e3eMdHUuONj1I6i0+DLGa4wUYfrCfQx5BO0Tm0QU387s07dYHZ7QSZ1KGhE2mky
	 H0U5mFAVJINEqDI0DmJc/1oS1DDGDdZkTXdBKF8Y6rxpUDakClEEHrTOC5ynz94IsxKH+
	 0l7gij8jwVH3Hfy6huEsL1EsvIIMpn/e246cIFK1qlzuOMJC3fyoRj6WT7eoEMqgbM4mS
	 v1f2XCxaXfdFfLYfBWjfFja0VluOa63SX6OUBa/N2SPL8CeSHW2DYMnaUI3VxlhCfR71h
	 IHY7fC95QDsSPZ5YOobOMCK2ONzrREZ2oQ1LF2QvElc7OfMTgSt5bxP2btSzkfEj5kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="KTApH5C/";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E63D606A695
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 07:54:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E63D606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=KTApH5C/
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so3495335e9.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 23:54:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796975657; x=1797580457; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7hr89yFt6FZZjkvgQiBg+Hojrtk5HapYcLmpFXVj2XM=;
        b=KTApH5C/bTX8a5a9gWRWQIb4FB3qWfr2yoqrx8x9KXZQLdSClP0nOq7O+qcWubfWRD
         xd2284bBohfd6r3nKMenx+HMFkVLVg3D1rYUYFrADApgeQWFO6TpZqIHwP6UIjpWwJgZ
         UAZ1gSOc8ZRZXQxsoyzSKsWdwpKawHqnYZXFDNWxvAJDlS7MRM8Kb4GjHi6lUf66tH0F
         HlASkNpYaV8dIB9/rzpKM9utcdK/1wKe+15vzw8ZdxeVG6owc23DWj/+YRdBVM6ePtIX
         vfSpRIp9gKCDaf9V1oTFavRCjYZJP/zo8/2LlaY+qn+J7bopx5VH8Y44g0TPZPdBAfMy
         qwng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975657; x=1797580457;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7hr89yFt6FZZjkvgQiBg+Hojrtk5HapYcLmpFXVj2XM=;
        b=W+H7ePlB8fWnpgjSMxZ64a829xPoRprx1E6EEU+OJfMMfkGctNkJvPAalsZeozjpaP
         JiUXG7Paf5THSaad85g8TlQpXJr5xQd4hbg4jBupnLwy9qVTWxghycmwn7XdANZHfng7
         cQWB6VMARfgCG3/M21HJP0Rl+CKM2rB9ip/sxgVuQd97nmuBUn3dmxkMaYi/REtYbCly
         f+4dtpr5kAWuaRZpstetVgwJP9HrCAA/7UUeZfpaSuFwHWRSOVAHs3r28q3Ff5LUj/n7
         m20VOfLfoBV/ab+1RgFnggBcs0d+afWkz3GqcsH9DqrO8JY0XGHro2KcIGZKkHRA/3Qb
         jdtA==
X-Forwarded-Encrypted: i=1; AL+hErHiYD4o4Mxkqhrt5v+Pr4NLvkywSvvJBonXuSFMu6OapmwIKa2KQuLUuBkbw+m7s2+bAbUpGN1MMy/L@vger.kernel.org
X-Gm-Message-State: APuU4Z/DPAVRuMIw8RhK4KDbNG8Cg1ilTrKQIscwHSvUYjSNGSOrdIVS
	KqCPq46JdHQT5Gh7Uf3jJUOhc/udmVmVtLwgpvYuP7oBO7Ekl67w1ZcZ9qzqXsiBLmw=
X-Gm-Gg: AZFdTZdsS+JQlMqKCU1AX+8DdeyhRBNZZL8PhP5VwwEQUrnXm6BsbgxcsN7nWik0WEe
	omaWZt/74JJxX8Zvnvewsg0Vb7vi7YVL76BJ8Vb+97iLCUmTkPM2sAPxiGMNxgRGGlnLCb0hP36
	Qrwyhlt4kWgpOx5HL7Fo5e5qCCm+jwTQC95wk0BvLgsoCeF72Un1CRXKXJzpP3ROdYai4H8rsck
	tZOi8ntaGzWd7IEWylrUWpHw3+RW7RKKNHY/SVFsfnl48FIPs63HXGn04dE1EXi2IbID04bYJ0C
	VXOJL8Pgvc0d9/D6WJlfkjh37C7QPBWexGKDgKpDTHzRYh6qPhj/BlLuEioqyKErbRrjeFBK1mM
	QLMiPiXOopwNBlx2HvfreFM6ZVLDe0gGJoeNqsshGhlS2GESv1TWetJTuJHGAYNNr3oXPAmYgQh
	K+tmri8/EmGvNT5RHeukvR9GRTc8yK10Uybqbxg1b/7glo6vVtELFhAO8w1BwgQPjfJjeaa784L
	We55Wmuh0nwaO31QROjsEuz9OFGJCt3XY7L8KI15/67DkZx282LL6S0KfgujOpn657Vak2sq5Fc
	FOD9nW9O0gJF9zASM9IZPrRuVFp4QuS0oUZ2u2wBKUJgxPsD+/gBmD1mRzgqiQ7L7mImyDEsA1+
	Tr59e3LJ4NoB3UeJpMJ3Ln3Vr8w4P4fU=
X-Received: by 2002:a05:600d:2398:b0:4bc:1d21:f1ce with SMTP id 5b1f17b1804b1-4bc27a59149mr18522435e9.10.1796975656789;
        Thu, 10 Dec 2026 23:54:16 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a0df60sm19566785e9.0.2026.12.10.23.54.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:54:16 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Fri, 11 Dec 2026 08:54:05 +0100
Subject: [PATCH v3 3/4] arm64: dts: amlogic: s7: add the peripherals clock
 controller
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
Message-Id: <20261211-upstream-s7-clk-dt-v3-3-3ec9796b557b@baylibre.com>
References: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
In-Reply-To: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0

Add the peripherals clock controller of the Amlogic S7 SoC family.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi | 34 +++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
index 79bfa03ced9d..d692b77acd32 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
@@ -162,6 +162,40 @@ apb: bus@fe000000 {
 			#size-cells = <2>;
 			ranges = <0x0 0x0 0x0 0xfe000000 0x0 0x480000>;
 
+			clkc_periphs: clock-controller@0 {
+				compatible = "amlogic,s7-peripherals-clkc";
+				reg = <0x0 0x0 0x0 0x49c>;
+				#clock-cells = <1>;
+				clocks = <&clkc_pll CLKID_FCLK_DIV2>,
+					 <&clkc_pll CLKID_FCLK_DIV2P5>,
+					 <&clkc_pll CLKID_FCLK_DIV3>,
+					 <&clkc_pll CLKID_FCLK_DIV4>,
+					 <&clkc_pll CLKID_FCLK_DIV5>,
+					 <&clkc_pll CLKID_FCLK_DIV7>,
+					 <&clkc_pll CLKID_HIFI0_PLL>,
+					 <&clkc_pll CLKID_GP0_PLL>,
+					 <&clkc_pll CLKID_HIFI1_PLL>,
+					 <&scmi_clk CLKID_SCMI_GP1_PLL>,
+					 <&clkc_pll CLKID_HDMI_PLL>,
+					 <&clkc_pll CLKID_HDMI_PLL_PIX>,
+					 <&xtal>,
+					 <&scmi_clk CLKID_SCMI_ACLKM>;
+				clock-names = "fclk_div2",
+					      "fclk_div2p5",
+					      "fclk_div3",
+					      "fclk_div4",
+					      "fclk_div5",
+					      "fclk_div7",
+					      "hifi0_pll",
+					      "gp0_pll",
+					      "hifi1_pll",
+					      "gp1_pll",
+					      "hdmi_pll",
+					      "vid_pix",
+					      "xtal",
+					      "axi_frcpu";
+			};
+
 			clkc_pll: clock-controller@8000 {
 				compatible = "amlogic,s7-pll-clkc";
 				reg = <0x0 0x8000 0x0 0x1e8>;

-- 
2.56.1

