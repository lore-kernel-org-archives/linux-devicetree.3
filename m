Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466663;
	b=yJUhxTsKvSd/7KrUGTyAOtHW5VwxSvLRAcnOlwtTKgdJg3ftO55GxDE9hg46kY+YHcs1
	 W19ACBo6aXMzvVVxYt0f8+WXi8NDDHDX82jvbKPTteiC+qFPha6STwwCSeehgmaNdtuUZ
	 oeRKuiDW7dqL303JrHJy1U2hAifjmDIpOz+BLJlXOgQAcTrnG32RTzqQFIrcg2jewbOZW
	 YHPOi6eNw5RjxlpTPj34XPyEXxJbRR+zNtz5pY8O4KDTXWc2GiXxdwv1hwoqJt5t+wR7C
	 dDcNoLEiJ0F37azVA5Y05ZcyQ4NrBW+Z1fZeRKFtDIsFcnG8jNF/unBsRMhR3u02psQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=u4t+v31KSNytoOXPX35SSXJPtAFVP927f8DV2m6PYRw=;
	b=5Evk6JCtU1yXnznF7kzhTK0jiJxhD0m9A+DRYamvUprjJM2ruUeRsQJImceQ34HmRQtZ
	 z7SvweBXTEazAPFKRkDg0HB/MmcYzCbxYzk2babv4LmPKhskNXF4uiaHZEzBsAJpcj5Iy
	 0SMkFS6ZL27yx+2r31r9xmMqC+h3aewT3TKNtXttfIw28KBKQpuZ/K19eSSul1Tyv2mbm
	 scfaxSKdpUijQ7x7xaBGfWSPk5zxUL+lZn4wmuXZvnnUgOWK/wCQhmaudqwobuML3gMe0
	 twhwu9K6Ri2MrO7vnA8hWdaWY0bo9Q5LhAS/XJAh/4d7CVazIU8jgz8eurod8pnRLKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NFWR58Y8;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A28E6606A681
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A28E6606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NFWR58Y8
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so378194f8f.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466661; x=1798071461; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u4t+v31KSNytoOXPX35SSXJPtAFVP927f8DV2m6PYRw=;
        b=NFWR58Y89pIzAPfQp78BWteyUYEcFcxTrROyljSS3hmi62wT6Wp3rGve8x4WDGcNwQ
         YZzyF65ZMopByS5J7yAplEWY4moGke340VsJ9Y9amkMxCuYRVisCQRGI10RYp5XGRJfg
         xP+snYJNDWXLlA+ToMe81PBsXCpvBtnWMwmqnkq0Ja0kRDvOrUSWoy73nzRWGrvz8mt1
         8iMNyZ4kHn6sXp5rCLtBsznS4BjlcUdDHO/xmXGDMvvUr1x+fNG6I7bwRbVmbj/LUme3
         RfNXCUQUS0wCmDxr9w0wSU+beTu/5om5hfyFNlWvz7MUhxKWdgvvLt16LeqHgqtuBo0v
         ZRZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466661; x=1798071461;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u4t+v31KSNytoOXPX35SSXJPtAFVP927f8DV2m6PYRw=;
        b=kutRqs5nM2225gOpmV63k9ARBSoy+k3zbh8QyxVHZBsMSqYOb22ncUrsDnuRiwv/BK
         rE6o3BbL9a6vKaIx1ldM/XoW075jdIKsNGzIf+9CDTQH4HmIdqTtMV1N9LwYRyAc+UMO
         LfSqtyzjzWy3dObhEZS74ln8mp/+byD1jIv+s2kIA08RY71C0FaJZorFYTkCbAL04ru/
         MY0Vtb0JqoXaV5UIgyjXXg2Lw9gP3czaH4qIdxLr63G6d8ZDisHRyh4fc1dF0akzXjx/
         q2jlLQPLpXXtogFHsxa8uGe+SX9c41Yd6kXkzelsOB+vo+ETf50qSaCK+xIH1EPQKy8x
         5pCQ==
X-Forwarded-Encrypted: i=1; AL+hErHP14sbXWlBPjQ560MWQzc2JIjMYf+pav+J2WAPFWtrlkm/B8SzO3FevVYvIwfS/TEloVowc+u5z3zP@vger.kernel.org
X-Gm-Message-State: AB4q+uEKj/oSUQNiTvPAJQdUm0TVUED05k3z/deY2Z3zMTGorCSCv1LP
	LqY+SydM3XdtMfc4KykO7EeUwy7ga6GWPyVlVbGAy2kha+yW2al6uCfq
X-Gm-Gg: AZFdTZcwE58tr/oD5wpsL2JD550HVa1XpYeCJbxhJ90GiX2MuFXxM4+eM1411UKIPu5
	24w+Ed9PwMvjrcRSl5ksTW0jgb0seuLnRlc/3Pr34uyju+WS1T/bFbjsFTl0Xyn+16GhVF/pMQ0
	6/9BrAOnAXuF3D9WETljH7o+QAeqpUlR+AbGHtd3wcZnrxWlqSpnCEIDF+s/IzarYzEJB7kpeFO
	f6hjRLUVsN7UNS7HHoZwptzkp81HIjUXe1FBdOfPX1ayb/IuauQu++z6Tp9JyxYCHpUTr2qJVd/
	pCrRxcOO68z04vgH9uOA3l2eKk4N+6VYm0rPlwvaCmHApNeq1EqEjD1n/sgSjF2L9yrv5WotK7A
	X365me1X7AuztfR23yS9BDw8n4f+2CMxjHjLrKULkyBKkq1W8LPAmtVh2QJaS55QdxM9FxIwuiJ
	yo6RREblN8WU7bpbTxUxWNvj89N3IRhj/LoCF0TomBctvsOUrFxDvwhQU1oerFAFcEQciEbQj6w
	u/CoV5OMSrDJ99xMBg5NFK2UiEOzFRqhYW1kMqn/R65wjW27irpISalHvbn0kRONRQQ9PC98APx
	n81dqwJDMKEltqF3vB5R3ovLrtAp8dAyT3MjrbCeu33aWPXc9RWMo/wwe0s9eb2mKgEOSoJwDTm
	Db+1/h9om994ewMeH6J1Hbn0/
X-Received: by 2002:a05:6000:4a1a:b0:4e3:212b:2031 with SMTP id ffacd0b85a97d-4eb83cae112mr3832822f8f.10.1797466660991;
        Wed, 16 Dec 2026 16:17:40 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:40 -0800 (PST)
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
Subject: [PATCH v8 04/13] arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU compatible for the NPU MMU
Date: Thu, 17 Dec 2026 01:17:26 +0100
Message-Id: <20261217001735.3242899-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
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
index 99d297167..289f02aa8 100644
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

