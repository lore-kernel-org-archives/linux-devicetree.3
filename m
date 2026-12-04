Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397070;
	b=2SNESTmakI6asIQj2gDDOXfmsNK+gHNyhBdpmM0azqLe88oTIM548iH4cDUJpOcCAKe9
	 FsuOqgXqkdBzj9bifIabbNd6o2d2KwkTubZfc7qpE+7f75RZGiBvxFgGDo/Ny5vsnckh0
	 yyXVcPXbwv9qzy5UbnW4Aiu/CgpjQ3DnqPwEhl+wXjx8uKno9lD9DSRV/z9kf9pBrLm6r
	 IAK2a7MMqdykfiCh3IGwwaxfN/rYOwuJfoZnisfJm99x5xGPXdXs9BKhsYzONmNUxuYKk
	 +Zfh3q7GOrlBr3qZq2xI7DGBUxejllowIeLYrcx5ufmlZCKUQG7LnUMOExQG3xWcB/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nWylTqHr0WC7eSrL7AzWXr8UaTCXOBJrKrc7eqGPmUk=;
	b=bCZ2p+mKllvO+nzo1ZFicbSrw/+68K+wsdjz12osp9JfEAk1GThbuLVB4ka7rnYZlWrv
	 qNgwRwJ0M4pqf+080BmA5dYRWh/uEbWMwPVWV+e6LQmjcGfDPNt8uzkuFzSbgoIjE0WCj
	 mfZ5iiP91XMZOWkwxOX4G1HqBq5Cm8dwdQFA/0gk70hfUZkKjRS2XDXJCw6UfE+tY6M36
	 F/tka6gl+XsPX4xjgQNORCRdWg3ZL6zamhfn+rea9WsvRVukXY+pkYxEK5UDz4JN0C63T
	 wsKtUMXVTG9WuMh3BXEtEpMESl6NqsDc33MmFp/WmYwU+9DxvHzOfcNgjtuSr2wkv2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HsYZRoAe;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07378606A333
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 15:11:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07378606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HsYZRoAe
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b8786bb305so1273640a12.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 07:11:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397068; x=1797001868; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nWylTqHr0WC7eSrL7AzWXr8UaTCXOBJrKrc7eqGPmUk=;
        b=HsYZRoAemCGVbXKyolGwd/XEyuZ7rBN9FNPySgvQXqOLBk4Dc2iURPJRhhpsAxWg80
         QtYgaB6N8A5ePCM/6Lk+QMX6DaMXE5ewsktLYHGmSP05A7mgmi/0ymrWSjTctqDfRYsX
         5h1BPds6D+bTSFAJJjoYkyD21Yle4AoQ6pmDjl40lzG+bDXQEdseTCPzGhs7DkNNWez8
         9X9spytlBF+iczixEevkzMdYTBJZkEwEUf15zwzLPUDik6KVS/i28mQU1rs5/VZYhbEC
         GaNXWa88tW5nPwVD8RMQHWivW57EYXJm+g23IOtNsL2kjV+Tf6XSSRlZFb1FljSYDsnW
         7GHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397068; x=1797001868;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nWylTqHr0WC7eSrL7AzWXr8UaTCXOBJrKrc7eqGPmUk=;
        b=UqMMagloTaBbMPjJIh/b+06+whi3p53iyg8LqiDuJSdUPJq9w3cYyhGQaW0KLh6G8H
         6qJeStKxyV6QPErO3AIxlY10wwkz2CsYpuLiVOEB9P9LjyHyYPRjUjXztYmWMRszmTsC
         rY0IcsNYGvxrYKgFmAMwMoQAKJQXLrp/KN/Gj+y5TRjuo0PvgLBlQOh+g8kpl89k46Z0
         6lb02M1thGU/aN3dF+FyR+qi8xBSxLK0TGhvx44CTWFzZ+KOr+sEBfgyE1MKqfZ73/1J
         o+0wwfa79tZmNYIkZ/2Vg0Eltr89Ikf096msJmFOKtqgxBMhvZhFOlBIXU9KTweuPHmv
         TrIg==
X-Forwarded-Encrypted: i=1; AL+hErFaDlZg3wDfzyksJSyUJNWkTP4LuIhgpVqrg9bdzQqHYZy67sgpqgx524nSJSeNUbnR226vq6BvDhPL@vger.kernel.org
X-Gm-Message-State: APuU4Z8/RKkacd+OxQwca8MRB9FyOhnfcCergGtfqtH74xtWChlJNOS0
	T9vYgjcc6BqEchCJy8DPDASH/zltGMNVWr/IdsEPN6XTZ8kJwPwWU0C2
X-Gm-Gg: AZFdTZf41w5Q/fKl/6WlFda3blWYvsubynKOaXVKMhen6kPX+NyE3ZWC1HznpbS4DjS
	zV1GXtOY77SYAfUcLHIxh3NWXkMB542Lj2xwAtbQuP8psmy5bbccqZEnQz36EO/z1MPs7Ix5q+z
	6oa5EWzGeJsGPunfBYbDRgTHDd32JfMZJka1YZ+AtVagQF44swry8Rlbl4XcLzfJHS+sANG0um/
	V0e2tLMLEZbUQZTdxG5z7xbwWFaNjIct6SKU0K5GkRZTvDQtWurERae0BQAbMWqGIGC5XBOKj8n
	J4pmOfyqA5fhN8HV0F1R0tqwfcvxWUEtQrsE96feN9qM3ED0qSlboS57rjWGAQMpekLlQ3+gp1N
	WPyIVnaK3swtwQK1xAeZlnTr/JPixDIjnmYHSerbEsYIhpl8oU6ykACD8/viq/V38CdG5as4Y0S
	22wMF1nb8Q8vAMD5xGQ6bLl2OEenDOml+CA+5abr5tvmXVMq+nc4qGOsNlHh7ix07Y6SoRYO5Ng
	RfT9BEdeMcZ3qDWZ2lx7GQZgZSV2HI+uAqp6hPMLQYpBycNfse+wxsPHawHzuyOpLE2D8wEbGUd
	VchLSSPURkFwbQISulcvnoh6qqGe
X-Received: by 2002:a05:6402:5d2:b0:6bc:48c8:e065 with SMTP id 4fb4d7f45d1cf-6bcc1837d03mr1555476a12.17.1796397068248;
        Fri, 04 Dec 2026 07:11:08 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:f785:7f17:f988:40ad])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbf9dec5sm943468a12.8.2026.12.04.07.11.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:11:07 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Rob Herring <robh@kernel.org>,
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
Subject: [RFC PATCH 6/6] ARM: dts: broadcom: Add ASUS RT-AX56U
Date: Fri,  4 Dec 2026 16:10:52 +0100
Message-ID: <20261204151052.393800-7-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204151052.393800-1-wafgo01@gmail.com>
References: <20261204151052.393800-1-wafgo01@gmail.com>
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

Working: serial, 4 CPUs, watchdog, reboot, NAND (read-only, stock
layout) and the WAN port.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/Makefile           |   1 +
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    | 124 ++++++++++++++++++
 2 files changed, 125 insertions(+)
 create mode 100644 arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts

diff --git a/arch/arm/boot/dts/broadcom/Makefile b/arch/arm/boot/dts/broadcom/Makefile
index 2552e11b5..c41ea0b50 100644
--- a/arch/arm/boot/dts/broadcom/Makefile
+++ b/arch/arm/boot/dts/broadcom/Makefile
@@ -40,6 +40,7 @@ dtb-$(CONFIG_ARCH_BCM2835) += \
 dtb-$(CONFIG_ARCH_BCMBCA) += \
 	bcm6846-genexis-xg6846b.dtb \
 	bcm947622.dtb \
+	bcm6755-asus-rt-ax56u.dtb \
 	bcm963138.dtb \
 	bcm963138dvt.dtb \
 	bcm963148.dtb \
diff --git a/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
new file mode 100644
index 000000000..999270e94
--- /dev/null
+++ b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
@@ -0,0 +1,124 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * ASUS RT-AX56U (BCM6755, BCM47622 family)
+ *
+ * Stock CFE has no PSCI, so brcm,bca-smp is used for the secondary CPUs.
+ */
+
+/dts-v1/;
+
+#include "bcm47622.dtsi"
+
+/delete-node/ &{/psci};
+
+/ {
+	model = "ASUS RT-AX56U";
+	compatible = "asus,rt-ax56u", "brcm,bcm47622", "brcm,bcmbca";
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
+};
+
+&CA7_0 {
+	/delete-property/ enable-method;
+};
+
+&CA7_1 {
+	enable-method = "brcm,bca-smp";
+};
+
+&CA7_2 {
+	enable-method = "brcm,bca-smp";
+};
+
+&CA7_3 {
+	enable-method = "brcm,bca-smp";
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
+/* WAN, internal GPHY */
+&sysport0 {
+	phy-handle = <&wan_phy>;
+	phy-mode = "internal";
+	local-mac-address = [7c 10 c9 e2 3a b0];
+	status = "okay";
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

