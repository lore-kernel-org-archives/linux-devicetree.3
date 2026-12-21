Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844553;
	b=py/GBgf86OiyyQ/J2SMnzdUfgA2yuHdDDoe5iCv5EUx6oQCLl+s3WEFleYceIZp25H6O
	 6a5pc/8muAAijUkPKe7h6yPc9yRB7kg7I89sY5LGJ4cD8evLZlnvqX+6NGIt2akm6Cvr/
	 9OR3jbiRXOYpKvCH4H9QU0iaD4dSWj5qaVBJV3t1KNA5P49eD52Fh6arDOUo+zCUlbPIK
	 fyknrvNtMCsSo2EduScvPQIpRgOJIX83UrGXlFzO4U1hwXsLCIMVwE8JjId18Y3KhAXUN
	 N43GULgEtnThNMlBrMx0egaQRTThGGJ3gxeObpm1eMzvMIPg/Ni2qCbN6KFZzifDA+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
	b=dwaQ9BSOufP9Wp7k1hMnhzvhhAT0vzq5i0KIjWQ1wTEXeKCcdPKRhIPlcJ3YJJ/OQVnZ
	 GIca+luNKo8wuJCoHVfMhhFVbobxSIz0ehjnIfg2pV2ceyfJ5lzWGA+OIMr6aVnEkU6+w
	 sJ/WaMDSVLgY61+SSWxfyR5ocwoO3tDFmxt7YJno01D3G2+NHV562zU4jq0nztvRkZ8q+
	 XLgD4qUrQ6TZai01ykh1gFg9ziBMKqA5Z0NKZxM2LbkcvAQ/vHu5jSK6WQW5dsik1OX44
	 pGtwjxapa+nIKeeu5o0s/VIIZJvIUs61OiCLHXuM3LeZxyV7f84aqkO/fHre9nWCRLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CQtzQUUq;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C26B460A3802
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C26B460A3802
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CQtzQUUq
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso1250366f8f.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 01:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844551; x=1798449351; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=CQtzQUUq8zhJz1iNv+lUgZg01tmIO/0mF4tWGJdxUDGCpsNa216zYuOj2vQlh8LM57
         6gw+d+GBt/Ecm38aKAN6Lq7MVkynM9VJZOUqyiJUAn+wmO0PaA0SrlrwqrvWIxb8ho3W
         Dm9QiX6ZNCCVSPiJDsY+8ICm7XLZVZquZOOhF5tMgQjr7e1FU/VouGv7wXd7CZgpbrFE
         JzbIEa6KOF6cD1gUNWAM74TqO85kZUyTJCFVKn9O1rpLhnlnhZONdudPK+xVYNrhkenA
         riOzmmRLQgovuEgoQNdmFz3I616uJS/xx3wQP9V6amOsJ5aieGd1BF6fVeIa0LpQmI8T
         kUDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844551; x=1798449351;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=Fo2w65KG2f4h1slW4gj++zShqLoCtF1/COvUA4PWnTc3k0sNKdPLn2bNuzUVmVMNtz
         fJ/HGLdYHgZ1hm/YA6XfViHrmOWizNWvAKeM15k6Pz2mbZEt8ovA+grK+ieNrLdslsBH
         9ITULAok/QJb3QgxFiquNPOD1diew8tG9yLpvJeNA7MIqh9bHzc2uEi7r7CWhkLiol5n
         KHZeWivx6OooqfmCUm9DMhGeK7mm0fkjUcLZS3JS8nFzkNK032+4C6/FVRHPuYjncapB
         dIxsAMNEV9s9nlIh7XoGLZV3BdUteBv/HWGL452kGP0JG8Oqo56Hudzky9RUSHYV4Vvc
         5F3Q==
X-Forwarded-Encrypted: i=1; AL+hErH0ZnLVLnLm/P2RVNaACvCPBbgkGn6WEbeUlN/wxM4Lt7WsbfILQQC8aI70dRD0z7zbpSdn6amSLuHJ@vger.kernel.org
X-Gm-Message-State: AB4q+uGkZNvPeYp3Wui4tJjEyFgDBjri+lmhoWt1ma35kQsMSUAE2NZ0
	X4Tkj3mXIGwEAAkRRYaCTENv3OUDdlCY4sKWc6/iUVi6Dy7J5tSg7Mib
X-Gm-Gg: AZFdTZebsXS3qRNvifafc3+KrRD4czH831KcbrSR05NSWyfrMkmeyRAzAfalAA8znQy
	AbqoO0gyvvaX6nfyfm1H1NwIDn75vV0qcrB0ejqdffAvNorqRI6BN/E0CQkR1Go6dMBTnpcha25
	bIGdRGsihtYxEWpj4H0UuYsTCbgYz45TVltFqHY84XHBdAkZ0tzWUPj6eq/Djdw90aNn8JGdo2w
	1IVIfy1kG1mnth4F7Hg2WzPvD57l+FVUth9Tz01MfivmE8thpALMOlSpUGUxeaBWv6vg09eqifd
	5nMruw8lFMpeMKeZdynDZ3KV1WoaJ5nOYr8QorsAZaqTZ6d7RjNcBiv4Bl/SKwoulAs26luD0vA
	YAde0H1M6ggWFL/VoREfJ9ZWpalRx4Q5t+ogPS93ooiXEZqjwo7HEtEiVrx+1WoUdE/7Kch/3Jv
	NFNv3Om+tpdWMrH8vTpGJeRccDwOCoBDURGFaP9smibXCElJ1+Sc/rhcCzTENo+9Own/XFEVNWe
	gdJNqTO3HCL7My1oE9e/X5OyNk89JStqc+XhRlj23c+OmaWZY9cSIimwQyor16cYK3A/YgchwIa
	KXXr0eF1BLVquRzJFdwUZWP8jjUhE2i+i31BjdyAfw5Ysit8N2XyreuXW6zKuUoOlCySVfgky10
	6T7Pyi/SzgRThQnhHmFMj
X-Received: by 2002:a05:6000:288d:b0:4a5:ba8b:e00e with SMTP id ffacd0b85a97d-4eee4625ceamr11265593f8f.45.1797844551177;
        Mon, 21 Dec 2026 01:15:51 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm7793469f8f.25.2026.12.21.01.15.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:50 -0800 (PST)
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
	Midgy BALON <midgy971@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v10 01/05] dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
Date: Mon, 21 Dec 2026 10:15:45 +0100
Message-Id: <20261221091549.17221-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091549.17221-1-midgy971@gmail.com>
References: <20261221091549.17221-1-midgy971@gmail.com>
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

The RK3568 carries a single core of the same NVDLA-derived NPU IP as
the RK3588.  Add its compatible.

The RK3568 NPU has no dedicated SRAM rail, so sram-supply is required
only on RK3588 and disallowed on RK3568.  NPU power gating and NoC
bus-idle are already handled by the RK3568_PD_NPU power domain, so no
rockchip,pmu phandle is added to the binding.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 .../bindings/npu/rockchip,rk3588-rknn-core.yaml   | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
index caca2a490..e5d093dad 100644
--- a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
+++ b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
@@ -21,6 +21,7 @@ properties:
 
   compatible:
     enum:
+      - rockchip,rk3568-rknn-core
       - rockchip,rk3588-rknn-core
 
   reg:
@@ -75,7 +76,19 @@ required:
   - resets
   - reset-names
   - npu-supply
-  - sram-supply
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: rockchip,rk3588-rknn-core
+    then:
+      required:
+        - sram-supply
+    else:
+      properties:
+        sram-supply: false
 
 additionalProperties: false
 
-- 
2.39.5

