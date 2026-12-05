Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491391;
	b=3ZlZdDk8KRZC8L3ffo3b/zmwmOBvo0PzFCghafvaAC7KxsRrK4CqTX+7kZLrQO2+FcpW
	 zm2U04EUm0OaH0WlTJ4FNngG7bXxRlEhGiaWL803GQSRcaFdbf1PIG6cywW9JZpCOXa92
	 3vhmHqRiyxgKmvAXc/s4pO7H21Ce7/epD0J/pdzxkzM2HpFBVq7TbCwRSuVTONdSKz9sh
	 PSHdoWjvw4CL/bCFPYyyCjZjnngNgc1ew92VbrcXTNS/kK1i4K7S3TE3qAF/Jt/fsfpcW
	 MWqoTqBZJqqg7ECC+QQLC2NZGwRol0nWK5l8/Fqlk75od2e1yF9SNfzNBd7TojgFEVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HBBLuqpxnQ0ISyMVJC91TAS39Sl0E/h2xHaPvRW6b9M=;
	b=3MT4sL3u//NcxQxnm9QORRZqWUwMdIZ8Ya6yazOmaWGqh0qXq4VrN+gE45guNCGoW7FE
	 in/hDmiQDqoDKpHSAS1fucZwu8umQfhgM+cnzALVmKwmMUZMPs0T5U4PQ//Njg82Mvuaw
	 HXTk75x/K4oeatS2ipgy4k4SOF5wcb0iGvI+D71NPElFUkEuS1x9srRHwe88PDMpnIPhS
	 Ysao/OWxCrrJAoRNxS4YNC0pZePDYWVietLoCrSyKFDYHLyl4Lu18nvju+yO6hKhHoVJr
	 NIIBj7rI/kWjhBaseKEzUuTh1mTFbLFPGUAXuhuL9H5+fViSn4WFSYr+zM0N9s6MNxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OgD3b5HW;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1E8A606A330
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 17:23:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1E8A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OgD3b5HW
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b413997581so1289812a91.2
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 09:23:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491390; x=1797096190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HBBLuqpxnQ0ISyMVJC91TAS39Sl0E/h2xHaPvRW6b9M=;
        b=OgD3b5HWsYe7+X3bWGm0LFTBDUpVeKDuJVfqJwiu3FhT792xiESkHPUY8oSgaJm4U3
         Z74OHgzw6k9o3l/x4J0xqni2eiXGNuKssXJT0ktFDDFokGOyNqV2D7AZ6F7l9fI5LvrZ
         d0poXGtIU4ihIbwp5+rs5el2F5J7z1DsL+g3t9tbMVJR8gnrxXOQYioao9jxXBv/46Z7
         1p9oF4iNZq8STpocX4EDdvTrXQce5cxTHcoEzTnPf/ptC41QGehbOg+riabw2AdJvOXu
         FR0WOuqFVSltpGz1plcjtYXRI63xhwmbdpP8jIZx2RIhSa1WIGzfqbVB4ajKtUOFxTtf
         XE4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491390; x=1797096190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HBBLuqpxnQ0ISyMVJC91TAS39Sl0E/h2xHaPvRW6b9M=;
        b=Rp4FYzTkevLj+TUNbYzrzyHL3OfquYxGoBr0efTQPuFOsgrdqUF0r6efx8p7G5sWRs
         KOF4CgIeEK2nQ7lcBPhncaaLWetPZhexFSugQPgpsrqppxCIge8xNcyMJPxJ3vBRemvv
         tL9wAV/QMnwtNZeb8j/NwI97mIwK7hHZ00VZSP1qLXtWccBAlca6SJnKy6Iayj9CQUWF
         86oeRFdgXPHxd3brBu8dyANLz3Z63PaScHqQNWbs+aVDVJSIyTbZxW4USjBiG5haZhCI
         McDVWpHLnIJHpCKW1BRfST4otZWv8+02OyqOgbEW+AxTxPv+UoTCRd/VT/VvMAoxiTra
         CkLQ==
X-Forwarded-Encrypted: i=1; AL+hErHAT1RZSP5hHIieZZfGPfDJyB0Z5waPeoIn/31J8Oq6EGN6deDMIvPArLEi2+2pfKO70+gKnT554Mks@vger.kernel.org
X-Gm-Message-State: AB4q+uGwh77RHTxEZ91xlI4v79gcORW7fgmrm6xkW+6Q0kdVmh42Kqt5
	trH4KWpNHXb/WLSrwNUNRyouO43QgqCPr+EoNnxEPCY7NxnZM6VOwDQt
X-Gm-Gg: AZFdTZe8flkKeAewZ41/Az+AIsiU9AwAyN58TuuBKj+kpUXyd5M7oBkCSlphgws83v9
	y1336DL7IqlTo222he4/CYLdsLxqKWLqmh3G4ItfUaWti48Vs8t2BWKY8MoTOaiNfYMthVoAvSG
	rZv1l0F5lOOP1/6d/EpyC97PRCHXrkTQShyr6kqb32ogH8CXoM0VzQjLX9YbJAq0g51C/D8T7L5
	T7xJkFzD9TdPh8RRaZQXsij8ko+nrWvuonJUa26LtnPcUa7mGFSiAw3xxpV/FQr5iuohcUYk3mO
	irth8U8cHzmhendnSy4v47SCGabUobNBvIKzWzTXz2KAY7799cqpA0ZvtdHE2AncNaLOZsdBAu/
	W/KodmGwVAzoSvRS5Q5Eu/3brMo2yP7ImxQrP2MtAjtOz1L2HBnPOPqxpqaHqmbymiAjmRDntmR
	/I5tJBc6zu4Jaocd8CeEe4QFOnGCmNQYWec61rfMCbc0qDxhzXoWzJ19DWUy3Q7aJynUg8g/8Mc
	ss2rjk6Olu1o5+FFuRS2x32YXl1ppZ1fdUSWUIRV9pJQyowaXFB8tf25oOD7q6uO9kJybePMWFB
	m1RxHx5taLXyBrjscF659QKLF48k0MzKstB5sPMpqI9XzeEHocANBvui6VjD+fZdvcIobtbgzN/
	q3G3PdzIkQEgoNuGUxuMYz/tfAinlARtTzU8yWuoymh+x
X-Received: by 2002:a17:90b:2d0b:b0:3a8:c0cd:57f3 with SMTP id 98e67ed59e1d1-3b5e0624366mr4969182a91.18.1796491389894;
        Sat, 05 Dec 2026 09:23:09 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.23.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:23:09 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Gleb Pesin <dormancygrace@gmail.com>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH net-next 10/13] dt-bindings: net: mediatek,net: add ralink,rt2880-eth
Date: Sun,  6 Dec 2026 01:21:49 +0800
Message-ID: <20261205172152.3142989-11-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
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

The RT2880 frame engine is the one RT3883 has, with a single GMAC. It
also has a single interrupt, clock and reset, and no ethsys syscon or
WED.

Add ralink,rt2880-eth with the RT3883 limits.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 Documentation/devicetree/bindings/net/mediatek,net.yaml | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
index 5c3ec3b3a4..97eb4229de 100644
--- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
+++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
@@ -25,6 +25,7 @@ properties:
       - mediatek,mt7981-eth
       - mediatek,mt7986-eth
       - mediatek,mt7988-eth
+      - ralink,rt2880-eth
       - ralink,rt3883-eth
       - ralink,rt5350-eth
 
@@ -445,7 +446,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: ralink,rt3883-eth
+            enum:
+              - ralink,rt2880-eth
+              - ralink,rt3883-eth
     then:
       properties:
         interrupts:
@@ -475,6 +478,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - ralink,rt2880-eth
               - ralink,rt3883-eth
               - ralink,rt5350-eth
     then:
-- 
2.53.0

