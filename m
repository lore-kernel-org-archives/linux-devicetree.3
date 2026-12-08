Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698191;
	b=PPUAKqHlHgRXrnoD9upvjRE4WtP+w0ZS7RfK4BMf2r2Xps6TClCtPaF85uVvddzUv+Hk
	 BnTWNOHSton7A0nN+rd0rI0faY8N8/MKuzmZMmInBoLcv268NIF3PjT7sZkRY1S+I+8n8
	 +C+NybZUtHFQb454Dh9RiYIm/sAAjE3iZLRulaPk3UM6OdKzjm9/80iBzoEBaLHB5Ontb
	 Z3Ehks3Y3S8VInO+9kEGLF3lAZBlBwmhfK7gfPUmXU0WvZlv0Gy6hDOo5KwcBdp1sNi2u
	 CWzP4dH1zM+P8Nho0Uer/jfvGFbLengifBijZd4O6ngVVCDMRN8//3ya21YjNi4B9ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GAhXLaD8J5D3nt5RV+QsHI2hZGIkeaty5ryTw9jJgkw=;
	b=1Y/joZoxplEjTWGaS5IXVSKi2Y0hj88FmE9W6q9mKXOFY7kpkm/M0QRT9icbkGQtrK18
	 FUqPybBQ+4mTY9ov1dE2iDfiKxMukdY3ZXCTAamox41wz6ZigFtOslIJUzwt0dtDBNGo2
	 JfjwWZrDvfigVqktoh8h4JcYOWdWuQsoupWsF7ZZCPS0zZgmo71EAgf2+BxSuNVXaMhza
	 Ebj6BzB2KSqFItbQwM2Y4wR/Nkzjrihl9vgz/qLeLB3fB/NscQqxwC31gq+/pk2gJtpa/
	 g5xbXpfyM4IgBfbwCLBbFj7g5KUt9MvgemlH4cm0Jy7m0m8bP0P07S0FV91sB163ZIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WF6aLfzv;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 887E1606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 02:49:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 887E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WF6aLfzv
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3b14c80b210so872603a91.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 18:49:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698190; x=1797302990; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GAhXLaD8J5D3nt5RV+QsHI2hZGIkeaty5ryTw9jJgkw=;
        b=WF6aLfzvBEpcwzAC9BbAy524GRiSdzTi56mA7gOF1+m8b2/vt5asfw+hHPMLM3eD6e
         JA0NDWRDHy69kxwlNnjMj5y1364446ij5FOfNLgj89WgXgPYzLRUbVaZQSqnrqZJgC45
         RwI7id6Sl0ngQ+cpICQbJ+R9iIcS/WKSddKyhCV2mNFsoobKCN5Zr6x0g6Z8mbPM/8lT
         euFDIPS1+Ctrm/nnVykivUtAz+NRj1dzg3o2yylgzu7BVMZ1JZF0CmUwQDYX4RfHd2I0
         zypXk8kEB7z4ghqY1fRmbW/Lh6+mPQbYczB8RJi/NFq737InKx1aTRpOjHIKqZpCw1P2
         xr6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698190; x=1797302990;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GAhXLaD8J5D3nt5RV+QsHI2hZGIkeaty5ryTw9jJgkw=;
        b=UIuoGWLuOJSW2RQLBlgOew1jRHyjMgbc5I91bU+AK1QMZBGTqKPzvYle7OMXXcEzOM
         UvmhZ0Y53rs35uc1fkZ0ULIBFYp26Aw6I5Vs58JWtVd7hiZbSFJ8gLSdIU+E5xRONCJV
         +BLGOLGAIY9GY7BGAgKRfdWZKHf3YepX0Xa0QqGxwm4EGKN0CqlD+BTbs6qCQinATwph
         2W2s0TibmniX5OiJnUwVtbbWNJzQHNRp7gFU5nueZmsmg4vlegKTXO3VBFnCsM2wwSoC
         fJiCOZWfs+nIQgj55ErkLd4nLA54p3Ez13KlQ1Dj+R/3GrIKEPJpXHBBl+GiZPXt0ZB9
         W//g==
X-Forwarded-Encrypted: i=1; AL+hErHn6pkUgYPZlhsdjod78zJQbeZFmpGbs0spzTvPUzclivTMdt8TTsOq6kC0SyFW1iBIvA88Myr3/ane@vger.kernel.org
X-Gm-Message-State: AB4q+uFGkXyanC6JdZNBdgAZ4DHu4Oliopgts5lh4B5utqqGjmCmntHK
	lknCLwFNQHbsJEfXyCf8QZSqHFe5sDmnDm6nslHNsxzvNMv0MZTMC6ug
X-Gm-Gg: AZFdTZeqCXe4FLjwbxlNAFs3Xk2mUqsHJlH/D1Tg9LeIoVb1gee4ZkwJzvaSrsoZz+4
	Hc8KMi6up5bLtV+LE/ZKvlYORJek12Xxrsc3Su3ERZ3Tj1JWAbN1I/OvSWCp+7rRiR2M0+ejhVi
	MIDLGnc5sq5zKGwfmF4/j++4etAT2fewtqj6WJr/rmAcWzAajW+mSYRsAD4BVu05AItbwnUP/Rh
	aXGNYiD4sn9ZtWT8vVZqmx1g+xPYszTiD8pbL38HXbNkHAWZQMww5zRWWjynYlysM6KX0200dzL
	ftUFjZD7ao0EeUsohaHhtQ2DAjJZzTaGhkpDOHW/Mscmk/voWEr0lP2c5j0nc2ec0eXsTQuM0Jh
	IvfPJ4nw8hHDHazdrwUi08XkWh/C9qi2/RdGKM2iy65oebBl7pQp97UnH66+tujVwXNASLpMw93
	KlQLV9OQ2WmtbSHHKxwNLl1FA+/8VLYEH1a7/iUW9kV/c27PqOnTsgUWp18BknBkljPVgESeMRU
	fsR1xYZyf1+sqYn3p81JXq1KfdTkBIJj0H9tHsdWdhsynZ3B5VJZmb6wvHhsdjnMXN1sb5B2q0G
	dZobFX62pT6MTBJAhXh8LvEJeZ9AtPWIHrccQG1Eni0=
X-Received: by 2002:a17:90b:1b0a:b0:3b3:c930:35d5 with SMTP id 98e67ed59e1d1-3b5e066f000mr10356825a91.61.1796698189546;
        Mon, 07 Dec 2026 18:49:49 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.49.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:49:48 -0800 (PST)
From: Wandun Chen <chenwandun1@gmail.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	robh@kernel.org,
	baoquan.he@linux.dev,
	rppt@kernel.org,
	m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	chenhuacai@kernel.org,
	kernel@xen0n.name,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	saravanak@kernel.org,
	akpm@linux-foundation.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org,
	ruirui.yang@linux.dev,
	robin.murphy@arm.com,
	ruanjinjie@huawei.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	iommu@lists.linux.dev
Subject: [PATCH v11 0/8] kdump: reduce vmcore size and capture time
Date: Tue,  8 Dec 2026 10:49:24 +0800
Message-ID: <20261208024932.2843062-1-chenwandun1@gmail.com>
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

From: Wandun Chen <chenwandun@lixiang.com>

On SoCs that carve out large firmware-owned reserved memory (GPU,
camera ISP, ...), kdump currently dumps those carveouts as part of
system RAM even though their contents are firmware state that is not
useful for kernel crash analysis.

ACPI systems already filter reserved memory out of the vmcore through
their existing path: firmware reports those carveouts as unusable in
the EFI memory map, they get MEMBLOCK_NOMAP set in memblock.memory
(is_usable_memory(), efi-init.c), and the ELF header builder has
always skipped nomap regions; only DT-based systems currently fail
to filter these regions, which is what this series addresses.

This series introduces a MEMBLOCK_NODUMP flag (suggested by Rob) in
memblock to filter reserved memory on DT-based architectures. A new
flag is needed because MEMBLOCK_NOMAP can only express regions without
a linear mapping, while MEMBLOCK_NODUMP can filter regions that are
linearly mapped. Reserved regions are marked MEMBLOCK_NODUMP by default
so kdump omits them; reusable CMA regions are different because their
pages are handed back to the buddy allocator and may carry crash-relevant
data.

Since the reserved memory regions are filtered out, the vmcore is
smaller in size and faster to produce.

The series is based on linux-next and is organized as follows:

Patches 1-3: Preparation and bugfixes: switch riscv crash_mem to
             memblock, fold the duplicated per-arch memblock walks
             into the weak defaults, and serialize crash header
             preparation against memory hotplug.
Patches 4-7: NODUMP infrastructure: switch crash_core to
             for_each_mem_region(), introduce the MEMBLOCK_NODUMP
             flag, add a dumpable flag to struct reserved_mem, and
             mark /reserved-memory entries with MEMBLOCK_NODUMP.
Patch 8:     Skip MEMBLOCK_NODUMP regions when building the vmcore
             ELF header.

v10 -> v11:
1. Patch 7: reworked per Sashiko review feedback [1], the marking now
   runs from an early_initcall instead of unflatten_device_tree(), so
   the boot-time memblock walkers (KASAN, pKVM on arm64, iomem resource
   registration) no longer observe the NODUMP splits, The Reviewed-by
   and Acked-by from earlier versions are dropped accordingly.

2. Patches 2, 3: minor fixes per review feedback (commit message
   wording, header file ordering).

3. Rebase on the latest linux-next and collect Reviewed-by tag.

[1] https://sashiko.dev/#/message/sashiko-outbox-238578@kernel.org


v9 --> v10:
1. Rebased on the latest linux-next, which includes the
   reserved-memory rework.
2. Patch 7: fix two issues found by Sashiko [2], by skipping
   the NODUMP marking entirely when early reservation fail
   and clamping the marked range to page boundaries.
   The changes only tighten the conditions for marking NODUMP
   and the overall logic is unchanged, so the Acked-by and
   Reviewed-by tags are kept -- Marek, Rob, please let me know
   if you disagree and I will drop them.
3. The remaining x86-specific race in patch 3 found by Sashiko [3]
   (Xen balloon inserting a System RAM resource outside
   device_hotplug_lock) is pre-existing, and fixing it depends on
   resolving other pre-existing issues first, so it will be sent
   separately.

[2] https://sashiko.dev/#/message/sashiko-outbox-181183@kernel.org
[3] https://sashiko.dev/#/message/sashiko-outbox-181179@kernel.org

v8: https://lore.kernel.org/lkml/20261016061549.4181390-1-chenwandun1@gmail.com/
v7: https://lore.kernel.org/lkml/20260922084256.1515554-1-chenwandun1@gmail.com/
v6: https://lore.kernel.org/lkml/20260902073116.802752-1-chenwandun1@gmail.com/
v5: https://lore.kernel.org/lkml/20260806093519.2907771-1-chenwandun1@gmail.com/
v4: https://lore.kernel.org/lkml/20260630074715.4126796-1-chenwandun1@gmail.com/

Wandun Chen (8):
  riscv: build crash_mem ranges from memblock instead of resource tree
  crash_core: fold duplicated memblock arch hooks into the weak default
  crash_core: serialize crash header preparation against hotplug
  crash_core: replace for_each_mem_range() with for_each_mem_region()
  memblock: introduce MEMBLOCK_NODUMP flag
  of: reserved_mem: add dumpable flag to opt-in vmcore
  of: reserved_mem: mark /reserved-memory entries with MEMBLOCK_NODUMP
  crash_core: skip MEMBLOCK_NODUMP regions when building vmcore ELF
    header

 arch/arm64/kernel/machine_kexec_file.c     | 29 ------------
 arch/loongarch/kernel/machine_kexec_file.c | 27 -----------
 arch/riscv/Kconfig                         |  2 +-
 arch/riscv/kernel/crash.c                  |  2 +-
 arch/riscv/kernel/machine_kexec_file.c     | 33 --------------
 arch/x86/kernel/crash.c                    |  2 +-
 drivers/of/of_reserved_mem.c               | 29 ++++++++++++
 include/linux/crash_core.h                 |  2 +
 include/linux/memblock.h                   |  9 ++++
 include/linux/of_reserved_mem.h            |  1 +
 kernel/crash_core.c                        | 53 +++++++++++++++++++++-
 kernel/dma/contiguous.c                    |  1 +
 mm/memblock.c                              | 16 +++++++
 13 files changed, 112 insertions(+), 94 deletions(-)

-- 
2.43.0

