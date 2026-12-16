Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408717;
	b=nCC4HYanB1fMI5cfkTyipvvTHS7ZfYb3QNnKRrb4v6k5bFs9snIIRYe9BDGjhEm4J/ji
	 WpT1v39HIru5Y8GFKIajZd+92xu24mOKAoPxlkfHXw503VxzWCNMLPo2Z6CP6USxSxtlp
	 hBKnIvn7+1BjDsg7WhrVnApI0nO4bSB/j2GdeM/4N4b4fMAnCoI8tLbUl8mq8t9eofAGD
	 12YG1G+p6fxWByNPlJdZ+sB1Cy7JAAuZtIQ9eAs6vMFpsaEoDomjAhZmLLSGir65Y76ak
	 u9qis1xGBnZmdlSLGDoA801HP6TkKrSWjKALHmK1h3kVAr89xhbZ77zA0ch1UDTIZYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OHD3vQbzeDoRuv25P1sUA4S5Qa0HMFXXtLcClTfytJM=;
	b=43UoMjxr5KBnyQDniGzpHEeFjuXSh1bZ+k3mADGyeypa/GlW+5eCbmwuIDSsGDoJC4L/
	 Lhb3Ea6I78nBresyYvuALGOsdDWuXla78ch8JVxsWu7BS8Nb/hgQOunvr7eXmictYuqBk
	 +96Zgh/2e9pmqjg4L58tB/gg3GfN7eidfEHOzyo3lE7J56YuZ0wHJMEs2elO+7GAvwREr
	 aLZkfYEiCqNmuL2eD5ifcz3AziVFk1kR50GNbkPekgEiBKOC2vSpqwcOJqeAprBDqBBmU
	 lSj4upvgatjd5KiM4KrkproF/70lYEAQD0luLwwBrHMW+Q/x0yMnyTC49CABqeLzdeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ut8dRkPP;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CA8F60A383E
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CA8F60A383E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ut8dRkPP
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso13150355e9.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:11:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408716; x=1798013516; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OHD3vQbzeDoRuv25P1sUA4S5Qa0HMFXXtLcClTfytJM=;
        b=ut8dRkPP2hbkRTw4D29+GXqPibbVIMHJnYQSeQq71uLdw7NlXoXazCwspl/LZpRoDs
         Ryt+3ElFhdsfLo4nCwBnvMMltAvsizneTOxbI0tASTzMufZc+PgEqLQlpS0BwkiCvCtS
         SWmKYHHcumTcVY0vQUOqO482Be6ctvetvHBTNt6IHm6vk02/i8CIgYZXqodw0w7fQ7TI
         FPUalnXBAqbXJOIfOxgeG4qXQCY6h6I2pmNuZBFBisRH0PUla3I+GnwG9WcewSYbTD9U
         BbBYJb+kfCAmVTJ75nJjuLDfatf+lA74AGbExGOmTUvtdAxenx6TW7q9FlcnnAolJiMs
         eXhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408716; x=1798013516;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OHD3vQbzeDoRuv25P1sUA4S5Qa0HMFXXtLcClTfytJM=;
        b=sYjG0/EFpUll3bZkYqAhYMbBtIZtvIOZzYLFlXazCrKHeyuF1XM4wbys9NinJY1Yo3
         Sxmq4KcK23fh7yqYi1lTdW13ZOIytg2Ja1wdv/rfnHGH/Zzr8KQFgQvryXtm01LXcWG4
         E5V8DT1fFImND45eily5gY6gCP8q08fEdyMhbhCpomGu/EHL2uYxaOP0HTYYIHaWLCHY
         8pUZ/HUQGKwCC3EBGYYWpeCKy2Ff9c+SC4lwvww+04KZTHAWC/rSnIN3re5gsEzGNL63
         2FsMCC8LoILuOkc917wuefHCQ2B0JiUfP5c1nZdl1iUnoc8Q2Zmu2QuTEAshmkep7uRa
         SyyA==
X-Forwarded-Encrypted: i=1; AL+hErEu+AyYI+oRivt0ENLJ1Qnk+geIwQv7KUlluWZLfrc2yuZVWVZh6BqgLIYcBPglkX+k7nLH4nYa1gcq@vger.kernel.org
X-Gm-Message-State: AB4q+uFfDGRUCpGg+k/Dzy50IBzEUqvOyBzJWlwKFBmQnKyk+MzkAPqC
	ycd9ZgO7oL6IiHzxkPp98x5UuuV+3FsNVsUCFPb61VloOpyqcEwuBAW6
X-Gm-Gg: AZFdTZeb7T4KGTkoakHpY9QVm3Lx0FJZ5R/gtO35ZB9kXqH2Ha3Cj7zBvonp3zxgJ3E
	f0+W3rmOu4q3ktKmRwT/eTKG9JLPmozw4eX3Qc7tneiUTjDNpnn0XELuEplLgM6J6ZyBEkm/cR3
	cJ8+SjmlR86QSw17ztjXpIxqTnUn/8yLlqtMr/gizzzUSo9jQtk8Iybdevu06j6AXuGOjQC6xBt
	pHk1ewv5zf+iCJHOebHUkiLO3ZJyVNnfP1u0lxPvBtsVVgWttqWhA6IRBPOTQZ2If/76Yf5Mt7z
	spdP1OnkE7Gx1dhcyuNkxZXsZTFG4mq9v0Sf0U9kuDsxd5g+N7O4ikUnkKzeEvi2fuWvleXK5gJ
	AuG3Ri1SwYP5nBHbWo2QPczwcFl2oRsQ99Pv37l+feS+XD7wCYw0f4N4ixaJE+KctBclDB649hH
	Kwg1oVGWTWh4rOvDB+WGXKLnIvhssxRFrSmZPw3etLjvDlusnJkjz4CJLn0MA+itPCPqwqaKqnW
	NkrosA6vkLV+Yfp2YcPndAIeuP6Pf15u4qddWnHtY1Kkm93iGJTQCIgiuAMzuMjQefCommgR441
	sOO6J35crR+gIfj0HBZ+6L0CG7GW0bfWdqGmH/et6cS6XAomOaUs3dl2SIKijl2VEAIEr6eiwBv
	1Xl/sScAEvtbBzpzjsGnc
X-Received: by 2002:a05:600c:8b08:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bd92d1b9b3mr34950115e9.18.1797408715845;
        Wed, 16 Dec 2026 00:11:55 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:55 -0800 (PST)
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
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 13/13] iommu: rockchip: Keep RK3568 v2 IOMMU page tables below 4 GiB
Date: Wed, 16 Dec 2026 09:11:43 +0100
Message-Id: <20261216081143.2332759-15-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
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

On RK3568 the v2 IOMMU page walkers fetch the DTE/PT through a 32-bit
bus, so the page tables themselves must live below 4 GiB; with the
generic v2 ops (no GFP_DMA32) they are allocated above 4 GiB on boards
with more than 4 GiB of RAM and the first translation faults (BUS_ERROR).
The DTE address field is 32-bit but the PTEs can still carry a 40-bit
PA (per Simon Xue), so only the table allocation needs constraining:
keep the 40-bit DMA mask and add GFP_DMA32 to the table allocations
for IOMMUs whose DT node uses "rockchip,rk3568-iommu".  RK3576/RK3588
keep the plain v2 ops.

Matching on the IOMMU node's own compatible instead of the machine
compatible also covers RK3566 boards, which share the rk356x device
tree nodes.

Fixes: 2a7e6400f72b ("iommu: rockchip: Allocate tables from all available memory for IOMMU v2")
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b1..67a65dc5b 100644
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
@@ -1233,6 +1236,16 @@ static int rk_iommu_probe(struct platform_device *pdev)
 	iommu->num_mmu = 0;
 
 	iommu->rk_ops = of_device_get_match_data(dev);
+
+	/*
+	 * RK3568: keep the page tables below 4 GiB for the 32-bit walker.
+	 * Match on the IOMMU node's own compatible (not the machine) so
+	 * RK3566 boards, which share the rk356x DT nodes, are covered too.
+	 */
+	if (iommu->rk_ops == &iommu_data_ops_v2 &&
+	    of_device_is_compatible(dev->of_node, "rockchip,rk3568-iommu"))
+		iommu->rk_ops = &iommu_data_ops_v2_rk3568;
+
 	if (!iommu->rk_ops)
 		return -ENOENT;
 
@@ -1370,6 +1383,19 @@ static struct rk_iommu_ops iommu_data_ops_v2 = {
 	.gfp_flags = 0,
 };
 
+/*
+ * RK3568 variant: the page walkers fetch the DTE/PT through a 32-bit
+ * bus, so the page tables must live below 4 GiB (GFP_DMA32).  The PTEs
+ * can still carry a 40-bit PA, so the DMA mask stays at 40 bits.
+ */
+static struct rk_iommu_ops iommu_data_ops_v2_rk3568 = {
+	.pt_address = &rk_dte_pt_address_v2,
+	.mk_dtentries = &rk_mk_dte_v2,
+	.mk_ptentries = &rk_mk_pte_v2,
+	.dma_bit_mask = DMA_BIT_MASK(40),
+	.gfp_flags = GFP_DMA32,
+};
+
 static const struct of_device_id rk_iommu_dt_ids[] = {
 	{	.compatible = "rockchip,iommu",
 		.data = &iommu_data_ops_v1,
-- 
2.39.5

