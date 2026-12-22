Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959116;
	b=ICZosh6UhJjVW6juIOcL9pod1zRexG2/zlWUAYg35tmunG0jCAdEBrepHcfFUVyMQFZl
	 LRZadVZpTQtTy4NqrNFZO177TwMuVjf7MG39xDEaBnixCHs65EfIX9Z4iAhTIvIYxFZrA
	 c/qlyb1lkZ2V6Z9BQCdJXv55JAkgPyK6ZDzOtn81ryoQVRzIIyDElzsgkuoRWcGhGrVyV
	 JG5a48ZTlVw5ESjtYHthotxm+u8NW0S754F1QVLyBrJseY1pK52c666+GUh19wQgIqM1H
	 YjzfjZdUgm1DA4W+rvyuB/mdt5uvF5+NNNiPo4XV7mO9soTAGuts5hhNhlviCshEnzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ojXczY0mKBVaj3EOsZqBYtnFEWFo6vtmfRmE9XT/U78=;
	b=EAeTajjjnQdK30fCoBc38z+d1f9TtWXv1asuJEN2ts7lywD6yPFd5MOPY5Pdq7WZEqP8
	 J/TuWj7KiIGPtMf/+hBdCiOa2BEW9u4XZYM/Zr0g4gWPg3+SUccH++k/IOQsXq4Z9yPxG
	 en3NoGNk7Pvkp+zGQmkfqTLF6vfGxwt+L3yYW7D+mczvBEJCcQUA9u5/MpGoqhdmR9OYm
	 FRWaXbRwvZEyu6GAW2bSixzHIEUNU9y99FOxIWoPGEdoaVjqijslejXWevaXY8GvQhLrQ
	 uO57YJsqKUkLV//EI6mICHy7fDPz20j7nZcY4jAMVFnEjnHNTC0GKnixJQlhesYTUPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="ihsZW/pR";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEFBF606A334
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 17:05:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEFBF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ihsZW/pR
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so9964075e9.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 09:05:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797959114; x=1798563914; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ojXczY0mKBVaj3EOsZqBYtnFEWFo6vtmfRmE9XT/U78=;
        b=ihsZW/pRKvcKjq8mE8kE12mvsob25jtc+8vW6fv4YjHmPDbGHKY4Mrzqh282xquMRI
         Qi/SCpvzeAiHSzVevrB13+HEVS+vQFqG+CW8KfSnEcrd52JSenfNa6oZdSPJ6/HeJOqX
         Vjuyfa80xQ//SXfL/aMHXXcw18gBiOOiOiGov5CYObgoqm1pTS/KrsYlRZ15CQLaRQ+o
         9LxmSjkUINFzpkxI8IHL1LkxdGj1Eicw9fDeWQcLzNnC8ther0o1Y0YAuA1j72U4w+hl
         TSeq1/MkwSOCokWYBbgUPKMWMLneMvZS2R0PAkewGUu4y7AZAlDsRFGUuh0wdY+BPk4N
         IjMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797959114; x=1798563914;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ojXczY0mKBVaj3EOsZqBYtnFEWFo6vtmfRmE9XT/U78=;
        b=gwlnv4qDaXH0mN3HSCAFJOH/DkWRyR8rSl//te2NtbEgkAr+SPloHKPqqMQTbT4got
         XDEDwhCljjbAJPhHjCKTmNBiEkh5as/YDkFsIGje4pzDZCZQWsUeUsMqp06AJP14Jkox
         YggA7TqsPqmZLq8QLuCdUFsD7EHDNEam5mcfbpesV/c6ANuimj6w4uXC8kbw4oqUq/p3
         4G4EIALXlleZKXj/t7IndX7oydgh6PMRPhuP8QeSfIrvl4kH/4CR3LJgj4VlsVg4WCYm
         fH4mT+JMrnsvvAm3YYXNvjtJ3SBd2YyQ12OaQP59gRCIJujgLGdHlyFxv+ZWSO8HqQM1
         MNDg==
X-Forwarded-Encrypted: i=1; AL+hErFpZLw0KRSTjqm6y3u8JCEjBChbuAGBkpmWd6by+5z6vgicINAu21in0Bs1T+7ebgNaM3SSU7hhvzYe@vger.kernel.org
X-Gm-Message-State: AB4q+uE4YX9Eh1OoZQE1TbDBdLT3MNJj6EA8qdV6XlxEIZob2s6FlxfF
	3ExCKd4OAlRhewnu9zXRNDvw8oH0u/6jnzigHOXZisLbenAlP+YB+Q9lTNuavHYfrTE=
X-Gm-Gg: AZFdTZfaitoRUnV3eU1t90Kga34DO9U8Xg7dlryasSwMGMJCNBX4QaWo0QBgO/2LPSx
	FWR/ovHzlmiKuXcY56PmfKH35NxiVmu4rTYs7KbL4FkJ+I9a4Su4UIrrTtQB7n7tx7yHL/XlwMU
	Pql2Z78orVYrGUW4qDu1nPqEAoD3U9zOaEk6qzq3epCJF3EZhzbKm5NqkSrGhXkxd+wYScDiPqW
	lGoErd+2KXkdEHSeXOIBNoKAqjG42wqq2Q6AzKU9kdj9GvgIGg8lRaiMk0UkQq9GXNkoi8e537L
	dsGML4zeRgRlEXEWt16lbwHbdiwanrvX/Kq8m33GxthRbiq7p1PRkQU2Y5aAKRl3hnbO+BUnalp
	0yMcAEt26g6JZgb5PThmnQtCRDpsLd02Ymqa6LUe+DYPem8Lieev5oQ9HCYatNX+Nbv8KGkv71c
	yj8BCNnzBgx7usgu/IhKX54O1eqHaU/C5bz6bFOCU3EIomSuUZ7c/L76NO3LW7A0Xu5bBqCkXYa
	DaaiHEt6TIGf0OklNqtHvIeDAhiygqKLda64sfef8DXX1FigiCa2qb5ow4PEj2gcKuBdv7OnluR
	pG1IPB8QeuhTLR0cEgA9qigfEp5z4aHaD+Xjwi/uWMs0ENs=
X-Received: by 2002:a05:600c:3b01:b0:4bd:ca2d:63f9 with SMTP id 5b1f17b1804b1-4bdcf8b92c1mr50042325e9.11.1797959114193;
        Tue, 22 Dec 2026 09:05:14 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm21368686f8f.19.2026.12.22.09.05.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:05:13 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Tue, 22 Dec 2026 18:05:04 +0100
Subject: [PATCH v2 1/2] ASoC: dt-bindings: amlogic,gxbb-audin: extend
 register range to 1KB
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
Message-Id: <20261222-audin-increase-reg-range-v2-1-b2a3fafd59ba@baylibre.com>
References: <20261222-audin-increase-reg-range-v2-0-b2a3fafd59ba@baylibre.com>
In-Reply-To: <20261222-audin-increase-reg-range-v2-0-b2a3fafd59ba@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Valerio Setti <vsetti@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1093; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=qElZE6u2e911EEUpgJ+ieRpSz+4zeLrz6il7OoQT1kk=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlaa0+0s4VP+DJLk0X6FFML2+YO/QJf5h/LHbLes3F/S
 d+2bsv5jlIWBjEuBlkxRRaW6fd+F5SqPTROOFkAM4eVCWQIAxenAEzEdgPD/4QDeq0yPxv/f5iZ
 IPvoEOuJS0srM3jPXn2Uqrlxt4///NeMDLvl32klnd/0UexG++8sy9i9Rzd1hNg/t+jeXfVmaXi
 QGScA
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100

Following an offline discussion with Amlogic engineers, it turned out that
AUDIN actually takes the full 1KB range. Update the example
accordingly.

Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
 Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml b/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml
index 4df4796623ed..e0045f6566a2 100644
--- a/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml
+++ b/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml
@@ -60,7 +60,7 @@ examples:
 
     audio-controller@a000 {
       compatible = "amlogic,gxbb-audin";
-      reg = <0xa000 0x148>;
+      reg = <0xa000 0x400>;
       resets = <&reset RESET_AUDIN>;
       interrupts = <GIC_SPI 7 IRQ_TYPE_EDGE_RISING>;
       sound-name-prefix = "AUDIN";

-- 
2.47.3

