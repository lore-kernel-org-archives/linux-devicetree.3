Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927213;
	b=jc+CLQUPrwt8TRELM10vwTfMbFTgHBr7WE/OEiVSCG1LhSI74s1YwdzGDuG5lAWtpZR5
	 1QAtUoFXe4h2FOfJSl0Aj830vADuLilGXAKquFwRAyExD/Z/hKwRUM/lIRWewGLvAuwJw
	 OPD60chqLj4iOTWdZgvkhRNxS/GZcsAv7KrqZQfeZItbFxJzcnXjeqgd/OywxLE3a9QTg
	 cbZnwNfn26bHS4s+hrG2k6Oz8BmNKKNbPD+4L4BcbjX/NnISYGLBvYQ6T1sFffADtk2N8
	 aWJULoq20ld9i+I/7zpvfgFQ6z8nJhma54GX4k+d+/qFYAPxwFJVnX570763nDgKLkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AoagqWg2V4YQMTmf8tCQf42qkvceNPEA7D1LtyzRd58=;
	b=llKJAQgNeGWpTjVjp3Ipb/WzTRbDfF4hlWUn+P2DdqetpHNiPREnhXXwzpqbwmI3NJ81
	 Ry2zzPWU7vBEv5UUWGV7LbMK63sLKDKqxijp8DhMIUh6fCnCv109dD0xL80yHNWtAOTfB
	 GpWY374J0jfsZO4o218n40pp7tRGB8f0b+G18SfalzsT/J9IgZdVvDuLVS/dThWkVLWqK
	 aiNqD9pSuQvdMCKQ0divP+JeIRSP6fWS+xwzU/c15Ip1qLE1qzJgHvt+VoL9JF/hzIah1
	 IZAUKMZZeuLffN+zfMuekJa8nSDgfq0Em6/p8Su3juML3TeZg9qxC7dh3p0l/URN2Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p6g4v7+B;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48813606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 18:26:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48813606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p6g4v7+B
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-490d59c3edaso27876f8f.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:26:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796927212; x=1797532012; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AoagqWg2V4YQMTmf8tCQf42qkvceNPEA7D1LtyzRd58=;
        b=p6g4v7+Bp6s/Z8oyQ1VaSGcd1F1oBbzHTtSDMiEuSzpIglsXQvZcGid9JZUYNFoOzF
         l+ycXSwfLaUdW3M6XAwtk3q/Vq0v27iJjl7Nt9KciPaIsWlZIbBZ/OOEpUT263jqwgHX
         2rvQ44KEgDoFkhrBWvi9DziYbAqsIO+OKuWKTbGpmafWSCK2zXeTJkHnoCLDBcBkhH0l
         GBVETEOTXuXf7cGKNBwLvJ/25omRqsffME55mBOcpiPirPffKvi3eGpco6u48IOrIsxy
         Xu3deFocKfUiKf9Ky51v5QyRDSUJDnM7kcEOCpPVKrp6+Us0uYy23s/i/3AMlKkTl1c1
         6wKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927212; x=1797532012;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AoagqWg2V4YQMTmf8tCQf42qkvceNPEA7D1LtyzRd58=;
        b=q7lUzhE7oPXwBoHGaJR47GE9UhvwVCtzipxCVpgPKDHd/Wt6d7LWZ0VH9VU2CuRhLB
         SHFZZKHBKqAcP2+nu/g/hnsDI/ZF30ZBJUI++ggPV8sCQhkEYmAYFE+H0LkIUvhICyqa
         mK8P7KdTA4FFm4i1OuK7Zp5Tfhpq1OhXtkpJYrHP/P6K9YjmlBBNXXhpuILD5EPfcUAK
         tLYcTYzdctf9rp/qQcI0A6+M+GxTxg6mgC6j8ZSNdoscw11DRutcgn0LD31vdCgRHhVm
         swFs75gI2QoD6UvJWqJgQ1iqjad3u+8LAkcHb7IUTQd9hORrwzLeAj8cp7KSK5MdDpNY
         ccBw==
X-Forwarded-Encrypted: i=1; AL+hErEFUGnZgsijCQLXOhaYGINpBdYA3iTfySvgNIB6lbJfZTGO7ihEWTuEVtpkxKelOoDMOzxO77BLB7Qd@vger.kernel.org
X-Gm-Message-State: AB4q+uG3W9KcSosE3l2oEKEx7YMD6F5EZvBJFw4S4gGMtCjntM8WGfW1
	wgdR+YlvjJ9jjnjxtT3vyGuSgWTIlAHHJAYibcftbI33hcmoe5kRx/ka
X-Gm-Gg: AZFdTZdfBh2e/hIP5+j/cwkb+l400kFmS5gpcqyi9psQ6MY7kgg+4QMtX2gkpFAYxnz
	i8ayFalaSWdEmwXCc5VYtAGYKlkTvjN/EdG3DKJsLh17v2v2murGNSxuPyW5H51ok5Au3i5cR9e
	FbTg2f1tnM2Uu0vBhBWJjkdRYm4JRVSbgkewVBTh5hN8k2UbhT7aIfbhIvmRib5++LYjKaFAwOn
	MaCydiukKS9Utr8N2sdcs5QQUNXNeltsPGUHIKli+BzxSsZhLhCPIXv+as9Fi2wLyAekr/egYSX
	AUOPvktB9gCJJ/CAm3eZ99zqWL1YP9uxrmM9/SVXzuVQlR79zn+em2OGxmGvophV+Or8+JiDcyP
	QsWnWFT7qwW+gBxBHkrSJWeDpKCnry+7zG6oBHrOZrgVwQLq9DLKcVNf5wx9nKVbvUiU332qvnV
	+/QrHuGov84MYG3Dr5aaC0od7X/QyLeGFBZ9K3Cl9qx9gVo4llZCrwjRrSxQVKRzsN69d7Ib/+c
	QqM02IAF0W8NNFVqmEzj9ob4KY3REIxPzo+B0tuxK+KaSVOljr5EAGQeuNJsLNALkOOX0VS5763
	aGV7iJBKkMOTwVI8xZHUbvJZvZ4fVC2/gpIGH/9yLqumIsu10wcytOw=
X-Received: by 2002:a05:6000:440c:b0:4ce:6b61:1405 with SMTP id ffacd0b85a97d-4e1b7328de2mr5262090f8f.1.1796927210310;
        Thu, 10 Dec 2026 10:26:50 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b7315sm29692f8f.52.2026.12.10.10.26.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:26:48 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Norman Herms <dockseed@proton.me>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH RESEND v5 2/3] dt-bindings: pinctrl: sun55i-a523: one interrupt per implemented bank
Date: Thu, 10 Dec 2026 18:26:18 +0000
Message-ID: <20261210182619.377618-3-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210182619.377618-1-pmazzini@gmail.com>
References: <20261210182619.377618-1-pmazzini@gmail.com>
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

The A523 and A733 have no PA pins, the A523's PA IRQ bank is not
implemented, and the driver no longer counts it. Go back to one
interrupt, and one debounce period, per implemented bank: 10 for both.

Fixes: 11f25ac56372 ("dt-bindings: pinctrl: sun55i-a523: increase IRQ banks number")
Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
---
 .../bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
index d7d0ba32ced4..c04b04acf6e4 100644
--- a/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
@@ -36,7 +36,7 @@ properties:
 
   interrupts:
     minItems: 2
-    maxItems: 11
+    maxItems: 10
     description:
       One interrupt per external interrupt bank supported on the
       controller, sorted by bank number ascending order.
@@ -63,7 +63,7 @@ properties:
       bank found in the controller
     $ref: /schemas/types.yaml#/definitions/uint32-array
     minItems: 2
-    maxItems: 11
+    maxItems: 10
 
 patternProperties:
   # It's pretty scary, but the basic idea is that:
@@ -133,8 +133,8 @@ allOf:
     then:
       properties:
         interrupts:
-          minItems: 11
-          maxItems: 11
+          minItems: 10
+          maxItems: 10
 
   - if:
       properties:
-- 
2.53.1

