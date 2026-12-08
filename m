Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698269;
	b=n4ZPybxAxBkwKiTqrezOvUiFp/Vkwpbimp9Micqo5zB9uLlVzmukNRCmA4M3dBTrJjYZ
	 9ZM5ppKQ58dp2SeTcqlGOnmY9mUaTOqE0hgiFTDfclaTH87lbHWtRlgz/iEgmvVYqAbc4
	 1G/0BkS7pZ8jfU0pNJGEghJGgPH0kIVhr+pf7GSJsLcPNGN+7e0O3tzSJKWUQLucGeBRQ
	 m0zCBYoPqBYvGZK/o4loYBhcsZHB6miHybDtq96f2z2ZFBUnz3ndQZWMP1xpEJso9tqfs
	 4tPCS35za1/VQ+Ul3onMLvZSsi4xS6XVMxwNSFWkJlog0d8PUh1hrwrGByMseZSxfIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dYWYab/i6KswA9jBoR7n0gUVHNmGP1kEM/igKErB1/4=;
	b=hNwarMR+dad/Omll05NVosH5lI/vjz/NE7cJSdE9KpiSGEFzrfhMgoW1RrmQ8STQ9USu
	 u+TTyFbWRSdAn3YVOwYcYfMVlbs2ao1/TQGPiCEImJ+IvIx9t5387TZuKLTnWApJf6PDV
	 PBVYATEk/F1KdXthHyRfGk+obJQrZSizxhBRnQ3nx2aQ3yWCt6PJi2bkj4LfP007rWrRd
	 H3iUIke1p50sH+vGZf1nvqKWVgRqYn/t3TGyw5+zfA4RG8r6U6hNL9PyvnKBRWeP9zW5W
	 nxrgoX0HX2ZwgUdGIkmDxDQA7IoxOtVVYTtQxXmKpPXFb3q5H8n5cIYiiMsT/nneCxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=acJNr7TO;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4453606A330
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 02:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4453606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=acJNr7TO
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b532dd0fb2so689319a91.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 18:51:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698268; x=1797303068; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dYWYab/i6KswA9jBoR7n0gUVHNmGP1kEM/igKErB1/4=;
        b=acJNr7TO5nQhKaPsI0XtYtvtYycIH/ih6ekhyJ2YaHe/9NFTPB/noiWrovvsodHLwW
         HxMv9ik+jTkuAi3nnUTf3cOWE3QHU7DUSFsOlolVPcB0GOX+6+9ddIGZQsk0WBohhgxn
         BzPs5EhU1Zaa0zusqO4NI2XcLh3yR2WQ8r8T8tuPinRKRHAkXfSCcrfM34NxGIJPrx0Y
         3RaPsvQk09hyGD6+pvpyHMM0+4SvDoROI0uJR0Use3HtS8w3Wd8iq1MFkfuyZeKDIW+T
         WoVROkMww7LPVIvzJIQ5WjMJpFJ84FjrW6WvDI70hlnpdCo/cnAailwrblNa8AtCBEVf
         zYhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698268; x=1797303068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dYWYab/i6KswA9jBoR7n0gUVHNmGP1kEM/igKErB1/4=;
        b=mYZ+olcJJRj2DBdYNaEwjG7CguQ4LRf6CRgiDayj0a4CEpKSGiFErMaKOZZs6oFlTO
         87cgHnKBSxdfJ2n3IpMEbIQvj2cIcugkJdBziEcrRi2X7GsMjNWHduLUzH/UeaQw2ZML
         aZIQNJ/9Wjg7nLuqgJziM19LUYVJamjBx+FC0VPw5aPzgnxQj2AFzKkQ9AENjjsaR3P7
         A4kEu+IhfP//3Bh/MsEQJWKfW3VFI+eonl+NkPloO8R25EHsgfdas/8pn1kgUsu8wvUX
         hIug5vQtSTB2Q0S8GLF8S2O542e2E8i4IpzK0CnHQtLeaEiCQSlAZRyOCaRH1fjZoOXI
         2TLg==
X-Forwarded-Encrypted: i=1; AL+hErHQ38twEsUmPPkajexm5NxzhyEQyO79oHntmqAPHCvUaUNgGAd+cv7YfgJtUhbwnfyrmHJ/nNRY8B6k@vger.kernel.org
X-Gm-Message-State: AB4q+uGO1t5jYq6AxgQzGuRbUw/Ewa8/oNVt6sf88CpbZWj9vVRrp98W
	UDAPnQ4i2ucGo5SIoYKGMBMfbZ6FxCKo/jzJoYmZVvB1EINQ8F0e65fr
X-Gm-Gg: AZFdTZeRVbb+WV7VAmZiGhUaL+mRexnLQkZowWLCTjdxEKEjnmmgBHjmxzNu+ltXWQO
	VyF0Npdor3/g8kEEeIK9Rbi3o9edgu8G66aSP6m4Lw+G/IJjs2YemXYpsgElkjoeOHSw7cCx3Me
	y43dwViQTV/f/dfGVa0BaVaXDNh6/BSVcdGrSXyHoPJuJ3+qll3UhFXP/cux6DVO3zA4c9pQHUB
	YYeUk8PDX6khnX01rSL8SevCjDcmJofyFliuqLyoQdqs8RzQuJ0qIpRBB0eh1AlXepV/Z58U1x+
	P2k6a593srb9x+6eArk8lRmTEUJPiEmA3iit7OAfGxIPrK6ERrZK2CcevpRucoyFkIfG9VXKw4d
	YH0AevA3FA08eW+T44/Tj5dAmuST4Fhf8rjdOo1mHY1ejNwLslQcWrmxTetDk9w12vPtlltzRKJ
	SYG6LwM3kuq/DhaFO3KavJh9kJwdRla18KkF8gJ+NGUmDr0oqZO4+lZSKoWv1FropVC7ycXSE9y
	xfLZsw0TTtRGWPh409PowkMJ5ThFeVBjEWN2yZn8rJeKqCKF6E6STOMCGT+OvWHdMjxd/l+QnH2
	qCgzZK8mecm6pXzFViQuFkfB0ScZYOq9KHHyS5CF+A==
X-Received: by 2002:a17:90a:da83:b0:3b4:a63:d581 with SMTP id 98e67ed59e1d1-3b5e054c1d3mr10564285a91.7.1796698268356;
        Mon, 07 Dec 2026 18:51:08 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.50.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:51:07 -0800 (PST)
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
Subject: [PATCH v11 6/8] of: reserved_mem: add dumpable flag to opt-in vmcore
Date: Tue,  8 Dec 2026 10:49:30 +0800
Message-ID: <20261208024932.2843062-7-chenwandun1@gmail.com>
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

Add a 'dumpable' flag to struct reserved_mem to decide whether a
reserved area should be included in the kdump vmcore. Non-dumpable
regions are later marked MEMBLOCK_NODUMP; the filtering itself happens
in memblock, keeping the arch kdump code independent of the DT API.

Most reserved regions are owned by devices and do not contain data
useful for kernel crash analysis, so dumpable default to false.
Reusable CMA regions are different: their pages are handed back to the
buddy allocator and may contain key data for crash analysis, so set
dumpable to true in rmem_cma_setup().

Suggested-by: Rob Herring <robh@kernel.org>
Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Acked-by: Marek Szyprowski <m.szyprowski@samsung.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
---
 include/linux/of_reserved_mem.h | 1 +
 kernel/dma/contiguous.c         | 1 +
 2 files changed, 2 insertions(+)

diff --git a/include/linux/of_reserved_mem.h b/include/linux/of_reserved_mem.h
index 7a940d1815b6..caac366bcb66 100644
--- a/include/linux/of_reserved_mem.h
+++ b/include/linux/of_reserved_mem.h
@@ -15,6 +15,7 @@ struct reserved_mem {
 	phys_addr_t			base;
 	phys_addr_t			size;
 	void				*priv;
+	bool				dumpable;
 };
 
 struct reserved_mem_ops {
diff --git a/kernel/dma/contiguous.c b/kernel/dma/contiguous.c
index 865d7cd2f0e1..ff92dfb09649 100644
--- a/kernel/dma/contiguous.c
+++ b/kernel/dma/contiguous.c
@@ -555,6 +555,7 @@ static int __init rmem_cma_setup(unsigned long node, struct reserved_mem *rmem)
 		dma_contiguous_default_area = cma;
 
 	rmem->priv = cma;
+	rmem->dumpable = true;
 
 	pr_info("Reserved memory: created CMA memory pool at %pa, size %ld MiB\n",
 		&rmem->base, (unsigned long)rmem->size / SZ_1M);
-- 
2.43.0

