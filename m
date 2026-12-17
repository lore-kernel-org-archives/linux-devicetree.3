Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511881;
	b=zGbzbRK++nJRpxPuFQQvVVdobIecSGhIHqWZ3wJ5lWql46YVVC8F9UDl1EWxILPIuZBF
	 BGh8mK0XVoCq3uhFnBYXNJKqavx1RYhpHGF/yZjVcwnCFOTsfffNAWY4YjHLzxnxNhIdF
	 E0+ihy0nQuKkgAdQ9wiGEDcBC2hGiVUJ4g32ho5KZ1SG42tOQkJT8NpRtSuLRvnRkdylC
	 cbMUqBaUKMXkpQ/SMiCjXZ4oXwBTJ2M2gryY5NRZ1113+2+wUDawxtLOIT7jMT6TxyV3w
	 aFsUwQ3xRxEL7C7H53+zwXaA7GK5hKOwSpkDK4cag7Ot0NDMuYyFbWbF36TEBxf7SXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VVeEZoGhL/eCJUeGzwVf6jLcTL0vkXInXYmWnp5Z2uc=;
	b=VLdIii6fXPcLBmGmz1BizSJwfPJk1p226hyqXRSHuBkdOof9ceeQFRU1TMEW9Nz2+Gay
	 +1f1D6RHntlbhmTIwghm3WHB3M3DJp351ZhcZdD5PhXbj7Er6ZrKZaKu8peHDkk9j1WLb
	 nqhbWfL6SGy1jrlXNgjzgk40wo8KzdIF13/lEnQ9ds06/nwfKiG/aAak2bVCDlkAf59RT
	 yNxTn3vMB9cXYGoC3CC73fjDTjLznAA40ziExlpuu4gdN6Un6lFu+s0yfyPEFKtw0oc0Q
	 1yzJkzvqXkOAKOA5iFl6/Q8DdE/XvjE3DZxSUt76c7PhkCoE2ktfA3SrNc+SN9ACd0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UYUtEb7Y;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76810606A690
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76810606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UYUtEb7Y
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so548401f8f.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 04:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511879; x=1798116679; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VVeEZoGhL/eCJUeGzwVf6jLcTL0vkXInXYmWnp5Z2uc=;
        b=UYUtEb7Yk+AFjHPpluwA2LkxHT1LOnghT7SZh1dGNqKOqLW4bBNiU64+7IaTXQSrSU
         SjhV8Hz0sl5KUWjlw32N8pHxsaMJy3jaUQa4RSS9hPjPH8WbCVz+vF40W57zgmC+aUkF
         7tKb83rG7sQNvPhPSqzaiBiFg9fKmSAJXg5Ki03+J5/pGiLMrdgP2CIuVdwJ9Bg+gBV2
         jylbDnBHTx1v8DJ17KUK81A5Lpx6+mQ34bd8Coi9nRv/iWHi9rxdAHn+vZqc73QMdgO0
         PEsw92uIJ8ZsyMwZimJmuIBL3K2bsZol9yVR9kxt2kedP0/n86NPNdohdIzO3OpmvIdW
         aOeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511879; x=1798116679;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VVeEZoGhL/eCJUeGzwVf6jLcTL0vkXInXYmWnp5Z2uc=;
        b=StzZJurhfQHRxB5V/dGx/AuzvmOBUy9se55fAC1X8ehTRzwrhj759aRBgOkbAWxVz9
         mtf+Ok2NK6CCdoI38LRS409PrnTQuGiAb8C1dkzDf1PofxOtZ8uY9c9YuDCzhMbdthOY
         uTr493yE3jCS7JfJVLTMx/4Jx3JlZzE9GWKZYtq9N9jP3OdD0DL/Blt+UBaHrPZVoPF+
         +1QFZbYgbYcEOBxmC7CGFABYy/HoZlflpXp65rOhWHnOG8usZwzkt06swCyLt2kBaFdO
         NUUiEY8YtK8YZPnXO29U5FCELRmeo+UKQ2bMyJlpkbb3nx/rolIf0PSQF2mXVKqmjmJS
         16OQ==
X-Forwarded-Encrypted: i=1; AL+hErEPkyptzJkGHpbfdA+pa+Ywrgqg5F4ALBa+9XA/49LyYuQmD3ayWH8Y2jGUc6mAmc/qKHUCfR5cYXRV@vger.kernel.org
X-Gm-Message-State: AB4q+uFZKwEWEzVmUvvLV10heaT6myzhf/JsOwNmAEdut8DhEjjx8le4
	hWNf0nhF2zsUPKVeRVaZJlJk6akYELBdnDYEr5a1wcVsap28l8aeN0Dw
X-Gm-Gg: AZFdTZdetFpU2Lp/x3Yt4WgH3NCeJTRGU3GMy3auXjsKGKxJzMM51I2lMtCwaRGdvH+
	2G0VVhctyvFcoiNDBql1CnqP1ufG0AwbZfpijUpDZUssl4L9aOTEz6k5xHXOao2QzH831/35can
	IDfVarR2aeM1bdA5VCSk/4KfJ2Ovd5KFIvjY15FWUJ7x2PrbARtCij/uTDPdWYg+2uVYE2iZoWJ
	5BqsNJCnw7Z/7DxX83LHMbctI+feeNEiew/3dvDImxL6/Hwb06IFoT8veb7nlhryxP/8Z+f5eHD
	tkNQIC/EehbVD+o3d+dK6L3q5JF2EAVCr2Q0IhB5NWttCJAAmyTHB593es9d0/QufTJ/PumGJHg
	xO4i+egM1o88ONUXn6u56Nmg5V9qnBtSH50PM7trm99ciToMCa+ycGWVNwxeR8uiKZ/cjlcY6nE
	xJwAgR4A/wdb2kV+iOeUqWJENQl1atNl4DKDodbiZaMQhIlG3l9fzK1xiupMhc657lhWx6V7Ib2
	3a9oEb3mIqh24ZkEhNxhOHItylio6NHQZX6VKNSMggrRk0DEG0AEycpxvKQgXGNBjHEmePqYSMe
	jox+6nJX/OpcaFXVezqQ+wZPuanN2OvFMMPnycWPIpFrwLDxlCYTY3fCx6fqa0+NsLACRnrrPnN
	vIpAIxXQcxZ5o8nFgxCct6xYHrDYmuBnhLnGaD9xYOBg+BN3cReJwmNJVMkWojgVano5xA8BXQO
	obX5OR7xWRFYc=
X-Received: by 2002:a05:6000:45ca:b0:4b7:66fb:b15d with SMTP id ffacd0b85a97d-4ec1df53d73mr2501184f8f.11.1797511878687;
        Thu, 17 Dec 2026 04:51:18 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.51.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:51:18 -0800 (PST)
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
Subject: [PATCH v7 16/19] ARM: dts: imx6ul: Update Ethernet PHY reset timing on Concerto
Date: Thu, 17 Dec 2026 13:50:12 +0100
Message-ID: <d4259da750721574b9b0996a0fcafd5be8bc80fb.1797508448.git.stefano.r@variscite.com>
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

The Concerto boards hold both PHYs in reset for 100 ms and access
them as soon as reset is released. Use the timing validated by
Variscite for both PHYs: assert reset for 10 ms and wait 100 ms
after deassertion before accessing the PHY.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Split the PHY reset timing update from the RMII clock fix. Keep the
   same timing for both PHYs.

v4->v5:
 - Apply the validated PHY reset timing to the existing Concerto boards
   through the shared Ethernet files.

 arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi | 4 +++-
 arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi | 6 ++++--
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
index 4ac5e9b8d7ca..f137b9f64303 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
@@ -5,6 +5,7 @@
  *
  * Copyright 2019-2024 Variscite Ltd.
  * Copyright 2026 Dimonoff
+ * Copyright (C) 2026 Variscite Ltd.
  */
 
 &fec1 {
@@ -37,7 +38,8 @@ ethphy0: ethernet-phy@1 {
 		clocks = <&clks IMX6UL_CLK_ENET1_REF_SEL>;
 		clock-names = "rmii-ref";
 		reset-gpios = <&gpio5 0 GPIO_ACTIVE_LOW>;
-		reset-assert-us = <100000>;
+		reset-assert-us = <10000>;
+		reset-deassert-us = <100000>;
 		micrel,led-mode = <1>;
 	};
 };
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
index 63e8c6b393f8..cf658d907254 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
@@ -24,7 +24,8 @@ ethphy0: ethernet-phy@1 {
 			clocks = <&clks IMX6UL_CLK_ENET1_REF_SEL>;
 			clock-names = "rmii-ref";
 			reset-gpios = <&gpio5 0 GPIO_ACTIVE_LOW>;
-			reset-assert-us = <100000>;
+			reset-assert-us = <10000>;
+			reset-deassert-us = <100000>;
 			micrel,led-mode = <1>;
 		};
 
@@ -34,7 +35,8 @@ ethphy1: ethernet-phy@3 {
 			clocks = <&clks IMX6UL_CLK_ENET2_REF_SEL>;
 			clock-names = "rmii-ref";
 			reset-gpios = <&gpio5 5 GPIO_ACTIVE_LOW>;
-			reset-assert-us = <100000>;
+			reset-assert-us = <10000>;
+			reset-deassert-us = <100000>;
 			micrel,led-mode = <0>;
 		};
 	};
-- 
2.47.3

