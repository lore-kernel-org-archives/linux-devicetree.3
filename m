Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784352;
	b=I/uON0q00ajszA5HV1U+Q40xzkDXyHjeRfXbqY1VGERS2E8Ldb6B/m8UjzpqsIdj7K6U
	 QO2DjidSgR7hwejIAdrqim4sjyJ05TsMhrWLnP19pQk8ECuWqb4RZQ6Soy3EVdFKgRqPX
	 AZsdJdccXgyXLZHKmz8aVzJdzWXe6U4XgxPvGQdp7osu3Nhtoku3g0zLOY/LIjiqTw6xK
	 ycKlk/R0D8rMFW53KL2OcVNLZs5Swr/EIOiktY7E/0GQW95b1qW49oER1N5YjanY6fAxq
	 JfRdSu6jMpU61HPCCVju2REwbO0cckdHzoCV4se1G/n94KQWwEDcI0TIufpq4W7sXsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=riZXFPrKST/Ip1SegMnh1bBJXtkd4iCF0TBsuoSpEe8=;
	b=R3lk4YT7Lzb9zmgReToSByc7d8aMFIorMrbXKxkdwWkKVQ71JjZ0sl+8NkcdMq9QeP0O
	 ZnKDGGjlJzvlIRxo6X6sy3ejqWBK76wEsZSQHlD/D5jNg2LISKxH4XGxF2ZFCsoKElXGi
	 1wcRY2pxqmJuBtxUg65g3sK6f3l5trRdj5ag9qH6aGIxe7gi6oIdWBSEvzFxZKihv6Jqr
	 mjqFdXI1Q9cNz23qRzYJR2WvLoWhl/0TdcBbOJSBqy3lo5rJJH5d8B8FGBRoIzD4r9TBK
	 tglMC6AQfTHNXwka/xlCrdJHwQGOEEW+aZvxcPeeoBl3tymYaYGxmHBx4yZKpfMPvoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Qd0IC69/";
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC1EA606A334
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 02:45:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC1EA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qd0IC69/
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f020d0169eso2821805ad.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 18:45:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796784351; x=1797389151; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=riZXFPrKST/Ip1SegMnh1bBJXtkd4iCF0TBsuoSpEe8=;
        b=Qd0IC69/T8j9lAxu4nAzK45ufaLTzWsUifJ0DZgHgz/S5D+LkEoLgUFDbckAzwMW9n
         LY4w/Z+Z1jT5NkUwkvH0hdA0oGsfgDiGUBp/ftMyEbr05tkG1IdIGLQBr68gBa2X2Yo+
         MHq6bOfLK02x/77TPAL7bvAdAdCEngYJIzs8RmPtIkvTI0HCQ+EPP7drzzWmG6/bNlbx
         02iI1bG/N6ciU0h9V2gIY8Vv+Ao8SMiScLy4VFFNl51Jh8ueuADB+JHMkyMk4GHhsItk
         BXv5hj6j2IEKQwjqiMVMdrP1ZuGoMpeVQvPLmNKf7WJrz61snlPpWqvg00NH3cFshaoj
         1Grg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796784351; x=1797389151;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=riZXFPrKST/Ip1SegMnh1bBJXtkd4iCF0TBsuoSpEe8=;
        b=YBzIhlzuAu2yNNEp3M0MWcgYUe/FvD7+61F4sFDJzpYpIDWDupzx3BB4CD814fNOTT
         xaj8ekra4Oa6ncvRs1pdae9/6hfxdOMhXO56DA9bHQbaTfmKZ1jzn0YT2AbpR5fwMx+N
         51DPWK3F3YPBWdJp9D83dUaeyRkdlFMhZoDYks2usTSLS20kXKRrhno9z6JED3R2l33P
         dwqvwg+3IhTJBZJkJ6FZXOynUDBp9CJ2dXKEdKkYY6qRXGbGSLtWaL/bjlZml4wrj760
         +6tDXkXouPVJYDxTEjObMCF952TVH/rmboKmHN9fG8zW9px0DtgMDbpI/09IOEGLeZqf
         YfOg==
X-Forwarded-Encrypted: i=1; AL+hErGxrpEc5gutq7YwU4ohX/Pt+XhFuF0K9RVA7jru+epIO96PaHQIesSX8SGcJi1vfaq51uihySjZtKXm@vger.kernel.org
X-Gm-Message-State: AB4q+uFvRrJEotS+3pk18+0n3n3f90SLFnUHALIrdQcDGl+osPS1cU6K
	GAmzDQJ8eOUV+rQj+c8L00Cd8pc8pifMXItruN26VyEmN00hZUmvy0cc
X-Gm-Gg: AZFdTZeYJJMvqSZg9dP9nc+fMh7BzRMltXiZfOXEWPIB4Hq46zwJMF2lVqM0x+QnIpo
	op15PYAPFRXBXwwqGPJ/mRxaevQCcGwyam2z0kRmSl3BRVGowSBbmSfhAj+Exud2pNRcSYdZpuc
	INUQqZQ/dXlna/NXh0dyogo0IoPUzL2vhy9+0BsSoHtLYiNQGkXDj4EmF8Wmod7c10vNKXhiJza
	GO0kejWihCcODoQ5v4tXGFdVeSF34K2w70cx95mX1R5sA9HV+Nmw5POut0Nvmkugh44i7j6OfnK
	9blR70X88tmWn7Ksyk4A8tYu4S06YkTKfP+v/MZHpCJsJGCx/+waKVMgsyxC9KoAWOmquARklaG
	WFoZ/360lcHh/VhYU38AUPfxzwIF0WS5HLVRn2/xZ7a9rGE73kRkQniN81h+8zPeYbtrlTwn9Kx
	crv6RwzLtDvHw+VsjCkT/KiAHMAtmAogfSlPOHQs2TQnFMVNx06fZylNe4ir4snxy+YDAtFPf67
	sliqSUWNEDP21iP1DIbxosRWxUS2P+Ak/uxdhxkehLiGohpzTPOYb2leitltkrBUnwLJ3+mM1BM
	it69SEC+MenvIT1IRuY/qpuBwIOzgFv59gOJX4+TScpcvjK4QDXqMIY5QtVs95S90bXxphMJX7i
	8793P
X-Received: by 2002:a17:903:476f:b0:2ef:e946:cdc with SMTP id d9443c01a7336-2f42c56cf0amr14313265ad.56.1796784350946;
        Tue, 08 Dec 2026 18:45:50 -0800 (PST)
Received: from drobotics-thinkpad-t14p-gen-1.. ([183.243.208.134])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5c64sm5508345ad.29.2026.12.08.18.45.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:45:49 -0800 (PST)
From: Baineng Shou <shoubaineng@gmail.com>
To: vkoul@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: Eugeniy.Paltsev@synopsys.com,
	Frank.Li@kernel.org,
	dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baineng Shou <shoubaineng@gmail.com>
Subject: [PATCH v2 1/2] dt-bindings: dma: snps,dw-axi-dmac: add snps,axi-max-outstanding-requests
Date: Wed,  9 Dec 2026 10:45:34 +0800
Message-Id: <20261209024535.1817372-2-shoubaineng@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209024535.1817372-1-shoubaineng@gmail.com>
References: <20261209024535.1817372-1-shoubaineng@gmail.com>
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

Add the snps,axi-max-outstanding-requests property (1..16) controlling
the CHx_CFG SRC/DST_OSR_LMT fields for memory-to-memory transfers.

The generic "snps,axi-dma-1.01a" compatible is shared by several SoCs
whose integrations differ (DMAX_MSTIF(i)_OSR_LMT delivery options, the
interconnect and DRAM controller behind the manager ports), so the safe
and optimal limit varies between instances of the same compatible and
cannot be hard-coded per compatible. This mirrors the existing
snps,axi-max-burst-len property, which is the same class of integration
parameter.

Signed-off-by: Baineng Shou <shoubaineng@gmail.com>
---
 .../devicetree/bindings/dma/snps,dw-axi-dmac.yaml     | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml b/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml
index bfd6d67a98e6..2bfe7f3041d3 100644
--- a/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml
+++ b/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml
@@ -134,6 +134,16 @@ properties:
     minimum: 1
     maximum: 256
 
+  snps,axi-max-outstanding-requests:
+    description:
+      Maximum number of outstanding AXI read requests and write requests per
+      channel for memory-to-memory transfers. The same limit applies to both
+      directions and all channels. Peripheral transfers retain a limit of one.
+    $ref: /schemas/types.yaml#/definitions/uint32
+    minimum: 1
+    maximum: 16
+    default: 1
+
 required:
   - compatible
   - reg
@@ -187,4 +197,5 @@ examples:
         snps,block-size = <4096 4096 4096 4096>;
         snps,priority = <0 1 2 3>;
         snps,axi-max-burst-len = <16>;
+        snps,axi-max-outstanding-requests = <8>;
     };
-- 
2.34.1

