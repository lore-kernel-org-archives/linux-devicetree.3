Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414828;
	b=kFIsXDT8ci7JfuHZSGG89KA/E0d4wRm1954iqDQ7Dxl3oZ1x/52abTA4V9hdBOHRNhY/
	 xz91iqD5/mJkS8HDf+m5P1zOQUtlTAfMYmFXLagMlN2Glk3/CcpJnxzM1v8CoJeAZRz4M
	 b9LYh+3eZdRoRTdRTM/CjM87OPDBZwly6gNuV5GOzhqzAsqduxbEmghh7Kk6L0M7TeLWb
	 adbbdIsfr441NO1uWCTO0pncOfcwZA8YbV6YdgxgdQiea03eaNYYQ8ofrlvl36xJXcEnx
	 1bRx/3jeBy553Y2HooZJTqn8xkMvftZHj21uv8W2gIXPgvL4Rup25FaRA07u83gNolQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RIuAJ/+cPcP61QXBQugqsTpoeuq1o/DMsaIuopLfzGs=;
	b=IcZF6wrFbx1MqKH3V0kTszhNVujqChR4mtoEyTPw3/SOrNAGZTX5/w/uErgOYt9c5rg1
	 QQIwdPZyOxodKD0bRKQiWh4jmDWaGiQNGUG7Mqnzt7q9R8QMx07WzM5GRTqRpf5hWRXIX
	 FitEO/kXYnRpIF0gJrszKjbP6BTVeIC+WFZJBGGelnlbkQjXsMjd9JRHU4qn9/JV+e4ZD
	 gUbRXK01wWqTtLdDC+Q5Vo5CSRnu04pHItgrbx0sizmz8rqg3CbTmo6Ngqh76/DGfS6Mq
	 dUaKoyYiuoAhdZBYmBYFziyAh6ah6j/81d1kPaDjLI0dM0mpliGFry9wiUaUUqrNK8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QfwbC2U0;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A98F606A331
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A98F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QfwbC2U0
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so12209315e9.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414827; x=1798019627; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RIuAJ/+cPcP61QXBQugqsTpoeuq1o/DMsaIuopLfzGs=;
        b=QfwbC2U0Iwfx46Qs+V4iNbWOssEWSFyOXba2y7ABpgdAvQZ7XRTYoUluPxOYIz8jB4
         lGNvWZg83CzsEjSQqpcWSYMTxCMOY4d8mU6udZp+WYZz3XX1rIrL8siCsyIr4hRsf6+Y
         i6tczIWG4gL/IS7S7sXkp5x1PmCQLeyB6/uV62QeW+Eyk1QYrQRMVgG58WqYc0JFszIN
         UHLrNwoAb/JUWNViPa4n2rnCIByUcMnOPR1AbN/T45bmVIG3dMo1I7zV9+DIQHzdbdpa
         5L7QFRLMEZJU91ZCB/p3UBIdplX4+7pv4+YmM44CK/jqKjAckLWq+ZG5lIuI8SRE+PDT
         PdYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414827; x=1798019627;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RIuAJ/+cPcP61QXBQugqsTpoeuq1o/DMsaIuopLfzGs=;
        b=YaRATaGvCVCZeedY8UM2vjXfe9Wd7XXw26jPvhoMmvNw9qTe5uaqPZ8GI/HALV27AU
         me3IXxTYFEdB6vn32fsYZwLP0ig8wwM5serwB0RiLi4lvJA73p3zqTBIrhEFrlawlj5A
         JYWr6bhF2RKk9Ih/tIZvOJBhHyA+UEnRogmtay3Lo1IM14InPlUst/Z8/xDclVURBhEn
         2SrmyNBiT0JvTOETBzhhOPmKyCnJtCl+nq9Hef4ooSrCcq0wIiivAGMFAnfkg8FJWaN/
         KDe209FtPX/+HQoNmHQuM+pfMBJMWF5bc/iuyv/LXI1ARcBMd1R7+5bDYMkFz2x4Nf9B
         6IYg==
X-Forwarded-Encrypted: i=1; AL+hErFKpRUsw5Bdsdj/V48xTY/oWJ+3gdLfZzAiDF6MANTmVQdlYSNmCnkiNdd2mcm/25H/krfrFCAOmlzp@vger.kernel.org
X-Gm-Message-State: AB4q+uGM6Q7uXvocvnaCy16PbqDoSimn5jcd5tx6zUy0cILzZsrgT8uf
	MWEp5HvvL4d3FcVSl7k1jXCRyDm6oQj1L/K2BE33VrWjrPqr7Yf5WYGC
X-Gm-Gg: AZFdTZcegU9TTJ/PSKgTh5l9533Ayhbic6J9QTCcA851GwpjibJrVh6/WxNqLLUyK1f
	6zn5ajb2ogfhbf3MU/EEeWVIN0ow4M1DktEJaVbHOL2re8AA6tqRhkXdmwt3IY7K2Atv+kX8YwH
	172gWWvbxDxbmpbrlTnKMFEdV4hwP+nKP0Ki+/JBaExxKIgVGbKf0yV8SK49F6IlOYOg+Og279X
	1XUBkS3hsFez1/Rp7Qm8snGiCDDx2aABWsig2ho0BHk0D73SPBIBOkZWDXkSoo2EIqSvSFhx4CM
	S1BUL7bKOAcu7TDGUnpNWicM7DnIBam28jKJD19oSrodE750xjyTk6zrlu908D4IlgPqk8nfemc
	5KwhsBx1Ni2mkTPpSr5y9X4xNyc/mix8Kif1QfPUwHfgsSeBSzboxCE579yIxEZDLPQQcvwFA08
	od3zyKlKdDNaetvnp0qMI10VFxsBiAk7yns3czpv/CN9kZ81CF0D8+wYsjUDnp6dVpyd4O4dLE7
	VTLbAInjlxg3Ahg3olPoZBlnIkvxf3kTJbElugunk7vH+18uZjjUj4TvIkCQqXAbrJfRDiuQKip
	8JwhWfGHTQlZW6MY+laMjYpJNLG/rOj7pDptofJZ1gOH0TyHRGGAOVuf/Pk5cM6ys3fmkGvJXku
	T3bEQyPf33I/RSuQ7AOt4klgxDEao4prvuZGQP0soDGI=
X-Received: by 2002:a05:600c:83c3:b0:4bc:3a74:5cd7 with SMTP id 5b1f17b1804b1-4bd936a9e18mr32536665e9.15.1797414826554;
        Wed, 16 Dec 2026 01:53:46 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:46 -0800 (PST)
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
Subject: [PATCH 04/13] arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU compatible for the NPU MMU
Date: Wed, 16 Dec 2026 10:53:34 +0100
Message-Id: <20261216095343.2504526-5-midgy971@gmail.com>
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

The NPU's MMU is the same v2 IOMMU as the other RK356x MMUs, which all
use "rockchip,rk3568-iommu". With the generic "rockchip,iommu" it binds
the v1 ops and their 32-bit DMA mask, so on a board with more than
4 GiB a page above 4 GiB is mapped at the wrong address.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index c366f9cd1..9d618b91c 100644
--- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
@@ -601,7 +601,7 @@ rknn_core_0: npu@fde40000 {
 	};
 
 	rknn_mmu_0: iommu@fde4b000 {
-		compatible = "rockchip,iommu";
+		compatible = "rockchip,rk3568-iommu";
 		reg = <0x0 0xfde4b000 0x0 0x40>;
 		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
 		clock-names = "aclk", "iface";
-- 
2.39.5

