Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658794;
	b=SI9C7ERP82xxLU8Np/4wv+nN8q/RLO97wQok59OHeO5heUgKEUIIvkvfetqBmE9LavUi
	 /65pttSUBrgDTWmx6ERzdS8CkDdKNCEMIOMSC7ChnGC/BYjQVQsi8JkXZaoj5+fzAbCKm
	 8d4VxF7VcP8QftKAFECtuI//G8J1fxKYrSfdcrjU7/Hh1akfFqqL+/hHr2teN/aE2QI8K
	 ShcxIIZIMhKTmUCG9tlOeaFSQdSfrHSARRFzUhttEHygh41R05KghC6R2FjfEPyMgvO+L
	 jNGipohZNS91K0bA2cNSQ+wEBJ+DQSmuGiyR9hjBrcgUosfE5D9mrqzcPqG4NvUol1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658794;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=GbLV2jLBE0UJ3xUJsjickskgbpeLegpyfd2zctZ0bfY=;
	b=KEHNKfhrmDTcVR/NtxsCCmFwIdOoMhh8NlsUZQm/49U/uRAiZJBcxV3/gqmrVH4iHcNF
	 pqN1MKSRBzpT9STXifduqfxArfSNqfg3UWxdHwg2OJ4wa9lkJgoetZqUX9wDlkCqBVpCF
	 H2+Z5vFe8BZv+v6CQ3Hj/zDm9T9695e0xpFv2n04VoqsQeD398JzWQozFYJEFJBjO0Uzk
	 JpyBWi2Glyx03idjvoPBjamKL7/mLLW1WVmMrPgSKU8rRlWyAeMhP3zIhH/N7ZmLJkaip
	 DZYRzeLjPwOmloV091Okxih3NSlgvR92k0DlA5PofHY5PqUwlquv8bjt6AYgGXxvbQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b="h/7O016C";
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD0D2606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 15:53:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD0D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=h/7O016C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796658793; x=1828194793;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=xbrZipwmbGW1pMbmQjciXw0d6XF0BuNJdBBP9TBdf5M=;
  b=h/7O016C8qRY8hJXWUF2gOfT/+UzSUcc0HvTo5K1cX5kgrU4vnbOrjT6
   uZsQkEHw5sm4uRUPNRMnDxdZPeoW11lyD2VWts+8vRI2VxR9h9nhE/1cL
   OfwrtM436EiIgSKEUGDYELwkFUpKDJKu4uqEUbv80jJQOl1t3ZUWkxRLy
   qz61X7ffibHB8mQIGkqAOHshK/b2hx3xc9vViuVUltkE82LNoIGP+NhQ1
   3Bs3nzM46TXRQaukCvrPQvRYxS4UQnQo8kqdF+1kq2WKESn7BRgkzmgG0
   z33XmQ6TO/wYTYoMQq5gNpQtWY5Z8ZZz+cKato2BAhFSmfPGESLUOW1+A
   A==;
X-CSE-ConnectionGUID: MuNuxQB+Q5SgA9NwPd5csQ==
X-CSE-MsgGUID: GUD1NMN5SwOINStzkPMaaA==
X-IronPort-AV: E=Sophos;i="6.29,84,1794898800"; 
   d="scan'208";a="234587613"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa6.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 07 Dec 2026 08:53:12 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.85.143) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Mon, 7 Dec 2026 08:53:12 -0700
Received: from jamie-dev.microchip.com (10.10.85.11) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Mon, 7 Dec 2026 08:53:10 -0700
From: Jamie Gibbons <jamie.gibbons@microchip.com>
To: Conor Dooley <conor.dooley@microchip.com>
CC: Valentina Fernandez <valentina.fernandezalanis@microchip.com>, "Daire
 McNamara" <daire.mcnamara@microchip.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>, <linux-riscv@lists.infradead.org>,
	<devicetree@vger.kernel.org>
Subject: [linux][PATCH] riscv: dts: microchip: update SEV kit memory map
Date: Mon, 7 Dec 2026 16:00:40 +0000
Message-ID: <20261207160040.115319-1-jamie.gibbons@microchip.com>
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

The DTS carries an outdated memory layout including a single memory node
(ddrc_cache at 0x1000000000). Replace this with the current layout as
described below.
Describe the SEV kit's cached DDR as separate low and high memory
regions, replacing the previous high-memory range.
Remove the obsolete fabric buffer shared-DMA-pool reservations and
reserve the 4 MiB HSS payload area at 0xbfc00000 with no-map so Linux
does not use it as normal memory.

Signed-off-by: Jamie Gibbons <jamie.gibbons@microchip.com>
---
 .../riscv/boot/dts/microchip/mpfs-sev-kit.dts | 31 ++++++++-----------
 1 file changed, 13 insertions(+), 18 deletions(-)

diff --git a/arch/riscv/boot/dts/microchip/mpfs-sev-kit.dts b/arch/riscv/boot/dts/microchip/mpfs-sev-kit.dts
index 46ded8a4fc363..f637b9e416d07 100644
--- a/arch/riscv/boot/dts/microchip/mpfs-sev-kit.dts
+++ b/arch/riscv/boot/dts/microchip/mpfs-sev-kit.dts
@@ -25,30 +25,25 @@ chosen {
 		stdout-path = "serial1:115200n8";
 	};
 
+	ddrc_cache_lo: memory@80000000 {
+		device_type = "memory";
+		reg = <0x0 0x80000000 0x0 0x40000000>;
+	};
+
+	ddrc_cache_hi: memory@1040000000 {
+		device_type = "memory";
+		reg = <0x10 0x40000000 0x0 0x40000000>;
+	};
+
 	reserved-memory {
 		#address-cells = <2>;
 		#size-cells = <2>;
 		ranges;
 
-		fabricbuf0ddrc: buffer@80000000 {
-			compatible = "shared-dma-pool";
-			reg = <0x0 0x80000000 0x0 0x2000000>;
+		hss_payload: region@bfc00000 {
+			reg = <0x0 0xbfc00000 0x0 0x400000>;
+			no-map;
 		};
-
-		fabricbuf1ddrnc: buffer@c4000000 {
-			compatible = "shared-dma-pool";
-			reg = <0x0 0xc4000000 0x0 0x4000000>;
-		};
-
-		fabricbuf2ddrncwcb: buffer@d4000000 {
-			compatible = "shared-dma-pool";
-			reg = <0x0 0xd4000000 0x0 0x4000000>;
-		};
-	};
-
-	ddrc_cache: memory@1000000000 {
-		device_type = "memory";
-		reg = <0x10 0x0 0x0 0x76000000>;
 	};
 };
 
-- 
2.43.0

