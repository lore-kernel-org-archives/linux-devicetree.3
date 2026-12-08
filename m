Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749198;
	b=2/sdBpxJh4545Hp1lNvA2sIpICHtg0OlsxfJaElf9pFuUg5xhMnv3W8PHrZebh5ofp3D
	 VCBVOP6OM57ek9OZi5Xbhd+JRhwsvaha9Ygkv8K7b4r7WB7eN0cqswg3Mfta+ok/w4r14
	 LeP1TrM+uhWYXU7VHf+y499Hq3YxoZnodWiPLhpDvdxOFzbF2OyEffDoZwZ4W0agp2A1O
	 HN16wJbtmk2/cVSQEBfvucIVl+NG3weFOkVDpmA84pBwGUWE+nBnDFLbAWAngt35GcvUB
	 HOWdXZUHxOhczrvKeTGnAOOiTUlIE0L7V5VmCwlhYKRJfeAiT27YIC+ylwslfF4a5vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CBlXNYrX4I94SMmWJ1cUTijbGZMbJ/6AQaNvkaDY0wg=;
	b=clJmnRoKLFBXxaPEo7Er1WDnNCp9Jr17F9uixnMbM96VOGK8adGOjrmkziJ/Cu/9wGyy
	 wLaM81C8qJ0W5ZMpvEFi31K184ASebRVfbe4HyYYRO2VP8x3MyCr6E/OXlHBU6Fy2w8dd
	 fTlk4VMxcaDpeHGyb4iMdt1Y20pXrooypjR/s0q92QyepGUGIURNOqHG2qzG6S/+Dgf/+
	 vqLq2coadtdKaUxNl34rs2Rf7TYBhUBPId/s4wheMv8MeBYXPOmQq9mqs6abM/OzZ5/Lo
	 2R3+wOukvauszUx+XPt1U1BGGmmQlS0zQ3FUN3QNgsRm5ExZVDo13yWfTm9polTkvpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZOErcM2I;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 414B8606A686
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 16:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 414B8606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZOErcM2I
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so7772001c88.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 08:59:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749197; x=1797353997; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CBlXNYrX4I94SMmWJ1cUTijbGZMbJ/6AQaNvkaDY0wg=;
        b=ZOErcM2If4zh6vq5tK6NbdtEOpwSr9EmnztiIx+hNQV2aR3owTjvzYwSegdLi+WX6E
         CsnoGhKhZyhRPXZk46tSDUUSr4B5fqAiMfBMJ7nPE79paBcY+CpRxiGqmgjx/pUdl4IN
         54m//opTwCKSc/33hxtcYcFYvMzeMQlsMla8/wwZKLmx5KCdjsp63mG4oWAOEvvalY31
         z4r/UYANAxxZwYowJxynVTBKma0jy6ldeSspTbEoRg4OUVX9f2qOXvLWXa8eQnyJwaDk
         s1qjEBzFzsKektJe0mlNE+A95BaDmsWHVA/uaY1LBho7AP5n7rXCzHL1AaS4EZndlXUB
         t+Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749197; x=1797353997;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CBlXNYrX4I94SMmWJ1cUTijbGZMbJ/6AQaNvkaDY0wg=;
        b=PosuDNLzJyRN+MGKxrLYNF55TSWc3Da294lFD3NhvTOIxdPkIKxnUqLrI8mdaiRFHY
         qaiV+9A70xgx7fL+elXDwxSxgbYLS2MG5B+qYCtAbqqXAokvbtC5ZPtDdgFi6Eyny8Va
         nMbO0mv9lLKOQmW6N5gVJl8OKk/o/H+J8CERGxN+SDvahpack41YWnlpjJXtqVGlnFSp
         Bb/nAA4Kg8gyP+z9rOjCpb/4SWkd6ucjhfT1LUkePdrjwjYWhi858BLrHhUgHVuya8uC
         Z0X3y60m8wk7kl2gDi2ua3TCo22cK6EzB8W2EAIZHAN678ER1co9cTeMjbNeSxVpkcKt
         t6/w==
X-Forwarded-Encrypted: i=1; AL+hErG8jv5gvHkv/dCJS68izMQFufsP848FnMY1s7478zKzBbtrulcsF6bwfwycatvwqAa54Y9JLeGhoaz7@vger.kernel.org
X-Gm-Message-State: AB4q+uFpGBQ+Enn61YN7x4Edvt3Aw5kioqtPoP/iJSKsQnYid44Cf3ma
	Pg4FXRTM0QWxrKRsG+Ax7CDTUvp9iWvO384bMNDFiscL/graD4bUODBu
X-Gm-Gg: AZFdTZf/S2faEFAltBRHPIo/l0I+p6MeRU6PE1IBmOkTOBjEVQyMky7Mf+DlcTw9gJW
	SlGY4TqN4NRei3idqIkG60rVnCFJkjETTp+/3ydnnXxLakNQiYWSl2ygDeqyuUhJbxFR0UKiy+E
	1zGHMDBA7p2/ZQeeN1YmhTv2d0RAmyrRcyHERNac4ksY0C/ZNcsR8VmpepbxZrOgEpzXWOGle2t
	GOE6iaStKaxMUGjFtqvbSKG9NRE6OIu595E2mO4qd3cqfnjIGSb0nJ1n7uLU85ksU1kPP0k12dT
	yj0/uV9711Kt58scxMpz3iWEyDnE6KGa9lEOC/A5lCkR3pxnawZCbim/ZwxC21CYI30Hgeqbhyf
	gBe/qmM5WMWES+AKr6Mq4lx9TDNfKodxQl4M/H+eJaToJyg/z7Vf7Xx/kPxpTelpKhgEDVwKxUr
	iEmfGpZqkdCGztTNpEhYqF+6VIdQ7s5dlis08e3ujH9+cMPQQ8xSplgMKwCe0LvThQBymQSKLCW
	tknu1ojiTDEfG/5q4WjGCe16N5nggmUaBWsCZdfKfoxfIlRb3j9vnu5g3fVC9olTL7M2tMbbxYh
	bf8BG34bGbh/BIImGHGJ7irjVALcFIgAF9VPbmGoGapPUDQAAzFIzR68F/Vo5VBZBh/gAcwwC3H
	X2VfbmH1P3KK7nHgTv0WE
X-Received: by 2002:a05:693c:20ce:10b0:36e:b05e:9a74 with SMTP id 5a478bee46e88-389bc5c857amr69323eec.30.1796749196953;
        Tue, 08 Dec 2026 08:59:56 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm51987381eec.6.2026.12.08.08.59.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:59:56 -0800 (PST)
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
Subject: [PATCH v4 4/4] ARM: dts: rockchip: Add Luckfox Pico Mini B
Date: Tue,  8 Dec 2026 16:59:48 +0000
Message-ID: <20261208165948.1280063-5-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208165948.1280063-1-weihong.guan@gmail.com>
References: <20261208165948.1280063-1-weihong.guan@gmail.com>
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

Signed-off-by: Simon Glass <sjg@chromium.org>
Assisted-by: Claude:claude-opus-5.5
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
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
index 000000000..9f377d865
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
+				reg = <0x00a40000 0x075c0000>;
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

