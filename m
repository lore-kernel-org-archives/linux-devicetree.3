Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394537;
	b=O9HjyT56nNTCimKz7ONzvs+0xGb659O7ECgcG65df3naag9mUd7miTgSZ+UCbEqlLP7x
	 CimAB3cvrNNNezEd9j25Im69wCgft6NPrmsVuO5uK+Nr47OLKiFKLCP9XEKpMm4N7tMjO
	 bh6Wce36HEcw0C82jGQqWnlm7mc4i8g9V52DzRWCB3AdgCi8S5h6VuwMuFAwTjJYO9bBo
	 BPeG3iUOxkBZKk1MWbOTVHoV5s4Q6C/UKJDyB0kTWko3XWDsFoVD+4wrdoBFcELIHyBp3
	 Ta3BaMqeyeCU3pZBttsvkBYum5DccWUBszppuZ/d/2E/9X6xnmD0CG9ChDS4YdaVWIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394537;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=uVupoW+kahnaPSWgFyIp1BQs39uWiXLnt0FbgSsbxs4=;
	b=Cv/k55Z5b6TJQ1oxCl1n7KjQCJ53BQKW5sNBTFuo14NVJKTj54rBEFk98bY5BhjxT3QS
	 S+Y/UNwn3ke6xHMSILYi2NWy4K+FtAiNfpvMp03TaR13Wx/mYd63q7EqudorlpyolcZ3k
	 UdcTiCMjyD9aXz0+o327b/wyjzdGp3989rfpjlEIlzIdrV5blRnE/GAN1M9sbUw8GZsSa
	 eoqYxoA/F8YVec8svgp+TTMPntqDrGxIUKBL2oUljeyyPp+jne5Ub7wWtuySM2ytk9Z8l
	 qkgPqqW6szELvY02mL4NkDyTA1YZnMnjkBtNMVj1BLdEyrFenWebQY2hjiJ4W3YnskQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="g/cxJBcG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5D3C606A335
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 14:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g/cxJBcG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59FDE1F00933;
	Fri,  4 Dec 2026 14:28:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394536;
	bh=uVupoW+kahnaPSWgFyIp1BQs39uWiXLnt0FbgSsbxs4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=g/cxJBcGfzDqj3JMYPkxnqh/3yDOJ+4q2vLc0C4txYekeR069p3ZCuwvF7PBn6QQ2
	 EDHIQeJyE5sOX3bN/TlR5wt9oTDhxOYRhd6mUNAbJJMaRGRAei1SWroCpcYE0fICvS
	 cWPoe/whKPwE9TUILKxblHqIA4T9m8PX8FPpRuf7cK8Fzs8NpF0ctKd8D59tHxJ3Gy
	 57PbuCKf22fD+YCLlCNZt7oLajL8H5BRsBygzt+C3r0jfxgXZzlAXzFyjl2SvpzjN1
	 hUwyxN0TUzx4I1XZiKglW9qriHl97wNi0PYWWuR/K6DbF4vBX+FzKCq5c25EMflZr8
	 AEDn2lYMV6zXw==
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 04 Dec 2026 15:28:48 +0100
Subject: [PATCH v2 04/20] ARM: dts: ux500: Remove bus clock rates from I2C
 peripheral nodes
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
Message-Id: <20261204-ux500-dts-after-powerdomains-v2-4-989e676de581@kernel.org>
References: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
In-Reply-To: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0

Several Samsung I2C peripherals contain clock-frequency = <400000>.
These devices do not consume such a clock; bus frequency belongs to
the I2C controller. Remove the misplaced properties while retaining
the controller settings. Found with CHECK_DTBS=1.

Fixes: 8388234ec562 ("ARM: dts: ux500: Add Codina TMO device tree")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 arch/arm/boot/dts/st/ste-ux500-samsung-codina-tmo.dts | 2 --
 arch/arm/boot/dts/st/ste-ux500-samsung-codina.dts     | 3 ---
 arch/arm/boot/dts/st/ste-ux500-samsung-gavini.dts     | 1 -
 arch/arm/boot/dts/st/ste-ux500-samsung-janice.dts     | 2 --
 arch/arm/boot/dts/st/ste-ux500-samsung-kyle.dts       | 2 --
 arch/arm/boot/dts/st/ste-ux500-samsung-skomer.dts     | 2 --
 6 files changed, 12 deletions(-)

diff --git a/arch/arm/boot/dts/st/ste-ux500-samsung-codina-tmo.dts b/arch/arm/boot/dts/st/ste-ux500-samsung-codina-tmo.dts
index 3350fc775cc9..6afc9b0113ff 100644
--- a/arch/arm/boot/dts/st/ste-ux500-samsung-codina-tmo.dts
+++ b/arch/arm/boot/dts/st/ste-ux500-samsung-codina-tmo.dts
@@ -241,7 +241,6 @@ i2c-gpio-1 {
 		magnetometer@c {
 			compatible = "alps,hscdtd008a";
 			reg = <0x0c>;
-			clock-frequency = <400000>;
 
 			avdd-supply = <&ab8500_ldo_aux1_reg>; // 3V
 			dvdd-supply = <&ab8500_ldo_aux8_reg>; // 1.8V
@@ -482,7 +481,6 @@ i2c@80004000 {
 			proximity@39 {
 				/* Codina has the Amstaos TMD2672 */
 				compatible = "amstaos,tmd2672";
-				clock-frequency = <400000>;
 				reg = <0x39>;
 
 				/* IRQ on GPIO146 "PS_INT" */
diff --git a/arch/arm/boot/dts/st/ste-ux500-samsung-codina.dts b/arch/arm/boot/dts/st/ste-ux500-samsung-codina.dts
index 8df2e4b74174..d3325276dfa0 100644
--- a/arch/arm/boot/dts/st/ste-ux500-samsung-codina.dts
+++ b/arch/arm/boot/dts/st/ste-ux500-samsung-codina.dts
@@ -298,7 +298,6 @@ i2c-gpio-0 {
 		magnetometer@c {
 			compatible = "alps,hscdtd008a";
 			reg = <0x0c>;
-			clock-frequency = <400000>;
 
 			avdd-supply = <&ab8500_ldo_aux1_reg>; // 3V
 			dvdd-supply = <&ab8500_ldo_aux2_reg>; // 1.8V
@@ -321,7 +320,6 @@ nfc@2b {
 			compatible = "nxp,pn544-i2c";
 			/* IF0, IF1 high, gives I2C address 0x2B */
 			reg = <0x2b>;
-			clock-frequency = <400000>;
 			/* NFC IRQ on GPIO32 */
 			interrupt-parent = <&gpio1>;
 			interrupts = <0 IRQ_TYPE_EDGE_FALLING>;
@@ -565,7 +563,6 @@ i2c@80004000 {
 			proximity@39 {
 				/* Codina has the Amstaos TMD2672 */
 				compatible = "amstaos,tmd2672";
-				clock-frequency = <400000>;
 				reg = <0x39>;
 
 				/* IRQ on GPIO146 "PS_INT" */
diff --git a/arch/arm/boot/dts/st/ste-ux500-samsung-gavini.dts b/arch/arm/boot/dts/st/ste-ux500-samsung-gavini.dts
index 277060c08a20..1cbccaa1c3cd 100644
--- a/arch/arm/boot/dts/st/ste-ux500-samsung-gavini.dts
+++ b/arch/arm/boot/dts/st/ste-ux500-samsung-gavini.dts
@@ -536,7 +536,6 @@ i2c@80004000 {
 			proximity@39 {
 				/* Gavini has the GP2A030S00F proximity sensor */
 				compatible = "sharp,gp2a030s00f";
-				clock-frequency = <400000>;
 				reg = <0x39>;
 				/* FIXME: GPIO146 provides power on, IR LED? */
 			};
diff --git a/arch/arm/boot/dts/st/ste-ux500-samsung-janice.dts b/arch/arm/boot/dts/st/ste-ux500-samsung-janice.dts
index e821527f418c..1ab09e8d8d2d 100644
--- a/arch/arm/boot/dts/st/ste-ux500-samsung-janice.dts
+++ b/arch/arm/boot/dts/st/ste-ux500-samsung-janice.dts
@@ -411,7 +411,6 @@ nfc@2b { /* 0x30? */
 			compatible = "nxp,pn544-i2c";
 			/* IF0, IF1 high, gives I2C address 0x2B */
 			reg = <0x2b>;
-			clock-frequency = <400000>;
 			/* NFC IRQ on GPIO32 */
 			interrupt-parent = <&gpio1>;
 			interrupts = <0 IRQ_TYPE_EDGE_FALLING>;
@@ -607,7 +606,6 @@ i2c@80004000 {
 			proximity@44 {
 				/* Janice has the GP2AP002A00F with light sensor */
 				compatible = "sharp,gp2ap002a00f";
-				clock-frequency = <400000>;
 				reg = <0x44>;
 
 				interrupt-parent = <&gpio4>;
diff --git a/arch/arm/boot/dts/st/ste-ux500-samsung-kyle.dts b/arch/arm/boot/dts/st/ste-ux500-samsung-kyle.dts
index 30f9bdfd2893..dad2844169b1 100644
--- a/arch/arm/boot/dts/st/ste-ux500-samsung-kyle.dts
+++ b/arch/arm/boot/dts/st/ste-ux500-samsung-kyle.dts
@@ -414,7 +414,6 @@ i2c@80004000 {
 
 			proximity@44 {
 				compatible = "sharp,gp2ap002s00f";
-				clock-frequency = <400000>;
 				reg = <0x44>;
 
 				interrupt-parent = <&gpio4>;
@@ -438,7 +437,6 @@ i2c@80128000 {
 
 			accel@18 {
 				compatible = "bosch,bma254";
-				clock-frequency = <400000>;
 				reg = <0x18>;
 
 				mount-matrix = "-1", "0", "0",
diff --git a/arch/arm/boot/dts/st/ste-ux500-samsung-skomer.dts b/arch/arm/boot/dts/st/ste-ux500-samsung-skomer.dts
index c3eb07fe2a27..9aaf42014efe 100644
--- a/arch/arm/boot/dts/st/ste-ux500-samsung-skomer.dts
+++ b/arch/arm/boot/dts/st/ste-ux500-samsung-skomer.dts
@@ -394,7 +394,6 @@ i2c@80004000 {
 
 			proximity@44 {
 				compatible = "sharp,gp2ap002s00f";
-				clock-frequency = <400000>;
 				reg = <0x44>;
 
 				interrupt-parent = <&gpio4>;
@@ -419,7 +418,6 @@ i2c@80128000 {
 
 			accel@18 {
 				compatible = "bosch,bma254";
-				clock-frequency = <400000>;
 				reg = <0x18>;
 
 				/* GPIO224 used as "smart alert" interrupt */

-- 
2.56.1

