Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394547;
	b=GVN2JZ0A7FTAyX/rmUzQDD/nzGg7BIAc5bWql2dDCMSak3ozhdh6JQo49mCHskTyVA4Q
	 HmANB/HnU7bGSaSNrGpproHW4f7qzViLvh2vFCHYYYHrjAST7U8LFvSHo4OLOP0ag3qIS
	 fF76l/GUPir6MQrv+mVKcyqs6kqm2d2QFXdRXiimEvDkSQSMpifTg9gSa+i7U/om8lumz
	 2ZZU0qSUovXqzKtxQBeD/4P6QIUeNqEv8qJUvMm7eU7EddY5uQVzbE15U1SCEoxkEGwYO
	 +xkWPYJD0P2OFuefwePFUM5620qGUJ62rvp+Os1VqZJu7sGjider2bWssxjOaj37PnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394547;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=n3uVzP8dQyNkzHk2u0PewweHFtTDJWu36twC1wg6sd0=;
	b=N/+JvVfh+mEIe9mcZXz6ywetdlv+tlg6LwSl4W2s7zVMDnYgzaiJ37+cykLz+iZKQ/xo
	 tV5j9aEZ3QkSgXZ6Q6bVBG1qG4yK5lt3tbddruNIoIrMAo36HjBeuvlFOChwDi9C/5M7j
	 3SXePv/Q3aKk8uIu6QyyOcz/cdu+v0Q+sW9ES7ZI3B3c32SfSE08xJNA+KAJZqTNie0QD
	 YyExi5yLrRRqWb9iKvykXc3PZnoZa82T6gW/LAEr+rTvvU507pXr7p8KpbAK+tZJVOacC
	 8Oi2IBb15WaemtuXIbmRzJClWygvqa/DLU5xnd+kS2Ms/N0/FWnU0mcL6uMYVk42OEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmvxosQ4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6AFF606A32C
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 14:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmvxosQ4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AE191F000C2;
	Fri,  4 Dec 2026 14:29:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394547;
	bh=n3uVzP8dQyNkzHk2u0PewweHFtTDJWu36twC1wg6sd0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=EmvxosQ4eOGfty/6fMaRHw3iW6kPyOkJ+pwOextv5AdYul1yizA3O+4PMXE2nsonR
	 LNohqQlwML6TgH4bl8bH8koLP8Mso9iC8QOa0VcVCjFF0EsVfCBwYN53rUu12iHwx1
	 QYe1glD7IkM2Bq+zhAnR0GPEQJx93tPO0FiAAngklhmXMa1rWHGOPa1rekHxCxabGO
	 Z/ZUkAFhB+oj2t0CVDj9TfXTDXL4yozBnC+m732BlaPCSA5BXcgEnJgHObjpVTQUmv
	 3CjDP/4kYQ1xoGk24/7gQdDVdU+oE6sdgxDlpi0258Q7YeYpdQWSNGNvIxZVmj1vAK
	 QANqw7iBquR7w==
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 04 Dec 2026 15:28:54 +0100
Subject: [PATCH v2 10/20] ARM: dts: ux500: Fix SD regulator node validation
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
Message-Id: <20261204-ux500-dts-after-powerdomains-v2-10-989e676de581@kernel.org>
References: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
In-Reply-To: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0

Rename the SD regulator nodes so the GPIO consumer property pattern
does not mistake them for GPIO specifiers. Drop regulator-type from
fixed supplies now that their nodes are validated, and move the
Snowball regulator out of the simple bus because it has no address.

Fixes: 5282da459a97 ("ARM: dts: ux500: Push VMMCI down to each tree")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 arch/arm/boot/dts/st/ste-href520-tvk.dts           |  2 +-
 arch/arm/boot/dts/st/ste-hrefprev60-stuib.dts      |  2 +-
 arch/arm/boot/dts/st/ste-hrefprev60-tvk.dts        |  2 +-
 arch/arm/boot/dts/st/ste-hrefv60plus-stuib.dts     |  2 +-
 arch/arm/boot/dts/st/ste-hrefv60plus-tvk.dts       |  2 +-
 arch/arm/boot/dts/st/ste-snowball.dts              | 42 +++++++++++-----------
 .../boot/dts/st/ste-ux500-samsung-codina-tmo.dts   |  3 +-
 arch/arm/boot/dts/st/ste-ux500-samsung-codina.dts  |  3 +-
 arch/arm/boot/dts/st/ste-ux500-samsung-gavini.dts  |  3 +-
 arch/arm/boot/dts/st/ste-ux500-samsung-kyle.dts    |  3 +-
 arch/arm/boot/dts/st/ste-ux500-samsung-skomer.dts  |  3 +-
 11 files changed, 31 insertions(+), 36 deletions(-)

diff --git a/arch/arm/boot/dts/st/ste-href520-tvk.dts b/arch/arm/boot/dts/st/ste-href520-tvk.dts
index 5677df43c3ac..9033832fd572 100644
--- a/arch/arm/boot/dts/st/ste-href520-tvk.dts
+++ b/arch/arm/boot/dts/st/ste-href520-tvk.dts
@@ -15,7 +15,7 @@ / {
 
 
 	/* ST6G3244ME level translator for 1.8/2.9 V */
-	vmmci: regulator-gpio {
+	vmmci: regulator-sd {
 		compatible = "regulator-gpio";
 
 		regulator-min-microvolt = <1800000>;
diff --git a/arch/arm/boot/dts/st/ste-hrefprev60-stuib.dts b/arch/arm/boot/dts/st/ste-hrefprev60-stuib.dts
index b142bb2d38d8..5dbf6395daa3 100644
--- a/arch/arm/boot/dts/st/ste-hrefprev60-stuib.dts
+++ b/arch/arm/boot/dts/st/ste-hrefprev60-stuib.dts
@@ -14,7 +14,7 @@ / {
 	compatible = "st-ericsson,mop500", "st-ericsson,u8500";
 
 	/* ST6G3244ME level translator for 1.8/2.9 V */
-	vmmci: regulator-gpio {
+	vmmci: regulator-sd {
 		compatible = "regulator-gpio";
 
 		regulator-min-microvolt = <1800000>;
diff --git a/arch/arm/boot/dts/st/ste-hrefprev60-tvk.dts b/arch/arm/boot/dts/st/ste-hrefprev60-tvk.dts
index 5da1ff41b00e..a43d4153ef4c 100644
--- a/arch/arm/boot/dts/st/ste-hrefprev60-tvk.dts
+++ b/arch/arm/boot/dts/st/ste-hrefprev60-tvk.dts
@@ -14,7 +14,7 @@ / {
 	compatible = "st-ericsson,mop500", "st-ericsson,u8500";
 
 	/* ST6G3244ME level translator for 1.8/2.9 V */
-	vmmci: regulator-gpio {
+	vmmci: regulator-sd {
 		compatible = "regulator-gpio";
 
 		regulator-min-microvolt = <1800000>;
diff --git a/arch/arm/boot/dts/st/ste-hrefv60plus-stuib.dts b/arch/arm/boot/dts/st/ste-hrefv60plus-stuib.dts
index c4abe24a7cd0..b0bc4df649f0 100644
--- a/arch/arm/boot/dts/st/ste-hrefv60plus-stuib.dts
+++ b/arch/arm/boot/dts/st/ste-hrefv60plus-stuib.dts
@@ -16,7 +16,7 @@ / {
 	compatible = "st-ericsson,hrefv60+", "st-ericsson,u8500";
 
 	/* ST6G3244ME level translator for 1.8/2.9 V */
-	vmmci: regulator-gpio {
+	vmmci: regulator-sd {
 		compatible = "regulator-gpio";
 
 		regulator-min-microvolt = <1800000>;
diff --git a/arch/arm/boot/dts/st/ste-hrefv60plus-tvk.dts b/arch/arm/boot/dts/st/ste-hrefv60plus-tvk.dts
index f55e8de2b516..363e2ef14f78 100644
--- a/arch/arm/boot/dts/st/ste-hrefv60plus-tvk.dts
+++ b/arch/arm/boot/dts/st/ste-hrefv60plus-tvk.dts
@@ -16,7 +16,7 @@ / {
 	compatible = "st-ericsson,hrefv60+", "st-ericsson,u8500";
 
 	/* ST6G3244ME level translator for 1.8/2.9 V */
-	vmmci: regulator-gpio {
+	vmmci: regulator-sd {
 		compatible = "regulator-gpio";
 
 		regulator-min-microvolt = <1800000>;
diff --git a/arch/arm/boot/dts/st/ste-snowball.dts b/arch/arm/boot/dts/st/ste-snowball.dts
index 2e2f787871ed..5b27393a7ac6 100644
--- a/arch/arm/boot/dts/st/ste-snowball.dts
+++ b/arch/arm/boot/dts/st/ste-snowball.dts
@@ -113,6 +113,27 @@ used-led {
 		};
 	};
 
+	/* ST6G3244ME level translator for 1.8/2.9 V */
+	vmmci: regulator-sd {
+		compatible = "regulator-gpio";
+
+		/* GPIO228 SD_SEL */
+		gpios = <&gpio7 4 GPIO_ACTIVE_HIGH>;
+		/* GPIO217 MMC_EN */
+		enable-gpios = <&gpio6 25 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <2900000>;
+		regulator-name = "mmci-reg";
+		regulator-type = "voltage";
+
+		startup-delay-us = <100>;
+
+		states = <1800000 0x1
+			  2900000 0x0>;
+	};
+
 	soc {
 		/* Name the GPIO muxed rails on the Snowball board */
 		gpio@8012e000 {
@@ -222,27 +243,6 @@ ethernet@0 {
 			};
 		};
 
-		/* ST6G3244ME level translator for 1.8/2.9 V */
-		vmmci: regulator-gpio {
-			compatible = "regulator-gpio";
-
-			/* GPIO228 SD_SEL */
-			gpios = <&gpio7 4 GPIO_ACTIVE_HIGH>;
-			/* GPIO217 MMC_EN */
-			enable-gpios = <&gpio6 25 GPIO_ACTIVE_HIGH>;
-			enable-active-high;
-
-			regulator-min-microvolt = <1800000>;
-			regulator-max-microvolt = <2900000>;
-			regulator-name = "mmci-reg";
-			regulator-type = "voltage";
-
-			startup-delay-us = <100>;
-
-			states = <1800000 0x1
-				  2900000 0x0>;
-		};
-
 		// External Micro SD slot
 		mmc@80126000 {
 			arm,primecell-periphid = <0x10480180>;
diff --git a/arch/arm/boot/dts/st/ste-ux500-samsung-codina-tmo.dts b/arch/arm/boot/dts/st/ste-ux500-samsung-codina-tmo.dts
index 6afc9b0113ff..2d71366c479b 100644
--- a/arch/arm/boot/dts/st/ste-ux500-samsung-codina-tmo.dts
+++ b/arch/arm/boot/dts/st/ste-ux500-samsung-codina-tmo.dts
@@ -66,7 +66,7 @@ bat_therm: thermistor {
 	};
 
 	/* TI TXS0206 level translator for 2.9 V */
-	sd_level_translator: regulator-gpio {
+	sd_level_translator: regulator-sd {
 		compatible = "regulator-fixed";
 
 		/* GPIO87 EN */
@@ -76,7 +76,6 @@ sd_level_translator: regulator-gpio {
 		regulator-name = "sd-level-translator";
 		regulator-min-microvolt = <2900000>;
 		regulator-max-microvolt = <2900000>;
-		regulator-type = "voltage";
 
 		startup-delay-us = <200>;
 
diff --git a/arch/arm/boot/dts/st/ste-ux500-samsung-codina.dts b/arch/arm/boot/dts/st/ste-ux500-samsung-codina.dts
index d3325276dfa0..c81531adcd63 100644
--- a/arch/arm/boot/dts/st/ste-ux500-samsung-codina.dts
+++ b/arch/arm/boot/dts/st/ste-ux500-samsung-codina.dts
@@ -79,7 +79,7 @@ bat_therm: thermistor {
 	};
 
 	/* TI TXS0206 level translator for 2.9 V */
-	sd_level_translator: regulator-gpio {
+	sd_level_translator: regulator-sd {
 		compatible = "regulator-fixed";
 
 		/* GPIO87 EN */
@@ -89,7 +89,6 @@ sd_level_translator: regulator-gpio {
 		regulator-name = "sd-level-translator";
 		regulator-min-microvolt = <2900000>;
 		regulator-max-microvolt = <2900000>;
-		regulator-type = "voltage";
 
 		startup-delay-us = <200>;
 
diff --git a/arch/arm/boot/dts/st/ste-ux500-samsung-gavini.dts b/arch/arm/boot/dts/st/ste-ux500-samsung-gavini.dts
index 1cbccaa1c3cd..323887f8a858 100644
--- a/arch/arm/boot/dts/st/ste-ux500-samsung-gavini.dts
+++ b/arch/arm/boot/dts/st/ste-ux500-samsung-gavini.dts
@@ -52,7 +52,7 @@ bat_therm: thermistor {
 	};
 
 	/* TI TXS0206 level translator for 2.9 V */
-	sd_level_translator: regulator-gpio {
+	sd_level_translator: regulator-sd {
 		compatible = "regulator-fixed";
 
 		/* GPIO193 EN */
@@ -62,7 +62,6 @@ sd_level_translator: regulator-gpio {
 		regulator-name = "sd-level-translator";
 		regulator-min-microvolt = <2900000>;
 		regulator-max-microvolt = <2900000>;
-		regulator-type = "voltage";
 
 		startup-delay-us = <200>;
 
diff --git a/arch/arm/boot/dts/st/ste-ux500-samsung-kyle.dts b/arch/arm/boot/dts/st/ste-ux500-samsung-kyle.dts
index 61023711f113..0d2d5bcc32d2 100644
--- a/arch/arm/boot/dts/st/ste-ux500-samsung-kyle.dts
+++ b/arch/arm/boot/dts/st/ste-ux500-samsung-kyle.dts
@@ -56,7 +56,7 @@ bat_therm: thermistor {
 	};
 
 	/* TI TXS0206 level translator for 2.9 V */
-	sd_level_translator: regulator-gpio {
+	sd_level_translator: regulator-sd {
 		compatible = "regulator-fixed";
 
 		/* GPIO87 EN */
@@ -66,7 +66,6 @@ sd_level_translator: regulator-gpio {
 		regulator-name = "sd-level-translator";
 		regulator-min-microvolt = <2900000>;
 		regulator-max-microvolt = <2900000>;
-		regulator-type = "voltage";
 
 		startup-delay-us = <200>;
 
diff --git a/arch/arm/boot/dts/st/ste-ux500-samsung-skomer.dts b/arch/arm/boot/dts/st/ste-ux500-samsung-skomer.dts
index a10710beff32..335539be55fd 100644
--- a/arch/arm/boot/dts/st/ste-ux500-samsung-skomer.dts
+++ b/arch/arm/boot/dts/st/ste-ux500-samsung-skomer.dts
@@ -52,7 +52,7 @@ bat_therm: thermistor {
 	};
 
 	/* TI TXS0206 level translator for 2.9 V */
-	sd_level_translator: regulator-gpio {
+	sd_level_translator: regulator-sd {
 		compatible = "regulator-fixed";
 
 		/* GPIO87 EN */
@@ -62,7 +62,6 @@ sd_level_translator: regulator-gpio {
 		regulator-name = "sd-level-translator";
 		regulator-min-microvolt = <2900000>;
 		regulator-max-microvolt = <2900000>;
-		regulator-type = "voltage";
 
 		startup-delay-us = <200>;
 

-- 
2.56.1

