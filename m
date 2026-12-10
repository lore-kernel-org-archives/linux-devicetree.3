Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925145;
	b=k4JWY/nfecMoerexMkIizVAkR7TKb2k0Ynr0TSaSK+Slsx9fHYGy+PIdtKyBfPonWorV
	 e0+J+ewyO6yDChgBhrelDsj8+5wAUaix9ApYat/5E2uwOkQ4esM8edk8BJuwEFIiwnwVg
	 T45uJOU8J20ZD2IkCaTthbgZ6t8rXeO+HttGHpNf4Iw/rd9FI701tg/5oMoT0L/0x+4dD
	 +rgO7e5sAUGkUoD8JPwM52x4VoXTNExFDKwc4RKlDjgDe8LgjXj4oD2AsCih1bGY/LadS
	 Fpj/Q9+7mn/WsjN0PcmcFq+mkJYAryETJc1kndvXw/nxua/rTKUMMQU4zsnTfmurghQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=tOrj3kmQggkMDzxgdW7kk8iW8pQGbK17PdfMYv4iD50=;
	b=jhxiZZjoYMMLEe+bao9hFxCvv7QB4XA/B4cGtPgpqTs9oSRYJvrcjbNDK7h6rOyr1M8Y
	 oB8q3E27E5UFilBbTh/wMnLWWcpQK0cd1fCAPwWSXA7vd2hsLA6xvW6E2ilgFKLTdrEYg
	 rhM4y4uvnpv/tH4a8YWi6JgGVSPTxbLSirTUb8AhsJzOen9coE6nw/q7COcpBnR0uVLCS
	 I4f3LwYkSJ7N9OBb+gzf+wXYDDF78wa5yT/01lENBm0xABfI6+v4AQvf0GYSymbm4BEtM
	 HbzpkiWiqjgUOJ/w7zFZrY5OE7zmXzUqE3vAr7f1HRpOuatfiO+5T+F2HQjciG23kiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=as4NtTEO;
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59677606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 17:52:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59677606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=as4NtTEO
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bb66fc3aa6so719795e9.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 09:52:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925144; x=1797529944; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tOrj3kmQggkMDzxgdW7kk8iW8pQGbK17PdfMYv4iD50=;
        b=as4NtTEOJU18u/e8KZAT+zOPSPoSDorUqSv8VWBKz5J0NmcDJLsbXG4muXjyUzmI2O
         Ld58K4EgfuW60ZwUoY2cXA5j3f/DJmDvQDf/RtDadLzx2hmfOeSCBV4rlQLTefn5VMwg
         /NrrPVVqyQPzEhryvqaypSt5r3lScmcktpvd6zCjor6fC1UWHp64JFcOCmCj2SRDcKa3
         Os/bmsPxCOJ9tMbTP4UbBBI7s9HG1Pzox1jxw5UrlOy8UoG9BUJ428MqDVzRc4/B2aMg
         pO7WZ7TV8MU0m+NEJ5UZz04WZTNQkAqJiKF6qnEOhPB8lXBWwoCiWD4wfVW/cRW9a7nn
         tq7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925144; x=1797529944;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tOrj3kmQggkMDzxgdW7kk8iW8pQGbK17PdfMYv4iD50=;
        b=Mn98v1Wt9AJn8n5lgo8P1Uii6glm+UIPkSiqeJ1bhqeijzmCuztMNVO/oK8DcVrGCv
         h8erDZi9GuBlF95OJQjtjuAjVewnYuPkvyyv1hE14I/3fyiAm02AiwtfPeh7DD14ZbFc
         jc1wj1tgaJDxK0G68L7u4QgNKoCoFjqykJEh+oKS/EoCxIIRRRg0VTKXImOkQaQd4au+
         jWUaxJkK9KablxxfKL79afQhOn3xgLIpLyZHTNwVZBbcdRrelA5/6kDOfYE1WxAyze9A
         6fZkKAK/wUtHAMsi9x9c6NydtecQ+JmMHaYDJHLGQYyIbiebgw0XwQRGFvJdfYmwZQ12
         1NaQ==
X-Forwarded-Encrypted: i=1; AL+hErEvNfUFk0UGKds11i8fiitit17XSlHQDGv5X8lpjhmLoncHROMIGUBJg6Q5pcM4T4lC/oH/uQlAn6/2@vger.kernel.org
X-Gm-Message-State: APuU4Z8QyYSJH2vPGLRtgc134CHz/mFzyUfXRhI1QYvGHCIhqtIKBAnL
	j4/k0Lqg6Hi6cWM0NLVUEiiAkRPlc3IPWOUvV00L2I3tSL4xbSc8hVY1+vTLVXGe4f+7QMclCJ+
	eM+aCNecaUYVsAY4HOCDo3A==
X-Received: from wmbjw11.prod.google.com ([2002:a05:600c:574b:b0:4bc:1299:841a])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:34c8:b0:4bc:31e:98ef with SMTP id 5b1f17b1804b1-4bc27a0d9cbmr2086705e9.9.1796925143480;
 Thu, 10 Dec 2026 09:52:23 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:00 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-1-vdonnefort@google.com>
Subject: [PATCH v4 0/9] arm64: Unmap FF-A lent memory from direct map
From: Vincent Donnefort <vdonnefort@google.com>
To: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, 
	akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, 
	sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, 
	thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
	iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

This series is a follow-up to the discussion that has started here [1].

When memory is lent to the Secure world via FF-A, CPU speculative
accesses from NS to the lent pages can still occur as long as it retains
a cacheable mapping to it.

Ideally, lent memory would be "no-map" but that would mean giving up
MiBs of useful memory, so let's try to do better with the help of a CMA
pool.

On arm64, modifying the direct map at runtime is generally restricted
because the linear map defaults to block mapping and splitting blocks at
runtime may trigger fatal page fault, unless the CPU implements BBML3
or the entire direct map was mapped at page granularity from boot.
Forcing last-level mappings system-wide incurs a severe penalty we want
to avoid. Instead, this series introduces targeted last-level mappings
for designated memory regions, along with zap_direct_map() and
restore_direct_map() to unmap and remap pages on lend/reclaim
transitions:

1. memblock:
   - Introduce MEMBLOCK_PTEMAP to force PTE mappings only for a specific region.

2. dma-mapping:
   - Introduce the "lendable-dma-pool" CMA reserved-memory driver, which marks
     its region with MEMBLOCK_PTEMAP.

3. arm64 direct map support:
   - Introduce zap_direct_map() and restore_direct_map() to unmap and restore
     pages from the direct map (with hibernation protection), supporting both
     MEMBLOCK_PTEMAP regions and globally modifiable direct maps
     (can_set_direct_map()).

4. OP-TEE support:
   - Hook OP-TEE dynamic protected memory allocation (tee_shm_alloc_dma_mem()) to
     zap_direct_map() and restore_direct_map().

Testing:
========

Tested with QEMU v8 using OP-TEE OS (built with CFG_CORE_DYN_PROTMEM=y)
under both SMC and FF-A transports [2]

static void dump_direct_map(const char *label)
{
	printf("\n=== %s ===\n", label);
	fflush(stdout);
	system("sed -n '/Linear Mapping start/,/Linear Mapping end/p' /sys/kernel/debug/kernel_page_tables");
	fflush(stdout);
}

int main(int argc, char *argv[])
{
	int heap_fd;
	int dmabuf_fd;
	struct dma_heap_allocation_data data = { 0 };
	size_t size = 1024 * 1024; /* 1MB */

	if (argc > 1)
		size = strtoul(argv[1], NULL, 0);

	dump_direct_map("BEFORE ALLOCATION");

	heap_fd = open("/dev/dma_heap/protected,secure-video", O_RDWR);
	if (heap_fd < 0) {
		perror("open /dev/dma_heap/protected,secure-video");
		return 1;
	}

	printf("\nOpened /dev/dma_heap/protected,secure-video\n");
	printf("Allocating %zu bytes of protected memory via DMA heap...\n", size);

	data.len = size;
	data.fd_flags = O_RDWR | O_CLOEXEC;
	if (ioctl(heap_fd, DMA_HEAP_IOCTL_ALLOC, &data) < 0) {
		perror("ioctl DMA_HEAP_IOCTL_ALLOC");
		close(heap_fd);
		return 1;
	}

	dmabuf_fd = data.fd;
	printf("Successfully allocated %zu bytes! dmabuf_fd = %d\n", size, dmabuf_fd);

	dump_direct_map("DURING LEND (EXPECT HOLE IN DIRECT MAP)");

	printf("\nReleasing dmabuf_fd...\n");
	close(dmabuf_fd);
	close(heap_fd);

	dump_direct_map("AFTER RECLAIM (RESTORED DIRECT MAP)");

	return 0;
}

[1] https://lore.kernel.org/all/20260807-tegra-vpr-v4-7-5510d16af89e@nvidia.com/
[2] https://optee.readthedocs.io/en/latest/building/gits/build.html#qemu-v8

Changelog:

v4:
  - Replace dma_{zap,restore}_direct_map() with generic {zap,restore}_direct_map()
    in <linux/set_memory.h> and move range tracking and hibernation protection to
    arch/arm64/mm/pageattr.c so non-CMA callers can share the interface.
  - Use PAGE_ALIGN_DOWN() and clarify the commit message in
    "arm64: Add support for MEMBLOCK_PTEMAP" (Mike).
  - Do not restore OP-TEE dynamic protected memory if reclaim_protmem()
    fails (Sashiko).
  - Drop Sumit's v3 tags on "dma-mapping: Introduce lendable-dma-pool" and the
    OP-TEE patch due to the API and error-handling rework.
  - Rebase onto v7.4-rc4.

v3 (https://lore.kernel.org/all/20261111110738.872947-1-vdonnefort@google.com/):
  - Replace "arm,ffa-lend-pool" and OP-TEE "memory-region" DT binding with generic
    "lendable-dma-pool" compatible with "linux,cma-default" (Sumit).
  - move conflict check to flag-setting time in memblock_setclr_flag()
    (Mike)
  - Rebase onto v7.4-rc1.

v2 (https://lore.kernel.org/all/20260921110050.3977591-1-vdonnefort@google.com/):
  - Rename MEMBLOCK_LLMAP to MEMBLOCK_PTEMAP (Mike)
  - Warn on conflicting MEMBLOCK_NOMAP and MEMBLOCK_PTEMAP flags (Mike)
  - Drop DT "ll-map" property and mark MEMBLOCK_PTEMAP from ffa_lend_pool_setup() (Rob, Thierry)
  - Drop "reusable" and "no-map" property checks from ffa_lend_pool_setup() (Rob)
  - dt-bindings: Document arm,ffa-lend-pool (Rob)
  - Rework the Optee support with a separate ffa_lend_pool.c file.
  - use walk_kernel_page_table_range_lockless() for
    can_set_direct_map_range() to fix folded page table (Sashiko)
  - Add missing TLB flush in ffa_prepare_lend()
  - Disable hibernation
  - Rebase on linux-next (next-20260918) to use the new set_direct_map*() ranges (Mike)

v1 (https://lore.kernel.org/all/20260902104712.2399797-1-vdonnefort@google.com/)

Vincent Donnefort (9):
  memblock: Introduce MEMBLOCK_PTEMAP
  arm64: Add support for MEMBLOCK_PTEMAP
  dma-contiguous: Expose rmem_cma_ops
  dt-bindings: reserved-memory: Add lendable-dma-pool
  dma-mapping: Introduce lendable-dma-pool
  arm64: Introduce direct_map_is_ptemap()
  arm64: Extract non-splitting direct map helpers
  arm64: Introduce zap_direct_map() and restore_direct_map()
  optee: Unmap dynamic protected memory from direct map

 .../reserved-memory/lendable-dma-pool.yaml    |  58 +++
 arch/Kconfig                                  |   5 +
 arch/arm64/Kconfig                            |   1 +
 arch/arm64/include/asm/set_memory.h           |   4 +
 arch/arm64/mm/mmu.c                           |  22 +-
 arch/arm64/mm/pageattr.c                      | 355 +++++++++++++++++-
 drivers/tee/optee/protmem.c                   |  55 ++-
 include/linux/memblock.h                      |   9 +
 include/linux/set_memory.h                    |  18 +
 kernel/dma/Kconfig                            |   4 +
 kernel/dma/Makefile                           |   1 +
 kernel/dma/contiguous.c                       |   4 +-
 kernel/dma/contiguous.h                       |  10 +
 kernel/dma/lendable.c                         |  78 ++++
 mm/memblock.c                                 |  39 +-
 15 files changed, 630 insertions(+), 33 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/reserved-memory/lendable-dma-pool.yaml
 create mode 100644 kernel/dma/contiguous.h
 create mode 100644 kernel/dma/lendable.c


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.56.1.987.g2ec0ab4260-goog

