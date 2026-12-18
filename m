Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797581400;
	b=JQhy29Nbqmci1H8eHKfoQcKt1IbgQz1cxXZRPVwv5Hb01zr9YKurtQ6mVnPCwSm86Kj8
	 I2zRBkx2ubHoRCbvgP6LbZhMA3rM/DMv8ijoD9ci6Brqgmpkx2JCSk9Ci85LWr4ZSJdec
	 1kRy2QbEzpSpV5DEs4LpgLLmyylcMO5+HSEncq9dHV5nnzKv3p609DltrRnCy+n0FiNaK
	 6cPK2WT/LyIoe0FhXUTtAPxoqcTWzIcccw+hWEiDzwoLebI+/AcQ3pGurLF95SBqYZKev
	 RxmyFwLFROX5oSiciUs+4N7JoU/gDwkXtE46OA7wRtC9+9xdoC3+gO79tCPfw3XkJ8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581400;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FKUvQx6wSp4OsfZccXjxWWXM4M/zh5diqIO14CrTVQQ=;
	b=yPHigOcAjmzwjvC/aaGQLHietThZr5traqayUpM9B0/PcmNKgm+wD8unBhvGbXK4mnci
	 yjDuzpfSarwYeNNGqKtfDRq3PUDICQulwzZTxvlZirzNBTe8u3AhpNBiol9E83was3DOz
	 ydsStk+W3k+wnKGb/iAPzyHWY45ZtCStV8/d0R+dAVGS+F0jRG77srSaKjtXIZ2JgkLeE
	 RBfK7wVu7UE6VbRddOZ1us9bREdj+zNDgYMi+xADC7E6EYYy1IGrXnDnfECt2LS8S0Mn4
	 tYJDifbp6286MUNhQ/muM6GnJ0kQOVhysjXfGAUYFiNs4XYxbh3Xojcjv5Id8Ph+y5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NnhWq8WL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE2BB606A339
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NnhWq8WL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797581400;
	b=NL7z6Hsicf3x8l3lYoiddk0tKZoPxA/ixaQfOwlQrs6dfN3R/k05cZGzcRBLmg263oz7
	 stw8x4d79WgDIOnGPrznMZmX4o5/7E7XMMPVYJ7f6WhhbI2M4fxB254+G5fQV5+ydg8q9
	 9KFCoQIL0Yz3+Ngg+AvOTJy7YnBOC1Yr/PC1H9blIV+RGMsI/M5ZbsogC816ILaf+JNS2
	 n/lmSNMQEl5fRHPNsTY5EjyS1BQbKTIW9elf4e0xb26fzz+HKIchmItZxuOUynYiFnFxC
	 j6Luf4wqRl3LZZq7CJZn+qIUM16qePDAlrl4t7cNbNDtnO3+xeDtzOtIfdFgodHJRKA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797581400;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FKUvQx6wSp4OsfZccXjxWWXM4M/zh5diqIO14CrTVQQ=;
	b=COfDAjOQBMdaO9FIXVwq3Ovljqf1lxcwF2rLtlSiK0uZhiqlRsahPR/amdzpNLlp5Oov
	 OHzuIqx1AZRMFaQsLxQaNYK5zEHpxEFVPu8FI0WaQznn9YvH1/4fTys5rmrIxBmlMOCHv
	 btLdRCk36VyUSsI15cm1mhewtpsidk9yWPavlfTDX3RjygWvae3vqN6QTSL50ppKS5dt5
	 GIAkvQX8sqjekRZTrjZP/P7YFVVmq1zcRTqSoDCvxngkTJJvUmojPCfmV/htbMIN1bGFN
	 2pW03xnsqI11suWTHNwhPpswdOXvAVFQ4YogkxzDaRW10Vy/hzwOQgV/heiES3+BtZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7C8D61F008B0;
	Fri, 18 Dec 2026 08:09:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797581400;
	bh=FKUvQx6wSp4OsfZccXjxWWXM4M/zh5diqIO14CrTVQQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NnhWq8WLunHswhJpbwl34Samr5mrC2bxsNKkcrDROs59EePkxlzMu7mRRpq3y6pS7
	 mUOC3EstuDzodi+JwXF8mRodN9MD2uX79x4Zve9v5FeZpqAESQ0IbK2owKFVh2y7eV
	 /P1vCrFHzBHmmhZmY5ZZeKfr3wBfmrsWfoI3PVLE+b30/ixyOm7EyaDj9+s24MYsZB
	 SIUUiPFjUhLPCDZkBp1FNfk6WY20PAcQw502c/yjjOsBa1K3pV4y0Ks4uy2uVsjUDa
	 Pd7GmrGQIVn0YtSxVTLUXq88D71H3qoGWFeSVnmLBB5ziJaUEJtb6PQgAcvpsQKc1E
	 6j03o8vTy5P6w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0C403496AD;
	Fri, 18 Dec 2026 08:09:59 +0000 (UTC)
From: Ao Xu via B4 Relay <devnull+ao.xu.amlogic.com@kernel.org>
Date: Fri, 18 Dec 2026 08:09:58 +0000
Subject: [PATCH 5/5] arm64: dts: amlogic: add RDMA interrupt to VPU nodes
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-meson-rdma-v1-5-274311e2dcf7@amlogic.com>
References: <20261218-meson-rdma-v1-0-274311e2dcf7@amlogic.com>
In-Reply-To: <20261218-meson-rdma-v1-0-274311e2dcf7@amlogic.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Ao Xu <ao.xu@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797581396; l=2005;
 i=ao.xu@amlogic.com; s=20261218; h=from:subject:message-id;
 bh=hIOBSOnOHs8ehMI1+3cqoU0ObDAPosobUKHOUHr+KTE=;
 b=wRU4dTy1HvIDo/fIEVR4IqVT2jrv30hoqzku4mmjxlZMSsj00sEkf9Ewdn3T+UOGyzoeaEZQ3
 anfqqe9HeQKDsXJxgqPd3BjM1pCdHdyORhjz/YPizpPeXCL7oVcrxod
X-Developer-Key: i=ao.xu@amlogic.com; a=ed25519;
 pk=duGfCOpxaKU6Z7ie8DKxuMHm87VSiFTXpNSxnh6xZbQ=
X-Endpoint-Received: by B4 Relay for ao.xu@amlogic.com/20261218 with
 auth_id=1920
X-Original-From: Ao Xu <ao.xu@amlogic.com>
Reply-To: ao.xu@amlogic.com
Content-Transfer-Encoding: 7bit

From: Ao Xu <ao.xu@amlogic.com>

The Amlogic VPU has a Register DMA (RDMA) that can automatically replay
register writes on VSYNC events. The RDMA completion interrupt is routed
to GIC SPI 89, separate from the VENC VSYNC interrupt on SPI 3.

Add the RDMA interrupt to the VPU nodes for G12 and GX SoC families and
name both interrupts, so the DRM driver can request the RDMA interrupt
by name when RDMA support is enabled.

Signed-off-by: Ao Xu <ao.xu@amlogic.com>
---
 arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi | 4 +++-
 arch/arm64/boot/dts/amlogic/meson-gx.dtsi         | 4 +++-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
index 434df25f6247..7c852a0df90f 100644
--- a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
@@ -2172,7 +2172,9 @@ vpu: vpu@ff900000 {
 			reg = <0x0 0xff900000 0x0 0x100000>,
 			      <0x0 0xff63c000 0x0 0x1000>;
 			reg-names = "vpu", "hhi";
-			interrupts = <GIC_SPI 3 IRQ_TYPE_EDGE_RISING>;
+			interrupts = <GIC_SPI 3 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 89 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "vsync", "rdma";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			amlogic,canvas = <&canvas>;
diff --git a/arch/arm64/boot/dts/amlogic/meson-gx.dtsi b/arch/arm64/boot/dts/amlogic/meson-gx.dtsi
index c1d8e81d95cb..b8f87b3a19c7 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gx.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gx.dtsi
@@ -655,7 +655,9 @@ vpu: vpu@d0100000 {
 			reg = <0x0 0xd0100000 0x0 0x100000>,
 			      <0x0 0xc883c000 0x0 0x1000>;
 			reg-names = "vpu", "hhi";
-			interrupts = <GIC_SPI 3 IRQ_TYPE_EDGE_RISING>;
+			interrupts = <GIC_SPI 3 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 89 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "vsync", "rdma";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			amlogic,canvas = <&canvas>;

-- 
2.53.0


