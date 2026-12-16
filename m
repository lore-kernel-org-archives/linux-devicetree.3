Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408710;
	b=NfF3aqwHG1lhpmvEIqTacwOdcjABIuRpD+JueMBFFu1JsxTt1JxMjF03gw2jYQ2y9TRo
	 9QB4WUNFn2kuUF4SHj7yZKFEE9VfRyEn2W0+PPuPg3J7t//mYTdWHHWm6p/NDB4KP92Jj
	 GeaV4Z2tguGf+6+PJ863DJCm8V4fcMi3izxkoRl4IPrl3en1NjYs9EVQzZL2E085+6hek
	 Yb1REnR1SGUZFx0lqzpCccq30vkUY0s2ddmktWblisOr1P2J3b0PQz6CSNZgZ7jh1Xmsb
	 Ve299ByMpX7xF41bQxnjMJHe+gudI0FTpQyJ47IXaRk4nLJQ5B5J/ppeV1KRZhCEAjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hoCZECPIuMrtVwu04y9xmWUBJzcSTOeZSnesgqWH+30=;
	b=MJpXy2+XfAokCL1i2+ZDWpoQ4w9jvPH3vaZaRdSwroaUKGzxyZFuqeF/xlNdZW/WvBVg
	 XbOw3btIOMSpgOyjx8t80yFofZ22sOWCoM8FLJmKpZKHUxot+wPVcrgemkWW3h/+W2ZaV
	 7mC+5uZF4z1K7srnAJPCxs37eVfXGfk96MISTu3h/MBthSYH3LMRvtzwPbgI9ZweVEc/T
	 xEdGm/Rn8PB+m5LCe46PjQdSP/8AKI9gMoZy0WKT1iXCU1nTKG31M+B6FhDvdaHzb2QOl
	 /PYdAMV8a7vLBsSNHe/jAmMKjvXtILV2aI7X3FZWDjXm3elSOUnM6z5eV5U0eXD/PXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s4AoeHOv;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A329606A692
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:11:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A329606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s4AoeHOv
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-490d59c3edaso1036355f8f.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408708; x=1798013508; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hoCZECPIuMrtVwu04y9xmWUBJzcSTOeZSnesgqWH+30=;
        b=s4AoeHOv1iQWkTpHqejj4IIAgb19U6Kcg8sHDc09RDh2iqosFEJVsRi0OKYBDuwEfU
         +lAyOMt9d0i9jt6HT5GRsl9TZAPlgLfoOJOhBk/ikMyhqwjq12NecB2EmdRJObSZH+3O
         xGZ/QYxWcu56i2zKg+sYXkxEfiE41dqmkghIMJbjjASaGMl3rulJzBW65lUZo647xjR8
         f1L9mNCPS0ULaZqJeYmFpaqxWVMKAZKx/UUJud6u5V9U3sw3c6U2aSwL9nHLJ2WxRPnu
         Kca/MwCaGfhPg/jPTpBiSTncX+96cG/h3VvLV3L8851ixuB+Lmey5DL8VNAQHdbX0OVm
         FRrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408708; x=1798013508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hoCZECPIuMrtVwu04y9xmWUBJzcSTOeZSnesgqWH+30=;
        b=MmJtrgkPaj3fJFvhDeJbekKgwX5HLMVAIeXD+7oWOVSDisleGAt1o/2S8tzYCAhsJ7
         JHD0INpAOSkxzgqy+bqesV0/0lwSGUbeqUdLO6PDlXnhuj74ohB3LscneDoL7NhRx/tI
         s1XBKWTXw9xsK2KOhoKyHRnfthWisupY7Uy9yn/yJcX823WLqEIBT6HQ/KAANfFTcVcM
         9ZUQsiv7r/EXx6SX8GbX+BqPd7fSt3TMoKMCze8y3wxs104u71uLEC5coGaXvZby92IM
         cJDAaxjffjzCo+6MCu3LVFNEoCxzmi2Lnt/ZA5/jkhN8S8xdebv8OLT7bElNeJoUBtLi
         vM1A==
X-Forwarded-Encrypted: i=1; AL+hErHg/FID8vSTmIwVs/JFo5UFUpJgS8458TP9r6cernd6TyCLIzXhI7m4MffAp+I2gpibwfreHpXwtOyq@vger.kernel.org
X-Gm-Message-State: AB4q+uF/4xzxnkfYu+NlkccvCekYSu/Fj/x7c2aFV6NPLvpx+GbP3eu4
	fTnFmu75WhbGQishR3/Wkv31gQDalPsTsKyt2J7QFsvuRobRhuBGkSrC
X-Gm-Gg: AZFdTZe/bZLYyENNG28rGTrFLyZBYjQYWq0DNB65/X751nzIzNq1nZBMIuGe5FhoFJ0
	723Js5naRBpLoKj4ItK7zhT4fsf9HJBh2D75td27HOXxwViXSdgBOl02DiEeUYRo0ugFouu66Gl
	h6oClYGuNlIiZq77zFiO9AehuT8AxVpy1Pindmn3yGh+GSyxlLOHFchSqoQvXwE/SyXQbIZT6Eq
	IigbDVIL11kUS8LAt3N4QaCtBjexINRYOyWW8gAVAzaHTQO+QFMglmdvXpJ7leO/eG/5zr29DXy
	Q4b0lrWzqh+CUSW7nmQZZtiK7AAhrFjbp565gkraOayqC5j0Vn6mOqk5vmwfS7kBdtjP67nGgbW
	UBdRl3wsOIwQth2MgEChJtGluQbl/M24BlZDeCvvMZKOdINYuSaIul1OqN9Ku4BRsDi8Z0xMRey
	4vhaoO78vvBX8FTHIjMQV7cE9zryf0rW1TGCh2UB5ca1YYvgRwuxv2eQncboQwxk5qfLP0bXBOw
	P6o5AW2KZQnuvkc0+Upi0oz3Cu7jvpm82GzB7WaNeklCX3/bfPkvBqM/JYiKU0qZrbB7AYPW0k+
	d9fYylb+UCAin02s/MD0pR4lKYDmytDrPDrt6XDI/2rgcxENsGjwg4XstF9ZxgxIb4H558Sskh4
	6eKXr88Y7PyzoSEPsKNBq
X-Received: by 2002:a05:6000:2310:b0:4e1:419c:c1c0 with SMTP id ffacd0b85a97d-4ea83b8465dmr2479194f8f.22.1797408707819;
        Wed, 16 Dec 2026 00:11:47 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:47 -0800 (PST)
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
Subject: [PATCH 03/13] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Wed, 16 Dec 2026 09:11:33 +0100
Message-Id: <20261216081143.2332759-5-midgy971@gmail.com>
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

Enable the NPU and its IOMMU on ROCK 3B and wire vdd_npu as the NPU
power domain's domain-supply, so genpd brings the rail up and down with
the domain (the domain is marked need_regulator). The PVTPLL compute
clock is brought up later by the device tree's assigned-clocks.

vdd_npu is also marked regulator-boot-on and its minimum raised from
500 mV to 825 mV, the NPU's operating floor: the bootloader can
leave the rail at the 500 mV default, and PD_NPU must be able to power
the domain up from that state. regulator-enable-ramp-delay is set to
match regulator-ramp-delay now that the domain power-cycles the rail
dynamically.

The RK3568 NPU has no dedicated SRAM rail, so no sram-supply is added.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 .../arm64/boot/dts/rockchip/rk3568-rock-3b.dts | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
index b9f09087b..281d2c08d 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
@@ -383,10 +383,12 @@ regulator-state-mem {
 
 			vdd_npu: DCDC_REG4 {
 				regulator-name = "vdd_npu";
+				regulator-boot-on;
 				regulator-initial-mode = <0x2>;
-				regulator-min-microvolt = <500000>;
+				regulator-min-microvolt = <825000>;
 				regulator-max-microvolt = <1350000>;
 				regulator-ramp-delay = <6001>;
+				regulator-enable-ramp-delay = <6001>;
 
 				regulator-state-mem {
 					regulator-off-in-suspend;
@@ -852,3 +854,17 @@ vp0_out_hdmi: endpoint@ROCKCHIP_VOP2_EP_HDMI0 {
 		remote-endpoint = <&hdmi_in_vp0>;
 	};
 };
+
+&pd_npu {
+	domain-supply = <&vdd_npu>;
+};
+
+&rknn_core_0 {
+	npu-supply = <&vdd_npu>;
+	status = "okay";
+};
+
+&rknn_mmu_0 {
+	status = "okay";
+};
+
-- 
2.39.5

