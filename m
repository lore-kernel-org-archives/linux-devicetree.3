Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781280;
	b=BMqnRwCXdtduCn+jOiR1jDfKLLjstgR3Pb8PtzYh4G1ypWt6VlaY7+o4H7VLMfZE9VUf
	 PiIFj8M/EyrqU3/RthWfeE3VpW11Q1zFnD4vViLojjYqa4bOgTL2Hfbtc3a6Pgpu9qh0s
	 N30A5vwtsqaS4auKPLRgYs+v2XpBBOD9KEpSJse68HWs6pX9zJMC3i+bt24jqOIIxiSDc
	 Wp7eY4KOC098I0AkkHuXMlHqKERifN9yNGN3fBmLZ8oc9P1a8HbpJo1PcnwkqgeELnULg
	 n1qmAuyxZZCOk9r+Fou0E+v2dredie6CdWTpqvoY8o1muFCiJTw1LOEEQgWg41EElEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LpAamxJ/L67ylQmFuaRUHLuEvj3OxLJP/od0QQLNGOc=;
	b=2Vq5ZiS3miw6mEH/YCGT1KTfdANkGuPHOnyvlAEIHVnvXHCL3n3KtjjtuSpTUyVvYw8M
	 M/xmbrNF8I3EHVcDTtvW6HoOVJHPggczkLK58yWfUW5NEnrblLMs4v/qIybEX2OMSuO8h
	 FSa5Ob4Md3iUhmWhOQJhb7J84n5XIpPRbHJ7JVWTZJGfBPjlfMRr3ARYZNIiUqUKQUYNN
	 yvOHENpsj+SrjnoZLU8TlQu+zsrIBdKTYLf12Z7EYrPntIxULlzgWJijGSJpY0Jcq0fc5
	 QXz+rfsABpbRstU1lX5AiAmI7O/JDtWumTysGPhZUN5ORWNSrEJbH1p4fbHElFx/AZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbdUqCij;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79143606A6A2
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 15:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79143606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbdUqCij
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso6206989eec.0
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 07:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797781279; x=1798386079; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LpAamxJ/L67ylQmFuaRUHLuEvj3OxLJP/od0QQLNGOc=;
        b=MbdUqCij0CIBHOHcAURyXOJ/FSzIncCpzcMrl/0I7pM+pMjjxndbhHDMG7Zdi5wQRY
         KKjZBA8wqKAK6fs4ueJtg8KybS1fXLZ0OZ9dIvfXWr04wZnHh5rJz0ctikvcN7NFDzrL
         VDQ4ICtnN/2nTczQVbXUHX3UVkmr8B3gX3vJ90B1/IUUuJNuT0u+GQeRwMAT0PmBNcbc
         gHCzG2+eXbfO/YVLnWh+4CvHim/nMx52IXgAXfl6r800aTA/SvmzI6fCUlFGD32JwwxS
         +gZNmySyvQtS/0esNuuitlts9NBhKs+8hC+1qHxpGu/6GWeDzi2SadOltxNbAYmIyeTt
         RJrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797781279; x=1798386079;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LpAamxJ/L67ylQmFuaRUHLuEvj3OxLJP/od0QQLNGOc=;
        b=sOnnLdavRDP8AjNRtlToz1FieQgoYYa60CNFe80Kwm6Uj8mhenPpm+oSvddE0J1lcs
         n3723dbwXXO+5lOlSN5ITHlofvuapEk0RjzHt4IAx20vDNd1g0Y7TnioflrRM7sqQ2g9
         OXlTd+sfGxPxnMgfRtXT4CimPTvVK95HeehnRJiJ2VX9sAmLnSRCDT6IGSPGq5Zra5ha
         rhLmirixgy1oTZ/3aUMbezp3ZzUmL5j2DfO0PwTWGPgPJTwVeVt3jw7GYtNNyEDrEuJY
         6EVZ1lRTqGiH7gjdLdPVX7n+go5gxpvXxYF9h/Pda800QiVRS0VBgpEynrMoygfFg0mi
         Qj/Q==
X-Forwarded-Encrypted: i=1; AL+hErGpxed/E90zulRr0rjP3TMt+KK+3wRXIe8cVZvkvycfzR7ZpvE2aMzsRTJcE6Ko85rJNHRuKo7JnNct@vger.kernel.org
X-Gm-Message-State: AB4q+uFcsy5Ou3ZZQ9itEwcsFwvcIFlAJx7qQwUoWdiTv92w+Oy3QLrT
	WDI93ouFklk1Ax5qGvgeA4UKz+CPwQ764lMZ6X9OXyHi1Bawy6hw7d5x
X-Gm-Gg: AZFdTZfW3YgW5RPPQU07X6zDjgUq2CnQSFUp4I7t2tqXzVsgUEWhi/ysp9lF4FXqdcG
	KrAiODYGbqUJCzuk32lNN91fDGLU1x8YTxSNeP9/M7c9VY+qaiHP9CCRzL+67euiXEC5nsAtRAk
	8ZKNqgS6BPicw/RGmefIkSd11jnrQCh97eDEYE88tE6teWKMKDMnLaNz16XIB3SSWz8NIxWTlHA
	Rpdzzpdc2eMPM0TxtJiaAX3+pYztIRmfAT28PoKEt33RH7Ga3AfodN9p5hRWEplq4hog93usqta
	sB3aQAk8zA8R4Xnapv61UsXwZWYwMBh2EDzqRfRZzX4fsWoDlXoZzr8P/P1eg55IshQkf+Ncg7Y
	zv/5lnVXMBM5NVNZOLC+z6DOPj9ma+PpsW/O12ucpRkQb5QDusT3R7gV26bW/+IXQ9wxaxxAFKw
	48dqZzV7h9JgxH6wsj/Q+30+n9qHRICQpB0dbvhKmNoWV1+mnIR05VKYDi+3MQDffl3iQ+lTRbw
	kHzxLWtDIiaLEICzkw1LZ7+YMpa9iDNPGaA3hwW468uTCSSwHnULRJw+2i3hLgH29DY3WpYvDD5
	VoiE8zDzZdQV7KPQucsZMYP106Yahm3Jd8t7OfUy1gVpU0+XBXYVHrIVfFHNBtE9wTh5RZKC/JB
	qtfosestV1Mvg65EiJ/sN
X-Received: by 2002:a05:7300:5415:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38a9a3c1a21mr6872199eec.14.1797781278613;
        Sun, 20 Dec 2026 07:41:18 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3375b8sm16162993eec.11.2026.12.20.07.41.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:41:17 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Vladislav Leonov <vlad@zlab.su>,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 4/4] ARM: dts: rockchip: Add Luckfox Pico Mini B
Date: Sun, 20 Dec 2026 15:40:55 +0000
Message-ID: <20261220154055.2545623-5-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220154055.2545623-1-weihong.guan@gmail.com>
References: <20261220154055.2545623-1-weihong.guan@gmail.com>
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

From: Simon Glass <sjg@chromium.org>

Add the devicetree for the Luckfox Pico Mini B, a small board using
the Rockchip RV1103 with 64MB of in-package DDR2, a 128MB Winbond SPI
NAND and a microSD slot. The console is on UART2.

The ubi partition ends 1 MiB before the end of the NAND: Rockchip's USB
loader, which every flashing tool goes through, reaches only the first
261120 sectors (0x7f80000 bytes), so blocks past that would keep UBI
headers from an earlier image across a reflash, and UBI would refuse
to attach.

Signed-off-by: Simon Glass <sjg@chromium.org>
Tested-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
Changes in v5:
- End the ubi partition at 0x7f00000, 1 MiB before the end of the
  flash and 512 KiB below what Rockchip's USB loader reaches (261120
  sectors, 0x7f80000): a reflash through the loader never rewrote the
  last blocks, and UBI then refused the stale headers left there.
  Angelo's layout; the reason is in the commit message
- Add Angelo's Tested-by (given with this layout)

Changes in v4:
- Drop the SD card and SFC pinctrl, now the dtsi's defaults

 arch/arm/boot/dts/rockchip/Makefile           |  1 +
 .../rockchip/rv1103-luckfox-pico-mini-b.dts   | 89 +++++++++++++++++++
 2 files changed, 90 insertions(+)
 create mode 100644 arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-b.dts

diff --git a/arch/arm/boot/dts/rockchip/Makefile b/arch/arm/boot/dts/rockchip/Makefile
index e9f9e0ac3..f1cd927e6 100644
--- a/arch/arm/boot/dts/rockchip/Makefile
+++ b/arch/arm/boot/dts/rockchip/Makefile
@@ -1,5 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0
 dtb-$(CONFIG_ARCH_ROCKCHIP) += \
+	rv1103-luckfox-pico-mini-b.dtb \
 	rv1103b-omega4-evb.dtb \
 	rv1108-elgin-r1.dtb \
 	rv1108-evb.dtb \
diff --git a/arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-b.dts b/arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-b.dts
new file mode 100644
index 000000000..324faa09d
--- /dev/null
+++ b/arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-b.dts
@@ -0,0 +1,89 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Copyright (c) 2023 Luckfox Electronics Co., Ltd
+ */
+
+/dts-v1/;
+
+#include "rv1103.dtsi"
+
+/ {
+	model = "Luckfox Pico Mini B";
+	compatible = "luckfox,pico-mini-b", "rockchip,rv1103";
+
+	aliases {
+		mmc0 = &sdmmc;
+		serial2 = &uart2;
+	};
+
+	chosen {
+		stdout-path = "serial2:115200n8";
+	};
+
+	memory@0 {
+		device_type = "memory";
+		reg = <0x00000000 0x04000000>;
+	};
+};
+
+&sdmmc {
+	bus-width = <4>;
+	cap-sd-highspeed;
+	disable-wp;
+	status = "okay";
+};
+
+&sfc {
+	status = "okay";
+
+	spi_nand: flash@0 {
+		compatible = "spi-nand";
+		reg = <0>;
+		spi-max-frequency = <75000000>;
+		spi-rx-bus-width = <4>;
+		spi-tx-bus-width = <1>;
+
+		partitions {
+			compatible = "fixed-partitions";
+			#address-cells = <1>;
+			#size-cells = <1>;
+
+			partition@0 {
+				label = "env";
+				reg = <0x00000000 0x00040000>;
+			};
+
+			partition@40000 {
+				label = "idblock";
+				reg = <0x00040000 0x00100000>;
+				read-only;
+			};
+
+			partition@140000 {
+				label = "uboot";
+				reg = <0x00140000 0x00100000>;
+				read-only;
+			};
+
+			partition@240000 {
+				label = "boot";
+				reg = <0x00240000 0x00800000>;
+			};
+
+			partition@a40000 {
+				label = "ubi";
+				reg = <0x00a40000 0x074c0000>;
+			};
+		};
+	};
+};
+
+&uart2 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&uart2m1_xfer>;
+	status = "okay";
+};
+
+&wdt {
+	status = "okay";
+};
-- 
2.56.1

