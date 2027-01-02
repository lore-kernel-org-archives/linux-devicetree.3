Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900445;
	b=xoBRNPdQljepQpPLpNRiCkapybMWgvJAHgYumRVN0P0/WQGjxbzJ5VAK/CJVFh5l86x/
	 OQAlc3ywtDOBILfNiwCwtCTyk2PBZ9T3+AMCMA0Mjf6sz2EwhxBHbMHFf4llTfPa6u2Qs
	 hUypObnpDOJbRJuxDh7Ts6jIN9ZJL2sy9xYPwuPuXR5VFk5GF+16E3wAH2bUDMQR9jW/F
	 B/ll3DBTCQC4p3UOZI/kdKRv9k3FFwl67xE2dkym7Wl7pqiyrfoVwo/bohQ0g30GqM5nV
	 c2FLJmduU8HDtpVwn9Kdo5AYmBZ5fZdWwAoAyTVqpNg7TSDhZfybLWqjwz3TacQQgow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=lVRlgBMD5Uc23BeS4A1mYhxDcN/+A94Pj6S1WsIryk4=;
	b=kr+6XiZ98+hLaiaO5J9nrb8IMOcshWV7OZ45G3nK/gRvCmiIE7tLNgrfnm9+z5tasvhl
	 g4NMlUjwhmllTJudUI+Ulmu6lWT/Ed+j7sbpxtXFHOnjzSYtGYSH4bvVylmto0iM92ZL1
	 q0dLH6QsYzYH5PDx22Zud5Ti1JKgJAfSF/Qx6ndf4u6AM8xSX7LI7YynKybwYzHBWvEhw
	 6yMi1TDZU2TBoKhqbijFD3sMtith3UNh75kS6E/4mOgXJzHkZzMYQCJu4P2q83QJv+8Ot
	 lOEgYNRZ5+K399nj8Q0idrpZp6XtcUOh9WdEF4y0CjKYUM3RMSQDcWHF7PIBDwxVA2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="j2/NW76g";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1CD1606A690
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 14:34:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1CD1606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j2/NW76g
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bf5539cb79so918225e9.2
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 06:34:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798900443; x=1799505243; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lVRlgBMD5Uc23BeS4A1mYhxDcN/+A94Pj6S1WsIryk4=;
        b=j2/NW76gqjvvayLPQaikAL8U2yy6NONncxKSIwNH3wsglznAYsb+POMJeup4l/JK9j
         DsFhCzQm5vaE4ye/yTuSFDW1SOSXMrN+B3bvNZoqyIABNHsZaCHHl2kOHKv1BhKjGE6R
         047f2qsGbdz1rEnA7rFLDxHQSC3DlLcIEwcmhL5tK91I6eKkN6qDzq6Y7OWchsohmb3y
         EtZifG1DKNUs+Q5bt3O4Ko0Up4g4/Mvna7QtkbCH4zruDOinl8oym/bTp3laPPSuhuxD
         eABFfg3mzWUDDHgfE707QvZYv8FyOoZZiOPNnGi77ge3S6rIqsxrv5nKVNsBX/jr3LpF
         yIqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798900443; x=1799505243;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lVRlgBMD5Uc23BeS4A1mYhxDcN/+A94Pj6S1WsIryk4=;
        b=t5ciNmES0XqbmAij5lVNkKDfEky8rp9XV+yFE6Rz0wPoxSzar+Z8PTp7DLOrNPWs5d
         ePkr3fN8GiczbK7ItNjtg5kH07YeZNljerZ+TNi4sE3qRPhak33GQPSqD2tztl6/yaGB
         QpeNWLLBR235H5OXn8SMBc6pWwBaU1yT+VXFAwVLvrvz8O5qSQiMe26SfLap0k5Ix0ou
         iqw+f4jt2aFdJ/iqt5ttucMMP7fVRCzoXoVlnEVbflv1DwjcTxEdmNO5K9cTHlCPVCaP
         Wjnn4NgdNTdHWhFPR3EYRzWOVTXJ1IlyXZk3dvONkwCzpL1XMYi4TjtwgcbZR023GPFO
         DzXQ==
X-Gm-Message-State: AB4q+uEcm1/DUk/KnlvLOrsStrPBKZua7pGGQDJuvcK2dwEH5zqNbfy/
	KUhtTModdmKLDBL5ocY4dvAnv7FGgE3Di8dhK+ZZ7vFCNIWNMOaDskx/
X-Gm-Gg: AZFdTZe4sYNoMZc1sdxN0lDLEpz+0XDXkAS230xyTY/gsK9g8jI4cKsicgriIouvcKf
	5RhneWuH3W5mT3Y6M2bu0eM4mvv1Rba2yKmRDCdoIXbYj9+5LcUW7OfaIj8zGBe7099qpzsEfNs
	QAX3H7CzrdtjHh31W2FO2L7q2fUQAInH2gTfCqEvcyZcJEtNiFPinqufTRC5qvMbRnnJsioBqUc
	mf+YeUeLemyH9JmtvsRDp+Mwf0xAL3y1AEt/Zy+O5MWtC3oUphkB/MycbyGd2CsDuVR5OEL+4O5
	/+HZFzHpbn6ZsfA5mwK4NNEAVH+HQqeny4e8z4OGyx1ccTskl2+OD5Co2ACEpB4eHv5QX/aPEC3
	Nf9EYNDKrtyXJBmgZEE2+bwUEOgxqL15DFxJFlGLgCr4qXPUrI5hcemDeR2Vg1TxWNM1C33zRCY
	mAJ7zDa2OxX5tUaLZ+AuQJyIlRyf2+qEzmn9pEIthwZwY053na2W9YaYDwa5wVJdBEJD0KOpYm5
	hI6T1h1t3SIZCcB4CWcesDteT+E3kImJOnWfYycV/FNemi4l3twhwHLlCokREjHNvYGIHdeAZYx
	GBLIGuYT8ZVPLKdeWcAurMP8Of9OHP7n3ysXWLcurqi0PyA1
X-Received: by 2002:a05:600c:4ecc:b0:4bd:b9c9:557 with SMTP id 5b1f17b1804b1-4bdcf8d71damr535227145e9.23.1798900443070;
        Sat, 02 Jan 2027 06:34:03 -0800 (PST)
Received: from [127.0.1.1] ([79.117.201.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm916980685e9.7.2027.01.02.06.34.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:34:01 -0800 (PST)
From: Jose Manuel Delgado <jomadeto@gmail.com>
Date: Sat, 02 Jan 2027 15:33:47 +0100
Subject: [PATCH v6 3/3] arm64: dts: amlogic: add Magicsee C400 Plus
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
Message-Id: <20270102-magicsee-c400-plus-v6-3-e090d6a74d53@gmail.com>
References: <20270102-magicsee-c400-plus-v6-0-e090d6a74d53@gmail.com>
In-Reply-To: <20270102-magicsee-c400-plus-v6-0-e090d6a74d53@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Jose Manuel Delgado <jomadeto@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798900436; l=2583;
 i=jomadeto@gmail.com; s=20270102; h=from:subject:message-id;
 bh=axfgBl7Yr3Ua3sgVZQXRLNGzsqtoARCLNUpNt5rDeG4=;
 b=4lNfIMzgB/G7v356+SBsVNMwb6iDsNfM0w8JRO9N8qs78R8RqDgT9ddITymRaoC6Fwj8rj5/D
 YbuWd/f9IkGDy/AwFsp3jKEpVp6oUbnlnjXoX8BvToUWP5EzI34ZfBH
X-Developer-Key: i=jomadeto@gmail.com; a=ed25519;
 pk=6rbeOYZ5L5xTv+UcgGvzqAev1CQDmqqEb+7hwO9nPJ4=

Add device tree for the Magicsee C400 Plus, an Amlogic S912 (GXM)
based TV box.

- Ethernet uses the internal PHY in RMII mode.
- The SD card detect GPIO is unreliable (electrical noise on the CD
  signal), so broken-cd is used to poll for card presence instead
  of relying on hotplug detection.
- Bluetooth (QCA9377) is attached to UART_A with RTS/CTS.

Signed-off-by: Jose Manuel Delgado <jomadeto@gmail.com>
---
 arch/arm64/boot/dts/amlogic/Makefile               |  1 +
 .../dts/amlogic/meson-gxm-magicsee-c400-plus.dts   | 40 ++++++++++++++++++++++
 2 files changed, 41 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/Makefile b/arch/arm64/boot/dts/amlogic/Makefile
index 369c435f03d8..18feee7a4d68 100644
--- a/arch/arm64/boot/dts/amlogic/Makefile
+++ b/arch/arm64/boot/dts/amlogic/Makefile
@@ -76,6 +76,7 @@ dtb-$(CONFIG_ARCH_MESON) += meson-gxlx-s905l-p271.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxlx-s905l-xiaomi-mibox4.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-gt1-ultimate.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-khadas-vim2.dtb
+dtb-$(CONFIG_ARCH_MESON) += meson-gxm-magicsee-c400-plus.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-mecool-kiii-pro.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-minix-neo-u9h.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-nexbox-a1.dtb
diff --git a/arch/arm64/boot/dts/amlogic/meson-gxm-magicsee-c400-plus.dts b/arch/arm64/boot/dts/amlogic/meson-gxm-magicsee-c400-plus.dts
new file mode 100644
index 000000000000..bad9e112975d
--- /dev/null
+++ b/arch/arm64/boot/dts/amlogic/meson-gxm-magicsee-c400-plus.dts
@@ -0,0 +1,40 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/dts-v1/;
+
+#include "meson-gxm.dtsi"
+#include "meson-gx-p23x-q20x.dtsi"
+#include <dt-bindings/gpio/gpio.h>
+
+/ {
+	compatible = "magicsee,c400-plus", "amlogic,s912", "amlogic,meson-gxm";
+	model = "Magicsee C400 Plus";
+};
+
+&ethmac {
+	phy-mode = "rmii";
+	phy-handle = <&internal_phy>;
+};
+
+&sd_emmc_b {
+	/delete-property/ cd-gpios;
+	/*
+	 * The card-detect GPIO is unreliable on this board (electrical noise
+	 * on the CD signal causes the card to be missed at boot), so poll for
+	 * card presence instead of relying on hotplug detection.
+	 */
+	broken-cd;
+};
+
+&uart_A {
+	status = "okay";
+	pinctrl-0 = <&uart_a_pins>, <&uart_a_cts_rts_pins>;
+	pinctrl-names = "default";
+	uart-has-rtscts;
+
+	bluetooth {
+		compatible = "qcom,qca9377-bt";
+		enable-gpios = <&gpio GPIOX_17 GPIO_ACTIVE_HIGH>;
+		max-speed = <2000000>;
+		clocks = <&wifi32k>;
+	};
+};

-- 
2.98.0

