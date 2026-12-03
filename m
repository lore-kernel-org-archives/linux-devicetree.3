Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310765;
	b=M0+T6qN8KxQ2JQ38uxAWBUpAXS2GDMgmSGQEVy/nGKMD+dW5DRl6r6MGuw3xtqt3i/ho
	 WXXpjE4RFhHPpBPvH7mLRW62y26SPPU5jF1ySM+IZiIxF6sxicU2laEA8Qx7MMkGOpTcH
	 KPkIOpY0C7jaOEUdYS6qh+VGq6LAWHBSZy55fdMlL6n45RGRJLCuyER5B/armdnmsKKem
	 MPc2oMHqR2WD0FmTSSMCumE23+2yxoLUg/cvHszTfCs0xu2wMLMSjWIxv/0Rq8oumfoXu
	 aegL/T0Zs7PTVXKAPOeAs/n7T0sgQU+iLC+/nv6PfCkNtkK9P1Q7DbUmBFm8/SYpehw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310765;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:X-CPGSPASS:
	 cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=OH13rKm6aJnfQFLS+osl1NkVw8pPuW6Hdy0WTjnOhx8=;
	b=GfpkYmGp8A14JGXP3KhJ55Z4d7A481+b/F5FromnGoYsk9lsr+Pgw2jFuZXjwhA00NkX
	 jOd2titWUO8/FpykeittQYXHIFWohTxwpn1LKq9zA1qtVobnkM7pMtJoncCzcT8e7awQN
	 mEO5v8e2bwKNFPPq+b1GsFhuUJxtAasn+Uu5zLVLZb2V14HrcqxhMv+E6RiW4UBlyBlqH
	 YtFPeA79Olp3wx0SFx9vzwJENS5pHMMFGqLOIhSZZ3NC5QPRcu+wRfepqTTcicEFvaJzZ
	 zAmo2RqyTTsbF/FYSpaAeM+XiUo061O0TpQwHBjvPlyoVBGg9Oyy3+BKXfZldsv3wQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Sz5xgevV;
	arc=none smtp.remote-ip=203.254.224.24
Received: from mailout1.samsung.com (mailout1.samsung.com [203.254.224.24])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAAF9606A683
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAAF9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Sz5xgevV
Received: from epcas5p2.samsung.com (unknown [182.195.41.40])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261203151243epoutp01fa07b9f7fa86939572eadb61576efa05~txx8tVsVk2438724387epoutp013
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:12:43 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261203151243epoutp01fa07b9f7fa86939572eadb61576efa05~txx8tVsVk2438724387epoutp013
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796310763;
	bh=OH13rKm6aJnfQFLS+osl1NkVw8pPuW6Hdy0WTjnOhx8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Sz5xgevV1OmFhB0Xi3TfxN3rbf9PBkIl4nkViha94VSdQc8YwcFxzxTl0FUpH7K5R
	 uQr93K86eO1T62VqjpE3dXZMz/3mRJGgmV8FRSzdAZ0EJuZwxoS4I1zFirV6Hj7Hwn
	 j/7vwXdOdAFUOQBTFAuiKNrkhUnkh6WYyx2vwrfs=
Received: from epsnrtp02.localdomain (unknown [182.195.42.154]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPS id
	20261203151242epcas5p4d477efb3e6adeda4a6d9d3e807b01543~txx8Qe6oz2305123051epcas5p4S;
	Thu,  3 Dec 2026 15:12:42 +0000 (GMT)
Received: from epcas5p3.samsung.com (unknown [182.195.38.95]) by
	epsnrtp02.localdomain (Postfix) with ESMTP id 4jgJ5j4plsz2SSKX; Thu,  3 Dec
	2026 15:12:41 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPA id
	20261203145347epcas5p4eafb659b5f90098ad8f6c2f1658c838a~txhbXUkLx0839008390epcas5p4G;
	Thu,  3 Dec 2026 14:53:47 +0000 (GMT)
Received: from bose.samsungds.net (unknown [107.108.83.9]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261203145345epsmtip1eed4678592af0c7c1bc323dfa258c6ff~txhY9QpOC3228032280epsmtip18;
	Thu,  3 Dec 2026 14:53:45 +0000 (GMT)
From: Raghav Sharma <raghav.s@samsung.com>
To: krzk@kernel.org, s.nawrocki@samsung.com, cw00.choi@samsung.com,
	peter.griffin@linaro.org, alim.akhtar@samsung.com, sboyd@kernel.org,
	bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
	conor+dt@kernel.org, raghav.s@samsung.com
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com,
	pokala.reddy@samsung.com
Subject: [PATCH v4 13/14] arm64: dts: exynos8855: add cmu_hsi clock DT nodes
Date: Thu,  3 Dec 2026 20:40:45 +0530
Message-Id: <20261203151046.1562399-14-raghav.s@samsung.com>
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
X-CMS-MailID: 20261203145347epcas5p4eafb659b5f90098ad8f6c2f1658c838a
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
X-CPGSPASS: Y
cpgsPolicy: CPGSC10-543,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261203145347epcas5p4eafb659b5f90098ad8f6c2f1658c838a
References: <20261203151046.1562399-1-raghav.s@samsung.com>
	<CGME20261203145347epcas5p4eafb659b5f90098ad8f6c2f1658c838a@epcas5p4.samsung.com>

Add required dt node for cmu_hsi block, while at it add
sysreg_hsi node which contians bits for DRCG and MEMCLK
which are used by clock driver

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
---
 arch/arm64/boot/dts/exynos/exynos8855.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/exynos8855.dtsi b/arch/arm64/boot/dts/exynos/exynos8855.dtsi
index c2617cd5d51c..8ce136e1e4f7 100644
--- a/arch/arm64/boot/dts/exynos/exynos8855.dtsi
+++ b/arch/arm64/boot/dts/exynos/exynos8855.dtsi
@@ -241,6 +241,27 @@ pinctrl_pericmmc: pinctrl@154f0000 {
 			interrupts = <GIC_SPI 395 IRQ_TYPE_LEVEL_HIGH>;
 		};
 
+		cmu_hsi: clock-controller@17000000 {
+			compatible = "samsung,exynos8855-cmu-hsi";
+			reg = <0x17000000 0x10000>;
+			#clock-cells = <1>;
+
+			clocks = <&oscclk>,
+				 <&cmu_top CLKCMU_DOUT_HSI_NOC>,
+				 <&cmu_top CLKCMU_DOUT_HSI_UFS_EMBD>;
+			clock-names = "oscclk",
+				      "bus",
+				      "ufs_embd";
+			samsung,sysreg = <&sysreg_hsi>;
+		};
+
+		sysreg_hsi: syscon@17020000 {
+			compatible = "samsung,exynos8855-hsi-sysreg",
+				      "syscon";
+			reg = <0x17020000 0x10000>;
+			clocks = <&cmu_hsi CLK_GOUT_HSI_SYSREG_HSI_PCLK>;
+		};
+
 		pinctrl_hsi_ufs: pinctrl@17040000 {
 			compatible = "samsung,exynos8855-pinctrl";
 			reg = <0x17040000 0x1000>;
-- 
2.34.1

