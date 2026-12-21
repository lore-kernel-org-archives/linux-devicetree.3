Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833065;
	b=iH7HlZOpRG3/7NyD8H3k2vMQ5qxe7Vgf9YCpBUecVC5BOin43TvcZB6yGBCYZuGF+B2T
	 TiJ8nAgx/IxYHAxVtQ992vpmOc+f6/SIwpKt8gn1n0l0OPDV0++9WaCuyEEI1q9NvEnb2
	 cEC/15xpn75yY7Y/RMEwNdMFQmwwEZvb6krdf8VRo8ldkRNLMv3OFrkcw9TneGMEGhm7j
	 i2DvX8ozi6LKuXL5TxlnizRTyvak6vtsdSVtdxtL4y94rk31BDwqR1YeILnIcXVSQ+WDe
	 /NuBcNU+jDwZBgoKbSPI6/wAdUbDEqaOvMwWnMFUDR3rZiciN0ucpEK3hntyw3L9pkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833065;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=r46dyCdVpve4OpL6+osmArxmi5vTYg5x9113bwEjg3c=;
	b=PmGyeO/ajf5ge8z97rTGm6PYLNv3SopGsp/9wgzgBTUd5CO6+3XsJKDW3Qq0zs8RiJr1
	 hQJJUHSpsEyxu6jxSc+RFQ6Owmw5kWinrlLG3wyu7eHqgoLKR1Fouu3V997qEaoRpfPDR
	 nJKFbKJhnrrgSa5LXRNXrr2j8HfC2b2YbklEGVJ7fjaWYTYSd76Os0pVd6t5LhHnH0uvs
	 bWzfKSeGUSOoE9dflpafML18BRG4u4turUdbK99xKAym0KTXK7GGgJhta9TsZUVWJPgU0
	 Zi0ay8h5lv7pogLfMFeuxfDM+XM5RPF++YfWvYfp4HRiNkXZFcori3CXGqUO1D/gc4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=xs9R05Ch;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD92606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:04:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAD92606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=xs9R05Ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797833064; x=1829369064;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=YhaFbF16A4iYfm9ETBK5qX3fRmnwtUGEPwSM+5q6sC8=;
  b=xs9R05ChUsl/lVQk1VRW0JixTAkQPXI7KldJlfZKegc6ti08XpnzDLeJ
   sJaRrIZy2ucpnjn+FxPvEedS6t6Sn8xMwFeW2B3iOp003b8X5uyDQy/SK
   6F8fL2BU+Jny6MfA026bBW6uMdIIm87L5AhUyBCyeNqC3A0+IWDyAgwA/
   MDnnYTVY3AokNMMevr19GmY2i/UMMU3exvBZoTFyiaJ4OmQWRb/KBE/4x
   0IfT2jWY6M3+83B5dBhzpWBPnJ1hMI7CGamzdTlucE0RGnYeadxKRL7lK
   MyMC+/tbZ1dZYm5T5BWKdie1vqPLtCZAdBp5wNkpqKR3/Y30tJvmD2dT2
   w==;
X-CSE-ConnectionGUID: 7SVtU7xSSC2D2W0ery5yPQ==
X-CSE-MsgGUID: 77aUgFGrQRm/f1QADZpCwg==
X-IronPort-AV: E=Sophos;i="6.29,117,1794898800"; 
   d="scan'208";a="79249480"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa1.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 23:04:18 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex3.mchp-main.com (10.10.87.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Sun, 20 Dec 2026 23:04:17 -0700
Received: from hyd-ld-i35088.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Sun, 20 Dec 2026 23:04:13 -0700
From: Shravan Chippa <shravan.chippa@microchip.com>
To: Conor Dooley <conor.dooley@microchip.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>
CC: Valentina Fernandez <valentina.fernandezalanis@microchip.com>, "Daire
 McNamara" <daire.mcnamara@microchip.com>, Alexandre Ghiti <alex@ghiti.fr>,
	<linux-riscv@lists.infradead.org>, <devicetree@vger.kernel.org>, "Shravan
 Chippa" <shravan.chippa@microchip.com>
Subject: [PATCH v2 0/2] riscv: dts: microchip: add Motor Control Kit support
Date: Mon, 21 Dec 2026 11:34:07 +0530
Message-ID: <20261221060409.1448973-1-shravan.chippa@microchip.com>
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
Content-Type: text/plain

This series adds initial device tree support for the Microchip PolarFire
SoC Motor Control Kit development board, which is built on the MPFS095
SoM.

  - mpfs095-som.dtsi: SoM-level description covering the memory layout,
    reserved memory regions, eMMC/SD, USB, RTC, system controller, QSPI
    flash.
  - mpfs-motor-control-kit.dts: top-level board DTS that selects the SoM
    and enables UART, CAN, I2C, and GPIO LEDs.
  - Makefile: adds the new board DTB to the build.


Changes from v1 -> v2:
- Resolved Sashiko AI review 
- Resolved warning: 2 lines add whitespace errors


Shravan Chippa (2):
  dt-bindings: riscv: microchip: document Motor Control Kit
  dts: riscv: microchip: add initial DT for Motor Control Kit

 .../devicetree/bindings/riscv/microchip.yaml  |   6 +
 arch/riscv/boot/dts/microchip/Makefile        |   1 +
 .../dts/microchip/mpfs-motor-control-kit.dts  |  65 ++++++++++
 .../riscv/boot/dts/microchip/mpfs095-som.dtsi | 112 ++++++++++++++++++
 4 files changed, 184 insertions(+)
 create mode 100644 arch/riscv/boot/dts/microchip/mpfs-motor-control-kit.dts
 create mode 100644 arch/riscv/boot/dts/microchip/mpfs095-som.dtsi

-- 
2.43.0

