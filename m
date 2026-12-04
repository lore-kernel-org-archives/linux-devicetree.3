Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380094;
	b=V+MiOcyYQTUIE9+/pRlq5vrY8qDmzcM9ycw0cNCxF9kikVrGNWRO1LTyq5jDR4UqYdzs
	 YoVNALx3Mtv03H52tqj/zMmFSMRojKDUEqPot4kwsP2sBAXx7U4HoHIciLq39Zh5dh5G4
	 xhj7z4V3//t5ljVVstt+3GHPqGhOpA+Wa6vRFBwvuHATXxHsAYqBvbIgB5zFMTh97o574
	 ESlr6iETVGZqcmIpHW5CSmUKhVFUeOKUOPCA2OaGzgLa4ObaGd1xKWQLQMbTUvdsXkZeZ
	 mzeHUWd2MEYd3zs35dYoY7hh0i6/pHvvOPSexrbDLvBhrKbixs7VDu88vq20enGwaWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8apjcZrpVedWEgri0n5GQ/ZGDc2Fogfxg0WjOYjJxCk=;
	b=r1bRwT3UiDn7dWbyJadFzpVjhc0Lap8QQ0RXWPVrH1h+TRAWqSXPDHo9YBvZkTfterkR
	 TeQnBarQHZnDUdFB4jvOTsQDLypHT5rifPIAaMdkfvB5bST5+2FXxh9AzF02bacy6/h7H
	 MlXU4kog/dZIOVfOnpaz3mJJE81lkIdr86p2mszypZAXQxSVsQHYZdFRiIKfKC4Ti4KSd
	 MAgEiON8RY3fHGvTiP3cbylZSB0DvF2pIC9ej1Yuk5F/OTdVQCJsK5cQs4TBFeJt4xO95
	 /jH1QX/wpxr5bujcO8ZArIdxxfW+Xi8/tqb8NA2Z/hViJN0CN0u4pAzAc8l3J2iK76g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vIJTJAMj;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41806606A32C
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 10:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41806606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vIJTJAMj
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so6535645e9.2
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 02:28:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380093; x=1796984893; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8apjcZrpVedWEgri0n5GQ/ZGDc2Fogfxg0WjOYjJxCk=;
        b=vIJTJAMjwoiMx+k0UAkdslT3UpMdITIbGySJ+yEAuIVpFSkxrY4LNZl/rFakCO1fQJ
         wYpHmxTrnvIro41EcjYTfQbpVAUwOgwALUW+wCnjz0tMxtJu4vwCt8TYYHitot3C6ZVV
         edKJaKbAqv4GS21pg4T/CR61fDcWmZ5i1FItkgA+2i5qaolUZC0yJAXWnVirHHrqtaxS
         PqQAwudUEymIJIjNaKpF8fwLvaTSK9EluwhMmX01j4wEz6NdX3B77TC3aTaW+x0V90Pj
         nCGiFwd6RMpux43YldaQmMF6J6SGgdNSFhsCU9h/DU7onKzdlSIzfPBG0ZVP7P+dmLP/
         PP9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380093; x=1796984893;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8apjcZrpVedWEgri0n5GQ/ZGDc2Fogfxg0WjOYjJxCk=;
        b=rwrfX6ofEMjMT7HQop90NQXQFlI5y/68PrzjX7CUPFT7LUIduOYHCxKTgGCIx4hNKd
         UUyN1jLc/i1AgMo2fQ4eFHMt2R4ieHwnA0PCN98X7fzs9e3tL1QmQmiLXPOhpuO39ZO/
         G7Ocnvz79g60D+JNkW0JofX0pD6Je1teuVLcbAE77Cb/dOEL2vM4T/UK3ZkG0w0SvubK
         30yFdAhxbkdcWV7zT/J37Nb4MfRNP7gaHKmKy2sGnir4YSl+adhxxulbccn+NHSPU/5a
         l62mtQ+Ecp6T5IEtgXgAwhFn7sKoPbZjZLUhy/Zj0WjRtCBLQJ5shw4pl7a+5Of4PnMz
         uCSA==
X-Forwarded-Encrypted: i=1; AL+hErHMFYdgfOKKTsc3eesx/dUuPrR5Y2OaEZ7E81YtLLc81GMf1/ey2Y9dFdf7Mrh/8Wp8xQmjGDE+c76M@vger.kernel.org
X-Gm-Message-State: APuU4Z86u24qJG5prA0riLDdMpOd9ykHfWql+QejeoRzxnkZ3OskTB7+
	l0znFRSxmaa1cs6zG5UBpdAag/DWZig6pP5NCJaTBsY2bMja0/MxSlg=
X-Gm-Gg: AZFdTZdkU4iipsYPn1eHjaQmgDxkO9A/v2uQUa/6/7Pd9tFG0yKPlYP4Zz9W4Clwwxy
	8HfSJjtz/4ybq/XJSFIzpSL8LovB6o1mSQJEVCuSQL6OUw+myBmFh0bZSs+SIughCvc5s5WtDjG
	3G3oCs2U5BAc2uMU/Zwc1rnNVOrGfYnfjlWaO4y4GnJd/IbcbhP1s7Gs51oqr3hU4rxKWFJTKro
	DwiW6BeHvmR3FwxBB3t/X/L6PLejxbi+JLG4S7WX7uhTSkLyEoa8o/LkkiBKCdnxMZLdjlX7nVg
	nyyFcxzyYmGbvIeZsXfUEPPRwpvWA3dlQ3uRlGwYtyQAIUaDkK0RHkOB4ehBq5fRuAIWeh3Npsu
	WTUzGrFCkStYgtcgfhAHiBaxtMA52Sj4OGM2CmwGFRsrDYgtmdqmP67DwdlMMTK2fYMxGTdP9NU
	RFOX89eNt6AiREF6fS9nRGcp0x0zlY4Kuw0EMaRrC7EZATsPFLdDYQ//xRhbfCoGuSyyaJZ00+0
	aCPMq0hP8VlAWkFJ2Sne1yxf2Klef13MP39meeWMcS3VlxWC7tLe5Qbl6Yvz/Q183KvEYEZ4yMf
	UIpXB95t8AIRs0OK0P+ulL3KABSYy0IKb3UexshcuzQtETj1I/WTQnuANcnBrasZ+7FuDsPWlxz
	krOxeeaE9cdy5igBB
X-Received: by 2002:a05:600c:3b04:b0:4bb:6118:4c9a with SMTP id 5b1f17b1804b1-4bbeb8cf058mr27122725e9.30.1796380092769;
        Fri, 04 Dec 2026 02:28:12 -0800 (PST)
Received: from localhost.localdomain ([151.57.87.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm157625515e9.14.2026.12.04.02.28.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 02:28:12 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Sandy Huang <hjc@rock-chips.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: Damon Ding <damon.ding@rock-chips.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	iommu@lists.linux.dev,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [RFC PATCH v2 2/3] dt-bindings: display: vop2: Allow memory-region
Date: Fri,  4 Dec 2026 11:27:52 +0100
Message-ID: <20261204102757.47697-3-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204102757.47697-1-pavone.lawyer@gmail.com>
References: <20261204102757.47697-1-pavone.lawyer@gmail.com>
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

A bootloader that shows a splash screen can leave a VOP2 window
scanning out of its own framebuffer when it starts the kernel.
Describing that buffer as a reserved-memory node with
"iommu-addresses", and pointing the VOP2 at it with "memory-region", is
the generic way to have it mapped 1:1 behind the IOMMU, so that the
scanout keeps working while the kernel takes the display over.

The binding sets additionalProperties to false, so allow the property.
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 .../devicetree/bindings/display/rockchip/rockchip-vop2.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
index 93da1fb9adc47..be75c5ee7042e 100644
--- a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
+++ b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
@@ -120,6 +120,12 @@ properties:
   iommus:
     maxItems: 1
 
+  memory-region:
+    maxItems: 1
+    description:
+      Phandle to a node describing a reserved framebuffer memory region.
+      For example, the splash memory region set up by the bootloader.
+
   power-domains:
     maxItems: 1
 
-- 
2.54.0

