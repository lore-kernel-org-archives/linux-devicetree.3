Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798260986;
	b=zwDXHRde5AmJgZS4aKo57sdhN6fXC7WnKkWL4w43el0R3U7Y/RsGME9MWD2BXbqVoQXd
	 cxt7Za+jArvOJi74xeknsRU69I/k5Kc4igIBZUUXNt7JU4kllAmLZc96BfCch2tzOc1FH
	 jfvQ4o/Dyb2fIUlgueQcWSrkBxhmkRAxqrtr7LG4FfSYAHg0x+kKpG+kdcw/9GEiCTR9g
	 4WK+NeP7EarP6ZCU9dJ++Z/yFn/ONPZJhelYiQWMLk5E5XEdEQvLqVRKRlax3AA+AwO6t
	 sHvxgeWYPlFg9DiXOoVSy90rs0QNCvwdbqoHyqbFE58v1EhsVtk+YfHMID4qp8AeeHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798260986;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=P0XRYMR/5sx6CVNpATpUCg3Bl9tKsbqzza00+MdVeB4=;
	b=TWS2qG+R7FFaIETmjOAIVL+rHAyap2S5zLXYpxvEXPzmOCFGqKN0hTlw3yWOQe3pkoKJ
	 CJVcMMpDbFh7vqqpvOlbcQ5flYiq+8a0BJFFCjMao8p20u6BGs0d7lgUH/HNi/KOJYuwM
	 e/HHEuSiSlB0+R2BkC52OlL076zM0ZJrLkltbfSOtc9F8DKcooTPxgtpnODrnFUW6VIiK
	 kEXQ6LfpabruwZ8Qgro5WLVlkVJ5MMaJCaSlZSi3LkGNiOxLsj3Q/3OJjyOVnNcaYF6Hp
	 vp1Iy/vDIUjEBTkJ9+LvGfXRwAXagAY/ZNKygPr4uuiKp+5Ux2hbC4hbsOrcuoZq3dQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OMftkDR2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5622B606A324
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 04:56:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OMftkDR2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798260986;
	b=rK2f23w4O0VCaKYYjdYDk2aKppjpzLs8PH7y4rT3BJasSIrcBUacwe7U8biicVW8ZIGW
	 Kl6ny1Q2qRjfY3Dx8y4DG5kohz7RZ0yCuRRIRJTt4w1d3oxz3uWKrvpJ6bk+v1ihf6lnR
	 n2ZanhhYzZychMwgdidN83YowCXEWgOPT3MdZYRt0+hSxaG3NO7yCBup+/rGJM94dBQoU
	 QNClOiBXOSNJDNSLmSQX6cZ4Gu+M2cMq5l6MGEKxYDD07SUFwRaa02MRkChtIsyV4x/2R
	 SkmFX2U39jWC7A9HdQlcnvV7a2nNzXcwbVZrMOgkWn0Lib15cp9woKb3PH0k/POjMug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798260986;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=P0XRYMR/5sx6CVNpATpUCg3Bl9tKsbqzza00+MdVeB4=;
	b=MDZDatW27VBKHAJK8Z/a0vbfYuQTphqOKJbR7u5I9LOk9vaB5+IGxsTjHqhPqqEK3ULA
	 iisahLo41IEhW8e5XeSNoMOnKvNrLr+MlWTcmElpshHvPOcAhPETffu8dq08kJOhB6RdZ
	 uW1Xp/IWMkCclJl94DdpiF25qLWOc0M+P/kS81guN2DNOq2r4a9MRtSaSMgszXf0IT3hj
	 6HhVoyZx/CbEb0rR5xzlkeQVlxJ4a1X1cPLQ6A2u16qkAHsco3jDUYSbxVAKdgtEVcoPe
	 JTe5rgNqRkk1vqMQLqoTVxaFQJHz+nY+6dVl6ltpuO/16Utq1trA/Wvf0tk4wAJ7Skg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7947F1F000DB;
	Sat, 26 Dec 2026 04:56:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798260985;
	bh=P0XRYMR/5sx6CVNpATpUCg3Bl9tKsbqzza00+MdVeB4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OMftkDR24z3IEkzVSl4ydkDnLIFTWvdkWGqSqHNPrf7wK/K8XOmBkl6TAFNQlF4Ai
	 zQzQRJkrECoGXb3JXCYiReVa4g2e3rtDFpZUPOoCeX8h5G4o3OiY8PMUKfGqr23OOU
	 OVzFZvmzF+enBUrRsZg5YJFfNfjZvCy2C8fp6UwzKodxG86D5UTaH8BEunRcM8V7EP
	 7MNv6ms8bcTMTZ7NADWhxl5giCwwBN1tbKn5Qw2GaRVmq0x5PnubXxpgHcq1VdSE/b
	 j7EUxzdGmCfW0I3ozgMTZd4tg08mwFPaC3+Ps6o6g44aG7ssctcGkRY0ftQO8k6o7F
	 XfMBYHPj+jLuw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 05E9657B46;
	Sat, 26 Dec 2026 04:56:25 +0000 (UTC)
From: Ruiqi Liu via B4 Relay <devnull+Pnut.vip.qq.com@kernel.org>
Date: Sat, 26 Dec 2026 12:56:24 +0800
Subject: [PATCH v3 2/2] arm64: dts: rockchip: Add PMU0 GRF and reboot-mode
 for RK3588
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
Message-Id: <20261226-b4-rk3588-reboot-mode-v3-2-30ad3125cc6f@vip.qq.com>
References: <20261226-b4-rk3588-reboot-mode-v3-0-30ad3125cc6f@vip.qq.com>
In-Reply-To: <20261226-b4-rk3588-reboot-mode-v3-0-30ad3125cc6f@vip.qq.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, Ruiqi Liu <Pnut@vip.qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798260983; l=1748;
 i=Pnut@vip.qq.com; s=20261224; h=from:subject:message-id;
 bh=Fp/Jh7C2eykZ6Y4NXOwteocoBu8/DLm+1P5YfRn5o9s=;
 b=tzyvrAbLABtqy3N+WlYZ6658x6tARqpQxLa3s4w4n9rD9bnwjpwjmqv387bCiEBuCxeCncNjX
 mCnBZ1nNRQyDcQt9qJRricr6bi3H6hlE6L6iPH4s7DfzaWx6rwUvat/
X-Developer-Key: i=Pnut@vip.qq.com; a=ed25519;
 pk=CdIoF9l3A1vHgPJXQ58zcWntxB44bGqWSczMOfSm8Xk=
X-Endpoint-Received: by B4 Relay for Pnut@vip.qq.com/20261224 with
 auth_id=1990
X-Original-From: Ruiqi Liu <Pnut@vip.qq.com>
Reply-To: Pnut@vip.qq.com
Content-Transfer-Encoding: 7bit

From: Ruiqi Liu <Pnut@vip.qq.com>

Add the RK3588 PMU0 GRF syscon (0xfd588000, size 0x2000) and its
syscon-reboot-mode child at offset 0x80 (PMU0_GRF_OS_REG0) in
rk3588-base.dtsi.

The 0xfd588080 scratch register is fixed in RK3588/RK3588S silicon and
shared across RK3588 boards in upstream U-Boot
(CONFIG_ROCKCHIP_BOOT_MODE_REG=0xfd588080).  Placing reboot-mode in the
SoC base dtsi follows existing Rockchip SoCs such as px30 and rk3308.

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-base.dtsi | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
index aa69fd379..30f8bceb6 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
@@ -11,6 +11,7 @@
 #include <dt-bindings/reset/rockchip,rk3588-cru.h>
 #include <dt-bindings/phy/phy.h>
 #include <dt-bindings/ata/ahci.h>
+#include <dt-bindings/soc/rockchip,boot-mode.h>
 #include <dt-bindings/thermal/thermal.h>
 
 / {
@@ -574,6 +575,21 @@ mmu600_php: iommu@fcb00000 {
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
+		};
+	};
+
 	pmu1grf: syscon@fd58a000 {
 		compatible = "rockchip,rk3588-pmugrf", "syscon", "simple-mfd";
 		reg = <0x0 0xfd58a000 0x0 0x10000>;

-- 
Git-157)


