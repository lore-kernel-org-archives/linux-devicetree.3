Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808394;
	b=vRZfgRfpyYzgcgZ+cvItwPmJnl+3b1Ki0hOJMeV0e3OrPclYUN9rLtkw/BeROO0cYEEC
	 FeT8K8e7lUCP4FJey8fPwIjGxC5hBflxw/uEEszj6aF2oYue6OzLgwtOfum4dvhC6RieC
	 fCm42ydekfT04lFZFePisgbD7N10wTKcZqZmT2eSDmi4Ki3yARka2cIGezGWwPv14ccmh
	 2ejABhuv1ywVCOCMQeuCbtTC8ccUjCsCT2WMqfbg4NrmB+1bzhs4EvMd/DUOK/PDsJ8my
	 7G7S1FwMOmyZxdsw0rRuraoBA6j3JseQrh/EgSwDctWkPRihUA8tYDSE/C9lcx1cxIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wT87b28bubWHF16AKmzcf92VLuNrN0wkFoHkiIyzO5Q=;
	b=v/JK5K5+/9/ruUsivZjdLQ1pdHFZydAERm1tMm0t//5+T3sL5BtYkUJnOG2kN1O9FKMi
	 e7lLhnVFMvcUg9Y/W9TjDstlAqPvkkNtqRBrIlLnDoCKtX5ux/hCOzZ9o5UgquQEJcr7q
	 XR5T1SEQ+PvchgNDV/qztSS7MKnHrEibyUe8n6hOkmhAEbv4QRDAR6V2n2IP3VYxn/um2
	 G++Cg8dimTFmH8Q99Ya4UPYeKnfjeXkIErlA6CQVWuRHhm/6z7MyBtfVjg5MKMlK53VHp
	 6WAj5EZ9xwvpyPpGXaPGRq/wPMatxV2db0Xj5vFb7Ap/7ovA3dXNHqXT4NgomoF4kkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=niD117gS;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9606E606A690
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 23:13:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9606E606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=niD117gS
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso894900f8f.1
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 15:13:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808393; x=1798413193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wT87b28bubWHF16AKmzcf92VLuNrN0wkFoHkiIyzO5Q=;
        b=niD117gS+UPqUCPLVJnyHgpBq9fnArkkrXbmc/vofOXTOhyl0P9mgLhvBQhzvqYYIl
         lKkF+kG2j5HU6DAnLrbGUKUpJQL5lGy1plxxlFlZJ1Z2ELJedoxuucdP8l8QNHabf5EU
         KuM8KKH+EpJguwXBml6o8ZYbTO66+8W4iZazFX1MoRArmYsi68uQi0zikTlak//yX+tl
         sWgAqfTkV3KARIXwrWwnvf2UU0Jwy3A8SKRP5zE7mL87UD9gtZMjEHllTID1bMBQjO1C
         wqRos9CTwSBjaURPxXGOv3MKTZogTMlpq3d1SRCst6bfKLboc2sR87KKpCC4ZO8uif7N
         Vk9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808393; x=1798413193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wT87b28bubWHF16AKmzcf92VLuNrN0wkFoHkiIyzO5Q=;
        b=WzciYNGJZkVnd5OVTI0YD3y/WSWZunzHy8olT4bMspbX4doeZW+v1PgUoK/sxRSuBV
         lzVSxu762X5QMMTT7ssCw1c3Mm8KYdx0uBb6Zosgw3D7Ghnfn9zPoJytzvNWmOIFmrFp
         EiWM33Wif09LgFAheyLFdXeG4GoqYBQxtDvP1iXxDtfdXOJMXD3FSQEuQrovQK7RT8zT
         hAaiF7o67X6NBHK7Ct6fHLvf+eFLtQ80u+D3JxS2rgAKabvNlZpRI3LlYQ3uUlaspw66
         icJp32I4VFvutdejwDKfQE5qGrH+SBp5dzQ69BxepJc79irCgPsF4Edlh7MY+31HU0DX
         udtw==
X-Forwarded-Encrypted: i=1; AL+hErFfRjiCoYyej4UGHTX+pz3CISH/F5a+5yf/J4u8GPRZS7Ahajlqe4o+SAaK16p82Ny3LjiKPGH+CeZD@vger.kernel.org
X-Gm-Message-State: AB4q+uEYEqYygThLHQWSCRgq5NbeqC5HveIrbr7K0IvX6sGHeO5N9ur+
	kVzD9YHiGLm1SGEEvDfv8/1lqKr3MB6pvvyRbwyCwEyhw7kMPGeIpqC8
X-Gm-Gg: AZFdTZeQykejQ4zN9JezuHpVRFIMvVf/k7fki04Af0Ot/SlJg/cF0P7T7z5JiDp6DTu
	uTg1mKQYnt9e6m6prfp4poxTZRQ6b7KQDi/FHpPM3nchtIfw0zlnjkg+TVwwXef+JH3dN1D0eZd
	07Xsfc/OlpMoEPUT+mlJ6mVwPNBjgzxgNHcc019cqL6u4JOYQgAWOcopUxax3vZBqDl6uKdE0A7
	XtjihXWLXnW7AmPUTtG/RDXFDez53aPMLVZ2P2adqz+2/R7J5L3yxEgewDpCOc8gdnmUj9knm8U
	NzTD06mIQTOuc8/QmP3Y5RNSnrouEVrquhB5SBKSTJMYEvtpPTlg+OJUAOcoDWxbEPAyCY/RcYd
	zx4OiqWrABH4TRk0gRgBLjsMvXh4i6X69p+t7fxKDODj4GC8p9LeOOp8aIAjbsTM7EOcB33U/V4
	/iFY3CVGYM0ZDNfsntdImgAQUzgDt7zWF+ZEu3PHVMi8gS/B7rOE2go5JuUcz1lVVi/Pm1J9OH8
	HaB/ZOEidKoDtDojdZUzPqTl3GK60ggGPuWcSGT7CrVYcDmlVTyc3O3kz3Gqaoq1dNeuhpHzaF6
	5CB6U/L4o3kp6FZHwgRf8gbQaLxBZTR+Qsbk3CJkZWCrVyiqmLmLfVdalU3XKDEJ8OqVqNLu8+N
	W0RvA+hVzQdz0iHR919HzVJNg
X-Received: by 2002:a05:600c:198f:b0:4bd:9711:25ca with SMTP id 5b1f17b1804b1-4bdb2482212mr98840845e9.0.1797808392956;
        Sun, 20 Dec 2026 15:13:12 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:12 -0800 (PST)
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
Subject: [PATCH v9 04/13] arm64: dts: rockchip: rk356x: Use the NPU-specific IOMMU compatible for the NPU MMU
Date: Mon, 21 Dec 2026 00:12:59 +0100
Message-Id: <20261220231308.40951-5-midgy971@gmail.com>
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

The NPU's MMU is not the same revision as the other RK356x MMUs: per
Jonas Karlman and Chaoyi Chen (Rockchip), only the NPU and ISP MMUs are
an earlier (v1.0) revision whose page walkers fetch the DTE/PT through
a 32-bit bus; the v2 MMUs (VOP, VPU, ...) behind the generic
rockchip,rk3568-iommu compatible support 40-bit DTE/PT addresses and
work fine above 4 GiB (verified with Fluster on an 8 GiB RK3568).

So give the NPU MMU its own compatible, rockchip,rk3568-npu-iommu, and
add it to the rockchip,iommu binding.  Leave rockchip,rk3568-iommu
untouched: RK3576/RK3588 DT nodes list it as a fallback compatible and
must keep the plain v2 behavior.  (The ISP MMU has the same limitation
and can use the new compatible when its DT node is added.)

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml | 3 +++
 arch/arm64/boot/dts/rockchip/rk3568.dtsi                    | 2 +-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
index 6ce41d11f..2c275d59d 100644
--- a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
@@ -23,6 +23,9 @@ properties:
       - enum:
           - rockchip,iommu
           - rockchip,rk3568-iommu
+          # NPU/ISP MMUs are an earlier revision whose page walkers fetch
+          # DTE/PT through a 32-bit bus (see rk3568-npu-iommu in the driver)
+          - rockchip,rk3568-npu-iommu
       - items:
           - enum:
               - rockchip,rk3576-iommu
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

