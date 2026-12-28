Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482011;
	b=zHm7qUT/bUXY8MXlMTKhw8/APQTIhVgkcrbpCaMjDPHrhqKYlWfDOF+p/epKBnmQ6czu
	 MJ6cLytTbJ3aci7D+5hX8dGRq0Oqled87BmA/P5IOwXwRsKI4YljDRfgja2baHG0f0iKI
	 Z6/MepHmPkBaFnLWOfNVBPF6yaStyeS0OYTokPGGPBkYXQx/6rz0z8jyY+eoripPVVUct
	 ge9r0Xpslm+dfRTqtoPbP4lu9P9sG2ik/1XCngigWsTO+2JPU0+CR84eT7++tKs+UDtxa
	 7x/m2kGOQjOitJ8cP6CvqSos1AAdpkC9B0RF78LcN3WqOvOGd9+GtuB8hhlJBhdeQOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482011;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=qouaIPDqSaTDt2Cu5/FoTHAPMf/gpY1VHICnYEB9j7M=;
	b=XoOR+Mlmw2nVNLbV7L78pJp2jaep3I0mBZJb58lW2tUposbKr/e0Gi6nXD+rBZzfGFkK
	 +b9EflhOGKvWz4YRzunOUUobPbQSBtGVRTqf7tMppzqogaCJOOlDI0Cz1Le2LDk3VMqon
	 Q5UISEd3DrC7uj9wUiRfX1YEYzMHh8rdDuk83R11eFEAFi1UmNNQLQ6AU7SbCTwStBN3a
	 hjwJI8jewxUn+R10dKsJGHsXdMOQYu/5rYJdPn11RY7Zq9WTyxRqih4xWpioZacmZJ5oi
	 nPkOw0vpra9ScKd3oKs9d47HqyR6YsTyWR1raX7qXS9ey7a+6h0lA9J1zw+LlLcGyQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=WIAtnHag;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 16C59606A682
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 18:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16C59606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=WIAtnHag
Received: from linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net (linux.microsoft.com [13.77.154.182])
	by linux.microsoft.com (Postfix) with ESMTPSA id F203020B716B;
	Mon, 28 Dec 2026 10:20:06 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com F203020B716B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798482007;
	bh=qouaIPDqSaTDt2Cu5/FoTHAPMf/gpY1VHICnYEB9j7M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=WIAtnHagJzmdIPbvDWxwK6rtfb/fio3xImv6STHNWeMMMeOwtWJmsd1kRMWKuf5d1
	 2N1UVlE2Oi6RCpVTkyuPU3SMdEx4U6dj3dAgs0n8fG/2QZDCJQo1lH9SZUtZ9+zNmP
	 RyCTmd8FekP07DPN9b4+yeOeEpjYKnkzFiXy/hSw=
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
Subject: [PATCH v2 1/2] arm64: Kconfig: Select IRQCHIP_XILINX_SMMU_CSR for ARCH_ZYNQMP
Date: Mon, 28 Dec 2026 10:20:05 -0800
Message-ID: <20261228182006.1167802-2-ptsm@linux.microsoft.com>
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

The Versal NET SMMU interrupts are routed through the SMMU CSR
interrupt controller. Without its driver SMMU is left without
its interrupts.

Select the driver for ARCH_ZYNQMP to get a working SMMU.

Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
---
 arch/arm64/Kconfig.platforms | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/Kconfig.platforms b/arch/arm64/Kconfig.platforms
index 49dcd7be82ce..da0c4c769cee 100644
--- a/arch/arm64/Kconfig.platforms
+++ b/arch/arm64/Kconfig.platforms
@@ -470,6 +470,7 @@ config ARCH_XGENE
 
 config ARCH_ZYNQMP
 	bool "Xilinx ZynqMP Family"
+	select IRQCHIP_XILINX_SMMU_CSR
 	help
 	  This enables support for Xilinx ZynqMP Family
 
-- 
2.49.0

