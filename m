Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925154;
	b=JXoZ3iXbcE6/yxMq3/MREYv0LqPd6E4GLVQbhhl8ntceOCv1WIjrsRgngj0yJnfCoel7
	 c0nUVChBFbKTzklX2DfAthcBg/P8QMW8xnU/r0jWUbKonPtNpUBWdAAOKnVYNSfc4pUpx
	 /yTYAH7a4M7T1R8vHGKBA6DzJV7Ekk5XD5dn/Z7fiiQHBzQpYtc5En4wIgciExwatHBMo
	 R5AmNJAjO80zTD/ltNruLrWSkp1LkawrbLTo4nbZgs9PjSRLu3CAijt8qs0AlbgK1iR1g
	 lsA4hsQC0Y1QaT2OauVJx+cKxWjD07H/w9AIzmEUrHFRwb9EpQol+T3KEhDKOO/CcoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=xjYepXU+v40CFKAepEdHt90wF9M/ghCtPUlWN1EpcEQ=;
	b=QuTslpZd/svQGF0IbBlKSFXfFf0hm2uPYCNpm0AEF8LVfl/YuEYm+UvBNy0sW8qPBmLM
	 WiOE9Td6ZzFY038avA4/jrKj5ijRiWEUr/2+bd+G0kNTHM0K6cpyGw8A/irvZuzPUGT78
	 5+oSk9xpLXy26opriv+v0Q0vqkyS1ZGDyr/hqU+RfMj+KmF/rHgPaK6UVrblARxzxgErS
	 KTMrPLgLn1gODOIU9Vom11ekfeCF4TvrGGGkXC5IGg/2fYtUcaw4bkv1kVcMNaOAkohPD
	 o4hpQcHbwzZzySfmnB/XpjE9C+EHJ7Hx3l7MzUChWziqclpLvXHFvEStIOKycTYqK5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CDym69jU;
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC17960A262B
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 17:52:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC17960A262B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CDym69jU
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bb69d84053so858265e9.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 09:52:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925152; x=1797529952; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xjYepXU+v40CFKAepEdHt90wF9M/ghCtPUlWN1EpcEQ=;
        b=CDym69jUlx/QZ3DFSB3rYYOic3X0ap1pmIwRsg/9JMstys2R+7eT6QUNb4o9r0ns1p
         lTllkEVTZrh7CUSD8KIEkB9kPFskWkGdOg/5WvaasECYBNZZxxBkeh1VbIjat21d8El0
         +v8V6omaJG+X1rRbT7NXBFv805biGPi0fK4HLFfm7wdVShiBONHhSVLEGiVuyslq85P7
         kcPcykTF47WeZy6dD8dj7Mfq9ss3lH0qTEi5vd6Xs08g26Dy050c/BHBZrNJpYulfxZE
         ynQpHyPX5P2eTm7r9TZ5u9pAO3yE0QqMLBglUDsyHVF2xLcrZLiWmxwGlyrlxYHgH/JG
         2Bpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925152; x=1797529952;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xjYepXU+v40CFKAepEdHt90wF9M/ghCtPUlWN1EpcEQ=;
        b=QVO7haoma13LuhVbkx70eSy9L6TnhomkDQKKSt2jQljFuHq9tgSfOKrEExMbc/YahD
         A2j2GplzgYzo7S5pm+b/7+29G1hfi+q7q+eT1q/c88gBvpMwUNlOJO8LFCXQcuFNSZFe
         FHjEt22MNLO4ohpIkRa1uCEcveFOpxezt2f98uu13yWnQeFEu5mB/7F1B94eqf7P8oye
         ViXq6mCdS72O9gz0iViwM9tn/Bc8O89gRm9xIWwhKHRQ/eJr5P+cnJ2EqT1dXS2trkbv
         Hxq2rbz3GIKsAPQk6AFyDHokGurDmyg8m59FdQrdi9qce15rB+LvOXAdgPeyYsWPrOpN
         iZFw==
X-Forwarded-Encrypted: i=1; AL+hErFgj5dRvTgrqVch1CJYc4kjtMJK4pN6nwSCbhE4eqz9WE6zKfg5G8yXwxqbP5kGSfFo8hOpdKuTLCE4@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZqkPf/QX+KdAPssUPED+oPIgscTsqElbSVsqtgYu/N7iKDUTZ
	hmzXePex/Dqgfa2o0KQyTTgPNhfcJQRfBD1ViF67+wGMdJG27+g9LrY35vQnjuIK/YOUuA+iHyC
	OWpGqdEeyd2URo2VUo1Vw2w==
X-Received: from wrop11.prod.google.com ([2002:adf:f20b:0:b0:4b7:c81b:b8e8])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:474e:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bc27a1ffb6mr1907255e9.19.1796925152026;
 Thu, 10 Dec 2026 09:52:32 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:09 +0000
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
Message-ID: <20261210175209.224169-10-vdonnefort@google.com>
Subject: [PATCH v4 9/9] optee: Unmap dynamic protected memory from direct map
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

When memory is lent to secure world, fatal CPU speculative reads can
still occur while it retains a cacheable mapping. Use zap_direct_map()
and restore_direct_map() to unmap pages before lending and restore them
upon reclaim.

If the architecture cannot modify the direct map globally, a
lendable-dma-pool reserved-memory node can be used to back those
allocations.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 drivers/tee/optee/protmem.c | 55 +++++++++++++++++++++++++++++--------
 1 file changed, 44 insertions(+), 11 deletions(-)

diff --git a/drivers/tee/optee/protmem.c b/drivers/tee/optee/protmem.c
index bf2c678108df..b6f698e25421 100644
--- a/drivers/tee/optee/protmem.c
+++ b/drivers/tee/optee/protmem.c
@@ -6,6 +6,7 @@
 
 #include <linux/errno.h>
 #include <linux/genalloc.h>
+#include <linux/set_memory.h>
 #include <linux/slab.h>
 #include <linux/string.h>
 #include <linux/tee_core.h>
@@ -21,6 +22,7 @@ struct optee_protmem_dyn_pool {
 	u_int mem_attr_count;
 	refcount_t refcount;
 	u32 use_case;
+	bool unmapped;
 	struct tee_shm *protmem;
 	/* Protects when initializing and tearing down this struct */
 	struct mutex mutex;
@@ -32,6 +34,33 @@ to_protmem_dyn_pool(struct tee_protmem_pool *pool)
 	return container_of(pool, struct optee_protmem_dyn_pool, pool);
 }
 
+static int zap_direct_map_dyn_protmem(struct optee_protmem_dyn_pool *rp)
+{
+	int ret;
+
+	ret = zap_direct_map(phys_to_page(rp->protmem->paddr),
+			     rp->protmem->size >> PAGE_SHIFT);
+	if (ret && ret != -ENODEV)
+		return ret;
+
+	rp->unmapped = !ret;
+
+	return 0;
+}
+
+static void restore_direct_map_dyn_protmem(struct optee_protmem_dyn_pool *rp)
+{
+	if (WARN_ON(!rp->protmem))
+		return;
+
+	if (!rp->unmapped)
+		return;
+
+	restore_direct_map(phys_to_page(rp->protmem->paddr),
+			   rp->protmem->size >> PAGE_SHIFT);
+	rp->unmapped = false;
+}
+
 static int init_dyn_protmem(struct optee_protmem_dyn_pool *rp)
 {
 	int rc;
@@ -42,19 +71,15 @@ static int init_dyn_protmem(struct optee_protmem_dyn_pool *rp)
 		goto err_null_protmem;
 	}
 
-	/*
-	 * TODO unmap the memory range since the physical memory will
-	 * become inaccesible after the lend_protmem() call.
-	 *
-	 * If the platform supports a hypervisor at EL2, it will unmap the
-	 * intermediate physical memory for us and stop cache pre-fetch of
-	 * the memory.
-	 */
+	rc = zap_direct_map_dyn_protmem(rp);
+	if (rc)
+		goto err_put_shm;
+
 	rc = rp->optee->ops->lend_protmem(rp->optee, rp->protmem,
 					  rp->mem_attrs,
 					  rp->mem_attr_count, rp->use_case);
 	if (rc)
-		goto err_put_shm;
+		goto err_restore_direct_map;
 	rp->protmem->flags |= TEE_SHM_DYNAMIC;
 
 	rp->gen_pool = gen_pool_create(PAGE_SHIFT, -1);
@@ -75,7 +100,12 @@ static int init_dyn_protmem(struct optee_protmem_dyn_pool *rp)
 	gen_pool_destroy(rp->gen_pool);
 	rp->gen_pool = NULL;
 err_reclaim:
-	rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem);
+	if (rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem)) {
+		rp->unmapped = false;
+		goto err_put_shm;
+	}
+err_restore_direct_map:
+	restore_direct_map_dyn_protmem(rp);
 err_put_shm:
 	tee_shm_put(rp->protmem);
 err_null_protmem:
@@ -111,7 +141,10 @@ static void release_dyn_protmem(struct optee_protmem_dyn_pool *rp)
 	gen_pool_destroy(rp->gen_pool);
 	rp->gen_pool = NULL;
 
-	rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem);
+	if (!rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem))
+		restore_direct_map_dyn_protmem(rp);
+	else
+		rp->unmapped = false;
 	rp->protmem->flags &= ~TEE_SHM_DYNAMIC;
 
 	WARN(refcount_read(&rp->protmem->refcount) != 1, "Unexpected refcount");
-- 
2.56.1.987.g2ec0ab4260-goog

