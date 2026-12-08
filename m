Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698257;
	b=38l1G1j0Q4wk0+evcXiioW0dK3RFNgUi1A/7qzxD3YRh7OTD8e4XkKTe7Q7ypwbfjyuu
	 zbfZQX0K2nZF4l7JJXQcq8x0SLED+WF5rms2JBD7+SSRJZupwaA8qj3JysZdA25c1IHPf
	 fBAP4Z+5UozADf6dp2T4kEbfG9SBgpkd6mFrCOYKRDv4Zz+UuyP4K1xzT7wDceZa3k/UY
	 RgwSIZceHV65a5k5O/CfPyTt74FMQNa3qPn1qig53f+5g0rFEDX4kNjgLoW2tZcYApqhx
	 x42Gv0j5SHFJj+yv4d7adZnLgbS66ugQSHoDxZfSgvqP8kmwqiq+U+mCoAycWheiIVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PVjCV5oykzsIMcgSWFAsGQFYmzyPz2B20ED1sYdHTJ8=;
	b=Yb+MxOtPJDL2Q04B50t8Bc9o+rZ3qEVJ2sMrbPjVcQOWEmIeEOk9/apl7AdKTnJqDIFJ
	 RxSU7OHS8562zW2i1vDRK4Rl1iDuz8IIdi9JriPOEoTzgkWvYOccjwBgVPGUiJ0uo8/hX
	 jNRRlG3Lf5Zv/eyfMs7YwMBwHEzPQbDXZ8MseCD6UKK2tV7iBuVLPKQUlo14i2yqDxDCa
	 mgz81OLyVIIOyYs3S6ylRKHqqhtjGOpk6IWOrk7y4GlOcDft/xPdCF4rqicsIi9pNfGT0
	 OobcdufFydEdV3/WjgSDikk3s7YIcWnXJClGOPQYiQCWlAwYiJXClcP5VPaL9P8cYaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SIzmtCia;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2397D606A32F
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 02:50:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2397D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SIzmtCia
Received: by mail-pj2-f8.google.com with SMTP id 98e67ed59e1d1-3b40283c001so1136407a91.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 18:50:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698256; x=1797303056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PVjCV5oykzsIMcgSWFAsGQFYmzyPz2B20ED1sYdHTJ8=;
        b=SIzmtCiaFySJQIadSturfjd3CKwBRNURtYCIX9BzqQPwNxF9FSSCOZi/qbQbGYpkm7
         Yan8R06Te8snjkLBBxx+m3J58HNqJx54zXk7NjsjW/cmhW0RTju9pPmjZTT4KdaJTrl0
         MSD0ZJ6uF0X8odTWLjpEHdClXVjKxOzvPjqG2gXN5nDTcSh8xWVmQsFQJGEN8QyelJzT
         +VEdYRHU3IeqLdvz+7GCNBfb2+5TiyRQWukmDkKvvMFbhvqHqqwFmB5H3aUj3y8O63B1
         9lvWtm1PJwRFaZYWLpArhPGUxCoqI+yIUKgKU4WjCKbDK4lwe8Kxh3QTtOeWO/T9MwNw
         gMIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698256; x=1797303056;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PVjCV5oykzsIMcgSWFAsGQFYmzyPz2B20ED1sYdHTJ8=;
        b=V7sjkgvTA/qjwOMQ6cZygn1ddM2f3NeCLzJ5osmP4Ki6Ndf8xZPUNE2EQWqGfPSNL+
         IcUDcOLvPJYVc6N5e74nzUh9o1S/VeCBM8KGNUAjvC7sGe8WzG1ZhTfo+uQPB62sKeuG
         ZDhg2sMy4Z2EYLxTCW+XIVejal7Ew3/UC/0d2Eeh8hq/g+osAGLEtku20Vzv31/pNN/F
         QXO4SIl7MYamGBNBgbDvUJRaXiuDLRmY0ChIkYMHaHcCwms2Ngmr0PmdUsn21UvpUT5S
         10bqR+o2qZ+gSOIKcs5eiw9/gmopBdBG/851LtU5c7K95EigUBHtYA7yKAUQjR9CYx1t
         Y2yA==
X-Forwarded-Encrypted: i=1; AL+hErHiXbAqwyKRvTXXDdrQah4g9d9Nw5Of/GN6A7G1Blq5rFxKAXXoncWLRpbggmpZvQxyaCRvaZ4dRFC/@vger.kernel.org
X-Gm-Message-State: AB4q+uHlQaUOMbe5EoPRxo5VZHmhukRIPvWZe54n7XVsdhT1MeUPvN6m
	b//46CUBitczUsk9ercmX1eKg5yjOSsZOXo+pLPJdho4YXQj3rqi1mtq
X-Gm-Gg: AZFdTZfBgmensOXCS98hCL8YGAVzRHTUCH8ifONuFulnX3RpAaTqIq6hXQA22jiXrok
	Exw1rIJnNf52O8cNYQaWiEtMAMLaPCyzBTYs9JITnFgmXHx8aDj3X3Vk5KeVAqd6ReHDTth/Sri
	aqg6wk9dLvOWJFqivnKByVexHqWoXlQZbmV8ctRnH9UD3At9PzvZifhLKPRH+1H93N1DCcaH7QI
	mR/VxgQaaGsqxjQPuZHKiIqRoZeopHhK/u0o4QdqPYCXbgDN9S7R+Nn2xmEvu9O4S4tiXY0Gu2J
	VQsslh/Na+U7C41L849t8vMGWRh24Gv9cda3SupiR43YnYTtveKmm6HPb6oWG3j0aHQPfDNDbre
	R6led4h3znzrmr1uL8KHkLoGoi3yBHlF/e+yExf6f+5P/xqD9kzudM97pXrYAwdWXCVEHYSCaLA
	TbiQgR6caRMfdzVNheDU+B6GJuonC/qlTDqDBFPFew7smIWQImWJMqDTk4cTQCRtXFUB1UvBiCL
	Y3U/BSA2MNTLlTH5u5AL6keB7iYHpijPWbz9UinOGuGtCJNbEZF6LTyjNaW6XJQ3fYZF6jGycou
	/r4+IzKISy24vlGRxfxwoqTSJw/3yYthxgef3mc2gRThnc8QTHNnTIVhX2O6ilaE
X-Received: by 2002:a17:90b:384e:b0:3ae:a531:4e73 with SMTP id 98e67ed59e1d1-3b5e054f0c4mr11985361a91.7.1796698255541;
        Mon, 07 Dec 2026 18:50:55 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.50.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:50:53 -0800 (PST)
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
Subject: [PATCH v11 5/8] memblock: introduce MEMBLOCK_NODUMP flag
Date: Tue,  8 Dec 2026 10:49:29 +0800
Message-ID: <20261208024932.2843062-6-chenwandun1@gmail.com>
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

Add MEMBLOCK_NODUMP to mark regions that should be excluded from
kdump vmcores.

The flag is meant for reserved memory that carries no data useful for
crash analysis. Reusable reserved regions such as CMA may hold useful
data, so these regions must not be marked MEMBLOCK_NODUMP. Subsequent
patches wire this up for /reserved-memory entries.

Suggested-by: Rob Herring <robh@kernel.org>
Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Reviewed-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 include/linux/memblock.h |  9 +++++++++
 mm/memblock.c            | 16 ++++++++++++++++
 2 files changed, 25 insertions(+)

diff --git a/include/linux/memblock.h b/include/linux/memblock.h
index 40e6e0aa2f8d..67dbcfda6f49 100644
--- a/include/linux/memblock.h
+++ b/include/linux/memblock.h
@@ -52,6 +52,8 @@ extern unsigned long long max_possible_pfn;
  * know is good to use. It is the only memory that allocations may happen from
  * in this phase.
  * @MEMBLOCK_RSRV_HUGETLB: memory is reserved for hugetlb pages
+ * @MEMBLOCK_NODUMP: exclude from kdump vmcore. It carries no data useful
+ * for crash analysis (e.g. firmware carveouts).
  */
 enum memblock_flags {
 	MEMBLOCK_NONE		= 0x0,	/* No special request */
@@ -63,6 +65,7 @@ enum memblock_flags {
 	MEMBLOCK_RSRV_KERN	= 0x20,	/* memory reserved for kernel use */
 	MEMBLOCK_KHO_NOPRSRV	= 0x40,	/* memory with no KHO preservations */
 	MEMBLOCK_RSRV_HUGETLB	= 0x80, /* memory reserved for hugetlb pages */
+	MEMBLOCK_NODUMP		= 0x100,/* exclude from kdump vmcore */
 };
 
 /**
@@ -160,6 +163,7 @@ int memblock_reserved_mark_noinit(phys_addr_t base, phys_addr_t size);
 int memblock_reserved_mark_kern(phys_addr_t base, phys_addr_t size);
 int memblock_mark_kho_noprsrv(phys_addr_t base, phys_addr_t size);
 int memblock_clear_kho_noprsrv(phys_addr_t base, phys_addr_t size);
+int memblock_mark_nodump(phys_addr_t base, phys_addr_t size);
 
 void memblock_free(void *ptr, size_t size);
 
@@ -305,6 +309,11 @@ static inline bool memblock_is_kho_noprsrv(struct memblock_region *m)
 	return m->flags & MEMBLOCK_KHO_NOPRSRV;
 }
 
+static inline bool memblock_is_nodump(struct memblock_region *m)
+{
+	return m->flags & MEMBLOCK_NODUMP;
+}
+
 int memblock_search_pfn_nid(unsigned long pfn, unsigned long *start_pfn,
 			    unsigned long  *end_pfn);
 void __next_mem_pfn_range(int *idx, int nid, unsigned long *out_start_pfn,
diff --git a/mm/memblock.c b/mm/memblock.c
index 0f466fcfc719..e3ee7f60ec97 100644
--- a/mm/memblock.c
+++ b/mm/memblock.c
@@ -1221,6 +1221,21 @@ __init int memblock_clear_kho_noprsrv(phys_addr_t base, phys_addr_t size)
 				    MEMBLOCK_KHO_NOPRSRV);
 }
 
+/**
+ * memblock_mark_nodump - Mark a memory region with flag MEMBLOCK_NODUMP.
+ * @base: the base phys addr of the region
+ * @size: the size of the region
+ *
+ * Mark the region as not to be included in crash dumps.
+ *
+ * Return: 0 on success, -errno on failure.
+ */
+int __init_memblock memblock_mark_nodump(phys_addr_t base, phys_addr_t size)
+{
+	return memblock_setclr_flag(&memblock.memory, base, size, 1,
+				    MEMBLOCK_NODUMP);
+}
+
 static bool should_skip_region(struct memblock_type *type,
 			       struct memblock_region *m,
 			       int nid, int flags)
@@ -2864,6 +2879,7 @@ static const char * const flagname[] = {
 	[ilog2(MEMBLOCK_RSRV_KERN)] = "RSV_KERN",
 	[ilog2(MEMBLOCK_KHO_NOPRSRV)] = "KHO_NOPRSRV",
 	[ilog2(MEMBLOCK_RSRV_HUGETLB)] = "RSV_HUGETLB",
+	[ilog2(MEMBLOCK_NODUMP)] = "NODUMP",
 };
 
 static int memblock_debug_show(struct seq_file *m, void *private)
-- 
2.43.0

