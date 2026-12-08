Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723228;
	b=2xXHfyov/Puz8LvqUn6+6AjDUHjbDETdoOMEJUAgCzRQgbrodURZZP03k9ltcAUrmCAB
	 Oe+8nvilDRcarShZGO+V/wJligQ8xJj5bQNKUYW3eGwR4nlEHuhenD4kzQ2wWwaingqib
	 A9zqWC4pDgnTvPuECjvdQXT4/ab1sL5ZsypTcFjTqtqdRW82999FgyMzCxdxB0IjvpYl2
	 e8e/WlFqItW8uge+GDvsl5uj0MY36uKDDZ0SkRQmmYpO4s5/blNmIyy3z+vUmibtFVSiD
	 hkJ/cCMVCXfS26tPbSPMhxiX/drGFuX7w44WTWKIQcioKfc0gMDXG6SxjU+fJAKxtJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IX9gP+J/Qgq/b5/dfGki5zRPkEejnVECK8v48yYCkKk=;
	b=X/VhgCqiZmRXgzG/9X8AjdvBhoVR8imQ0yzpDP2z0g+sDnPF2DGQAWbjYvgRCBIxVrdV
	 wtchH72pdLPgljR7iJs+0syKfuPzTPm23rIM0Ndk+ajvyHwPMMQ61h6Oz0jyEo0pGzYmx
	 vDZHp6GGX02FA1eMpaRwgOeQ1YMkylzh6h7whA/mUZ0SYv7j+tGaT3XX0NwQFGmFEe3VR
	 e6oUEGo266XGPCmS5Rvsjitnic3MnYKxUKZ+cuFkmmj07DeIpUbgJp1K1i31peVFtklKg
	 UDi04hynbqsXxgxXKMUwRjZKlBRrlXnH4QJb7DlkZyg0s32Mz1zFbUqjOpse8KedlWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytesatwork.ch;
	spf=pass smtp.mailfrom=bytesatwork.ch;
	dkim=pass header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LuZDgOal;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B49D606A330
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 09:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B49D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LuZDgOal
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso36373945e9.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 01:47:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796723226; x=1797328026; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IX9gP+J/Qgq/b5/dfGki5zRPkEejnVECK8v48yYCkKk=;
        b=LuZDgOalpTh/Gf9X/8pZdmYAogJE0KWz4YagHR9J63bNGfUj4j97oMRtiVvo3vpe1z
         O1Xsl1+e2uN++c8/9UZj4MoYdZkDNvJ+XG6okssJf4BqsJ/jkoO2k73GOOef2PEqNhS4
         +NdLe3fYuxyny5pSvvcOILNp6Lun4EO7bcwA04qYJ56KKM5WVyGKWGxMxkdAW8KHODbK
         luvpe37ifwsOhCaEY5lrpasqMBZPyjdcOqlOCmMt++HqymlAv/6CCYf51H//ODRliKpF
         /m2qwQ/ffKOg96FZ2XTEb6GjUKTLEncW6t4Ok+2OFhK13szi3cP3hyXR/ngcx/g8MXrs
         Vuvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723226; x=1797328026;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IX9gP+J/Qgq/b5/dfGki5zRPkEejnVECK8v48yYCkKk=;
        b=vlA6ZF+6MNvkl6EsCCSKvF4KZ7CIUEfo/MOd3xlHrtAl7PYpgm8tBX8BOgretbzq0d
         4xv/9Q/w4KNtEPVQ96wsUUm2h6m5ntmTG7GE8F9WJWTeV0jw4hjb3HKpVoydDbXziPS0
         WKdDbiB6qI4l/Q7u0iRhzm92170rUFdWV6YFQSP0dPlkzdFz7miZYRPdgBel4Gahs8dt
         5k+iQx6TLOeAMqDVVY8OJ9JODqAlPg0HXCpvNwfmo4lRXzmSt4ryH2z86MVHqcyp3Jop
         0NF4ikEi8VYI8PobbO1UkRfvbrU78rW0+EGtqcL3A1rSsScmprBN0RjmQOkU//rN94CY
         Xxrg==
X-Forwarded-Encrypted: i=1; AL+hErHDC5JSr61OrpmPGdxwvPN+2zvJ9Q1WNyscY4f2iF2HWp6hg+geg1myUB883ex57CDCjGYajN00EVi8@vger.kernel.org
X-Gm-Message-State: APuU4Z8g42rpqwRopsBiCoKBhNSOtP8sBeEG5FyF7OxzdvvxmZRvgXVk
	KYs9bO4BF+T4kmbB2xoS7Yx1n1uwW31/m8wxNDp7Q2fym97HrthhHbX02EL8uwt+I5c=
X-Gm-Gg: AZFdTZfalgInopYcOkw//gDy9qk2TksUegTcMgVsSUwCA0vZK0to7zkNMPVcgWHqtcy
	4lmPLo4Mmed6E0DbaGAWHtt+23b0wAUAKsyrEjcRoOnqmB37+DFXZG71mQU0xPO3LAJSc3+RZNN
	qUt+PfHrjsLu210MmFOZKv8U5JBmScT6ASN6zy543HQ2kuSYkx8us8QPmAmovIpfDr8tesiXhhY
	bgUyIq1YWXuYVs4SHJc3U/DSDt54GUzYunaGgjB80HqU7GH/jDVbenu6EgyGZzlBdgdRRIiLIJe
	xMMVuhEUHQQzpNpZ4aitodHqT8C7t3PZqXFVWemRDZIDY75I9WezFqKScIxajkYRHmt39gDtkzP
	10/ekpAylHjMKVxOdzjS2kTedsNguZ6S6AyURaFr2aGEFS13oodQtlLyb0BaxNxMEci2S5R+xif
	oD71b9rgsvMQf5fF/IYajtXkyOVEWcuJBrtJgajtLPbkr6UopFOMA827qVMJW19DllP+DSHGago
	aTmhwk3RLN5QEQoeZ6RaxzFzFenYbw4JV0S9xUoq6drOOf6n72wy0O0ilxnzAB58XnrmoxM0C8L
	3puHLPo+m2ZVkbX5CNM4gIHwJk9pG7qMtNAmMZJBFBJcuiS770LLT6wqjML2ac8iHx5JJNOeru/
	uQsvS1tco2A==
X-Received: by 2002:a05:600c:8b01:b0:4a2:a6e:80f5 with SMTP id 5b1f17b1804b1-4bbeb8bcf62mr283652485e9.11.1796723226679;
        Tue, 08 Dec 2026 01:47:06 -0800 (PST)
Received: from frobdeb.bytesatwork.ch (162.40.150.83.ftth.as8758.net. [83.150.40.162])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07bf4d26sm22726205e9.1.2026.12.08.01.47.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:47:06 -0800 (PST)
From: Frank Obergfell <frank.obergfell@bytesatwork.ch>
To: Vignesh Raghavendra <vigneshr@ti.com>,
	Nishanth Menon <nm@ti.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Forsch <alexander.forsch@bytesatwork.ch>,
	Frank Obergfell <frank.obergfell@bytesatwork.ch>
Subject: [PATCH 1/2] dt-bindings: arm: ti: Add byteENGINE K3 am625
Date: Tue,  8 Dec 2026 10:46:51 +0100
Message-ID: <20261208094652.524712-2-frank.obergfell@bytesatwork.ch>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208094652.524712-1-frank.obergfell@bytesatwork.ch>
References: <20261208094652.524712-1-frank.obergfell@bytesatwork.ch>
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

Document the vendor prefix for bytesatwork AG and add the compatible
strings for the byteENGINE-am625 System on Module (SoM) on the
byteDEVKIT-am625 carrier board.

Signed-off-by: Frank Obergfell <frank.obergfell@bytesatwork.ch>
---
 Documentation/devicetree/bindings/arm/ti/k3.yaml       | 7 +++++++
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 2 files changed, 9 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/ti/k3.yaml b/Documentation/devicetree/bindings/arm/ti/k3.yaml
index 9a0d62234058..1ad83660225e 100644
--- a/Documentation/devicetree/bindings/arm/ti/k3.yaml
+++ b/Documentation/devicetree/bindings/arm/ti/k3.yaml
@@ -50,6 +50,13 @@ properties:
               - ti,am62p5-sk
           - const: ti,am62p5
 
+      - description: K3 boards with bytesatwork byteENGINE and byteDEVKIT
+        items:
+          - enum:
+              - bytesatwork,bytedevkit-am625
+          - const: bytesatwork,byteengine-am625
+          - const: ti,am625
+
       - description: K3 AM625 SoC PHYTEC phyBOARD-Lyra
         items:
           - const: phytec,am625-phyboard-lyra-rdk
diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..b88083c1b0ad 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -285,6 +285,8 @@ patternProperties:
     description: B&R Industrial Automation GmbH
   "^bytedance,.*":
     description: ByteDance Ltd.
+  "^bytesatwork,.*":
+    description: bytesatwork AG
   "^calamp,.*":
     description: CalAmp Corp.
   "^calao,.*":
-- 
2.47.3

