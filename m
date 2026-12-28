Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482011;
	b=rVls86IkXLoVj8LehO4K+9yEvrFJj3V6KwekaxnFj8kDtk63qpoje9N1r27SWKzTJzOX
	 mKOWfJLBGwOPhY6DrY85Hs+MGz7WuBomQFchZUd4q8G33ycQKlDrT9g5tBSAFmMle1NtX
	 YhBsbBHkZP/kolkHMraualQTkdNDVSxOtBOem12tMd7qwA5gUiPo5lV59dTo3ImWg9kXX
	 IwyX3SVCLxcoOsmuECqTJ/9m/YSlxQ0jRKH83u3AKRXOS8zQ50wUKYKsZ8mN4bwfk+264
	 l6yutYISe/WziGDUrUBvvbh/YHE1WtMNUziP+ATBGqJzSOqpZk71pQXX2How83roV2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482011;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=KxUxkY5MpU5lGlyvA5Vl39BwG+kN9rmnY/nnf811rSE=;
	b=OTSUNO7z3I4JJC+Qzl9iHW5t5xLt4ZFXosFqIPLtwr95qjRaW0UMzu/4zp1xVYYHzOPl
	 dF7fS3YzMHhUAQhSnVS7R/ud5FwHNrwPFw2fSCoLwMUrWZzA+Ze4PFo0aSjrriJCmuCcw
	 d30YQcEHlem96dF6DDlMCVZHZsv3W4LapyzeTEWhFP9SpXQb47jIovpAWEGu8kCVvwSdN
	 9Ij8jIhsKBcYAUKHBrjrVpRi8W+McX17BY2cRWynhPmG1g0iAFZFgcA9gH4zs+TcPWa35
	 Qjp2KsCoD5oXSdDcZQoxb+KzfzdIT6sroZlADpwtpuKe+n+m01oSlb66TjnJfIWVAcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=hk3mfvxt;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 69641606A684
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 18:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69641606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=hk3mfvxt
Received: from linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net (linux.microsoft.com [13.77.154.182])
	by linux.microsoft.com (Postfix) with ESMTPSA id 4E2CF20B716D;
	Mon, 28 Dec 2026 10:20:07 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 4E2CF20B716D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798482007;
	bh=KxUxkY5MpU5lGlyvA5Vl39BwG+kN9rmnY/nnf811rSE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=hk3mfvxtd6WnDRFOj+yt7bFjXJ2w+5kHcuujdIriNwgRGatnauFPaiR2/5DVC1WR+
	 sCerD8ilUc3J1dHNq1VQSwDMw77hG+bJ4Z7GePtLI1mc4tG89yUPRi4iS1WAOFLzd7
	 k0s6VRZW6YLSQOkpHheW49xuu7KxUzUtB1hDl4EI=
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
To: ptsm@linux.microsoft.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	michal.simek@amd.com,
	sven@kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com
Cc: ssengar@linux.microsoft.com,
	tgopinath@linux.microsoft.com,
	srivatsa@csail.mit.edu
Subject: [PATCH v2 2/2] arm64: dts: xilinx: Route Versal NET SMMU interrupts via the CSR
Date: Mon, 28 Dec 2026 10:20:06 -0800
Message-ID: <20261228182006.1167802-3-ptsm@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261228182006.1167802-1-ptsm@linux.microsoft.com>
References: <20261228182006.1167802-1-ptsm@linux.microsoft.com>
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

