Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826033;
	b=y4ngywR56VpqDaJywAd2uKW+k0LCmyDkwrrv2B+lwZaWNhOf+eha7CNe7Y3gpinHiGaN
	 eJs7OEfI65mPNPKHgSN29cqBGM3nYlSDNSlbR+9zjXcnFGSwEh9w0xx4e0BqYrEoXmotK
	 +tPzt5iJUngH5AnzPc6I3JpJB0LlY3w++Baixe8XHhtVzJ9/GAdVEhyovXBK2uu7TC6ps
	 ZoKB43BJgk39SO6/9kK59YukTz75lRg65nHPPQ7Ci+RD789lDrwnpoO3jJHY1xFJ3Jtia
	 d8kCOL303IEhAw34DopgoSCWcd4OqwwWziPRmZnq1a1CVcgETP0CEYlnCiW5UTLalqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZrbVp6Yp50pAGdDpU+FPC8lJzzyXtXPC8LniRJT/SEY=;
	b=yqSyWX0+BpvdNcOxOzsTImdtlVpOOSaocBoOt2GikW3FqwtiWPUTNTmb1KrT4uNLAz/a
	 LYscVYPoPi9QbbME/m6X/pXxi2vMrt2kmjxEgTu+QbVgrMXcFv321RnZ/EJrbMvqNGoFH
	 Jn2F/uKzO1PSTl5QptDtg4HlGPIh11aGMzzW+UybFDLwPHHwSeVCwFHis8yEpP+xpXev2
	 z/VKC3LCRMcoaA5ZAguj4f+6NnKY1b+kTljnIUc2eu3o2dbfmDKyKaMBGCb7adoDmT/7I
	 mXzttvKAjqYprfuC2ry+fotTyzE3OwdXBdbzO6TK+0GD4RzpPHJ2CotF1C5zpJkH4ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aNgyA2kc;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 493A1606A69A
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:20:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 493A1606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aNgyA2kc
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so405257b3a.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:20:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826033; x=1797430833; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZrbVp6Yp50pAGdDpU+FPC8lJzzyXtXPC8LniRJT/SEY=;
        b=aNgyA2kcus5jSyKRQgiiOLU8GM3m1M37U0juaUle/W28Ho9xTS8j/CpdEDfZnJ0rjv
         CxQqZDZJEsvOJVQBJl0tlu9IaaejsCvb9Cdmd75D8gnf0fILn/NLFcAVxQigR6fg6qQ2
         qLQqpiBHJQDce+/rr+zooPxlkO24cqBiqJPNJ/sisTVT2KF2sEYLQerLA073zekFtA6r
         hfp86jLVWhjvk29skIJpP6uW3BWecZLJfg1ARhBlwHaymu/llfA15VK++3XMMxwiPchM
         WZ5auFZGWeLGNQwuBP/Ce+nynxmJZkqQYbefO4NeD34ktryxo3p1FTor3/z46jJm/81h
         P0/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826033; x=1797430833;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZrbVp6Yp50pAGdDpU+FPC8lJzzyXtXPC8LniRJT/SEY=;
        b=gcMp2lfN45UmIzL0ObplpDck1GrdDwWvSoxYazgHXDQzVE9jRkP+icZwdPRwPb7oUD
         Z0R4hk69Tg5CKnuYTAsKL/dFFbGKoQSfIkoG3b+4SsjLc4N3RMP4gmir4tZHQzYs6TdC
         DO4x3Jth05Sf2u/P9cBz5wol95scnHtLSXcL94ql3LASKwMsf30gxT/LYtC6QaTflMlx
         +tCpOxEGRe2J6v8A5kM3/RG7Np5Y3G6kQfVjyC3w85P3CUWBCt719KMSzedmxA5KhOMg
         BoSnJMno9X2xrxKKMusm2Di8e6err3tZgQR+IZ4Xp9xLebE22JBw91nCIf/kEYqKzccH
         tOOg==
X-Gm-Message-State: AB4q+uFpWt+LPS8d6daar5MDDqDiC+UqdYc9NeUYOw30rD1BX3o6v6YW
	DaYEQ1W7F6mUPjRBRIxqyWrkNOrZg4pFE5A3Hk14qU3ip4p1oLZayzhb
X-Gm-Gg: AZFdTZeYgmgz3eMmAI5kxg4nyG4eilHC1Yg+kfQiXqHr7R8qW05vp0znSM4DX19oahG
	aWUDPRz6ipwjwwb35tMidLtK7WRoEo2SJjJlMpY0dS5ZkgitNcomYL+Kg5+gNY0TcUeDmAGcGck
	3GFoGRxK+4ZC0fC91R/jV7LaKHIJ8PYoCozQ81kHS/PMEl3tVjoUPb26oWUlFHXRTcbR7fxsM3v
	q74RRJ6cbo8UokAYi0O4sW5im8KXQZ0fJ7MziijEUqpwkw+vDT5NmIet9VSkcKiMB6PDmUpWOG9
	ATn9heI4Sj02bLInfcuiJZtJHErQBRj9teilS00taOhdcDw0Iajw4y6W30YZELmPv7RTZ5O2bsP
	yG05CBoT1VObHKhnit8Pg9Dwb/FxCfsh7+7addyP43SfUclWLOP8Qoqcjv7MpEuSXn+wW8ssD2z
	oFWk8FuaDjrQBmX0pTKJ5X2NMN8ti5yf8TI+yJmaY1fFqeSy7BHCuF09XnD1iRC9i4zT6+M/Ln7
	d15HskmkzzhpYqSiV4zt/YuUBLJ1hXFDVdXPl2D0QippzryOQr9muwNLyoj2k38mj0+KDSlkvsf
	v2v+IjUej2WxZGNReDgTBzf00pml9TFnUNlRBY/wM04mrRqrupb6UM2jdNU3jR4a24K5XXCUdjS
	s78fz8v2fK2Z+hQ==
X-Received: by 2002:a17:90b:270c:b0:3b4:fa3:36de with SMTP id 98e67ed59e1d1-3b86f73e73cmr3142131a91.51.1796826032465;
        Wed, 09 Dec 2026 06:20:32 -0800 (PST)
Received: from arch.localdomain (ec2-95-41-72-88.ap-east-1.compute.amazonaws.com. [95.41.72.88])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884cbb83dsm2353790a91.13.2026.12.09.06.20.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:20:31 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 2/3] dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
Date: Wed,  9 Dec 2026 22:20:14 +0800
Message-ID: <20261209142015.722249-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209142015.722249-1-jerrysteve1101@gmail.com>
References: <20261209142015.722249-1-jerrysteve1101@gmail.com>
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

Document the BeikeYun P1, an RK3328 based set-top box from Meibeike.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index 887b0ca640af..b06265c02565 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -893,6 +893,11 @@ properties:
           - const: widora,mangopi-m28k
           - const: rockchip,rk3528
 
+      - description: Meibeike BeikeYun P1
+        items:
+          - const: meibeike,beikeyun-p1
+          - const: rockchip,rk3328
+
       - description: mqmaker MiQi
         items:
           - const: mqmaker,miqi
