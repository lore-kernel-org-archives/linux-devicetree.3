Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265967;
	b=db9pOSY2qlDTBVxnYD6VwU4oICAld2ta3KnKKYFWzR6qDDqtmvhbqAJ7qRhPoz/yfeFj
	 BISWaOn7z2qPKGU79LWF2JDKgtw0kYkVXI/1ISfJEINJc6NRkxYy5yNmFBPm4Tp3MDftB
	 SuzWCdODfnbPrHFeScGraeoOnWUhSh0/G/GwDtwE4avRzM0WsHFYB8FfcCzc7STUJQaaI
	 tKjWbS3Uopyp5nrKkorrbRO+jpdARg1UKQvjpZcdJKuuNe/thgi7otwreEwEiQq8iXImy
	 PMctLuPDEr1ZJSlw6R+Yi6A85cCXB92OEXpImRuhrjT2xrwYyTe6z57QLjwXJtbv1uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DlxvkyWgtjX5gGCGe/ukIvYTHjGvHLqJNaRiVOV9VjY=;
	b=MqgyByDPWI4eQbCbQJ3ZUf96AWvNTLIRN7+k7eMqdSr710rOmWAES5iAtNGpCuZDenaE
	 ER60/x7gyi7TMNu5uDi3qPNPWvYZG9/tFeqAkGZAxIvarraIaHPLIPXjZGcdt6RYlS/3s
	 vng/qjOOtH31LuCRhmRPQDpWAMz5xLLXcvCDh+4PZTV7+mI2cUd1SA2pSjoLD1vUNb9Hb
	 4lTZ/PzBZzudWJWB0c/vZJUo4uiH0XB7tdaxMajbjWA1MJ9jnepOPmnwSgwWIidRgyVeA
	 h5W5+BZu6TMTlXsnsZ37QxPjTqXmoSe/1nk6QJyO7gw7BZLWt9MJGrAGWDS5uuqIkmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rE2yGvhf;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51CC9606A680
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 02:46:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51CC9606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rE2yGvhf
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-385c497bf94so3773589eec.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 18:46:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796265965; x=1796870765; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DlxvkyWgtjX5gGCGe/ukIvYTHjGvHLqJNaRiVOV9VjY=;
        b=rE2yGvhfzsjpVcqs8tQdR7Sxnbt0g201SA86iDDLvdm4Uq+15+dDXQ5CAO0R+GfwNN
         rFID8Xls1pHJ/iqLJHU8BqS3RTAoZMXRA+no/DlKluMkStnYgz/FfV3nkBOqsRRcAegB
         IMP9Vwi+TTxXW3D/e4HP3D2z5s/bBYGmA8TNhCuKfrvwXU/QlaVp4YAJpGGlr8Mcfd0t
         /ZJOMmTtzyieSlTeXcBHThrwVs0zhNSwsyYb9dhx939VkjUmU5bp0T16qAU4Rghpht1Q
         jqWUSbKaS6J/X83ipby+dHN/kpW7IC2sfFomArGi43/7BFnishp5qI9HTOtE5RdG4eBy
         cWvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265965; x=1796870765;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DlxvkyWgtjX5gGCGe/ukIvYTHjGvHLqJNaRiVOV9VjY=;
        b=kscCe/z9zdxAWcq6ft56U1sUVoBmU1jGjmtY8XxlSv0dieUltyHKbP3dwBnivGpFR3
         ApjRjpcOjj6s/mcnZleht3/EPnmNg3NWfWP8AKlpiiljkpvAmHy2xYADoMep7frsDoDK
         uz+9k7LSbhSdvDreZifTLMYzuhXWEKiD0qyrMoARRLXH4nK3oDMqNEGICdhgluYxTBxA
         esLIMbPonlwCPg2trmesMCDiZOUG6hna7pVPFryKcof7ea0yndZrgUT2mhGmDobbfpFK
         hH0L26HtXGdssdK7PzZAYegSAXcf4Cl4UVW/9qHxRYdjc54r0J1KMgfkwuMHyUM0yi6C
         A37g==
X-Forwarded-Encrypted: i=1; AL+hErFvPT4v/82QOwzhAjfDGy6b/a/DYHPG6v67g7v3dOmxy7lUMcon3OvL3lfS26sv663mcJ81/VFUsDPj@vger.kernel.org
X-Gm-Message-State: APuU4Z8C3tNKjyA8ig2VJSiSvMQP0MT0FxN+nHNXjvk7ciVlWdxbs7LZ
	xiYvfZvx23dqf6pgllL4s8QSqqwmybHWYnGIqWtzJHGTCDFBuah/qM4e
X-Gm-Gg: AZFdTZf+uWi6dBalhYODIZH/mxBGWbVHKpS12PXMVUJ21SQmzqSMsmoJUXXEW4M9/b+
	+Y+qzKEnrJDcMwpIrqKWa38dKR+BMCnWsDWG9wzNl21+vczK/Cl7bihYaGYuJ2Zbd50OeVL3lLN
	f05+fKH1twiBtQqb6HvworIa+aSfq+r0EAF6lCdN6Ais/sR5irJZDMhieBtc/6rZrBWjMWRgOj5
	owcstM80pkmIrKzaa/7XvZS43erNM/uJ7wmQwJI8KAfGZBM/9iA0Z59lNKKCFS/UNZoBYUW+hhP
	0alFi87c4uR5ZBr1RSELAObzNzA34ltDqsKCr86XcYCFiM1Os9qbCTI4FDP+DnEa3lTDCy5fVye
	j+p6qhgGhRpOkRXzgHQdrq5P9ljGdwcXET8YOIHnmVj9DIpy3aISBgiD7IQzEHXLwEcvXqqBf5v
	EkL6rBrbQ2RxG0iwlR9Di8teZeflv3MudRrtzt6MuCsrOax+Bc9NoWQAhnI9KyipN8O9o3wHABw
	4B0ugL4IQlZp0Iff3EZ7EzGlXdhF8X1F23mCTiDwH6N8Rk77Y5c0QxWNPtxp8pzqjCqsiqPyjJd
	0x7l4q6W588300C96p5E0MMBFDPUwWxmEwD2PfVMjYUop9qEAJ1cyHs=
X-Received: by 2002:a05:693c:80c2:b0:35d:4185:5395 with SMTP id 5a478bee46e88-3856eb492ccmr44750353eec.16.1796265965309;
        Wed, 02 Dec 2026 18:46:05 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c090:400::5:6099])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567ea2cc5sm110161104eec.29.2026.12.02.18.46.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:46:04 -0800 (PST)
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
Subject: [PATCH v4 2/3] dt-bindings: pinctrl: sun55i-a523: one interrupt per implemented bank
Date: Thu,  3 Dec 2026 02:43:36 +0000
Message-ID: <20261203024338.13729-3-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203024338.13729-1-pmazzini@gmail.com>
References: <20261203024338.13729-1-pmazzini@gmail.com>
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
2.52.1

