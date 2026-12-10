Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889548;
	b=lSG0/Pgk9HuhY1NAzXM1uV2k1JswWS68mzOCJbUjTiEHoCwWGVHIkeMo4jqlqzLJZWLS
	 5cZQK1YEiCQ6jQFArI0H3bseexM9QyNpd6gVf5Q4Q3dddCesWPvm80Ck4AZW0sY0a7j+x
	 1hTyGkTw2CgHXaSA7DKGsSJnqouxeyf8RbBZsIkOvDh4u5emcaaai7qseQkPtVqEK1xR2
	 IiIitAtvV1Ur4Brg4rtV57vt3FK47bGQVZnjSFh66CWSuVn60WJZjgDgnSbY+9zDy0+wC
	 Ty+SE8TldG7EtM9LNJue4eW8yu3div6ce2wysgCGiRzy0f7rAPadEZvE4cjAMUS9urA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889548;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=oMZdV1irxEWEazGHU6UVCRScY7wKexYt+UxFjAszL6g=;
	b=MhBrH6gsDPfnpxe6lomXqyr7oEmm+OqX0VM2kMFEmr21eDD26jELOB1KpcGVQsP2ZHAd
	 cGqpUETuTgRkk62mdiQqvgDh/FvFeB682T3cOnQj+jJg1yrD0eI09meRVc3QkUkclkpuY
	 etTn+xkJWxgYo4TBpi/JaCvdng6T9FhrUwGoUQUhEg3kD+szIIO2xUS+3OMyrBZ1HysSN
	 URCtnjnSp+dDeIwRSRkPR/nE7t4y1/N6Sn3qWoDNmIqvnHjObqUl+jMNt5C+uGygxnri+
	 q/ABOGm9X3xa14LZnvnMzr7pxjgD0Ww7ttxUlMKG9ElEoX2qwnTVmdaxmCMEx4k8GNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=MlNRelWS;
	arc=none smtp.remote-ip=220.197.31.117
Received: from mail-m19731117.qiye.163.com (mail-m19731117.qiye.163.com [220.197.31.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71438606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71438606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=MlNRelWS
Received: from localhost.localdomain (unknown [61.154.14.87])
	by smtp.qiye.163.com (Hmail) with ESMTP id 706d13602;
	Thu, 10 Dec 2026 15:58:55 +0800 (GMT+08:00)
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
Subject: [PATCH 0/3] Support using internal reference clk in SRNS mode
Date: Thu, 10 Dec 2026 15:58:18 +0800
Message-Id: <20261210075821.3039234-1-shawn.lin@rock-chips.com>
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
X-HM-Tid: 0aa25ef6651403a4kunm0cf6f6ae15331e
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTElIVh8aQ0xNHk0aTEgaHlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ0xZV1kWGg8SFR0UWUFZT0tIVUpLSU
	JDQ0xVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=MlNRelWSto0Q+lXq/iybhg6WksrTfn+3vd4FMsBJIWuC8Scu6Y/KKmdqRPz2gmE22aIa4M62/afSiDszwrpSXhKYDcHe85r/FE5VAxXEvDF7l8FgdfEfPz+zfeErFGvJtpXD7fXWRkz7Onr33WInmulY1VEUFe6QtYRNIc1bDfQ=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=oMZdV1irxEWEazGHU6UVCRScY7wKexYt+UxFjAszL6g=;
	h=date:mime-version:subject:message-id:from;


On RK3588 a PCIe3 PHY port takes its reference clock either from the
external ref_pad_clk or from the internal ref_alt_clk derived from PPLL.
In separate-reference-clock (SRNS) mode, allow a port to select the
internal ref_alt_clk instead of the external pad clock.

Patch 1 adds the per-port DT properties and lets the RK3588 PHY take the
PHY0/PHY1 ref_alt_clk gate clocks. Patch 2 programs ref_use_pad per port
and rejects a port whose two lanes disagree on the RX common-refclk mode,
since a port has a single reference-source selection. Patch 3 is a example
which describes the ref_alt_clk gates and drops PPLL to 100 MHz, the clock
they feed.



Shawn Lin (3):
  dt-bindings: phy: rockchip: pcie3: add per-port internal refclk
  phy: rockchip: snps-pcie3: support per-port internal refclk
  arm64: dts: rockchip: rk3588: add PCIe3 PHY ref_alt clocks

 .../bindings/phy/rockchip,pcie3-phy.yaml      | 29 +++++++++++++--
 arch/arm64/boot/dts/rockchip/rk3588-base.dtsi |  2 +-
 .../arm64/boot/dts/rockchip/rk3588-extra.dtsi |  7 +++-
 .../phy/rockchip/phy-rockchip-snps-pcie3.c    | 37 +++++++++++++++++++
 4 files changed, 69 insertions(+), 6 deletions(-)

-- 
2.25.1

