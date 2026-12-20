Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808397;
	b=CPTQfWabPtn8rUTXkhIQVCZ8HOkhEjHA+MWSufD8f0h2lvaGLbSk4j9XqO1FhQ9aA5k4
	 xFLjOQXriWUHN1ivH+J5EDC6Bl6NL26lyslPkY6b5Pb6ITnDYRBNaq5bs/qs6FU0d0UTA
	 8x8U+Gcpziw9hkhY3ljPoLbB4mZXlCYmNCFPrzx1l+w10Cc7E2tWSdiIeQdr2tCaU+zJi
	 eYCpOcXLAILr8ny9i4HNJLsyrPkEuwQrk6ALPOKGfVt8FV452sQN2ePuG9i7oeAHJsgIv
	 W3ExgsOhOoFFiEUeMeedIHDrjPCY+tFtlzDG97ikorHhdHzg2OQq7HVzga7IIQt7gNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
	b=tM3eqPpFsvy+dXHDN18nqiPqch4QwRkVu8HnGLTqXyQ8ZolTKVR84QpAq+V4dFIYWVQq
	 BwgvfxcdHw6GLbzHQb062NcJYbwquvRUaXMiZoyrgYnNyYDQeTCC53oeEvR/UShMUjdJj
	 QeGqSjAMq9wyMXYaX3p91UNq7cO354yr6WZB2Mnwvhh5p8CkPZkfM3Zv8IpbFGB9YJc2J
	 WKVBWNDTBhY8qj7EC6SrhXIajBoOOfKMoU+QzFG241hSzcXyMSqdHebmZUR1X6IUOjhpP
	 MjgU+gG7v8BaBKB6qNIABEIrfTBPT8edoHM6VrlyBhVxYDx/SuhG6hbgGUenmsPy2aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P+4IlYQ9;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 579B6606A681
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 23:13:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 579B6606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P+4IlYQ9
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so25088775e9.0
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 15:13:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808396; x=1798413196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
        b=P+4IlYQ9/Fxn6+nXFYY0iyzt9IwzEoGMewAIIZs1n40luSbfzMdIdOcZOKIGv0QjMk
         CxL15K/R2GuNVVuUYLV69ST6AeCQRH9DWMbj+F74dp5ZvF0h4fyRsP7MYwsVonnE82T8
         ARaB3w8UP1KM8/zddujOxnqRirrr87/bK3BNAuNOiZiGiV26jLLWF5ym7I/08CBC/GGb
         oLW8IGottOl+cPAEEg5rpE/m5IAkvUyt2HRZfYILqBZ1fgGANCMFhZoOvYrwOQVJfgP2
         iGSPFk+IsQvJMYKb1mMQzj/rkefUtiic4PJF0n1bxzlbmaTJ4Ga8U/N8Hfa9nj6Wejcm
         m3jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808396; x=1798413196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
        b=m0I1FBNARnLktPuwY+eeXgdferpqLTKnHuCjeMNKLFP3LbkO5A2Uua96q0BtRs8eFx
         ot2iHtb7irtSTo4ymwSSjE1OS9K0XBM6e0lOhoKEc0xrcYMjeLu15+WTJPilU3VNgB7j
         jXcAY5ovDO6sLJqqMNaskd3vpA1FtWio2afVyqfOI22tCMmUfJwLSVnn6b8QjPjAZTnT
         gxu8Ay4kYJ8jiYoIfWMIbvH9dxbG4wRVMAIIlmUCkJETjzDh6qPaBDjfn3/GUxQCYxTo
         nY4gZc4JilYATyUyK96Redq78hJT7EdcvSbzndchako7p6I5EJmOdTd9k7HXH9irYILI
         40/A==
X-Forwarded-Encrypted: i=1; AL+hErEoteJez+zyhapL1hNvKKf+PfRiegJGQeFQg7aatH3voca7xayJ05hZcjEpWCH82Jncxp/UnUhskECn@vger.kernel.org
X-Gm-Message-State: AB4q+uENQxbHhmJB/xPN1zUVNLhfVkTnFxsYxajpkvRlMZsivLO6CzCu
	3+WB5a9psJsvGgYhDtPmYCi0Rbh27cbB54+cMkuneOQUo+BYC9KaUHD1
X-Gm-Gg: AZFdTZdu19T2nw2xGpBTzo+CmNACHlhN+S8S4GeZ/pMvPt5yEizDP82miC3KWHEIvts
	Jd1U44j61BhcBwqerVUR16awHEbSDyxk+aulIqWq3lnsL4Kbo36/bfpLZvNEirpll/PsO2kTq50
	blacmRZtLJRp8OVMYApAdZnfKAAli4Cv43kXnaRunwCnrl/QY74NH1SYSMAE/mJyg7kWggfCrrO
	wGrvyoFDPEUZC0ARRhrUO8lR/ElaOURwQV2EgEO41FDFms6X798A7BZ2B/kuaAP1IC2w1XV1jUP
	RBvYmAMbNPt5gHi4Q7yycNwv4Fe5PcpzZG4TTIDZpCHvgKmFJf9GoFr8xZ4dXznUDVPgIaHJGf4
	wLaHFBlE23LypgOqYRkolS27IpGpEZ0ekprcKYKEtpvUkuAb7TWct7PaU5YTZZcwpY8w41kXer0
	A2Uf2cN0wEq4QYE+0CpfXSHUWefcYnNUgx4SelMqxJwwC8Np67WLk4dwzAAL3a8BaC/sJPHpXFe
	m67mFI7VnURAhr1/SGXFEm4RQnSoKp4gI/jAn8PS7wLLLPZGHfEZqawC02VFlqfqZrx5fEM2p6M
	98h0SmwX2HZGmjBDte4Ogd/Qhz3fJpUqUA/+euBydrHNc3a5ndVAfaeaN8kRU7AbKY8TRN0x1K0
	7a1YDHJcTi5cpbiHmGNxxspvw
X-Received: by 2002:a05:600c:198f:b0:4bb:a602:6c8b with SMTP id 5b1f17b1804b1-4bdb253c88fmr97275555e9.14.1797808395658;
        Sun, 20 Dec 2026 15:13:15 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:15 -0800 (PST)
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
Subject: [PATCH v9 07/13] accel: rocket: Add RK3568 SoC support
Date: Mon, 21 Dec 2026 00:13:02 +0100
Message-Id: <20261220231308.40951-8-midgy971@gmail.com>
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

The RK3568 has a single core of the same NVDLA-derived NPU IP as the
RK3588, with a 32-bit AXI master.  Add rk3568_soc_data and its
compatible.

Unlike the RK3588, the RK3568 NPU's compute clock is a PVTPLL managed by
TF-A via SCMI; leave its rate to the device tree (assigned-clocks) and
later to devfreq with an OPP table, as on the other SoCs, instead of
changing it at probe time.  The NPU works correctly at the 200 MHz
assigned in the device tree, with the power domain doing the power-up
and NoC de-idle, so no driver-side clock kick is needed.

Powering on and de-idling the NPU NoC are left to the power domain
(genpd), which performs them when the IOMMU supplier is resumed, so the
driver does not poke the PMU directly.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_drv.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index c2de13f6f..ac38dcde7 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -253,12 +253,18 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
+static const struct rocket_soc_data rk3568_soc_data = {
+	.num_cores = 1,
+	.dma_bits = 32,
+};
+
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
 };
 
 static const struct of_device_id dt_match[] = {
+	{ .compatible = "rockchip,rk3568-rknn-core", .data = &rk3568_soc_data },
 	{ .compatible = "rockchip,rk3588-rknn-core", .data = &rk3588_soc_data },
 	{}
 };
-- 
2.39.5

