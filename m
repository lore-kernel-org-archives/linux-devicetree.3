Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.77.101.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796333835;
	b=1my2jlQOTxHW6bHcLPWiJNJJLQitzGiG1k7cx3lYfFNQKKghQ6w8jGmB2Fnn9fgF03Aj
	 KnHpphcWCrukDgRFG0aQY6prwaqdXQ4MCrwLgzHwUcGOPqbbl7tHdqFsU68GjPY5glCv1
	 X3fXY+8BEZOqOtCLOZ7QJf8Uh21RX8cg1S3QqVtE3zMaHpzgWoP1ZoGglEm2jEgaJRVzS
	 iHCIYXPqtu2bFeCY2vj82oMHG9K8iHFsHJYe1gD2nl1nDapW5A+kLCJ9jm2T2pBkQAjUV
	 rF6Gzdgc6ZhayWxxK8tJDEq0Wh9WQKPITpZcJuMKskcnaWo2Ydx1HUJe8Ed/f1B4gBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796333835;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-WP-MailID:X-WP-AV:X-WP-SPAM;
	bh=x+eTo+bRPhynEfndNaDrRECjjH3BrxpGfGEuj5OIAhA=;
	b=VDIidLW76a0j8HfXPiwDwxZfihd3ifRbfvj973WyqEPTXl3WsxeCVSGN7viBNcC6/Np7
	 r8WApfb28XyIBecBJOLohf1k+qH5UNq47X7VwdZcbvj6qNtzVj4vEp5qobUpkSQ6x+Oi3
	 ks7r/vujGh8mFuPVLIDYTTN+474th+9szqTfUst6MTCDumLNn9J0XPxb1KqogFALL2JUO
	 v26cqWFHpY4fv7e7Ls7UjF4WwnXL9E92Dw2PcBWOuXmsBFpRaVzbS0PQjAFXgpkkbmL3D
	 Ub3NQ6bcC35Vls4TxeFFpwZDDRESMyUJoVdxO7UiiTUy1ZbjWfm8SOUg4Jl9i1Ghi/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wp.pl;
	spf=pass smtp.mailfrom=wp.pl;
	dkim=pass header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=HzXRkkSl;
	arc=none smtp.remote-ip=212.77.101.10
Received: from mx3.wp.pl (mx3.wp.pl [212.77.101.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C8AC606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 21:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C8AC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wp.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wp.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=HzXRkkSl
Received: (wp-smtpd smtp.wp.pl 15986 invoked from network); 3 Dec 2026 22:37:04 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
          t=1796333824; bh=x+eTo+bRPhynEfndNaDrRECjjH3BrxpGfGEuj5OIAhA=;
          h=From:To:Subject;
          b=HzXRkkSlU1+N2sCKfm11x0JCUosHp+MOhdyGy8cv1H8oW2naTwI9PCQdWwlQiJWKi
           klj49Ag6F5/0OwbHjvj+sBtYfyqCRq4IGHZ0y07+b6IFIZCSH/8KoINu2UXHR8HCJQ
           vgIqwSYY5eI84mH27DVS/Msg98J0wG5kyFnah6qL6bynWVh5oVx1eB5x8gV8rALEqU
           4Cr9225vlALr3sZEunLcVr1YGhXVPTRHG7m1uZF9IDUESDi38WbCu9rljSrMhHj0ky
           QoMkkUcVA8gn0NebbPCPPTP57aM6VYvBDFnI92zBQy39cywIzpZgsLOoUyW/7cCHcH
           finj5cOD95Zuw==
Received: from abajkowski.enigma.com.pl (83.5.245.190.ipv4.supernova.orange.pl [83.5.245.190])
          (envelope-sender <olek2@wp.pl>)
          by smtp.wp.pl (WP-SMTPD) with TLS_AES_256_GCM_SHA384 encrypted SMTP
          for <robh@kernel.org>; 3 Dec 2026 22:37:04 +0100
From: Aleksander Jan Bajkowski <olek2@wp.pl>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	michal.simek@amd.com,
	olek2@wp.pl,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] arm: dts: xilinx: add ethernet LEDs on Paralella board
Date: Thu,  3 Dec 2026 22:37:00 +0100
Message-ID: <20261203213702.179996-1-olek2@wp.pl>
X-Mailer: git-send-email 2.55.0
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
X-WP-MailID: b4623420d7649c13875fc0f93b41f534
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 000000B [0bMU]                               

Add Ethernet LEDs on the Parallel board. This board has two Ethernet LEDs
(green and yellow). Both LEDs are active-low and inactive-high-impedance.
Previously, the polarization was configured using marvell,reg-init
property. This property is deprecated. Keep the write to the 0x3:16
register, which sets the default triggers.

Signed-off-by: Aleksander Jan Bajkowski <olek2@wp.pl>
---
 arch/arm/boot/dts/xilinx/zynq-parallella.dts | 33 ++++++++++++++++++--
 1 file changed, 31 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/xilinx/zynq-parallella.dts b/arch/arm/boot/dts/xilinx/zynq-parallella.dts
index b4651540935a..750168657f37 100644
--- a/arch/arm/boot/dts/xilinx/zynq-parallella.dts
+++ b/arch/arm/boot/dts/xilinx/zynq-parallella.dts
@@ -11,6 +11,9 @@
 /dts-v1/;
 /include/ "zynq-7000.dtsi"
 
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/leds/common.h>
+
 / {
 	model = "Adapteva Parallella board";
 	compatible = "adapteva,parallella", "xlnx,zynq-7000";
@@ -46,8 +49,34 @@ ethernet_phy: ethernet-phy@0 {
 		compatible = "ethernet-phy-id0141.0e90",
 			     "ethernet-phy-ieee802.3-c22";
 		reg = <0>;
-		marvell,reg-init = <0x3 0x10 0xff00 0x1e>,
-				   <0x3 0x11 0xfff0 0xa>;
+
+		/* Configure LEDs default behaviour */
+		marvell,reg-init = <0x3 0x10 0xff00 0x1e>;
+
+		leds {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			led@0 {
+				reg = <0>;
+				active-low;
+				inactive-high-impedance;
+				color = <LED_COLOR_ID_GREEN>;
+				function = LED_FUNCTION_LAN;
+				linux,default-trigger = "netdev";
+				default-state = "keep";
+			};
+
+			led@1 {
+				reg = <1>;
+				active-low;
+				inactive-high-impedance;
+				color = <LED_COLOR_ID_YELLOW>;
+				function = LED_FUNCTION_LAN;
+				linux,default-trigger = "netdev";
+				default-state = "keep";
+			};
+		};
 	};
 };
 
-- 
2.55.0

