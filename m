Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526374;
	b=c2o8DE4y3nqDGl8QnYvaJUCnYi6Ca3YBI7v9n4yu1LGwcHHm3mwh/voZm9NplFUY0ELb
	 fpLzb/7qI8ctKKnHGyELBJPUTmp1uklLaLGVOfX2FlEN7zIxP5kEJwVW3l3NPIodB6yqM
	 qsoBx56/k2ZH0XTZToMLTx193MSFZX1/MqbMLYesXU3+ayvyJT9pPWTonqxOnVf5Ja6zA
	 t+upBw4aAjLzIDXxqVsN+eW2nB3t4vd4tGWerTE9prOuV8jk4N6Uy1qhSwGt6A/lxrdzg
	 hV05NxSEPl2DzJdT9BWXGvCPOw1F5r/kSrZvB5c+SJcbMS7eI0wFlXUUU6tQGK8c8gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R9XuGBgTx47pzI+oKbBGHPj1vBGds0Zi+KSAqMOh32w=;
	b=0ncZOWbocO+lP85FLQqyteKidhA7lQe2Lk+wUf1Kf7MaKNY+T6j5cLzWuiooQCUCeJkK
	 eOQwITLJ/lkF8ArDukCXEkf4S4EYC1eNcS5ZACSOY8ZoDsXUUoDWV3XLHH7vCgWKr/1ow
	 eDGc+xuT+d8THwib4ZTsD7tqn7MiqPW0k7Tl8WjfwcrJdmk4gf7noAFBdoRM0MbLu5DCF
	 J5X5BP11Ix6d4Ys6qx9b11E1cD7+yMEjXRlUeo3tVDR5oqU0+zSnGX2GCL2UTqX3HS0rQ
	 i7UpZ4tSuWX9dcm4V1z2bsHT3LYTkzEK37wC9Fx741kuvYIPWu7ytEDSxODkBNbqJ1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w3MiEqW+;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F7C4606A683
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 16:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F7C4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w3MiEqW+
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a2a394335so1240759eec.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:52:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797526373; x=1798131173; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R9XuGBgTx47pzI+oKbBGHPj1vBGds0Zi+KSAqMOh32w=;
        b=w3MiEqW+tEIxMIjVNwA9zAjn4TsrCPOn/gFCRB8xrmefKLG2HECyeDp6msuxSV3T4N
         nnVy3rZL7bC5CA0Vrm0ub37FZ851sA8rklB2Y182HhXXkpNR+BsvAiFBWzl+i5RfV932
         uD8h2LVrSMPMU6t5ZVCAsib3OfAQC0zyVi8toKwsij/3FZc1YI9zNQ0vLihekeSBlZeg
         ieQ7mN9tYocnSGwNWuGnvZWuvUDkjdDv8LFRhPGJlzXpDXdpu0QyihQPyAy1Gy8Jnvdm
         9bBuqT9s2JysGmfGOdKKuapaee81n/hVXzn2M3VAdfEHZLEhrDSvBNP55BCcgfxSbjuT
         Tk5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526373; x=1798131173;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R9XuGBgTx47pzI+oKbBGHPj1vBGds0Zi+KSAqMOh32w=;
        b=uq92nqECPj6SbL2iewOERJkNMbI2rW89+Ya++VXmULQQBoTxmVd4+kUMr5mFDxB2bS
         OqZggiCmqRIUoYAReoNwk4/Lf1pcbHHr2wo/Z5OUzDuFVXL1zTItmKxQtePSQO6luY38
         gBlAx2+E9c23/oO2uEOWY8BiG9NNZO23MAQ9mozh1bzXeedqI8gBxn88V3w/RUhiFzbU
         OSMXPSwwd5p8PTgc4AzNq67j/jbu9w7EixfIgNEzgqoRr6xdmzP4r6ga141OQb6PTrju
         nmHdk9KZqKiYEfV0NJBxwY/aPye/x0XDDBiEEQ5D7Lb/bSomixYHaNyiNegiIKP+8s7U
         v4Wg==
X-Forwarded-Encrypted: i=1; AL+hErHobPNlUcjZzaiKlFLzWgSvDozHNyfiPC2KKEr2NUc/ftn+16/S4PX7PFCFlpVopEI7UunlxSRnsPFL@vger.kernel.org
X-Gm-Message-State: AB4q+uG3AD3MV7kHktihz03CmUldUXBj3vUGYmcAUQ+YabyFcAY9pOcZ
	optInleuc2sR3VDSednTBSvxSIpFxtksSHZcS9v+z+nLjoMFwxDPH5gGEJIFUT0l
X-Gm-Gg: AZFdTZfiJGT9g9r6nbia0om+CswKgDoVq3IqhsbOQT6PXVwtCToJdndmzLOh9v2y3Ib
	vsVWPtQD8xw7LJrJuPktQswEfoNvYXa/5jY+AJ//zM/3frFuPRKZbGA4nB0AdZMUZHXnk72cErx
	rDFbil5HV80p2PeT40QmCcV1fpPhj8yNJ+LD1RrlBUwr0LwQI2eRYtPnnTokCaET53nIpHa+oGU
	p+aj2PlKKw4k1qY2goy0WMALIZPlbUff+Y+pBjIk2UxYSB6S8iPWnfOtWGxgL0Y9Ue0MzV2dI9V
	NPbvGegHDCjCxl6Ml15A4/e1Lhp9OhPsnPnDTkqrigp8ywckyY9+CASWEMxGxTYjAWl0L57qIPE
	C9x5DZOOXNO/nah3Nv+Rmj/kcq7OiKri/Gyqwwltw9afWwa+1vwY4l5uTBYAtgwpVNJBc/oTDfu
	VBCZLPa5C5nrsbu0VwoKUcC9TZDQBjScL1DkZyEsByqoyV00fjODfLd+qadukVKH0I3WHi0DquE
	9UnbwOzuZKZFJL+rOBDWWSCp9A6yqW19STkeRF7pYLvSTvJSqQfI1ZqnwSPFOyUvNGiVjcpcDYF
	t+M2GdleZX/c1qh3LynmAqMa03bol38xwUe1HIFCKLb6+9b9saivjc3kPu1gYNgcQ+bu5pmWVa8
	WigYApnAoTChc0i2hKG6g
X-Received: by 2002:a05:7300:5408:b0:387:13e7:d0bf with SMTP id 5a478bee46e88-38a725b2c9fmr2612237eec.12.1797526373120;
        Thu, 17 Dec 2026 08:52:53 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm22600755eec.27.2026.12.17.08.52.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:52:52 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Zhang Yinkui <yinkui.zhang@nanocode.cn>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH v2 2/3] dt-bindings: arm: rockchip: Add YourLand CodeBook
Date: Thu, 17 Dec 2026 16:52:43 +0000
Message-ID: <20261217165244.2284702-3-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217165244.2284702-1-weihong.guan@gmail.com>
References: <20261217165244.2284702-1-weihong.guan@gmail.com>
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

The YourLand CodeBook is a laptop built around the Rockchip RK3588,
made by Gedu Information Technology.

Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
Changes in v2:
- compatible nanocode,codebook (the vendor prefix, Conor)

 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a9f196c26f..2b213b3c19 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -1483,6 +1483,11 @@ properties:
           - const: xunlong,orangepi-cm5
           - const: rockchip,rk3588s
 
+      - description: YourLand CodeBook
+        items:
+          - const: nanocode,codebook
+          - const: rockchip,rk3588
+
       - description: Youyeetoo YY3588
         items:
           - const: youyeetoo,yy3588
-- 
2.47.3

