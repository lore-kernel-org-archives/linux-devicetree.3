Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798212172;
	b=PzbI1eJfiAfk6Cq4u9AnqNegtVIDjeXKrg3wgOvcx8zVRVSUZYz4ogV4GWaynu5ez+rO
	 hjAw5qLiWt7EzmMSASQ7gQW6QRcpc8W6LSFJieK4H/bGO86lh9T/0RN9q/QFs28J2rxH5
	 CQDlPOVPsYKFllTxjphOORq6hKL9PUZqu7rUZEowWUKzc+NQ/fm+/JeJl8wy1Sd7euW80
	 k/jE290arBbe6Ho6ip0HuIERilVc4DUjtGqidvS8n4i97Z/PbQh6aW8oEaEnao+g0iiGq
	 kcPp+3P5h5Hv6oKVOJMKyelyjZjNuYsupnwZfwANmMfxXP3y9pYkR/hznYgRRK7nHMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798212172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5cExc22XAmaQyEIdzvhen1Zk26iX+wbmCr5MZsK6z0I=;
	b=eGhzCD2r8YWOqyb4pB0fdsmttLnme+LMnl2G9JDFF0ymXTrcwwsaw3GX9v2ecd8mXLcn
	 b6Ug2usroBFIQVvK2MmSYhytRJ1ensNolt8LED28OYHHAzVPgTDv94T06e2N8PRWm2n0y
	 XPCtcheUOIdYlyxbhuRqlPPkyln2lkHhq18ZeqsIXFfBzBB4AlFTjfwqEKqcRFCoAai8Y
	 GJBd4jq/NZ3NUcSR68OfGzNFwzKS0W55pVL1LDowPS8c/RQSYGc1fV/lUQmZ+gUAWgyUC
	 dt7XdSJBtsXwC5wxGtDnqUYdM7u7qeM81zqKWiIEj6nRoRt6fpBswWChlmM3Tf/AatA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wCHGbj7N;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ED96606A31F
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 15:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ED96606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wCHGbj7N
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-38d0bb7e38dso341550eec.0
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 07:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798212170; x=1798816970; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5cExc22XAmaQyEIdzvhen1Zk26iX+wbmCr5MZsK6z0I=;
        b=wCHGbj7NHQmGXTrpO1qln/FLkv1QtcmMYiqRbIZLG10TTIXXZ9fwN39dSxOmERyYFH
         qc/qbsN2oL1NI6fXTTJVOtYApqRe/R6/WpElKYkPOj3TysM6ro3RRYg7A2f+P4EnNokh
         /RqI0PSh3aFRpgJ7PgbbR8f8BOTnYaZcCIv+89RBMkt5FWCY+Jcak2CT5a+Q0JSgISK8
         5/klamnrtWnBZ+tths9Mhx+YkwLq+LEoDTbNkjaPwqe5qJoDYGCAv5rHoZnG7RjQSejt
         r1YebXb9xp1QCX2mVtvYTNUHRY8ikrNnb/Ha5p/a0Wx07KIF3897mTgXCytIbQ3zDsbS
         JDLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798212170; x=1798816970;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5cExc22XAmaQyEIdzvhen1Zk26iX+wbmCr5MZsK6z0I=;
        b=E0ENEPVVsBZWYDUWbY8C9ETW1XEZF5Jtntvx1bmwEBRyo3y+i+uUZYABamKGpSlVKI
         qaP54K2Jtn+X8cc3U3uiFgoob3Ol0kAFHTG0JrYi20KyGXw06DygVNkxX2d5nzAPmuYe
         SyozEidPmvkCWiZHLXCVRZLxnemSQANOqYFRb4qWrUFtA0zNp1gyXKFcTMp/AEciq3r0
         gmMBqiOadpF2pTgu34aJJmVL8GBjJaE7s9Sbd3EKUw0OWSh6HN2sHeIWy5Y22Pj6/1af
         eLHwlZoY0tRfu0hAUTk4P2QwhcBJ5ZLu6cZnVaK3mA+ItslQfougfDluLIvR7gYaIYHX
         3/8Q==
X-Forwarded-Encrypted: i=1; AL+hErHFFeyiEDViBbR9UDeHvOm4hGXVf/Q+YNSFcjUQvIVKxS48n1uynUqOyMyYxo2GDKJcnHKkrWdzsEBS@vger.kernel.org
X-Gm-Message-State: AB4q+uFWDVabkrl82nrFmPaMJuZRCOpGt+gaUF2lOllOS5fXjI5JkE4w
	AxQZUOoXv8uINqHf0bK91hY8oUglPVFdWZ0fUI7wyny54mwpGq5WG0Pt
X-Gm-Gg: AZFdTZcIlEeXq6AeQV/+A95Qp2zmfqnpYox1HnDOxats+FR7AK/Zhr2KtN5cPZRUX7w
	FHSqQlVBwSonvBtM4fjfWvaSic1iaVcjezoUpleK/gYtKngMbcrEAo2sVyvcpMixV0I9Zz6jZzP
	SN6viihMjZtyIHNEzlxw7KrArHsqWzr2r3pyRrzEXK6a4VulXZXDM1NXHiuRnDOVv5vxO7VjLwb
	5AaxmsIjjO2E8no/OKR+C9EsDd9F83cGMq/rY4K6TE0R4RCaRmCOaPf7+UkjnnEgk6bKdA0chL6
	SyRALqbo89O7ONBMmP9MBxGrV09elZnpHna/FguP/RdF7bZMor4/plGFDSVKHKHBn5fnEGsk4Vr
	QBsXfUFbYQCtm79Q68riyXReq9nrxhYBZ0GqT+pOBBDwA7COGJ9k32b0cYuRRQXBx9vczyElw5d
	0YZqpWA/rupwsrC5coiq2pMhRWRC9QLYNO8AhJsCcE9vD9nNGmtfAm6pKALrzI7QuorG3Ba/Ibf
	EXgQVcnpFNUH0rZmnB6qxysP49s0Ey2RlgCu0BwkvD44P/NHlhx72Ah4Ksv8Yng66LZoZYa3hJx
	hK9jiAp6La3qwQfw5HNBEmyk1W01oymMb2kaOFuyDb7UMh7wDVeK/BUErSZDNqAw8OwGIN7FtBC
	5
X-Received: by 2002:a05:7300:6ca8:b0:38a:7c33:acb0 with SMTP id 5a478bee46e88-38b27895efamr15361432eec.6.1798212170090;
        Fri, 25 Dec 2026 07:22:50 -0800 (PST)
Received: from server.lan ([103.213.4.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm1057923eec.18.2026.12.25.07.22.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 07:22:49 -0800 (PST)
From: Coia Prant <coiaprant@gmail.com>
To: heiko@sntech.de
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	bigfoot@classfun.cn,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Coia Prant <coiaprant@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] arm64: dts: rockchip: fix USB OTG power on Photonicat in battery mode
Date: Fri, 25 Dec 2026 23:21:11 +0800
Message-ID: <20261225152110.4089097-2-coiaprant@gmail.com>
X-Mailer: git-send-email 2.47.3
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

When the Ariaboard Photonicat runs on battery, the USB port has no power
output and attached devices are not detected. With the external supply
connected, the same port works fine.

Per the schematic, the USB load switch (U12, enabled by USB_HOST_PWREN_H)
is powered from the 5V_OUT rail. When running from battery, 5V_OUT is
provided by the VBAT boost converter (U16), which is enabled by BOOST_EN
(GPIO4_D2). However, the boost converter is currently not modelled, so it
is never enabled and the USB power path remains unpowered in battery
mode.

Model the boost converter as a fixed regulator supplied by VBAT, and make
the USB power switch depend on it through its vin-supply. When external
5V is present, the hardware automatically supplies the USB power path via
the diode-OR circuit, so no additional software modelling is required.

This restores USB host functionality when the board runs on battery,
matching the vendor firmware behaviour.

Link: https://github.com/immortalwrt/immortalwrt/issues/1534
Link: https://github.com/photonicat/photonicat-hardware/blob/main/Photonicat_rk3568_sch_20221116.pdf (Page 15,18)
Fixes: ba124e06ce7b ("arm64: dts: rockchip: add dts for Ariaboard Photonicat RK3568")
Cc: stable@vger.kernel.org
Signed-off-by: Coia Prant <coiaprant@gmail.com>
---
Changed since previous:
- Drop 5V_OUT.

Link: https://lore.kernel.org/all/20261102174450.3000397-1-coiaprant@gmail.com/

 .../boot/dts/rockchip/rk3568-photonicat.dts   | 29 ++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts b/arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts
index 0de422d67342..ce680428bf88 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts
@@ -59,6 +59,27 @@ hdmi_con_in: endpoint {
 		};
 	};
 
+	regulator_5v_boost: regulator-5v-boost {
+		compatible = "regulator-fixed";
+		enable-active-high;
+		gpio = <&gpio4 RK_PD2 GPIO_ACTIVE_HIGH>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&boost_en>;
+		regulator-name = "5v_boost";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		vin-supply = <&vbat>;
+	};
+
+	vbat: regulator-vbat {
+		compatible = "regulator-fixed";
+		regulator-name = "vbat";
+		regulator-min-microvolt = <3700000>;
+		regulator-max-microvolt = <3700000>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
 	vcc_1v8: regulator-vcc-1v8 {
 		compatible = "regulator-fixed";
 		regulator-name = "vcc_1v8";
@@ -148,7 +169,7 @@ vcc5v0_usb30_otg0: regulator-vcc5v0-usb30-otg0 {
 		regulator-name = "vcc5v0_usb30_otg0";
 		regulator-min-microvolt = <5000000>;
 		regulator-max-microvolt = <5000000>;
-		vin-supply = <&vccin_5v>;
+		vin-supply = <&regulator_5v_boost>;
 	};
 
 	vccin_5v: regulator-vccin-5v {
@@ -447,6 +468,12 @@ pcie_pwren_h: pcie-pwren-h {
 		};
 	};
 
+	power {
+		boost_en: boost-en {
+			rockchip,pins = <4 RK_PD2 RK_FUNC_GPIO &pcfg_pull_none>;
+		};
+	};
+
 	sdmmc0 {
 		sdmmc0_pwren: sdmmc0-pwren {
 			rockchip,pins = <0 RK_PB6 RK_FUNC_GPIO &pcfg_pull_none>;
-- 
2.47.3

