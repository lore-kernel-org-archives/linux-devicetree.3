Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889572;
	b=LzyN7xGVcpdmU+s11K4YQTedHwnfvhW7QtCoKBNsBZ9MmF5Jj/XHBYWCMvG8qdUVHh8M
	 xD6ANTHhe+EeJzoMLyKMpnK/qMNGtB/ByAA7+qVPedWrGFPwRFdKJUIXg1zUohJz3hDHu
	 jTIREWzdPitsN0JFru8LueeWyU2QGthqN1Kt3mYyG6y1F1IrO2v2yuYOjD2iBt1RiF0GN
	 T4HEquNJ+jnaAUOs9pBDoSdpT9SgT/2Z1Mc8HckRlf6NP4usCheCO0zDNH3XDuF9y38Cz
	 WfGHVYzxyoHcVavi0/xNRhdlI2KtwVRvIwAVOW3++1PJbwSMpgHfXiYCnKLQycni9WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889572;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=hdONmknkw1gYzSNxjNAyTnZwUbrYWgDZOUpSlVnkCPc=;
	b=Bps944WinimqREVnGpRP9W4HuhP5hlmmdwNhyV5FmiiwS/f3p75RmpVhUAdpK/qdZPcp
	 ZPNciKyg0WJ9gy0z7gAf2VRK+NOEjrlIEOT558R/Kgi5MY+6dm0QpfNSslhZ6AWtyeLl5
	 3DBjdR+I6TS03eKKQpVJAzj9l+UwPUcyw3q5c4Vp0cb97AQXqgkioMBJrOrBl+R9QyksJ
	 cCwhLwV04L20lCnPUjY5wK+HsKxI7oco7C6ktDrX1MSMqAGIIqVCuKrFtVD6cUe6wsges
	 BT+z4uinkA82jzKubby9Rpr2gKvz0ZeGrbHPWHZj2gyY/r9Bg3BHNi5ec0DEHcxHhQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=UI0XPym1;
	arc=none smtp.remote-ip=101.71.155.99
Received: from mail-m15599.qiye.163.com (mail-m15599.qiye.163.com [101.71.155.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 601F2606A327
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 601F2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=UI0XPym1
Received: from localhost.localdomain (unknown [61.154.14.87])
	by smtp.qiye.163.com (Hmail) with ESMTP id 706d19acb;
	Thu, 10 Dec 2026 15:59:20 +0800 (GMT+08:00)
From: Shawn Lin <shawn.lin@rock-chips.com>
To: Vinod Koul <vkoul@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rob Herring <robh@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Niklas Cassel <cassel@kernel.org>,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-phy@lists.infradead.org,
	Shawn Lin <shawn.lin@rock-chips.com>
Subject: [PATCH 3/3 DON'T MERGE] arm64: dts: rockchip: rk3588: add PCIe3 PHY ref_alt clocks
Date: Thu, 10 Dec 2026 15:58:21 +0800
Message-Id: <20261210075821.3039234-4-shawn.lin@rock-chips.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261210075821.3039234-1-shawn.lin@rock-chips.com>
References: <20261210075821.3039234-1-shawn.lin@rock-chips.com>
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
X-HM-Tid: 0aa25ef6c76203a4kunm0cf6f6ae15348c
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGR8YVhgdQkgeH0JCGh1LTFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ0xZV1kWGg8SFR0UWUFZT0tIVUpLSU
	JDQ0xVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=UI0XPym15brPE0AdPWhSlGmWG3Gsldo4C/hNe6KqnY5pPvo+Yib8HHQ5DNaGX+s60ED2Uz6dnQfaHm5128vUAEJh7sYx7V4V16VNFviDKUfOunJ4V43s9vdAtaTsjtKeMji69T7B5gDzXY5TskWQifx5H4iBbNFIbslcF2YaOKo=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=hdONmknkw1gYzSNxjNAyTnZwUbrYWgDZOUpSlVnkCPc=;
	h=date:mime-version:subject:message-id:from;

Describe the PHY0/PHY1 ref_alt_clk gates on the RK3588 PCIe3 PHY so the
driver can enable them when a port uses the internal reference clock.
The gates are sourced from PPLL, so set PPLL to 100 MHz which is the
reference clock fed to the PHY.

Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>

---

 arch/arm64/boot/dts/rockchip/rk3588-base.dtsi  | 2 +-
 arch/arm64/boot/dts/rockchip/rk3588-extra.dtsi | 7 +++++--
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
index dd1c2a79fb0a..90b929427460 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
@@ -753,7 +753,7 @@ cru: clock-controller@fd7c0000 {
 			<&cru ACLK_BUS_ROOT>, <&cru CLK_150M_SRC>,
 			<&cru CLK_GPU>;
 		assigned-clock-rates =
-			<1100000000>, <786432000>,
+			<100000000>, <786432000>,
 			<850000000>, <1188000000>,
 			<702000000>,
 			<400000000>, <500000000>,
diff --git a/arch/arm64/boot/dts/rockchip/rk3588-extra.dtsi b/arch/arm64/boot/dts/rockchip/rk3588-extra.dtsi
index 2bcf30d8a338..341708b5b8c2 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-extra.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3588-extra.dtsi
@@ -663,8 +663,11 @@ pcie30phy: phy@fee80000 {
 		compatible = "rockchip,rk3588-pcie3-phy";
 		reg = <0x0 0xfee80000 0x0 0x20000>;
 		#phy-cells = <0>;
-		clocks = <&cru PCLK_PCIE_COMBO_PIPE_PHY>;
-		clock-names = "pclk";
+		clocks = <&cru PCLK_PCIE_COMBO_PIPE_PHY>,
+			 <&cru CLK_PHY0_REF_ALT_P>, <&cru CLK_PHY0_REF_ALT_M>,
+			 <&cru CLK_PHY1_REF_ALT_P>, <&cru CLK_PHY1_REF_ALT_M>;
+		clock-names = "pclk", "phy0_ref_alt_p", "phy0_ref_alt_m",
+			      "phy1_ref_alt_p", "phy1_ref_alt_m";
 		resets = <&cru SRST_PCIE30_PHY>;
 		reset-names = "phy";
 		rockchip,pipe-grf = <&php_grf>;
-- 
2.25.1

