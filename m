Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797035357;
	b=yOI902Ade0uzbvtVIRXT4rXLG7pOEkm4zdnRqXmvOiSiexUIjEJ/hzQHyFFNSDOxsOu9
	 XSpDRO7KBKZePoA7MKyTV3omyUiVyCf4qwem3WxFZhqu4lfmmhxohAp0Jeh8OyIVvCGLy
	 5SzNczTQGmm9uyQRIV0DCbkguieQS/HKChX3hR78Q4yQ01HS0UBHMpkkXBIvq8iPc6Iy5
	 4074djKxipnlPz5wCkw5Fu0N2ng6MCf0Y5jJPnbtQ/DcMN1q4vhXwz0oCmKboLFubfJgB
	 jY7S201ai52FGYAg6yIrduwWtAUfxnoQHwKfBbrS2mHIIj5JK0tybtakPE3jI/AUkgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797035357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V6EylDs3jOF3MyJ4fBtJrHvTl4ITtzUN6YrJgDa1zgo=;
	b=LaSIA73L38J1Z2DD8dVjiKP/vQlUAm3aZO6kZdMNq5hD3uIT7lRLhlJNptsAK23jnDl9
	 xHo2yNa4udoBFLF9VV+rezSzz1FlyDv5WYVhDOuduiakJDGN+mEdu3iA0TwvqNB195GVv
	 ++C7xn1j05YBmN4lOw6t8IB7agWChE9X1QnOoqevDPX/Yv0widgwXMmBoa+iZmFDCYF0S
	 /SEWR4FZng2TwJZkc3gH1YEVR7pG8cQnYMBvxLe8fSv5DQ1TUcNZ41hOraQuH4XBuinmW
	 Hbd/CIqnOt0IgxIaE/yQuiBXUUSjGmBOSt+D/r0/eWwZYfzpzYqzzVkF7z+y7oE/OBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iiqr7z1R;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EB1A606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 00:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EB1A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iiqr7z1R
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0213202fdso9159705ad.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 16:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797035357; x=1797640157; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V6EylDs3jOF3MyJ4fBtJrHvTl4ITtzUN6YrJgDa1zgo=;
        b=iiqr7z1RNBha8lQOwq1hHp4lHx48g+ZKZNMm3drwLVoV8g/PrChetyqvvbiP9mcTiY
         PRP1Z81jWrIOmvxZKHGzOSDttzYvaVmejXA6TmKjyFAnu41wDDd4Q5GTNFEribPxEV3I
         HEIjCLuzVRPvlliuNHMDyWZZiI+Zgw/GBLuaShB/g3gZB4+tD4LsI/Z/LC4j8GmrJP4R
         Lg/45L8Eoh4TAIWxLdljKXNQqg+tcmGKm7GzO/ei7zuIWO4oOWcCyLTZ8fbC3uW837NK
         HNlQ1KD0OkUh6z5Vyzk63HZ9WJ7uiTH/ZmQoAo3nls8qGKy33TbXPp4MQkuwB/FYPGtO
         gRhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797035357; x=1797640157;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V6EylDs3jOF3MyJ4fBtJrHvTl4ITtzUN6YrJgDa1zgo=;
        b=vvJuyJ4gCIZcpA0v2+M3lL/2fSoiJiJuLjE0D0O0/htxGXIrZlu+AaUjAoV0NltTKi
         uTi3ecOYEW0d8d85yE86CdDfmUJ9wVcRiNHvGy6z0qvCaQt4F/99G3X218GCx4KwIT2j
         kqbHABcchJe4/zOPdt8spASu6ByEAA8qAxJEgZjfizaoobITD+4dvLNPYw0SXC2xSRzJ
         YewinIek7mAoaLq3LkladDGPOHoo1LBkG6X6rAqMYpqNT9qZH+mTL2kspTNxZlEceJiq
         iN0eHr/VOtZkaCEtvCPZ+ypA+Y02JVLeQXCtP36YnniI995rRVvLljgkGBoBGCrCZlar
         e0yA==
X-Forwarded-Encrypted: i=1; AL+hErGNKlaxRmt2ymCycsZVxANjSWvPbvQnQ/TP9wX0z7nPqKr2vXeGyHuxEBJfRasa9bQ/s0HI7lSGxDJj@vger.kernel.org
X-Gm-Message-State: AB4q+uHc1JuaVnBCc3x4QhFdJGSHaPIXArpwq8sA8fbZ9UZjn33xU7H+
	W3u1TUORwjgFCekfMQ700NAkSk0SjNbjL5dIdqT9WJhufhkjtipS7L//QpjBGQ1pBg==
X-Gm-Gg: AZFdTZfzp38WXJRZl+ny2xz1CzgDf+MqkImILULrOUjYlIe4T8XeP77WOdEK6ZksUU7
	yNy0z0IS4QkUaTGk43DDbGLOfZ8cUTW+xUQfNojKP2eu6mxElui4sF8plMT8o6/osUxFl66+uBz
	a4WWV4R1eBj8BBOfgZjltfc4lPIRfyDCgodgG+TT40FeDSCK+DhlUJ8PmNeNRk2MryBbQ+huZra
	6CybS3GEzmMtNuuttLm3u33ZjEjk4Yp061ZT1E/UrqY+AFkzOga8hDfEkd3oJYd/iU43mqyEFMD
	qgqSgReiL6p3A79ejbs7fTeyKJIHfyGrWL10/+vXqHMAThkbKet+uyoqGwbqsdyZtO5Xbg8EIhA
	8Tp7QkVMuqS/OeZh2cEik7TCJ/hvMOknJf2V+f/wPc1pZJFpFvsyOrPKTF0fCX0NdJ/EqYs2qC8
	njsFA+OYVLaLPQx8UoONStz5r0hQlNXQ3Xwb241IzX2yk7vj83N1+uIYxj+denq1anwCmUCSIy3
	KRwaEFc943SP+LRCM6Bw8PhtGz7Zk0+GGV8GLJZLOoGQeu58jACALaDkE0H6pXnlllcWu2xwb3t
	M8NVZa1wVKfOlKrqFT4YRQ9w3U8oFimUt32Uiw7PlM5S4uUXhSU/wMRmnBwBpAFqVPHJqfJKvn8
	hbQ1qIptCUbJeYpRTpfs=
X-Received: by 2002:a17:903:2ca:b0:2e4:adb3:c776 with SMTP id d9443c01a7336-2f49f59a5ffmr2545565ad.24.1797035356526;
        Fri, 11 Dec 2026 16:29:16 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm28102965ad.31.2026.12.11.16.29.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:29:15 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>
Subject: [PATCH net-next v3 1/2] dt-bindings: net: altr,socfpga-stmmac: add altr,f2h-ptp-aux-trig
Date: Sat, 12 Dec 2026 07:29:03 +0700
Message-ID: <4c662383153b4c2a9045a70d50da90ea60f55743.1797033254.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797033254.git.jjc@jclark.com>
References: <cover.1797033254.git.jjc@jclark.com>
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

On Agilex 5, the trigger input that an EMAC uses for external
timestamps, auxiliary snapshot trigger input 1, comes either from an
HPS pin or from the FPGA fabric. The ppstrig_sel bit of the EMAC's tsn
register in the System Manager selects which. Which one is right
depends on the board's FPGA design. On the Terasic DE25-Nano, the
trigger can only come from the FPGA.

Add a boolean property for an EMAC whose trigger input 1 is driven by
the FPGA design. As the FPGA design is often loaded at run time, the
property will usually be set by the overlay that goes with the design,
which has to be applied before the EMAC is probed.

Signed-off-by: James Clark <jjc@jclark.com>
---
 .../devicetree/bindings/net/altr,socfpga-stmmac.yaml   | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml b/Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml
index a6ffd7b98c1d..83128d962604 100644
--- a/Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml
+++ b/Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml
@@ -133,6 +133,14 @@ properties:
       Should be the phandle to the emac splitter soft IP node if DWMAC
       controller is connected an emac splitter.
 
+  altr,f2h-ptp-aux-trig:
+    type: boolean
+    description:
+      If present, indicates that the FPGA design drives auxiliary snapshot
+      trigger input 1 of the EMAC (ptp_aux_ts_trig_i[1], used for external
+      timestamps). Otherwise, the input is taken from the HPS I/O pin
+      multiplexer.
+
   altr,f2h_ptp_ref_clk:
     $ref: /schemas/types.yaml#/definitions/phandle
     description:
@@ -201,6 +209,8 @@ allOf:
         interrupt-names:
           maxItems: 1
 
+        altr,f2h-ptp-aux-trig: false
+
         dma-coherent: false
 
 unevaluatedProperties: false
-- 
2.56.1

