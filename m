Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961606;
	b=GYIjECnpDNMwHrmMyJ4cUrIJYntFI9s+LvpR4S86qpgLtrHVRJvbP02aEIQK1nzt0ekA
	 lxV6G4ElawoRoo0uTp6C+OLlG/JUCvq3bvnwPhMEKouhEtDm741wIUsj82nrL6O3tftmL
	 qRAcom/a4CTpjodB+0BmzbKTR00CRjCCuuN4dlSiPE0Kjfor5xoIvX6gZeGswk22+LkAr
	 bCjhZP7IfToCzHhb0KoeWUH0F9542JMYfY0kV+txGyiUjol26fzs3rg/3h4jdqs0AS/gH
	 1scjCcarcFaXzcu7vDVBryO6q+hrxLew7Y15jhNGbezU3hQyUzjjDEwSY8GFLDQJS6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IJdyXHjglDjNR+ZtjpfmxSXKxKIWQXmMLVo/cMLtmKk=;
	b=ev4OEivqhtuM/G+NohrofLa/ys6yWREkybEN2y1pwE8Ci8FQlC9fehclV3yNA2R1FUIH
	 ykAUzYIUVTVMI/oIAcQrmkT/ttbXeRZ9Xf6npNra4jn9el1CUtTQregDeqyx2yX3qE9Ch
	 ASj+bcFgtsfcYLNzooO/rTzKzHByXUeGVN1+bssHpLohgZqUSk9Jf6xplmOtURe5ZWnLJ
	 PxedZp0E5bx9MeDx7OT/LcQUmBUgToDffQ6CE5+Y7K+HOiFuCRK1Khii75z27E4nNHk2W
	 yzJPqxAS0ld9eQXtsa5Myw4NbRUSaST/04O766xRA+kPWoUWTaXo1fKVdDpOwyyg1/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4AKQCk6;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65FAE606A327
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 04:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65FAE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4AKQCk6
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so109714b3a.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 20:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796961606; x=1797566406; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IJdyXHjglDjNR+ZtjpfmxSXKxKIWQXmMLVo/cMLtmKk=;
        b=v4AKQCk6uuUQT6ZNiWMUgYXROVoVpgJKfle3Pki1ByPs6dA9XHtzsM0Gazu1muaErs
         uTml6IXp0e33WPf4L6VrS6GarnH0dxvwY1fuJ7KS4zV09mjNz3t7LpNwijk5/Gtbv4+y
         eHjlyfgWsxHtciEzw5yHxNWZjPBCUs8a7SR5Eh01SZ2K3yOQWZau1Fq6xsN8fWnCeOya
         iSpVAoBLloCrXKjJjxh4Q/soKrgMixE4SzxU2VXCAdevG62vTY2DIa0lEjpqJRy/mj4V
         ruTmbLyr5nGgdDDzMuFLLuqXRER6r6TJhT8O+F73wgzDwWqPjEoNhLaj9qyDqsfLLtAf
         8NiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796961606; x=1797566406;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IJdyXHjglDjNR+ZtjpfmxSXKxKIWQXmMLVo/cMLtmKk=;
        b=DyY+ZYdEnNq1Uyrvsi45t5bi/mcHsjjG1Ku0djbpA2o59i/6iCpGKMkL4LpiFMhDra
         JZgHZX01Ujmzm4aeKeqeIXYwRjaBQIsQsOnf6Rsv6+yPrLYGztPFOJj1TcuZW6JiJXcq
         UhSm0PTSujhr/zZvdeDWVYDW3yn053Z+1qJRVRbRGeKkHveSgoVzI8UGb7BqzYEtD1OE
         oFfvDlUdSXmAmlF5VTDvxe0s4DBHqYjDdPD8YjhtHoG83q1TewiOXhSvjesoierR5+IH
         vyQ9DZNegBr3Din+lODnyzgg1pBMEhlpjYE8SY9o/9AADxwqBwTu/Ump4NxvBeZ6AR1e
         hqVg==
X-Forwarded-Encrypted: i=1; AL+hErHWdxv2+qSLMFFMVM/WpMbvOP/+NNqSd2SzrtWyz/jf4sFgtHBqBJEeWC9lqVEWHH9fefW2JKEDSI3C@vger.kernel.org
X-Gm-Message-State: AB4q+uFbyVtN/0tR9pQ5lgGnroO9CBAPdi/+fus1TPgOFD3juPWFFTxM
	oOmgxH9GLed5yaUFGttm25QlQfxQ7r+geJJVvPSjM7Bhj/+62wx9rELC
X-Gm-Gg: AZFdTZcfPxSyrD0y20LKaeAlxsUJVcv4e2YjbBrJUFBsZSjaambrVHhVKFy4AfBDWXh
	lQtkaVMQrGS47op6PwkaReSrPeFQNGMxewHk85yJyowxeHDg9ewdJBTEehFZQ1wN7XKUMKMaeP+
	GCKAaPVo4c9pRd7UczEIYaQPSqm54Ges/b/IqPWezo7NkVZj2TCj7aA38/wqTGTvnR5rIOyemne
	cgKgni6uEo0RPh+7RNrMipEVRzbiBdPwtLsp9SdPKa9gZ1zigbM/tlqPjWiV16QpHbAZC9Q1vIQ
	nve7sQ3IygN61PFTm2z0dwbDPF+w9DeIY+zKgEQ8mHBL7bxhyn5eO/3yqiccPPCN6K3Fnk1uv7A
	6EYwEQfOXzhK1QTyCwiYFW0Z0pg7lTau/EPyzAAlZfzE2/In/CGcfTgEMaSfM/ykLVZJRqVh7a6
	h1xyj9EjG5KHiXAFgWH7ghDNB1m46W6d3vpIKejVpHm/v/xt/YThRrd/05kBeTgyKtYsLmi9xmy
	NWQVewpLHCwH1inDhXGRP8wUOTaC/Yk0vPWvKR57BZ4SUN6uHAcpGqpnXLbwgukwHHZlUZC5PKX
	gGaz7ggg2lKUIFAmcO46B2UPmPEGAfNwSc6/h77wNzduybPqx+L7QneWsuWk7keoUocEjQs=
X-Received: by 2002:a17:90b:498e:b0:3b1:4018:bfdd with SMTP id 98e67ed59e1d1-3b8ba1c66f2mr839958a91.7.1796961605693;
        Thu, 10 Dec 2026 20:00:05 -0800 (PST)
Received: from fedora.tailc1fb0a.ts.net ([172.219.65.15])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0e7c80sm1130156a91.0.2026.12.10.20.00.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:00:05 -0800 (PST)
From: Artem Novak <artem122novak@gmail.com>
To: robh@kernel.org
Cc: krzk+dt@kernel.org,
	conor+dt@kernel.org,
	florian.fainelli@broadcom.com,
	ray.jui@broadcom.com,
	scott.branden@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Artem Novak <artem122novak@gmail.com>
Subject: [PATCH] ARM: dts: bcm2837: clarify Zero 2 W pin configuration
Date: Thu, 10 Dec 2026 22:00:02 -0600
Message-ID: <20261211040002.52296-1-artem122novak@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Document the Zero 2 W's GPIO43 Wi-Fi clock configuration and UART1
routing to the GPIO header.

Clarify the SD card GPIO line-name comment and spell out Bluetooth
in the shared Wi-Fi/Bluetooth include.

The SDHCI node inherits pinctrl-names from the shared Wi-Fi/Bluetooth
DTS include, so remove the redundant declaration from the board DTS.

Signed-off-by: Artem Novak <artem122novak@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm2837-rpi-zero-2-w.dts | 5 +++--
 arch/arm/boot/dts/broadcom/bcm283x-rpi-wifi-bt.dtsi | 2 +-
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/arch/arm/boot/dts/broadcom/bcm2837-rpi-zero-2-w.dts b/arch/arm/boot/dts/broadcom/bcm2837-rpi-zero-2-w.dts
index 85cf594724ef..adde7820283e 100644
--- a/arch/arm/boot/dts/broadcom/bcm2837-rpi-zero-2-w.dts
+++ b/arch/arm/boot/dts/broadcom/bcm2837-rpi-zero-2-w.dts
@@ -87,7 +87,7 @@ &gpio {
 			  "SCL0", /* GPIO45 */
 			  "SMPS_SCL",
 			  "SMPS_SDA",
-			  /* Used by SD Card */
+			  /* SD card */
 			  "SD_CLK_R",
 			  "SD_CMD_R",
 			  "SD_DATA0_R",
@@ -110,7 +110,7 @@ &led_act {
 };
 
 &sdhci {
-	pinctrl-names = "default";
+	/* GPIO43 provides the Wi-Fi clock on the Zero 2 W. */
 	pinctrl-0 = <&emmc_gpio34 &gpclk2_gpio43>;
 };
 
@@ -127,6 +127,7 @@ &uart0 {
 };
 
 &uart1 {
+	/* UART1 is mapped to the GPIO header. */
 	pinctrl-names = "default";
 	pinctrl-0 = <&uart1_gpio14>;
 	status = "okay";
diff --git a/arch/arm/boot/dts/broadcom/bcm283x-rpi-wifi-bt.dtsi b/arch/arm/boot/dts/broadcom/bcm283x-rpi-wifi-bt.dtsi
index 0b64cc19941f..cedcf3ea1b40 100644
--- a/arch/arm/boot/dts/broadcom/bcm283x-rpi-wifi-bt.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm283x-rpi-wifi-bt.dtsi
@@ -23,7 +23,7 @@ brcmf: wifi@1 {
 	};
 };
 
-/* uart0 communicates with the BT module */
+/* UART0 communicates with the Bluetooth module. */
 &uart0 {
 	status = "okay";
 
-- 
2.56.1

