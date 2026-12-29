Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549413;
	b=0CRpHU6TRn/5iJKCEDt6UVpjF+glAbZ5Tl/qfueGCyYN3DVJoUVZEqRfN+m+hN71ptUr
	 8uuUxdnSBn7uVDxdQRjlVk7Da5J3RPpu37FGGsUhU2CtihMh6CawOjssHhD5ChWI66VYg
	 /7bAGIuk8z0heHv3PakH6Q56Q/mx+yACDpeXy/NbJ/vnxtgrdcTyMwocMmGRvi1bh0iOz
	 fN0B3wP55jKhaSi+BKPlCdKSI/NGUJW5qZ7ot//KZjFlIFpGlksw3bhdBh41VsvoWnu7p
	 0JfY1PptzA4oXTYq9pWfO/94aQ9iJqk5Tmbg3dqhUrsYap47e+J+w6rNBn3hY5OwVSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=16bY3K6D+odE3myfnowYpb5T7n6BHRruw/ovjct1Na8=;
	b=ZAKPKFYuEs6BUvfiBWw3Lq975S7+bQoM7h3QBPg3G7cFZ4Beg6eMnHOYW940hFBPMaH3
	 7n86057Do9N4S0ifzX69ioQjyr51nqRuRn2zs0M61EZC6O+wBNReVKZ41NbnHouD90cY9
	 MAVx+yhP6am2NCB3arTUUiL/WStoXGzsbTDyQOBdwIFtGP2XpsvTsvXtL+FNByT59UqyI
	 Bau92BUSOvQ0wYmdVuNUAiuf1FnTktt9NbjhIiJgsTpqiNL70YvCizuULYFZxC/YHGDj5
	 cmKlwXuF+mqIO+3kjiEPyvxrr/R0ho6O4/loSg3Et1DXDLEK2ROrd9wcSqA7qFWlSNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XWh1PiwA;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48DD6606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 13:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48DD6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XWh1PiwA
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bbf7ca2ef8so2437820a91.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 05:03:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798549412; x=1799154212; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=16bY3K6D+odE3myfnowYpb5T7n6BHRruw/ovjct1Na8=;
        b=XWh1PiwASXSm8b435NbrQ17Qw6gFVPCmFE6XmUNYnWdrRDqrwB6cev1sZcuOHnnVVL
         GXkuhsdvTMu25jyqb7WSLIGnCcCmgWXqAF3XIJEB6WVs4szG1IwdNGXDAFdrst+BC7mP
         HvuJyGInldWXJ078MI3tT41XY046QENUa8OwB/44DljszTQlRHcHMxzTb4wcZr+GUq9o
         oUSQUHe6LDFVMYdCr/90N3xcsK0HehE3LbrTxec+340PLkaaIcB3dFRz7SjrAoXqY5Q3
         qyLAUKsnZ6c67wx6XByV76JcK+7xDF2Ms3nBzE2BgqD8XlQt2n1DJG1282aGWDsVmGyl
         i+mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549412; x=1799154212;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=16bY3K6D+odE3myfnowYpb5T7n6BHRruw/ovjct1Na8=;
        b=m6wREcPpya3kma0GH0dgofItxdYvzo90SH2/9XMOKBp3r7qicA6PCJbnUqjBXgn2hB
         pKKvaSC1JEnltaWONO3dOsmb9ex98nFSWHDr8IM7Ju9g2XqmTagio+xhlckZhd1kOtOl
         o66ZM3A17+on9zQLvJNtPBsMqWcTfMf4ons83TG+5GOROqNa52ZVbg7EHCbclKU0XIlB
         jyuvwiyiy0ZYzMlQ1aBJzebQlp+K2hINn5jh5HeOxUkPCjgMnuBUFrvcL0295Aap6++s
         cPu5CMbExFBELUCdoYsQ6bvNGnKUMGzHZlsml9vYutwuve4G4GHtAse1FEt/xCEtnAl7
         TWAw==
X-Forwarded-Encrypted: i=1; AL+hErGBgTbRbduYU9azDvQpndO9FxJduRgXSoTJJFgNw83aTzBF0tzqYSTcN+cOIBTNT4+e6IRgdquBiGff@vger.kernel.org
X-Gm-Message-State: AB4q+uGlzS+Elkd5+mifYO/pW9mkl9SM/0SvN7IW4uINffQdPFCiKCd4
	KtEKanq8PxGo7LarabMpY1ZLWqcrHZZR3kFfI0zUgOv1Lo0GbGDf0r1VcSlXsjQ8pVw=
X-Gm-Gg: AZFdTZfItSrKCQv11AOiGxjMwIPT0jsURV8EUgZSQtPbDhdfbeTLk8tquz11j30JnoZ
	RjHjOzhsTB2kJLzkxggPVeWTv9RjnMznu5H3brJyaSNuWbemFnYpU5OFap9bGatd9NDXEfW7Tai
	ITMraRPQQstd3+xo4mUGDnO4t3SZsSB7nLyKS9pzN93MEoCu4Lz0hB+XAKOUheklAMOHPZGrIRM
	VrI5MglvX2SvglbO3imskqKeMYZUap1gP82DZwvIzbvTWQyZ0K4vTKFXA9/fN5T1A9pS5xyZRnI
	4VR7DJqyboFPU7g5kXV+fihe9VjscVACAlr+HAssqJFQXIECYcRh4eVchyVaOS3UeDjQ+StdwLL
	/fkmvqe8Hk7QSn3IYfFaydfwZD22H3NE/kjeL0L4nOnaMTFnTqb5b6ODBT3WHd59Kz7E+J+5ter
	RkedILS3qIbS49eiGswcTreAB2OfNJt+SsWOC/oW/imgpXnF+uuCz1eFkXNXDHl/Bj6UUyEvvJm
	bzoe+YDW6qgmJi3qfAEPhuGM8gtyvgq6uEput+r5U4SPDrCPPpbtAp1I6OGm+RPWJ2KxxZV56NQ
	4kIbrEcQZpWcgPgJxbF8fetViAQczMBj9aGaleVbobzEjbFBCjljGAvrvIFq0lRLrIGEmi9ASLW
	wAQAV
X-Received: by 2002:a17:90b:5282:b0:3bc:3119:e855 with SMTP id 98e67ed59e1d1-3bc3119e8b7mr9312177a91.18.1798549412603;
        Tue, 29 Dec 2026 05:03:32 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm26176353a91.15.2026.12.29.05.03.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:03:32 -0800 (PST)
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
Subject: [PATCH v7 1/6] dt-bindings: vendor-prefixes: Add Tibbo
Date: Tue, 29 Dec 2026 15:03:06 +0200
Message-ID: <20261229130311.189856-2-ag@ffroot.co.za>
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

Add the vendor prefix for Tibbo Technology, the LTPP3G2 board manufacturer.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 3dbc42c2ade9..b9796eb2013c 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1778,6 +1778,8 @@ patternProperties:
     description: Texas Instruments
   "^tianma,.*":
     description: Tianma Micro-electronics Co., Ltd.
+  "^tibbo,.*":
+    description: Tibbo Technology Inc.
   "^tlm,.*":
     description: Trusted Logic Mobility
   "^tmt,.*":
-- 
2.53.0

