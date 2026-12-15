Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330772;
	b=A270muAozWf+gDed3Qvo4gncMsQAq4bBQXYVvjzPOc90rS4EDde4zyogmCIQj0boTMkI
	 Pn+bVRDPjw1HDxZFgZsnND6M4iPwGU18dACtQUAEKRwSRDoAaLfoItqo6WtJL9Tpp69FV
	 KaJsqCPbr1b4stM3RNjMkAA6GsWZXb3DEzqfLseoNevHP1sye7CjExNSk8i03xIsn53Pk
	 yjBsLQv3x0Kgnfq0oyHWIqp2IlQsdqiLSNomH45HCfJTP/keNEpZL+MQAKmb+SkQ0bEJH
	 9E1J35ptgpiRIqnG2QE6JlhY6a38eotzONEWbCdzuflPCYuo7I2wAHEgAiKHz6o/xEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330772;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=YbtQ0nzO8Xau3Ya1LUF741INXzdPklP1vfzsyCaveAc=;
	b=jwC5m4r4T15VTLSW5jrU7Qrs1SRx4zjbxeRcqCc4Jtp8IAeNIm869w5AFHHxji+srde1
	 HnlR5qbldZM0lDLunDYyTjgcj+d70S/0Sftbtmseb2N0UzZcVOqxq+YKv2RvNaQgy0okw
	 aYzlzrVbTK4YHHIwDtStlBkpWhMJhyhHVjVqXDNhHvSC9jkFeK5xfyUCj/xGVbdnI/ufv
	 pq4JoDBcx5lGtpZSDJ3SL0M3KUz1ZXDwCRR3YrQrB8qKw49WCeTMgVLkU/8vfcSYeRhUK
	 brAHQzCqgfKORk4mI+C+3f1A8JlDi928xl5McAfpHVr+5BfsOQb4zWGbl0ndjJHEwPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=QeWzKcbg;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF39A606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:32:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF39A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=QeWzKcbg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797330772; x=1828866772;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=Zjv5DZGsaQ59INeaxHolKiuZPELFDDgSWkpiqmy72HQ=;
  b=QeWzKcbgX2wEPf0JCxLK/7i8LyXFEZNJ2tljV+yULqHPfqI7FdxsbtaH
   RdGka4gjqScNdxwXA0x64dOb+82qbSkzlbe3MX8mkYY3NVGYR9PrX+amE
   rWmuSKLYk1KvYGttchyM1pJtpqP3reF+3AF6T6pRtouLMKTQyqk+eTs3f
   sAkgHQgSUzHh9eBgNbYdfv9jNPIzMPwcwVo9gXcTkZCez5ZrD2C72YVfL
   7SJsTuG8kE1hIfdxiMD98Ybv35gpm+3yJ4SN0Q7q9EFM9glfJxlQOsoFj
   tmOu7V7N/8+kTWCQIRG3Vpy6Q/yCT5kV88IAQZbLp/bJInrfy2DuPfDgc
   w==;
X-CSE-ConnectionGUID: 6QOLEHCkQXSQTc+n5U2ObQ==
X-CSE-MsgGUID: ZZjhjwdURIa/V0GDNnlpsw==
X-IronPort-AV: E=Sophos;i="6.29,103,1794898800"; 
   d="scan'208";a="299342906"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 15 Dec 2026 03:32:51 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Tue, 15 Dec 2026 03:32:50 -0700
Received: from hyd-ld-i35088.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Tue, 15 Dec 2026 03:32:46 -0700
From: shravan kumar <shravan.chippa@microchip.com>
To: <conor.dooley@microchip.com>, <valentina.fernandezalanis@microchip.com>,
	<daire.mcnamara@microchip.com>
CC: <robh@kernel.org>, <krzk+dt@kernel.org>, <pjw@kernel.org>,
	<aou@eecs.berkeley.edu>, <alex@ghiti.fr>, <praveen.kumar@microchip.com>,
	<shravan.chippa@microchip.com>, <linux-riscv@lists.infradead.org>,
	<devicetree@vger.kernel.org>, svc-fpga-sol <svc-fpga-sol@microchip.com>
Subject: [PATCH 0/2] riscv: dts: microchip: add Motor Control Kit support
Date: Tue, 15 Dec 2026 16:02:40 +0530
Message-ID: <20261215103242.1039298-1-shravan.chippa@microchip.com>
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

From: svc-fpga-sol <svc-fpga-sol@microchip.com>

This series adds initial device tree support for the Microchip PolarFire
SoC Motor Control Kit development board, which is built on the MPFS095
SoM.

  - mpfs095-som.dtsi: SoM-level description covering the memory layout,
    reserved memory regions, eMMC/SD, USB, RTC, system controller, QSPI
    flash.
  - mpfs-motor-control-kit.dts: top-level board DTS that selects the SoM
    and enables UART, CAN, I2C, and GPIO LEDs.
  - Makefile: adds the new board DTB to the build.

Shravan Chippa (2):
  dt-bindings: riscv: microchip: document Motor Control Kit
  dts: riscv: microchip: add initial DT for Motor Control Kit

 .../devicetree/bindings/riscv/microchip.yaml  |   6 +
 arch/riscv/boot/dts/microchip/Makefile        |   1 +
 .../dts/microchip/mpfs-motor-control-kit.dts  |  66 ++++++++++
 .../riscv/boot/dts/microchip/mpfs095-som.dtsi | 124 ++++++++++++++++++
 4 files changed, 197 insertions(+)
 create mode 100644 arch/riscv/boot/dts/microchip/mpfs-motor-control-kit.dts
 create mode 100644 arch/riscv/boot/dts/microchip/mpfs095-som.dtsi

-- 
2.43.0

