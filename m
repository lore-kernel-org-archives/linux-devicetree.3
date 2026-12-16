Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414827;
	b=dFKSMl6mS9x3K7ooOBL94ob8DsOYeVmCik+t6jr4wasN0c2s7tu1GXsH4JmrvQK4CMiw
	 aNJoagwh9CEJ99XkL8rQcn59M6tZsqOPu3tJBA94Z6f25bllQMs7OxEONO8u4EMuhpkTl
	 LOy+Q8ipHkxGnv1/9PEnMIhcEAL8UXi/v4bCfGhq4a2pvc0rGNa79j2Ux9ThKu8P8+jy5
	 bp2P6/bfBedJd7XCdudfPmbi49T1nO5f8pBV1cIIjsvx/GIv0ipvUMVvDkdiKnXN16jny
	 5f5FXzC3lh2786ylez8e5B3gQ+qre981tbTmWKiiqdPqYxHNRKfE2oZzQ20nwbFenkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iSMd/S/AO4+J9xkqwhtUSXfKW/Wf5cixmT6Jx+X5Bwk=;
	b=cSSaPe4vqDIV8czWKf6ZQBGnbeiL/f603Rrod9EouG9opOeFYAuulg4AcF0hLeDPU7V5
	 E8SYwk/W/NDdJl8RB9a4mJFdijm9MmOK96AVR14jPbkYR7zJbP+pELVLXRpkeBw8DvA9A
	 ihr8q8ZJuFsCz0oujWf+Sj7o+NIz8cjjcea3YggENvt1UZU17CZXYDXU1smaR6Sq2QSMo
	 hQHwvr8PuyTYauCQDfYCED7Z59uQjUqQDA/hpRmOaQrFKHqQesK3NOMFA/V3xIy5PfPJ6
	 Wjlb70LSojon8HtsL8SbAEoQ/TEXLay+/fLOYaHoFoaCBsEwZFFmDElR5REp5CAlgnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gBYe4CRI;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE992606A32F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:53:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE992606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gBYe4CRI
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so14721675e9.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414825; x=1798019625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iSMd/S/AO4+J9xkqwhtUSXfKW/Wf5cixmT6Jx+X5Bwk=;
        b=gBYe4CRIg67C4cW3ELw4A00pXHZSK/lfrZq7tG7rmR3qYgrrK9uuhN3JHZwmYHn3UC
         1t2y5PcxBm+F6edi2+PajX5CDhQipbFOy6kBmHJmB4NTn6tndmZykP4upZtRA4oWe1I+
         kXY85VhgIj/jjuOWO0gtYublM0fdCBHNedVg2YnvgG6mtlYWAT0lRRgi9w4EoEwAmq7p
         La7RZ0InyCCpidlNX8c+A4f8si2Q8jJIRSNsn3WwFJU6UQS/nEXa68Eh783TULUIvwaL
         /EEvSY0308ulNfjFjNp0Fl5zxQI4XHzaCLo7YkvTes903tiWm/PNVM9yQd04Y/W8NMXr
         mBNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414825; x=1798019625;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iSMd/S/AO4+J9xkqwhtUSXfKW/Wf5cixmT6Jx+X5Bwk=;
        b=eg9/xSPRrISq9P91t6/ylOoo2cMYKTOocJtRwUJI9o4h/sdNEUsRBRUmTRePA2BmCY
         +EgpCssIpPPMJjq6f1H/VdKKeAUvsFxGiHvur0h+WbGvObzuvIs9ljx/1xHN2qS71gfb
         3Ug+FBILNr6Fsm3WOgvmysaWiky9nPmSnZhpDRfiKlB9Vgw5MqEOjyMqtiE2SkqcpM3V
         WB/xx4dxsOea9EAjinfWTJVG4N1c98ghK2rSHQGkPKWv6ZeO+MTwiUkQvUvl5DM3Wmb3
         6sZwfYJfIvIiJw/bsjVmxmkdJ1zo+y9iX7SsNVbSZJgLB3eGEadqaV/MbV+zFXSSXVFX
         IqLw==
X-Forwarded-Encrypted: i=1; AL+hErFUadKv9Ew3cYqOzm5C1+PP3v0MPBAx1WJre0l+KTc/TH8jrKBM9U1MsP8c9vkKi/fGjnEJiyFwUEKV@vger.kernel.org
X-Gm-Message-State: AB4q+uECe0RHtn7hubox8WhYvYJKVjQFWZ5U1hFQimtuhhWjOrg+eBbn
	T0kF5gnxb76xX8dMKcMpflRod4Ax9C9pgVe0HkM41V+O8ZsrJe77mtmpRp8DOdnd
X-Gm-Gg: AZFdTZdrsxOgm8GWDhncsOA8Okv/oT1H5XgQI4w2jStOdmQmtil/RxaBX+1MMQ+GWMN
	VWpPBO9j6f0v02wFyEMNuV0xHgy0xBrtHDnEcqmOyE1SXltRzQdXw7dtRVcOqJFFC6fXM7dHtO2
	loLSf7/8MYIe6sQvBMi7TC54K7hF20D+sl07yx6YIA6kC2CqDw/dohJ9EoTtwT/ecL1peXYqnWK
	JVNd5lt1pl0CvaT/fGY8fo8iJmp3atl1FWkCEokLQ+I+GDb9JsOfQ0uEwKUa7nH8B1of4CJDTRV
	WZVTksMTtnAcdVL549N7Rnit27Jrh8jXka00skF1NPKiX/l7CiARJhFLdOBeJovRCAQbyMfmIxC
	mHWE6UnlM9nlYFAkQSO5QRjyKc1LL9a05tgjegPCt8ho05LDyUXXh5ZJUSW53qk4hhS0NuAv1Ye
	F5aZDnz7QzF2NBcb8i7/lDw10AMmmrGYfqVLXbutJOwkdsuU3qES9sviIc8o7N9lTJVY7j5j/qK
	H6doHp/lTH8H5USIuiGPQKaLQo0+lBMjr5eax2Luy2pvqNYFFElV8ZVwPWM9vmy6qsBZ3BfH9Ct
	PizpZXiwKjuxrs6uBsASbfRcZ6M6A9+58alPpmxIomO8I6TCjzmGN8pZs8ghfkMrH9pjoqVbHZ2
	iI+f4Ww8zTAsDj/IassQq
X-Received: by 2002:a05:600c:c16e:b0:4bc:2e67:cad4 with SMTP id 5b1f17b1804b1-4bd936d7c77mr29412275e9.33.1797414825399;
        Wed, 16 Dec 2026 01:53:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:45 -0800 (PST)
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
Subject: [PATCH 02/13] arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Date: Wed, 16 Dec 2026 10:53:32 +0100
Message-Id: <20261216095343.2504526-3-midgy971@gmail.com>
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

The RK3568 has an NVDLA-derived NPU at fde40000 with its own IOMMU at
fde4b000. Add both nodes (disabled by default) and the NPU power-domain
child under the PMU power-controller, in its own VD_NPU group.

pd_npu also gets PCLK_NPU_PRE: PD_NPU contains an APB NIU
(SRST_P_NPU_NIU) that needs this gateable non-critical clock.

Besides the SCMI compute clock, assign the CRU CLK_NPU to 200 MHz so the
NPU AXI bus clock comes up at 200 MHz rather than the 12 MHz boot
default (ACLK_NPU_PRE/ACLK_NPU are pure gates fed by CLK_NPU).

The power-domain deliberately carries no pm_qos: qos_npu sits behind
the NPU NoC, which is gated until the NPU is brought up, so a genpd
power-off QoS save would fault reading it.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index 1a4562df2..c366f9cd1 100644
--- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
@@ -512,6 +512,15 @@ power-domain@RK3568_PD_GPU {
 				#power-domain-cells = <0>;
 			};
 
+			/* These power domains are grouped by VD_NPU */
+			pd_npu: power-domain@RK3568_PD_NPU {
+				reg = <RK3568_PD_NPU>;
+				clocks = <&cru ACLK_NPU_PRE>,
+					 <&cru HCLK_NPU_PRE>,
+					 <&cru PCLK_NPU_PRE>;
+				#power-domain-cells = <0>;
+			};
+
 			/* These power domains are grouped by VD_LOGIC */
 			power-domain@RK3568_PD_VI {
 				reg = <RK3568_PD_VI>;
@@ -572,6 +581,36 @@ power-domain@RK3568_PD_RKVENC {
 		};
 	};
 
+	rknn_core_0: npu@fde40000 {
+		compatible = "rockchip,rk3568-rknn-core";
+		reg = <0x0 0xfde40000 0x0 0x1000>,
+		      <0x0 0xfde41000 0x0 0x1000>,
+		      <0x0 0xfde43000 0x0 0x1000>;
+		reg-names = "pc", "cna", "core";
+		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
+		clocks = <&cru ACLK_NPU>, <&cru HCLK_NPU>,
+			 <&scmi_clk SCMI_CLK_NPU>, <&cru PCLK_NPU_PRE>;
+		clock-names = "aclk", "hclk", "npu", "pclk";
+		assigned-clocks = <&scmi_clk SCMI_CLK_NPU>, <&cru CLK_NPU>;
+		assigned-clock-rates = <200000000>, <200000000>;
+		resets = <&cru SRST_A_NPU>, <&cru SRST_H_NPU>;
+		reset-names = "srst_a", "srst_h";
+		power-domains = <&power RK3568_PD_NPU>;
+		iommus = <&rknn_mmu_0>;
+		status = "disabled";
+	};
+
+	rknn_mmu_0: iommu@fde4b000 {
+		compatible = "rockchip,iommu";
+		reg = <0x0 0xfde4b000 0x0 0x40>;
+		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
+		clock-names = "aclk", "iface";
+		clocks = <&cru ACLK_NPU>, <&cru HCLK_NPU>;
+		power-domains = <&power RK3568_PD_NPU>;
+		#iommu-cells = <0>;
+		status = "disabled";
+	};
+
 	gpu: gpu@fde60000 {
 		compatible = "rockchip,rk3568-mali", "arm,mali-bifrost";
 		reg = <0x0 0xfde60000 0x0 0x4000>;
-- 
2.39.5

