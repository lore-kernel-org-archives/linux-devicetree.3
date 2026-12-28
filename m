Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482011;
	b=WtO+IlWL7I2TtiSLfKXoJv8yVpFpaEUZuXyfFwtmhLGRFcoFdcqLWhepp2Wt1TvlCcVo
	 aLdXdc31f8WmdtLSFWdM3Ch1Dlb2deXRg5yUVyyCKHNVFIjIrorayBS7g29PJH9Z0NPdM
	 NA3gDbWqjBB13RuQ2v5YB+WJ/tK3txbW51JF36B4kf9Gi2tJMESVpxiz+IMtE9KX6McpJ
	 7HIKCXtURhTQXe4nJ/lIrrhWPbqbB2NtDZdOSfrrCrdrk8hdvwmq+xdpRgIawI09sXGSa
	 FzaxylRM80XFl/7QCqJTCx08MM76HlosRbLKsLuHtWbf02xs0YW3abuPAuW9G9XedjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482011;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=dyH0i1/Rdvx9ZK2f8stmx8S0Qo1FeBqiOQ1vZAEB9JI=;
	b=d9S+lgtmzAnUEXEGOYeBVqB3ifcULGTwRLTGVgQdpWhsRTv0idkUdtpj2plsDzg/z+de
	 9WE4oYl/WZ+Q6RQkQGskJ/63wOC8qs/CZIsU/v4CR4oSO4puvHmU1wtIqJBQ2Gp2opKD2
	 uxLOXrzJkp26Ic6xmxUwuqy7b364/Kt660ZgcwQOT+YriMhd4rrZ8cEgFjBRndiuZc4Nw
	 /oxx5G9KfIusoIYGRQGxmonle/X9qm83Jjg1JiG2WUfiC3PW9lsPMeZwCYzZIW3jIJHUu
	 FOs9NxL4hYgZgP37qln8UoEe9AmmWxWdK6a3FpfqMn/AeY5xPSU3KE6C0GW5V9fAW9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=LiVZjpX7;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E16DB606A335
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 18:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E16DB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=LiVZjpX7
Received: from linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net (linux.microsoft.com [13.77.154.182])
	by linux.microsoft.com (Postfix) with ESMTPSA id 9EFFA20B7167;
	Mon, 28 Dec 2026 10:20:06 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 9EFFA20B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798482006;
	bh=dyH0i1/Rdvx9ZK2f8stmx8S0Qo1FeBqiOQ1vZAEB9JI=;
	h=From:To:Cc:Subject:Date:From;
	b=LiVZjpX7t6TenY9Jn3p724C1fbsTLs5N8aNu5l+IAMaLc3uM4+phKhmQD0hktmFie
	 E/Cb2Dqw9f05Kgr6/sM9kYI6dfFu7TJExIUBqC3eDRVKoU1P9SDAVpd20J5xgMbMvY
	 q6Mfr+w9ZHVzqe5AYZAEn/G+yZsAGgGD0iR9B8ts=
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
Subject: [PATCH v2 0/2] arm64: Route Versal NET SMMU interrupts via the
Date: Mon, 28 Dec 2026 10:20:04 -0800
Message-ID: <20261228182006.1167802-1-ptsm@linux.microsoft.com>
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

The Versal NET SMMU interrupts are gated by a CSR block that
demultiplexes a single GIC SPI. This series adds that block in the DT
and routes the SMMU eventq, gerror and priq interrupts through it, so
each source is handled separately instead of through a single GIC
interrupt.

Patch 1 selects IRQCHIP_XILINX_SMMU_CSR for ARCH_ZYNQMP, so defconfig
and existing ZynqMP kernels get the driver. Patch 2 adds the CSR node
and reparents the SMMU interrupts to it.

The SMMU node is disabled by default, so only boards that enable it are
affected.

Sashiko reported the lack of IRQCHIP_XILINX_SMMU_CSR in v1 and the boot
failure due to it when SMMU is enabled for Versal NET SoC.

Changes in v2:
- Add patch 1: select IRQCHIP_XILINX_SMMU_CSR for ARCH_ZYNQMP, so the
  driver is built in defconfig (review feedback).

Link to v1:
https://lore.kernel.org/linux-arm-kernel/20261228115812.1124767-1-ptsm@linux.microsoft.com/

Prasanna Kumar T S M (2):
  arm64: Kconfig: Select IRQCHIP_XILINX_SMMU_CSR for ARCH_ZYNQMP
  arm64: dts: xilinx: Route Versal NET SMMU interrupts via the CSR

 arch/arm64/Kconfig.platforms               |  1 +
 arch/arm64/boot/dts/xilinx/versal-net.dtsi | 19 +++++++++++++++++--
 2 files changed, 18 insertions(+), 2 deletions(-)

-- 
2.49.0

