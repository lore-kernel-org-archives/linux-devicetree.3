Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796424123;
	b=245u3KG+hygEV7s4OJQroXKHkuWuBfsXDUZPXZiEZQDrOzkzB9Qa8yr7UNlK6PU89jNP
	 MJ2h+SFMW/xGRP4vHpLJP+ngvS+rjqWGxLFrrf+UIi9mlj6rYQ8qeypYf7hs6i0U2ePi3
	 5HIMz4GzhfPX2rEb6oIjbdEKeTMxm7U6Cmcd9wp0QBGC0FMnzrazUpVQbdByChEpj4J5X
	 K6ZGEE3CDptp4BTO5CD2Uo3M6AAc6wj6lAe5VTgz1uj7TeRsKRbeC13kxi2ackY1MkD8t
	 S1lt6H/WTlRgMAf5YDnZo520IjWdtUYROsmjjfEKNnfnXhwuuxup5eMKyQ7/S3P6K6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424123;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=zhsjFXFgnu+JGWEnjLWW/w1Pt3jDW0zIfy3In8c0rug=;
	b=ZKwLNq1OA+lpCLz4c3WL49Ruy3LWCweHCCZyMZ/6dWcM3NiBSsJ5KElIx3Juhdk9Z8s7
	 hLQ6LOvKtRp2yvxqKDfKG/Ua4K0h7N5yGsuKfPmpmE5AUcWBgzBmbxyGSZaebzB4FojFo
	 JGx11GOz84BMxiLQlmQ924l3+b7Uwpnm1Hr5yn9Sak0j3H7ooO35M2Nrv0H+09nornWzS
	 BKU1HgAaoM1u6NskQ2H6A9lizjsCXFJzKQUhUJFQhqR/+poQa07abs6C4bEE6msZMo7Dv
	 2Wi5kd/ikASlNgtR/3XL9CMT3F/ykrLK08ogiNpK+uUWIisaT5PcR4gACnuwTIS97Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=hyxfPvlD;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F20C606A32F
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 22:42:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F20C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=hyxfPvlD
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261204224200euoutp0279b2f8dd82f68f116560bb69392107e5~uLjgpgf3f0946209462euoutp02P
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 22:42:00 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261204224200euoutp0279b2f8dd82f68f116560bb69392107e5~uLjgpgf3f0946209462euoutp02P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796424120;
	bh=zhsjFXFgnu+JGWEnjLWW/w1Pt3jDW0zIfy3In8c0rug=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=hyxfPvlDraIxqA94h2otHb9mRIHZG5Byq3bNGFcBh/92Riqc/G+kJ1g3LSKPaMUB1
	 9eiLRXi8Q9ZThVoKgUZfT2e5hfLtYP3afUmLwvxIR460asZ5GWGIzMv0Fd4idwYhaI
	 +g7r7iOdNBNO1C88rmJWgPh2RSdyFPnZKUwTUkEU=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261204224159eucas1p2f0808bfb9b92a70c0bf5d720358eddba~uLjf8T6301296512965eucas1p2I;
	Fri,  4 Dec 2026 22:41:59 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261204224158eusmtip2d5c0f408064fc5eef7d9176dd05f78f6~uLjfUibWe1137911379eusmtip2W;
	Fri,  4 Dec 2026 22:41:58 +0000 (GMT)
Message-ID: <8e314075-b032-4956-9f6a-7338178d6242@samsung.com>
Date: Fri, 4 Dec 2026 23:41:58 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [REGRESSION] of: reserved_mem: allocate and map the
 reserved_mem array early
To: "Padhi, Beleswar" <b-padhi@ti.com>
Cc: linux-mm@kvack.org, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, rppt@kernel.org, Rob Herring
	<robh@kernel.org>, saravanak@kernel.org,
	oreoluwa.babatunde@oss.qualcomm.com, chenwandun1@gmail.com,
	akpm@linux-foundation.org, regressions@lists.linux.dev, Nishanth Menon
	<nm@ti.com>
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <b6c27681-f4c5-491a-82c0-7475e256f881@ti.com>
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261204224159eucas1p2f0808bfb9b92a70c0bf5d720358eddba
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261203193005eucas1p1ecfa9dac4a598a7231bd575954f5bfda
X-EPHeader: CA
X-CMS-RootMailID: 20261203193005eucas1p1ecfa9dac4a598a7231bd575954f5bfda
References: <CGME20261203193005eucas1p1ecfa9dac4a598a7231bd575954f5bfda@eucas1p1.samsung.com>
	<b6c27681-f4c5-491a-82c0-7475e256f881@ti.com>

On 03.12.2026 20:28, Padhi, Beleswar wrote:
> After commit aa05faf815836 ("of: reserved_mem: allocate and map
> the reserved_mem array early"), the boot has been broken on TI K2G EVM
> boards on keystone_defconfig.
>
> 1. On next-20261103 the board prints nothing after "Starting kernel ..."
> Same can be verified by fetching data from KernelCI dashboard.
>
> 2. With earlycon enabled (the only change on top of next-20261103), the
> log ends here:
>
> ```
> [    0.000000] Booting Linux on physical CPU 0x0
> [    0.000000] Linux version 7.4.0-rc1-next-20261103-00001-g1fac120bc25f (arm-none-linux-gnueabihf-gcc (Arm GNU Toolchain 12.3.Rel1 (Build arm-12.35)) 12.3.1 20230626, GNU ld (Arm GNU Toolchain 12.3.Rel1 (Build arm-12.35)) 2.40.0.20230627) #1 SMP PREEMPT Thu Dec  3 23:21:13 IST 2026
> [    0.000000] CPU: ARMv7 Processor [412fc0f4] revision 4 (ARMv7), cr=30c5387d
> [    0.000000] CPU: div instructions available: patching division code
> [    0.000000] CPU: PIPT / VIPT nonaliasing data cache, PIPT instruction cache
> [    0.000000] OF: fdt: Machine model: Texas Instruments K2G General Purpose EVM
> [    0.000000] earlycon: ns16550a0 MMIO32:0x0000000002530c00 (options '115200n8')
> [    0.000000] printk: legacy bootconsole [ns16550a0] enabled
> [    0.000000] Memory policy: Data cache writealloc
> [    0.000000] Switching physical address space to 0x800000000
>   <hang>
> ```
>
> 3. Reverting only commit aa05faf81583 on next-20261103 makes the board
> boot fine to userspace again:
>
> ```
> [    0.000000] Booting Linux on physical CPU 0x0
> [    0.000000] Linux version 7.4.0-rc1-next-20261103-00001-gddae9990d91d (arm-none-linux-gnueabihf-gcc (Arm GNU Toolchain 12.3.Rel1 (Build arm-12.35)) 12.3.1 20230626, GNU ld (Arm GNU Toolchain 12.3.Rel1 (Build arm-12.35)) 2.40.0.20230627) #1 SMP PREEMPT Thu Dec  3 12:04:37 IST 2026
> [    0.000000] CPU: ARMv7 Processor [412fc0f4] revision 4 (ARMv7), cr=30c5387d
> [    0.000000] CPU: div instructions available: patching division code
> [    0.000000] CPU: PIPT / VIPT nonaliasing data cache, PIPT instruction cache
> [    0.000000] OF: fdt: Machine model: Texas Instruments K2G General Purpose EVM
> [    0.000000] Memory policy: Data cache writealloc
> [    0.000000] Switching physical address space to 0x800000000
> [    0.000000] cma: Reserved 16 MiB at 0x0000000801800000
> [    0.000000] Reserved memory: created CMA memory pool at 0x000000081f800000, size 8 MiB
> [    0.000000] OF: reserved mem: initialized node dsp-common-memory@81f800000, compatible id shared-dma-pool
> [    0.000000] OF: reserved mem: 0x000000081f800000..0x000000081fffffff (8192 KiB) map reusable dsp-common-memory@81f800000
> [    0.000000] Zone ranges:
> [    0.000000]   DMA      em 0x0000000800000000-0x000000082fffffff]
> [    0.000000]   Normal   empty
> [    0.000000]   HighMem  em 0x0000000830000000-0x000000087fffffff]
> [    0.000000] Movable zone start for each node
> [    0.000000] Early memory node ranges
> [    0.000000]   node   0: em 0x0000000800000000-0x000000087fffffff]
> [    0.000000] Initmem setup node 0 em 0x0000000800000000-0x000000087fffffff]
> [    0.000000] percpu: Embedded 16 pages/cpu s34252 r8192 d23092 u65536
>
> <...>
> ```
>
> 4.The same holds on the latest tag next-20261202: reverting aa05faf81583
> together with the two follow ups that depend on it: e4c9df05d81a ("of:
> reserved_mem: Drop node_fixup, CMA can handle it internally again") and
> c025fbcb8c91 ("of: reserved_mem: mark the early_memremap() array helpers
> __init") also boots fine to userspace:
>
> ```
> [    0.000000] Booting Linux on physical CPU 0x0
> [    0.000000] Linux version 7.4.0-rc5-next-20261202-00003-g15aab7f330d7 (arm-none-linux-gnueabihf-gcc (Arm GNU Toolchain 12.3.Rel1 (Build arm-12.35)) 12.3.1 20230626, GNU ld (Arm GNU Toolchain 12.3.Rel1 (Build arm-12.35)) 2.40.0.20230627) #1 SMP PREEMPT Thu Dec  3 20:47:32 IST 2026
> [    0.000000] CPU: ARMv7 Processor [412fc0f4] revision 4 (ARMv7), cr=30c5387d
> [    0.000000] CPU: div instructions available: patching division code
> [    0.000000] CPU: PIPT / VIPT nonaliasing data cache, PIPT instruction cache
> [    0.000000] OF: fdt: Machine model: Texas Instruments K2G General Purpose EVM
> [    0.000000] Memory policy: Data cache writealloc
> [    0.000000] Switching physical address space to 0x800000000
> [    0.000000] cma: Reserved 16 MiB at 0x0000000801800000
> [    0.000000] Reserved memory: created CMA memory pool at 0x000000081f800000, size 8 MiB
> [    0.000000] OF: reserved mem: initialized node dsp-common-memory@81f800000, compatible id shared-dma-pool
> [    0.000000] OF: reserved mem: 0x000000081f800000..0x000000081fffffff (8192 KiB) map reusable dsp-common-memory@81f800000
> [    0.000000] Zone ranges:
> [    0.000000]   DMA      em 0x0000000800000000-0x000000082fffffff]
> [    0.000000]   Normal   empty
> [    0.000000]   HighMem  em 0x0000000830000000-0x000000087fffffff]
> [    0.000000] Movable zone start for each node
> [    0.000000] Early memory node ranges
> [    0.000000]   node   0: em 0x0000000800000000-0x000000087fffffff]
> [    0.000000] Initmem setup node 0 em 0x0000000800000000-0x000000087fffffff]
> [    0.000000] percpu: Embedded 16 pages/cpu s34636 r8192 d22708 u65536
> <...>
>
> ```
>
> Board: TI K2G EVM (has Cortex-A15)
> Defconfig: keystone_defconfig
> Toolchain: Arm GNU Toolchain 12.3.Rel1
>
> Do you possibly have any ideas as to what is breaking in the code? Happy
> to run any experiments or provide more info if you need any.


The key here is the "Switching physical address space to 0x800000000" line. It
turned out that the address space switch on ARM 32bit omits updating the fixup
PMD.

This patch should fix this issue:
https://lore.kernel.org/all/20261204223725.2775648-1-m.szyprowski@samsung.com/

Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland

