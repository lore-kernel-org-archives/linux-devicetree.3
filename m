Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365471;
	b=2HYQAXfabIBz7mR4ebVsvIWZgcvw0x48kmAy9mRnvQN0UHPBlRB/+WYRA9Vuy6dRhnGV
	 ttvgsTh5WdLMSoErJVkzT7EUWMHreq8uzrJnsWmDuDcuEChharxsO0Lu3Ef0Z2lDCCimM
	 InDjoyb918rBt2C39Lv5DFUF5G1BPlitO4Gq0a+VShSzsqGocJm1xP8R+EI9RR7bGANwD
	 gQuOjBueBC+aDLfkO8t4iDUYsNgGc1UBJFxBsPx6HVZZ0PSx98Nw9SMbMPkECLzFa4kI4
	 NUI0bNHlU7HsLblpDkZpI22uqFnnlNZx7D3fmZ5L5FEUrqvUjg6rTV6BmjMw9gaX5Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IMzzln1Levg/sAktRkxJQAkuuVCVOozzAHUtI4/FXTc=;
	b=d7tfNqu3YvcEXZc4bFvord5FeVAVzSdr6m+4COMQAYSoc0UdD+VekraRJh1onOrU1Hmn
	 Y9ifCiCSogBxZmkmfYJkzpgpSoTP1ZTRzopaklzrSm843hRdh9gtDX+nRpMise3gO2Ljj
	 UkuL+JMujrWTMDIckTURz8mrrBySyI+r/pxEqVJkqjcS5ghDEO+E0qpA+t4CD4HQoOreH
	 tW88HPGANiw1dpxfkGLJQypPjgTIWL5NwodPRyY5+gYer/jart2gzQ7Fg4ER9yRQ1uWva
	 OuK+CxspfgzUK75NBDtA0iyYC2Tow2f8x9BqLMjTV8Ob5oD81GyKARFyeD8c427r9TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dJuT/VS+";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E5B0606A32C
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 06:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E5B0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJuT/VS+
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb606491faso1202085e9.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 22:24:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796365469; x=1796970269; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IMzzln1Levg/sAktRkxJQAkuuVCVOozzAHUtI4/FXTc=;
        b=dJuT/VS+hvCudu0da9Pe/wdcrd0lmuoPQhEVDD0yh3S20hSgSORQSfJDkwEHRwdHa4
         gxDFA0Yz/Va8VweYvmMjRsxlA5yPZP5WhjKSOeFM3RPKHPnk1imbgeiskP6tZrQ7Hr/O
         A5qK39X2448dv3EeOWEdXqJ8O1W2hYOHaSLBTIVnwXFYKQrOiJt0r4MNnS/9KQkKMRsB
         TsY+QlQnwqNJ6X19COtTJA89V9ENZS0Escf0+NzrK0IrCZJCJvFcFFO3GzvqmU0ZeHMt
         Bm5GHm38wWVyXts9EM76DWvxmWDX5uWIN3RWdlKk5MYLQXygORqA9ouloN4PdG5I0BqT
         oB0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365469; x=1796970269;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IMzzln1Levg/sAktRkxJQAkuuVCVOozzAHUtI4/FXTc=;
        b=PPST0uIVO3ir0jAo+GTLRiho87BZRAIc6crnK7VLfnwCNxhVPbWA4dojE3mpg4np2I
         Kkq7tvKaWqzWlxT9hLbwUjMOc55ypyvgHtxTdWCuHWeQnIF6wovmyBUETHUFbuuEVD4w
         HhsEVrbYBuXH80B9keZydGs5oOD5zBGnKspWT+lo39U7fnWvkSrRgbcdcWRUnhq5Xuc7
         E1mYlYH3WRhsa1gwkDaOaGzmARVI3OCdSym7ysPgrYmF0zIOC2vYhvZfNa5CkE2p6mU9
         YX8dIJe54bZEjp9DSWEVGPOp+w7L7YwDbzuZH1BPV1+yowpERL0MXwpQcucIpJv9eMt2
         JJbg==
X-Forwarded-Encrypted: i=1; AL+hErF8HMO1QHXU/I54eiPxXxpXP4aQ6x0ziswUpu5rfs/qkwlE4xskWf5s0YEsBFCcYZ/M16sgtP14gQNh@vger.kernel.org
X-Gm-Message-State: APuU4Z92dh/X03ZnCZsaQHPBWhL8QeYC2cSivBHB3TIrjyRLR4U2iMHl
	EFAM5N5gkZ98fY755Eb6lEuXagTxZjyKpfg4DJuf1X2Dkma1fh3CfeM=
X-Gm-Gg: AZFdTZc1qX4wPw6lAIYsRnkp0FA9p4iQ51uqGe12TlusnNk1iQYIVz/+KLQx5/uop0G
	WrhBeLiVx+hgz3hC55oZmfB0EacMcZIIMcMkfRQVZ99HnXEd+iKNcgMPkSziJPIzGFjA9LO2wOQ
	PYyUfEhFSSytZveYcy9GD9g1RcYdrPXXbPvix+snbVQjND2TzCM/rqLX1ylL8je6JCNVwQF/+WM
	4l/mTziEjjfZJjnNBzF3hTnptc+1kfqdIwnwgvsQBBuYgnA6G6klWQFYmcrGVpbWB71LXGz6fs1
	ZIMJHOwxa6KN+hK4+wWL8ILUPiYEPmtKG2uHu1R3pk07egE02eWm8LRAzIM0Aqb2QnmpVF8bE6M
	zwIK8H60RkXV8RI7VJBlvrHrD89gMzf+Qv1bkLpylcY3FLM1AS/WpQATNMsJJ8beLjoHIbuuUFV
	561xkscdk2u7x0rEqYltZFc+FSpPTB/1yhmFA+zjVAE7wG8vPVtCR44mdwW/ONlBbu6asWFnhRU
	idYCddfnUlx39Vzq6JGdxPTKT4OxbYqexT64XybkqSMz59uVoMYom8asICjHJEP8Q+8MEbSHaxU
	GBfwOG4Qc4OGgbO+O8c6H32KS+LxkCrGUKLPKLl+uYnyLCcXUEIJzbIh886wM+0jLnT4L2P46W8
	M2nNqOR6fnjI=
X-Received: by 2002:a05:600c:8b48:b0:4a1:dbdf:17a8 with SMTP id 5b1f17b1804b1-4bbeb6ee379mr16481705e9.2.1796365468544;
        Thu, 03 Dec 2026 22:24:28 -0800 (PST)
Received: from localhost.localdomain ([151.43.68.108])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm3271445f8f.54.2026.12.03.22.24.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 22:24:28 -0800 (PST)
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
Subject: [RFC PATCH 1/3] iommu/rockchip: Report the reserved regions from the devicetree
Date: Fri,  4 Dec 2026 07:24:08 +0100
Message-ID: <172d332977751cca112c89e91aaff8f3ab71c1a0.1796334467.git.pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796334467.git.pavone.lawyer@gmail.com>
References: <cover.1796334467.git.pavone.lawyer@gmail.com>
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

The driver has no .get_resv_regions callback, so a reserved-memory node
that lists a device in "iommu-addresses" is ignored: the region is
neither kept out of the IOVA allocator nor mapped 1:1 in the default
domain.

This matters for the VOP when the bootloader leaves a window scanning
out of its own framebuffer. On RK3588 the default DMA domain is
installed on the VOP MMU as soon as the MMU is resumed, with an empty
page table, and the running scanout faults. On a ROCK 5B+ started from
EDK2 this shows as

  rk_iommu fdd97e00.iommu: Enable stall request timed out, status: 0x00001d
  rk_iommu fdd97e00.iommu: Enable stall request timed out, status: 0x00030b

Use of_iommu_get_resv_regions() as the callback, so that the core maps
such a region before the MMU is enabled: the probe does not touch the
hardware, and the page table is first loaded from the runtime resume.

The driver is devicetree only, and calling the OF helper directly,
instead of going through iommu_dma_get_resv_regions(), lets a consumer
read the regions on 32-bit ARM too, where IOMMU_DMA is not available.
The default domain is not a DMA domain there, so the core maps nothing
and this patch alone changes nothing on 32-bit ARM.

The IOVA space of the driver is 32 bits wide, so a region above 4 GiB
cannot be mapped 1:1. Nothing checks for that here.
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b142ad..757532a86975c 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -20,6 +20,7 @@
 #include <linux/mm.h>
 #include <linux/init.h>
 #include <linux/of.h>
+#include <linux/of_iommu.h>
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
@@ -1204,6 +1205,7 @@ static const struct iommu_ops rk_iommu_ops = {
 	.probe_device = rk_iommu_probe_device,
 	.release_device = rk_iommu_release_device,
 	.device_group = generic_single_device_group,
+	.get_resv_regions = of_iommu_get_resv_regions,
 	.of_xlate = rk_iommu_of_xlate,
 	.default_domain_ops = &(const struct iommu_domain_ops) {
 		.attach_dev	= rk_iommu_attach_device,
-- 
2.54.0

