Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875404;
	b=dqNw3hI5ptQNm4bqSHqgKJ86wEirOD2ZMEKKW6j0pjszdlwJGMZmEW+52Ax6T3tYKJbH
	 t62VpwmAgfLy967nwAoJpdH0t6JeeM6pquBi42fXrHKhrqSVYdjyn9c4xBXmGstFufmbS
	 diBkAw+VDAkmU+bsm1eLokOlQUP6eS7l8nU9sXvLCfrGeOlxx1io5Q+XfeMt0XHFpDLwT
	 z0bFnT02a4duq5IVXN/ZUpDuxmrCi7hixssj1VxVA7BTVOsZX6FjW0WE+ub5PHaQ2w/dj
	 tBQjESrGHz91D8NwcypOp1fC4n2zYH4U7bzcf3Cym9pmVPCpn9zZ3zdEokpwffm/n2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875404;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cSTm4hyjklmrS8OJCWQRLGgSqkBlq4iVyFCrs+8e5tk=;
	b=gslkV3ZltlYwtSYBhLski1QZLWg3D5q5Gld8bPA/4ooh6bO5nxRUoTRmWq43sGkitSa7
	 2dNWgBAU81lcr4mW1JqduONfC8E/paHV5wXGK5Z/6AYHl9xXCE/JLrirR+5kh10HS2KTH
	 ylZGu6dhvIaiub5PR0Tl6Cwu32OZMtIKYCeNwu3IlxRbISr+1vYuWzUCYl2UkugAvUGIU
	 oh+56tU83mogvg9LpvM+aral+nSNi3HKGzSvFmX2M50VJRu4+22uqjTQQCFZhCNtybLaa
	 ZotIrDRmIqsF6Q2qxNh798wVYDlIS3h+zIIOWlcDyH/fWtGa9GivKcCeo2f9ocSCpWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE1F608EBE5
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 17:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BE1F608EBE5
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso1298167f8f.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:50:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797875403; x=1798480203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cSTm4hyjklmrS8OJCWQRLGgSqkBlq4iVyFCrs+8e5tk=;
        b=aa9cSBKpWdfRbbLq+q8632HPw0Y64csOsXCbLz4jkPuPN9nbTURPKrTkc4tub4MDDs
         KnzENYVVwaBOIzN3sI2MLb8b5iHRQRaV24UARx7LIqSweBcROfz5Hp14HOuBkmkpjlhA
         aZrbitOUUN8/sah7cVxq0emsBtmTDtl/Lhkxg0mznT++yX3vT96remsbYO4FeiyBvHrq
         3lHRDoxvExAFqSBShrca1HmEKYVmQItRsohEf5XU6iUicL6CwXW8qnDgIry73DXpw0H3
         n+NCS79vpie8F0IAis596iJxUs+VvDmn8i5NYZO39gKghygpeGT8gq0oZLBRXUjzcZHc
         GHjw==
X-Forwarded-Encrypted: i=1; AL+hErFTmsiJRTOdt78WbbM8l2lNOSut6bgXbR5ZoDX+FG5dxEZK4M5l+hGUCc3Ltj9Q7RyzHEbyj1Zm6yRJ@vger.kernel.org
X-Gm-Message-State: AB4q+uEZdRgG8Uyy5qS4fbfpsaXiQiERSrAwAKGgZqXLPLPZXET1A+P/
	wSGabxzrgGdnn7ueeNJVht/5sUYu76qItUZYVkzTuyDBaxfoLT3CpsyN
X-Gm-Gg: AZFdTZchLSeeRPXqrgWr7JqMTgVa01WrnJfEGBEdGACc3uVH2HI5q4PTUOjpS++O96F
	0zsG6IXCFXHmg4jLppxrAeEEmZ4AG1mh8L/QfntOtr6/ZEQhqdRy+4M5Tmk7pRj/51H/Z4B6gZy
	RHNDGj+uc+7fhYRzhXqvDvliS7s3DYH8z6NWyIlNP/dXjAcXUxFNBzAD6rvEy+PnZo50H/bv3Kf
	5NOX9uyek0VjQ7AA/Jxzhe2I9wSusQ3jfq5/+2P1zNoe2xcurWryq2bY/d3cM15tuJgjhFSqyBk
	vZdwGtukG4m+S99zK2n+iLSujSQwRVgqckUyI1xOsnRCLBEKjZSm40znaBeA47TBIpIwzTX8PhX
	DFnaZGN9ticRWmSmq8HodjhSfFstzpIV1WmVuvMerIYHTSFyyB0gbB68JhNdHKFyDkmlUch4dPB
	TE4yYR3S8Kw78brGQqcV/4r9MctA2AiT1Lnfjd7A0oTzWOh2jvBQbyf64KiOgRqXOL6WrUoGTJB
	XXfhb6VZHVMwrgpckVdYHH+0nh0yUgYQuhnU3V0WTrQcitEX93li6ttTkg4uKWryLen/rY05zix
	r31SAywzlJHg9RQ5AvJ7tcDU3h2s8qqcVVDI7fds1Dg/EICxQiqbl42Q34jOSXWht8Y3wOri++I
	0es8lNRnny0pQPz3c7PL9yQMalE1XGGua1Jp3yYJRd3bEXQ==
X-Received: by 2002:a05:6000:2c0b:b0:4a2:edb3:5d45 with SMTP id ffacd0b85a97d-4eee443a906mr13916700f8f.41.1797875402595;
        Mon, 21 Dec 2026 09:50:02 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm13643536f8f.58.2026.12.21.09.50.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:50:01 -0800 (PST)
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
	linux-amlogic@lists.infradead.org,
	Chuan Liu <chuan.liu@amlogic.com>
Subject: [PATCH v2 2/3] arm64: dts: amlogic: t7: add the Mali GPU
Date: Mon, 21 Dec 2026 17:49:57 +0000
Message-ID: <20261221174958.478862-3-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221174958.478862-1-tanure@linux.com>
References: <20261221174958.478862-1-tanure@linux.com>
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
index aacdd0db1ca2..75e6498e7d70 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -241,6 +241,35 @@ scmi_clk: protocol@14 {
 		};
 	};
 
+	gpu_opp_table: opp-table-gpu {
+		compatible = "operating-points-v2";
+
+		opp-250000000 {
+			opp-hz = /bits/ 64 <250000000>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-400000000 {
+			opp-hz = /bits/ 64 <400000000>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-500000000 {
+			opp-hz = /bits/ 64 <500000000>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-666666666 {
+			opp-hz = /bits/ 64 <666666666>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-800000000 {
+			opp-hz = /bits/ 64 <800000000>;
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

