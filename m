Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394549;
	b=qKpHK3DoUcwJmDyRMfVZ0esL9Qg5q9o/QgCV6nXDPHR2wVNhrugmiKYVhkp/OsGxPWD3
	 OleuP/ge3xq4ipMtwKuX4ILlQxxDwP5nRTr8Tcqy5Cpfax4hEmVpkEWaKLrVWstPbiwTQ
	 x0t3sxYe7XDm89mq+dW84dNUPpNlaY9tcUag3J86IeudVzwe5h664Oqbr6znzdEDH2aB+
	 Emr55pNAQeRK8Z7HizGe9J7o35uoGQU6pnNprdjO+uoCusmLguoHAQox7pH7gCk9/6Alh
	 7cmZDsvtWObE/CNgjmhlLIf0+VFNV2yFvc6LOEcU/4Jl13qOB8ms8lFr1X55cEzvJgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394549;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=GI+e67Xn0d/7BZll3GbKELcAH4dvylCRPYb3xtdY6Wg=;
	b=KdvHpZPVMdDMZmIbB9oKNP3NPFpkkYhzeVIMpph/o6WZa7G6VL1mCnBf104KLW03WahF
	 aNdVzr7K+H+o9TeiEjEqf+s/GNJzULyliLHMNh/YA72baFx4855YresCIjhI+fVMVyT4r
	 fwvo7rlaiZkIa4Wz7PFu/NrJPahesRaOPEYZsHBzKkJBNgnIeXTH+zbetJHXbuBj8iZAA
	 oCJqXdi0W3dRqqF+/runTkQmHdtfrdXYX6lq2zMe24A/c3vZDfozSxdIz4UGI8+n8sWuz
	 b82quvOoZORCW0P9vAVtyoSsMSsgrUj8Af2t2lAQDGtAjYnMBnQZ6CHui47HMgx+rEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=npO7zTuf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F366606A337
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 14:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=npO7zTuf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD7561F000CE;
	Fri,  4 Dec 2026 14:29:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394549;
	bh=GI+e67Xn0d/7BZll3GbKELcAH4dvylCRPYb3xtdY6Wg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=npO7zTuf34dqYDXrBjPZypHeIyx7u+PVMVfTYJm0ZB8Tsr8ZTCxMvpgaZG9rsY3Xe
	 R9Q3+0j13C1mEqD1OhFYmTvyAHUV2vJ9mrdsTIz2/czK2QihHC5NDScxZZo0+y4rZu
	 mPR1r/eN0AKM8AlQVswkgu+6nn2pkjeD0d5q3EUWKjO1uDYKXjlSluwkVVTQLYh15l
	 W++VBUE6ykfaITevJiYXt0QqTYrjefo4Ax8kNLNbPt+KEZWadHb0WFUF91dEmkT3B5
	 2LbYbBYBR+JdK2jD+u0dIZfBIDmieQpgsXtw1O57T/KHVYJwjuHdENej0jAyj7i2wt
	 g1aYcL3qwQHug==
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 04 Dec 2026 15:28:55 +0100
Subject: [PATCH v2 11/20] ARM: dts: ux500: Correct GPIO key descriptions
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
Message-Id: <20261204-ux500-dts-after-powerdomains-v2-11-989e676de581@kernel.org>
References: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
In-Reply-To: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0

Use names without unit addresses for GPIO keys and drop unused
address cells and vdd-supply.

Apply the pre-v60 HREF proximity GPIO override after the UIB includes
so the switch uses TC35892 GPIO 7. Keep the Hall sensor pin state in
gpio-keys and leave GPIO217 to the TC35892 interrupt.

Fixes: 1a780d45b10e ("ARM: ux500: move GPIO key configuration to device tree")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 arch/arm/boot/dts/st/ste-href-stuib.dtsi          |  7 ++-----
 arch/arm/boot/dts/st/ste-href-tvk1281618-r2.dtsi  |  7 ++-----
 arch/arm/boot/dts/st/ste-href-tvk1281618-r3.dtsi  |  5 +----
 arch/arm/boot/dts/st/ste-hrefprev60-stuib.dts     |  8 ++++++++
 arch/arm/boot/dts/st/ste-hrefprev60-tvk.dts       |  8 ++++++++
 arch/arm/boot/dts/st/ste-hrefprev60.dtsi          |  6 ------
 arch/arm/boot/dts/st/ste-snowball.dts             | 12 +++++-------
 arch/arm/boot/dts/st/ste-ux500-samsung-golden.dts |  6 +++---
 8 files changed, 29 insertions(+), 30 deletions(-)

diff --git a/arch/arm/boot/dts/st/ste-href-stuib.dtsi b/arch/arm/boot/dts/st/ste-href-stuib.dtsi
index 09c8be0ad7ea..1f0f4ed74fd2 100644
--- a/arch/arm/boot/dts/st/ste-href-stuib.dtsi
+++ b/arch/arm/boot/dts/st/ste-href-stuib.dtsi
@@ -8,19 +8,16 @@
 / {
 	gpio_keys {
 		compatible = "gpio-keys";
-		#address-cells = <1>;
-		#size-cells = <0>;
-		vdd-supply = <&ab8500_ldo_aux1_reg>;
 		pinctrl-names = "default";
 		pinctrl-0 = <&prox_stuib_mode>, <&hall_stuib_mode>;
 
-		button@139 {
+		button-139 {
 			/* Proximity sensor */
 			gpios = <&gpio6 25 GPIO_ACTIVE_HIGH>;
 			linux,code = <11>; /* SW_FRONT_PROXIMITY */
 			label = "SFH7741 Proximity Sensor";
 		};
-		button@145 {
+		button-145 {
 			/* Hall sensor */
 			gpios = <&gpio4 17 GPIO_ACTIVE_HIGH>;
 			linux,code = <0>; /* SW_LID */
diff --git a/arch/arm/boot/dts/st/ste-href-tvk1281618-r2.dtsi b/arch/arm/boot/dts/st/ste-href-tvk1281618-r2.dtsi
index fb9d796c77cc..4a2bfa4c702b 100644
--- a/arch/arm/boot/dts/st/ste-href-tvk1281618-r2.dtsi
+++ b/arch/arm/boot/dts/st/ste-href-tvk1281618-r2.dtsi
@@ -9,19 +9,16 @@
 / {
 	gpio_keys {
 		compatible = "gpio-keys";
-		#address-cells = <1>;
-		#size-cells = <0>;
-		vdd-supply = <&ab8500_ldo_aux1_reg>;
 		pinctrl-names = "default";
 		pinctrl-0 = <&prox_tvk_mode>, <&hall_tvk_mode>;
 
-		button@139 {
+		button-139 {
 			/* Proximity sensor */
 			gpios = <&gpio6 25 GPIO_ACTIVE_HIGH>;
 			linux,code = <11>; /* SW_FRONT_PROXIMITY */
 			label = "SFH7741 Proximity Sensor";
 		};
-		button@145 {
+		button-145 {
 			/* Hall sensor */
 			gpios = <&gpio4 17 GPIO_ACTIVE_HIGH>;
 			linux,code = <0>; /* SW_LID */
diff --git a/arch/arm/boot/dts/st/ste-href-tvk1281618-r3.dtsi b/arch/arm/boot/dts/st/ste-href-tvk1281618-r3.dtsi
index 1764ddcdf08b..adb8d0be6f73 100644
--- a/arch/arm/boot/dts/st/ste-href-tvk1281618-r3.dtsi
+++ b/arch/arm/boot/dts/st/ste-href-tvk1281618-r3.dtsi
@@ -10,13 +10,10 @@
 / {
 	gpio_keys {
 		compatible = "gpio-keys";
-		#address-cells = <1>;
-		#size-cells = <0>;
-		vdd-supply = <&ab8500_ldo_aux1_reg>;
 		pinctrl-names = "default";
 		pinctrl-0 = <&hall_tvk_mode>;
 
-		button@145 {
+		button-145 {
 			/* Hall sensor */
 			gpios = <&gpio4 17 GPIO_ACTIVE_HIGH>;
 			linux,code = <0>; /* SW_LID */
diff --git a/arch/arm/boot/dts/st/ste-hrefprev60-stuib.dts b/arch/arm/boot/dts/st/ste-hrefprev60-stuib.dts
index 5dbf6395daa3..f6f145922169 100644
--- a/arch/arm/boot/dts/st/ste-hrefprev60-stuib.dts
+++ b/arch/arm/boot/dts/st/ste-hrefprev60-stuib.dts
@@ -13,6 +13,14 @@ / {
 	model = "ST-Ericsson HREF (pre-v60) and ST UIB";
 	compatible = "st-ericsson,mop500", "st-ericsson,u8500";
 
+	gpio_keys {
+		pinctrl-0 = <&hall_stuib_mode>;
+
+		button-139 {
+			gpios = <&tc3589x_gpio 7 GPIO_ACTIVE_HIGH>;
+		};
+	};
+
 	/* ST6G3244ME level translator for 1.8/2.9 V */
 	vmmci: regulator-sd {
 		compatible = "regulator-gpio";
diff --git a/arch/arm/boot/dts/st/ste-hrefprev60-tvk.dts b/arch/arm/boot/dts/st/ste-hrefprev60-tvk.dts
index a43d4153ef4c..d9f6a33d5421 100644
--- a/arch/arm/boot/dts/st/ste-hrefprev60-tvk.dts
+++ b/arch/arm/boot/dts/st/ste-hrefprev60-tvk.dts
@@ -13,6 +13,14 @@ / {
 	model = "ST-Ericsson HREF (pre-v60) and TVK1281618 R2 UIB";
 	compatible = "st-ericsson,mop500", "st-ericsson,u8500";
 
+	gpio_keys {
+		pinctrl-0 = <&hall_tvk_mode>;
+
+		button-139 {
+			gpios = <&tc3589x_gpio 7 GPIO_ACTIVE_HIGH>;
+		};
+	};
+
 	/* ST6G3244ME level translator for 1.8/2.9 V */
 	vmmci: regulator-sd {
 		compatible = "regulator-gpio";
diff --git a/arch/arm/boot/dts/st/ste-hrefprev60.dtsi b/arch/arm/boot/dts/st/ste-hrefprev60.dtsi
index c87fd27b4434..ab3b2242ac1b 100644
--- a/arch/arm/boot/dts/st/ste-hrefprev60.dtsi
+++ b/arch/arm/boot/dts/st/ste-hrefprev60.dtsi
@@ -9,12 +9,6 @@
 #include "ste-href.dtsi"
 
 / {
-	gpio_keys {
-		button@1 {
-			gpios = <&tc3589x_gpio 7 GPIO_ACTIVE_HIGH>;
-		};
-	};
-
 	soc {
 		/* Enable UART1 on this board */
 		serial@80121000 {
diff --git a/arch/arm/boot/dts/st/ste-snowball.dts b/arch/arm/boot/dts/st/ste-snowball.dts
index 5b27393a7ac6..29e680264e5b 100644
--- a/arch/arm/boot/dts/st/ste-snowball.dts
+++ b/arch/arm/boot/dts/st/ste-snowball.dts
@@ -61,38 +61,36 @@ en_3v3_reg: en_3v3 {
 
 	gpio_keys {
 		compatible = "gpio-keys";
-		#address-cells = <1>;
-		#size-cells = <0>;
 
-		button@1 {
+		button-1 {
 			debounce-interval = <50>;
 			wakeup-source;
 			linux,code = <2>;
 			label = "userpb";
 			gpios = <&gpio1 0 GPIO_ACTIVE_HIGH>;
 		};
-		button@2 {
+		button-2 {
 			debounce-interval = <50>;
 			wakeup-source;
 			linux,code = <3>;
 			label = "extkb1";
 			gpios = <&gpio4 23 GPIO_ACTIVE_HIGH>;
 		};
-		button@3 {
+		button-3 {
 			debounce-interval = <50>;
 			wakeup-source;
 			linux,code = <4>;
 			label = "extkb2";
 			gpios = <&gpio4 24 GPIO_ACTIVE_HIGH>;
 		};
-		button@4 {
+		button-4 {
 			debounce-interval = <50>;
 			wakeup-source;
 			linux,code = <5>;
 			label = "extkb3";
 			gpios = <&gpio5 1 GPIO_ACTIVE_HIGH>;
 		};
-		button@5 {
+		button-5 {
 			debounce-interval = <50>;
 			wakeup-source;
 			linux,code = <6>;
diff --git a/arch/arm/boot/dts/st/ste-ux500-samsung-golden.dts b/arch/arm/boot/dts/st/ste-ux500-samsung-golden.dts
index 369572347222..52a54732719e 100644
--- a/arch/arm/boot/dts/st/ste-ux500-samsung-golden.dts
+++ b/arch/arm/boot/dts/st/ste-ux500-samsung-golden.dts
@@ -391,21 +391,21 @@ gpio-keys {
 
 		label = "GPIO Buttons";
 
-		volume-up {
+		key-volume-up {
 			label = "VOL+";
 			/* GPIO67 (VOL_UP) */
 			gpios = <&gpio2 3 GPIO_ACTIVE_LOW>;
 			linux,code = <KEY_VOLUMEUP>;
 		};
 
-		volume-down {
+		key-volume-down {
 			label = "VOL-";
 			/* GPIO92 (VOL_DOWN) */
 			gpios = <&gpio2 28 GPIO_ACTIVE_LOW>;
 			linux,code = <KEY_VOLUMEDOWN>;
 		};
 
-		home {
+		key-home {
 			label = "HOME";
 			/* GPIO91 (HOME_KEY) */
 			gpios = <&gpio2 27 GPIO_ACTIVE_LOW>;

-- 
2.56.1

