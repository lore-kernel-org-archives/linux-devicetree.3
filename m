Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942840;
	b=vtOSPD7BwtH9ggYutsjSE50bgfFKDQOHrziDkDM0Rmy9vS/oLVQlGhY8+dPgGNVxtHKH
	 p3N2uwJ3Kgtexlufhmot+vy6eJthaDmHKyHDf8TjRgBL2GLcLqeu2RJeU5fOdEP7+53w4
	 o6lCVtjUgn2fiD6EpthdSqFManFADI2fR7zlpkQZksn+zWLo5rPFf7IEG/9ndl3gkaZXw
	 10bq39/FpFo3AUjjwLxYkWeD8JKfNRBWti3LWIxfpx242TfwjQYGeeeF38Q/QlCwwF0ys
	 xWNHyB0QiIAyGSw3OFHb3F/IeVxnVOx8oCcVmkConMK2ycratK8gh9Fdg9/H1n1Hbyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v0vuG/uq23pmnkTAywnIgzUxjUhj/85E87OU2eN5lOE=;
	b=12LA51/VRjULh6hrjrn45oU5snrgpgtbWb0Ng3SUN6UG9moVxd11n+s/V9k37Dy5l99g
	 S/7jmCDrLHeAcMW+1TjAooXEjjnyhfooB6gCdrljOmsrf1EiknfxpOQIfk5p9bHbpwz/C
	 cUbR6vL8vIiBvw1R8UaaK3+YNrCEfTB+if+H9iO5Ecw2fu1WuKmwl5QIQGkYd7n9bUE6P
	 AKkd6TDtooAsr76M9N7sRbFvl/6w+Cszvp2oes92uGacy4S9h+oj1Np77jWkyBe3I46M3
	 2rYfeMjB9x3IavqvZGXmfLaPp5mkQIpxtRRBrQLfCIQ8UG3FX97YuopkJH2Y868szqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M0HpYpaM;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E337660A3808
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 12:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E337660A3808
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M0HpYpaM
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so5686125e9.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 04:33:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942838; x=1798547638; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v0vuG/uq23pmnkTAywnIgzUxjUhj/85E87OU2eN5lOE=;
        b=M0HpYpaM6dDztoCto5+ESjS9GpYPKTMCngJmZ9811YpApJHDUvpS/tyZAbbEoxxt7e
         CeMx7QdMWVSiaIIslItYbTSgWpiTOH8qjfX8ZZ42T0imcUaWPiNcX6wK+QIRAejACwht
         i2tZlWrE/B1XJuPAigHU2rfmPuoFdSsc9iwnPmcxFiSqajaiYSVpvC/Qnu1LH9CDxDxB
         mX0X4tdsEEkalpxwQ/Q0x32vTgqdHYFixAcxuJps2NvwBtChuDzeyDvz3xgGCob9BGYY
         sOTPv1J1M7uKbMTkqsYKVd0pNDtZ1XyPbEGbelLTQKwFSkaZYiXK6gIQHd9Kc2q3q9RM
         C04g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942838; x=1798547638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v0vuG/uq23pmnkTAywnIgzUxjUhj/85E87OU2eN5lOE=;
        b=KnjX8Aa3Sdmkx+B0cUYv1t1B+1gTd5tGFkTIyCuAxe6od4cON36mz+hIDzhrvXyDSP
         vL5K5lIp1gOM60ifqANTEfxPMNk9WMAcPK7O+8IgeS/qadww+4H7HboWhAJgPDrJc12x
         fku6FdbW9ogNDo+oAUYSRjQD7t5ykcUVfU0PejlM+Lcse0oznlakrg0PBL4aMZafEWO7
         GNBbmbHxVqkTHr+Z78AnY8qZKucTxBCVVprd0rMW+lr0mST4iO8QQi3cOld55IA2kpGM
         BM+uHfzHLuyt+E3zNzuTf43aoks9EjDNqDVbMR3ge68ESu4LAk6S7UgQefVRWOmbkWXv
         JFUg==
X-Forwarded-Encrypted: i=1; AL+hErHIqepKov5xphvytzPCuMsnBqy4fDqjInY+AeWp8bCD1jLqj5rTVbHSerbYrilra2uefMj3ccZt/gjN@vger.kernel.org
X-Gm-Message-State: AB4q+uFVCYs8h6eXtqeAusfclY/e7YsPVkMnmaaAj59r8vJlc/xLEC0D
	qPzIm2JDqd+mxKF78P4mAY38Ad7ZvZUCEqd0rZj0Ztcc4/seTWrZb8Rf
X-Gm-Gg: AZFdTZf/Bh8p5+nT5rzIoY+I0X2hwMi8PM4NOq/gGlP9HEXyfgOMI+Obhydw0vSKbht
	n8tgdyGqvcPjIZgntR28XMEYvIS/QYNyfd5wy+PPEpzbWEmvySax1/LbUgFkvyYAw9YXbwv74E4
	St1YEku/Fk82TLX+9CaNdLTe7zHSQzUIH98cyn2GMx883CV+sXgl5hSTBBgU2AFjo/xKoNVQxxH
	X/6KmkxSTmjsjG9cdXkos6HNVFOeU6fr1zZfTqsl6RwLLxxNqAfawuP8DtMqLfQFhtog4xJJVKM
	Q3734pNx4VqQX32rFl1CFe01QCE/hc0omRnq9gMGfmtnAIk6i5zETrnsKcox6AretXyb/3+RUxR
	mRAZzlduo/Kzrgi0JCdG1evoJXc2CI6fMePfvQB/nKPstVKe1xOZjD7VmxXiy5Ola4PXumyNJGT
	vjdIITWgH11mz2tQ3oWfDuj36aZg1kYDWy1fuWc1xqLMhbxdxAhbG8psdw2gvrSnJMhHyouA8OD
	m+EmeqOrdAOuFqEUqEfI17VNrZkcuW9gU016RyuUXqfWUO0Us+gV488SvvldUIlPqnZ8b5JHDrE
	0evjFykrYk/JL+y+YRcMyumF5YbdhPes78rde64bJ2zTJx/QhuXbT4vMpYDJkmESREjw6lbwD+7
	CLGjBAESJMNqRwJVVqBCM
X-Received: by 2002:a05:600c:4e45:b0:4bd:c09f:8d76 with SMTP id 5b1f17b1804b1-4bdcf8d6febmr37003655e9.24.1797942838231;
        Tue, 22 Dec 2026 04:33:58 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm266809355e9.14.2026.12.22.04.33.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:57 -0800 (PST)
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
Subject: [PATCH v12 04/05] dt-bindings: iommu: rockchip: Add the rockchip,rk3568-npu-iommu compatible
Date: Tue, 22 Dec 2026 13:33:53 +0100
Message-Id: <20261222123354.89289-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123354.89289-1-midgy971@gmail.com>
References: <20261222123354.89289-1-midgy971@gmail.com>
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
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
index 6ce41d11f..e8832710d 100644
--- a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
@@ -23,6 +23,9 @@ properties:
       - enum:
           - rockchip,iommu
           - rockchip,rk3568-iommu
+          # NPU/ISP MMUs are an earlier revision whose page walkers fetch
+          # DTE/PT through a 32-bit bus
+          - rockchip,rk3568-npu-iommu
       - items:
           - enum:
               - rockchip,rk3576-iommu
-- 
2.39.5

