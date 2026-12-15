Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343950;
	b=NtL+Q+vqV8OjOJjHHtlrWnLOj6jZAEK8XKJqnKmbC0OrkDLM76xvEk01/mKB75l7pqSj
	 i75plDHASVogDIRz5Ac6VWSgK8LD9X+6F/vlcn1DJ/mSebrhJzzsrMMaes0iH3PeSnvQo
	 WWzniIJdw1Ow9tRi9dJmDNphtRJGXB8Ylwn5nw6/fTwlf/X1g0Rr3kHo5It6HbZyEXiJC
	 6892VGbeJlD0x3ksdu4k1ObC1kjtkMoIgpmc84ZrJklf0Q391Un7eYjolF4k9N4KEQ8a0
	 riabIp6vkw0+Dpl6XiAFJp50SH5naLcTy6ytr3r2UkP1nIgwzNODWk4pobWQZ0I54tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=du9H4kO01Dt43ABjRckAw2gtAaH9SPWVQLEEoMjHeoA=;
	b=s2LRfAc9lYWPjbGgPnIvinJBwQTm/QZfgD5r/wzDrlumU1A2vN8HBbjrI/A34QDFI4wG
	 2e5wUbdRn3lCSPFDcKkYIyAHSmSchqeWVwO8mDCfNto2G8OybSVOUr1mUHLzPjH6zH342
	 pcnyiSxTu7oCFECMwqEnA+nhfE3IuhjGbq5SqbdkFCI8sZpGMIy7/iUjRp4g9fO4BNZiz
	 nRaBneQYFDkHM+N4GXlviy+ULUwh1pspA7sigxjnUUbjlSeldVZYQ7A+9oVn5crrmBsUV
	 O96xvc0B1cfrnfYnvJ9En+TKUkC0Nanddgud6ju0Q7+vXjn/5LY6Za5kztcXZaGtu9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OHqBGRC2;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F1E606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:12:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71F1E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OHqBGRC2
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e07f81c279so622847b3a.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 06:12:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343949; x=1797948749; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=du9H4kO01Dt43ABjRckAw2gtAaH9SPWVQLEEoMjHeoA=;
        b=OHqBGRC20L3tSAGVauu5cS38AjtjHM6xev4XbLUTi9snRs4WLK+sv1Tjwe/rjHlOTQ
         HlknmVY18bMwJbM30hqjpD8jIr54p3jyZtnYUynj5eq6IZVse1rk9AiWUiXm+sQ+AgvC
         eyR+mZeY1+nOuklAiQ+jAiRxvmr+A85/OHOieupPdUoOLCO+IRiQJSy3eraRfBmxoMPJ
         3LNgVa+QT7j0TrkmPJb4/JJCePREWL5LwCkThTAe9WLOdCJRdBhN0jEOrfC+eOuyxZxp
         2T7ruRbffIjNLFFc4m1Wc3iMx3MnB0cQcwX9AKUn0FPCLOVY+nK4R6TAHVixnlHMzZQ3
         /33g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343949; x=1797948749;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=du9H4kO01Dt43ABjRckAw2gtAaH9SPWVQLEEoMjHeoA=;
        b=Cy/gx26LnbN5SETqrWiuzDsUFAlIGlhUznxG1c9BVNRfvzGBYXPQ8GamnF3etJF4BR
         uLWbzDTUNM1ObUkCKw3lWNfkZ/vxgjvilaAyILla/24rCA2yvf4T1QU0jMBNVVFPss0F
         w/dZ61IglPzJVFDoHAgWmsY63PkJqEBLOtsXTC0akly3gSVgvf6MPteHwBdIUboo5oET
         WagHkHqXMPo2nr5UmYv2mxhEJ07WLB6kV38t7YRC/t/hKgHJed28VcEjY+dgaQ+Zo0Ap
         6DHsMSRLTi8VnLNQ0fHAsqiwfXTFkgkN2sXWw2WoH8bI1m6t6VotlOIQSmHHlXzl0IeR
         JxMg==
X-Forwarded-Encrypted: i=1; AL+hErEMe85gR9M8POvkqIR+7L0M7Ks6+1P5YoGTFMF/n0C2EFzpNkp2ZlSvMzM2xmVggOzUPmZLWsmv4jMS@vger.kernel.org
X-Gm-Message-State: AB4q+uEIkhRGK5GDV042QD2lv4S9hQHhsRnwqUDFMJ2jRT6f1rQGFqk7
	Qc8nZpHv3mYZjlilLCANDGhDxEgrdqdNjgfzHlKEi49ETuKpdMBrVU0R
X-Gm-Gg: AZFdTZdyNOaw058JxOKZyuQPj8asYoZYNCFWKFhle9vNR4ZTzf4FfEs45d+G7ei9yPY
	H44XBBT+j1PinAH1bnFstn3FBvbZAcxVK4rQdvQX11JT1L+n/c0rJRoadX+xgpuz15oZX+o+EGL
	4B2K2XKkJ15gv8GhNhgj4cSJuuEJrberlsbesJMddB/fVxn0NyyKVBZ9oIDAsukL2XhfYMjd5/U
	oe92SVQjZVqsb/7KqKw+SQ5Ozx5N4Kl9+DiFv8e5FikAW6nl2JqGBZmNGLRJiHHwIZ/oWmaG6ok
	DGVLl3DPtueyNnk37x9rvmRKiclg3ovvwgKPsOdLi0u4uyL0YnXrejQCGi4XLnpBhGXq+Q2mCd/
	z27VK9wQuR8N2qANAQOABBYRoogSi/mHS0/PQK0Lm7A7BpIB+fvPqas5AvBcrBZi1LmTQ3R9heR
	pEyOtxffFlf4pjsJEjShNdCPgtvNV08EcErXJeE2HKOF4RepsXuhR7L8qCZNM/WJxMtm7CMzs75
	bk3P7KSA6g9fp5XMvQh7vLECKkhcPj00N0oHQh5fQ7raRR/F/cOByOo37NF8hjfAOQ2qSh7YoxL
	FZo084l7x+0FJZS1GtO6hw7siB8c+ND33IBIRSRdXySJ+t53TtPPqbol5j7mdn4Q7tH46WfKylG
	BhsU=
X-Received: by 2002:a17:90b:180d:b0:3b8:a728:4536 with SMTP id 98e67ed59e1d1-3b8e9fe1df4mr8714703a91.13.1797343948599;
        Tue, 15 Dec 2026 06:12:28 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm4522258a91.1.2026.12.15.06.12.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:12:28 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v3 1/8] dt-bindings: vendor-prefixes: Add Southchip prefix
Date: Tue, 15 Dec 2026 22:12:02 +0800
Message-ID: <20261215141210.617139-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141210.617139-1-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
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

Southchip Semiconductor Technology (Shanghai) Co., Ltd. designs analog
and power management integrated circuits, such as battery chargers and
DC-DC converters (https://www.southchip.com/en).

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index a7d2f773df1a..dd07f2de251a 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1619,6 +1619,8 @@ patternProperties:
     description: Sophos Ltd.
   "^sourceparts,.*":
     description: Source Parts Inc.
+  "^southchip,.*":
+    description: Southchip Semiconductor Technology (Shanghai) Co., Ltd.
   "^spacemit,.*":
     description: SpacemiT (Hangzhou) Technology Co. Ltd
   "^spansion,.*":
