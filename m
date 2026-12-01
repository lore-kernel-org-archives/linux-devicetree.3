Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113776;
	b=1bAQ3R/D3KqtKEGr6Tnin+dXm+fgPyTGmI1uJEJZF4s0k3ZtHN3F01/gv/dnTnib+Vr0
	 hRiuuQI2VZ2Q6p+dBgmw8uot9Lf9A2GWchzzIEsrrv2PJkiSTACVGwZoWDVM1MGe7cNpm
	 exhQpzXaxdEpJ4Ji14fnyvJmyPZvOfzyR59/2VkbCWEjthkqglvcPKSZBShVg5BzD6kKH
	 SCAnMnUkL688sqFWBOfZ3kU3qKk2MDeniwykvavBm2OIUal8NayNN0gd3PVGlZ9vWGn4w
	 QhUWB1SOY358LKKFyDQdF7dZy1EQfUsFKVLGCtwK1wM2ThgBQj4E018ezX/2VT6E0jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZEurzUDELZZGg5ciJzOXR7aMBt5XeShFJMeWWJ7iaSY=;
	b=liGa337/P5i0HqnNm+ngxBrTkG8/rXRiPX13OqIdY5SntGdqghZwO19Rxq/oClX9qUrf
	 ElGnOnoxFvEeXYLZfIDjFgMPexfJw1fycTl7UaUkM/A7P7eNIxJmzqU+0w+Sl4oDW2FJS
	 F6y5fwqeIOEyFlhW607ezLemgwBU6cB/XYe1iqdEm7t+TkYbBOz4cZfCHF/ZLWIx5y4Db
	 /K5UpK5h8VE6RyQga1vIqdu7ucNBSoD8iVxwIbQ5VBiHrvbo06nOKTHFnCzUMfC/C3/H5
	 AULIhluVjtqzEmvvCqTC2gYP4vO4gQZtfwRiXOXI0YYEi65W5Rm70Su41lSVVh/AoSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JJfUKZoU;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89BD6606A332
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 08:29:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89BD6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JJfUKZoU
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so7298442a12.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 00:29:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796113775; x=1796718575; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZEurzUDELZZGg5ciJzOXR7aMBt5XeShFJMeWWJ7iaSY=;
        b=JJfUKZoUA3AKFOsdi5K4ZLfd93lwE64bEkg4ge2+kz0sVgth0IFye4+3KoQs020uCy
         9d9icwA1oXGeunlxLvnkXL2Lyu2h6qahExkArWR9piPdAJT6TGnNPiwS8Wx3sopBe7Qz
         +xqfSf4VbCz2Fh3dr/7dvVtY5uEydUsNJGVw2w2+SR+RBASxqIS3uxNwe8YBENdhchdk
         CdsmLAi4ZvosvMC9lAyyyQqXm/Vnyauo8n+UAoicjBuBpCD6++XJ5rJRJXhT4Cjydd2r
         VrKTPvRQw+0NRulwfNum999zw6wEsMUnFDCicbs41S3TG10tfu8t6bWQfZSoczBcCo2v
         nLJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113775; x=1796718575;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZEurzUDELZZGg5ciJzOXR7aMBt5XeShFJMeWWJ7iaSY=;
        b=YHdAF12641S6+A2vcoXICDlvTCLXYfa2mY9QaQjSrS9nOOqN0sQ95IM71VrQnuo6sA
         p8VN6Zow3qzN2hlgtT05W8uxDKpHlWRuY++fT7jRrYpXzOyTT2uWoTUqEjrFm+E9boRn
         alJmXMAivQqENiti6y5QHP6H6z5iDihBmTcsTlx6H1Ghe0fkjuVx/XF21k5AM4EeCgPZ
         wedSHYiiKMBbXyhbmUNW7ltWcZQIM+TiaOgkmg+LSwSG3G4217uoG0jh+ggLgeO5lqsI
         2OykSEEwN6ci6UzqwFNANL/jNSUbErIBd03++Oovpys8P1ME3win+6x4lnAdYlmh2H5C
         XHjA==
X-Forwarded-Encrypted: i=1; AL+hErGJd2DoaPxQibI5zVo6s3Zu6Y/i45svzUtPHyd+W7MRKQ9xWjGA5Ze1LyZO2n8cxgQ0TzA52G1+ELga@vger.kernel.org
X-Gm-Message-State: APuU4Z+38XLO88zJLqO8esqjdoh7/e1YbWREGG6KHRFCa1O/uAldbd2e
	4KDxzSLA2y+nQ+cXrq5yW9s1nlYuiFs9C90BjKOexgu8R2B1FIUu8lbeXCYwVtUwdUxwN5OctpB
	qNYc15u1TvcU=
X-Gm-Gg: AZFdTZcdWBIHCgSe9USDwnMcNm/VlzCL0GQGK5Fh+qRr2mP43hKFtOU11B5nTeI4amQ
	9psPFs3b8jJbWBceQAlFVthaqlRe7h9636RY4LgXLzMrRxQijmy50vG1DqpqCZIfmhEAfeaMbrj
	2UpKG27poNxDzqw09+0Wcwmosi8y+c/HLdKeFNt9q+UfFtJpNoDMWlYT+4o6uLfC/23BJdn8aYn
	6+36Llw25xaGCOS6EiggjRe/YvxwhJRirFrooKLKtL8mOL+HkVafhgrUteJUj8h6jWUqNuO83O+
	9aF0fpo0gk1T2cX7cX4eoFUYzWoCcAmz1WkL40Rk4DP98R3+dKVpqIh1SZc5h+xRD/W9kdlG6fd
	94ziU9aJahM27K6SDb/2r71waCYAQ/U1uudYfcr9s8wpVTlR9c9T3Fat+l1i2OoNMOrv5IOWQ0F
	eWsNgXKxwfIDghh0DWOxEm30PgW++bk2uzlX+ebvQE5bIOSfMw9KQ4DD95XkMAryjB0nG5CzUpY
	KINUaUMj+Dc/9arHXgvRUKuiB7y6iMIkxdWtkDMS7yKwzq7r65SRzxbKNO4M4Pw2iZd9DXa71pE
	cvQ2ibGKxCIybzXKFPpyOHEWWpANU8K8rPc+LhNRKQE+gNNm+g38s1JxMdLBmHU/3ICAQcFRLJZ
	cu/hPArLJPe+yblsRCA==
X-Received: by 2002:a17:90b:4d10:b0:3ac:9176:e836 with SMTP id 98e67ed59e1d1-3b41c8d4860mr34692633a91.21.1796113774679;
        Tue, 01 Dec 2026 00:29:34 -0800 (PST)
Received: from cantal.lan ([58.136.75.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b3c71192sm41081844a91.5.2026.12.01.00.29.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:29:34 -0800 (PST)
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
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next 1/2] dt-bindings: net: altr,socfpga-stmmac: add altr,f2h-ptp-aux-trig
Date: Tue,  1 Dec 2026 15:29:22 +0700
Message-ID: <4acd4753fcf66dac0f9e7a0ce4e4aeb804d64f64.1796106489.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796106489.git.jjc@jclark.com>
References: <cover.1796106489.git.jjc@jclark.com>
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
index ce1bd5f2c470..d634920469e4 100644
--- a/Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml
+++ b/Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml
@@ -130,6 +130,14 @@ properties:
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
@@ -196,6 +204,8 @@ allOf:
         interrupt-names:
           maxItems: 1
 
+        altr,f2h-ptp-aux-trig: false
+
         dma-coherent: false
 
 unevaluatedProperties: false
-- 
2.56.1

