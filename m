Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974735;
	b=4Wb37FdkOd9osak67LJaxtJgU7oNe4IRoUhQmX8g/HbDrCyzkQl9v89rmmE/QrEUI0lE
	 iBFJMeZE+KIDxtf9A7j+TeImD5g8FJwhr80D9K9M2PuJC82hzc2YT/WnVzvtF71xXEG1x
	 9PPokTA+eht8qsCRGz6Oyot5sjMh+ty0aG25WLG8gXBF7yGkbdWKQcpHfvghNPHxit7BR
	 97cYvznGSbf4USdU529izL1SMRPaydUzE/N4cguUFfzYGrYDESlr+Nk+P9bIrM9UjOx5+
	 syVXiF8gB/oiuFR4qZcRV6j7wDxtOX3XtI4Wz6TRWlhW3JebXYkEWtTQKuZSYjjGXCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uIbJxhhBNJpNwTAbfB0XsGYCfu4cRHW/5gjLfrUz6/k=;
	b=2KjT14ZY8Zg3RdislYpjA18W0+iDHd/2JPGe9RtI82Tv49io4TXbjFPcWun9aqucbUOf
	 NKYv1ReIWhDlQQ+N2dJB25d9lvTrDjJHGNsbt5YLx3fYAKQHpn3fZHgTSf/jmeipFK+zm
	 9CH9VEnGAz4Hv4F16Xr+k0izVx+tZ6vGqOrEUzBuplEpMs4KlPVFuWVn+r+h4Id8SdAHp
	 o8XaQGtIXYUX5gBj1dzUFac+/LDMEHxT1G3xILPdfK6n6jEa0YJ36gAo5a04RFs35gbjZ
	 9usHl7JQL0pzeJInMlQAuL/rzZmcKPnI9nRDZ1g6w39Vqe9AK373r4oiVo5Jw3+Ooow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=AjozVrpu;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52476606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 07:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52476606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=AjozVrpu
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f02f04a426so5260005ad.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 23:38:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796974735; x=1797579535; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uIbJxhhBNJpNwTAbfB0XsGYCfu4cRHW/5gjLfrUz6/k=;
        b=AjozVrpuwvXu8sulmXfwa8kEIRbUEkQgqGKM1AloLNi6s06Ygysa1vzR4tB/8pTW1g
         U6EuG3oYegxYqW9JnQ4OV2C6Mtpuu718ZTwP6QLW7uGZcDwoLx+uHu2eatWvF0BdSn1s
         7itFECHmsGo0GddsDSK8y4oxFsou3yrsMNgKs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974735; x=1797579535;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uIbJxhhBNJpNwTAbfB0XsGYCfu4cRHW/5gjLfrUz6/k=;
        b=IcDDCMOh0xrhV2r3nhO9JMufjWnWIRM5o0FidCAVMT9MHrkoJw/e9s9Qp/ijWHVDGI
         i78eAJegPZrQn5rbLxXXKxNfbbILYZAJrDGM7icAfgE0ifcm6we6qngl0ryHYfdBx3tW
         RP7b4P3Qgpx579isZuk5aCbXM6v/Xn6N6+Wc7rBkrX/ELRoRXwwDF2aBxz1/ysTqwoNz
         kYXYXZ3jVSoB+S4j+ec/MzQnmg/12vzvBostd8nO65tOGi74xrF8wwocAKRi5Y+h6hWa
         09GTCTizuWV3MS7RvgdRqV2LMgC+9nbewl/Popra9HqMG26LBW5zMAXQI5A5PprSm36V
         mp3Q==
X-Forwarded-Encrypted: i=1; AL+hErEWnBopVLqtnHzlssozgQLoLugJoKfyGBDslOO+9bvgUfzOI4r1hAQyqtij98qQtH/WoFZuz4TI0dmx@vger.kernel.org
X-Gm-Message-State: AB4q+uEjVJXzkSjcWEl+pdJyyAyKH9hbL2QFQYu9blvtZUtjeKwtgsB4
	o/6uj6yTilax14C/kwAyCcM+tl9Rw7F3alUnHLuZQv4mNdLFtBLiatqoEBYPfCzBHw==
X-Gm-Gg: AZFdTZes2S9A491s+N0HB+hh3/UjwkhJpY62B+zDQi/bmhuzDSuv1fQF+yR7DreI4wo
	5mNlRr+r7UJD+26rqXLN4LDLASlB3FpxKQ2eNWnOuOu7EYRPbMaAR//zldUjIV4eI/0l8TQwFjj
	930R0M98WIdbQ+4Vr0w053AAW7ob84rdedDm7IpflmvgKLzzWmCUJk1p09uDlv+bA6Od5+0zmWT
	eHc3PNXNVraj9Wk3WTuJf6R5mlXa9DBW2UXsigSfjot9axK1Pql7UyBBRQ0R+50FVxBW9Jj59rX
	0oYgkqFBMLoey3V6Vy0l5fIADHNwN4qAtjukRDK99KERJBkvT41d/rcY57XssS0Rg+w4dDdvOey
	RC6FF44AjxfCAhb+x3tw6vh6K+oCnqDzCvVsWPR1LNqZNXKziyGbMlHPIfPZxhVZ+ytfd8twYCp
	8EvXk3IjhEctUjKiDHo9lI9c5igzyhmrIV4oRmLIzjAMm+WUQjE+0Srat7hoH0C/u0W47eACnfE
	8ApQEsby3u6f3wwXvQd4EZtFKnEGCjSVQyssaAkT/K+8MOb42KOzz6Wo3zo8ZsqUPihIgGr4N4V
	FP8+ax6j7cyjXQ6vTtmOLzCKB9fhx8ouwuTcgtwkgUhr7sAP6Lhf80lm5f2V0vXMEJj2jbp4RMA
	2DQ==
X-Received: by 2002:a17:903:1ac6:b0:2f0:60c4:9d1c with SMTP id d9443c01a7336-2f47bb206f0mr19930935ad.50.1796974734682;
        Thu, 10 Dec 2026 23:38:54 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:71d2:95:b758:2c1])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f47d97710fsm10792745ad.20.2026.12.10.23.38.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 23:38:54 -0800 (PST)
From: Chen-Yu Tsai <wenst@chromium.org>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Chen-Yu Tsai <wenst@chromium.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH] arm64: dts: amlogic: meson-libretech-cottonwood: Fix GL3510 USB hub nodes
Date: Fri, 11 Dec 2026 15:38:48 +0800
Message-ID: <20261211073849.1659289-1-wenst@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

The Libre Computer Cottonwood boards (AML-A311D-CC Alta and
AML-S905D3-CC Solitude) use a Genesys Logic GL3510 dual-speed USB 3.1
Gen 1 hub connected to the Amlogic G12B/SM1 DWC3 host controller's
USB 2.0 host port (USBHOST_A, usb2-phy0) and USB 3.0 port (usb3-phy0).

Under an xHCI host controller, USB device child nodes are indexed by
the controller's hardware port numbers (1..MaxPorts per the xHCI
specification), rather than the logical port numbers of the separate
USB 2.0 and USB 3.0 root hubs. On Amlogic G12B/SM1, the Synopsys DWC3
xHCI controller exposes two USB 2.0 root hub ports (raw ports 1 and 2,
with port 2 being the OTG port) followed by one USB 3.0 root hub port
(raw port 3).

Currently meson-libretech-cottonwood.dtsi only defines a single hub@1
node with compatible = "usb5e3,626" (the GL3510 USB 3.0 hub PID) and no
peer-hub property, placing the USB 3.0 compatible on USB 2.0 port 1
instead of the USB 2.0 compatible ("usb5e3,610") and omitting the USB
3.0 peer node on port 3. As a result, the USB 2.0 hub (05e3:0610) on
raw port 1 matched the "usb5e3,626" node while the USB 3.0 hub
(05e3:0626) on raw port 3 had no device tree node or peer-hub linkage,
though power and reset still worked because both compatibles share the
same onboard_usb_dev configuration.

Split the hub description into paired hub_2_0 (hub@1, "usb5e3,610") and
hub_3_0 (hub@3, "usb5e3,626") nodes linked via peer-hub, with the
shared reset-gpios and vdd-supply described on both peers.

Verified on Libre Computer AML-S905D3-CC (Solitude) hardware via xHCI
debugfs registers: HCSPARAMS1 = 0x03000140 (3 ports), USB 2.0
EXTCAP_PORTINFO = 0x00180201 (offset 1, count 2), USB 3.0
EXTCAP_PORTINFO = 0x00000103 (offset 3, count 1), with the GL3510 hubs
active on port01 (High-Speed) and port03 (SuperSpeed).

This issue was flagged during an audit of USB device tree nodes by an
AI coding agent (Antigravity). The patch and commit message were drafted
by the agent and verified against the schematic and Solitude hardware.

Fixes: a702d4f01678 ("arm64: dts: amlogic: add libretech cottonwood support")
Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
---

I got to use the Solitude board I got at Embedded Recipes this year.
---
 .../dts/amlogic/meson-libretech-cottonwood.dtsi     | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/meson-libretech-cottonwood.dtsi b/arch/arm64/boot/dts/amlogic/meson-libretech-cottonwood.dtsi
index cb8b0f98beb4..9af32d58862c 100644
--- a/arch/arm64/boot/dts/amlogic/meson-libretech-cottonwood.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-libretech-cottonwood.dtsi
@@ -369,9 +369,18 @@ &dwc3 {
 	#address-cells = <1>;
 	#size-cells = <0>;
 
-	hub: hub@1 {
-		compatible = "usb5e3,626";
+	hub_2_0: hub@1 {
+		compatible = "usb5e3,610";
 		reg = <1>;
+		peer-hub = <&hub_3_0>;
+		reset-gpios = <&gpio GPIOC_7 (GPIO_ACTIVE_LOW | GPIO_OPEN_DRAIN)>;
+		vdd-supply = <&vcc_5v>;
+	};
+
+	hub_3_0: hub@3 {
+		compatible = "usb5e3,626";
+		reg = <3>;
+		peer-hub = <&hub_2_0>;
 		reset-gpios = <&gpio GPIOC_7 (GPIO_ACTIVE_LOW | GPIO_OPEN_DRAIN)>;
 		vdd-supply = <&vcc_5v>;
 	};
-- 
2.56.1.987.g2ec0ab4260-goog

