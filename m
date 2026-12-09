Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830616;
	b=giXY0byPMEkKhRBIo3ssUqDZHnIFRLwpv8XNCK6LaPVyqxNWAFao4782sOj7ssooLR0Z
	 s0w1j1OQUqfvZAeDdeByJESiFgH/tsTNUteyS/DByB8Wy4dU+FzeQKbjrbD1GE2nlY5X3
	 r5tsHLBFAbQ4WDA0y0AiocsU0tZ3fMMoONsFZTuS5WyP/BVduw9lIJI4KyBz3YW5Dlc68
	 SPrRJk+9wl0kwiqOuLUS1p41ch/wy7lIE5A5F4O3avdv/k+Vo5L/RvTXtF/0AdQ/a8RyS
	 CN/K1vlWe0TlVD7ZLSeLuZRgrqshLQu3/Z4MW3aPHLoBujxcsVUIy4uIJD183BWlVWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+/lZc6faVXBBx+N7JyeAZ/806Sq8j7G5QjsBI4epdlQ=;
	b=bsNm2r5y44zfuuRlhM6YvXAQyE2q8AlVZpxlhXqi3q1AXYuAHdaHedYjZlCQ8L2yOpxU
	 YR/6XLQirZi8egFkTne1RGfNMzjpmd3BGc8uFsAdGA2zNLfJlCMtvgMiUJcbO+c5zMPUW
	 j9hPXhXfX0H0MDHBSHVV0wnnBqPP6zT3sKBCCcOFaT87YoSohETkaLQo5zpP1XRbxkTys
	 F5vY+XQkJ2bCorvwvhAeX6LGe3r4zKDF6IrfV1sstSPSdrSVTlunap75beU7PjAx4b9dd
	 TVBdaf5YPof+4oS7emZvM1TckCepurgEukW4eH410JgL44vgHoKIiti6fKBqCV7VdoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qo9niWqq;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE668606A684
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 15:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE668606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qo9niWqq
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so8278295e9.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 07:36:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830614; x=1797435414; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+/lZc6faVXBBx+N7JyeAZ/806Sq8j7G5QjsBI4epdlQ=;
        b=qo9niWqqOiKzckS2YPPZX4ZEyWsy5E2dWeU/2i9GaOoJZx3G+mMU7g7bqgiEGV7lMt
         s792covezvb1Dx49df4EmfC++UeAu3+W4WCl8+5jCn5kjdq6tGZOf83+t0I8iF2ngftC
         pwyz2R458/HGwMp+ydE67zQKfSknrUGTODbpEtE6rLN8g1QU2B1dfyH6rWtcEWj+UECn
         hveKTB26C+49VNtX9z5Ag39AFn7WDImC6U+gM9PAGycxqFMpjRCWVweA7S9BKUOLY5Ke
         rMRykRoaG3Z3SAwMiyhkPn9acViiMvwF7U6BQvO+oRD6bOi+Ta9JgoO/7xIa/59wn744
         qgTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830614; x=1797435414;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+/lZc6faVXBBx+N7JyeAZ/806Sq8j7G5QjsBI4epdlQ=;
        b=sH44D/nZyqaMShkTP4raRt2nrS0MyPRlDXFYC5sjWYs7EL3QISso/ekDPlgxtkRF3P
         hmvrmfTZ9zs7YXaZg4sA3YEu6ATys6+oxQTC9ep8ZmJL0NPeZO8WknHfNKMbv/e5X4B1
         x6tJAriY0KoXZ63QFOesqahoZQQtb9iQj2/MOuLOpl+IIF53fgc8FN+t9PHIj5OKtUdT
         L6jsZN+yqGYW0KwxW5CwXpa8iipZEhOsjnDNWozmltb9KeJrHdbBLsd8zslm47Sjbzmh
         q7EVyH4QavSDg0jflnVCQbkkZ5IFegUoVyUsMlKqpYLJd0iwsu5qBHuw34vnhDKcTcky
         JrEw==
X-Forwarded-Encrypted: i=1; AL+hErH4YVs9b9V0+y5fkiGgwtvPKvbh0GQfVF8qhiGQKsQ0MGbnLZuDsTopKI1Ql3T/wmjTvFPWmfrXirYA@vger.kernel.org
X-Gm-Message-State: APuU4Z8a1ZwnMhZj7vUhTEqRXmDej0Bic7bN5EOC7LIGbNXzndSb1oiC
	Rj8itZYnyPyj355Tc2fDwXg6VsIhRj8ZPYVG4dlNsR4s2IZHwWyWKUJM
X-Gm-Gg: AZFdTZcZSBBtFOTrASQ2hHT88yb2TlfkYkpeivyiHbt1uNQXk3ugXb360ny4Eukvzwq
	s5eb0ACUN74IZtYOERRkeWl+v3Zyk/ONyLwGDv3/b3CLoI8DolBmpi7MoQ5alqBirS5U+J14PcC
	1a9qs8eKOl1ZAhSPKUWd5LTMXlGCBY1BHgTQqaK3UH2FpEGXlleq5XGs4YVoZ/bL4QzZISSUJS5
	qLppBf9oGp+2x8QHg0L2Hiw+n+nEZd4oCzm6SNWmC4ZoHP6B0aHHiggt0Df14v9sGLqfyBGsJYv
	4VzPzqDaxOYB/YLUr/MJPUX6cV7XtjMQv+Q6/kbmoTm/wGtiZ82NoIUFQyAihD743MDgZSeCpNX
	pmHrC+QsTh+/SeV98EqNUB9xbzleij7v6ERIKuICzck73AY7aQfLSkOfb7GtckJZtaBH0QEZoH/
	A0YtYzS7anbZZSb95wS0arMZynYau4Y9sfNJqMMX9pW/Ye89SyPVPpBc0huKNw+R+M+eO+/g6Yn
	pPpowwTvf6D1Hs4ARh52HZaYdoYjIejWOuv4OsBe7DKI2vMlGiGMXZyAmUZsuuQiBpRichcgNDJ
	qk7DT6LjOiQNWNZz6yS8OuGKKHzwBiPzIrpOcE3mKqxec+vGAAIxhjZWMWADYiaMNuivvLscIK1
	DWt916a7XjYo4et73/NQXQaXUAK/zDXQ6AfFQPQVTm4xbsb7xMiQDFrkJLS7tMt5kntyNqNgik3
	g6bnwTRpVSMk7H
X-Received: by 2002:a05:600c:4f44:b0:4bb:c483:ec99 with SMTP id 5b1f17b1804b1-4bc0ecd649amr66051735e9.4.1796830614065;
        Wed, 09 Dec 2026 07:36:54 -0800 (PST)
Received: from cypher.home.roving-it.com ([2001:8b0:fb11:0:3889:86e0:d449:e2e1])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc0f2468cfsm55783625e9.5.2026.12.09.07.36.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:36:53 -0800 (PST)
From: Peter Robinson <pbrobinson@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrea della Porta <andrea.porta@suse.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>
Cc: Peter Robinson <pbrobinson@gmail.com>
Subject: [PATCH 5/7] arm64: dts: broadcom: rpi5: Share the AON GPIO line names
Date: Wed,  9 Dec 2026 15:36:25 +0000
Message-ID: <20261209153639.727669-6-pbrobinson@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209153639.727669-1-pbrobinson@gmail.com>
References: <20261209153639.727669-1-pbrobinson@gmail.com>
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

Move the AON GPIO line names from the D0 stepping .dts file to the
shared 5B dtsi. Both revs of the 5B have name the signals the same
so this brings the functionality to both so they're the same. The
C1 board has two extra lines, AON_GPIO_15 and AON_GPIO_16, which
are covered by the padding of the first bank, so the list is valid
for both bank layouts.

Signed-off-by: Peter Robinson <pbrobinson@gmail.com>
---
 .../boot/dts/broadcom/bcm2712-d-rpi-5-b.dts   | 31 -------------------
 .../boot/dts/broadcom/bcm2712-rpi-5-b.dtsi    | 31 +++++++++++++++++++
 2 files changed, 31 insertions(+), 31 deletions(-)

diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-d-rpi-5-b.dts b/arch/arm64/boot/dts/broadcom/bcm2712-d-rpi-5-b.dts
index 3f8955560c82b..5a8f558d7b677 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-d-rpi-5-b.dts
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-d-rpi-5-b.dts
@@ -7,34 +7,3 @@ / {
 	compatible = "raspberrypi,5-model-b-d0", "brcm,bcm2712-d0";
 	model = "Raspberry Pi 5 d0 Stepping";
 };
-
-&gio_aon {
-	gpio-line-names =
-		"RP1_SDA", // AON_GPIO_00
-		"RP1_SCL", // AON_GPIO_01
-		"RP1_RUN", // AON_GPIO_02
-		"SD_IOVDD_SEL", // AON_GPIO_03
-		"SD_PWR_ON", // AON_GPIO_04
-		"SD_CDET_N", // AON_GPIO_05
-		"SD_FLG_N", // AON_GPIO_06
-		"", // AON_GPIO_07
-		"2712_WAKE", // AON_GPIO_08
-		"2712_STAT_LED", // AON_GPIO_09
-		"", // AON_GPIO_10
-		"", // AON_GPIO_11
-		"PMIC_INT", // AON_GPIO_12
-		"UART_TX_FS", // AON_GPIO_13
-		"UART_RX_FS", // AON_GPIO_14
-		"", // AON_GPIO_15
-		"", // AON_GPIO_16
-
-		// Pad bank0 out to 32 entries
-		"", "", "", "", "", "", "", "", "", "", "", "", "", "", "",
-
-		"HDMI0_SCL", // AON_SGPIO_00
-		"HDMI0_SDA", // AON_SGPIO_01
-		"HDMI1_SCL", // AON_SGPIO_02
-		"HDMI1_SDA", // AON_SGPIO_03
-		"PMIC_SCL", // AON_SGPIO_04
-		"PMIC_SDA"; // AON_SGPIO_05
-};
diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dtsi b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dtsi
index 60a6f683d1ffd..62c1f9ced80e1 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dtsi
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dtsi
@@ -64,6 +64,37 @@ wl_on_reg: wl-on-reg {
 	};
 };
 
+&gio_aon {
+	gpio-line-names =
+		"RP1_SDA", // AON_GPIO_00
+		"RP1_SCL", // AON_GPIO_01
+		"RP1_RUN", // AON_GPIO_02
+		"SD_IOVDD_SEL", // AON_GPIO_03
+		"SD_PWR_ON", // AON_GPIO_04
+		"SD_CDET_N", // AON_GPIO_05
+		"SD_FLG_N", // AON_GPIO_06
+		"", // AON_GPIO_07
+		"2712_WAKE", // AON_GPIO_08
+		"2712_STAT_LED", // AON_GPIO_09
+		"", // AON_GPIO_10
+		"", // AON_GPIO_11
+		"PMIC_INT", // AON_GPIO_12
+		"UART_TX_FS", // AON_GPIO_13
+		"UART_RX_FS", // AON_GPIO_14
+		"", // AON_GPIO_15
+		"", // AON_GPIO_16
+
+		// Pad bank0 out to 32 entries
+		"", "", "", "", "", "", "", "", "", "", "", "", "", "", "",
+
+		"HDMI0_SCL", // AON_SGPIO_00
+		"HDMI0_SDA", // AON_SGPIO_01
+		"HDMI1_SCL", // AON_SGPIO_02
+		"HDMI1_SDA", // AON_SGPIO_03
+		"PMIC_SCL", // AON_SGPIO_04
+		"PMIC_SDA"; // AON_SGPIO_05
+};
+
 &pinctrl {
 	bt_shutdown_default: bt-shutdown-default-state {
 		function = "gpio";
-- 
2.56.1

