Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925148;
	b=Rk9iQJRapIYPSGuPxmTjmEBeyhsCsYZZFxV3Km6V4H8ry5/Z7xfCayQSmvVLjVHwQAar
	 uw3YpBzlZON/R9UfpqlW3nWZzbjPaZZZtbD2ShhLm/eBL63ZiOIjm430i7s2kxluKTKOv
	 3eYojFKADjPKXtNWnquo6MU7vVhvC60uF+DOkGIrA7LnP97q2MmtPj3empVEzzRL0uPxp
	 zLA2XmWp+4K5X0FD8M8kR3bHFYWcsjL8u1zFReL9XrHIy3KaOQelny/1jPXOga6buOl2R
	 b19dWRi9VctF2w2uz+MFRZHv7NFeSNWsi8Z/SBWUhdwYPC8acHMKzoCMjNp/V9imv2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=67hZ2DXa3XgPS+jAA+2lidRFIk+N7wdxWSZW7QN3qr0=;
	b=FZdfKZX2xyDwyxbhTBf1oEKUeodS4Q8bGUU/OFJJWkAlbXZmEoWLuYMa9mHAb2YtKnuD
	 yuDg3HoloHAePnhmtuDb9/XqeAxiiKqhzhMbBDWFv2Z3h21SL13dT78dbw08p5iahsFK7
	 ci1Qa55P+FwdPYR6Eb8NNkjHvMNECJxWLO2bv1ml2M5r8ApXua2+0JKpnuVhv/12QzTMn
	 mpX9XfS7aK00oXgYueG6ISsgVDWo3a44YWCPPfiLCylhY5bOSQGJ190TWWuKXthde0xRx
	 ondtfDTMutvHDg4Cp0b67eMC18yu71chbicwLHBIILij1xCOvCSSYVfcufHgm4SByUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NbsITBBg;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 596CE606A331
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 17:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 596CE606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NbsITBBg
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bbdd4beae6so7019175e9.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 09:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925147; x=1797529947; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=67hZ2DXa3XgPS+jAA+2lidRFIk+N7wdxWSZW7QN3qr0=;
        b=NbsITBBgXHFzNYBsWkJG5Pv2PjDfZU6D6J1koMYMH26pkelMGZXgSeMdttm5dWWWRr
         CebWHY5lbmA9YQwNFojQOdc349+BNi6lN//QGxBdILZedJrcDi3wdqkQXLmwOWp63lIq
         Z/CGBvRoTO8qb0PHzteMyql7+VGZv3fDj3VyNoIO0BEVRFqMvgvifsYNo87iNn0WtQ1B
         tZTEssfICl+z7lCuHu0qT/eFnrk4oXhD7urMj4Fjzl3EBqapj5a5uJ0U5xdHvkS959r6
         IP8LTF9P9XweJeo2hcG6vFcKEso4sqCeFhIaDMDnMWJyFhURTdqJsMui+RrIr3lXT17p
         DFPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925147; x=1797529947;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=67hZ2DXa3XgPS+jAA+2lidRFIk+N7wdxWSZW7QN3qr0=;
        b=dRcyLF1OFpA1nZoX1LwLqpzm9Ba5V5M1nWF3pcKMTATpoZU7N24cuOSn9a7aQiKCAt
         TauFECn6ppclbOjZQwsZvyVIdQnKiIB5jaXegdxT2WXNYKXoga99OMXDBXssNfg4EPee
         EG5Y9uVipc8zKbcroCwAf8x+KKoyY8XLLs38U3T/KVT93s6oQTMGxtGQi0NQn96Zxov+
         WCjJYra5h7APz0aVATClDDUzS55gNRneJBmC8Des1Ky2+77IW8akmEjvyRq7XlVSQsJI
         hc7cps2br7wi7EVY229CnsZXO06DYQTco38AKqXcvvZMxRMGwqhO164oSepSGEWxs7pF
         s+GQ==
X-Forwarded-Encrypted: i=1; AL+hErEDuhB3K29cWFyOaOsX5eTDgK13TLXtYftsiK9ceEow1zixkRBF+t69Lgg/wgGtM4VL+fsvqiOMrl1/@vger.kernel.org
X-Gm-Message-State: APuU4Z85NzxVXu4y4h0pI80/6izz5bhTqDB3mOwnwzvUmTxPlhma27pz
	2aR2QaSuqKDa6yiBobDdqIasGmFsBUYoiMCalnjuh4o7bWl/WanKjUQNsqeadEV+bszw6F6oqr1
	gNapmcgdd5aYZAYIUZcl8gw==
X-Received: from wmtf12.prod.google.com ([2002:a05:600c:8b4c:b0:4bc:1a56:a102])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:6c8f:b0:4bc:1aec:987d with SMTP id 5b1f17b1804b1-4bc27a2e318mr1394465e9.14.1796925146457;
 Thu, 10 Dec 2026 09:52:26 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:03 +0000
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
Message-ID: <20261210175209.224169-4-vdonnefort@google.com>
Subject: [PATCH v4 3/9] dma-contiguous: Expose rmem_cma_ops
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

Expose rmem_cma_ops via a kernel/dma-private header so the upcoming
lendable-dma-pool reserved-memory handler can wrap the CMA callbacks
instead of duplicating them.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 kernel/dma/contiguous.c |  4 +++-
 kernel/dma/contiguous.h | 10 ++++++++++
 2 files changed, 13 insertions(+), 1 deletion(-)
 create mode 100644 kernel/dma/contiguous.h

diff --git a/kernel/dma/contiguous.c b/kernel/dma/contiguous.c
index 90937dc7c627..22d6e54aea35 100644
--- a/kernel/dma/contiguous.c
+++ b/kernel/dma/contiguous.c
@@ -46,6 +46,8 @@
 #include <linux/cma.h>
 #include <linux/nospec.h>
 
+#include "contiguous.h"
+
 #ifdef CONFIG_CMA_SIZE_MBYTES
 #define CMA_SIZE_MBYTES CONFIG_CMA_SIZE_MBYTES
 #else
@@ -578,7 +580,7 @@ static int __init rmem_cma_setup(unsigned long node, struct reserved_mem *rmem)
 	return 0;
 }
 
-static const struct reserved_mem_ops rmem_cma_ops = {
+const struct reserved_mem_ops rmem_cma_ops = {
 	.node_validate  = rmem_cma_validate,
 	.node_fixup	= rmem_cma_fixup,
 	.node_init	= rmem_cma_setup,
diff --git a/kernel/dma/contiguous.h b/kernel/dma/contiguous.h
new file mode 100644
index 000000000000..9b1fdbfc794f
--- /dev/null
+++ b/kernel/dma/contiguous.h
@@ -0,0 +1,10 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _KERNEL_DMA_CONTIGUOUS_H
+#define _KERNEL_DMA_CONTIGUOUS_H
+
+#ifdef CONFIG_OF_RESERVED_MEM
+struct reserved_mem_ops;
+extern const struct reserved_mem_ops rmem_cma_ops;
+#endif
+
+#endif /* _KERNEL_DMA_CONTIGUOUS_H */
-- 
2.56.1.987.g2ec0ab4260-goog

