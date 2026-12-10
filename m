Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914731;
	b=rG0bcWx+CYGJUV4DiV4ooKQ0i3CvjwEub9C34ZNRP3K0nBL1K7Ud3Tr9B5uerw0WmTp0
	 OZSUTzxLRSRGzB9uRkISU5CAy4PB0sTAR3bSklhFS8RW6nEC3oSNThx34Zetyk9j+/1vq
	 VUhr7ncUtOafPPuKiiPcBPb+hyNQpXEEbAF1yPwLt/2+K06bQZcm9qvnH2InL3zr8TIqA
	 8nEZ46yZNIoEWHQsQjqWIxDJvUxsgPistpN2c3MKM5JEvk+6snC/vu4/GTjU1Ey3bVmnc
	 L1t7BQEw6WogKsDU93V5RyOILYGR4a+Z1wkdcb4wQJfPVVd9z6hOKV46EkaOBUZc0Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7hr89yFt6FZZjkvgQiBg+Hojrtk5HapYcLmpFXVj2XM=;
	b=IEdSAhzhN+p2CPlX8SsqV3/siAwBqlEZalivtwIiHC5SSPqcFWS2bE9dfWtuiDzaw6g8
	 7a7xx+fjNujtECDD8M2cZmWRDoaP5GUEHtv0GVbdz8ydHLMopeSKSucrts6Ok+1Xq/Xas
	 QjhPcydhLDvzsoPqABpLNB9ETF2ztPSwp7wkJqdqI3bB5BynAXu/1Q0GOHcwzswbs4xkF
	 VCazePCjacKQNcdgVj76GgR4yk1IZHGwfgobYcxxnWsQKkXgeRi9e0sTX0kzUNsBQCVSz
	 USoPdQfpeC6A0MnV5J8CmzpAdcjV9PVTdnoAC7CtW5nP1wMllYSXtFHl0wJct/CpCAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CYC4LuTb;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80C2460A5BC2
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80C2460A5BC2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CYC4LuTb
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so671168f8f.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796914730; x=1797519530; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7hr89yFt6FZZjkvgQiBg+Hojrtk5HapYcLmpFXVj2XM=;
        b=CYC4LuTbb3sMYgGtT5+Ag0EjNkdxVelxhMAI3gn1JrkrVObkCpCSfIfHjUo/KLWM0v
         CrH1NQheo3lrJeyqPaBtv4mno5RXyKvDmwdTIKAI8RnsiQai7g1Yl2X0LC6bCMijx5qC
         MpE/dTuUo7Mc//7oagt3zx8Yz1aJA+u7ezU4I+M5YAFosX94b/YSCWBCjAtrgDlMlbvW
         m6jz/92TqQfZFjk+1KODxgbC4k7M+RVzaj1tTGh60mBcq5Wvuhm6OkbA+gWwGV8hSR8P
         I9vavgtsLppvHky7iyaFFM7nVOSsCJzONjpM8nL5qxA6ztSXiEPvt3jJ8vBt/ZUpauF4
         0uRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914730; x=1797519530;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7hr89yFt6FZZjkvgQiBg+Hojrtk5HapYcLmpFXVj2XM=;
        b=ea0RLMZZRS3eaJckBdxHAOd5Slk0Aq3o6EhBne0o5T6Lom5E44W5SRc4B34hPzVBg8
         TIlP62PmbJMjc2uiPqtUs7zKvKyfZbaErOw7oxC2bhVk485p0AwRCuMp7NNoZ8Mr9Qic
         U39MNCO6JMGToDXv2i0z67IA4ceTf3EbZmCU5cfWEMR5qQ8Z23dI90To3EItavCV/acm
         T050tAfJ9bOHjD58koGZM2GcclVY65AxvHREfeltCjSt23441DErnE3IY+qAH4xd/+eF
         8Dx0roblK2MU9LXBgsRZ6EqOEXNiE1EZvM1WaKJx5u3EcyhfIb4iWWW0RK/wgQ1em5Wu
         k1iA==
X-Forwarded-Encrypted: i=1; AL+hErF66HXiGPu6ohEb1SVItN0UlQfav3QDe5VcwUz8yB5ZlqQk6gTt6lyH7czNLTbVFkHBm0Yf8gz8kVrB@vger.kernel.org
X-Gm-Message-State: AB4q+uGUg8fSgKpceSBxMqIbwekTMpiiwoJ0oHbmTT6L7qs3g0PAdZAc
	NcGNTCyM4M7Ujm2ayYDudC9FZ0C+dowKyDd+3xEt/MJP/nVfJtCn8l+tUC0ylz3eoJs=
X-Gm-Gg: AZFdTZfbOlm5ET6iBM0UMv5XcQFQq+Qxt3xVhV95+WRT2poMy2Zro0ZY9gPhdheGPWE
	S5uWjhaUoNj+jRGTEF3yrK+/ZcrJniIjxLp/+5XBDwRWyivJeLb1J/2vRDLzdhW2Lp0/pSZdEeQ
	+J/btl2r3jstwN2RLw99mmS8alLQXunyfZgVODKy5z8N8ccmknPQh9a0EpKzd9wy6F6FgYhBpkN
	omxcZYPphOWVkawfX7NIxTpOhIpsBPDEYnpPOc0xnf/LLhLJivogzPv/H2NIIggU6GnyxUNSbux
	/1HcluGDp4G8ia9bBImDEtpgUIwAcwv1d9Dgqw90TE4wI9eme0VLBsZeDwh0EVyKL8fTgXrWxiL
	mgI4sPt79JqLY9okQcMfvXNZ6yc/Mt7jeIJfRhGXRjtiV2Cs11WL3n+coELXv/P7dYshG6y1itC
	CnSsXM1PDZSsEbnPAAS6gCsw1LL+gBRm0dnj4DS4eLeyG4U8vrGYV0Q3DX64H3+G6tIR9KXIPjp
	DIFB3pZCcxL8x0QLfGy2bDF1ZSmoygDBR7rcOrjrbSif2hWu+XFPrEtfzE4udZshUCtHM6HWLJg
	J3cLOfniW0X5eYiOW/YWn0CIAitsPKphtuXUf/WP5sbY9QqXmYiK1UNGm1N/q/V421XtJ4Qsy5R
	iDPZHZiJbMIVzYA3sigYTNC2lh15Bf0nA6JYn
X-Received: by 2002:a5d:5d0f:0:b0:4d3:82e4:74b9 with SMTP id ffacd0b85a97d-4e04940be3dmr10978814f8f.39.1796914729943;
        Thu, 10 Dec 2026 06:58:49 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa84fsm13578901f8f.45.2026.12.10.06.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:58:49 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Thu, 10 Dec 2026 15:58:39 +0100
Subject: [PATCH v2 3/3] arm64: dts: amlogic: s7: add the peripherals clock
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
Message-Id: <20261210-upstream-s7-clk-dt-v2-3-1b6840d5905d@baylibre.com>
References: <20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com>
In-Reply-To: <20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com>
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

