Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947088;
	b=KH/5AiID4vxDFEXp+7jfgPblYpk1DX8dlhB3Eex1Is34umSzDY7Ndu1RXGxT6WwqNe+j
	 JTQoqPcUQJOuxd54H1YcA0U2QigKTwtFhvzgIRQSzbvh5Ehlz0HdL5BFeFQT/AGMDPiQv
	 IUvm/Z94xmPxQGZkCHIR9bRVo5HsaYgryv86+jYshDNwOHdxfQiRPFdcCxrFs0vFvoLva
	 jcHVo/y/vka0L3gW2+HWaYoAGx1jC6oMLx0i1vZFLxomDCO1s1cALjGZU/Is0Kt0V5ERb
	 Olp5y045TkW6Y7mBQ/Hg9MtabKMlC5c9MGL1VXMwnqePj16gf3Zi58AIKxWLxYRiLFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8BddDEVScljHnaq1PxE6BSd7avirLr8ELUySiAUvrVg=;
	b=f4DQx4+icPsjdfcPBCtcckpRd7wCx5PgoN2WwZrZL2kRhmRvHtwTUxH0D8Q0sTk/b5jV
	 V+vR+G2KvcSMnQrTmFJrblTauqJNprybgTN6EiWZK5BV8r+oB4hBYS+k+926BeiXe6dbP
	 a7nV6XgoD+4NPwF27nvn0s3jb1kXPSBipgJ8K0lhmYGfLFSii8TsyKe43GIUalJgGneB5
	 +xKcnmvaT2IhNaIzTEdnH6bB9Jy1aBL7KoPIDDxgQ9u6I2lkPOz0sfGGmO1vXcaG22FhN
	 t9mHYhMF9975V6WxGqfEB9nsv+oyJ9MvwHIawZyS5wkJFffrWPuE7IRnQsUShOk900Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jw4DyqoY;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CCA260A263D
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 13:44:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CCA260A263D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jw4DyqoY
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so8349225e9.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 05:44:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947087; x=1798551887; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8BddDEVScljHnaq1PxE6BSd7avirLr8ELUySiAUvrVg=;
        b=Jw4DyqoYKNCZc/buuEbbCcHrjW5uhbTjR8J03twmlvGa4VlL8Yzd9DkZgtEQi5FB3q
         6krSgMq01DyoWsOhLubBtsR54KvPlc7THY4uqT+zo1LRxNTio658TqBF++22GQ7MzC67
         ORpSuA5TlEiQjkRN/6aJ2EHwBYekwWNcoN440DxhgLHxY8ClSE9/mjjdhurYHMQCqeRu
         RYZQ3YtAzIap6xrL5DZOVcx2yZGkUO4ABHDvEQRgNICdMhxFBmc4l2Ud+TFjmXQ3Elkr
         nmBrQ6cC+djAvp/UR1JE+Y1JBCWadeKwcRJfT4sXlPBwKwAd8qRBzgnaKmE3qmJV+H6G
         cy/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947087; x=1798551887;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8BddDEVScljHnaq1PxE6BSd7avirLr8ELUySiAUvrVg=;
        b=gvk1e0gmOkZJR5OIQx7EltlojzDSOGG9vGZOO4IKXOemFzMykpmaP+m3peTKlVUJgy
         ligf2izCaLC8GLkmuncF/MOVxiamvsMknNUdcEpUgPG4PuIFt4A9xgOsIstRk+BbBKL+
         hWnFaK3TDVhcgG644bAE//r+oJ3jwUb6m9cLa3ItU4FzaeC91ixYx6EDxYQkYwIzDEgw
         qTeE4PVbMUKL92d6k1PoBkMH3UWeWm+dj70nNmqPppAT6iro5TvDLzQCKoSzo9CYVd1I
         TWhDS2OqH8zsH/q7om+YOUeeFhq0eBMznhXFWYc4UnDFUYCzEnpRB18bHAoDmMvJkwIg
         iZgQ==
X-Forwarded-Encrypted: i=1; AL+hErEGiZr0jV08O254/6x6P7En4Fb5mtHSNX/pdXpU7o7AfeC0MbskUr/iy5HgBDGsr6DMbXvucX8PLIvj@vger.kernel.org
X-Gm-Message-State: AB4q+uEUUdDk780bTK9GRjWO7msBOh/pAEFtaRuqb1RSfDzdyLCScdum
	oVyqFu813wc7Nrl3Mn9SBFlDK7k+92ppxCzfmPtjoSK998LTnm3QBfyH
X-Gm-Gg: AZFdTZc6fBjJomXxX6j+htq8uiuIdwyeFRbRBcaZnqf19Ii9T9OtP8wKjzcs5C19sij
	6RxfcSTq3LM7onJzIh42uCmhl7v2UUM2sgpQuZZI0apQSsVKceGxwAGLroc3G01Z1rZptk2CvMK
	oAqHblthh3FID8SWJjpc2tbKYn0x5SupQ9ArLpY8baDrvMxKgT0cUxJIWjTKYPDG5nLluat8v+k
	tGZ9tFGUeZMzLcwfjQO6ww+SceUWh1MvmZTKq/aR3IVi8inpzjQFkWMOYxV0dQJxC9RrRYyEAG7
	MqWX5W+bf8drBJetx6w+vAFwUQYCoQDLPR2OjHh+4FnZyqUD2HcaQGM0zmRzCzja1D4gEE3ZDgL
	dX+8krTvcezeNVXE++rSJyiLDZg4dxlyK9p/e1gVGyb/WsWbXxk9OJxqaoW6gp5C2iL7m/X8Ro7
	rRoqqLW54czifstqnf5L5wBGKUlkyAJIaTmQ9gBkhKVzntA44Eybk+nSsZ0gmK5Wzs5FdiObpnv
	IeTD21K+6CjbeaGDMJcP5jgj4Uxv6RramDoy+iTeYlQQ2z0xm6xp6JjxCG5/MuTfZhNFYnoF9Cd
	W8N4nskEWAbDWBCzB6ytnbLZoIagCZ8wvn/LSiXvQ80SYIPHHyh2OrCN0WZIDFuVJ+heCBHTFPh
	nxv8Ul+h9hG1dgSaem3bT
X-Received: by 2002:a05:600c:4c29:b0:4bd:5d98:ad68 with SMTP id 5b1f17b1804b1-4bdccf5d1e3mr47084905e9.14.1797947086920;
        Tue, 22 Dec 2026 05:44:46 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm19280295f8f.58.2026.12.22.05.44.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:46 -0800 (PST)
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
Subject: [PATCH v13 04/05] dt-bindings: iommu: rockchip: Add the rockchip,rk3568-npu-iommu compatible
Date: Tue, 22 Dec 2026 14:44:42 +0100
Message-Id: <20261222134443.120120-5-midgy971@gmail.com>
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
 .../devicetree/bindings/iommu/rockchip,iommu.yaml         | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
index 6ce41d11f..9fd818928 100644
--- a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
@@ -23,11 +23,19 @@ properties:
       - enum:
           - rockchip,iommu
           - rockchip,rk3568-iommu
+          # NPU/ISP MMUs are an earlier revision whose page walkers fetch
+          # DTE/PT through a 32-bit bus
+          - rockchip,rk3568-npu-iommu
       - items:
           - enum:
               - rockchip,rk3576-iommu
               - rockchip,rk3588-iommu
           - const: rockchip,rk3568-iommu
+      # NPU MMU with the generic v1 fallback so the node stays bound
+      # even without the rockchip,rk3568-npu-iommu driver entry
+      - items:
+          - const: rockchip,rk3568-npu-iommu
+          - const: rockchip,iommu
 
   reg:
     items:
-- 
2.39.5

