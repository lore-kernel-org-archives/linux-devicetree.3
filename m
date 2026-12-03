Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310780;
	b=GZz0jd9RaMoLy0dN8miFYZ7gbfq6dZSqvo+b/FC1VAAex3MKQ5sPEKuFbfV11iypYeBD
	 FvALSV+XUIJ5Y/fFXWyrxpmNnizkbXJAyOHRRPvQAEKatl3WbNtqrwxtrTpxCPCfOioRD
	 +1sJMdVpk5DKiJZKuPai1DJYFXLMjMMtgP1yCkKOM0YO1fsNze+I2tQBEzbeiU+2V1Ftm
	 BW4cTVvow1CStukEOU5q90k2BFWpKiZlj0JH7y/QTuvauIvAjFbczPPYpQdLPSA/b4mOR
	 9oivkaw4MEY/hnDHwuJT3Dqul6ryE/Mjr8nR+TyqPPUtyDFZEg3BKYFb0kGdImRkxCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310780;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:X-CPGSPASS:
	 cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=/Sw2AaoE5qb97fcuANhlunyb1IlMHfzlvBHS23dWjGk=;
	b=KNbpwmKx2MkQNcrJ6B0V2nA8OvSYj3VnH3M2saqfIpCp9idEiMTCBNL0yeWWZx5shPMg
	 9GIMsJMl0MsuCbuHoL9BzFDUuWRKeAibpnfTATYXm78c0uq3fM7JKNidJ9cFvw9XlThT/
	 Mgor2qNJsF4HD6s9H4vNHYic/uzOlNMJbJdAl3JyCZ68P26PFlH/Qbhz3Ox8P7tLtfzBs
	 Mw5Lg3/X4244z5N1H4Jw+mHyo9ffKm1DUm69W6B1kAbmDqOiKcOe0mzKYYVMWn6HLpcA5
	 yyNhxCfmO19RmKd++6xsgZH4+iMfxWh0JXooKhk+6AGrZl4Yeb5oH+dJfHOxR0Zjijw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Ta2Q+sZw;
	arc=none smtp.remote-ip=203.254.224.24
Received: from mailout1.samsung.com (mailout1.samsung.com [203.254.224.24])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44CB4606A32F
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44CB4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Ta2Q+sZw
Received: from epcas5p1.samsung.com (unknown [182.195.41.39])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261203151257epoutp01f348c1f40c763bf3c435610bec162228~txyKWd15n2478624786epoutp01s
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:12:57 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261203151257epoutp01f348c1f40c763bf3c435610bec162228~txyKWd15n2478624786epoutp01s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796310777;
	bh=/Sw2AaoE5qb97fcuANhlunyb1IlMHfzlvBHS23dWjGk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Ta2Q+sZwlQZBNWABtjn1r3qR7Y9QbwxeRJbVxm6RpRLIq6S54IKUIKra1vKxc//yg
	 xLKiqwmGph6YRG/TrC3HXbT1f+heXcl9C5C0u+2V+K0X8zVRvWVfxK4Eb8D61s80lW
	 g3rWs4/6ymZIFUBuo/3KTiQ2kw15O/R8m7gidqjU=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPS id
	20261203151256epcas5p2d0b7a9a9db1d3eb7bb4fd49482fdd38d~txyIxc8PN0659206592epcas5p2I;
	Thu,  3 Dec 2026 15:12:56 +0000 (GMT)
Received: from epcas5p4.samsung.com (unknown [182.195.38.88]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jgJ5z0RNfz6B9m7; Thu,  3 Dec
	2026 15:12:55 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPA id
	20261203145350epcas5p2944fcf2b928542251af44998ec9e8f55~txheR49VJ1874918749epcas5p2m;
	Thu,  3 Dec 2026 14:53:50 +0000 (GMT)
Received: from bose.samsungds.net (unknown [107.108.83.9]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261203145347epsmtip14e9e6c5cff2afc21ba1b3bf95b8ce535~txhbhxxd93228032280epsmtip19;
	Thu,  3 Dec 2026 14:53:47 +0000 (GMT)
From: Raghav Sharma <raghav.s@samsung.com>
To: krzk@kernel.org, s.nawrocki@samsung.com, cw00.choi@samsung.com,
	peter.griffin@linaro.org, alim.akhtar@samsung.com, sboyd@kernel.org,
	bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
	conor+dt@kernel.org, raghav.s@samsung.com
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com,
	pokala.reddy@samsung.com
Subject: [PATCH v4 14/14] arm64: dts: exynos8855: add cmu_usb clock DT nodes
Date: Thu,  3 Dec 2026 20:40:46 +0530
Message-Id: <20261203151046.1562399-15-raghav.s@samsung.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203151046.1562399-1-raghav.s@samsung.com>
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
X-CMS-MailID: 20261203145350epcas5p2944fcf2b928542251af44998ec9e8f55
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
X-CPGSPASS: Y
cpgsPolicy: CPGSC10-543,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261203145350epcas5p2944fcf2b928542251af44998ec9e8f55
References: <20261203151046.1562399-1-raghav.s@samsung.com>
	<CGME20261203145350epcas5p2944fcf2b928542251af44998ec9e8f55@epcas5p2.samsung.com>

Add required dt node for cmu_usb block, while at this
add sysreg_usb which contains bits for DRCG and MEMCLK
which are used by clk driver

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
---
 arch/arm64/boot/dts/exynos/exynos8855.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/exynos8855.dtsi b/arch/arm64/boot/dts/exynos/exynos8855.dtsi
index 8ce136e1e4f7..94ddf53556c9 100644
--- a/arch/arm64/boot/dts/exynos/exynos8855.dtsi
+++ b/arch/arm64/boot/dts/exynos/exynos8855.dtsi
@@ -192,6 +192,27 @@ pinctrl_cmgp: pinctrl@12030000 {
 			interrupts = <GIC_SPI 114 IRQ_TYPE_LEVEL_HIGH>;
 		};
 
+		cmu_usb: clock-controller@13000000 {
+			compatible = "samsung,exynos8855-cmu-usb";
+			reg = <0x13000000 0x10000>;
+			#clock-cells = <1>;
+
+			clocks = <&oscclk>,
+				 <&cmu_top CLKCMU_DOUT_USB_NOC>,
+				 <&cmu_top CLKCMU_DOUT_USB_USB20DRD>;
+			clock-names = "oscclk",
+				      "bus",
+				      "usb20drd";
+			samsung,sysreg = <&sysreg_usb>;
+		};
+
+		sysreg_usb: syscon@13020000 {
+			compatible = "samsung,exynos8855-usb-sysreg",
+				      "syscon";
+			reg = <0x13020000 0x10000>;
+			clocks = <&cmu_usb CLK_GOUT_USB_SYSREG_USB_PCLK>;
+		};
+
 		cmu_top: clock-controller@13900000 {
 			compatible = "samsung,exynos8855-cmu-top";
 			reg = <0x13900000 0x10000>;
-- 
2.34.1

