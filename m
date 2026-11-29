Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969314;
	b=JCAnnvPDc8sXYaxH6XiKwk7S8DxLaeLRDE4ZHDOKpiFhLoHgAFCqtbFiyTAGUzY3PJoj
	 r+xffDGjShlPRDPzt7ED/hA0Z/xfOb9/5ZiJRuXyyL+wPK4/4dG8VNCZ3AROdC7KR18HK
	 l6IvhpFY2+geHblXFvWFqBv66bsltNzihmXJoCvr5225BE61Wa2N9qH88E+I9twTfgbQu
	 4M4r2owjDbWX6jSnQzBLa+vzhW1KFQYqxD00YlQA6hXlapMDvvyW9S1pgaMpa6OsrFPjQ
	 qTSdwHqQDjSBf2XCRs+LYs0VdpBW7SoIYBGiA5mYWqErHVAV9A+6XX3+QrvrVmFxoqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aszhETH5IiMZRHiM/OgpubJ6Qgi/oxnxZFiG3YAg0+M=;
	b=BaadyqKrPZU5ghPHlrJKa55AEwS1w4w69hA1pQbSrNt17zSU3eLBW0VzhG5TtLdj5Wb8
	 oWFTPUq45cb/uUbgDsHNvU5Kity0wb+VcMX+7jMlh0M3N/np7k2vhJPE0Idjv38+ZZwH4
	 4s/I1OxIeiwJt6XWobwhjey2FQ9dsab66PehJn6Qv8tNkrIgLTb7iBTVVmbLFrrIyGqI6
	 xlDCyeKyIHdsPhqpUoOpV+q7mkp4lFNwcmEw1sv2tZ73utFPAyD1gQlZdr33XOgWEAFT7
	 9KQlax10zvYu02DjkJmYhN0AdtA8i8bIXk1obp5nbDXQwPZSqJ0xqpcYuknCm4SzLSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=embeddedlinux.blog;
	spf=pass smtp.mailfrom=embeddedlinux.blog;
	dkim=pass header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b="0uu/k450";
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C660606A325
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 16:21:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C660606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=0uu/k450
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b0ae87069dso3933396a91.2
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 08:21:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=embeddedlinux.blog; s=google; t=1795969313; x=1796574113; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aszhETH5IiMZRHiM/OgpubJ6Qgi/oxnxZFiG3YAg0+M=;
        b=0uu/k450ap0rWQko0cUEmvsP3wvFUt/rUJZFEsLcwjp4gUjtHuVkI0oNbpmjBp4ECC
         4ut+aGzv3v6W84hWVq65z470p7Zv5aIwVGd3nRVIB2EvtKNq8s3mzOBLZfeXsA38grEZ
         WSyNpSfSVa0PtSdt0MJ+e6uZd6ngxxba3hz3stUH+WxDOrbkOtwqKyyvmgKynfQ2IyaZ
         3d4MubClNY6M6Ql0/niFxUvE7PTVVB6HoszAgyiMhDNR195i+/xTbF4xbBjdKJbyrzHg
         NJXSg460nV/IYb978aC7zmaPHBYyJEzSXEOwf1TltUIl8cuJMpEsU/pGJYR2woGqE5Lv
         zS2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795969313; x=1796574113;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aszhETH5IiMZRHiM/OgpubJ6Qgi/oxnxZFiG3YAg0+M=;
        b=aaqN+GgqyzIHANwn3BR5iCUVvzOPM03qjl0d3yaCl6aZhqhWrkKC29RInBe2tIIDs0
         PDazlOtoLWzD4CctLVqeg47l8gwnoXqhsdUL/O8IdFdD1wlQsll/mcaEvGiAUnnW3s9x
         phg+KNIG8nE0mm/VkY8Vul3tmVHuu6bnppj2fp/2MoFtCjdrVQLH8wNd10p79/00LddD
         /p6tBhKNXROWDR35B8N5LSUSLuZjwZzgX+xUIFb9mog1wZwB1NAqPAvhH804xGK6wjVj
         Hs9AIroT/h7UwkYTbieAxm7zrxGCMrnBl3XTsbkdosLgj+jPXJKCixaZUjf9eDtJfidZ
         BWTQ==
X-Forwarded-Encrypted: i=1; AL+hErGSgKpInGPpZcNGctqkmk9ocXPz3w0xUtwUqNeHOMA4B/W0lSu9wxMEH4YJsukLKfLhqUW6jDHmvk47@vger.kernel.org
X-Gm-Message-State: APuU4Z9VtYX1CHC+TNY3O2AB1UHHuGtC5tZyDAl4Y2nOA4iD/NW2rINR
	acBw79hunFws9Swm9A8Pkl3qw8JrTAyvgW7jVR0Wso/AzWyVBQVlij8rBDWiM/16odxd
X-Gm-Gg: AZFdTZcx8qYBDn9B9o3JKFntxz34xU1LrlSgLPrJ5Pbtr609flzSr32OJRIh5ZlAzEf
	Uw1SpvYuNy1VbjXBxmJ0YFZMkjwBp5YffOC5CdldERFlknAixDkRJWC7D/uUGsaPm3ygMAkohYE
	c8B4+dWcMrbd24B7b7UzJ4RrPa8ZpTWkjsiThbHlc2trg+aAKdf4DqOWV3xBirZj9oYzFJEf6uC
	SQlbTIrLOFeYSz1Fs4ghDHGcYdWJe8fA/TGBq9nNlyElfw4iAv1E4G+X6aXjqIiqgvLihB1bXX0
	4cz5Lg7bvU8dufC2mR1iLeJ998htbTVEWIoIUHlgau2qMnfi3e6Kjh7/mBrz1JDD0Zxw5YVviIN
	6WfJV9zlD9Xu8hkMihVGIH5v9iDSCxgB0AB39D6vWF3J4Xw2ea8E8cESE/QAGY9zLEZjZ7tEPJ3
	ei7psNdvo8RQb6nWByvud7/Pyggy5A8Rt1aggtplkPxfKHejfVgYrxvtQ9Kvon677x1+8oXXAFy
	xyM9iI11OqaP2t0XYkR6G9d3l/1kz4unD4+iiwNkW7fMZYYJadC7v7ZW44wkFkT6QduAlHzkTb4
	I8NGNIL7j8AKzCjm/xDWp36kuh+I6RJzRIS83dFtDUArr4Y8DEiNcKZtHuSRmQ==
X-Received: by 2002:a17:90b:134e:b0:3ac:9a5e:9ce7 with SMTP id 98e67ed59e1d1-3b41c96764dmr31787118a91.49.1795969313397;
        Sun, 29 Nov 2026 08:21:53 -0800 (PST)
Received: from ltu.. ([171.245.23.133])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b792474sm23367352a91.3.2026.11.29.08.21.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 08:21:52 -0800 (PST)
From: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Maxime Ripard <mripard@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>
Subject: [PATCH] dt-bindings: nvmem: SID: Add binding for A733 SID controller
Date: Sun, 29 Nov 2026 23:21:36 +0700
Message-Id: <20261129162136.4157306-1-tien.nguyenminh@embeddedlinux.blog>
X-Mailer: git-send-email 2.34.1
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

The SID controller of the Allwinner A733 is compatible with the A64 one:
the eFuse values start at offset 0x200, and the fields in use (the chip
ID, the CPU speed bin and the UFS calibration words) all lie within the
256 bytes the A64 variant exposes.

Add the A733 to the SoCs that use allwinner,sun50i-a64-sid as a fallback.

Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
---

Notes:
    Checked on an Orange Pi Zero 3W (A733): the chip ID read at offset
    0x200 gives the same serial number as the vendor kernel, and every
    non-zero eFuse byte lies between 0x200 and 0x2bf. The vendor's eFuse
    map puts the chip ID (0x200), the speed bin (0x24c) and the UFS
    calibration words (0x260, 0x264) in that range.
    
    The node will follow on top of the A733 .dtsi under review:
    https://lore.kernel.org/all/20261126-a733-cubie-a7s-dt-v6-0@gmail.com/

 .../devicetree/bindings/nvmem/allwinner,sun4i-a10-sid.yaml       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/nvmem/allwinner,sun4i-a10-sid.yaml b/Documentation/devicetree/bindings/nvmem/allwinner,sun4i-a10-sid.yaml
index f67470b8a..52de91285 100644
--- a/Documentation/devicetree/bindings/nvmem/allwinner,sun4i-a10-sid.yaml
+++ b/Documentation/devicetree/bindings/nvmem/allwinner,sun4i-a10-sid.yaml
@@ -28,6 +28,7 @@ properties:
               - allwinner,sun50i-a100-sid
               - allwinner,sun50i-h616-sid
               - allwinner,sun55i-a523-sid
+              - allwinner,sun60i-a733-sid
           - const: allwinner,sun50i-a64-sid
       - const: allwinner,sun50i-h5-sid
       - const: allwinner,sun50i-h6-sid

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.34.1

