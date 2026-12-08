Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698243;
	b=wJ74X1hwrjHyxEe/l766jswB+SUdqepxPjgdZHrzKQ8bnGYzzH8sswV5zoAXRktgDsX5
	 TuVT9HBN1JsmfeEMFg5dXohvqkrgdbniSNDoZbL6VC2iKr0f/xyTJ3/CtEb/AkKINDORa
	 0MPA2gKJXvFRIMGzBsUfusFkgYYvumiPR1K4mO38XsgwsbyBMOePL2DLozioKhvC83nTh
	 JeQmDFr29D7FNydJ6IQZhX9wCe0gOJvHhOchrOBQolCwfCHbMI1lJuG65kH2hCp+PPPe7
	 vcIoM0tlw7q25jltKqSsLBWedMrFjjm/iBl6jk0jYyHf6X34MarJFLDD9L+hGBEogbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q1CD6Jcm01uLI/XsGbEHjkJgZoQpD7yQ/2IjdjsW4/U=;
	b=Rqlq3domDy7YzEff6FOQFztgknmuoOc6be5qTWp9T5PD6w9Fir3/oP8BHfiFlMln5L+s
	 Brv1hs+Q9cWsLU6i4LNi292o5GIizTDHBkDSS7QiDdeUY0SLXBpUQ4pjvVvHc3QuzjRuH
	 upesN32FTTKhEUOkKhOhuZF82aVuj1AafQmb3S9/WJt1Ri3Geo/pSOTot9RbVHMmEOugw
	 /rVN96R7nOJ3ka22qn1H76ctJIGGTjGr23HDQPOfDaBCivjBcT3MEVi5g7CHAi6Q5qRp1
	 60dJVp0aMjVGSmkIG+g61DTN41PpOEbPhl/zclqOVZhPSkyDThEVpQ8lHLB2Ob8Fb+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EOnKfLLA;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63900606A32D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 02:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63900606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EOnKfLLA
Received: by mail-pj2-f11.google.com with SMTP id 98e67ed59e1d1-3b468d0dbf2so647518a91.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 18:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698242; x=1797303042; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q1CD6Jcm01uLI/XsGbEHjkJgZoQpD7yQ/2IjdjsW4/U=;
        b=EOnKfLLAjpZB3JyXoM79FqeSpiTd5HJA7243jfSfdDRhGWmZzD9MR6dP8gMcFFQqbV
         6yUqinAPn0pv3GedHau6WOqSwzGFe01PoCy9RxBM4aW6Bv7xoa5U/Pdp527sM4dZr467
         r9pQhxxfFCtpMcPVkEf6e+39WaCtjmhttSPKuxlKsWkVYEXrU1Ry+ea/Ewk3trLnzqq9
         W6L60EDFQa/TEfOgEN21ySR1awIWnJ1FThOVmB67Gph44CenfJ9ld/FbLUR/AMn42O44
         T2+Ek/u0cm73D5YoDhQ4VvSAZ1csvGWjRCLKneAWM/JVFr4OfagXaNBEURuoKZ8E9wbj
         +/3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698242; x=1797303042;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q1CD6Jcm01uLI/XsGbEHjkJgZoQpD7yQ/2IjdjsW4/U=;
        b=Q6SbeOSNJnYwZaOSK/bHR07RLK0EdA6M9Inn+BP98RLQtpEV66y56WdNXuOPyJiDlb
         rjyispKIIKErWkV/O9ywj7arvIvs+oBuZroexNfeS2DTQihARXtEHWemXzBfNTC2JkdP
         sGdeKqFBSAZWgg2+aua7DNfqAYpogrYe3A0S9vjYTw1hgbZmMeyGY9XbRrF6WGVuZVWa
         Lkg/Vuo+SRAM+Fggt0bKbdIBbFcDakajT5PnhsRXbOAmcdqkNcTbS4daFbQ6VVXBi1wj
         U2K5LpzunhLwiO/qL6hDYHewLinF9VAykcZIkUnrwU83GUZDx83Mz6SyS5fKeu0w7RjZ
         I9rw==
X-Forwarded-Encrypted: i=1; AL+hErFJVrZcvoW6VIsAkG5/cPrBXH0DQajPI+m8i1Iz7UhM5snwiWSFP0f9Fr2rrDi/75/LIWAbQ8P1Mb3F@vger.kernel.org
X-Gm-Message-State: AB4q+uFx6WE1wfsavkAn4ArnZnJ+xXEpd4O5CI8oJoh2TXU/sV6mImdV
	kVUuHSlxstr342FwF3p+rdeCfURKjzhIwt1M6Jn34D6kOaYroLxwCHrA
X-Gm-Gg: AZFdTZevhfZHOl/8aSA/uI98YHRSh7LL5LmgtT+rxLnP4lUb5EsNnb22TsnQKBuYN2H
	CDij9egAydmRaZYPchtI07kW83ljOcSlbCtiYUY/B7ySsSSHxxsM+Yqjn9Zjti8EZcgrcfVVkha
	2hI7GWIElx5x/XP76/JGcHkl5I4oO1GujXZ/RinIoYONKOJV1/xb+U5XymZ3XXCtEUAC6NHYx7d
	kFiPTjCBpTDKbgmA2cxnQ0+JARgClTudVN6beEULL6RW2fGPcT3rY3Kg7XKeXQMHYXUDgYmJT79
	uCayAs+yr0UJ7B5bk2r48RJV3NjjKCivF0mX0uh+KV2dMVQTA+hNClJb+9a44LVxhQKrEZNLnLT
	j+7M/anGH60WBBwcua6Bh/czgNuEWEODEeiQjOKkAZwATxJ7Xboap5s/FlYbOeX0ucs4uCrJLal
	mCI9lxkToVdgXoIjz+jJwPlegiBkJtdqsJR6BIVPShamSmQ68Ck1une6hgn0qbcC/L917/ATgNO
	kRQYm7tHhum3P4QIG5AdDnF6slubdx1nuqSooekr1LtigxQUzzO+jdPbA8lNwr60X7R6KrXQJQ+
	05GMLEOQBGHBylq6cjJCSkgl4Mp+iTW5LsG1DHXugQ==
X-Received: by 2002:a17:90b:4c86:b0:3b3:c998:6d6e with SMTP id 98e67ed59e1d1-3b5e066eeb5mr11000903a91.37.1796698241732;
        Mon, 07 Dec 2026 18:50:41 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.50.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:50:41 -0800 (PST)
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
Subject: [PATCH v11 4/8] crash_core: replace for_each_mem_range() with for_each_mem_region()
Date: Tue,  8 Dec 2026 10:49:28 +0800
Message-ID: <20261208024932.2843062-5-chenwandun1@gmail.com>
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

for_each_mem_range() skips MEMBLOCK_NOMAP regions implicitly. Switch the
weak defaults to for_each_mem_region(), which exposes struct
memblock_region and per-region flags, and filter NOMAP regions explicitly
via the new crash_should_skip_region() helper. This prepares for a
subsequent patch to extend the skip filter.

No functional change.

Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Acked-by: Baoquan He <baoquan.he@linux.dev>
Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 kernel/crash_core.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index 43c0bb0ddc8f..394a0bbcd01e 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -283,25 +283,34 @@ static struct crash_mem *alloc_cmem(unsigned int nr_ranges)
 }
 
 #ifdef CONFIG_ARCH_KEEP_MEMBLOCK
+/* Exclude NOMAP regions from the vmcore. */
+static bool crash_should_skip_region(struct memblock_region *reg)
+{
+	return memblock_is_nomap(reg);
+}
+
 unsigned int __weak arch_get_system_nr_ranges(void)
 {
 	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* crashk_res + crashk_low_res, +CMA splits */
-	phys_addr_t start, end;
-	u64 i;
+	struct memblock_region *reg;
 
-	for_each_mem_range(i, &start, &end)
+	for_each_mem_region(reg) {
+		if (crash_should_skip_region(reg))
+			continue;
 		nr_ranges++;
+	}
 	return nr_ranges;
 }
 
 int __weak arch_crash_populate_cmem(struct crash_mem *cmem)
 {
-	phys_addr_t start, end;
-	u64 i;
+	struct memblock_region *reg;
 
-	for_each_mem_range(i, &start, &end) {
-		cmem->ranges[cmem->nr_ranges].start = start;
-		cmem->ranges[cmem->nr_ranges].end = end - 1;
+	for_each_mem_region(reg) {
+		if (crash_should_skip_region(reg))
+			continue;
+		cmem->ranges[cmem->nr_ranges].start = reg->base;
+		cmem->ranges[cmem->nr_ranges].end = reg->base + reg->size - 1;
 		cmem->nr_ranges++;
 	}
 	return 0;
-- 
2.43.0

