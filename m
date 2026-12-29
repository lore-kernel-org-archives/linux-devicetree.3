Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549421;
	b=Vek++cZc5YeLwAjUi+05JGh/2Yle/X8z5uylF/wY+leMAkVSldcVlNFyAJHB3i+KKJxj
	 Bl4+Kil7NB2LgH9ZX23po4Ushvc8Y6h+IhN56gJnRgtU3o3o2qNrZBSdSSeODTR+B6+V1
	 R7Hks0ftmaovvHsGu24J5ljasaisKxr07vcRs9ZZ0Igz/t0h/DKENuqX+kdeQ6ZyE8gXn
	 ZCbjs19Rt7R0VPTZTA4SVbcmfMDGTWlAJHvW8U1WAEitYmQR737d3gBNtsP18AWtIXwOT
	 d2RoAFeo4ZbJnRX6Qf6gF21x2AM6rMHQFztf6NMHpWHr4aMlIefnfyPtVoK4DnuV2Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Aw9AWYdyzqhFdkMYFsdZm21SFP0/AfTe/74ijrRPYhs=;
	b=T61U3V8jo/PUDG9gIJK9cDj9bxBt85jO63H5H92fz9fOvCH4orWtd8rN3LqAl06fBtUD
	 xbbAGA8/zeeYLiadC0MzElzT74DKPNIFcr70JcWEYT1NhBa6tqzKKsUPoXUW4ZnbZ1BTi
	 L1D60+fiih9FWXVBdCmLJw08QAY4YNOasxFFWh++yCTO85DGPOIPlKxylO5LrZ0sDa+yq
	 Ys9Xc7X+DUEGrFCJA/2eG3p6nXscId+Wwzs82ZRd60bMiV+ivzWLfxnwNj1KqhUT1RUAE
	 pFY305lUyPMQf4sltikNhVggve0WpNpltxoEISqurub5rKbFZ2dd4LJrn7dLseackuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=N3VNLsoZ;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD78606A68C
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 13:03:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CD78606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=N3VNLsoZ
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bcb13eb3a3so537510a91.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 05:03:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798549420; x=1799154220; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Aw9AWYdyzqhFdkMYFsdZm21SFP0/AfTe/74ijrRPYhs=;
        b=N3VNLsoZYsEkkIiHZ15vFa3AgLhbc8WDstKL8o3AqVUk0jko3nMHUqXGrOmB9UcNQT
         azYmshIb8hEO3ZaVksX5j5a//DU1OUpe8HucrOwRcsbIPclvpSonrHydEtnqnK8ZgcQZ
         ObrqFM3Bwh8DBIrL3RNOp7uRBerIwWwTaMx5Ic16u1zRai/boicstapOIUEJl8SwnDrc
         jTpj/88l11tvk/qPMgdPkB5lH2cROKhIposyJYprm9HdilbG1GuMSx2A3Uqdf7oW8PPT
         xyD6yd5k1O+TOJEbJsSaNBcbA+uayp9RAF5n3Of9BLwLSmqF+HUb2AqvFEJa/+JAnPaH
         dQ1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549420; x=1799154220;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Aw9AWYdyzqhFdkMYFsdZm21SFP0/AfTe/74ijrRPYhs=;
        b=hDZWl2ZOQdujQYY+NAjWfzEq6v0EKOKXHPbXF5qqERluFFDzjJ6Xtmgamw9CUd+uci
         WhVDuvt6tmOC/5Ix4UociLs5Qcftn4XQtoRo9NqPGdii9Sg9fk4ju5aSW4t3novAnl50
         FWaDzT/VZdXKB/Br1KEp1Tdp/RKKfaOb9NLrzBm1DAnACCKk5qRLkEsgDj0CBQ2UTVjL
         0HDGheSd0IIaAyU4xOCLvIdcEgHif8pTcl7fPtFrdEapl2cm2jJBPuy6bhEREpAoN9xK
         +zd54uEUVTYMmUtHNCdJqQcPmH5SaG5Xdn/VIdSQUgKVvgm3kli8RKMEUmJ8pwTHyx1F
         GCyg==
X-Forwarded-Encrypted: i=1; AL+hErGcWiZjqLfpNs8jd8/8DIGOxUoqt7jIL2KNeFyWqcBX96irJBWihWzLgFR5icJImm1bIN1CBlx7vkKA@vger.kernel.org
X-Gm-Message-State: AB4q+uHJXODp7FJBvLzzy7BMVErD2J90E9Xd4ScmvwNKKKAzSBfUQ/y4
	2OJ4pm/PMEFL2ONQMp1AsyJFzvgXXyWtRgWQYUoISXBLbLOWn8t97xLOvzo/AujHVYE=
X-Gm-Gg: AZFdTZdOjkMUdlQdd9YokEOXzfNJ5aZjUvH5xDUpAVMRI1ohPmHeotWUaA+2GwNxe7j
	GK7tLrc+nEZ+VuUTsyIegxAo/yZUDEzZ6dCfb7yZFcaOToDJdac1adVi3N/gLgcfYSfJ8v4C896
	5SUA6R3n5/FJSrLf9IZje8yy+OghohoWHGk9s9BfC0JGF3xMce9VTPKxmsIUMWBDs+HAigeanIA
	yRd9Rm1J3Qr7cHajyvzP+lCch9tY8yujnLT1+pIOEH4diS/EGSUoSjuxWRafD3yfulyvP9BEVfo
	o/kl8zxgg0+BUlEa4nCWlaasgbV61dJURWOIzrBmi0VSnHG9xMevcS61YA9jraVirQfp0E3QuYU
	IViqz/qlMX1Oyp6ObLuYabMWOVLoYh9QYNFnyXFrb5rxceZyVnw8RGkmEPmANZ8pbpnarBwMpWb
	/ZFTykpSwDtDOh8DQbQQBvgtwyfXamt3H3SeuR6aZEUq9DEAfdeU/k3kF3q/fjDHf7KId/wFlxd
	RmYOQVxZ2r2rDkKS7e9ItMBhR0uIZlLgp/BoESlRQM9qGWffKaU3iksHHmnofDybsP97kUEDmme
	t2jZ5mQI63dtQhzlv1490jgtuO7Qoc7QRfMyJtpr5ltwQEDwGRqC/6c37LBdbDxzA2sxJrutvCh
	EM2Vf
X-Received: by 2002:a17:90b:1a8b:b0:3b3:ab75:c940 with SMTP id 98e67ed59e1d1-3bbbb44f27emr19032912a91.18.1798549420491;
        Tue, 29 Dec 2026 05:03:40 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm26176353a91.15.2026.12.29.05.03.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:03:40 -0800 (PST)
From: Andrew Gaylard <ag@ffroot.co.za>
To: Qin Jian <qinjian@cqplus1.com>,
	Qin Jian <qinjian@sunmedia.com.cn>,
	soc@kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	Andrew Gaylard <ag@ffroot.co.za>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v7 2/6] dt-bindings: arm: sunplus: add Tibbo LTPP3G2 board compatible string
Date: Tue, 29 Dec 2026 15:03:07 +0200
Message-ID: <20261229130311.189856-3-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229130311.189856-1-ag@ffroot.co.za>
References: <20261229130311.189856-1-ag@ffroot.co.za>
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

Add tibbo,ltpp3g2 to the list of compatible boards for the Sunplus
SP7021 SoC binding.

Also add myself as a maintainer of this binding, as I maintain the
LTPP3G2 board and its DTS.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml b/Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml
index def7d0cfeb31..8ec006576f74 100644
--- a/Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml
+++ b/Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml
@@ -9,6 +9,7 @@ title: Sunplus SP7021 Boards
 
 maintainers:
   - qinjian <qinjian@cqplus1.com>
+  - Andrew Gaylard <ag@ffroot.co.za>
 
 description: |
   ARM platforms using Sunplus SP7021, an ARM Cortex A7 (4-cores) based SoC.
@@ -22,6 +23,7 @@ properties:
       - enum:
           - sunplus,sp7021-achip
           - sunplus,sp7021-demo-v3
+          - tibbo,ltpp3g2
       - const: sunplus,sp7021
 
 additionalProperties: true
-- 
2.53.0

