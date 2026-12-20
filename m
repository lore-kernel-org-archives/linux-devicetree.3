Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808403;
	b=QaDpsqtRNbe/m00SRfoz/8ti2I+5KA935VY5hUIvUA0Z8yiql07/VFkkrUZZerB8RNLl
	 8Kr0Nkh/MAN2t/bZzdK9DVkULvODj7HdQ5b9vJz5mKxDl/U3PZUD4mg7gsLdGr4vnXSeQ
	 ziXF7s97caTjRyluLEEUF9AXzOKkMwv82qeN5uLc2WLIu+6yYCpt+1LnHg86XcCRyX92D
	 VtGqZh0L/DLFHMO10Uq10Gxqo9wDWQx74cYEJomloj/RDlLYIKzH3wNSAYEESFgb1XfAj
	 Lqy4maV6UxFGOK84cBnlXXs1JlsX7wO8WnpJK9/RNsyPgmV9AfLdMCaYkMWNzD54FuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
	b=Nsa3+Ag12MY3PwtHZITtnAaTwE+oUPFZq6us8LdRpw3F5XroxMIcexO0qU1SlLlEPH0o
	 bY6cxiDsQJyDeryk/yZWbOi61zDjJevOvAB9Tem1bakEsfZ9A4Jg93AIDRBDvqmXegRys
	 ZVpHDrCaGqj5kvr0auPngC5eZBom3Jdmbu0i0TqH1HOjd4XhATI1loLyGcLkcLpBX5exo
	 ZIlz4MmjR16VA8XspsMEXybz66Qx+0LaTJvek88PJ8GJtrvfa/8hOubbiv56cWtsf0VkG
	 dJ53oN7uZx05vHOTJk9G7PzWDLrei3nGTW/yojY1fJrIyRdUZGvL0izyTkey47HQgjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DGH5Q21e;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE53560A263E
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 23:13:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE53560A263E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DGH5Q21e
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ed488691d9so1646101f8f.1
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 15:13:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808401; x=1798413201; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
        b=DGH5Q21eImSvysU0E8RQ6GDeN3NyvKjYDPal7j6tInXefZgQgC4OCIblHiPKZe4SUq
         AoyCDgYRl8wKhJ9ClCh2AxLFa13XWhyzQe4Rof7c1DYJ0gTihqSUVHjhkFSDRfGc779d
         jo8k0zgQZY69lOLHC7G30FRtp0LCD8xQu+5dq0WXvIR+gm4WJgYnyzuDv0XuQwltLwws
         gRpghPOpdiuGGFXGTYWWvafXT2jFVD/RxK909gemM3y5EY8jse4KUNPrZVk9epLSw6ub
         JLayWTLnwZxAaWJXfD/LbGB9f5vJZzpkIlTp/fEeC49vMvc6wvd+FXwvnsYlzZZFH3Pk
         jCgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808401; x=1798413201;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
        b=CPStX9KKbcxvyNGEefMHUmvLFiLLszpiL7I9YEY80tPOGT+AvKHNDy10qLuingUVNw
         /MCZi0tRaN769/pjh2A/0Dau47tMaJc6/uBnVc56yKT1iQh3R7LtKdpoUbSF2AntR/u4
         mUCFaM2GqaE9QdpZd3Qt3GK4pLGz5z1rMF4euiphBihowe/QQFfMup2KpYffI84wpanV
         Eg71WEMPMFfvs/YhjCqATOxDONddTtLtRX4aFP8XexdNZRhNH/8uZfW3coZNqEGko84R
         jWYhSmmzR0mFgRZw0wo383Q7gui5Nd0ZamDzyb+jKeeh+q06RpzkFVpIL2F/aqSc3zB0
         2D3g==
X-Forwarded-Encrypted: i=1; AL+hErHlfIqmEbzVbuF0IuDGJcIwI8y89aBypz7kmTuhq+tqA+Lt4fGXCmiN1dPmEFmShTXTiZdlGrcwyfbo@vger.kernel.org
X-Gm-Message-State: AB4q+uHo0u4Nz0Am7kZCRFEDxCgJ5FwzeZIdIjoNp6cpaae4uqVgZlrS
	1WxfP34tGdZ+wZIf4xyYSa9m8wWepiVYQgNbX719suel9QpKQgw9MuWs
X-Gm-Gg: AZFdTZd8L12aBEth77zLXz0XQQ5wsBKBvFgYPRy5T0sQ44X3N2CPQC8SF34G2LzD2BO
	LRUyFEIFc44UKHNrZZF/DlMafMZykzJ48seM32cOqDvH5ROoyCWrHD+nby1qiWc1Rhsd1p5uT+a
	k5iLoGw+xv5soMcvFfEsF0DYPjGzXGOUQtTQHtLwIE+Qd1LRNDCuuieG18tiJPP8E/mXa4LgChH
	u+VveG6V4QYHGkgZHzXVxQgGhHVzBiwtXvRv8Vd7h2Pu5+JSkGzszzZGjdLk/Awi0vBSRyQKTl7
	zXAV0B+39q9iFhGx6XWbuHOjeSAAqZyqItB9o0/dCKXe2FJTYtXrKJD5TPkTG6l+fFlMegSMOKC
	7VHw6q+agApO7A/E4XcA7VTCCvj4tpTuVhV9UF1kp5P+R4CGJXyuKGCOKSMzAlX5E3tFQCiy1fA
	dhVbaevj1BF0Z+B/SIEIJl0dSaTzp4K5wGgaRYi2fbdaFEovEMZ/GSzruEU58BECsYOav79v2SV
	1E943jgTVOMjjUtbVFJwEM1rZIdWqYQ8ngBif0RUNIK3pE8I+ME8j5CyBt99hTMkPUDmnGldqly
	V6qX8buJ0F2ezdpS7fzFy+wOtJn9G0JoVkCuN/d5RFciZXhfINy+Ik7oY+T/qGKWmLIBUmNwizJ
	2q+0hbzjMLgLM1GW/UQbN9cY5MGGKSpy8m9IVIdNJQ6nOsA==
X-Received: by 2002:a05:6000:491e:b0:4ef:d993:2441 with SMTP id ffacd0b85a97d-4efd99324b9mr1696094f8f.38.1797808401431;
        Sun, 20 Dec 2026 15:13:21 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:20 -0800 (PST)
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
Subject: [PATCH v9 13/13] iommu: rockchip: Keep RK3568 NPU IOMMU page tables below 4 GiB
Date: Mon, 21 Dec 2026 00:13:08 +0100
Message-Id: <20261220231308.40951-14-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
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

On RK3568 only the NPU and ISP MMUs (an earlier v1.0 revision, DT
compatible rockchip,rk3568-npu-iommu) have page walkers that fetch the
DTE/PT through a 32-bit bus, so their page tables must live below
4 GiB; with the generic v2 ops (no GFP_DMA32) they are allocated above
4 GiB on boards with more than 4 GiB of RAM and the first translation
faults (BUS_ERROR).  The PTEs can still carry a 40-bit PA, so only the
table allocation and the DMA mask need constraining.

The v2 MMUs behind rockchip,rk3568-iommu (VOP, VPU, ...) support 40-bit
DTE/PT addresses and keep working above 4 GiB (verified with Fluster
video decode on an 8 GiB RK3568, per Jonas Karlman; confirmed by Chaoyi
Chen @ Rockchip), so rockchip,rk3568-iommu stays on the plain v2 ops.

Select the ops through the match table instead of overriding them in
probe: the RK3576/RK3588 DT nodes list "rockchip,rk3568-iommu" as a
fallback compatible, so an of_device_is_compatible() check in probe
would downgrade those SoCs too.  List "rockchip,rk3576-iommu",
"rockchip,rk3588-iommu" and "rockchip,rk3568-iommu" explicitly (plain
v2 ops) alongside the new "rockchip,rk3568-npu-iommu" (GFP_DMA32 and a
32-bit DMA mask): of_match_device() picks the highest-specificity
compatible, so each IOMMU revision gets the right ops.

Fixes: 2a7e6400f72b ("iommu: rockchip: Allocate tables from all available memory for IOMMU v2")
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b1..0f982923d 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -1370,13 +1370,47 @@ static struct rk_iommu_ops iommu_data_ops_v2 = {
 	.gfp_flags = 0,
 };
 
+/*
+ * RK3568 NPU/ISP MMU (v1.0 revision): the page walkers fetch the DTE/PT
+ * through a 32-bit bus, so the page tables must live below 4 GiB
+ * (GFP_DMA32) and the DMA mask is kept at 32 bits for the same reason.
+ * The PTEs themselves can still carry a 40-bit PA (see rk_mk_pte_v2).
+ * The v2 MMUs (rockchip,rk3568-iommu, e.g. VOP/VPU) support 40-bit
+ * DTE/PT and stay on the plain v2 ops.
+ */
+static const struct rk_iommu_ops iommu_data_ops_v2_rk3568_npu = {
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
+	/*
+	 * The RK3576/RK3588 nodes list "rockchip,rk3568-iommu" as a fallback
+	 * compatible.  of_match_device() picks the highest-specificity
+	 * match, so listing the SoC-specific compatibles explicitly keeps
+	 * them (and rockchip,rk3568-iommu itself, the v2 revision used by
+	 * VOP/VPU/...) on the plain v2 ops.  Only the NPU/ISP MMUs
+	 * (rockchip,rk3568-npu-iommu, v1.0 revision) have the 32-bit
+	 * DTE/PT fetch limit and get the constrained ops.
+	 */
+	{	.compatible = "rockchip,rk3576-iommu",
+		.data = &iommu_data_ops_v2,
+	},
+	{	.compatible = "rockchip,rk3588-iommu",
+		.data = &iommu_data_ops_v2,
+	},
 	{	.compatible = "rockchip,rk3568-iommu",
 		.data = &iommu_data_ops_v2,
 	},
+	{	.compatible = "rockchip,rk3568-npu-iommu",
+		.data = &iommu_data_ops_v2_rk3568_npu,
+	},
 	{ /* sentinel */ }
 };
 
-- 
2.39.5

