Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459097;
	b=EIFrIhPIWjUQo7mKlAvjtrzKDOSOYsLn5wXEIlzaLKHL2gw9zS4efXtQ4i+3/IRLnrFx
	 5PCHhGwSleYfwghC3k0lW89VHeG3LK+E9XiYTAXqURR0ayuBBpCg7yAb3L1a2yWNU3mJR
	 Bar3mAHhwzL3d9e6EEa5cMptnMQiQk+AA3RpX5AQlTTlbG5fjIaoOEsuO/IdHUlGVCIkb
	 xrmIwXorODJjG21P/tJTbJWXqWiNMJNTPkZ5yzmWjj5ExJhVON6OgCzyPssEeuyy8tTG/
	 zChjyUOQ+wJvCA4Hac6pkU1F/iCuQnL0SAspCtPa1rwWih/xNwE5XjLYPYuBOhaVimg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459097;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=KxUxkY5MpU5lGlyvA5Vl39BwG+kN9rmnY/nnf811rSE=;
	b=SJF7b3oowI9O43i7bPMD4diKB+qLY/ffLbH+RWy/hPYkS5b+Q+GzgRoH6H4nHNWJfryF
	 sVs2WzMUMKc6gUK125q2gtQmLYGD6RGjamWAcUjN0U++HkEMGs5et5+NpXUr425wplBc+
	 tzKQytNc37g9dm05rwhyUd8Qvtk55mLI6+6YDTkkxi+/p7POk1ZN2glrrnHTE4dMreoWE
	 LtQZO5dgS+eyQLmYWWeWFkEP9rhIpaggfdxP6342kivbBUNU6D1/aEFHaS7PwEk8XsPjY
	 w/X/QndxqVKVhO45FmDdp6ZR0B3bgQlR+E3Ctn1kT2gkJOOSFQjBuUnT3rVVJK7PgiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Bal1PZ9b;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 16320606A682
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 11:58:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16320606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Bal1PZ9b
Received: from linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net (linux.microsoft.com [13.77.154.182])
	by linux.microsoft.com (Postfix) with ESMTPSA id CF3E420B7166;
	Mon, 28 Dec 2026 03:58:12 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com CF3E420B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798459092;
	bh=KxUxkY5MpU5lGlyvA5Vl39BwG+kN9rmnY/nnf811rSE=;
	h=From:To:Cc:Subject:Date:From;
	b=Bal1PZ9b+0+PgCvQj0TVt9amY3VTG/LhLuXflxeVnDBVnGq1iG4v10oT4ClcP9nQm
	 kONbcAUj7cibr0L54CwER88ub79M6xBK0YSQgkE96ROsckbIxi9pMLWEK2ek+97aZC
	 j+1J59lrqF7b5TWX3hwbk6Qp43Woxfn8S6JHuKr4=
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
To: ptsm@linux.microsoft.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	michal.simek@amd.com,
	sven@kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: ssengar@linux.microsoft.com,
	tgopinath@linux.microsoft.com,
	srivatsa@csail.mit.edu
Subject: [PATCH] arm64: dts: xilinx: Route Versal NET SMMU interrupts via the CSR
Date: Mon, 28 Dec 2026 03:58:12 -0800
Message-ID: <20261228115812.1124767-1-ptsm@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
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

The SMMU interrupts on Versal NET are gated by a CSR block that
demultiplexes a single GIC SPI. Add the CSR interrupt controller node
and route the SMMU eventq, gerror and priq interrupts through it
instead of a single GIC interrupt, so each source is handled separately.

Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
---
 arch/arm64/boot/dts/xilinx/versal-net.dtsi | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/xilinx/versal-net.dtsi b/arch/arm64/boot/dts/xilinx/versal-net.dtsi
index 21bb917bcba1..c8db19479795 100644
--- a/arch/arm64/boot/dts/xilinx/versal-net.dtsi
+++ b/arch/arm64/boot/dts/xilinx/versal-net.dtsi
@@ -10,6 +10,9 @@
 
 /dts-v1/;
 
+#include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/interrupt-controller/irq.h>
+
 / {
 	compatible = "xlnx,versal-net";
 	model = "Xilinx Versal NET";
@@ -1007,13 +1010,25 @@ serial1: serial@f1930000 {
 			clock-names = "uartclk", "apb_pclk";
 		};
 
+		/* CSR interrupt controller: one GIC SPI in, demuxed children out */
+		smmu_irq_csr: interrupt-controller@eca10000 {
+			compatible = "xlnx,versal-net-smmu-csr";
+			reg = <0 0xeca10000 0 0x1000>;
+			interrupt-controller;
+			#interrupt-cells = <1>;		/* single cell = child ID */
+			interrupt-parent = <&gic>;
+			interrupts = <GIC_SPI 169 IRQ_TYPE_LEVEL_HIGH>;
+		};
+
 		smmu: iommu@ec000000 {
 			compatible = "arm,smmu-v3";
 			status = "disabled";
 			reg = <0 0xec000000 0 0x40000>;
 			#iommu-cells = <1>;
-			interrupt-names = "combined";
-			interrupts = <0 169 4>;
+			/* Route SMMUv3 interrupts through the CSR instead of straight to GIC */
+			interrupt-parent = <&smmu_irq_csr>;
+			interrupt-names = "eventq", "gerror", "priq";
+			interrupts = <0>, <2>, <3>;
 			dma-coherent;
 		};
 
-- 
2.49.0

