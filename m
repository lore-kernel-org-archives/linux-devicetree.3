Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511874;
	b=bDmkXgxG9kHuTZJ5wBdzkPctbiyWH9KaMgHGiRNkBgb4pgw1+qkhivTxBJI1GJAGJkvr
	 SLUFKZZXL5jp3rEB2Ok8qQpf2MH86yi/u18KfkydIQ9RgUXmHPTj415bAjMrWvcfT5l3y
	 N+cv+Z5WqY6Fs15tRo8BZZzoaTcK7ulHN2GekRJ65Vd7Z0GfxltIk4t/ngBdPDFgpHSFB
	 +5t3mo8SBHITtE6SsrV40ShkrLnug3eC1KuHjhYjUspq2t/sLmxOfXKQFdZp+T1mLBaRD
	 YWk8poxOnfto/+x2WFEKtPqKhdQUQ8nI1MM1S4U7L0c0L/IaSsA9nl0fVoORjYShfnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kNyRAtKx4zKP5yJauMUF0jGwFgCu8KSb6AG9dBOHNPw=;
	b=LpvwtDqUgvRO22nNkJsyhX0jb3O8v9roDboHBQXBnzsfqdUP8IblJkZVSOpZgqVcUc0f
	 7eRJd2oP1sqPKQ++GsA+tyXZack5d7wNBnZNC7R5MWhvxWbC5ckPhy5wZA2H2r2DNJVpB
	 5EEgPfQkNC2GSuxGhe7jhs2zQTA6mEMzauyZ3ky4R51NMamXYFupoHcYuTodcZQNA7jG3
	 GQEodfUtVApSUJdPN0roCqx9OZJGx5cApi0sxHVp8Lb4HGD10mlqbm1DQHhyWYMihzaS3
	 dEKuT3IlnLZ6WsopRJeW2VhpV9w2CMSVfZgaPby/A8a6yEUtTJgOG9ysUeu4fI3Dh2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bmc40hoK;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1ED6606A684
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:51:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1ED6606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bmc40hoK
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so7597955e9.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 04:51:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511872; x=1798116672; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kNyRAtKx4zKP5yJauMUF0jGwFgCu8KSb6AG9dBOHNPw=;
        b=bmc40hoKyrGmTIFCp2OH1WvADxobH2w+5N8s8GkaqnkZinHuxU1/vOQfADCFb+JgIT
         pI/KZQ4Of8CMqEzM5Gx2twLgrnfazJB8PqT8BZYlkqbRRmK4U/IGkEQyehSkeixKsOdA
         RQORqud88gMaYTvegoFgLCgaAooJdSYFT2EWj84FlGlBbzUPJSzCT6D3KjJxwCMtaprk
         M77nksMma9c3BX6zqad1rJ61ukV069jXmCJL95gL6rJhjD/2MfMfJszn9NCUE5saWF+i
         vNmD5Ua95kBcrdYp/Lw3RFzKrFeTLCZfSXzX2XrB7EYy+uO8cNPFufaEUlOkAj83QeBu
         SGHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511872; x=1798116672;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kNyRAtKx4zKP5yJauMUF0jGwFgCu8KSb6AG9dBOHNPw=;
        b=i3jIUgBjzW96F1N26OKelRTiyuHlSq4w+RGa7VJHx5uOQe3rdL01FROzsO48m2WQOP
         laxwb5sB9LBGhco+hh6wnFzk2GDo9u12xGlcO+3qa4nVAZji1SLY63wq7JQi+pBaEtcf
         nwerU6CCV66ITuzkHHTxC91v+C5e/UNb3aZnYitlMeU1VigycHtcSSElWSfetA/4E/fk
         n/i5O3RsZC3/naryrZUV4S42GwqpyLUJfJoL+0sBATdGe4SZsA+81kRxe+Dr6jcK2vUw
         xnC9By4YJRQqbBiK/j5BG2tO9uzdcJeIZ9pbz19e3jY8VsRLfhA5tjzA8b0ypN+0v9ro
         L9vw==
X-Forwarded-Encrypted: i=1; AL+hErG2PlkGfs280m/lrr5Xn8UyVQpCsZ0ar/ZTSsLcQhnHgjYahVdiSL6T1DhnwoHZSgLRXIDomsknlfCE@vger.kernel.org
X-Gm-Message-State: AB4q+uENU/gjmlDxln2sj0eEByYiAt7dQ9fAC2Dn1GBN9rJMm6qL9mKR
	6hH9mjGD8uUjpRdWf6R/s6Zf4WNxDdklrtYyhL+EKYt6zP7i2J7CD18o
X-Gm-Gg: AZFdTZfezpyE93IXB3imH8k1a8MQJ3SXPX+Xsx1ULbYdrGWprv4xW/EXgLwKJtpNGGh
	hDDvwDjrycNlR7SYE5qvcOC616mjTqpfK1Qu5QEcLF6vFodvc2XOZgi5mk4Uhp6aGX+soivMpbL
	JzlnYPjZXAJUiJLtdds6KUsLfdhE3FFBBsoBvECZyq62iIybKlkTxxR/l3eAN2oS77Tv4uAxWcO
	pOm9/Busdfq+qREbgGQd2/LWjZRIqq1Msy/DofTss/4BF8mXbTyLdph3kU+esmlQZbreMaJv6NG
	oYBpMcvlQ+8oo2fDa1M+WfrqvZ+zDxCixqZNeQigKDzuMPVOR7cXMol0V53qJ29ytgSurKhbAe5
	CcMnWSLbTRacdAEJaLhYTo+osQECcGQfl90Tfl9meuvTDnSuIw8AncuXHKxNz7MuSCiwyDXXuzA
	Ku4dX56m6Xf8uRkQW9aXJN2rDaIIuw7vAFqatqBSpuhyJ8MPL3J+JNKoThFXrPYCFDVy4UOq/3u
	ouFEjoA+7ltrjn6XW51taqLpP5EY7rKKK0vQcqX8OdRYcLzsriJJTB93JBkviLNRCvSyddVaAnt
	OyHuBLbRlpqRh6t3W+cvWivI7+OpIxA5DBrsBmNQavLmrl9Dl1xo09Ia+6Ci1XUqo2ggEe30RqK
	JRIvrB7WCKq3eIEeLFpEwqk+u7P9ldiflzf05xXOpJzoOVcOnSbWNUgs/webi9LOp/Af0LOZTEh
	SjcUHCCMzaVJM=
X-Received: by 2002:a5d:6f0a:0:b0:4ec:7b4f:39c8 with SMTP id ffacd0b85a97d-4ec7b4f3b23mr1814223f8f.27.1797511872012;
        Thu, 17 Dec 2026 04:51:12 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.51.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:51:11 -0800 (PST)
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
X-Google-Original-From: Stefano Radaelli <stefano.r@variscite.com>
To: Frank Li <Frank.Li@nxp.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: pierluigi.p@variscite.com,
	Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Benjamin Hahn <B.Hahn@phytec.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Antoine Gouby <antoine.gouby@toradex.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Marek Vasut <marex@nabladev.com>,
	Qiu Guochang <guochang.qiu@cn.bosch.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Antonin Godard <antonin.godard@bootlin.com>
Subject: [PATCH v7 12/19] ARM: dts: imx6ul: Enable ADC1 on VAR-SOM-6UL and DART-6UL
Date: Thu, 17 Dec 2026 13:50:08 +0100
Message-ID: <a2891e1a47235e25dbe7331580a5c799e8098df7.1797508448.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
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

From: Stefano Radaelli <stefano.r@variscite.com>

Connect ADC1 to the fixed 3.3 V reference on i.MX6UL and i.MX6ULL
modules so the ADC driver can report the voltage scale.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Group the ADC changes for both modules in one patch. Add the 3.3 V
   reference regulator together with its first users.

v5->v6:
 - Move the VAR-SOM-6UL reference regulator to the codec patch.

v2->v3:
 - Set the ADC reference voltage to 3.3 V on both modules.

 arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi | 8 ++++++++
 arch/arm/boot/dts/nxp/imx/imx6ul-var-dart.dtsi         | 5 +++++
 arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi   | 8 ++++++++
 arch/arm/boot/dts/nxp/imx/imx6ul-var-som.dtsi          | 6 ++++++
 arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi        | 5 +++++
 arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi         | 6 ++++++
 6 files changed, 38 insertions(+)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi
index 415154c8e19d..e4c3ffff8176 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi
@@ -27,6 +27,14 @@ reg_gpio_dvfs: regulator-gpio-dvfs {
 		states = <1300000 0x1
 			  1400000 0x0>;
 	};
+
+	touch_3v3_regulator: regulator-touch-3v3 {
+		compatible = "regulator-fixed";
+		regulator-name = "touch_3v3_supply";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+	};
 };
 
 &fec1 {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart.dtsi
index 617224662492..cceec59334fd 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart.dtsi
@@ -10,6 +10,11 @@
 
 #include "imx6ul-imx6ull-var-dart.dtsi"
 
+&adc1 {
+	vref-supply = <&touch_3v3_regulator>;
+	status = "okay";
+};
+
 &iomuxc {
 	pinctrl_enet1_gpio: enet1-gpio-grp {
 		fsl,pins = <
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
index 13fec4cfe450..14357015dc90 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
@@ -38,6 +38,14 @@ reg_gpio_dvfs: reg-gpio-dvfs {
 		states = <1300000 0x1
 			  1400000 0x0>;
 	};
+
+	touch_3v3_regulator: regulator-touch-3v3 {
+		compatible = "regulator-fixed";
+		regulator-name = "touch_3v3_supply";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+	};
 };
 
 &clks {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som.dtsi
index feea24c0e068..3164e05a2cd9 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som.dtsi
@@ -4,6 +4,7 @@
  *
  * Copyright 2019 Variscite Ltd.
  * Copyright 2025 Bootlin
+ * Copyright (C) 2026 Variscite Ltd.
  */
 
 /dts-v1/;
@@ -16,6 +17,11 @@ / {
 	compatible = "variscite,var-som-imx6ul", "fsl,imx6ul";
 };
 
+&adc1 {
+	vref-supply = <&touch_3v3_regulator>;
+	status = "okay";
+};
+
 &iomuxc {
 	pinctrl_brcm_bt: brcm-bt-grp {
 		fsl,pins = <
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi
index 369d5d452913..f88209152931 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi
@@ -10,6 +10,11 @@
 
 #include "imx6ul-imx6ull-var-dart.dtsi"
 
+&adc1 {
+	vref-supply = <&touch_3v3_regulator>;
+	status = "okay";
+};
+
 &iomuxc_snvs {
 	pinctrl_enet1_gpio: enet1-gpio-grp {
 		fsl,pins = <
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
index 7049ac0283bd..88e64afa0a61 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
@@ -4,6 +4,7 @@
  *
  * Copyright 2019-2024 Variscite Ltd.
  * Copyright 2026 Dimonoff
+ * Copyright (C) 2026 Variscite Ltd.
  */
 
 #include "imx6ull.dtsi"
@@ -14,6 +15,11 @@ / {
 	compatible = "variscite,var-som-imx6ull", "fsl,imx6ull";
 };
 
+&adc1 {
+	vref-supply = <&touch_3v3_regulator>;
+	status = "okay";
+};
+
 &iomuxc_snvs {
 	pinctrl_brcm_bt: brcm-bt-grp {
 		fsl,pins = <
-- 
2.47.3

