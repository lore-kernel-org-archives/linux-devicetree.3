Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925151;
	b=BdoXvxb3qtl+C+6NlvtUCbJLvlFrhVz7spkpa85ASmqRPnsyzPOm4Ufol8q/GuLUwnmV
	 u5KA8tB7/Wq5VJZR+DTgJKtMyKfOIirx952mrBTzlAAZkYiZPBs9+TnVZFtzPr+sjn4L6
	 s64jr1NGQ2vbEHE8HVtkdRHkWl20pUB0JJEyQbYIBvvzK3Uxp0pb2e3m59K7S4QQBMGim
	 6yfy/RmMLmjwlxgzCkINIFbqDrdQ7Qe6qf2+7hWneiHdeun0ItIuxQmXroNN+bv1yM8HP
	 BKssTN7VVrFkIP+Js0pkkgZq3tJuhcq9vtuPNayDTZmqdBLVWtMyezgLup3AtyYSW0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=k37FiiL2B7WOO0pNXKZVVf+8ZK9hH+O18Fct7wbNRU4=;
	b=lKN4k9Sl6WWwXUlotm6AV1ugWrOcJUfFm8HAq3O9sTQB4wIMj9w+dY1HBf8lj9VESd4k
	 qGactvF5nBQ4TF2p6IWUYVviJGMBxyEaJrGSnTG/FpNlCoPW145rtdmoLAm0VfAvKzoGS
	 Q252E8U41TNwbGL9nzq6Pz96Uv5qF7muyVI/c1PtdI4zD5jLvPbdWGYsWg8pzjrDmL7Hf
	 1BqOFlyUOvGLxk5SgNvZuRPKdqA2/d5zBS6XTa+8Pa6+BioOO08J0xNINQHfTLqf2TOUy
	 Cj6niaRflnrJ3ecwlufMaqPm5SDsbhNiB1QOdfgJ3hBryU5TnZRysHcvTjIG+CyBsSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GPF1u19a;
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD4A3606A6B2
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 17:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD4A3606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GPF1u19a
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a204ac318aso365695e9.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 09:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925149; x=1797529949; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k37FiiL2B7WOO0pNXKZVVf+8ZK9hH+O18Fct7wbNRU4=;
        b=GPF1u19aAets6lnqE9SBVC6KqLg/LtWHU1xorGiGK6yKGL4oGSB7AVx/2DmPR65a9Q
         hr8K4pYW5v7+hH0GEgZKvY0JWoCQ5s7WWa/GVRw+rpZPt8s5A0t0uu4e4mYUnfvzQ+al
         t+Xmh26ZcN1/M4ooEf+DRe0Lprvp+VhfUxMTPkkc/huT8BdtfjaA1cSzF1TxZj0JVJcs
         nmED0PVz6qGyt6ZpWzohU3f74RJ/b1AhItveGzAY0wRQLZzONhZu5usKOKs6PxaiRL05
         vtFbPQL+34jAJblSLM44nG+db5rD5jLeuIBPvQa0ru3fkv0Zh2F6eY28V3XG01ZZXboG
         Ei4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925149; x=1797529949;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k37FiiL2B7WOO0pNXKZVVf+8ZK9hH+O18Fct7wbNRU4=;
        b=CqlFl2txv4L38CuGHRex2yKvqnPRkBhABBWo6OLy7BTmlmC7dPXVqT1k57EA+ilcm0
         ZGiNuGTC/ywGbT76399JDxtByWwj1AiBiLvrZJtZuHoA83qUhqdYhrPHwskz7U88HnkH
         xGjwawhW6SEch4lEfGrSIKQM7C6Bo0JbZzfoCVZK+P3VlP/hVwHql+9EpLqOlgIGbRTN
         bVrfAI2nBLtsVNHXSZPcfi402/o3f8cqfYVCEo8XzJhL2cF7x07MURqNcutjT29PgMm1
         hJdyq3ErIRbAdVy+3cMdXnKYlXzNLX0WBOuBNmbWu4k4Ws8fnPVc7lMf1fsIefkRyg8J
         ydsQ==
X-Forwarded-Encrypted: i=1; AL+hErHlk4/WyaDbe3PcW8djdtxUB9IHIxHeVjTdcB/oS7TH/FWehABcjWtVhthwJnOeW2VuuQPqR9/kO70P@vger.kernel.org
X-Gm-Message-State: APuU4Z+SWa6pP6IbHHBx6WieRsU4mLlm2U/HLfU0KI7ZwhAKC7iDTigs
	k1GUf4t6PddT/NsZkUJ3bsGdOqM91ywyMF7veV8oIOKUPNtfTtDWRJnCK30ClR8+CB9+67+T3FZ
	ILGl2siKCgtdlHGFElv6rKQ==
X-Received: from wmbh14.prod.google.com ([2002:a05:600c:a10e:b0:4bc:20fd:176e])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:a210:b0:4bc:1dce:fa57 with SMTP id 5b1f17b1804b1-4bc27a54411mr933745e9.35.1796925149066;
 Thu, 10 Dec 2026 09:52:29 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:06 +0000
In-Reply-To: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-7-vdonnefort@google.com>
Subject: [PATCH v4 6/9] arm64: Introduce direct_map_is_ptemap()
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

Regions marked with MEMBLOCK_PTEMAP are mapped at page granularity so
their direct mapping can be modified without splitting blocks at
runtime. Introduce direct_map_is_ptemap(), which walks the kernel page
tables during init to verify that every page in a range is backed by a
present non-contiguous PTE.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/include/asm/set_memory.h |  4 ++
 arch/arm64/mm/pageattr.c            | 65 +++++++++++++++++++++++++++++
 2 files changed, 69 insertions(+)

diff --git a/arch/arm64/include/asm/set_memory.h b/arch/arm64/include/asm/set_memory.h
index 0091ba12200e..a8200f9d05c3 100644
--- a/arch/arm64/include/asm/set_memory.h
+++ b/arch/arm64/include/asm/set_memory.h
@@ -3,12 +3,16 @@
 #ifndef _ASM_ARM64_SET_MEMORY_H
 #define _ASM_ARM64_SET_MEMORY_H
 
+#include <linux/init.h>
+
 #include <asm/mem_encrypt.h>
 #include <asm-generic/set_memory.h>
 
 bool can_set_direct_map(void);
 #define can_set_direct_map can_set_direct_map
 
+bool __init direct_map_is_ptemap(struct page *page, unsigned long numpages);
+
 int set_memory_valid(unsigned long addr, int numpages, int enable);
 
 int set_direct_map_invalid_noflush(struct page *page, unsigned int numpages);
diff --git a/arch/arm64/mm/pageattr.c b/arch/arm64/mm/pageattr.c
index de7bf95003ea..7e476caafd5e 100644
--- a/arch/arm64/mm/pageattr.c
+++ b/arch/arm64/mm/pageattr.c
@@ -102,6 +102,71 @@ bool can_set_direct_map(void)
 		arm64_kfence_can_set_direct_map() || is_realm_world();
 }
 
+static int __init direct_map_is_ptemap_pud_entry(pud_t *pud, unsigned long addr,
+						 unsigned long next,
+						 struct mm_walk *walk)
+{
+	if (pud_leaf(pudp_get(pud)))
+		return -EINVAL;
+
+	return 0;
+}
+
+static int __init direct_map_is_ptemap_pmd_entry(pmd_t *pmd, unsigned long addr,
+						 unsigned long next,
+						 struct mm_walk *walk)
+{
+	if (pmd_leaf(pmdp_get(pmd)))
+		return -EINVAL;
+
+	return 0;
+}
+
+static int __init direct_map_is_ptemap_pte_entry(pte_t *pte, unsigned long addr,
+						 unsigned long next,
+						 struct mm_walk *walk)
+{
+	pte_t val = __ptep_get(pte);
+
+	if (!pte_present(val) || pte_cont(val))
+		return -EINVAL;
+
+	return 0;
+}
+
+static int __init direct_map_is_ptemap_pte_hole(unsigned long addr,
+						unsigned long next, int depth,
+						struct mm_walk *walk)
+{
+	return -EINVAL;
+}
+
+static const struct mm_walk_ops direct_map_is_ptemap_ops __initconst = {
+	.pud_entry	= direct_map_is_ptemap_pud_entry,
+	.pmd_entry	= direct_map_is_ptemap_pmd_entry,
+	.pte_entry	= direct_map_is_ptemap_pte_entry,
+	.pte_hole	= direct_map_is_ptemap_pte_hole,
+};
+
+bool __init direct_map_is_ptemap(struct page *page, unsigned long numpages)
+{
+	unsigned long addr, end;
+
+	if (!pfn_valid(page_to_pfn(page)) || !numpages)
+		return false;
+
+	addr = (unsigned long)page_address(page);
+	end = addr + PAGE_SIZE * numpages;
+
+	/*
+	 * Called during boot before runtime linear-map splitting, so it is
+	 * safe to walk the page-table lockless.
+	 */
+	return !walk_kernel_page_table_range_lockless(addr, end,
+						      &direct_map_is_ptemap_ops,
+						      NULL, NULL);
+}
+
 static int update_range_prot(unsigned long start, unsigned long size,
 			     pgprot_t set_mask, pgprot_t clear_mask)
 {
-- 
2.56.1.987.g2ec0ab4260-goog

