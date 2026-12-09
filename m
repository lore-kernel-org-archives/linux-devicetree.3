Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850983;
	b=1LWchyZdkBor2S6klzi3cbZm6B6Xe8yYg4e9JtLlzFLO51ApXjZaOJA1+yLxQpdc1gtR
	 QjOQb5jF3EYgHF3PLubY7A+Oum60DUN+rv8AOGVgLA0KHkxZ1dptDvQM4o+e0FbLajid/
	 taucRE77N8thuwlH0bWCvKMQ9p4cLXHGvp5NFt9atoLc8rt6AUBfAxatNHQ73KM/G/R2e
	 5RiCSNEETLm5NyUJt4cOavh85gvV5DaaKNdb8yznK/LafFzJ8ecHFxZedRG5V9WQBpbl7
	 qk1SFnyUBz5cKANU3at0nb/BktQDZM06V6gRU7rrPLijd8hVXEcjT2UcXWefXfAR8uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=6yS1NQOPKP0ir4n9nkBwvgOtROgiTcgcltcGvVOC+1o=;
	b=dcxawXRSVZfEhnY4iTn9XYAids0kUHg5IccqZiNGlR+cDhLoDM3LEhcE2buB+sXvikix
	 0fKukSb08cNonroPPxoJPw+BOMhVRlyh6fPsrY350jXAzbeG+jnpyAYadkMFZHrBImKAX
	 +H70BFpm7dGdbGpeP5mrGY17INklo8TkQRA+euAU/XRMA8IzDksKvIShVgZtrd7RJ3Z+V
	 dNyLvU4JdNsUHBP520bWoWPr8oyYHaWSOYnRrsiOgQ6kL1DVgPmlHbZrLcBBRisg3ZsAI
	 o2Gdo1pYshj9tJ99tGru8l3dWOwOZwCiJxU9p8O3LUPB89azB8cG93+GSeOIVX3vSsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=shf42uWW;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A507606A323
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 21:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A507606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=shf42uWW
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3874e580e2cso284205eec.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 13:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796850982; x=1797455782; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6yS1NQOPKP0ir4n9nkBwvgOtROgiTcgcltcGvVOC+1o=;
        b=shf42uWWK5ytUpnyOKn+RWroQFRgO+s5/tqkLCx7K+tzwY8KO41kqtzc4gCV+RKiaP
         HiGRzS/a19sz1ilzWWLqBxLUSJBCYnWVVufN2QtSMHSxy1ElGCJbPW2Sar71VlqAga0z
         UrFYFn8VVc3qP/Q4CnzuBKOuwN3u1e8OwWDUMoGT283P0TpYtwfZRV0mpeXl0w7m/uTO
         qzWPHXeWx79Q9++cxHqtIttReG8GNo8KGBXbjjAGvW9egjbiDWPLDWocWYSWaE8DHcfq
         rcwFAVXDuzVJxoRy3XTl4R20CIbYhV2ZO6zAQXFCJW53NzqinpZvtxirLdlCAZ3CT3Jv
         CODQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796850982; x=1797455782;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6yS1NQOPKP0ir4n9nkBwvgOtROgiTcgcltcGvVOC+1o=;
        b=h38fNUnWvqZk7GUxtdc8mMFEFZpZzAbg0vt/tOC7Dj342l6nK5tFkrSQOaWrvTUuGG
         BZ9OkfbSA1qLepyjt2aL3SnqsHUQqwR4BNaRc+tY5s/bs4fnBTYnfcC9MBSPr17TTIW7
         AHlUjFHqEJnXzQ3jggYoNhgemuZGNrgz7jvxQ7LPrrCQjvLyamLBACATut2IEPIJ7G/G
         d0VJQvgKJ8DCAsI/mA+u4U0D1fmK8D/onAVV+oJnWUTUURR4DDkr/gBUJMdgnC3q6d4Z
         NyCRJEeNPIrZa1hk+iIGOFkMTWNNZ2ZIDip27ITOsPiAubiU9dhyjhieYO74AR13viyN
         3E3Q==
X-Gm-Message-State: AB4q+uFs5fULJQDFIRJHQ52DTdJIzwYDrlOZQxMGFW67m7heURCyRE+O
	u37a7ZUb39Re08oIDXs/QfLb+IHEmkPApy90zzq4uxUW8DBhE3+k3w0E
X-Gm-Gg: AZFdTZc+Hdphle0n/pXQt5Zajflo6cELenFWzJxoIfXkiTPgg6O9mrF/mcpsFgUTm6i
	W8h8Eg02kzENkBgq+Wlmhgis4La2OjuVlSi9b53n//1kFOL+snKrt4YIjTJmpj9Cn0Gsa12dB0a
	YGNF4ErFJeCSuXqZP14V/+23wuYR1qnZC7P9thzwh5LRELt4Bptnt13t3mJARHVaen0a1r5yOZP
	VwlWeMRNO/7hIkh6og0NLdXcNuHa6Iy06dPiNBlsUE27QoCAOaO859gsUDimmqH3mt63KDtKKUG
	jLoRg7EQ34XMaqqWTGZ+fJaidVnEr8C4Z/SGcBLn9gLFf6edk2oNvBXN9yOP4hn1gJrLAaqzLTB
	Mci86RLYRd0KR5qDbk6mFRzupjf91U4/qr2cNPfRTtkE6OsOANrpFr7GiwEE+Vy+KwH5+J/qolS
	JJQXDaiKVF0DaYvas2iyVvAPJxryZQ4fQFD8J7s5f2I+Vd7U/dnb/CTQYFYjO0qwxWUjGAZuC+j
	yyKQGj2zXLCXAh770Am0FeBmX+h+jNV/GkXCtVtY1trXhOkb+qqbXvQKZ+jpmOmY8elUwnqa7+o
	B5cAY/p+K+a4GCj5H1UD6CM7hqsJvKTeJ7KcqWsg9xY=
X-Received: by 2002:a05:7301:10c2:b0:387:556f:93a6 with SMTP id 5a478bee46e88-389bcc0bee8mr7216369eec.1.1796850981833;
        Wed, 09 Dec 2026 13:16:21 -0800 (PST)
Received: from [10.176.29.252] ([2409:40c2:5058:c651:76df:dddf:593f:7c65])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6ada5sm11624282eec.10.2026.12.09.13.16.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:16:21 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Thu, 10 Dec 2026 02:45:08 +0530
Subject: [PATCH v2 1/8] dt-bindings: vendor-prefixes: add eets and newflow
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-ti-omap-dts-fix-v2-1-4b0904c4688b@gmail.com>
References: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
In-Reply-To: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, Bhargav Joshi <j.bhargav.u@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796850955; l=1338;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=otuYLJp67kBClJmtJL+uMclcYRU2ubXRlw4CaEDiyOo=;
 b=D2z3ZzwdiWRCom6jDxYf8qc+0G7gNR+++URJmRuDHC/xC7W+0YsY1m4EPKxTwci1r0cG6sO5g
 AcnS7ulN69KA4o5XDdIbmeF4L06FZEi/dL/YubPB8vlifhm/IwFhuJz
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

Add vendor prefixes for EETS GmbH ("eets") and Newflow Ltd ("newflow").
Both vendors have boards in tree but neither has a board specific
compatible only a SoC fallback. These prefixes are needed to document
the compatibles for the in-tree AM335x PDU001 and AM335x NanoBone
boards.

Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f10..447f1424bf9c8 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -505,6 +505,8 @@ patternProperties:
     description: Emtop Embedded Solutions
   "^eeti,.*":
     description: eGalax_eMPIA Technology Inc
+  "^eets,.*":
+    description: EETS GmbH
   "^efinix,.*":
     description: Efinix, Inc.
   "^egnite,.*":
@@ -1198,6 +1200,8 @@ patternProperties:
     description: Shenzhen Netxeon Technology CO., LTD
   "^neweast,.*":
     description: Guangdong Neweast Optoelectronics CO., LTD
+  "^newflow,.*":
+    description: Newflow Ltd
   "^newhaven,.*":
     description: Newhaven Display International
   "^newvision,.*":

-- 
2.56.1

