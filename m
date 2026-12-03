Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313456;
	b=m5Td0YN7H4FPxbek1oLNhkPraxcjL62avZZM/8DOf+mP/JZLJsm572/tQCIWcqAa0Rav
	 kwreRNmefvMiNoIyS4JRaEYbey50oP2ax4o/RGZWdabg8IjcJAQznBePK+/f2Zpvxnw2u
	 S5c3YEGy4acPfXPqzIPD7U8uGY1ufn7aACl1NXcw/EAzV9tIZZrCuUaZ08mB3z3suaM3+
	 Kwc3Ho8JRh2HJxTFFdPbp3BxAh3QTkYYv7/sUwP65c2lqnkZLDbGOlSHtq/ACmbVYEQwX
	 9nMVS+lNw4/Jb/YsVvAnvkLn+2eJhGt7z55VPMsJ6t07KujzcVewiEXlQAj3/h9/OLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/X1/hjIs7oHhkGnE8xLoaZGtPHst9cVuk46qi7F4an0=;
	b=WqoMbhJjLPRt/lEWCxFxl9pKQc19D/TeZGYjaukF7FyR2l/QBU4Ezpnyy674q4pMW27R
	 VHdVElAfbfTOJznjqEVRQUJQ1XgmQeYwStv0kyGUHn9rnoaro9EBzxKnKwpPUaZB45XCd
	 OvAVE9oYtmWuUa4qK9afxnw5w2C8cz34JjJGOZMarhXq8LeikF+SWA8j9jttHJWutT+yi
	 8qhnudKHt7SrV9hw6Ruc1qTVWN4BC93ocEvzTZWpAjf0NBjqm8b8l/QPWPyyC4jA8DduB
	 pQvmwwv5AMIdaGWLXP+L2cZo84BahK9gTK+hWuVLJmzcy0wx1i2fupDBIU8dVy/70Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XwJUFxTb;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 596BA606A6A5
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 596BA606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XwJUFxTb
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6bc0eb8c77dso5809937a12.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 07:57:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796313455; x=1796918255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/X1/hjIs7oHhkGnE8xLoaZGtPHst9cVuk46qi7F4an0=;
        b=XwJUFxTbbg8vbkkCDlhfYAe3Pasc7mRkmX//mQykZocRoywcLi4C5ZZLno6aOY4n7a
         9k866iF5ghKji0mnyMdVFcCijsbYI0wUq7nSwBv6F6I7qPYj3aT/05igtAZox9W69aYX
         7OBSWkvyE1xRA729FwjIikrSWkUicGBl2CKj8FcHvmqLd3bV6HaYN8XZa5M8/+W4mzC5
         dN8a3D1mfkoam1juLPKb5SvRFpO1Z74zZuTV+5Mh153qH+leM6fkMEcr19tpZEGocFIH
         70lVyRXUfQRgRE1dAgmyU/Pi89UJ1+F2cgipMuNEj7cUJfSwYZXoNbObV/R+hwv4VWNK
         inyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313455; x=1796918255;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/X1/hjIs7oHhkGnE8xLoaZGtPHst9cVuk46qi7F4an0=;
        b=sMnd1epeAA/BMmP6YrUrHXbqlPq+utmOe8KsQlV3W5dKtAKIw6+63vuk0cTfgS6Vbc
         W4ZmwGWwbdUoihx06gpU1EF8O1VEPIJgX/zXFdgZOO4CmFtUS/e2iqb6ZcRuRY01v8f+
         tzbx13AKSUWQz3gcs+xdpg5PphCaGG1F8RhLMJefPUbpa7iTc9ByjtJCKVt3geI4+mjo
         m9Ic7369kNyQJnwQr7HqVi9dc53YGVyX8OIc+H6sD+VBeVZJwM2sPzHGQR/p77E5remE
         EySj+wiq76409expgjD83LcG3MSQYy8ZAkEuWxUNLqSG4C/9BpztvwUxxanzskZYWAQr
         h8kg==
X-Forwarded-Encrypted: i=1; AL+hErEjt/zyWLAPQte8V3ZqewNtiLMHQK3Ac80vhlsv8yaJab2aNWKzVNWjYmksGyYgqwzsxJtlpoWdiakW@vger.kernel.org
X-Gm-Message-State: APuU4Z/hOzmYyBWNGb3hvwfzaOMt+d1KH8PhS7HDBUNdzcMEM7uljkaN
	0H9BMERP3G7Inu1JA1nlNFRDMj0yCVjtWvey9hTLk1MUy/pVp/P2ObzF
X-Gm-Gg: AZFdTZcPRUjtbQCVVgau0glK7OcINE1t/SSdaytehhL/iKjP2PDIHIqXFWhRworKgfq
	QX4cdOMX9og0X0ghdjFzDDcRS/6NPCqwt852IZMNy1yK4x03BqXw/9gVD1k/ec3K/QjNirHYwkK
	vwtWUBUWhGRMYOwyvbMimIWbdmLkwKFR6T7I+YfQ7xn7ogXvghv6lyk35+FcMukrRFbTiEFeT8F
	0I+e8SASeh7pwdjvOBKncc6Y4gYxcDc9g/yhYj2vymoRrvlk4IbbflfA6CnSRiv/wNP5XDYSRoF
	z1CAxV5+DNfXGnFtCcphKixH6/T00V+GxNV8B0aISNx7W6xINfI6IQrPDDn9C21V84OUuwX7udI
	7liwCDQqE0jeZivrfVNLOe+OpiwWkxWdskpXk/Usa1h1N/XAQVQLl1v14JO1s1uecdXm6zae6aE
	Wo6iF1XwyjK7VMf5ckhcbmiaf/AhwEOGWclxLpMDvPBW53ghGmBZ4Wu5AIEXmc9lOr4X2tu9G11
	0ddj1ECSFm2jaDqBuhrN/FTWhOifBsBMHyw/8j/etOHkcKBf9EwZO38WlbaJX70uUv1vhctJqV+
	0ti/nCrk++YACUuizttrbC/G9rSdBDFMTyKFViXMRx/Ak8QdCRX9KuggFiEIfereKM/CAGx+R//
	ZeiV4i1Me10r/5a/NUmMURyKXz/m2TnYhHItEs4XonEte
X-Received: by 2002:a05:6402:5411:b0:6bc:6b2e:9375 with SMTP id 4fb4d7f45d1cf-6bc6b2e96f0mr3840216a12.6.1796313454568;
        Thu, 03 Dec 2026 07:57:34 -0800 (PST)
Received: from thinkpad16.ts.appmire.be ([94.110.48.221])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc65ddf159sm1896383a12.10.2026.12.03.07.57.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:57:34 -0800 (PST)
From: Jeroen Trappers <jeroen.trappers@gmail.com>
To: rafael@kernel.org,
	daniel.lezcano@kernel.org,
	sven@kernel.org,
	j@jannau.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: rui.zhang@intel.com,
	lukasz.luba@arm.com,
	neal@gompa.dev,
	towinchenmi@gmail.com,
	konradybcio@kernel.org,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] arm64: dts: apple: t7000: Add die temperature sensors and thermal zones
Date: Thu,  3 Dec 2026 16:56:00 +0100
Message-ID: <20261203155600.3911447-4-jeroen.trappers@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203155600.3911447-1-jeroen.trappers@gmail.com>
References: <20261203155600.3911447-1-jeroen.trappers@gmail.com>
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

Describe the A8's die temperature sensors and add three zones: the CPU
complex (TCC sensor 2) and the two power manager sensors. The CPUs
throttle from 70 C (apple-soc-cpufreq is the cooling device), 90 C is
hot and 100 C, the alarm temperature in the boot chain's device tree,
is critical, below the hardware failsafe (SoCHOT) at 120 / 125 C. The
CPUs are the only cooling device, so the power manager sensors, which
also see the GPU's heat, throttle them too.

The sensor page lies after the end of the pmgr node's range
(0x20e000000 + 0x24000), like the watchdog's.

The trips were validated on the iPhone 6 (N61); they are conservative
for the other T7000 devices, which share the SoC.

The nodes were drafted with an LLM coding assistant and reviewed by me.

Signed-off-by: Jeroen Trappers <jeroen.trappers@gmail.com>
---
 arch/arm64/boot/dts/apple/t7000.dtsi | 119 +++++++++++++++++++++++++++
 1 file changed, 119 insertions(+)

diff --git a/arch/arm64/boot/dts/apple/t7000.dtsi b/arch/arm64/boot/dts/apple/t7000.dtsi
index 0342455d3444..ecac3d3b59b4 100644
--- a/arch/arm64/boot/dts/apple/t7000.dtsi
+++ b/arch/arm64/boot/dts/apple/t7000.dtsi
@@ -12,6 +12,7 @@
 #include <dt-bindings/interrupt-controller/apple-aic.h>
 #include <dt-bindings/interrupt-controller/irq.h>
 #include <dt-bindings/pinctrl/apple.h>
+#include <dt-bindings/thermal/thermal.h>
 
 / {
 	interrupt-parent = <&aic>;
@@ -34,6 +35,7 @@ cpu0: cpu@0 {
 			reg = <0x0 0x0>;
 			cpu-release-addr = <0 0>; /* To be filled in by loader */
 			performance-domains = <&cpufreq>;
+			#cooling-cells = <2>;
 			operating-points-v2 = <&typhoon_opp>;
 			enable-method = "spin-table";
 			device_type = "cpu";
@@ -47,6 +49,7 @@ cpu1: cpu@1 {
 			reg = <0x0 0x1>;
 			cpu-release-addr = <0 0>; /* To be filled in by loader */
 			performance-domains = <&cpufreq>;
+			#cooling-cells = <2>;
 			operating-points-v2 = <&typhoon_opp>;
 			enable-method = "spin-table";
 			device_type = "cpu";
@@ -216,6 +219,14 @@ wdt: watchdog@20e027000 {
 			interrupts = <AIC_IRQ 4 IRQ_TYPE_LEVEL_HIGH>;
 		};
 
+		die_temp: thermal-sensor@20e02b000 {
+			compatible = "apple,t7000-thermal";
+			reg = <0x2 0x0e02b000 0x0 0x1000>,
+			      <0x2 0x02230000 0x0 0x1000>;
+			reg-names = "soc", "tcc";
+			#thermal-sensor-cells = <1>;
+		};
+
 		aic: interrupt-controller@20e100000 {
 			compatible = "apple,t7000-aic", "apple,aic";
 			reg = <0x2 0x0e100000 0x0 0x100000>;
@@ -274,6 +285,114 @@ i2c3_pins: i2c3-pins {
 		};
 	};
 
+	/*
+	 * The CPUs throttle from 70 C, 90 C is hot and 100 C (the alarm
+	 * temperature in the boot chain's device tree) is critical, below
+	 * the hardware failsafe (SoCHOT) at 120 / 125 C. The CPUs are the
+	 * only cooling device, so the power manager sensors, which also see
+	 * the GPU's heat, throttle them as well.
+	 */
+	thermal-zones {
+		cpu-thermal {
+			polling-delay-passive = <250>;
+			polling-delay = <1000>;
+			thermal-sensors = <&die_temp 4>;
+
+			trips {
+				cpu_alert: cpu-alert {
+					temperature = <70000>;
+					hysteresis = <3000>;
+					type = "passive";
+				};
+
+				cpu-hot {
+					temperature = <90000>;
+					hysteresis = <3000>;
+					type = "hot";
+				};
+
+				cpu-crit {
+					temperature = <100000>;
+					hysteresis = <0>;
+					type = "critical";
+				};
+			};
+
+			cooling-maps {
+				map0 {
+					trip = <&cpu_alert>;
+					cooling-device = <&cpu0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
+		};
+
+		soc0-thermal {
+			polling-delay-passive = <250>;
+			polling-delay = <1000>;
+			thermal-sensors = <&die_temp 0>;
+
+			trips {
+				soc0_alert: soc0-alert {
+					temperature = <70000>;
+					hysteresis = <3000>;
+					type = "passive";
+				};
+
+				soc0-hot {
+					temperature = <90000>;
+					hysteresis = <3000>;
+					type = "hot";
+				};
+
+				soc0-crit {
+					temperature = <100000>;
+					hysteresis = <0>;
+					type = "critical";
+				};
+			};
+
+			cooling-maps {
+				map0 {
+					trip = <&soc0_alert>;
+					cooling-device = <&cpu0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
+		};
+
+		soc1-thermal {
+			polling-delay-passive = <250>;
+			polling-delay = <1000>;
+			thermal-sensors = <&die_temp 1>;
+
+			trips {
+				soc1_alert: soc1-alert {
+					temperature = <70000>;
+					hysteresis = <3000>;
+					type = "passive";
+				};
+
+				soc1-hot {
+					temperature = <90000>;
+					hysteresis = <3000>;
+					type = "hot";
+				};
+
+				soc1-crit {
+					temperature = <100000>;
+					hysteresis = <0>;
+					type = "critical";
+				};
+			};
+
+			cooling-maps {
+				map0 {
+					trip = <&soc1_alert>;
+					cooling-device = <&cpu0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
+		};
+	};
+
 	timer {
 		compatible = "arm,armv8-timer";
 		interrupt-parent = <&aic>;
-- 
2.47.3

