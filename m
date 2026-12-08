Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698230;
	b=UqyarKKIHW+cjo3SqJdJw2lVL+Az4T7KX0pCSuSi5ozRraDkSpEZFTrWqTCg6xt9Hr6n
	 Cum7AkeLDiz7Fr9VVsbMS4Pt3/EL5fM/Gmcz19g2Kxh5jQ9eCSbcswHk1kShCJQxOJP+0
	 AXf1R6CU1073H/+fEFJU4FMHGltG4wQ8rOl0gRdGUbBfgoeTEO+725FBCkHZdJMa1lR+B
	 RPofb089jGe6L4ZHrbpcRq5F/cCGnnT1KJT61ax4iwu8ZlNq31HjgHKQvoh2ecGS+ZKBo
	 WzJ/CqrIEFHHoIF+V7Lv7TBuIP6Je4Gx2oNQsgpnwcMwY0SMxw2w6ErswGlvnztC60Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m/W+fMcP6T4xFC8T1bwtRqfnvX7rUXHgJjVzS6qC9SE=;
	b=JRtE7oUviifj5g5oCXNFZV7XNnK2ZlwDn9ZfEGZVFhd5RYtS6ZVWgKmITXa83M4LiWQK
	 oCh72SL2AEmKTPsAFTj0Pqx+bcVq5gClwhFV6dxwbBmP8PCwDlG5lvmgt02Xc3bl34JLu
	 3MGh4gvHhqv6E2588BNxPdh8RLDZCrl+TLDhFxkIW/r6z++f9Jl3mYkiU/dWKVVPHGuUY
	 50ggF2zUO+4UD3S74Zgx+dU/uzoqsIkYCYeVStT0ZT73OSiKOt2ALy9ZMB47rNUSCPeuy
	 74kHjvJ08RQhDm5nuGf/s+c7deT+F/1KWNebQq4J68yW07+xH+Z7sOmioPV6H7Me6/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RIQ8YmKo;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF693606A69A
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 02:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF693606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RIQ8YmKo
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b509dc9d79so87378a91.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 18:50:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698229; x=1797303029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m/W+fMcP6T4xFC8T1bwtRqfnvX7rUXHgJjVzS6qC9SE=;
        b=RIQ8YmKo9HBoCAbt1hAS43V1D3jR0eZC4KxI6cozQWEBOO4X8ACrOVbNnVs8M3dh8R
         NIVlIb8eV+CsciYYN1mAnvWMCe1kHULQRA2awWnncB5dGXkCaXNLcz0ng+j0yJyjLtiW
         tqn3NDjwQUpTfzpKFQMC5LpYDWAAfbrqAqiPaqzs9yyXJcYtnZ0oEcUidhTq6KjK47QN
         kUCli1qYG8a0F1Inw95Jcr7YNfInpsBJIqhst4u+rI9Nc+WuY6MQKBHd0vfZQzYa0aLu
         sYWZQXQikkWIP4xLXcV50UTBKHnvv1zdJrd/nuAAQw8RFKsODxvQA9DKANtFQzxKMlA+
         PDkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698229; x=1797303029;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m/W+fMcP6T4xFC8T1bwtRqfnvX7rUXHgJjVzS6qC9SE=;
        b=LYl06XISU7W4FJ9rhuFnft+PbGOmhkIC8N0uJvlj6c1s8+tDIJSnuWTNB7sTXJNod8
         pcw6iCO0lI6tMawUDd/j0QhoKIaUTl6n+h8KEA+vqiiDtClobbJLIbbbGcJNDIRGP9AL
         0oUcVimYpbk0r3NZgbKI7bBtJ3zlCSh2hc06pqqA/JA3YkFABVnXvcFwf/ydRZz0+zqS
         hBGfpD6K8VspBfNRnmW62o3MHwVBAYpz3xAOJL3Immd8qWSSgsHZjCaNbsGJB6/3+M2D
         ULd4UxqKcHrtIW3WvXBU4O4vtgCahIH3rBBJ1dccit++gb65wydJLLZ5d4kH40XbATAs
         oh6Q==
X-Forwarded-Encrypted: i=1; AL+hErEEl9KWz1Jha9E7A5nfJ3/NkvfT1mucuZw49A3UPpWVcmTuJ1BpAI2lhusWqJ3sS2u5KUL0NfUd/bdG@vger.kernel.org
X-Gm-Message-State: AB4q+uGqE8+C4E3kZjq+jeQuuWfPrX0/CDToot9I/TGwmJoGXGvt1wQ3
	cZ1gr8I8Pn797Nvx76oQIH4POKyu2jllxpC+WlO3P67bAE73Pip+nZYK
X-Gm-Gg: AZFdTZflHvIAeYilSlYlCXDzkQK+JJHn2NBsR5zqFlI9bFcES4uYKKlp8h6jzr41EyU
	ePpTqXWz4CkyV5xOpdhrD8sWQtThItzRDrA+MQcUksiew+XchFv05TNZDcdclm4aPS365UurTgX
	1X5ZgE8hq3oShvDiEDOJf1w/MYz1IkCwm9ktB6jBYvK9M8lU8SuctFpgju5Lshx3AG2iPGK9oEc
	9cRhBgE+DS129fAqlNxC3nUJrfvtTE1sPkqCnNryBqqskdPL3YQ975j7w2ELSLzxORX1tUrc5gF
	7f+N3oO/wiHROI4d0n+LSuo2bXGcIwO1Ok/Lz7G+DVDpDkcut9BJ/hed/R/5gNrXt+mS4uYSDRL
	VdA0VrF2fkuu1fgAj9C1WeJg2Nj0Fzumvd0xGNZn49opNv7CB/tJ2zKcRsQkvWQDWtWYk5X7Wbg
	cufVStx+Qz9qUuUjTb+5lH2yNtSO30m3cx+uei2QPtBd6iZ4DMypJoPpZsGduSz2v9lzx0WZ9ZW
	aNn4XzgBz6HWPEBkCbn/Dbh3TxaAjfPGcDkjw7ck25m2z29HCZpapp4B0cMUaBpHNz8334dkV4L
	720IwFP3cfHV3LTVgVxp+BCzCi8p2m/8qf6OSZ1fhw==
X-Received: by 2002:a17:90b:57eb:b0:3aa:f4af:1e16 with SMTP id 98e67ed59e1d1-3b5e056759amr10729177a91.7.1796698229283;
        Mon, 07 Dec 2026 18:50:29 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.50.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:50:28 -0800 (PST)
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
Subject: [PATCH v11 3/8] crash_core: serialize crash header preparation against hotplug
Date: Tue,  8 Dec 2026 10:49:27 +0800
Message-ID: <20261208024932.2843062-4-chenwandun1@gmail.com>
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

crash_prepare_headers() counts memory ranges before populating the
allocated crash_mem array. The weak implementation used by ARM64,
RISC-V and LoongArch walks memblock.memory, while x86 performs the
same two-pass operation over system RAM resources. Concurrent memory
hotplug can change range source between the two walks and make the
populate pass overflow cmem->ranges.

Take device_hotplug_lock when preparing crash headers during
kexec_file_load(). The x86/riscv memory hotplug path already takes
device_hotplug_lock, so call __crash_prepare_headers() directly
to avoid recursive locking.

Sashiko reported this issue in [1].

Fixes: 3751e728cef2 ("arm64: kexec_file: add crash dump support")
Fixes: 1bcca8620a91 ("LoongArch: Add crash dump support for kexec_file")
Fixes: 8acea455fafa ("RISC-V: Support for kexec_file on panic")
Fixes: dd5f726076cc ("kexec: support for kexec on panic using new system call")
Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Link: https://sashiko.dev/#/message/20260806101002.1F84E1F000E9@smtp.kernel.org [1]
Acked-by: Baoquan He <baoquan.he@linux.dev>
Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 arch/riscv/kernel/crash.c  |  2 +-
 arch/x86/kernel/crash.c    |  2 +-
 include/linux/crash_core.h |  2 ++
 kernel/crash_core.c        | 17 +++++++++++++++--
 4 files changed, 19 insertions(+), 4 deletions(-)

diff --git a/arch/riscv/kernel/crash.c b/arch/riscv/kernel/crash.c
index fe5a4b306aae..ac8df2edf2a7 100644
--- a/arch/riscv/kernel/crash.c
+++ b/arch/riscv/kernel/crash.c
@@ -70,7 +70,7 @@ void arch_crash_handle_hotplug_event(struct kimage *image, void *arg)
 	 * Create the new elfcorehdr reflecting the changes to CPU and/or
 	 * memory resources.
 	 */
-	if (crash_prepare_headers(true, &elfbuf, &elfsz, NULL)) {
+	if (__crash_prepare_headers(true, &elfbuf, &elfsz, NULL)) {
 		pr_err("unable to create new elfcorehdr");
 		goto out;
 	}
diff --git a/arch/x86/kernel/crash.c b/arch/x86/kernel/crash.c
index e6f23933a6df..bef008a0cb22 100644
--- a/arch/x86/kernel/crash.c
+++ b/arch/x86/kernel/crash.c
@@ -465,7 +465,7 @@ void arch_crash_handle_hotplug_event(struct kimage *image, void *arg)
 	 * Create the new elfcorehdr reflecting the changes to CPU and/or
 	 * memory resources.
 	 */
-	if (crash_prepare_headers(IS_ENABLED(CONFIG_X86_64), &elfbuf, &elfsz, NULL)) {
+	if (__crash_prepare_headers(IS_ENABLED(CONFIG_X86_64), &elfbuf, &elfsz, NULL)) {
 		pr_err("unable to create new elfcorehdr");
 		goto out;
 	}
diff --git a/include/linux/crash_core.h b/include/linux/crash_core.h
index bc087124cd78..28e7a81cf263 100644
--- a/include/linux/crash_core.h
+++ b/include/linux/crash_core.h
@@ -61,6 +61,8 @@ extern int crash_prepare_elf64_headers(struct crash_mem *mem, int need_kernel_ma
 				       void **addr, unsigned long *sz);
 extern int crash_prepare_headers(int need_kernel_map, void **addr,
 				 unsigned long *sz, unsigned long *nr_mem_ranges);
+int __crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
+			    unsigned long *nr_mem_ranges);
 extern int crash_exclude_core_ranges(struct crash_mem **cmem);
 
 struct kimage;
diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index faa0f22dbb41..43c0bb0ddc8f 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -15,6 +15,7 @@
 #include <linux/memory.h>
 #include <linux/mm.h>
 #include <linux/cpuhotplug.h>
+#include <linux/device.h>
 #include <linux/memblock.h>
 #include <linux/kmemleak.h>
 #include <linux/crash_core.h>
@@ -344,8 +345,8 @@ int crash_exclude_core_ranges(struct crash_mem **cmem)
 	return 0;
 }
 
-int crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
-			  unsigned long *nr_mem_ranges)
+int __crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
+			    unsigned long *nr_mem_ranges)
 {
 	unsigned int max_nr_ranges;
 	struct crash_mem *cmem;
@@ -382,6 +383,18 @@ int crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
 	return ret;
 }
 
+int crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
+			  unsigned long *nr_mem_ranges)
+{
+	int ret;
+
+	lock_device_hotplug();
+	ret = __crash_prepare_headers(need_kernel_map, addr, sz, nr_mem_ranges);
+	unlock_device_hotplug();
+
+	return ret;
+}
+
 /**
  * crash_exclude_mem_range - exclude a mem range for existing ranges
  * @mem: mem->range contains an array of ranges sorted in ascending order
-- 
2.43.0

