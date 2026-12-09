Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824533;
	b=lV9yPTp9ZuWX7drzLsMH8hAe7VxMzClgNAyEfSytlpADDXkQGGnpf/1y+KXm+a7Yz9cJ
	 gsgeOAmfKcX3Dtd2DggjFfpbtLjM1OKkQKJtMIGwDZmU0V8n34hCzKc1Mjo9HUgNdKlVd
	 deY2+nJbwVHdLXjy/8spQGFQkprRJ6+b3boYQOiO4PbhVN/3Q67+EYBuOjp6gyKvJCzGE
	 mb28rXxzUDaYUvt3Tt9e9TfJwdnwSDnxjN32sH918cuEfMMWOMTQyt9KXQyE3PJTNXZH2
	 UJC7STSOixTIHef7YE+m9QBRMnkHnQnwJbQPp4Jm+m5MO6lbC6xWxxssAiai99841bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824533;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=+g10Q4XiepzZINZpMMu8FAQCeUj+Y0A5fM8VnN+jhGE=;
	b=AoWYD/3K/3i2D56iuZFHpV5QO/FL1ZtwPk+jHXDasXmED8KQ2TnjyFHN9VX4By42Tg/N
	 L8EKOv7izc429SmQJLmwGhkdnJ1+cJsXNJApHisJ5xn5X4n0wGP/OeiPkq88PJHJCGtmA
	 pJ4hD2fMdzEgWW7ah1VzhnB/p3qB09OyFYlq4HjKunMtMLmhtMlqaFupfscB82pg5FhKR
	 vD4bDp5jfBBgXZgSdPJlL0+TEdRy39Ei8ScxmAHWpx0ensMesoNLoOX6HcQULtQtiDg6W
	 Xvf/GZBRIq5WbO5Q2Of2N9TBEdYNiP2x3RKGQiN2wZhBK6bo2PXEQ1dkQJMaADGqA+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wVpD3hXO;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98BC0606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 13:55:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98BC0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wVpD3hXO
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 401EC1A19E0;
	Wed,  9 Dec 2026 13:55:31 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 13C91601DE;
	Wed,  9 Dec 2026 13:55:31 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 263EF11ED1832;
	Wed, 09 Dec 2026 14:55:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796824526; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=+g10Q4XiepzZINZpMMu8FAQCeUj+Y0A5fM8VnN+jhGE=;
	b=wVpD3hXOcjUhOYe0Cvg1bnEJe/CEZzZckSr4IfuRCqOK5nPAe6FD9ckLFs0ZwSaEqDTs1f
	jUIwXdDMs+O2AwzjkqgznUcr7KU2rsRGna81E2aFmUSniR4AUBun+3DbxpFn3VQPvEnlRa
	utmgCb3gY+C1i49YnQrvSsgKexnmTG1qv8nMJaQ8QfGamvsMLXs2bW75Zhzb2Mli6PZjk8
	BhCNT/Qz1G+DkTt6jyCFvOyhteu2GBgJdKaJNFJO1bnI/mP4UaPHANfg1iW+Tx+5pwvMOp
	mEx3VhDe5IkpIUiBs3sinqrKf0NN4Nig8d0+948ocDCH7ER1bDWIJMmmV6I+Xg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Wed, 09 Dec 2026 14:55:09 +0100
Subject: [PATCH v3 1/5] dt-bindings: nuvoton: Add NuMaker compatible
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
Message-Id: <20261209-perso-ma35d1-upstream-dts-v3-1-ea3af72cf809@bootlin.com>
References: <20261209-perso-ma35d1-upstream-dts-v3-0-ea3af72cf809@bootlin.com>
In-Reply-To: <20261209-perso-ma35d1-upstream-dts-v3-0-ea3af72cf809@bootlin.com>
To: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>, 
 Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>, 
 Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Steam Lin <STLin2@winbond.com>, linux-arm-kernel@lists.infradead.org, 
 openbmc@lists.ozlabs.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

The NuMaker board is a carrier board on which the MA35D1 SoM may be
connected. It has a lot of available peripherals.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
 Documentation/devicetree/bindings/arm/nuvoton/nuvoton,ma35d1.yaml | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/arm/nuvoton/nuvoton,ma35d1.yaml b/Documentation/devicetree/bindings/arm/nuvoton/nuvoton,ma35d1.yaml
index fb190db61525..972f71a7449c 100644
--- a/Documentation/devicetree/bindings/arm/nuvoton/nuvoton,ma35d1.yaml
+++ b/Documentation/devicetree/bindings/arm/nuvoton/nuvoton,ma35d1.yaml
@@ -18,7 +18,11 @@ properties:
     const: '/'
   compatible:
     oneOf:
-
+      - description: NuMaker carrier board with an MA35D1 SoM
+        items:
+          - const: nuvoton,ma35d1-numaker
+          - const: nuvoton,ma35d1-som
+          - const: nuvoton,ma35d1
       - description: MA35D1 based boards
         items:
           - enum:

-- 
2.56.0

