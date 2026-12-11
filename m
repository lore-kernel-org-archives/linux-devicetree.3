Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.126.93.88
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976218;
	b=Y0dsSQCyQkiRKhJY/gVFLCTflsj9NqcZRT3JVNVJ66cPAWSv+Mw8L88btG9b2/VrY5ib
	 582EyD+BptMUPMk+BSkw/SGVDz1/IKnN0WkaVclZPi19FaNVHNwl4vxTb/iaM3lt4FWhg
	 Pl3oBVTJr3w1vx3OGBVOoFM9g/bX8ORXkdQFVi+NgVGlXQQy6MxvAm0I/jtl3tQnq7anw
	 XqvkhYzNUjJDlcHdoK48vsVsGgzXEkkm9iOBIdqxpMk1AkrKfV/vSh0cxdgyQTv739Rty
	 0V/xXKUZ+sqRS8TQSOlCi5OMlrrXW1f6x33SU1lv9ugk1HrGYArHHnt7XvBM7enEV8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976218;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=A5oOjNjP7UsbWGGxdjAtu0vTtdbkTBs8FLWZNA/yoeM=;
	b=xskJDAWxwFQUC2h8eVWw2Obt7nGsXT7ZvKJ/h98iB3cVuPEUaD9bIkpE/iGXrjigjfrL
	 vp8CylFMbrmGK6z6pFMUHobE7ZixyzECGzVQT4qvRrhcD0n4Cr/Yfo+Oqqov9he9w2H9h
	 9W7hVnH//Zjs5YPPCn3oLZ44cgx0BQ2+iAzpHBcY/TE2JH6OJC+4ZaRBCczED3wgrvYcn
	 K6XoBz/PLDf6TToWoAQ6khmZs33u5NnJYGbzANdHMRGfl6ON6F+3bC4Bhnh1WzOHDfLs3
	 TRFYRxnxHBUyWnn25NNLHYbZLznc7Y0n315bFaef5vaoEzqO8RqBDhFo0bW3rvSrpNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=Mf9s1ieR;
	arc=none smtp.remote-ip=103.126.93.88
Received: from mail-m9388.xmail.ntesmail.com (mail-m9388.xmail.ntesmail.com [103.126.93.88])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5694B606A327
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5694B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=Mf9s1ieR
Received: from localhost.localdomain (unknown [61.154.14.87])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7092d894f;
	Fri, 11 Dec 2026 16:03:28 +0800 (GMT+08:00)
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
Subject: [PATCH v2 3/3 DON'T MERGE] arm64: dts: rockchip: rk3588: add PCIe3 PHY ref_alt clocks
Date: Fri, 11 Dec 2026 16:03:11 +0800
Message-Id: <20261211080311.4020096-4-shawn.lin@rock-chips.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261211080311.4020096-1-shawn.lin@rock-chips.com>
References: <20261211080311.4020096-1-shawn.lin@rock-chips.com>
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
X-HM-Tid: 0aa26420e9a803a4kunm1bf4ae87219da1
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHRlDVk4fT0MeQ0lDGBhMSFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ0xZV1kWGg8SFR0UWUFZT0tIVUpLSU
	JDQ0xVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=Mf9s1ieRnUF4cdbTeFvp7FTp1b7kk9o7mQgvF087rwWBT07Ul7xdMgWLQ6d7zD/G/CEgd5gpyiyPkfmRrDknY6inhoJZm1mKRb1eKl93c71jn+J1+ynlvNnhCsMXkulSG/Mity86IO9hEv8ptAqO25XU20aT98Xz/WOFJI2VV7U=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=A5oOjNjP7UsbWGGxdjAtu0vTtdbkTBs8FLWZNA/yoeM=;
	h=date:mime-version:subject:message-id:from;

Describe the PHY0/PHY1 ref_alt_clk gates on the RK3588 PCIe3 PHY so the
driver can enable them when a port uses the internal reference clock.
The gates are sourced from PPLL, so set PPLL to 100 MHz which is the
reference clock fed to the PHY.

Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>

---

(no changes since v1)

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

