Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844556;
	b=1+GvPgTahZN6q3ggDjdKb1VONe7w4udSJICDM5msyTRQaHjU5CKWHBMPJs30l+OIpKvP
	 /kBpt3n4BylrDQaUCeEHGHq47TDZAwpDtr5gr6fYbdYYAC6e3VQSXsTNJOu0lBGi0/B1J
	 JaBUeuWxFQIpJe5YL/CiRTxaEXjJiJ5tBJfcHMgPPX7F4Y+k+yaWJghEO4rFdu+5q9uqA
	 yJPjVJ8QHv1rubzUh2QDel2Ospp6NDyjE9sqDHASNnZhUE+RTnUt890DIQdoPdOzmo8xq
	 7Jbx+UAi8mDSCt5e1XsRFhxt/UKHtbZFF19iP9grL3TX9rLsip8cNYfbIU3XiDWpQGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qlLaOM3RO+JeGToxgc0bxFSWnlkE8EIWtYa7d7nxPkI=;
	b=ajfx2YQpNg+3K+7tVqVttYMMw5qumnovridw06g0XjM7/bdwmJ7wNN4RJ/BtaCMUbtYm
	 yfpifEyQbjYm5JqzsTS3OXxpWDGVapobbI2YswWz7EMV8e5rzoDNTbRcoqy4Tmz1NHdHA
	 7ZR3qFrZHU9Y8r1scbmPvuhnAWpmy96zzjdKjCvJ5svIW27xSKIRrozTkJVu46YjjXm6j
	 FvbP2BebkPfYYX+nPTLFU7p/sizFB4dqIIAle70ZyGozdqb2lqk0CF0WxYDHkdwJ+n1bO
	 h9JB/vFa9q0UAziXeStOGX1C07qGO5DJP0iSQ+q4OQjLfCvS7NqicItokoSP4X5YQaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qQteVpNb;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE95606A6B7
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBE95606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qQteVpNb
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ed5ab3b0bfso2328568f8f.2
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 01:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844554; x=1798449354; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qlLaOM3RO+JeGToxgc0bxFSWnlkE8EIWtYa7d7nxPkI=;
        b=qQteVpNbDqOn95eyex9Hhim3naoDGizeMrjOAeY03pz648LBzsViyi4znf2XBDy52X
         XToKtRcM2534wKbqUa1uuwUhPgkRy9h9oiNgErHUr/LZ+Ca4wEmBVyoEW7d3KWAjmF+0
         nr0WyLj/aoCjfuVAVT+roDEVP02u5s8F2PbG6Ey0SePL2jsBJTGGrpaUm1ZMkyeLdzNB
         7z9j5vGeydaotukrHxGUftfOeYUjYSJV56E91fhd/3l3wsU4trb5IXEvErDedG2Sf0vU
         6+84fE9m1CEJdPiQjTXd7lze4zveLY60LjGFT4w7mZsroQaGqml3TUGikuujhrabNAYc
         suPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844554; x=1798449354;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qlLaOM3RO+JeGToxgc0bxFSWnlkE8EIWtYa7d7nxPkI=;
        b=f/NOayJxk4FK5KpXLsgD36qxSw/4jgXDwycfrlujOYsmPpMaswbAaazuTAXirE75fe
         iTS/4HpMraejyNDH9fvLHPheWu5pyAgguCrKc/0L7YjUpdmiShKVWuQTs66kKailTvmS
         d/OSBKRsVgDOboy4Vf6H1jj3t2o+Kcs2Sowxt/tv3VDBOvAgSkMhjiCRraOvELOys+ML
         kQMuAFLvBMwpX4muYIFr6eM9N+J7OXXGrg+KD9lCOWfWDZ/hEYsiot0cstGwuT7LVuQ2
         OUn2v9LrNNiAT5lDupqu2rYoj6xUKi/ncdAVGLp+GBgGNa1N2tBFORbguaeefiqAPx5o
         htsw==
X-Forwarded-Encrypted: i=1; AL+hErFWIe/bJpyTH8bt4pOLY4CUn1sPfCKE6/NfLXdqCWhjSyye75VRxzUC58tEMp5FIHvmupIpH9P5cW/m@vger.kernel.org
X-Gm-Message-State: AB4q+uE4M5x/16dYKOyUHBd5iV4PXvW5EnHpDo1rupu3iYXD7XWUev0Y
	e+Mc8WAAT8eW9eHnlRtZQzEo6wxxpcmxnb4JQVI1Iq4/aXbqlsBF9TMB
X-Gm-Gg: AZFdTZfj+iKvMDAyw/n+Vzmy9dp7VWfu2DE2smANBzdkRiQ4eJFdgDi6oB3ulMBgxz7
	/W2CEl/p0SNpI3HuPBjywsIui6PaLcx2MJziKn2Xe3sL+9JhGXxxveXQuq6Dytpxw4qNyTnENpZ
	v4bUMDnvKG/SRK/3RclXqspq2kdRiucVnjbYQm9ZwsvELijTs3FlCpsptgji+A5s2pSFl6TUxQ3
	wKtuoZqCYqW0FSbvXJMF9kLdIRLtM+pjJjlIPcVV6Dlxd9Fqwd4jHIYB9zdxcyIOmAg77MOWz84
	YJ67YNiTKd7IQwcmLGJ6HjysubrZ2Y14W/XG6QXUrIJEmkiWNRbfa32sYfnsYRHIHliPnNcW/Qo
	JVe8lQelP4N/DAHnRw0KbyauBytxknvaQrv+0JtsV6i4kJtHaGg5ZV0ih8wWoGP0TrBDNZF9pkN
	KmzHeKirXcB4arOGJLRsIjQ48Vi8a9NL+1kLGGjCg6uaLgJiQ8/1qDW3KaIxUqwSwr9xY6wGvIM
	5VdWuFkF+a+8zBDUMpQ02KufmGhcSZI3ji+Whfk44dyqxAQruUGN0CSL//NP/lt6rvJiMcYbbWr
	4Lp6GNgRAdXImn8PHWikKsCwMdQ0HAOX9C8cISd4YdEVSlSc2WjWKqA/wbTQiDIE1gbLVkVsN2H
	Lutpbn31d+D0HVVJ48/cW
X-Received: by 2002:a05:600c:1f8d:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bdb2545b0amr107757675e9.8.1797844554190;
        Mon, 21 Dec 2026 01:15:54 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm7793469f8f.25.2026.12.21.01.15.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:53 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v10 05/05] arm64: dts: rockchip: rk3568: Use the NPU-specific IOMMU compatible for the NPU MMU
Date: Mon, 21 Dec 2026 10:15:49 +0100
Message-Id: <20261221091549.17221-6-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091549.17221-1-midgy971@gmail.com>
References: <20261221091549.17221-1-midgy971@gmail.com>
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

The NPU's MMU is not the same revision as the other RK356x MMUs: per
Jonas Karlman and Chaoyi Chen (Rockchip), only the NPU and ISP MMUs are
an earlier (v1.0) revision whose page walkers fetch the DTE/PT through
a 32-bit bus; the v2 MMUs (VOP, VPU, ...) behind the generic
rockchip,rk3568-iommu compatible support 40-bit DTE/PT addresses and
work fine above 4 GiB (verified with Fluster on an 8 GiB RK3568).

So give the NPU MMU its own compatible, rockchip,rk3568-npu-iommu
(binding added in the previous patch), so the rockchip IOMMU driver
maps it to the constrained (GFP_DMA32 page tables, 32-bit DMA mask)
ops.  Leave rockchip,rk3568-iommu untouched: RK3576/RK3588 DT nodes
list it as a fallback compatible and must keep the plain v2 behavior.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
index 7d16dbb27..2117ce4b7 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
@@ -29,7 +29,7 @@ rknn_core_0: npu@fde40000 {
 	};
 
 	rknn_mmu_0: iommu@fde4b000 {
-		compatible = "rockchip,iommu";
+		compatible = "rockchip,rk3568-npu-iommu";
 		reg = <0x0 0xfde4b000 0x0 0x40>;
 		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
 		clock-names = "aclk", "iface";
-- 
2.39.5

