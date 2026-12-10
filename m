Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885840;
	b=WjsMdqv3sJN81nD467Z3W9ZDQ8VHpPWvIa59/zQzZMvHZEZgYqabT3u7GkBZFvWTb+Af
	 mjF9nKNiQUdpfJIM4Qn+spgLyZ/ohSCBV5+3TKCVBwgX0SqEjVeWQ/XcMbmxCApXpzuIH
	 c6i2s3uYYK8XAlJ41w9gk4D93osKUPdHXyqzshTRljzGZ0cnKRF0HIOxFA0yWwjJYbPLx
	 OAFVuVSBFPhLQngGC8GynhTK43k2QgXKLm+yCKInji0V2lc0c5mTbDgBcpZNKVvLCgZ1+
	 iI111LmBM6EvcvYfR8HY/glS8dWUX/n2uFpOxXOYyzL7IQUWxJlTJ/0wl2rgyoaUKUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=drMyQjd/3KA4whVFkvUm+upHDZQV+mWkj/xtUGJA0Dk=;
	b=DZo9M34d40pe3fDKXF2atjI3E5x9hubbg7HUbzGfPNeZGux6ZO306AFUPiHvenhpWdqe
	 Bb9xWV7dPsSGbpNzkuG2oIbaegFMypA8vcPp+a/ZaPG/+UyJoQoOnlWXT4vNhMppsEsvs
	 5nnHkOsTfhEo2fhqauvJnmEsGgyptanK9ypdLOp2/pKBjT6NtFgRo0c1bBQFKzq4Bo8MK
	 UKpgwVrPMsB/m8FodKUzKotOFrNUQ7bM44Cqx3QDZH3NYGn2apjQghm9r1dqdtiBzdak0
	 DAgwZYgDjgRURwrwll9IHEG+s3J9QrqzRvaBoxtqF7WuaQUpx5CRwGHY1RaDYmgQhdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qhywl1Ww;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E28DE606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:57:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E28DE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qhywl1Ww
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f07a960666so15791785ad.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 22:57:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796885839; x=1797490639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=drMyQjd/3KA4whVFkvUm+upHDZQV+mWkj/xtUGJA0Dk=;
        b=qhywl1WwUu0Ep2Gy9lbcvyndFme8c+0gdtQz89jSkDr6s0RgWlRSkHUTicM08acBnP
         ZF/oW58aQIqHCC5zbR6OppbPOQS/j5EcBCaYvtTdjpQgYPg+6+mNhER7SIQeRZwotx8H
         /bGHzdGoa/Al/HVyHHOQE/bi+4iiK4NHw2DfxygpOEyPGNQjGnx1xzlyDSRHaXD6VAef
         oD3vp+RozAZnVDAFHvogIkUj3WaGvTpFbMlLxSgCvo9wDIXdEySiqblmuYhDl3GwVP5+
         IuqvDVuEf6qrLh6hLrHfO2XIfyFwDBp8joxtAg3aHluJopxwF2Kw8aaMBvxrxqdRKyUd
         QOvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885839; x=1797490639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=drMyQjd/3KA4whVFkvUm+upHDZQV+mWkj/xtUGJA0Dk=;
        b=xKwQrJ1U9tjCWiaGckyyyQq4ICl7jIruBXZcFhfHQD9B7l8WQCjOjGlc6WnuCBB0yf
         TYR1Hqm6zwRROZCC2grw073E6vPq5pyD2PdqSuHXKCiwdrjsrzYKJV9+bdmVnXo0oIjr
         nxL6XGIEJbf/cWxZJKQHq5qwTSg4uwzZDBrD3g28kFiSqSv7dkbnQO93v9cTiE9luTyq
         9LH6T7/+2yRDZjeArbY7hnSyZ8cjzZ7zdrzpi0ASvDAWRsqA3ryf5gjnh7lD4Yfu+uL9
         vZZk1o4aJ+y+wd0pLatX5mFuUIoNCvTn1IndYhUKHhG6BMWUmsZFILvffXwW8D4B+3Fm
         VR3A==
X-Forwarded-Encrypted: i=1; AL+hErEwN2jGB6c4agjRKbzkdniNzLJlf5h0wdgDcnKWFRpdNw3tRYd521QNXWINMDIPw7az5wadeS2xqDKq@vger.kernel.org
X-Gm-Message-State: AB4q+uH0uT14waOk8Z1wHcpJSayPg3z95vMujHnur+KJWrZ4raN/r3gs
	QAXoT3/pjq1lcOBrNmbApAxpHS8dix+aA6JRrBSh18OLFAh55XzZdEnY
X-Gm-Gg: AZFdTZd3grJQdIKCGTRtIBmdEaU+7+xC6WxZtjAAY685cuSTB64wECw64fgbssjIPSu
	DpKQN5XHwu3NK9M4X7XmXZTmqrStROk+R6U9o1DvqAyeKv1tOw5i84rd1o2omo6xp/kynl4LVSs
	9uTUZIMoX6/G7LbcEvOHWCQ69Z8fXM5W7WTfBcQ8o3gLuBlptbSMTz8Xa04IlhATl8bcJ0ajaSH
	453bPInkp9dKX0EyRJeLa6H/IhfL+kvVqazzXBMYLm0fn796mPD+IdQALxF8WfHPTIh55ERforJ
	k4J0/+DeCOl3adyLVLBq7yY/L71Wo8VtiBZQWUXuFy1mpa4f774wwVbhwFcWBQmo5bA+nnQBEQW
	jW0QG2zMd0iCb/SXoZ1YBHrTQuCwxEdnpiGR5WdCtkEXrh9UEnRgto3wfXVb1p8I5NxcJ0nMh4M
	ULJVmnKilgxbCZJl3hdMuj7mnZckU5t49lRXQrblVsT4slF3bD/RnPNr9Y424x81E71yJIPFYz1
	P4KptWl8fdVzRF+FKRiGDLXRzE6+IgmE6XV/UkiH9WQu3RAi48hSvWzejlFB40TylFE6TKvCO8S
	bFZXEoP5kcTjRjEXJCXgO25wecMIlHFkJYoypMZdfHn59OQg1ySof+F5WbM=
X-Received: by 2002:a17:90b:4c87:b0:3b4:f92:ade7 with SMTP id 98e67ed59e1d1-3b86f4e69d0mr5292841a91.52.1796885839353;
        Wed, 09 Dec 2026 22:57:19 -0800 (PST)
Received: from drobotics-thinkpad-t14p-gen-1.. ([183.243.208.134])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89fa419dasm1136213a91.1.2026.12.09.22.56.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:57:18 -0800 (PST)
From: Baineng Shou <shoubaineng@gmail.com>
To: vkoul@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: Eugeniy.Paltsev@synopsys.com,
	Frank.Li@kernel.org,
	dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baineng Shou <shoubaineng@gmail.com>
Subject: [PATCH v4 1/2] dt-bindings: dma: snps,dw-axi-dmac: add snps,axi-dma-2.03a
Date: Thu, 10 Dec 2026 14:55:12 +0800
Message-Id: <20261210065513.429109-2-shoubaineng@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210065513.429109-1-shoubaineng@gmail.com>
References: <20261210065513.429109-1-shoubaineng@gmail.com>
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

Add the snps,axi-dma-2.03a compatible for the 2.03a IP, which carries
the CHx_CFG SRC/DST_OSR_LMT fields absent from the 1.01a register map.

Signed-off-by: Baineng Shou <shoubaineng@gmail.com>
---
 Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml b/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml
index bfd6d67a98e6..c9af4d3e00c4 100644
--- a/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml
+++ b/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml
@@ -41,6 +41,7 @@ properties:
     oneOf:
       - enum:
           - snps,axi-dma-1.01a
+          - snps,axi-dma-2.03a
           - intel,kmb-axi-dma
           - starfive,jh7110-axi-dma
           - starfive,jh8100-axi-dma
-- 
2.34.1

