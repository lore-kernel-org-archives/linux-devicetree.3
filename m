Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803598;
	b=nZ/9+k8OrDWppkE5XOYFlCRyempSLAPljdbthWNoGQd/y9PIWDy/hfDhQ4VJvp8ErVno
	 BPzADtYRvNXkrZkayVN/XPeuQ1R6mfccLqLYFO0/meDbRiE+fHWXQl0WANQAwBYZekl/D
	 mU0CWueb5qgxBpnorIW5A0QOnylyAhuFgH4Q7RE2ysZf6q1qVck8ucWzUTaTro21yV03m
	 KIFEePjM/wB/I4FNEosYbody+RRD/YKGHf1Douwse3FI8OeuVEKQOFdvhjDgC1Yvtn7x+
	 P7rvrC6BcRlYdj/g9hj6lEitlEIYgXJxOqMKUVJEnqrNkkFrC11+uZkvAP8pe32ijvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ydHnN+rFPsjrkr9x3hUSKj6RCM7Fh2N8PSMDiGftrnw=;
	b=N9aFSlcvQDUqSkcMgzukL8QlagbRvuJOGId1mOuy785nLUNtpxZhV3vJhuhs68tedPfc
	 RM5iTV9yv6XpT9raxu8wyoZixR0NO6u5Eao5hROOggYjSER6v+ciEOJ6w2cJTOSZvthfV
	 qzZXcAKC2pvDW30PekNRQ+xF2wxfjda+5ovnv+SSV/ENBE3Hy/uwgrozcvOgLfkGBznw8
	 rOF5w+jb9D90hFZdR3P+lbvncBYdWvor0j6jVPJZXC/UKZhboooHRXcvAd9+demDfXnaL
	 sb0yyiZ0kcuTlbg4vtIuheA+I+aTZQZgVPP4nncMdXLPfx8IzAHY2YoqSJDgOJG95Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b8iShv24;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD6DD606A6BB
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 08:06:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD6DD606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b8iShv24
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso585786a12.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 00:06:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803596; x=1797408396; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ydHnN+rFPsjrkr9x3hUSKj6RCM7Fh2N8PSMDiGftrnw=;
        b=b8iShv24oxohkxupvZJ4bHEj6pK0hQX7sXLzliuJk6MFK8Idw92/WRIflvthlPSiBR
         2M+GZ6nRGIVZ5AyIpDfzxHyksBpYY9sYZwqmaZ+zhupLX7jLxpMKROBBq1viTx+4iEwR
         U8acS5ndk+ZtoLm7CLSjmUz2UIiMXJrYQGqfWnnC8S0q/Twg5W7zYdeMiG7g3frx+Ve9
         0CyoCeiB1/xpdub3q9qZSl+IZXlZVY3FownnGsfcyi/FT6qFRYuK4DhQ41XrPJmNWZei
         XTdgSmO8IcYzmJFVFA+zR5aYw3gEd82dRr6AcRuyOc6e59zgLBQWc/z5nR9JzAQfWZ2l
         kQEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803596; x=1797408396;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ydHnN+rFPsjrkr9x3hUSKj6RCM7Fh2N8PSMDiGftrnw=;
        b=Ckl/Fi/eMZ1sbK1+AfNWb5WkGsrztzFuLL2lxE9M8u6bhg1QQpvqYcxqNJVAvGMtQ0
         NXKkpce73mkSharrRT0rCinx6egNNawq4P/PflAIQS915L2xQ6T/Gqu6b1wX59CuzTmb
         Wxd8HECG6bOik0MdCbVIpblMB8NeHH2duqDvB/Uy+gHUczqDVuLDJ0TXBGeoIav+NWzR
         6Zle3RpsP60t53f6jIP14w/+gI35rdbaWY6JcLhb/9qYi6gRNFCuSWqEiLjuI4PjO93D
         Hq6UFalJAQwQCkqhCditETBwpPBk0lSDfozwKV/dJQoLb4gqBthaWKtrink84ncMJaKq
         5KaQ==
X-Forwarded-Encrypted: i=1; AL+hErGu8YooqXCjgUuLDUNfh0e4F2Ksb07U5FRX+PPiNRJmUHDz2is+7ncrT81VaQXRcEMPRMCuk2b5KlkM@vger.kernel.org
X-Gm-Message-State: AB4q+uFWSptWeCDsZ5GR5WaW8yVFhTsaZGs2NRFuFmbFB8ZGn98FFVfV
	WsOKdkNChkeT39KHX1DGc8zHTZBFGzkgdnZMSByyg4EO1etlFUDcFwnjgSkJSIYB
X-Gm-Gg: AZFdTZcRH6bqNYrwX5TLANAWNHL/N6T6LFCs8/1OUHa7pCN/oSChsBVno3sjhg6SxJd
	dqyo6rzuM/5Rrxl6BnQkda6/gb79+Mj5A1mCsc+t7ojuIyElvY/BTrgvjXq+KoEMIFZvrw1A2Tj
	JsBJyA+vZBecHTcIdWU1j671lDxGt26D4sC78Cmt0rNoUof96o2t6fOAgJfM1hlP5W7LhgjbkBh
	e1jiS8B9VQu5Ri03/cn8/mk6e+upNLyn+yVn+c0o4jsAqNDF05mYrWsPBOC6tDWITRZdLejY81A
	aeIni3tId1bJNC6DJJ+qlmuF7NeM4Ef3qlLtBsQP6IsmWaKM67WtiJ/Dazw2VvKqLe8zJvR4SlF
	LMt0dIh9oZhFArfgRkMAiOtJ/VMIIG9BYiSyip/G7X2vU3WLRHCDK07HODzs3Xdvab4lZKGuDdf
	/xPpaHb8FtOEZc22NoweZkqujdNSv0i3n1CS3X9ckGuEaOgLM6iRCepl3XZAuomJh3jgNI0/ug6
	FR728/MVf9Rnh6UDbVswrFUWNAX0v2qSwZyM5DmATTEn1Rhivdiu60C773QFmp1FiOkF3dSCxKW
	QMTQNkNNEoLyGZL2F/fQXEFvIK2qmyps5cp2siEt+T/k298o
X-Received: by 2002:a05:6402:2108:b0:6b6:4dcd:967e with SMTP id 4fb4d7f45d1cf-6be65e57e7cmr891247a12.20.1796803595926;
        Wed, 09 Dec 2026 00:06:35 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be65e250cdsm483755a12.4.2026.12.09.00.06.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:06:35 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v3 4/4] ARM: dts: broadcom: Add ASUS RT-AX56U
Date: Wed,  9 Dec 2026 09:06:29 +0100
Message-ID: <20261209080629.24676-5-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209080629.24676-1-wafgo01@gmail.com>
References: <20261209080629.24676-1-wafgo01@gmail.com>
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

BCM6755, 512 MiB RAM, 256 MiB NAND, CFE bootloader.

Working: serial, 4 CPUs, watchdog, reboot and NAND (read-only, stock
layout). The base MAC address in the CFE NVRAM is described as an NVMEM
cell for the Ethernet controller, which will be added together with its
binding.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/Makefile           |   1 +
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    | 143 ++++++++++++++++++
 2 files changed, 144 insertions(+)
 create mode 100644 arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts

diff --git a/arch/arm/boot/dts/broadcom/Makefile b/arch/arm/boot/dts/broadcom/Makefile
index 2552e11b5e31..84e5d0d049cb 100644
--- a/arch/arm/boot/dts/broadcom/Makefile
+++ b/arch/arm/boot/dts/broadcom/Makefile
@@ -38,6 +38,7 @@ dtb-$(CONFIG_ARCH_BCM2835) += \
 	bcm2835-rpi-zero.dtb \
 	bcm2835-rpi-zero-w.dtb
 dtb-$(CONFIG_ARCH_BCMBCA) += \
+	bcm6755-asus-rt-ax56u.dtb \
 	bcm6846-genexis-xg6846b.dtb \
 	bcm947622.dtb \
 	bcm963138.dtb \
diff --git a/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
new file mode 100644
index 000000000000..23e2788be939
--- /dev/null
+++ b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
@@ -0,0 +1,143 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * ASUS RT-AX56U (BCM6755, BCM47622 family)
+ *
+ * Stock CFE has no PSCI, so the SoC uses brcm,bca-smp for the secondary CPUs.
+ */
+
+/dts-v1/;
+
+#include "bcm47622.dtsi"
+
+/ {
+	model = "ASUS RT-AX56U";
+	compatible = "asus,rt-ax56u", "brcm,bcm6755", "brcm,bcm47622",
+		     "brcm,bcmbca";
+
+	aliases {
+		serial0 = &uart0;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	memory@0 {
+		device_type = "memory";
+		reg = <0x0 0x20000000>;
+	};
+
+	reserved-memory {
+		#address-cells = <1>;
+		#size-cells = <1>;
+		ranges;
+
+		/* CFE holding pen for the secondary CPUs */
+		secondary-boot@0 {
+			reg = <0x00000000 0x00008000>;
+		};
+	};
+};
+
+&{/psci} {
+	status = "disabled";
+};
+
+&CA7_0 {
+	enable-method = "brcm,bca-smp";
+};
+
+&CA7_1 {
+	enable-method = "brcm,bca-smp";
+	cpu-release-addr = <0xff800568>;
+};
+
+&CA7_2 {
+	enable-method = "brcm,bca-smp";
+	cpu-release-addr = <0xff800568>;
+};
+
+&CA7_3 {
+	enable-method = "brcm,bca-smp";
+	cpu-release-addr = <0xff800568>;
+};
+
+&uart0 {
+	status = "okay";
+};
+
+&mdio {
+	status = "okay";
+
+	wan_phy: ethernet-phy@8 {
+		reg = <8>;
+	};
+};
+
+&nand_controller {
+	brcm,wp-not-connected;
+	status = "okay";
+};
+
+&nandcs {
+	brcm,nand-ecc-use-strap;
+
+	/* stock layout */
+	partitions {
+		compatible = "fixed-partitions";
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		partition@0 {
+			label = "cferom";
+			reg = <0x0 0x100000>;
+			read-only;
+
+			nvmem-layout {
+				compatible = "fixed-layout";
+				#address-cells = <1>;
+				#size-cells = <1>;
+
+				base_mac_addr: mac@106a0 {
+					reg = <0x106a0 0x6>;
+				};
+			};
+		};
+
+		partition@100000 {
+			label = "image";
+			reg = <0x100000 0x5f00000>;
+			read-only;
+		};
+
+		partition@6000000 {
+			label = "image_update";
+			reg = <0x6000000 0x5f00000>;
+			read-only;
+		};
+
+		partition@bf00000 {
+			label = "misc1";
+			reg = <0xbf00000 0x800000>;
+			read-only;
+		};
+
+		partition@c700000 {
+			label = "misc2";
+			reg = <0xc700000 0x2f00000>;
+			read-only;
+		};
+
+		partition@f600000 {
+			label = "misc3";
+			reg = <0xf600000 0x100000>;
+			read-only;
+		};
+
+		partition@f700000 {
+			label = "data";
+			reg = <0xf700000 0x800000>;
+			read-only;
+		};
+	};
+};
-- 
2.56.1

