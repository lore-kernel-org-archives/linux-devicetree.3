Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623779;
	b=ILSrm/BMbb0Hb9jsFlQL8XkcpmbyS7L5q4Gi3NXtFzQ1iq++pwA3UjhWFE8bhbFdessi
	 0qsEKsUwTgb2DF/YMAD+OwCKLVRipUHg7QdfUVstola+ezSJCI7NNeRNouPF41rWMxwpV
	 BaLeJWB5JfRkxsCTZ0dHFj+7hEDprqL3psvK6pyyVDwrGBH2YIfeAMzW83VlzJ88rMc4c
	 niuOKz2KX/1US5wkIdfTpX67DOTLjlVhW+GNzckB31Mwa1ra6ICaucEHzZ0jXecU9R9vN
	 zky+cu8XBm8nD3tRcDLg5W0CaYJoubCiXQ/qvOGhqWDXDAiE4QCnTboFMB8rVUVgybA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VDu7+oFfhJl68e0B+YWf4G+jS+83aE3Bs4uPJJvwKR4=;
	b=r57suit55jgATvwiDFfCi7khg7TvKpK6d/dmlXU9Kt0+IWkVPLSd7aVPxIaYUoXu4hoN
	 XqamBZy1CakUsvdb2y0V1ktBiEykegSNekVplnXk1SLyQSYOeqxlO+QKZ1VzH2L0pZ4bg
	 GCZ6GziqbRmQeeqizYm4TkxXOW32yzH2MpZxc5kvHMIcCCFnRXkf2ln6MBeV2m6L0kzV8
	 q4aKfOq4fUTGslrN+BYAEIJ5Gk24LFYSeu+zk6QFMYTDExTWpMqWPZt3J8jGlHMvNekCF
	 N08zjiwXN/LXa6fm4vNc9o7CJqfxKL47EMrp/KBeLNXP6awB+Geun5uGCXby9lVavDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=RUanGAAU;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 334C2606A32F
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 19:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 334C2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=RUanGAAU
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1652160f8f.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:56:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797623777; x=1798228577; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VDu7+oFfhJl68e0B+YWf4G+jS+83aE3Bs4uPJJvwKR4=;
        b=RUanGAAUEHNQZFcCdUkxKSqeoWfO6r4LS+Nf0E7pppOV5X8/Mt/UOr9zPIMagBvNvK
         kJm4YIKjwU2/bPm783PXCnCWzyN9NqF1CSIhBI29IN0995QyH0apEy/fMVcf6O6eVFjQ
         iY4CwFYu2YJFBdtZZssTNvNF2BjbF8jWHGY/I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623777; x=1798228577;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VDu7+oFfhJl68e0B+YWf4G+jS+83aE3Bs4uPJJvwKR4=;
        b=XucPPjNYy6XwKmAwSiTXVa67aZDg5jLPssBCe+rEQr2Al3KixmjOV8U90la8Azsd0R
         bfqHG0yzlyUf/q6tur+KGDcoubi168LPktw1biRFzj2t/ozN1bo9dois0O7K4ksuqooQ
         /9MGWiwjCrHP+GPNOsRFXh6XhpeGnIVPPH/u1vF9xrBP7XbDJ2mPTUpVx24ExXTDDQxY
         o4/LkdPn0TXhBV2H7mDjGQQhAqsbxLRJ27RvA8WwVWeqsMZtF16ffeuicqR1sdOwvaah
         jw9nV4gE7Dfh2wH3aLm3dfNXuOxB7Ms2RYpqX3iWuaym/WkC5cGcspWducUTJ+zmWNgu
         y7/Q==
X-Forwarded-Encrypted: i=1; AL+hErG8xYPgaCioKOjkpM14TtblCVuiKEX1sPC1tYlxCPqN9GuaU06AkXIdDupxNhnQGsgobuCjHqo2iBB3@vger.kernel.org
X-Gm-Message-State: AB4q+uHowhQPYT+R41F++vkhw5VNnmJWXKcaI8dej/1u1Dpp8KcfMSZ/
	En78Ayth0ZDyKX+Hhql+Ez3x+UPtevbio/qov8IbFOIc38oBGrtzWbIg2cBoBT82L7o=
X-Gm-Gg: AZFdTZc4RiXUpw9oFuevrz5LwfX0nDW/xzefajfcG4Jasn6H7XeyaDpKzdI00nmlG7i
	/NRG+nuaP965yiusqxdTVRBBmwf90KIP7w0WK77ofFhXYDE1gm3kcgcVO6Ftbe66kPM/zQMlldl
	8/DXiSHiZ/z/yAseheKzs4xyr5vWiqfMxSkq8JnKUGVdSvyCUCSj5nejwJxXFftY2BTA88Bo5Xj
	HKIooJZXgRSDUWaihrhvTpOae/TR0c8tXJCIwxHp3pw2J/tqk77tuz777thjozDHfgKpmk0Xbl+
	/p3+xtib0EWqERKqHnO44cVhrQLqyvmJfUYQ5PXu20pf5Lg7ybekOQV2rGiqVAxsw6GZYt1yJCx
	k8OTrJWqIZrp1dwxHod+865YxrxH6sdkg4jNxRgLsRYkb4U+lvibhARQGToGQw7AN54MsFJTiNI
	wYva0nPXOxjwx0SS0FrRhSMoQwiJB6jwRYJheqoVeHRQZwmScbHY5Z7muyP+Oh9V/DKc1FCH2O5
	/RHZoTjG0KQBd6TFy5Ek3X1RynxNmE6T5ltKlxVn0wZPPRjOK3R9yB7rIhIFv6DOLH64G8nJ9Fj
	ywrmwh88WESYtCBDByyApkHGWE8u6w+3FssTIkfW+bFbT0o17wR45xMPjFUmu5B7tFkNWUDfxkV
	xHe3N6/DhNRbbeaYxDbH+4DYY1GIE+NXiD20KOnVHjp6J5YJowofQrgun2QLmZcK1u2LDN5ohr8
	3+x5zDnCuZg35uz3UaaRJeyUQEX8ibgHRggpgAZ9LM4zZdG+4Vr0q8qT4Xf5eCS7a/BA==
X-Received: by 2002:a5d:5f46:0:b0:4dd:1803:25e7 with SMTP id ffacd0b85a97d-4ec1c92bb09mr12901141f8f.19.1797623777413;
        Fri, 18 Dec 2026 11:56:17 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-30-28-88.retail.telecomitalia.it. [79.30.28.88])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea554761dbsm20552433f8f.0.2026.12.18.11.56.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:56:16 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Frank Li <Frank.Li@nxp.com>
Cc: Ulf Hansson <ulfh@kernel.org>,
	James Clark <james.clark@linaro.org>,
	michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	coresight@lists.linaro.org,
	Christian Loehle <christian.loehle@arm.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	linux-pm@vger.kernel.org,
	Leo Yan <leo.yan@arm.com>,
	Mike Leach <mike.leach@arm.com>,
	Peng Fan <peng.fan@nxp.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	regressions@lists.linux.dev,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] arm64: dts: imx8mp: Set arm,primecell-periphid in the ETM nodes
Date: Fri, 18 Dec 2026 20:56:08 +0100
Message-ID: <20261218195611.3026387-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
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

With CPU0 powered down, a read of the peripheral ID registers of the
ETMs blocks until CPU0 is powered up again.

Since commit 65705b18162b ("cpuidle: psci: Move initialization a bit
earlier in the boot sequence") CPU0 may already be in cpu-pd-wait when
the AMBA bus reads them. The boot then stalls or hangs until the
watchdog resets the board.

Provide the peripheral ID in the device tree, as it was before commit
ba345b77fae7 ("arm64: dts: imx8mp: remove arm,primecell-periphid at etm
nodes"), so that the registers are no longer read at boot.

With this change the ETM driver, when enabled, still binds to the
nodes and its probe does not stall.

Closes: https://lore.kernel.org/all/20261030171910.2822677-1-dario.binacchi@amarulasolutions.com/
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---
The boot stalls since v7.4-rc1, so this is meant for v7.4.

Tested on an i.MX8MP Dual (Engicam i.Core MX8M Plus) with v7.4-rc7.
11 stalls in 20 boots without the patch, 0 in 20 with it.

This patch covers the boot only. A read of any other debug register
of the Cortex-A53 cores with CPU0 in cpu-pd-wait still blocks.

Frank, Peng, is this dependence on the power of CPU0 expected? I found
nothing in the errata (IMX8MP_1P33A rev. 2.1).

 arch/arm64/boot/dts/freescale/imx8mp.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mp.dtsi b/arch/arm64/boot/dts/freescale/imx8mp.dtsi
index bec64cbb3634..96d49defdd9b 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mp.dtsi
@@ -415,6 +415,7 @@ soc: soc@0 {
 		etm0: etm@28440000 {
 			compatible = "arm,coresight-etm4x", "arm,primecell";
 			reg = <0x28440000 0x1000>;
+			arm,primecell-periphid = <0xbb95d>;
 			cpu = <&A53_0>;
 			clocks = <&clk IMX8MP_CLK_MAIN_AXI>;
 			clock-names = "apb_pclk";
@@ -431,6 +432,7 @@ etm0_out_port: endpoint {
 		etm1: etm@28540000 {
 			compatible = "arm,coresight-etm4x", "arm,primecell";
 			reg = <0x28540000 0x1000>;
+			arm,primecell-periphid = <0xbb95d>;
 			cpu = <&A53_1>;
 			clocks = <&clk IMX8MP_CLK_MAIN_AXI>;
 			clock-names = "apb_pclk";
@@ -447,6 +449,7 @@ etm1_out_port: endpoint {
 		etm2: etm@28640000 {
 			compatible = "arm,coresight-etm4x", "arm,primecell";
 			reg = <0x28640000 0x1000>;
+			arm,primecell-periphid = <0xbb95d>;
 			cpu = <&A53_2>;
 			clocks = <&clk IMX8MP_CLK_MAIN_AXI>;
 			clock-names = "apb_pclk";
@@ -463,6 +466,7 @@ etm2_out_port: endpoint {
 		etm3: etm@28740000 {
 			compatible = "arm,coresight-etm4x", "arm,primecell";
 			reg = <0x28740000 0x1000>;
+			arm,primecell-periphid = <0xbb95d>;
 			cpu = <&A53_3>;
 			clocks = <&clk IMX8MP_CLK_MAIN_AXI>;
 			clock-names = "apb_pclk";
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
branch: imx8mp-etm-periphid

-- 
2.43.0

