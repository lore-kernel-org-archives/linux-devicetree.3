Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528249;
	b=IlHgeTGUpbtaMqg3E4nQlIF2tEs8MNn+/cGiLeo+SyTVtAqfUbD4Woo9/pEbPtmUNelS
	 VpOfThGahE8HYl0DSF1oUYuxjl7uqo/lGnhxn+upGhsIs9zpdelN9GxAZNLGQmPbltjIe
	 KIGxKDc9LNo7J1Di8V2BxXVi1tz6XXUF13ouRmt+DdM3PegPolsWKxmsW6z2epeizzubp
	 JU5YJqftlLdZRbgctoyB2U0UQCJg5/Hl2DOX5Mkbwa93I43WXLh9jeSnKlgzI7ysvdOIe
	 4XwF1og+VA/GTMJ2wryZyv4Idfsq2D03CRsGMlh47Eji7WBFHI4QFP1uoQAIpPrZyEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=JBZgHEgy8NQPh621tDebtGM1i6BTpO0us0E2iVWG+5g=;
	b=nrg2tzqCrglVz5XJE5ZRpayyBwzbulGG5KsF9uMWJ7BdyfpV+CIyxLK7ipMPNCIyVPJd
	 QnTfBffInO4zdOJy1lsvt+fkXwe+ai1VKI3slAi9iNyf6sEjXiLYV+q2vJpGwGwAx8Fuk
	 c8Ei9/O43EUc3P104r5Tb4ZOY8wEaJeXLqdrsEGacoTI37sbVVl40UWiwCnm0Gp7JQmbz
	 v7HwKKUTEpXOWXy4G46AupxfawzXfuxWCvoavMuacZTKRQlNl9mX616u2aKa+OVdWbteT
	 k2Ob5XCwPr8xGL4UH+XToRxL/UBZdcSs9UXu7yJmZWASlVl3+LqzE6Rb6Ieh6LNBpbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b="QwD/dLSO";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCE3D606A6AE
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 17:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCE3D606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=QwD/dLSO
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so7845715e9.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:24:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797528247; x=1798133047; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JBZgHEgy8NQPh621tDebtGM1i6BTpO0us0E2iVWG+5g=;
        b=QwD/dLSO0CWts9kwWE6plagbFSKToDcj3A5jvnMt6U2IV0LwzBMziDLykOYRjZpkg6
         Pp2ZfA+JHKkrWrVS3DDklKJ2u6Vrij8hI9s7kjRNp5qyBiMn0HrdphxVPd8NUrmbO2w0
         btFpxDNX9on3Gm3SoTVPMjFEOKi2QxSUt/R7I36Se2q9PGOfMqKaKHLaCEwW3LRxGp06
         nq0qtP/JOn45BN67iolDkO1r+Ruzgkiil95NHnip6EMM79Sv4LjFTOF/t/Q0Ig4A2GT8
         gWZIFR6pi73n1ejYIkM0bPkNBXhICWYwB6RLhT4pK+s/2hOICbQqsrn9TSKssGSoTzXs
         3UeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528247; x=1798133047;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JBZgHEgy8NQPh621tDebtGM1i6BTpO0us0E2iVWG+5g=;
        b=Mun+JwBodLh/M40i/o348KtAqVJ5uXs0mvehqPZbmbeIrPKqs385V/DdkPd2Uw7z23
         bnQb9vQZsIyKMIzR8x6SZbRjGt+UI8t16cFjN3X5P9uwqCpk7b5Tv5pNumKoqoOMygO9
         pU80ZIqxOSCF9sEIQeZnp4PT6EB7P+SCE1NvF6zpJ1pO9cYhXeiGcpCzVr/9DGhgjM8k
         lqeq47sOwe13QuUIn8BO6uLjXNztI2t2MQfKz/9LoMLZpyLEE6gMA+aNSLXjFovS+/Ae
         Hf5InhKOvp6A+P+dRyBk+N+BSiRzaBk2Mcj4Gt1vt1eW8wtgu12BX65A0fmnhpJfYbuN
         u7gA==
X-Forwarded-Encrypted: i=1; AL+hErEdBmpQacZcn5UR99/3/h4ZmfPpTT81+QUXA3yvu9Ijul7VtAKGZTRA/Pmc8UXoWv3+MKxARpzxCP/C@vger.kernel.org
X-Gm-Message-State: AB4q+uGylnEg/Vo7DzvS6puA3Ylpr4/2hMGT7eXzp72q04JV3gxyXw45
	bSC++EKHrKvXK1y7fJfP4o71OuvpG6Qt6oxzzzRnP6Z6aLRsfzbbpCrQopQSElgDnw==
X-Gm-Gg: AZFdTZf4MQzqP77nZtcMMdrI0G8Zhv08QEyFGFEk6m0pTG7Qyr2SR8XpLATQfEhqAaI
	UcBNUf2ivKc7/PED3+bo/upf7xFF+2mzscWWHIrLlAmNDhT98+8OXibgptHoAaNTKzVZ8Mumrg4
	2vnYcLmcoXzR5IHeOmSpy8GccCTO7igSBS4yHLf3qxr6KkjCFGp6wIb6ENOsmQGwn0KQBEug/hs
	WT8AGSWQqNfK2gcXFWKhwKyO118BqHBAVkUTpBKAmQZSQ2JusSP3sAsAxyzX2o9HcIIRXspARjv
	+9opEGP4nQZudeylWyjHJ7SF1yr35LRMMrJNuQlBn6whfHNFC7UcJNAmjxycltUEHz/KKQ2Xksr
	0nTyzpiG+xyb0qlXeRrqfnQuTSn3HRAtHPi90DHYKddefbZifuz6C4XyGHAAo7zEDGkrjTUQeSR
	2UIDZeUl8zsJHyM0E9ctrb/CsUs15hklGatv/TnLIfond8ksuDkY6AslQVZYq64nDcFV+caUm9+
	2E7G/r4J3hHtMzuEHPD0TrHVjWow6LKaXmUkQ1KUnRfaRPdEU0g5hL4jnc4BJOa4VQ8RxIpv5vJ
	6gfZyt2O0bA8nW4U0kPaikkflVOankayn3dMXKsz1v0OEKVil6OCoov3iSMy
X-Received: by 2002:a05:600c:37cf:b0:4bd:a2ff:c0c6 with SMTP id 5b1f17b1804b1-4bda2ffc593mr10161905e9.32.1797528247247;
        Thu, 17 Dec 2026 09:24:07 -0800 (PST)
Received: from [127.0.0.2] ([151.241.171.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3712e39sm3531625e9.5.2026.12.17.09.24.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:24:07 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Thu, 17 Dec 2026 18:23:38 +0100
Subject: [PATCH net-next v4 3/6] dt-bindings: net: ethernet-controller: Add
 use-ncsi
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
Message-Id: <20261217-umac-v4-3-5b09ed224277@9elements.com>
References: <20261217-umac-v4-0-5b09ed224277@9elements.com>
In-Reply-To: <20261217-umac-v4-0-5b09ed224277@9elements.com>
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Po-Yu Chuang <ratbert@faraday-tech.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1851;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=YBpeCpfU6mV9ao1BRJLAOlwErIDs2RzS71VHpE4kUUw=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrJBqoMhRmFpDwYWhjdsImj2MDav/r3h7JLPlqR
 Mdtu/sOlVqJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCayQaqAAKCRBimpLMgN6T
 y3A/D/93joFMhJWTQmVRSiiCtsXazsHky87ILCITCF57Wx6H3FheZ3+mts3hWQA5h/d0ug5eGPB
 4wxRpvBt6hNEco5Yg6enxMc+L2NbhtGF8FGaCr7SFr/Op8NUakTq3hSPRiYuophYcgO19IhPlZR
 BRBmKeeMBB5geeNDrYq8BETpq1NS+U3JMKbebnTOODrZ0yJbtsP94IDwMqco4moragUv/LWJLC0
 3Mv0WaLvhD39YlI0iM8dx4k18f5clHzRbA2WGBnw0jateXwWCcnOeWYPpT7pnQjKXan3AmdshsK
 PQ20m9kxE0rLcImYNLDuZCW5/iFdYLM4Rlgi7DOpcRJxrcyTdkXBryd+aB0aMEE3xIAe1hmVZxG
 uXIH5l+FnWvlr8XY4S9E2RGWxfVizgrI6DqXqaK1bFleENx9Z3+q75zcbhaROx5ubrSXKyDL0T5
 DgrlQ5c7Z3dei6paIWzb/ou002Lz5QIBBF9pyd+ZvJPIXmr4oAgtAf+dehfgYITk7tAryGuuaxq
 KLvUxuKLTC32O+kEj63L2JBjnzYudMb9vuqXLBEKukSuFi2FVw5npZ95GtiKb6s+gww/pV+76IX
 JZWDUzpgkVh33rUJ1dCIAsperNWT+Hk0V1CLj4vnWkvXmIA9YxW23tgKEdcBWuvRUUk9DbQw5V+
 4nsLPbbQ+77kYnw==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

The use-ncsi property is used by faraday,ftgmac100. Add it
to ethernet-controller so that future bindings do not have
to redefine it, and drop its definition from faraday,ftgmac100.

Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
---
 Documentation/devicetree/bindings/net/ethernet-controller.yaml | 6 ++++++
 Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml   | 7 -------
 2 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/ethernet-controller.yaml b/Documentation/devicetree/bindings/net/ethernet-controller.yaml
index 30b2a335116e..e85ef9c68ee6 100644
--- a/Documentation/devicetree/bindings/net/ethernet-controller.yaml
+++ b/Documentation/devicetree/bindings/net/ethernet-controller.yaml
@@ -142,6 +142,12 @@ properties:
       - auto
       - in-band-status
 
+  use-ncsi:
+    description:
+      Specifies a MAC that is connected to NC-SI sideband interface of
+      a network controller instead of a PHY.
+    type: boolean
+
   fixed-link:
     oneOf:
       - $ref: /schemas/types.yaml#/definitions/uint32-array
diff --git a/Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml b/Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml
index d14410018bcf..6c53179ca474 100644
--- a/Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml
+++ b/Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml
@@ -51,13 +51,6 @@ properties:
 
   phy-handle: true
 
-  use-ncsi:
-    description:
-      Use the NC-SI stack instead of an MDIO PHY. Currently assumes
-      rmii (100bT) but kept as a separate property in case NC-SI grows support
-      for a gigabit link.
-    type: boolean
-
   no-hw-checksum:
     description:
       Used to disable HW checksum support. Here for backward

-- 
2.56.1

