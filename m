Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046886;
	b=lsRKMtcKhJdt/0K0OGu5ntJHlwqUfR2stFmi8wVuevnfXnXUYQ6imq6ttc85iu7cA6Ce
	 5WvcQeTNk9R3+roFtFxrMDVJsEBaWUmwC/Tcb/n/BQMYwj8QslWo3Mmu9RNNJZT1Ez0dq
	 IA/kndMdRCsbDMKtTDTgyoqVAtXzBmhHZ0+BlB2F0gBu0Z57kOsxGfLpiiNvnK/zdRM0N
	 AGpJ5MC/k/6IqUcMYnKfRTRYfxt5t09GjrFRddyBxef3tFCQXs+RWAhkQdP6VsZupUlh5
	 JN/XJGAG0YKwoULLft6MoAKpPhmRRhcRNB5lYOFs4TUHpPuC+lWjOwI1um5M+07gKDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046886;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:Sender:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V6WOuBtZAN8Xqd84GYhqzNMLF76LL7LQ53RYpNQ1eAM=;
	b=ZdUU39Ax9dnSpGtLqWR3neuPPRWKYwcEy2MjieVIgUsVyKRGFMQ9jcMOsqTuEK1AIQXF
	 1BqsqBHyiEanJPKSJvZHUK8Erw1K+cYJwCX4BLKifO6d6q3Kmhs7XTT1I38Nh2puznBhW
	 NeaGLHkaWJrjSb+UHWgqSxYz7ACCbeTohz2nVSIcjkLoH1borPy55zcDVqmiaQabSJwq6
	 1ZzVrutJ151t84IF5CvERDqDXay52uvuUeqoQl8jFadmcu5r7x/dF4VMf2EQzRnYHLA60
	 ArWNTdZdTSZKvqrZcKKKqABu/9EGERPMMu9zLfrtzuOCvwtK8MJfZbnFSQafBqOdlJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vip.qq.com;
	spf=pass smtp.mailfrom=vip.qq.com;
	dkim=pass header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=EotGRPsQ;
	arc=none smtp.remote-ip=203.205.221.231
Received: from out203-205-221-231.mail.qq.com (out203-205-221-231.mail.qq.com [203.205.221.231])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D7F1606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 17:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D7F1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=EotGRPsQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vip.qq.com;
	s=s201512; t=1798046883;
	bh=V6WOuBtZAN8Xqd84GYhqzNMLF76LL7LQ53RYpNQ1eAM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EotGRPsQ19Ot4vYblnFXZ8KdGdJmRnPNRO50bl2mvYW1xdbm/cV00vZdvC2kFJV/K
	 fVRAHRDw/GeCWsinm1CeRHc9opYtthqUMvLuYHcA3juBB+IS6dRIl4LO1R9GCmGA72
	 IalVTml+OC1xvkh2/sXIu6wSb7oUjgOplnqqjy6A=
Received: from localhost ([122.4.67.128])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 7011269A; Thu, 24 Dec 2026 01:28:01 +0800
X-QQ-mid: xmsmtpt1798046881twynqlqmw
Message-ID: <tencent_BE3BE1E6255C34B25CC4068FEC855B60F709@qq.com>
X-QQ-XMAILINFO: NSsGettRmsDmzMevVdrP4s7MURSGn4TuFOpQwsY/JD8CFTI/61namtm6XmaVrF
	 lAG4Ii6L84uTC2hEkLEEzZEQ3NvyQTNoBB/fauzU3ehev+/OLhcCT+xsy9GgmFSsF3JVPi2GjkZu
	 DVKUGu6q4OjpXh4/lsLGn7uC9LrIdoUNsu0nilN1Kf3UJ+Y1Q8pfxmfxKH8Zer2qEYPXPGgbCxRg
	 ztb4Ak2mXEiDUzFVp7tBNJiaPAgaES9cy2EBZomuX3ynbLNJcpQBrRRycpBf0j0ZSgHvPzEKIUNT
	 13GarxRCgl/5QGaBAw91O0WX92nSEEkFyQ96G/lULk6kbxPaXBMAX3Prteb0+EniDq91QYULDGEf
	 SWedUdeqH4ssVnHJXcnqN28X4Gp9D7GAr1/7/MmijKIPUnr7OT4lvbbVT0LP+NEgiSxLfmBffE+T
	 FR97alEJLWVrvqcHKWEf/2YXGeDsQRa8v/KnUsQ3pAakiPaGw8DJtwKsNijKxh+EHccjVFSA2/BD
	 6MPyYl4OnZl0QsEOzySX+T00wHTRnBbCnTwFYbJkKPHPscIkbzl1Xshk4qKZdNVwAmQJis1Kac7x
	 tL1JNiqpwBanqy2cbtxa7WH/8cHU1f/f4l2tGyph/wEq2aY8P2dnBCt8melzPoTNeUWVIWOHlWhR
	 EMAFcUA83PNWB3KgC85QQTHTbweHA0pK6fRADmJu8RcLRVaMokvfAhvccw6FSw7j81f73WAhd2ou
	 dW0b8ESOx0a5NjW8kKWXyFlN3vMEIwWVyHAPY5soudMzzOyuwfR2tr6/CyjUBJkdToJrFdBRspuT
	 G0QWlOhXzuNhaXlm4y91HQjTO1oeAoqZWiP9b/inDZZeKksFUR07MRf/E7tPbHB2S4j3Ka2XA1I/
	 socGqfWdySofGfuYKkgTFNjmtS/sPmFR39FC0/I3FKu8LMn9fAM5/DZqA0BWVTPoi9yt944xmOsD
	 AuwzDRgWM/bIePI9kJ65NGhnoIQWK151PnpyyFmyRSqsku2Jwg8yonp4HuJ+yS+kMclvYVZd5Amb
	 yxdGFDIw5WfBgmJwvQnbW/v4LRD7rhYuAI+0TL7F8fl0AK08CpUG4Sfy2/XxtnoOs30sYkRClucP
	 +AmeeDGzAb/W8wVEiQhkiMARLhzauxyGG6YdVGYmeMCA2RWXNgWkH6EG/8og6mZ80tIdHc
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
Sender: pnut@vip.qq.com
From: Ruiqi Liu <Pnut@vip.qq.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ruiqi Liu <Pnut@vip.qq.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH 2/2] arm64: dts: rockchip: add PMU0 GRF and reboot-mode for RK3588
Date: Thu, 24 Dec 2026 01:27:59 +0800
X-OQ-MSGID: <20261223172759.41482-2-Pnut@vip.qq.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223172759.41482-1-Pnut@vip.qq.com>
References: <20261223172759.41482-1-Pnut@vip.qq.com>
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

Describe the RK3588 PMU0 GRF syscon (0xfd588000, size 0x2000) and its
syscon-reboot-mode child at offset 0x80 (0xfd588080, PMU0_GRF_OS_REG0)
in rk3588-base.dtsi.

The 0xfd588080 register is fixed in RK3588/RK3588S silicon and used by
all RK3588 boards in upstream U-Boot
(CONFIG_ROCKCHIP_BOOT_MODE_REG=0xfd588080).  Placing reboot-mode in the
SoC base dtsi follows existing Rockchip SoCs (px30, rk3308, rk3328,
rk3368, rk3562).  Mode mappings follow px30.dtsi and rk3308.dtsi with
mode-ums added for BOOT_UMS (0x5242c30c).

Testing:
- Static checks: make ARCH=arm64 W=1 CHECK_DTBS=y and explicit
  dt-validate -m pass with 0 new warnings on
  rk3588-coolpi-cm5-genbook.dtb and rk3588-coolpi-cm5-evb.dtb.
- Hardware verification (Cool Pi CM5 GenBook RK3588, Armbian
  7.3.10-edge-rockchip64 with equivalent DT overlay + SPI NOR mainline
  U-Boot v2025.04):
  * syscon-reboot-mode bound cleanly to fd588000.syscon:reboot-mode.
  * "systemctl --reboot-argument=ums reboot" wrote BOOT_UMS (0x5242c30c)
    to 0xfd588080 and triggered U-Boot setup_boot_mode() UMS entry on
    both USB-C cable orientations (normal and reverse; reverse
    enumerated 0x2207:0x0010 62.5 GB eMMC on host in 24 s, with clean
    auto-return to Linux upon host eject; note stock U-Boot v2025.04
    requires CONFIG_USE_PREBOOT=y to execute preboot automatically).
- Scope note: Cool Pi CM5 EVB and full mainline DTB boot were validated
  statically only (physical test used equivalent overlay on 7.3.10).

Tool-assisted development disclosure (per
Documentation/process/generated-content.rst):
- Hardware investigation (with human physical cable testing), patch
  drafting, and static dtbs_check/checkpatch validation: Antigravity
  CLI.
- Independent cross-vendor audit: completed via OpenAI Codex
  (gpt-6.3-astra, medium; static & privacy review PASS, 2026-12-23).

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-base.dtsi | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
index aa69fd3793fd..4d4b926a1701 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
@@ -11,6 +11,7 @@
 #include <dt-bindings/reset/rockchip,rk3588-cru.h>
 #include <dt-bindings/phy/phy.h>
 #include <dt-bindings/ata/ahci.h>
+#include <dt-bindings/soc/rockchip,boot-mode.h>
 #include <dt-bindings/thermal/thermal.h>
 
 / {
@@ -574,6 +575,22 @@ mmu600_php: iommu@fcb00000 {
 		status = "disabled";
 	};
 
+	pmu0_grf: syscon@fd588000 {
+		compatible = "rockchip,rk3588-pmu0-grf", "syscon", "simple-mfd";
+		reg = <0x0 0xfd588000 0x0 0x2000>;
+
+		reboot_mode: reboot-mode {
+			compatible = "syscon-reboot-mode";
+			offset = <0x80>;
+			mode-bootloader = <BOOT_BL_DOWNLOAD>;
+			mode-fastboot = <BOOT_FASTBOOT>;
+			mode-loader = <BOOT_BL_DOWNLOAD>;
+			mode-normal = <BOOT_NORMAL>;
+			mode-recovery = <BOOT_RECOVERY>;
+			mode-ums = <BOOT_UMS>;
+		};
+	};
+
 	pmu1grf: syscon@fd58a000 {
 		compatible = "rockchip,rk3588-pmugrf", "syscon", "simple-mfd";
 		reg = <0x0 0xfd58a000 0x0 0x10000>;

base-commit: f0457033b41dc8e59db6532666f1f9024c1b4418
-- 
2.47.0

