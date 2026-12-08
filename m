Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698217;
	b=JO+L3qsP4kDSsieVgc3EuaqUqE6MdQyS5CYshkSnjf9rDm4QODWEzJ0zBCpO4Y+yke0g
	 W/3FBrcKCYRDjr7j01LbZHXuWx8HYnJvSbdpjJYA029oKY1tgOAUP1w+41n1/1ijou7II
	 IP3znikwZXLJx0geFFVppBZ7tWuv+w93SoRkmeCtFIXFVC61hcTJyuIx1zOAEllkA5eHr
	 /SB51144+y0yJ7BndqBjkXxzVLhO3r4P56FxNmBEWKWPEpE6l9N7UMpdIDDtYFk0GcOB9
	 H3i5sWDMJSy7EqmZHLE+6ZB6SQWPd3KV2vLsca5/KbND/yb51hse3oaIBaJXRwhl2QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rsgagqZ48Fp56btvuhIXw4Jxwlw6ssXYkTMNzBv7coA=;
	b=JwGMvSZP/PwvQvuF6Um+BsV3UFnsm7VTnYWOdrcYn3QF4LZCdhXNL6xm2MY24PpltisY
	 k5hfmoydwJg8L6kcJrGODu2nngZKvupIO+axv/SaPoQwWAizIteG5a0EzBldW50Qk9o5Y
	 tzeEC+E68XfH68AqLUZa8QyapqiTUxPTP+gs7JAco0YVnD9Go4DDxxPPE0W06aARKwlst
	 t9LitXtyOZ9ynKLYfdatZVnfNay8PkE+5R4aRI3uSroGq6BSxZQhmC7sMFOMgwExBWku+
	 dEfJifS9GLOnZmebI/O+IAmYP2TwMsVgS2uFj1xHslI//UqboPkI+ZhSbo8I9zi3Vpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w501qXiw;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D2C606A6A8
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 02:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11D2C606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w501qXiw
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b497279c25so1652826a91.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 18:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698216; x=1797303016; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rsgagqZ48Fp56btvuhIXw4Jxwlw6ssXYkTMNzBv7coA=;
        b=w501qXiwlnFpO8OHCvjsAJbBMkbH9Tj8h7v9eUpD6lcMyQaGuoFUqrEyFJ7VrtqnYS
         vfuXiFeLLh+Gno9TeeoljBbFtg/cCIJKGk4rgYAZ5kRvK+dOiBl76cyTvx3HFLkCxqWT
         Izfsw3mwSoMc8cnEl7E4ue82UcI/GxPjRE9GN9ImzAFDmFhxjN+Uenw3ikH6EuqwxKZo
         v/WFeNn8oGY9+V3/sSyQsQoEEAvU9WsKTLBWi8lxaBzV768Pf3iWL4XBK1jeTDM+9nP4
         4rGuG1wynACWF4zpfDLv3dZOO1s4GKi2+Bcd7x62elII7Ut6Pyk5EBOh+sbhOWuRHoG+
         6BfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698216; x=1797303016;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rsgagqZ48Fp56btvuhIXw4Jxwlw6ssXYkTMNzBv7coA=;
        b=ubtLugYC/DYBAFf3e3z+b5fLKAS45KsgDoekQGsvWUsD7vBerB3qWiSaMyVT23QR5V
         Fw3xFPZSpQqzNcZHKxKUafQxq6VWuTcgOeqZQmzmp7lZ+B07Tple/p6oKo6Zevm1SK8C
         /wUHArqZRu4rc6+ja1JYlGfDYXIdUTxgDmf1cdAtVajXpNHkDJrHgTnyXwbs1Q6Cbzxd
         MQVP2nAgNnR8IklOZahY/GQXGWgaVMUMMpm1QbpUHbbeg/xmRm8XhDRlYEnOZHxd3s1E
         ebM/bNvojuL6oSDZuqn+in9XHqIuOvg9isub0mPywvio8FfhBDazKXLVRjXJj+pv1/Db
         csWg==
X-Forwarded-Encrypted: i=1; AL+hErFot34t7oXvbxU8UjulLjzxO+5WTg2Sebcd9ErCoTg4jK8DDl/MOjvPNuUfbgolJBeS8gL9+tck4qqY@vger.kernel.org
X-Gm-Message-State: AB4q+uEC/OvfqAHnT6SqClvgAfCbnc97eXzAVA2jVNG1J8NTLOUl0W0c
	tG9ZKIsFpJJeXK7npVoko0CC0+bVC/455xkCAPv22c0AZLAlAZAf91vw
X-Gm-Gg: AZFdTZe9Kr8ZCOXCoD/FKgMZX9tlsTWga8U1/KMmoVitPC8VlU7h4YfWjMkrIYm4eaa
	O8s1IMrVr9DL7oDA1KdNwUerh/TJ48H5ttoH13WVDfqgkVIb9jbiAohoXBYSkf480p4r6zdtKQd
	C8gUabA9fKLpJ7ekfoJPRqnaFWf4BEt+oyjjCe7+e7xv9l102ASriZbmxNZOojHvvoHmEskHqV3
	XN1gTjVIePSp9IoCzUei7BHOc2LkSdAAuF8kiK8u292ZPCQLYtLOpccuOjCHQcBw51ayGiRAONe
	MsPOlOXJmOkMotNqBJTQiTFT1thSfXRaQmiSi5RtmTEXcpPdqyuuq/jsvnHjooNhrVjoOalITB8
	mA+Qvr/OLZTpHsepA6NIobw8xsulfC71Vsb/3JKwombJwqD8AHmHvCAk2KbndYS2tDIkLOXJxC+
	l5sMPsvDhnLDuhbjzjGF8dPLQWPWkVwWOIv8PZ3mJnZJZvellYGB77xN9sY1/B79iHYCZUfbadZ
	pfrdfrquIgWZyWWABzLXeIjpxAxoovg13AshayEAh+6cy3yRYH08wpuyDcYUjp2CMCfP+Jfv3hv
	3OqGkhqdoNx4A4I7coImX9JVpZskuQsaDyFrDn6z3ns=
X-Received: by 2002:a17:90b:1a84:b0:3aa:6b5d:a00a with SMTP id 98e67ed59e1d1-3b5e069989bmr12086305a91.53.1796698216372;
        Mon, 07 Dec 2026 18:50:16 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.50.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:50:15 -0800 (PST)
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
Subject: [PATCH v11 2/8] crash_core: fold duplicated memblock arch hooks into the weak default
Date: Tue,  8 Dec 2026 10:49:26 +0800
Message-ID: <20261208024932.2843062-3-chenwandun1@gmail.com>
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

arm64, loongarch and riscv open-code the same memblock walk in
arch_get_system_nr_ranges() and arch_crash_populate_cmem(). Move it into
the __weak defaults in kernel/crash_core.c and delete the arch copies.

x86 is not affected as it overrides both hooks with its own
resource-tree based implementation. nr_ranges is unchanged on loongarch
too: its copy started from 2 without crashk_cma_cnt, and crashk_cma_cnt
is always 0 there since loongarch has no crashkernel CMA reservation.

No functional change.

Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Acked-by: Baoquan He <baoquan.he@linux.dev>
Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 arch/arm64/kernel/machine_kexec_file.c     | 29 ----------------------
 arch/loongarch/kernel/machine_kexec_file.c | 27 --------------------
 arch/riscv/kernel/machine_kexec_file.c     | 26 -------------------
 kernel/crash_core.c                        | 27 ++++++++++++++++++++
 4 files changed, 27 insertions(+), 82 deletions(-)

diff --git a/arch/arm64/kernel/machine_kexec_file.c b/arch/arm64/kernel/machine_kexec_file.c
index 14f453dd0946..18695f01043c 100644
--- a/arch/arm64/kernel/machine_kexec_file.c
+++ b/arch/arm64/kernel/machine_kexec_file.c
@@ -14,7 +14,6 @@
 #include <linux/kernel.h>
 #include <linux/kexec.h>
 #include <linux/libfdt.h>
-#include <linux/memblock.h>
 #include <linux/of.h>
 #include <linux/of_fdt.h>
 #include <linux/slab.h>
@@ -39,34 +38,6 @@ int arch_kimage_file_post_load_cleanup(struct kimage *image)
 	return kexec_image_post_load_cleanup_default(image);
 }
 
-#ifdef CONFIG_CRASH_DUMP
-unsigned int arch_get_system_nr_ranges(void)
-{
-	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* for exclusion of crashkernel region */
-	phys_addr_t start, end;
-	u64 i;
-
-	for_each_mem_range(i, &start, &end)
-		nr_ranges++;
-
-	return nr_ranges;
-}
-
-int arch_crash_populate_cmem(struct crash_mem *cmem)
-{
-	phys_addr_t start, end;
-	u64 i;
-
-	for_each_mem_range(i, &start, &end) {
-		cmem->ranges[cmem->nr_ranges].start = start;
-		cmem->ranges[cmem->nr_ranges].end = end - 1;
-		cmem->nr_ranges++;
-	}
-
-	return 0;
-}
-#endif
-
 /*
  * Tries to add the initrd and DTB to the image. If it is not possible to find
  * valid locations, this function will undo changes to the image and return non
diff --git a/arch/loongarch/kernel/machine_kexec_file.c b/arch/loongarch/kernel/machine_kexec_file.c
index 0fe60907b97f..bef459287683 100644
--- a/arch/loongarch/kernel/machine_kexec_file.c
+++ b/arch/loongarch/kernel/machine_kexec_file.c
@@ -13,7 +13,6 @@
 #include <linux/ioport.h>
 #include <linux/kernel.h>
 #include <linux/kexec.h>
-#include <linux/memblock.h>
 #include <linux/slab.h>
 #include <linux/string.h>
 #include <linux/types.h>
@@ -56,32 +55,6 @@ static void cmdline_add_initrd(struct kimage *image, unsigned long *cmdline_tmpl
 }
 
 #ifdef CONFIG_CRASH_DUMP
-unsigned int arch_get_system_nr_ranges(void)
-{
-	int nr_ranges = 2; /* for exclusion of crashkernel region */
-	phys_addr_t start, end;
-	uint64_t i;
-
-	for_each_mem_range(i, &start, &end)
-		nr_ranges++;
-
-	return nr_ranges;
-}
-
-int arch_crash_populate_cmem(struct crash_mem *cmem)
-{
-	phys_addr_t start, end;
-	uint64_t i;
-
-	for_each_mem_range(i, &start, &end) {
-		cmem->ranges[cmem->nr_ranges].start = start;
-		cmem->ranges[cmem->nr_ranges].end = end - 1;
-		cmem->nr_ranges++;
-	}
-
-	return 0;
-}
-
 /*
  * Add the "mem=size@start" command line parameter to command line, indicating the
  * memory region the new kernel can use to boot into.
diff --git a/arch/riscv/kernel/machine_kexec_file.c b/arch/riscv/kernel/machine_kexec_file.c
index dad7f02365d3..fdc6695e8588 100644
--- a/arch/riscv/kernel/machine_kexec_file.c
+++ b/arch/riscv/kernel/machine_kexec_file.c
@@ -37,32 +37,6 @@ int arch_kimage_file_post_load_cleanup(struct kimage *image)
 }
 
 #ifdef CONFIG_CRASH_DUMP
-unsigned int arch_get_system_nr_ranges(void)
-{
-	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* For exclusion of crashkernel region */
-	phys_addr_t start, end;
-	u64 i;
-
-	for_each_mem_range(i, &start, &end)
-		nr_ranges++;
-
-	return nr_ranges;
-}
-
-int arch_crash_populate_cmem(struct crash_mem *cmem)
-{
-	phys_addr_t start, end;
-	u64 i;
-
-	for_each_mem_range(i, &start, &end) {
-		cmem->ranges[cmem->nr_ranges].start = start;
-		cmem->ranges[cmem->nr_ranges].end = end - 1;
-		cmem->nr_ranges++;
-	}
-
-	return 0;
-}
-
 static char *setup_kdump_cmdline(struct kimage *image, char *cmdline,
 				 unsigned long cmdline_len)
 {
diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index d0bd2d0cf899..faa0f22dbb41 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -281,8 +281,35 @@ static struct crash_mem *alloc_cmem(unsigned int nr_ranges)
 	return cmem;
 }
 
+#ifdef CONFIG_ARCH_KEEP_MEMBLOCK
+unsigned int __weak arch_get_system_nr_ranges(void)
+{
+	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* crashk_res + crashk_low_res, +CMA splits */
+	phys_addr_t start, end;
+	u64 i;
+
+	for_each_mem_range(i, &start, &end)
+		nr_ranges++;
+	return nr_ranges;
+}
+
+int __weak arch_crash_populate_cmem(struct crash_mem *cmem)
+{
+	phys_addr_t start, end;
+	u64 i;
+
+	for_each_mem_range(i, &start, &end) {
+		cmem->ranges[cmem->nr_ranges].start = start;
+		cmem->ranges[cmem->nr_ranges].end = end - 1;
+		cmem->nr_ranges++;
+	}
+	return 0;
+}
+#else
 unsigned int __weak arch_get_system_nr_ranges(void) { return 0; }
 int __weak arch_crash_populate_cmem(struct crash_mem *cmem) { return -1; }
+#endif
+
 int __weak arch_crash_exclude_ranges(struct crash_mem *cmem) { return 0; }
 
 int __weak arch_crash_exclude_mem_range(struct crash_mem **mem,
-- 
2.43.0

