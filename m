Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947089;
	b=Oe1Rdzff53uOLfzSFU/stslP6P/38oeC7VhxB/wI870K1qW/kvbQWHhy4o6/5D84aep0
	 cn4qsPqLRA/O8asU6fXc7MY9WYB6fCsV4b9lQh6QmoCXAN4g8hz4KPah6ZOlTtY41RaSH
	 2pR9t9H7aUpZr3Z058VMsgJln9Dq9CJxi4fG0iNr/BxxktV8bGknhZTZhb1hNIoBHVvmz
	 27WaX/nJPB1/MuoGrZYNAy9+8s6z8/yzMGmm4ZrD2RGA+OkMb/RQi3sg/2nSP78rButvW
	 79K/UmAeFD5/l2mCHt6guOXTm3oeO6bgU0tPwaW9vGbD3OYnWWBvV/gGyZfX6a7LcqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dS2lr5Di74uO2WKHQrQVJjsToPU+PQReYnCrxUrJpJw=;
	b=gGTNgcRATe7XD9hlcUkUVWVmxcsNvDAUSJ5Bb8Yx1bpLcyudl3xXimeX3KFYk5NTLq9b
	 WI3/UWM/SpR6n3g6PWAher14S7OXLZr7qqBB1pKrDCChIQP4OAIwJc4JzcPssS0BiCEkh
	 2PvGatZtwg4h3EbQQKoDrSs7cmlRiWYnqvbBKDi58nGEsXk3Ci3ThT4Da83ueiK5J81hG
	 wL6BesAUPk/i6kdT3DxPc+GotNQiwaC2NnaAgg1Iw9+EFx55HLVsRmWVPdZaHsprvvWVD
	 PbdaQWbAKBreSh4Kx46y9HMNfphNNrngB+AympGv0N84fDhXm/sQSog99ec7z0V5LQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=anWVTmGW;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4190D60A380D
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 13:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4190D60A380D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=anWVTmGW
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so6623585e9.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 05:44:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947088; x=1798551888; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dS2lr5Di74uO2WKHQrQVJjsToPU+PQReYnCrxUrJpJw=;
        b=anWVTmGW6RsLq5pkQh7/w1Y01nhvV9j+XgkdVQmiILQ91H/dbHDBJVlcG4nUnSmRUR
         RDczExe3Q/6TuCJKLyXLPmb2D/FoaVgFduzHDEYWC9hpk8qL3JQnOztrGa1Oqm79Vjvt
         R0wbr6VnWpdZ3h/x0HEGvQu2e9rhXigJ2rqF3wsuNfH7mde029QeFdNvVGgBw3L1rRJl
         DAXp9o5oo7F9kLTh6jyF0Q4KrB2AVCZfJBS4LDb6f/3sbIwIzvg62G+9y4IjkScTHtoi
         aP/lQeTrf/aPPU1Bxb00UYgGoKBMdRg9/8f15pqWJwOYln7r5AyoJsSDIExttHxXwYIj
         0mQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947088; x=1798551888;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dS2lr5Di74uO2WKHQrQVJjsToPU+PQReYnCrxUrJpJw=;
        b=qu3DmawulEQf5YsNioPrafXzTA8bHWGq5WSBtpWcUmWRG/UzQ3kI7rSthIvSEEmBMV
         dM2cRAWepco987D6r0hi9hApL5S5aC0Jgid8uLEmzppSUUOCSlxav8oDmb6M5MX69Kjq
         FB7oQRYC9vo7GEkdqLpJtS/FthLWnWecn6Q6icb75cgwVvG+x1NGyniutjicPptikJRV
         egIDuo8GqNubcz6MwtYZvIIUg5vv1a7At1hcF8VzRzQaWoHm3FIupNtUXPzOP/Mf4NL8
         1TphZJWrMOYwSLKZZidZpIFVgnHGaIwQaXdFyiRT5fAXoFTKnOCvVkzACG9randt0sTa
         kjIg==
X-Forwarded-Encrypted: i=1; AL+hErHROCHaHu/VgTT4tZM/d1INQcAoAHAGc48sA8VMBtU+QaCoFcvQ1MVT5XS8zEmGqM+0GdShTyNte9Qc@vger.kernel.org
X-Gm-Message-State: AB4q+uEkOCUASRKcw5KrJ4XJHVAPhhV/EZ3D2VMvOE1ahYfE2Hh3DvCu
	gSNQLUpWls+RzdhG9k2z79BH6ETVf8j92pc8yOzo5fe5ZYTIn6E9HanT
X-Gm-Gg: AZFdTZcZ8tX3/jVJeSOLH/fqhxvCyoHzbNGb3MwjAVQ+J6v+dWQBgX5MhtxZKkQ1Rn6
	cUz0+QnR6qZnGIZqDYAbPVAswSOf+kE9CYTssAOeuJxIkLUNiEblW3VwK5wDeu4FhoQN3YXjLHx
	IcoRXli7Y1xOGoaaY4lqEY3QQ7Ma2joZ0AoK3iWeme2zSqaMqKPC6VHlOXqDAswmPfdPVSeZTse
	VwrTzC2ubnToL9ErxyZCEe2nnSTAlT1szoWsvOKlCJ+3Vq6RvvLhIV7XpDDa1euGzMfJScXn2Y3
	ImgUhjetS+qb/sVSzOSoDCx6qLSyTqUaynTVVNHaE6ThjzoEN7HfngIJjzQiS3RDe+SUuFP391g
	MrcUVYquost+WsARInWqpJwTQBTabt200VrbSSSqODBX7OausgTKPhscV1eUAv9nJcJnY8M10hL
	XX+45+OqKbINqyTClQQ9f1BHRBDHFAppvFJDDkNgMzNmu+67X2W6xAJQtA6hTW7z6pw9DXh5ffl
	cVN4/lPOHORtqWlKjmTxsl8zgxNxeM85ydNIVH3vBlrv/i9sFDbWrwMFT/VEfGsKSJBLEt2H0Lc
	/tOGUjIy3OCnlK/lU2B8TYD46xShj+tf/A/BTeVNlDUiUMTVJpUPqzLrFyvQ+vMiEDhQpt7SfjC
	+kuiRgkdwoSliPWEYnxe7
X-Received: by 2002:a05:600c:34cc:b0:4bd:c57c:ed15 with SMTP id 5b1f17b1804b1-4bdd0107caemr36873865e9.14.1797947087571;
        Tue, 22 Dec 2026 05:44:47 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm19280295f8f.58.2026.12.22.05.44.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:47 -0800 (PST)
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
Subject: [PATCH v13 05/05] arm64: dts: rockchip: rk3568: Use the NPU-specific IOMMU compatible for the NPU MMU
Date: Tue, 22 Dec 2026 14:44:43 +0100
Message-Id: <20261222134443.120120-6-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222134443.120120-1-midgy971@gmail.com>
References: <20261222134443.120120-1-midgy971@gmail.com>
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

Give the RK3568 NPU MMU (rknn_mmu_0) its own compatible,
rockchip,rk3568-npu-iommu, so the IOMMU driver can keep its page tables
below 4 GiB (the v1 page walker is a 32-bit AXI master).

List "rockchip,iommu" as a fallback compatible so the node stays bound
to the generic v1 ops even when the driver entry for the new compatible
is not present (e.g. when only this DT series is applied), instead of
deferring forever without an IOMMU.

Link: https://lore.kernel.org/r/5663593b-2c53-4632-ad2c-db9efa8e9ab2@rock-chips.com/

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
index 185595250..26138f859 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
@@ -43,7 +43,7 @@ rknn_core_0: npu@fde40000 {
 	};
 
 	rknn_mmu_0: iommu@fde4b000 {
-		compatible = "rockchip,iommu";
+		compatible = "rockchip,rk3568-npu-iommu", "rockchip,iommu";
 		reg = <0x0 0xfde4b000 0x0 0x40>;
 		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
 		clock-names = "aclk", "iface";
-- 
2.39.5

