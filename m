Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330978;
	b=aIFoNmE0vEE82Y1LiTzP2FEwkvdz9++ZZ3ztS4V5eIQtjbJ/OOn7j/N8xzf4Jwn9jZE+
	 8N/W0PcXPgjLpipzagIOktd86w0JNQrqt30kT+sS9j9p16z2xk4+I/X33CiyQJANte0Kd
	 +Xh+XQy50VxrJCCRSx8MBaNC/W4YMikKGocPqB2PUlcAnlDy1mRSFgSZGkozqG+oGGlxA
	 M60CJCz9A8d5nmugDDxH+XGVNHvl812JkVW2mmqk+TdvadPr/H6gs6IHvybr4IKAjZr40
	 PZ3vvPLO/QEIDP03omqDGV6/SoYZZEevg8AbYY8+XyGM5fQulPNhh8qjeb2xvNLepbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330978;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yucY82lDO5Q4Enpxor38oEhe6DAOGxTfa+Xtli6CkmY=;
	b=hc0dW30mr278fdq2JS1TG0W5B2vI253Jb5hB0xiLAYIYe1ksiSzJY4EhPwvpYGXjUHDM
	 O2o9X36BGrLdks3RFeslCF5L9y3oJqtspDlPLMvzqjD9eL79H48SDdVTud0qZxowtG8HD
	 2uKpsfy/+IFBs1TU9c/jGgZc8REoKyTdJLYfe4dVLVGQTVyuZZP1uuqNd/dmG0moJodPA
	 Mvnrf0r2og5HaF6nO4gbb9whDgQqaBzjFdwQmF6sLfRoOjmR577VYJgWXXuY3aZv3pubo
	 /C98/95OpsY1lzRQ0BIOlIAWPK5msAu0+MdPimgbrlcinjJ9h36LENhcSxA0KQe5FGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D08A606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:36:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D08A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a9be758734so366572f8f.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:36:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330976; x=1797935776;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yucY82lDO5Q4Enpxor38oEhe6DAOGxTfa+Xtli6CkmY=;
        b=tSivBrPr//0ug7wwRBzFb9tPWqv2yHW6M9+7xpxXf2Wg98F5FRg7Z2oKNXCG/KCrun
         QNBBkklNHXGh9yX/gDyExGF32j85yqaZzttww77digpMGiCrDBe2lv+ywdcl2C0Phv7v
         YX4f/yMPbbTdbzsYwQbuMvmYJsq6DnwBueWdfNVWrZqPc0FhkC+iXuwQUeKY+XIt5tfp
         88YdVkUg9aRn+CG6YVWa4SNjZX8LhwIJ7y3Wv3alXNal4DUTENmGmYaLsYkPNHOqMMyi
         o9i3DEBgGM4queLD941DGRG6MasbPkFi6vrUCua63C8MEyGl7i7hIFxanSnQlMWer3vw
         Cjzw==
X-Forwarded-Encrypted: i=1; AL+hErGnGnMP+DLlpEVole4UwoNMjRcdpg8nY+8xe8Jd5aL4ZiWCeREBZ7kIaTMX4lwcLuAyR3QT7uqwqqdM@vger.kernel.org
X-Gm-Message-State: AB4q+uFcsm7tGi60WUZE7Id+WfdNUQcsflypf+Q4+9YPsgoZS+ejS460
	mc4MdmoH3yqkn3fqfYIwmMK6cQuu1zBaJxHawT66zDHCgjiNft5YiM6B
X-Gm-Gg: AZFdTZcXWAOVnIyi0MGPc2b5TcuoS+z/TYFyTTAtgH0Qe5CApwKlmHL3frBJyHMlVyO
	32kNfKyQSp3mTGirclo8q+1UEhcwh8ZNXnsiVDLfxaicOaX8hpeofWw4DJeRraj90Ma5gABBy2f
	R1fbhHLAi0aZMBpmSsRL6Y3W4KK03HCJ+APDJhmv3rfa0jpRmTtg+pQnGJqpAB1vOrteacaKmrH
	ewXt4uzgayBA1LCorx7QrAeVdG7Ddin7fBX3Aaf296w5YyIwWL1gG2KALDnKn3DS9yT86gdH8Br
	+UC9/hpapBjLnV+doMZzAESv9BF2i/ERMQgO0vcyjaOkS9th0qvyFXQ3cl1QxLTe9ZPcd8lr9ts
	Nfgwm4tVCsr90L4aBj65u8TYUY1Zi6BOImNM4WY/OTfkBujG1jZpA6Z4fZb9C4PDHRgbBqpqV/D
	iXF5SDpMcJYERbwdRKC4fwVKpXjJGo0xklcQrrhqQwd+PXxuSOsNuRygTwvGsUOGov2G/sWvczm
	NDeaf7cFloa5irXJ0iDljr6G3fBgjaz4TyOnPBv+xUn5uEnRoIQpdRFmKqCeMd1ho3uU+jk2ZJi
	xQS8d2wcdTPN0ix6acPq0zl1JzczoEauHP82vaiQ78ZHE8V7s+jv7MwauoPpJ5quMXm8uMemuQk
	7YUY+fOXkxw/FosdH0ocuKRfcK/+CvuADmnsQF4YvsuR/7Q==
X-Received: by 2002:a05:6000:1a8d:b0:4e5:11ba:915e with SMTP id ffacd0b85a97d-4e9257de739mr2899787f8f.43.1797330976392;
        Tue, 15 Dec 2026 02:36:16 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e977cf782asm2611452f8f.6.2026.12.15.02.36.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:36:15 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Steven Price <steven.price@arm.com>,
	=?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH 2/3] arm64: dts: amlogic: t7: add the Mali GPU
Date: Tue, 15 Dec 2026 10:36:10 +0000
Message-ID: <20261215103611.49320-3-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215103611.49320-1-tanure@linux.com>
References: <20261215103611.49320-1-tanure@linux.com>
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

Add the Mali-G52 GPU, its OPP table and a GPU cooling map.

The GPU is cache coherent: the vendor kernel sets its port to ACE-Lite
coherency. Without dma-coherent, it reads stale data and its jobs
fault.

All OPPs keep the 860 mV set by the bootloader, as the vendor kernel
never changes this supply. 285 MHz is left out, because switching to
its fclk_div7 parent caused an SError.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 64 +++++++++++++++++++++
 1 file changed, 64 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..c44828d76ab6 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -241,6 +241,35 @@ scmi_clk: protocol@14 {
 		};
 	};
 
+	gpu_opp_table: opp-table-gpu {
+		compatible = "operating-points-v2";
+
+		opp-249999996 {
+			opp-hz = /bits/ 64 <249999996>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-399999994 {
+			opp-hz = /bits/ 64 <399999994>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-499999992 {
+			opp-hz = /bits/ 64 <499999992>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-666666656 {
+			opp-hz = /bits/ 64 <666666656>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-799999987 {
+			opp-hz = /bits/ 64 <799999987>;
+			opp-microvolt = <860000>;
+		};
+	};
+
 	soc {
 		compatible = "simple-bus";
 		#address-cells = <2>;
@@ -885,6 +914,33 @@ hevc_tsensor: temperature-sensor@9a000 {
 				#thermal-sensor-cells = <0>;
 				amlogic,secure-monitor = <&sm 5>;
 			};
+
+			mali: gpu@400000 {
+				compatible = "amlogic,t7-mali",
+					     "amlogic,meson-g12a-mali",
+					     "arm,mali-bifrost";
+				reg = <0x0 0x400000 0x0 0x40000>;
+				interrupts = <GIC_SPI 146 IRQ_TYPE_LEVEL_HIGH>,
+					     <GIC_SPI 145 IRQ_TYPE_LEVEL_HIGH>,
+					     <GIC_SPI 144 IRQ_TYPE_LEVEL_HIGH>;
+				interrupt-names = "job", "mmu", "gpu";
+				clocks = <&clkc_periphs CLKID_MALI>,
+					 <&clkc_periphs CLKID_SYS_MALI>;
+				clock-names = "gpu", "bus";
+				assigned-clocks = <&clkc_periphs CLKID_MALI_0_SEL>,
+						  <&clkc_periphs CLKID_MALI_0>,
+						  <&clkc_periphs CLKID_MALI>;
+				assigned-clock-parents = <&scmi_clk CLKID_FCLK_DIV2P5>,
+							 <0>,
+							 <&clkc_periphs CLKID_MALI_0>;
+				assigned-clock-rates = <0>, <800000000>, <0>;
+				resets = <&reset RESET_MALI_CAPB3>, <&reset RESET_MALI>;
+				power-domains = <&pwrc PWRC_T7_MALI_TOP_ID>;
+				operating-points-v2 = <&gpu_opp_table>;
+				#cooling-cells = <2>;
+				dma-coherent;
+				status = "disabled";
+			};
 		};
 	};
 
@@ -986,6 +1042,14 @@ gpu_critical: gpu-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map-gpu {
+					trip = <&gpu_passive>;
+					cooling-device =
+						<&mali THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		hevc_thermal: hevc-thermal {
-- 
2.56.1

