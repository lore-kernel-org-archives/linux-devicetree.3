Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698204;
	b=F6rPw9B6YrhONp5TRYlwDoSvW5kHJpO9yt55a6DM8/7s/4EvnPACx1Y3PD8Od0DHojyA
	 ibXUGdeVJCRbZI5DVS+DDXnZcIyZS/HK0BVgQtcIuUK03hfbOD2qVu/AScvmQxsdcJkom
	 1cGOlmytKHEedpJudkv+KY33Y4IjPgd2XrsQgoeLCQ0UmRgbOPdV9LvitOkUwdqNNZBpx
	 UnZLqsTSntTYirYf1GOnlc23Z4pCE8bSyxYIXGWboERMYJ10aMBqLeNhiDxPIuDynaAT5
	 Q7u2NMoBP3QOxWMHzSThPeRrOVfyEKcq+Ccb1nKGk6IYgJzs98k1K7QhwykjFxhJsoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9RO6ulZccdCD4qI7hpPsuYaXnXTrKMewdjnu0JHqK4g=;
	b=uuSZF22vwTWw5apo3c992kICIBHeZua+Mypmk8Yl3mcTJHy6GM0sQB+Dy3MGc3BnvnjY
	 Y0s00RfPr2u2tDTZmZEkhbS6vVnJgGrh2ahkkKqJLZCOn/PRPLfL0e/KE1uCDChzSzZg9
	 X/EemRQtbEKrVoG7ZjYujSBZly9C4ExoL8FcU+chg9ZS+/bc19LESdyj/izidLWCrWmiM
	 ZkJGRcV0r9BOnDED8HPcNxkaNgbjZ61apRYARM3YD0Mtus/vdRi/97PvzYRJitajCdlu/
	 AuoZZO9lftAZCPP2u8GIQr1QF1sD1W4biPQW/89Eu4Q8Bin+dw3QhCZk7eHmzZhN0ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vlSTTiGj;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF521606A32D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 02:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF521606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vlSTTiGj
Received: by mail-pj2-f8.google.com with SMTP id 98e67ed59e1d1-3b3fa8df5c4so1831050a91.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 18:50:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698203; x=1797303003; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9RO6ulZccdCD4qI7hpPsuYaXnXTrKMewdjnu0JHqK4g=;
        b=vlSTTiGjrzbFx0Mw04Wv2OVpluJXSEk8q2E9CcZ7FIjFL97MYRjwUv0WcHhwnNEFs9
         m/35SUaV97Y3J7pFAznhLTG7f0jKlUbahtw/IdGZD2PYOV9yeclg+gRL0w8kcuTGiNk5
         B/j/owMP4ubAkU9rKEM7++ptLsCC86rmoQkDXZlV4RLBLXs91yzVjRjrWN8OLuQjFwzn
         nwqBTsclGr7EYfhQwN4BsRJfiIzTVKV0JH/I33ueB4yeh0EJpNqTBioK/19WKQDiE3f6
         geltilsh1BiusFcYzuoLVKVY1hgrKcuaizq82dp6CYwAH77gkX1YaOZnfcnZJ5WFaAhf
         pevg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698203; x=1797303003;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9RO6ulZccdCD4qI7hpPsuYaXnXTrKMewdjnu0JHqK4g=;
        b=NZgeAC5FjdTAjJ5eBrKLXpzTkApOfJOjrzcGajxGZcbuPTwExy3zH09CkUyGwt93rD
         n7ZcsmFyaKpMdbciNM+5a6q5mpMNCSJzVPao1U5XmaeAtVn/wgA9hgrzsh9XL5Z8XX+E
         +zuDrW4fOomMAs/tLk24hjKZhzWzcMoHp9tKWcmIgi0Kpl147JohyyUz+ju5Hk4sQnpC
         rVBZAP3a+i9yY2C/MvmQgqmj7HVKMhIuxsM+F3MRgXUF/1K25mkuvO4csuEwINQAsNGQ
         o2EQ2ZI5UQY/71IDIWtRdZB3Afre4JhhnSTQZAjSM2DptTz9+gE7X/Y0SxYlGUpkVKbE
         9F9g==
X-Forwarded-Encrypted: i=1; AL+hErEFuZMyDrGaoPj4PovJz5mMLFl2K3/ex2sjBkdwgZx5ol/+hZE7ab30UMt4ESzv84jSn6c8G2bl8wce@vger.kernel.org
X-Gm-Message-State: AB4q+uGm5EeKHh6nJlrcybDde2bbvFM4v/zWQ0IVfWe6IDqg1+BLgWP0
	c6zcD0GC3JmtrByqqSy4cLhp24nH8dVK7aikhKYRMDSKnzt89BTke7oy
X-Gm-Gg: AZFdTZcgNZ67c884N1eHhOeLT8kA0Mkmk2fdArrQYlBsjLB9etL5Ck9WPKjKCUqwUmr
	0Q+b1qH3O7MxdYFpD3R0OT7EiJlIoI0oSZHPJbeMkywM3iy7eLGvTDkVL0H8xCkhQ8f5RTSfsqQ
	VCOu1QVcoRx2775JD8u3iX0R9gZY4Xbnm8Ww5DNSfigBLHh7161Z7GwTcJ5wK2XT6CV0bVfaqQ2
	nmtzIWohw7GOaniD0ykuleqqFtTz2KsIWKokTM4yKSqfX0AGvKmRliokxu2EEwqHVIYUbwnUkVW
	OmMUO6EtqbJwLmsQwwGREZGtbrte/tn2V/USv5JsWTF/jnAJk8bv6oitth/rm6lZ6YDjN6FUjTz
	e1g0UQoTHhrgYxOAdKAeSSSmMg0ScTDzg+fFNSZjbdehVJuf4a7O3WmvGDEN8mhqr9fDV853VYP
	E3cFr29twPO+v523IhQnZTMyOjY8DKdBaL5Gb8aYktHOs8YKFBP01+M2UCskuM89IuIudfEcU62
	8N59o03ftsKLm/1d/3pwshd0Ul20gXJMhXsKxjV61q6ZQPaevhDdtZykAosfx/R4tl9XeCncqau
	hmjsPlhIlAuaixkl4MMmfk4MByn021aUbFCJbuxeGg==
X-Received: by 2002:a17:90b:56c6:b0:3ad:6090:a190 with SMTP id 98e67ed59e1d1-3b5e0694527mr11928192a91.41.1796698203227;
        Mon, 07 Dec 2026 18:50:03 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.49.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:50:02 -0800 (PST)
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
Subject: [PATCH v11 1/8] riscv: build crash_mem ranges from memblock instead of resource tree
Date: Tue,  8 Dec 2026 10:49:25 +0800
Message-ID: <20261208024932.2843062-2-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208024932.2843062-1-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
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

Replace walk_system_ram_res() with for_each_mem_range(). A later patch
introduces MEMBLOCK_NODUMP in memblock, the reserved-memory regions
marked with MEMBLOCK_NODUMP can be excluded from the vmcore by walking
memblock.

for_each_mem_range() iterates memblock.memory, which is freed after
init unless ARCH_KEEP_MEMBLOCK is selected. riscv needs ARCH_KEEP_MEMBLOCK
to filter reserved memory from the vmcore, so extend its condition
(ACPI || KEXEC) with CRASH_DUMP. arm64 and loongarch already select
ARCH_KEEP_MEMBLOCK unconditionally.

Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Acked-by: Baoquan He <baoquan.he@linux.dev>
Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 arch/riscv/Kconfig                     |  2 +-
 arch/riscv/kernel/machine_kexec_file.c | 31 ++++++++++----------------
 2 files changed, 13 insertions(+), 20 deletions(-)

diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index 5d1bab5ff331..bd4e18b48083 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -60,7 +60,7 @@ config RISCV
 	select ARCH_HAS_UBSAN
 	select ARCH_HAS_VDSO_ARCH_DATA
 	select ARCH_HAVE_NMI_SAFE_CMPXCHG
-	select ARCH_KEEP_MEMBLOCK if ACPI || KEXEC
+	select ARCH_KEEP_MEMBLOCK if ACPI || KEXEC || CRASH_DUMP
 	select ARCH_MHP_MEMMAP_ON_MEMORY_ENABLE	if 64BIT && MMU
 	select ARCH_OPTIONAL_KERNEL_RWX if ARCH_HAS_STRICT_KERNEL_RWX
 	select ARCH_OPTIONAL_KERNEL_RWX_DEFAULT
diff --git a/arch/riscv/kernel/machine_kexec_file.c b/arch/riscv/kernel/machine_kexec_file.c
index 26cd2a8bd0cd..dad7f02365d3 100644
--- a/arch/riscv/kernel/machine_kexec_file.c
+++ b/arch/riscv/kernel/machine_kexec_file.c
@@ -37,39 +37,32 @@ int arch_kimage_file_post_load_cleanup(struct kimage *image)
 }
 
 #ifdef CONFIG_CRASH_DUMP
-static int get_nr_ram_ranges_callback(struct resource *res, void *arg)
-{
-	unsigned int *nr_ranges = arg;
-
-	(*nr_ranges)++;
-	return 0;
-}
-
 unsigned int arch_get_system_nr_ranges(void)
 {
 	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* For exclusion of crashkernel region */
+	phys_addr_t start, end;
+	u64 i;
 
-	walk_system_ram_res(0, -1, &nr_ranges, get_nr_ram_ranges_callback);
+	for_each_mem_range(i, &start, &end)
+		nr_ranges++;
 
 	return nr_ranges;
 }
 
-static int prepare_elf64_ram_headers_callback(struct resource *res, void *arg)
+int arch_crash_populate_cmem(struct crash_mem *cmem)
 {
-	struct crash_mem *cmem = arg;
+	phys_addr_t start, end;
+	u64 i;
 
-	cmem->ranges[cmem->nr_ranges].start = res->start;
-	cmem->ranges[cmem->nr_ranges].end = res->end;
-	cmem->nr_ranges++;
+	for_each_mem_range(i, &start, &end) {
+		cmem->ranges[cmem->nr_ranges].start = start;
+		cmem->ranges[cmem->nr_ranges].end = end - 1;
+		cmem->nr_ranges++;
+	}
 
 	return 0;
 }
 
-int arch_crash_populate_cmem(struct crash_mem *cmem)
-{
-	return walk_system_ram_res(0, -1, cmem, prepare_elf64_ram_headers_callback);
-}
-
 static char *setup_kdump_cmdline(struct kimage *image, char *cmdline,
 				 unsigned long cmdline_len)
 {
-- 
2.43.0

