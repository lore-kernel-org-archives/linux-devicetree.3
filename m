Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064006;
	b=fgjiNSp6vrRIVw4DA85cBEE6SBHV+mTDEXjMCOAAcz1/p0zFQsRtLmPEqhToPR64gCnE
	 3xw+TNJ6+5e/dbcqVQhwhfk2uAA8IL5iwiVP8L+th4SX83KwHBZT0uQizeU6boBR+mN2Y
	 TD5NMnLOibKxFg+CI6LFP710SGbTxW2kNmHIooelPFTfBj6hcNIG1q7CBBSPINaCh8XjE
	 7F3nNZAfk9JfjICNlJBzDHRUh8uaHaHYTEbJxiCPVdvLSbZxVlr1aaTws4m3h1oYcMdnp
	 29lydHsQpjoKLH20QzmGMa/T36CTQxslZlRt10ECjZvsyS5lPpn9NaQwEwktpx6qcfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iiDlPH1PhPGRsEhW0fCPxIChGVHv6IbviYF35Ijb9nE=;
	b=w1dU63C5NFYrW2e8ihADD8LGGUUwX5sFGbUsRyGGmSAU1JFkdZOz9aBPlZq1okyvVxFp
	 lJxPF7o7x0PA/C2fzSX1v5fr33RAGIWbzqLr3wF1VeWq+PpTL1C6GvFbu9Pvulrjz5nWH
	 hoMVqz3u4CKm7NcCiBlorrgi36TnfxWGPfDiWcT9aWu1CO3YkAKxYazGdFeN1QXfpQOkK
	 UxoGufoqnTJv8UE1akDFk0QJeLcXf2+hfn+7rSXkMSsLLnXozT2ORCtTB1g35DjXfLTZF
	 RCNqTUDPrIbWuJwh/eHy2MMpt/pOanKjFnVB5YVlqh/iiYfPnEZTzfoFd9izhxwO/cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aGC0N9Ht;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEB5E606A32C
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 08:26:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEB5E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aGC0N9Ht
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso741527a91.1
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 00:26:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797064005; x=1797668805; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iiDlPH1PhPGRsEhW0fCPxIChGVHv6IbviYF35Ijb9nE=;
        b=aGC0N9HtvondK2+PV3cOxjyhM0p9wpIUm3nurq5FIXZwhpFNOKtWKV3Kg65t3uExBC
         lMUdj/QP9NLNIOo2tpNErHeCfhEu8tc8SiPmLYdarx88VxzkEosYBJgdZAMmh3VT4Pna
         +zzXxsvOc3E5UY5lSQXvJi4IO37rRv6WZWDkvDr8K1tu7CSBCKnpbP/uu+gX2K2jls2Y
         dCB0dURg5WoydLI+FB3mGPohjVI0pD0fJ+2PjgghTymSfvgi4i1cYw8bamD1ORziLCfX
         sWzxVkeC6V4IlJzKamM50J0vcK0hN654kpTWJKg4y/yJgpwisJvM7P8V3rzc6Q7Wl0B3
         dG1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797064005; x=1797668805;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iiDlPH1PhPGRsEhW0fCPxIChGVHv6IbviYF35Ijb9nE=;
        b=juk1e6es8lX51tik7l5WOkm/jZFy4jpYlDCrU0+OosHuhlwHeWuYlNEDsqZm2a4+K4
         45Tm0sRyG7n2MfMa7Qdk6vvdnHyvusOAsTyI0v0F4wDzKF/ERKiJ7LkkHPnlaQDfk87y
         T3UTmdcCAEwILJKkEFbd8rAdDZNtdfyLOXNzlvn2kktocKtL9sqNMZKSURAUzW4sugsZ
         UQkwz0Am+8VX1HcohykPP+H2AjTWY6pdgPm487oTnHmfMEMGQtT2PECR4QOYPxbHNPSF
         CmvNibGNm7Cq8oe5yj9Z9WrtAkzinjpfmto3OXW6GTX2RLGFjBo7VvZLw+xyP1CGN1Lz
         pz6g==
X-Gm-Message-State: AB4q+uHvnRvtgfJzhzXaELklavsP3C355nYOG2lf4qETaa0/nnWTOYEi
	m3hw8z1XAl5naXuAgb3PvG+bA2B7VAapiFCa4zo+SWbFKksDJMz3W0O5
X-Gm-Gg: AZFdTZcNxwYISyht5RScZg88/DAJKwMBDv7KuZRgtCIZucB5mzNKE9ofRQGvwX0diS3
	o/ft22opZxEhB9EPGTyjk9BnzmCVSd7zOgkOFgK7xNm5sxqJpBe4nXNWVw7E6vfOBdJe7HOFHYH
	FVEKKWsSlTA5y2fbNeihyPoJ3pQ5kt6Dcb9GxzxMdT1l1ooD2M7v6eDM98o2H4LcPA9BtcHH9e6
	XwJ5VtCEBGCGqMVyakpLpXgsKflezg88Oi00b3sLhIoAr1kGDRXQamxgsxFamH4/tijpif/B/wo
	9UnKN40VAdd7leYXf72ogB6Dm/IKVf5hSjOIQdxMwfSOVSPSE5BZUbh7oStsney9XNhPqtnOfSQ
	ckzspP1xnjx8Xe+Tbl7+C/WEt1bk584/+xgj7Jd48CwJk3m0rS2HZVrdcxQeQ28fIX60pb/lFo6
	aF9mzLbLTUMtilXkepk+IWjV71C1Y1WdOdvfndPejX6LyaJpB1zgSkuNWwPfK4E5ACsm6v3cyp1
	hbkzo4eiZgNVa2GWsS/zjuZfhCSNR0GvaLZkLZiHsf5ZXrkJ2XIXWTfl1AXx++tB16QFZzUAMTt
	3OVuyGp1ixg7mItSLOYv5xrmAvtGT8GRyA01J4VDCIx8EsizvugYYUtYLX0zeCJ69Cm8/mdljTE
	nz486D233YzSqN9T6tWI=
X-Received: by 2002:a17:90b:3ece:b0:3b3:cb22:72d0 with SMTP id 98e67ed59e1d1-3b8e9fd888cmr206941a91.29.1797064005185;
        Sat, 12 Dec 2026 00:26:45 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cabc9sm4125160a91.2.2026.12.12.00.26.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:26:44 -0800 (PST)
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
Subject: [PATCH v5 2/3] dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
Date: Sat, 12 Dec 2026 16:26:28 +0800
Message-ID: <20261212082629.81478-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212082629.81478-1-jerrysteve1101@gmail.com>
References: <20261212082629.81478-1-jerrysteve1101@gmail.com>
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
index a9f196c26f34..5bffb090cfb5 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -904,6 +904,11 @@ properties:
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
