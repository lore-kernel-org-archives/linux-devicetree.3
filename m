Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511877;
	b=E9LdRytORgXBQAJcL9WvmGG021EvPm3axcK+zN+jQ7wWTKLH2cQOL9RGXMeusH0Ubi//
	 uzI3VUYckedBoTXDIPE48YHVKmwT3SAqv9EMVk+S06vBOQylvvGj3QTK7jTeKzcEe7oYp
	 +p+LbwS/tEVC87cS4Nla254RqtPtBsiwH0OYQE7LV5UpLKDR4bltw2R37zpbuWXttZaVR
	 i7IRY7Lcg//GZVPuzVYqtev8M7vd7LXKh0QY1l56zssKs9TCxEcagUQlQHe3GzMW45x5o
	 SKVJIB7UT7DSf8Xorhv6VkLSk74j1X4s/zLLHDCMcnTIeG3Ah2UDncjrkqj4oYoeXBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZdGsJoBTpL8x70vwwMTA7epJi1hHRsNyltuyPqWKDJY=;
	b=w7B19FQU7zsUrdhgOfCyE6P6nurpy7WG8tHMrafWxbKLjaOVy/Ii6F9hepcHPg9mundL
	 Map+7jrtH8L0MwSB7nZZMVlPK/0c9Q0mQ7pRAd3IVOOJ4U8h9W9NY3KrzgaxyYNh1ZTLt
	 M4yWJvogqf3DK7Eg/VC8gUz3KgQTbzKZqkgRHRpKmXyWifRD2PbGfDUYU+BxIJXV+qgzQ
	 13TCy/IuWbnZj6LTYyeg4Uv+zGYZQEbswxkwF7IMhUOw5PqDEV1eNqaX0ZfIlBJLvWvUr
	 Bs49yOwiIGegXQdbk1ahVmMV4aW64aDpFOnwO+DzS/qgtgN0l/B5sDiS3DKAc0Vx2WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yGQSUx74;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE9B606A696
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:51:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AE9B606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yGQSUx74
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ec72108a00so315921f8f.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 04:51:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511875; x=1798116675; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZdGsJoBTpL8x70vwwMTA7epJi1hHRsNyltuyPqWKDJY=;
        b=yGQSUx74LfJN0JoV3P8m6wa1sEKcu7qSIzEWhIFlHzCv0J0E7PVn17vs1Ef1wqikNX
         cao11aF3Qrwkp6SIaM4VF0HkCP+OSbc9cnQHuCn5ijDUCqNRq0xYzczNI0HXtteCwfjK
         wBEGUajOtr3RaignZ0tbnGFyvDX1v6L/70nY9V+dslJtTKB7SnY8FlxxNEGuWJFeVsa6
         aNBm1dfNQDJYVazsO5xLV+MrR3Iu8BZUhh3QYSBRXQ0YYm7cqRqwYWkDKjfQJs9Qg5hk
         aFLzw2gMMgFTnh1sv2DwYOtJjFbgO5/Md/k2Rrk4EzFQD5YqY2+aljM5wU3T/xpPgsV+
         8w8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511875; x=1798116675;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZdGsJoBTpL8x70vwwMTA7epJi1hHRsNyltuyPqWKDJY=;
        b=zB8zRiC25XWhcY4i/SpJiI65Yi8t1yQRrPkDIuXkhYMlo8RVAuDbJDYx3RDKGhL/BL
         U/SSUeJZCtbGFoOqFQqpk7S55x/nzwuFeEqGJekRPszJLOsGAHRlukNhkRhb8WCN94Ze
         k3ZZmMjcmCd/TdT0idu7HogEd42LKSOU0/Ntx69J/hK/TE1NUJNKjcMVINsgbbLB64Wn
         xwG52rZntnHp97M/qVmVNTLTiIKyuzH/Jkm4YACBb2mSjKlvHC2tICUVnXgr4dCrgP72
         MhOEfuliwit9itFVvCngMeu2zDXK284NhgSLAh9mlZbbBem7YYfLNVQ4PirmuEJjbQDZ
         +hjw==
X-Forwarded-Encrypted: i=1; AL+hErFbgQLVPH5tR4lUY4/uucG00tY2rUmwOFc5WHWXts1cQg/BHwaZLPQ8m8HzKacM9tFtBeMOgEyIaf7C@vger.kernel.org
X-Gm-Message-State: AB4q+uGo9HukCn1tyAO/pfF1NrQbtOfcLg+MZvOUvfLDxHmMfVxFhIV1
	B340TPBOGIqMizSGHSLE7NLy/mi9MFNkHzcwX4sEBSvwcCVDcd+apddC
X-Gm-Gg: AZFdTZcUpRLWpURxi5Hg1bMP1RO0hMPOUCkHolf23op1GdvIm5x1Np+uyqjzbhyK2le
	0qztYVnzVGyUWVztb1p9JtlTw7izYM+99bnT5iQm/jRe+EYCJ5hBQNRQ0mEgfBYBiKNuGqXEzbD
	R4mDECOPdW8AWmeRN47KpXv73QJ8fBTimxfKL4T3qVOvsJ5XBKUenyDeE2BpgGkVtf3/kS11dLV
	kPtVsZXu/5whHfqEIYEae7PgaEZLg6Ynq3InaqCoXARAR4fP/M2bU5PUlcVH3Bh/K+3jBtUSjf4
	BAIjRuVAfZ3Wn8ivoeWiieOEqDdh6k5lSIO7WzTgJlLpU5aUlZHb/3Dqk5KXx8Hh9czVDs+xcfG
	t857CoMJNHMt9HNfdsgEXIDb3Od7qvJejS+64w+X5etO0kToEkPzhY3QLB3DhF+8dT4AUHygITY
	e1rlIfasx69D/mv0XKFGrYwXruXQ5XBhN1yBO3C4qxgPfKEhGey24kZbqq8A2hlxK50Sld5nStX
	IFDszyldJg6EcXmr6bB71Q+8Q8TnAuSYi1Z6x3Sh0uY50oo5Ctjeqdd/KTr77OYeRZiETb/7HU/
	iVQaTPgC3l+q4c85oHl1uSX5rUnOfUT9NmHojd5x3sg4XYfhC737eMgxP4CXQ7GfzTRApFCYNwU
	eRZQ4GPchslitP7uni6gQOIXoCGHE5/sUJbVlC2SefR+Sicj0w1VEwA/7GZ/0V7/7vWQImrV1z+
	qOOOj3OuD2puxkaCRsl4hAHB3c8eJc7Mla
X-Received: by 2002:a05:6000:29c2:b0:488:7496:15b5 with SMTP id ffacd0b85a97d-4ec1dc6a044mr2561089f8f.47.1797511875382;
        Thu, 17 Dec 2026 04:51:15 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.51.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:51:14 -0800 (PST)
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
Subject: [PATCH v7 14/19] ARM: dts: imx6ul: Identify the VAR-SOM-6UL Broadcom Wi-Fi option
Date: Thu, 17 Dec 2026 13:50:10 +0100
Message-ID: <edae9e1f792166f031ace2959d513bac5d689aea.1797508448.git.stefano.r@variscite.com>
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

Give the Broadcom include a distinct name so boards can select
their SDIO module. Allow the host to maintain power to the
Broadcom module during suspend.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Split the Broadcom Wi-Fi changes out of the storage patch and update
   both existing users alongside the rename.

v4->v5:
 - Rename the existing Broadcom file, update both users and add
   keep-power-in-suspend.

v2->v3:
 - Share the Broadcom Wi-Fi description between both modules.

 arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts      | 2 +-
 .../{imx6ul-var-som-wifi.dtsi => imx6ul-var-som-wifi-brcm.dtsi} | 1 +
 arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts     | 2 +-
 3 files changed, 3 insertions(+), 2 deletions(-)
 rename arch/arm/boot/dts/nxp/imx/{imx6ul-var-som-wifi.dtsi => imx6ul-var-som-wifi-brcm.dtsi} (98%)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
index 7288122c26da..caac6c58e2ad 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
@@ -11,7 +11,7 @@
 #include "imx6ul-var-som.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
 #include "imx6ul-var-som-concerto-board.dtsi"
-#include "imx6ul-var-som-wifi.dtsi"
+#include "imx6ul-var-som-wifi-brcm.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-enet1.dtsi"
 #include "imx6ul-imx6ull-var-wm8904.dtsi"
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-wifi.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-wifi-brcm.dtsi
similarity index 98%
rename from arch/arm/boot/dts/nxp/imx/imx6ul-var-som-wifi.dtsi
rename to arch/arm/boot/dts/nxp/imx/imx6ul-var-som-wifi-brcm.dtsi
index 6d16ff7909da..36db8b87e806 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-wifi.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-wifi-brcm.dtsi
@@ -64,6 +64,7 @@ &usdhc1 {
 	pinctrl-2 = <&pinctrl_usdhc1_200mhz>, <&pinctrl_32k_clk>;
 	no-1-8-v;
 	non-removable;
+	keep-power-in-suspend;
 	mmc-pwrseq = <&usdhc1_pwrseq>;
 	vmmc-supply = <&reg_sd1_vmmc>;
 	status = "okay";
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
index 62ff3a50951f..22a3232074ef 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
@@ -11,7 +11,7 @@
 #include "imx6ull-var-som.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
 #include "imx6ull-var-som-concerto-board.dtsi"
-#include "imx6ul-var-som-wifi.dtsi"
+#include "imx6ul-var-som-wifi-brcm.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-enet1.dtsi"
 #include "imx6ul-imx6ull-var-wm8904.dtsi"
-- 
2.47.3

