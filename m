Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796009062;
	b=D8/Qn413dJe4WTwYsU9agz+vKp3eSs7RmUj7rPNw35yaxb6vTZdo1v6on6CVgtdU0ONt
	 9peh9ccqRHYk1DiJG7MlXZYni9087kcEp/rZGlILFfOKKwzfvND7dME36g6jU3fNnvb1c
	 a4ljPWYPHN4uWaSMki7OcdjS3DwlpjCYR46hlmDpVS/cVBNXpxjGt04Xheh3iJp+xYd5X
	 yc0jhMZJWCXM6kScHrRUnZRh4pyZF6D8Y2FY8iIw4FyPTJWqP8oTK/DTemjv/jngxBBLD
	 JJo/XlKHmFMUeqDhuAeXI44AbPGqjQz/Cr2hKoxy+E9PAytdoc2npT/IpV0jegshQfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796009062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KjOU7YARtrXAbkjxgoW/D83MupO/fBHcHqOARUheMbc=;
	b=CAv/VJOsS+5Ewhk0JV/P7j51D3H/oY6TimEiwmvpFGZYgElpNLr+MButEeo7kBpMY7wd
	 rrlsuSqJpqf+HQTFsUcZ4w6Oyu5BvVW64tVm5IYEBQh8YMpW92fS5O5+1paiKFFL10vRJ
	 FmSiqlLY8mt87PTDSBnjuPolylOAmqVts53PRF9jn+JakoXNku1XY0XsMSdgDshvOXfx7
	 fpOuskbd3CKNFhilZzowm5V8BeK8+7YrzdFSs5KuYB5w31gKgKU0vGX/cYQEgZNN/pt3t
	 8FJA8hU+QJastucSGjdwiPTuKWn2qGBtVhdbdt1EF24lsUWxOVUnS6mav/FbJassnUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iJ0KXfti;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C8D9606A336
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 03:24:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C8D9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iJ0KXfti
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso1382761a91.2
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 19:24:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796009062; x=1796613862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KjOU7YARtrXAbkjxgoW/D83MupO/fBHcHqOARUheMbc=;
        b=iJ0KXftiaWJbiNxhrObk97PgqtEN6JUmK9R+iG4OJ1yB5B9fFIEbz703KfzGbIF890
         ZRH+AAiNFqZtNqasiZbReXNo7uJt5ehWZOlUEzQ843e2mvV9tPJ3pl97MAU5794ixPUH
         bWuhL6eAAqPvee5fWjQ+d4ta7HODV7325eazKDux8EgogrO9Q1o4HsQhqbX6S30Ed+Lr
         t3q6aYu1jqTQJ3wgUbMnuTj58YRZpVasA+GtqIOOUTMbd5ym3mpDl4B7ZKjYMYn2rgIH
         /4PE3wrMwobIbuolJyBQm+NDgBRP4CIujknFTi+CU/ptS8nrJwcIv/BTjCeaD2ubVF45
         99vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796009062; x=1796613862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KjOU7YARtrXAbkjxgoW/D83MupO/fBHcHqOARUheMbc=;
        b=MwTyXJdZ4vksI6XQouo9vsBPb6Du3FEn/HO8lBkAD64sSt/nRkWdzmGCdvDre4ezoV
         oqAYeWTqCVkfiq/ExO8IV+5G+AsBU54C8JLdz2gQsEwrWTPYNn3Py0ibFF0EfJlW+YiC
         k7Z7ZinFq247MLpgrpGiV00WLasZ7pIdRAmNZkY6z5m45p4nApHCPV+DQ/DDT3VYDA5s
         YEVcZB20cLR3D9OhXMWfRyWCeU32imsUSWp18C62lwF//LFTWgp8qc5z3jiWmxQeA22U
         lISoameAsEnvWuoSriWxlTYjucM6YcA7HzvyyGgoV51ak4W3+8xWmS2xcqnKJMCUyIWM
         m9Bg==
X-Forwarded-Encrypted: i=1; AL+hErGrkY9IJefatJQrCtxB5E71XnyPx+Xxxz52pSVQi6+L26JfHs80/sY4irLWg/d200d4YKi/r61k11YW@vger.kernel.org
X-Gm-Message-State: APuU4Z/oBEEYdwXaZsOMhn8QRnrgpuK7I/qgsfFcKdA7b4vAt8uTFMT3
	pdCF4C3OOJ8T2eVwMhOH0eOGIkjlpiP0SHL4N+JdlY/qshIjuj1PEfhj
X-Gm-Gg: AZFdTZfvhvh1LOrqG5K45NQ8IdR1u2zsggvfNxMFccs2D2nV01DSM6BeP/7qPOVlFOA
	0P08Bxh828sbsNeQAwgkx5sSXIUlfRnA04rENqSHAhaq07vxhmFs0aBGz8lrZO6Qo6g3TIpU1/1
	nQE2CDeiMG8Ep9AW0MlTdj+mN/Sh9uJ/qqcjYKAasSfOgLchMvCmS9emIJf85lzgeRQq9pX6wWW
	ugbYKlVYp4VxJdZzk62rtXJaL+3sn02EOLDSAeaE60HoGINdYyECZHuEoYzO5j0YLeRjG6tUYkf
	/6WTIFomXGY6sTnb6olnJXUOvoV1v1lCrCi/hi9/8DvfdTjFqhHan/W3/PN225SVR7WSmR/oOzR
	2f81jy64fePfDiOyx+ffBmxPZQI/bEnl0QfEzCIwcrWlovGvtNCuKVDpSi4fsLYc0JbHVKiTe77
	0ESVeJk3BoSeGtHgybrOw38MpWcEJcbaIDMHuJjNDDJQS+nuHvmAth2zYS4Mf80XJvIy+sOI00R
	gq+EC0f2ycoMFr9w6MjJC0jedIJfJvW4tin0y51YIVmDQKOgImiTHhR3SL93x2aIAgfMk/BX6d3
	dqt9NXpv5XK6dc0Y6N02pz/InKBjQdhm5xrB7kVq4WfNq+JWK2FMkYhjbTmRvl/f7fZLpIbp42Q
	lvr9WKIwvX9I=
X-Received: by 2002:a17:90b:4ccb:b0:3a0:7261:d58e with SMTP id 98e67ed59e1d1-3b41c8dc8aemr31953218a91.22.1796009061898;
        Sun, 29 Nov 2026 19:24:21 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b409330ae8sm53207150a91.7.2026.11.29.19.24.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:24:21 -0800 (PST)
From: Zi-Yu Chen <zychennvt@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Zi-Yu Chen <zychennvt@gmail.com>
Subject: [PATCH RESEND v12 3/3] arm64: dts: nuvoton: Add I2C nodes for MA35D1 SoC
Date: Mon, 30 Nov 2026 11:23:46 +0800
Message-Id: <20261130032346.1720769-4-zychennvt@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130032346.1720769-1-zychennvt@gmail.com>
References: <20261130032346.1720769-1-zychennvt@gmail.com>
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

Add I2C controller nodes to the MA35D1 SoC dtsi file.
Also, enable the I2C2 interface on the MA35D1 SOM board and
configure its pinctrl to allow communication with the onboard
NAU8822 audio codec

Signed-off-by: Zi-Yu Chen <zychennvt@gmail.com>
---
 .../boot/dts/nuvoton/ma35d1-som-256m.dts      | 20 ++++++
 arch/arm64/boot/dts/nuvoton/ma35d1.dtsi       | 72 +++++++++++++++++++
 2 files changed, 92 insertions(+)

diff --git a/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts b/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
index a029b660e8dc..488567f830a6 100644
--- a/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
+++ b/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
@@ -57,6 +57,18 @@ &clk {
 			   "integer";
 };
 
+&i2c2 {
+	status = "okay";
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_i2c2>;
+
+	nau8822: audio-codec@1a {
+		compatible = "nuvoton,nau8822";
+		reg = <0x1a>;
+		nuvoton,spk-btl;
+	};
+};
+
 &pinctrl {
 	uart-grp {
 		pinctrl_uart0: uart0-pins {
@@ -100,6 +112,14 @@ pinctrl_uart16: uart16-pins {
 			power-source = <1>;
 		};
 	};
+
+	i2c-grp {
+		pinctrl_i2c2: i2c2-pins {
+			nuvoton,pins = <1 8 4>,
+				       <1 9 4>;
+			bias-disable;
+		};
+	};
 };
 
 &uart0 {
diff --git a/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi b/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
index 7228ad4735b5..28488889f564 100644
--- a/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
+++ b/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
@@ -372,6 +372,78 @@ uart15: serial@407f0000 {
 			status = "disabled";
 		};
 
+		i2c0: i2c@40800000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40800000 0x0 0x1000>;
+			interrupts = <GIC_SPI 13 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C0_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C0>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c1: i2c@40810000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40810000 0x0 0x1000>;
+			interrupts = <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C1_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C1>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c2: i2c@40820000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40820000 0x0 0x1000>;
+			interrupts = <GIC_SPI 97 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C2_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C2>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c3: i2c@40830000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40830000 0x0 0x1000>;
+			interrupts = <GIC_SPI 98 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C3_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C3>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c4: i2c@40840000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40840000 0x0 0x1000>;
+			interrupts = <GIC_SPI 123 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C4_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C4>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c5: i2c@40850000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40850000 0x0 0x1000>;
+			interrupts = <GIC_SPI 124 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C5_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C5>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
 		uart16: serial@40880000 {
 			compatible = "nuvoton,ma35d1-uart";
 			reg = <0x0 0x40880000 0x0 0x100>;
-- 
2.34.1

