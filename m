Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898548;
	b=5BrMoYIeM579yum5Zw7JqcDMKqoSAZ8nqenT0JdNKykCCwthCatYOv5bebwYS/pj7WUg
	 85oBqDivvJn5pSnuRMC/GnzTNXqGTg3wA0tKTwWe6YwkmcbKOEH3VX7cQybcHl780W0y2
	 YSakvbc5nfv0c/VhAHGOOt+HGQn6UY3c6UOf8KFaM+80KqRe9yPMIezu9PJeKiYFNZ89Q
	 Ova4yKzygEEhMm7Zx8VDZDphmB1kZdJyRCxbq24aJvFBi+1NAWPkri6JvVJAKoyCfO/6d
	 rY75xSnUDi3OQMda06IRdiXQIiGcE4lK4MNXGi3HEVfEllbXhpFzBMhpSSR2I8Y2q1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KPtYJ693Lm6n5A5jr0bXYAuVI2U7EWBuGKgLx1vl7Z0=;
	b=2tGTAX2SDO3rkMFahWNmdIm7KDvYSguUDM6TJ+ZBf+OkXViPNP0jyEKk2vTQ3Dvk1bpp
	 gbuVUPTIXeU9PM0x9FcNrl954alZYvTO03ISXPhZs/SbCaMOpXAk+Q5WeHVbyeQjxnoXk
	 3/M8EDapVIjm0UUPJM7Z68h4R7ihrFI/Lng4ikcgIL/BWXFPfZ2DxuIe8IbukYgRUtgjf
	 SCMpQuuEJ5cUCVc989Nubom9jKiKOdv4nuhOt041kvQByJ0Ui7UxnEunX7lvhfJApaum3
	 oTHlIoj3a1dTAIW8XXdzV9fcnxymZodUIn/PIXKHOG5dlkw5guO8d2Qd1eAU4GqncSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HflrHl4c;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DED74606A684
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 14:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DED74606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HflrHl4c
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-387486ad5abso17902746eec.0
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 06:02:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898547; x=1799503347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KPtYJ693Lm6n5A5jr0bXYAuVI2U7EWBuGKgLx1vl7Z0=;
        b=HflrHl4cqegKW6U+rgA8xwQhrkWdjbIfQ6et9BRd6cE8p79fyWTaBsSVoFCIx+ceiE
         93AM8kRqE6vwaMepf1B+43AHIBa/hruQg6Af6YeJpTG9jQY4XhLAvUdPjeZWmRnZTehN
         I3v/+HDtMEw5dY2TPosw+ZsKywKzWMXzs507YvqDktWg+lttjYaUQpuf/ZcwZIV+XIrm
         A+ikwWS5segaKMXRrGvnLlCSr/X+IXgHOd6Mhn5kD9xtfgcrVxYcoJRasoj4JUneN2WW
         8lj3HxM4CK8nbVUJ4npz+MuDYcaPd9B7kE5pWLClu++1Z0VeYYpeUr5bafNH+f5Hj//p
         wbCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898547; x=1799503347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KPtYJ693Lm6n5A5jr0bXYAuVI2U7EWBuGKgLx1vl7Z0=;
        b=UJMlDVJ58NT+op9u3V8S695L3aayHihS2tpdpQD7gHoHf6KOK2zZ4WucYnD6vYgmVW
         WjIERn6T/i8Gxp2oIKCJTBYbO89ak+krm4smzb2sh+60fVuKvJQFLIosmpVCJIkPXyse
         OOHrwTA2ZcxePSjGKYBB88ONiCCL3D09X0wQq1xFhah+1qSiUBqEWcnwuf38u0Yd56Nq
         bmMTLmiweKpIVt6n5OQrIdGoxA4Snp2ILd87YgJ4OJGX2xMkkBibvwfinuAcVqGGYPTx
         bV2N/+i8VvVR2uGHKGbYyLVItuHlhG3YLLs+438Iuo0yS2lZJBKYMIsIA5DLR5MKkwiR
         Nf/g==
X-Forwarded-Encrypted: i=1; AL+hErEtSc4M4j8e9QCEeIvna5SyIVQW1Ih18wtvtTpinhnnK/Vf1pgODyC9WAHJ4K7y0e3KMHl+Ao6Qfo1Z@vger.kernel.org
X-Gm-Message-State: AB4q+uHgTHb+mCdaHs8DB28vBL74/nZGzEhy/LOrbDfQn3dQHBd18Vhh
	+Wg0FsDsUqnHM1Za17mRj/oA8ya9fpdDuCYZV8f++6DApFJnSBSjUl49
X-Gm-Gg: AZFdTZdvL06URKM4NHItmzsbCbMUL+yKIHQR9xLBNcKqVkV8IobfL+nt6BFliV1g6kT
	vNcCX9mZGsio5B13R1IxKJ8Gt7kYpzViHccINQCymFObwK08WJYlfQVIp2IydMIUwWVn49Ja8Pt
	2s1Uu6aogk2Miw74ak2ZLZVBMrByhntmIQMVhCreNdAcAWqxZVHGMrqpB6IhSe4slJwye9ITnDw
	x47t7lEL5Sp4tjV/eJFChLj3EXJqJwBE+LsmZcOefuvq39DH4ytiKsyB4BCdMAjp1zLohl06abK
	lzRPUBgs8jIGQ2LHX60LOByUhmYrcGhPc3uFIJ4yhwGkTQH2a9U+/i8UhQLyANwe4kVtLsgi3Ko
	w+OgZLLFSxltnSRMRJblJP7/7fd3vT1+D+f1J8GbEjOxMA1YH4EKuWGM5ut7CukoT0aU6G0KzM/
	I8hpCLzQ4oZcZwrSF1dt2LNTo9b1oVRHfr0k0fcfbYEMh+e/8HiKBhoNivJ0SbynzaYcrDnipGw
	S6tEVINzM/KO7gBlyYnF09ZgfcOvaVQgtpsBiHT7BQ/pTy5uGEQxY/na7mHFJh4lw0OqMllSAOT
	da56mNz6PN0oJLqSRJVvhQRt9BnhPemtkaFhTIx7KGsFe40MtfTIB7NunTBPFifQb4rJLomjmv9
	bzKrv7Cxv41IGR5tS
X-Received: by 2002:a05:7300:504:b0:38a:b962:e61a with SMTP id 5a478bee46e88-38b180cde8fmr52341371eec.4.1798898546853;
        Sat, 02 Jan 2027 06:02:26 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm93678492eec.23.2027.01.02.06.02.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:02:26 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Chuanhong Guo <gch981213@gmail.com>,
	Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Nam Tran <trannamatk@gmail.com>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 1/4] dt-bindings: vendor-prefixes: add an entry for WorldSemi
Date: Sat,  2 Jan 2027 19:32:10 +0530
Message-ID: <20270102140204.ac2bee5a9f9f5f2a@lapis-mainline>
In-Reply-To: <20270102140204.027e74fabc082e1e@lapis-mainline>
References: <20270102140204.027e74fabc082e1e@lapis-mainline>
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

From: Chuanhong Guo <gch981213@gmail.com>

Add vendor prefix for WorldSemi that makes WS2812B
individually-addressable RGB LEDs.

Signed-off-by: Chuanhong Guo <gch981213@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>
Link: https://lore.kernel.org/r/20221212045558.69602-2-gch981213@gmail.com
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 3dbc42c2ade9..07a1fb35e1b4 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1969,6 +1969,8 @@ patternProperties:
     description: Wobo
   "^wolfvision,.*":
     description: WolfVision GmbH
+  "^worldsemi,.*":
+    description: WorldSemi Co., Limited
   "^x-powers,.*":
     description: X-Powers
   "^xen,.*":
-- 
2.98.0

