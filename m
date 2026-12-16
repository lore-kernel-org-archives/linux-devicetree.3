Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414834;
	b=NT5EG9qcwZEihy7vUfy7Xqsr3XnvAzZYD9K+ltc6lGuU76xNqH1Mh4uSZifLswiY1gt+
	 oPqww13n95ufQzKghhP252JoiqEOOKlwQbPDZ0/B7PTFkT/6byFefZOybsvMSM+EU78FB
	 9aLKAzdmKpE8LVEHM+LmYuOWmVHswwApGLDlHOHTdTkxnW/7gW6yH37ek5TLHtFmC3L/W
	 D7z3Y64Zt5dgZ/qcvm9XyXD57azBiXPyvO3LQ2Lc1wFVo9rOQll2J5my6A7j9lJDdgk13
	 4n3jPFZtU//hAyJNJRUF9MJGtSL99Ijj3dED0HMSE0d0Izq+eo4Oty4PSv0rOvEZM5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0DR6u+MByDIWOuev9dLMgN4yAJ1nqrqSO1vSkbzN5kA=;
	b=okn1XLUMfwrgtjk9xm45h/4uZ30ejdHKvCJ4YlCa19ijd3XWNdqjuEIuuWBONIxMWCTC
	 /Ts/nOcvwJ/UpqzkB0NsLGF1DK78szXENpBtNyPwQ1NyDmPMOa3oOhXMIm88Y5QhIA0oh
	 5YnzPdCI+8LEGSMhexa1RCYU9O6RXFOWM6Z3D7eAo8+blUt1BqXqcdXy2T0PPGZfbIOOq
	 rH/DCnOJhu39bnftTDWEFlSTuH8lF48a4Nf0qwczq2UhLQ86Wjgbc9g6pDUu8mhz/hBGK
	 ayiP//qTwQO/iywxZRiquaj5yuXCnYviWosTUif/o3xnVsXKRavQj3dogTCqxhqTiYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhNjVOYl;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F7A760A2621
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F7A760A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhNjVOYl
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so14173585e9.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:53:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414833; x=1798019633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0DR6u+MByDIWOuev9dLMgN4yAJ1nqrqSO1vSkbzN5kA=;
        b=GhNjVOYldIAjmU8Tk8+cxHl0P4JrA8Q8ZnMu9a5ZdHO/B6eVB/EQB5PNpOKtIX6D4m
         rRLc7wmBAhkQUOEvvvU9QA3TR82Sx0u9UDmtYmbY6Cl7hIiqxdLWHfM6IpJloDjOyjZv
         LKWrHgbSLRczZgHRuxxpuGiv7e3AhlFADfGvsGBQlU69LAXQTyF7WXR6bD/asFLUMayj
         E6UH7h69cx52HaLPOlrVyLXCrtKE+U8UdyBMp33jwHupi5rD/9iu4PcQeOv+WkCLhOco
         5bLqnIh0fZ7vdPFdZAoSWkBzWauuv9SfEmZt4gQsk4DmcLmC/aLuOHE1pFQ4wmyWYisD
         7ZzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414833; x=1798019633;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0DR6u+MByDIWOuev9dLMgN4yAJ1nqrqSO1vSkbzN5kA=;
        b=CMUGlUZd0HR5IzbbeKz6zWC5c80czgJ2lrwZ5Gisf+EgH2l13psViYi5L4azV37PPR
         8z4xn7jhO73b7dbdKsbayDIejIxnIr6NywuDtxvnrSxXMoT0AyQwSwHcjhDV/Egyk+Su
         +dEaOgsc30n0WZmIpTxfaTIT6qoeXwBLDRY2RPQa1VmT5Vu63cYb6fmaEOBL/qMqcQSI
         LKVlscxZGhETWlstUyOF/u3KR7l3AeQamZyWWDATlPIRiP3yvr9CVhPtY1RpZHvDRheT
         fO2rZHbg41Crcps/kZ0SjWXKPpmEGiaeu17jSlJ7dqm/ha5CYSZAshQ0QwpAhbVjK48e
         3UlQ==
X-Forwarded-Encrypted: i=1; AL+hErGMNmG44T60ah7MIyaVPSmPu9GJhKtyvH8TktPIDgfQDfhl84U9CcIBgo9ORTm+InsIR3aCa3Kp2dbt@vger.kernel.org
X-Gm-Message-State: AB4q+uHhNMaBCl15C7HKDFr9CBW8XdhrqvNlUxA7uoesWrxMhjKRmma2
	maHRCmwJh/xtSZyvdne8IabOfe8FBJmFVWsCt/EWcyEEx9gnHKaVc9TF
X-Gm-Gg: AZFdTZeKdFXc/OEHkL5oyBtq9v05UVnUOuAICJw055+ZnrFKFNy/f6z2hALYolJzeOm
	V/mJqqT0LrfY6denmdvdiNFrhBzQsLz6PNDj2lkm6bSc8zRUPalSwxt4qGPJC2sNFMsypI92Iq5
	WDwjGKhIu/Jcpw/aZYA1nxNcbiONWkW4TJpef700tPd2ueJ9r6j0PvJcnT03BMiepiRj7Zmjj/f
	xDuGaloA8BgFQ53agdMIayWnNSRINAh+izk7P83qxencpQEA+rHYII1fmUOmTXqUSJQy00uffii
	RUhT07i5pHepIG+AAJIr7GUXU9auVNnA6IKYsd+14LD9j1HVRePMeQa/Bo7VrK2TfyXuPL/oL3C
	7/8+7u5UXPMCMRj0xV8zPXq3r8DMOEGXFnI0pTlMFO+ChXOomt1pTn57WP7XZkxoC2qumNZOinH
	GehXdFIpSMP17KnegHP1UhkXcGuBkD+uK6Jdgn2LepJRj649RYgOaMf6dbH2tgZ9AvLHFRHanxV
	svdUGvuBadNUJBlkSjuDkMn27Bch1N4HPCeXg4R/PCcJf9LxzAN4REp6AGswcqbxA4zXY2SapSh
	fH61ZFNeoDHiBtbclqCYTjT/dZmu6Ks+3OJxsdTikaS5t0hA9tkP9lN4PyZC9gcleb2mLdK+FGl
	SEkdisidaEUHmZs3Lm8Sf
X-Received: by 2002:a05:600d:8402:b0:4bd:9417:dc50 with SMTP id 5b1f17b1804b1-4bd9417dd9amr19977255e9.15.1797414832655;
        Wed, 16 Dec 2026 01:53:52 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:52 -0800 (PST)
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
Subject: [PATCH 13/13] iommu: rockchip: Keep RK3568 v2 IOMMU page tables below 4 GiB
Date: Wed, 16 Dec 2026 10:53:43 +0100
Message-Id: <20261216095343.2504526-14-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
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
would downgrade those SoCs to the RK3568 ops as well. List
"rockchip,rk3576-iommu" and "rockchip,rk3588-iommu" explicitly (plain
v2 ops) ahead of "rockchip,rk3568-iommu" (RK3568 variant: GFP_DMA32 and
a 32-bit DMA mask); of_match_device() picks the first table entry
matching any compatible, so each SoC gets the right ops. Matching on
the IOMMU node's own compatible also covers RK3566 boards, which share
the rk356x device tree nodes.

Fixes: 2a7e6400f72b ("iommu: rockchip: Allocate tables from all available memory for IOMMU v2")
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 32 +++++++++++++++++++++++++++++++-
 1 file changed, 31 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b1..020efe642 100644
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
@@ -1233,6 +1236,7 @@ static int rk_iommu_probe(struct platform_device *pdev)
 	iommu->num_mmu = 0;
 
 	iommu->rk_ops = of_device_get_match_data(dev);
+
 	if (!iommu->rk_ops)
 		return -ENOENT;
 
@@ -1370,13 +1374,39 @@ static struct rk_iommu_ops iommu_data_ops_v2 = {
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
+	 * compatible, and of_match_device() picks the first table entry
+	 * matching any compatible, so list them explicitly to keep them on
+	 * the plain v2 ops.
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

