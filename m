Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798558064;
	b=g204yzkE45rCDCD8dN2U4o5ENZBMmn0pph+sk2rV2piNWN7i/lDJHCkXujAhxBqxb1Td
	 CYyb7jHDCMTve3cqceWOMwotjhiYxIGEZjkSwF58AJ9/dhG6rDvlIoADPUZ2R7R4W9Igr
	 TnDFNRoEW92JkF1REec913l28/zZU9TBjq+xfy54KzeMpgsaGWWvchGQ8JNXSnAFaWC3N
	 soOlD51Ox+bx2zt7QCeDee3fFrF/Z43dzLsj8MxblyMoYT68VLxG7NJ69aiFkVLkjMGoq
	 66J88AVrNojOzz7ZZYllRDNJoScvsQ98qNwiKSnxAQhyLVQOAowHRGtasCsOJvBj7UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=07+SttDjS2Mo5wdzsrdMVXmZCIYdKGBk2mxvduqGQ0c=;
	b=wbAc6B/nLmSNWix+Iwrsv73QZyQ6RxIipY/KJgOSrIw1nhy8gNdzH3kzt8eFOOwU+4Yo
	 p1PP1OHUXBXsmTY//0kIb2vXz8cVDwYPYh7slFUgDYoBKDG3Jk0eixOGJpAeEFecvMNYG
	 O1Ke3y6ijVN9Pr/HxzGRZeVAAnlrO+QGhkhQ4c8ZDDSWTHyDoXdOwZGHg4OUADyQxKrL+
	 fSkD+OyPsGpmZxoC9BF0ZMYK42Xfqx8//Q4oolpn8VOy624JsiOqslG9wL/wXwqqzh/bG
	 j/bNJfcw5sPoqvYhMmyeItGhXXVWQq/XcCfSRDVp2NOmJRLjlKcHSnPOyWtiTMkt+xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWgaQMkS;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA421606A6A6
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 15:27:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA421606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWgaQMkS
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bf3936422aso14243325e9.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 07:27:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798558062; x=1799162862; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=07+SttDjS2Mo5wdzsrdMVXmZCIYdKGBk2mxvduqGQ0c=;
        b=fWgaQMkSqEe+0OPzSBL0QrGh5Rmjmg98Nu7L6m67+o4kXuTawVtgRmRpt5c/ewbjso
         lwbUHqjmFeSb/dU2Y92VYD5yFXS8J7HLpxbx+vWe/7jwkWNF9bNZ1eNSa57hz8gZbQOD
         fapbSBMQalbOFEAxwOjX4EVTYkkTWyl8+GWU1R13Gt45k2aPmIWbu8Wez3UG/lNrrWWU
         uuQ9FJdBBOdLm54Kx9omMjoqU9nOwyLWbUCycvhZ7W7FgL7WHtvsM15CvuVP1Ntlyh0C
         51T8wG/JngWJihcINTvD8SI4FPpH3NDvm//plDxNKyrpHIURMGWmUvy4XwC9qlBVo3Cr
         NqzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558062; x=1799162862;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=07+SttDjS2Mo5wdzsrdMVXmZCIYdKGBk2mxvduqGQ0c=;
        b=Pev3nI4kB3iKxL7MDA8ieNEUgcDFVEgi1fXNOtBFikJr9HWyJPxcWsdY1BJUk2nrqE
         rBPMYO1gzxmmWBwqTKyI+adZWk7lg2dD3BXEsRrf1RIxmF9mN7o934+0Em2fHKZX+kUz
         ms19eTGDcBMD9ACS6jTXTM+B8raq/n565uMD3tztYA0Ax77MKNCEHusFyXPP4Hya0krl
         sL0GT92B+lnXGzbocPzCJskjcivYDK1Y7ZYjiZpLmm19WGl+jwCXWT0Vwj7HMFLLxCBb
         IFNLyH5BjxFGpT8UNB/NACU5cZO/G/HQHlzwlVTqHJNvo8zrO1J5bNRvK7fTcdK16csj
         uHhw==
X-Forwarded-Encrypted: i=1; AL+hErFeCT1R43Y7eVrMvmDAvQD5n6uAeF4VN6WZrW/zTA9yhgAK8BsPvhRNWaASLPZIcWFp8KYFXIjGHaS8@vger.kernel.org
X-Gm-Message-State: AB4q+uFKDkEXRPGDCFc0tseBmIynG+gZUERsuL7RA1w+fC1rt4I3OmO6
	0cvjsYPuhslBelKWV6uBVUAEMLbhTNWlidAU6VxU+BMRJ/5UfETu8amt
X-Gm-Gg: AZFdTZd1A64J/AVx63AB8ch0lm2yHDxffBr97nlfBTIrQhkPwCLIpPEigIhEjLtsfhI
	qmgr3JXzxWzFz9/gLXOKVOlTuQ8Sg9+mGkvTFLbthWsN6AfWPJbKWjmu56JNANDPrLiJYtBuHJO
	fz91eTP6cfQSsR6QvXtfiFsQh8+XfzEuosdElpxIlGPm1d46+JlIGdqrGuoLxX8QZOiEgdswE1X
	DhNVXAWlgM/ztOem2RuEFd4bCnlaVRSA41MLdkJxl1DdYJdLQ5WWkDshCKEUM5faFNSIeo3kpH1
	JVZ3EcGt8I9iULTIFjYKWxPImYTFei08RIXTs8y4vv4Gf+T9PW+iNuf7ho+OTJ+uDCfepvHxWyf
	+x+ozu0vsyZYrlksICpCTSIWxA1GSw5jBhGdAWEdBs6UuqdT9jYtSSHYH5sDNV9DUDOesowdVu6
	UKI6kDid/q2tz1DOGaDHgbq9plyrWRYiWRYP0YtnqAEwk+uA31yKuPdeC1ucaYS74YN1gDGIds6
	15ulfmeiYaNAVKc53VFUHHGBzcz9WLNc6J2GinvD20Uxu+KRRhlKAa+lBRo/9U6E6AEltFbhWM4
	FPDWkmamv/yc+vxu++WJoNBrldxwMwLtvtydabgoaMNTLhTqxLdgZQw=
X-Received: by 2002:a05:600c:3ba5:b0:4bd:b4f2:261 with SMTP id 5b1f17b1804b1-4bdcf8be6e3mr357445805e9.8.1798558062058;
        Tue, 29 Dec 2026 07:27:42 -0800 (PST)
Received: from [127.0.1.1] ([2001:861:3201:3d10:21d4:3664:9500:2a70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm351781875e9.2.2026.12.29.07.27.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:27:41 -0800 (PST)
From: Gary Bisson <bisson.gary@gmail.com>
Date: Tue, 29 Dec 2026 16:27:24 +0100
Subject: [PATCH 4/4] arm64: dts: mediatek: tungsten-smarc: add audio
 support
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
Message-Id: <20261229-mtkaudio-v1-4-07b0e52667f0@gmail.com>
References: <20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com>
In-Reply-To: <20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Alexandre Mergnat <amergnat@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Trevor Wu <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, Gary Bisson <bisson.gary@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798558057; l=2354;
 i=bisson.gary@gmail.com; s=20251201; h=from:subject:message-id;
 bh=jZ5OHnBLSYaNfS/n77qcFk67ROtV2YIUIY57W4mnsxM=;
 b=JVwrsC6rUXZtB9zEETp3jlnvh/SxEK991Bghs8cKvM1ZWr0WDyv3jeyrHrtv8IkjSKY9xnGMW
 /MKd+4LWbw9DqbZcILsfP51pl0WujwzTVyaDL5yduz/rsWwbwe3x6Ph
X-Developer-Key: i=bisson.gary@gmail.com; a=ed25519;
 pk=eaOrLwovHUZBMoLbrx+L1ppj+AH+TfgxkVhIEyrhkeE=

The Tungsten510 and Tungsten700 SMARC modules have a WM8962 codec on
I2S. The codec and audio front-end are already described, but there is no
sound card to tie them together.

Add it, with analog playback and capture through the WM8962 and playback
over HDMI. Capture shares the bit and word clocks of the playback
interface, so set up ETDM2_IN to work with ETDM1_OUT.

Signed-off-by: Gary Bisson <bisson.gary@gmail.com>
---
 .../boot/dts/mediatek/mt8390-tungsten-smarc.dtsi   | 50 +++++++++++++++++++++-
 1 file changed, 49 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/mediatek/mt8390-tungsten-smarc.dtsi b/arch/arm64/boot/dts/mediatek/mt8390-tungsten-smarc.dtsi
index f2ad9265be31..720b573794f4 100644
--- a/arch/arm64/boot/dts/mediatek/mt8390-tungsten-smarc.dtsi
+++ b/arch/arm64/boot/dts/mediatek/mt8390-tungsten-smarc.dtsi
@@ -233,6 +233,9 @@ &adsp {
 
 &afe {
 	memory-region = <&afe_dma_mem>;
+	mediatek,etdm-out1-multi-pin-mode;
+	mediatek,etdm-in2-multi-pin-mode;
+	mediatek,etdm-in2-cowork-source = <2>;
 	status = "okay";
 };
 
@@ -541,9 +544,10 @@ hd3ss3220_out_ep: endpoint {
 };
 
 &i2c_mux_gp_2 {
-	codec@1a {
+	wm8962: codec@1a {
 		compatible = "wlf,wm8962";
 		reg = <0x1a>;
+		#sound-dai-cells = <0>;
 		clocks = <&topckgen CLK_TOP_I2SO1>;
 		AVDD-supply = <&reg_1v8>;
 		CPVDD-supply = <&reg_1v8>;
@@ -851,6 +855,50 @@ &scp_c0 {
 	status = "okay";
 };
 
+&sound {
+	compatible = "mediatek,mt8188-wm8962";
+	model = "tungsten-wm8962";
+	pinctrl-names = "default";
+	pinctrl-0 = <&audio_pins>;
+	audio-routing =
+		"Headphone Jack", "HPOUTL",
+		"Headphone Jack", "HPOUTR",
+		"Ext Spk", "SPKOUTL",
+		"Ext Spk", "SPKOUTR",
+		"Headset Mic", "MICBIAS",
+		"IN1R", "Headset Mic",
+		"IN2R", "Headset Mic",
+		"IN3L", "Headset Mic",
+		"IN3R", "Headset Mic";
+	status = "okay";
+
+	dai-link-0 {
+		link-name = "ETDM1_OUT_BE";
+		mediatek,clk-provider = "cpu";
+
+		codec {
+			sound-dai = <&wm8962>;
+		};
+	};
+
+	dai-link-1 {
+		link-name = "ETDM2_IN_BE";
+		mediatek,clk-provider = "cpu";
+
+		codec {
+			sound-dai = <&wm8962>;
+		};
+	};
+
+	dai-link-2 {
+		link-name = "ETDM3_OUT_BE";
+
+		codec {
+			sound-dai = <&hdmi 0>;
+		};
+	};
+};
+
 &spi0 {
 	pinctrl-0 = <&spi0_pins>;
 	pinctrl-names = "default";

-- 
2.43.0

