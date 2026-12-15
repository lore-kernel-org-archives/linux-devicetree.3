Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331428;
	b=VHLYE0Jr7FN5j1Y6x95IGzK8zI5CG5oftDMI6LpyMIllDvwuzP7XHcAVRPelbYkBgJP+
	 sHpwgEq8H4qP8dSVdjQP3u6JKUGb9VKS3HzTBPSDa+e7mdk7CXLs+wSJZ0Ok5GP1vNY/N
	 e98UpupBJ1+06hyZVhOGGswTI1Yj/rOTjc2wOej3k1Km1el1zLCAVV0VYBsrmSVi56CJX
	 aSGbQBpxxTNo3WDV9dIe2PI1CQyt5l5VNWqKQz2CDMlTr2haKx4ZSXKkUVNGAvs4fUXz9
	 6q5/MED4cO7qp3uaYlGhLpvF5Em6VWjPJZxk6/BJ9eNnYuu38Xg5C8uWG5QAd5UrgyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VQDd4jdSzkblMcyuHYMzhd00S2byRVn1+ktUjOx9XFE=;
	b=vehZXkJK4/IHIn9wfDuCGge+IANhrb/Ogp8kiaiToKA7s7rdLJIav/kUWvwUDVHTkQkm
	 DjkOJpn/Rx03piqJi+P0mI++uJdsK1JdD/IrgNFqSEVL4dh580zg0uC7ye9+8OTL46FT9
	 M1IKg4o+gcrzYi03AYgrPNcE5+vy5vgh1j9I5azGDY6R+mp9S0BwYnDIXBIiC1Qg6EPZm
	 3zWv9LNemZq8N1eMW6CvQGGgS0u979N+DuwFHvQCWai2hWBFO7LrXnup/vxVdHjfB6xY6
	 GssvbKMuUAjSB8n495jlRsTM0GOU76rRZFpeLIx+9rSFGO+ldFADQWF479QY28T7bOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HSqCE0N3;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A1460A262A
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33A1460A262A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HSqCE0N3
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-491971ac844so446412f8f.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:43:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331424; x=1797936224; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VQDd4jdSzkblMcyuHYMzhd00S2byRVn1+ktUjOx9XFE=;
        b=HSqCE0N3eBsfhKjx/G2/eQc0cqLL2G3mq4wWX0YCC/2AzizGHVWW2eqvUbBXn3orDg
         JY83DyaIHJ9sIkwRSH4mQbR8kf7UolgVCp6M5Mj6OmRznNz4v/ThZqhOhn656/EQKVzP
         eCujZFmyML1DoZG5v4p16HPyUD9unTnjM/L7sTRdFk6jW58hh4NHUyE0TG24LPnxKxga
         BE2d0eTM66eWV2S0y9wzxO1gV+UV+wz/GqXy8g46eYRqAat4EUjXJLjzE1o2lZYy6N5j
         usK/J/ZUZW7rc/Zuwo+NnMvZ12zciUpCSP7TjYlhvSFP6A/zoZVxDyNSZezy7qQkRSfH
         egLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331424; x=1797936224;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VQDd4jdSzkblMcyuHYMzhd00S2byRVn1+ktUjOx9XFE=;
        b=ib9BqlbvEqtmVgAfRbJhjxjVesWXOTDueltSVPjlYf/o8UwFDCi4iux4pC3Btwqkni
         kT+HKO5UcUCKJyLRJAoHXTXXeUVG4A4sN1mNXkWYAN/ivVzCLk63W9nd26yFbxZHXrot
         Akvlg4butM2M24qrS9KnHxMV4sZr4MOncHEU8Ke6oCPsmxeNnfQs2NCFnTDgLv0NjtFv
         6UNEaoH8rLvrNIP0VXbzjVjYh18h/R7ugNiGoOOvlmGbbtwNc2Ud9yB+Zlo5PNKCYcSw
         rvicMRYLbMuMnxZScVm/kN0/aulBI/Af5uChQN+rSjQ2KY7eSe8n/+sHowccQH0g+fm/
         kN8A==
X-Forwarded-Encrypted: i=1; AL+hErEJ/5caUE4jRN8d7A3NM9dCQDVOh//Xbq9O6uRy8AHDitca3bvD7eNxgQ2KQQ0LTybqv4k8EdOpYp5X@vger.kernel.org
X-Gm-Message-State: AB4q+uGI4baZA8BLKwjwpJlifeYmiOF4aBmSJa5FAwWobIijOJaNICBJ
	X4pBr5zfm5w7xrJO3NTirS58zb7jF1h4dM/1JxuFmXEO7nTKzrkXc0fM
X-Gm-Gg: AZFdTZfPrxmWvyYfe0t1heKFOsr6QY+UVP4owX2ELUR+A6urrvKavO2bZDrJyXyFLzd
	J/11guPbRpL0ETTZmxP/qbzKDOCwXaTaWc1XR4ZpRusMR9gsCtuVrCuSDpsmk6tL9OYvQucAAxr
	oVUAb0R+1lvxC3a3aPfOu6jZaULs+2op8v6M0iM5X9XyuotnhljQ+y/Woaub4NKAeTVj5imOkDt
	gilhsV6KkceXflp93C3Y9Nu0C3EZyPiBF3sBmfMgQAzx415itCDagUCXRS9O3pbx5H80DaBgw5y
	G3HO/sK2R9gIgy1fjQ5OsgttahqXA2GYs/YbYcEwvjQ/ulRZdpQGUkUgj1s4Pjddc9XRIN9Scqt
	5EuBeq4SCN/jklbxyT8qHPHj49QQy2itgAdhSbwHKSnvRvL60b3mtSKaikD3jsG/1VQoziBmUag
	tBLs7JmH1ekBqBGlK5sY8OanKyBlSTs0/AGffa7HfpNrjRuBlyOlzqPhFEChGOYD2KpBL7hzBG5
	UyFrNG9yqhrV9kWyrNq18FPuLIaUuW44BQht7gqzFCt7Ms3u2SRaxm/pcezwmuTvSFXtIsNypEx
	59GE9A/+ZjlS5hxrJiN5jKDl+UITnq5b5zX8IzCSGLqEsAIM61jKJ849rR/J7xexH6gt8s9qB0U
	=
X-Received: by 2002:a05:6000:490d:b0:48e:870:7791 with SMTP id ffacd0b85a97d-4e55a212aadmr17942163f8f.26.1797331424413;
        Tue, 15 Dec 2026 02:43:44 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:43 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 14/15] iommu: rockchip: Use a 32-bit DMA mask for RK3568 v2 IOMMUs
Date: Tue, 15 Dec 2026 11:43:31 +0100
Message-Id: <20261215104332.1959585-15-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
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

From: Midgy BALON <midgy971@gmail.com>

The RK3568 MMU page walkers are 32-bit AXI masters. With the generic
v2 ops (40-bit DMA mask, no GFP_DMA32) the page table is allocated
above 4 GiB on boards with more than 4 GiB of RAM and the walker cannot
fetch the DTE, so the first translation faults (BUS_ERROR). Select
32-bit ops on RK3568 machines; RK3576/RK3588 keep the 40-bit v2 ops.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b1..c967d4b64 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -1214,6 +1214,9 @@ static const struct iommu_ops rk_iommu_ops = {
 	}
 };
 
+static struct rk_iommu_ops iommu_data_ops_v2;
+static struct rk_iommu_ops iommu_data_ops_v2_rk3568;
+
 static int rk_iommu_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -1233,6 +1236,13 @@ static int rk_iommu_probe(struct platform_device *pdev)
 	iommu->num_mmu = 0;
 
 	iommu->rk_ops = of_device_get_match_data(dev);
+
+	/* The RK3568's MMU page walkers are 32-bit; keep their page tables
+	 * below 4 GiB so the walker can fetch the DTE on >4 GiB boards. */
+	if (iommu->rk_ops == &iommu_data_ops_v2 &&
+	    of_machine_is_compatible("rockchip,rk3568"))
+		iommu->rk_ops = &iommu_data_ops_v2_rk3568;
+
 	if (!iommu->rk_ops)
 		return -ENOENT;
 
@@ -1370,6 +1380,21 @@ static struct rk_iommu_ops iommu_data_ops_v2 = {
 	.gfp_flags = 0,
 };
 
+/*
+ * RK3568 variant: the MMU page walkers are 32-bit AXI masters, so the
+ * page table itself must live below 4 GiB.  On boards with more than
+ * 4 GiB of RAM the generic v2 ops allocate the DTE above 4 GiB and the
+ * walker cannot fetch it, so the first translation faults (BUS_ERROR at
+ * the faulting IOVA).
+ */
+static struct rk_iommu_ops iommu_data_ops_v2_rk3568 = {
+	.pt_address = &rk_dte_pt_address_v2,
+	.mk_dtentries = &rk_mk_dte_v2,
+	.mk_ptentries = &rk_mk_pte_v2,
+	.dma_bit_mask = DMA_BIT_MASK(32),
+	.gfp_flags = GFP_DMA32,
+};
+
 static const struct of_device_id rk_iommu_dt_ids[] = {
 	{	.compatible = "rockchip,iommu",
 		.data = &iommu_data_ops_v1,
-- 
2.39.5

