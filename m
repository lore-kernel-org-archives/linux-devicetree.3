Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466672;
	b=ULcUgs8XvK34W+It5FgU0wCgVDUrMrrUPqhD3yG1hIZLlY7s2V0fJZ5Bo9snsiOj9Emr
	 AT/+IzKJ6qqhVysqDewdBeG8+15yZmoVUC6D6KPAdcemSB5CDwsIxfNeZPRJpNErK3fnX
	 5rQsdym/2mRWs9T2JpFO06HmgYsgzynKL+cS7s58WMaH46/QakdV/yXaTm/24BL+V+fiB
	 OTtgeyxJ8CZqXrN1hxPnVh4aeHdiSTs2crs05T0irNkdCuA+VGIdMnbV5ecPtfJl+/mQO
	 6zstzStxEkDS+lRA2FazAIPZfQJglrCicJ5XX41jxdNuftZt+4y5Z7lIEQArSHhg8gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vAEE95hut1QPKAMuBump/Jle8gF6xFgnz9MIPSQSC1Q=;
	b=EdQ9uvjTGoUYjvUGLRL6BH9Sjj+8EgONxp/OqA7bsyI+gpBvmkdLPIGfElZS4wKs7lU2
	 1eKk/uAzCvkugudcAR3p6kQUNVfI2qVFcEkgcbjmRcHAClTOJIhRmwcxZoPMyq7b3cNf0
	 TGQvLlW7vNd5cYG2fJ1n3giuGIaglMezqEdYqp25FcwTfvw85e5FcSkGUPMlZNTP/G5rU
	 bQwC4ifHX4jzm6AraIWZOT2XSbrdoLQdz9jsHdFans0PJZe4epMGtyrgpZyKoudJf8RIY
	 jC3dQneJGgnYtoqlsewC3c3ZW6KNjU+ntCQgEAhSfRQ+UguTe9KqyT0ckJGvIF9xTgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DRuhp1y8;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B22C60A3813
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:17:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B22C60A3813
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DRuhp1y8
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4e8cea62795so58069f8f.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:17:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466671; x=1798071471; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vAEE95hut1QPKAMuBump/Jle8gF6xFgnz9MIPSQSC1Q=;
        b=DRuhp1y86sJqBcJgrNJKFRGpGfWR3plc5vz6E3hOY+iIsVF1BKLkkThiz+YS6uaE5r
         OC8Dw/eMqIeIQf7015yZChBqezn5Cvd3Qc3FlVWoWOW+G4H9G6UGT6hFuzBM4glHCg/7
         jPL29CahjqmniEUQmN93yHAZKpwtDZJI2vSXKYnm//GzLiZJYjeLN8W+1t74c8JLk1SO
         5knaFLuRTzgtrZG3ClueZfL7JwYZyuHcQAxWUZHQRMxLyEwk/x3q2PWlDPEXx0wzRqXM
         9WdtHoHndtWvcrpTEA1qh+xud6FSFn5JHCx/ShX7/4kQ/u257Nex53hb16uq7FizPmjf
         2HoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466671; x=1798071471;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vAEE95hut1QPKAMuBump/Jle8gF6xFgnz9MIPSQSC1Q=;
        b=SHOIYDcMtKDbLHSab/VKZZBLnSIFkMoVSavXodZeR8XKTTdzGC7pYxT1S3rvqjUINK
         ezhns56KlGFt3heUvVS5WG6Kks+hrTo0RMIc/iy5vkVUcU89UG4RGsjhzxg/fjh4ntli
         xHJhVvnDak13zeU/z+KTHKEFQ5jZnb2//Vnluj+N5DOfPkK/lX0d5ToZdHRdRJeARpkl
         Hp0LseIPMCl1CiXfSjf8pJldPGCjM6BIKyjvrjBXxCtXy6INjgWU0L8kZ6E7Lqw7pRiY
         jjaNhMU/ztNar9nAPlQNTTbDxnLXsJ6w5b7h+EtTVkOO18C4MF2e8/TUMGdQSZRQ+Crv
         yg2A==
X-Forwarded-Encrypted: i=1; AL+hErFKYEmSRSwI0DK29x83mRrtEvrU2M5QFnh/Bb+MJsIVeKA30YFSriSdT0WkAp7LVAy4dhux4qRJN5Iy@vger.kernel.org
X-Gm-Message-State: AB4q+uFrEhK2pkpU4bqLGALVNnaIwG1tl75U0eoImojF/xgk4QGj7FSF
	tn56FOyXsLI52L3ZU30udzUNR5Ma+tcerGyRlIefrBGQAQI80NC5JNog
X-Gm-Gg: AZFdTZeEjg2atQ4NmpnDqeQTkin+GGsa2HSQTSEIo038n1VTVx2zm70az3Y8b5Ae3Aa
	uFccYtDb73+5i32MytHejbePBvKKbxxccRc26F4blHnQzzviL4YC6lUIKTlguGjhG7HIQX1llWV
	pDwqLSSmMmx+q/uJ8ApdRdveWn14Ru3qAEMppVwUoB0TKTtZQqnhch7XlEeOBE/xxiQSAn7IVyU
	biodhBpbop8PnDghnLlQtM+WGIt+7m89qHYvaOMwIHcAVW2BG2cmZacZMmGHCQ6wd2ZWazxjdgC
	6ajfS4GhG2GtlswHU16quWkUWKMJ+SsQdxdju7P75X5Nb9pqLdaCB4BGzF5CseASxo+gLar81c1
	KOzc05+SFkZpljpVf1/bxfZWhtfLJatHAVZUf59zl29py6w9AaiswTIG2+rpC6XrCt4iuN5zQuP
	vDZ2gHgYR+F+EfZE+nDhKM00CGSBoCtg6HvnWr9ZN7nVmooo2PKkH4e4gI7wiS3NN4sYcPf+XQc
	l3QU4qfNyoCVrPcSol4jLFs6jHaRodb3eTB6Idji3dOoN1NoCXrnzw7X7JvcLncrnoiitGYBzAm
	bkIwc/ZFhhkDdzOmvXNwPy2vYFdaU4T05zLdRzjoKGdA/ydx1XY2zs6AKefXFZ4dm3dIscmkmAu
	K8t++fVaczFmhRlWUU048fINv
X-Received: by 2002:adf:ff88:0:b0:4ab:1d39:92cb with SMTP id ffacd0b85a97d-4ec1af38b6cmr251335f8f.2.1797466670533;
        Wed, 16 Dec 2026 16:17:50 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:50 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v8 13/13] iommu: rockchip: Keep RK3568 v2 IOMMU page tables below 4 GiB
Date: Thu, 17 Dec 2026 01:17:35 +0100
Message-Id: <20261217001735.3242899-14-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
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

On RK3568 the v2 IOMMU page walkers fetch the DTE/PT through a 32-bit
bus, so the page tables themselves must live below 4 GiB; with the
generic v2 ops (no GFP_DMA32) they are allocated above 4 GiB on boards
with more than 4 GiB of RAM and the first translation faults (BUS_ERROR).
The PTEs can still carry a 40-bit PA (per Simon Xue), so only the table
allocation and the DMA mask need constraining.

Select the ops through the match table instead of overriding them in
probe: the RK3576 and RK3588 DT nodes list "rockchip,rk3568-iommu" as a
fallback compatible, so an of_device_is_compatible() check in probe
would downgrade those SoCs to the RK3568 ops as well.  List
"rockchip,rk3576-iommu" and "rockchip,rk3588-iommu" explicitly (plain
v2 ops) alongside "rockchip,rk3568-iommu" (RK3568 variant: GFP_DMA32 and
a 32-bit DMA mask): of_match_device() picks the highest-specificity
compatible, so each SoC gets the right ops.  Matching on the IOMMU
node's own compatible also covers RK3566 boards, which share the
rk356x device tree nodes.

Fixes: 2a7e6400f72b ("iommu: rockchip: Allocate tables from all available memory for IOMMU v2")
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 28 +++++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b1..53f74fbec 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -1370,13 +1370,39 @@ static struct rk_iommu_ops iommu_data_ops_v2 = {
 	.gfp_flags = 0,
 };
 
+/*
+ * RK3568 variant: the page walkers fetch the DTE/PT through a 32-bit
+ * bus, so the page tables must live below 4 GiB (GFP_DMA32) and the DMA
+ * mask is kept at 32 bits for the same reason.  The PTEs themselves can
+ * still carry a 40-bit PA (see rk_mk_pte_v2).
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
 	},
-	{	.compatible = "rockchip,rk3568-iommu",
+	/*
+	 * The RK3576/RK3588 nodes list "rockchip,rk3568-iommu" as a fallback
+	 * compatible.  of_match_device() picks the highest-specificity
+	 * match, so listing the SoC-specific compatibles explicitly keeps
+	 * them on the plain v2 ops.
+	 */
+	{	.compatible = "rockchip,rk3576-iommu",
 		.data = &iommu_data_ops_v2,
 	},
+	{	.compatible = "rockchip,rk3588-iommu",
+		.data = &iommu_data_ops_v2,
+	},
+	{	.compatible = "rockchip,rk3568-iommu",
+		.data = &iommu_data_ops_v2_rk3568,
+	},
 	{ /* sentinel */ }
 };
 
-- 
2.39.5

