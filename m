Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.79.60.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976208;
	b=pxLJe6hbvQ9569BWKSqOlET/xffPG8/+oVgvZf0C5kCU0uUxwZWtzyP61feLIEwZ8WBY
	 ELIRrjA/EdyLkmNuyp38P58fm+jzR706P2JE+FZs1CcURlV1aa/tZsOFbIJAbqAXzFiEo
	 qJolX3d4IGFN5BuMxjP/argHwLWVfwO7iYll+S7GdGfWOIkcJAtKzXR/MDLhfm18p8OH5
	 UfO38izjUqlDGtxdoJXl8gJ/Lyfc3iqArsl3W4b96NkShh+tfmPKDtofXK4x1CwqLONvP
	 eq7Ra25z5XjlGrm3K30gktlmUOIMXZBbo8wwZ2NhoELBvJdgMs/KZLZJZDWN1abOdZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976208;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=6PFDCA7+MNb1EGZaZt1wzEvguJ6DMr5xfhYUbCHQA5U=;
	b=W9WbF8HbrjE+0f1ITj+dxEhxudaxRzcUBzMYojS2WmFCehkblvE+aDipI2+GeoCkdmzP
	 fmooSUmamGnI1KEyDr3QB0Mxp3vBNN3ctV+iPan9i45hDynr2de3v8nIh/plVXGIS+PGn
	 YBuTZ+sncl96F2pPGDowswECR0tFWCc8WFgyrlnmvTiiERKgimB14TBPizS5UUaObpF0I
	 rEAd9P/8sr7pRZEcDIX5tDVAMAJqcWCEC703vshSwqhmxMokpFIIDZ+4pTk2BLHJP+mwe
	 JviPJsYV8xBZg/zsaHXxtllSTfpaQ76RCbcyrbhd8dDWs99QMRID8Ma5AbpFMET48mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=VmFx53p4;
	arc=none smtp.remote-ip=210.79.60.128
Received: from mail-m60128.netease.com (mail-m60128.netease.com [210.79.60.128])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C17606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:03:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2C17606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=VmFx53p4
Received: from localhost.localdomain (unknown [61.154.14.87])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7092d4bf6;
	Fri, 11 Dec 2026 16:03:16 +0800 (GMT+08:00)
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
Subject: [PATCH v2 0/3] Support using internal reference clk in SRNS mode
Date: Fri, 11 Dec 2026 16:03:08 +0800
Message-Id: <20261211080311.4020096-1-shawn.lin@rock-chips.com>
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
X-HM-Tid: 0aa26420b94a03a4kunm1bf4ae87219cc6
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQ08fVk5NGkoaTElMSh5NS1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ0xZV1kWGg8SFR0UWUFZT0tIVUpLSU
	JDQ0xVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=VmFx53p4yagS9lO/jYatjAjZ9EbpZ+Vh12irl9hIFYXbNQr8o+29UHpI8WNOZOsdTEOHwErKURF5ANIRFUD6pRGROs/ZTaV28H+Cy/bTv66Fu1ufClOmTwoGwefOxSW1y6siydYu2+e+eZyzzoLBHS4Z4f9fEb/JDmZxBWyJvfA=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=6PFDCA7+MNb1EGZaZt1wzEvguJ6DMr5xfhYUbCHQA5U=;
	h=date:mime-version:subject:message-id:from;


On RK3588 a PCIe3 PHY port takes its reference clock either from the
external ref_pad_clk or from the internal ref_alt_clk derived from PPLL.
In separate-reference-clock (SRNS) mode, allow a port to select the
internal ref_alt_clk instead of the external pad clock.

Patch 1 adds the per-port DT properties and lets the RK3588 PHY take the
PHY0/PHY1 ref_alt_clk gate clocks.  Patch 2 programs ref_use_pad per port
and rejects an internal-refclk request when the port's two lanes are not
both in SRNS mode.  Patch 3 describes the ref_alt_clk gates in the rk3588
DTS and drops PPLL to 100 MHz, the clock they feed.


Changes in v2:
- disallow the internal-refclk properties on rk3568
- require the five ref_alt clocks when an internal refclk is requested
- program ref_use_pad for both ports unconditionally
- reject internal refclk only when the port lanes are not both SRNS, on RK3588

Shawn Lin (3):
  dt-bindings: phy: rockchip: pcie3: add per-port internal refclk
  phy: rockchip: snps-pcie3: support per-port internal refclk
  arm64: dts: rockchip: rk3588: add PCIe3 PHY ref_alt clocks

 .../bindings/phy/rockchip,pcie3-phy.yaml      | 44 +++++++++++++++--
 arch/arm64/boot/dts/rockchip/rk3588-base.dtsi |  2 +-
 .../arm64/boot/dts/rockchip/rk3588-extra.dtsi |  7 ++-
 .../phy/rockchip/phy-rockchip-snps-pcie3.c    | 48 +++++++++++++++++++
 4 files changed, 94 insertions(+), 7 deletions(-)

-- 
2.25.1

