Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.52.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662936;
	b=kaCxb3ls0lk2667mHVpEYBJ367oqUDy5XPCe7Zb2O9UuHVh6elgkqOCxzBJNzn60/bPF
	 HgT+Kqv5eJxFu0j2S4mv8hA3irVq/ap1MNrH+MNS72DCAKEHQZrhPlqhe/c8Xju2+bpn2
	 u2g6IVXvpJBVDH2crlBSpdVwqpDQpm0bzv3pZQesZwAZLZ0JrMoAawBiVZPZ2KsAP6gTX
	 8LrWoe17++ZCdZs01bdDoM6I5VaRoehpfmRkRjE9s7pfI78cn4TOPEi87dSq8nRprXJG2
	 1kEBf/nT06DGsvcsBmEYexCkA7EPTzhfsKWF1hXBk/M/8wxhy9onPoBS5VcfUy9lw3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662936;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=0pNwpJ/ElL5CRp/u73etAFuS3wTweUaAkTzOA4omZgA=;
	b=37Xuna78C3CUdP/nnxWqt9RsVVLS+7C9kKAK/UwSQTgCyOXvb0tpWKCarN8rJUdNWo56
	 h8ebAGEvtB9j2g3zhqMfFQZUmaGRnqextsj5QI4BW1gIcXFWJZHejnGEAZOVEfnyAqAOT
	 tLL/p6ZdfPsRmJw45GZ5+m34cvLHvMYJOd5T0Q7DM2URZO90lsqjHZOMCP9kc734q8TwB
	 hZ7c/aGXe0cVFbUIYI4HzZDuZQIWxeMTLaTw6MMyfuQRYMRtB+oIGPG689B2CmYvJizYr
	 7drG1HaGkz8lElu4l8Ks2DnooZ99L3sD+4Wph1KMkkHQJpjaEznKboroGt1dnKEheaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=SJ+zzeKN;
	arc=none smtp.remote-ip=160.236.52.89
Received: from mail-m1602365289.xmail.ntesmail.com (mail-m1602365289.xmail.ntesmail.com [160.236.52.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A86E606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 06:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A86E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=SJ+zzeKN
Received: from localhost.localdomain (unknown [61.154.14.87])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71834c2ac;
	Sat, 19 Dec 2026 14:48:41 +0800 (GMT+08:00)
From: Shawn Lin <shawn.lin@rock-chips.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	Shawn Lin <shawn.lin@rock-chips.com>
Subject: [PATCH] arm64: dts: rockchip: rk3568: specify PCIe3 PHY firmware
Date: Sat, 19 Dec 2026 14:48:35 +0800
Message-Id: <20261219064835.907584-1-shawn.lin@rock-chips.com>
X-Mailer: git-send-email 2.25.1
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
X-HM-Tid: 0aa28d0f517b03a4kunmbc0c4b8b127984
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSB0fVk9DTkNJGhkdHkodHVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ0xZV1kWGg8SFR0UWUFZT0tIVUpLSU
	JDQ0xVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=SJ+zzeKNQxe41flyfGl1KdXQfjl/qjfMXGHEk4jyAQNCkD+OAqScN/0hW6QsH5l4edBG1c8P5VHNhic/TUx6WkxBzNq6l5AlzZRkhMsJXwK3BFke9AdJEn9fkCnI8q2YkQOs1FfPzePJ+XDbHx3r/sRELLYBFkFFuVKVp+pzWf0=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=0pNwpJ/ElL5CRp/u73etAFuS3wTweUaAkTzOA4omZgA=;
	h=date:mime-version:subject:message-id:from;

The RK3568 PCIe3 PHY can load an updated firmware into its internal
SRAM during initialization.  Without it the PHY may come up with a stale
microcode and fail to establish a stable link.

The firmware file is available in the linux-firmware repository as
rockchip/pcie3-t22-c8g2-1.6.3-202a-p7.fw.  Set firmware-name so the PHY
driver loads it during init.

Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
---

 arch/arm64/boot/dts/rockchip/rk3568.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
index c8f846e5ad9b..7a526c83d6f1 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
@@ -151,6 +151,7 @@ pcie30phy: phy@fe8c0000 {
 		clocks = <&pmucru CLK_PCIE30PHY_REF_M>, <&pmucru CLK_PCIE30PHY_REF_N>,
 			 <&cru PCLK_PCIE30PHY>;
 		clock-names = "refclk_m", "refclk_n", "pclk";
+		firmware-name = "rockchip/pcie3-t22-c8g2-1.6.3-202a-p7.fw";
 		resets = <&cru SRST_PCIE30PHY>;
 		reset-names = "phy";
 		rockchip,phy-grf = <&pcie30_phy_grf>;
-- 
2.25.1

