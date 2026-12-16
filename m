Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436066;
	b=AdRTNpdKOCZGaDzMlYkxQC8dR2RdXDDe+a84BTM5Co4C8ysKnCYUG/jwG1L0th4p46Ga
	 vJ/fJol4sqbnWAAw1QXlFeUvsj4PCHDfhRAYRWMuaI4LZ05xVUVAJmv60j+yEltIQXwet
	 nuBBXByyx2kOc17AahTcsaaFV3+2+O8mqX7m2t3s6OUyPWRvCBKiKW/67+nD/dPsaePr2
	 qrx4r9wqoWNHaGMjhzIrLPO5kMdnFY2/W/CP5YZPnb5eO3+Ac7Z8AfGlAPTzDe6XFzaoH
	 7b0lMYxLb7NrwJfa2OITKF1skWkm5uQttNveEg8+L9PPIxRMDcly/Fs5dZS93pli78w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=W0aO4ipShtITlNldVfpZIWLiBYSwfztOwd8OiQ3Wk3g=;
	b=dW1zAvw2+Bvt8AcvqzMKWTFQbgRX0ORuv8+A+GRE1HvQNOZ7Qb0wLT6MXpySA2Dpi0B0
	 c1mYcvwMJ9JfUC8kyLIFUibjSKOWtY4UPX2pzOpuICFCBBUvB8fqVNF7fA4W9C40/Jg1v
	 wunOiYt1TtPe5nlrS2zhv4LUh9qzMSvxL4trAec+1m+zAaZgsQatSbAyueM2Gv9PP5XPO
	 +bTOByOSjzcNkEX3x+8pS2JWZEpID8reZE3z4gjQU043fbKa9uIjGm39RL1UTsgXix1rJ
	 8y0Ka5KFBqS5Khg5DXVNWEDyy/uuwQD3IlxEiH/T7OX0LbBkNlNKFlEDWgMOSbDfsnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ORfFYvUV;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26EB7606A32F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26EB7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ORfFYvUV
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1503296f8f.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797436064; x=1798040864; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W0aO4ipShtITlNldVfpZIWLiBYSwfztOwd8OiQ3Wk3g=;
        b=ORfFYvUVkTXp8/zsS91zQDvpFnqjDnqZHC1CYJ1RfwkViffSeNbwvEGJ/K1hGuqUKr
         n4qEM5VrnXRj50rT5pnBiwHVNgttw+oeN9t8f9UMrifOJaDcx/SXO385g3ap+AF1XDZI
         iA0UzK9ZtNcEO5a+klyM/q8v3hdatjm1CmSqILQ7GsvYp5eD1+1m/dIn71KqhsGdPJwm
         ty6yoI6yQp0pHnvzgU/xm22to/6dm+kHO5bfCRIpLeceh/cyZrZlvE2H98mEwp+Q7oYq
         EmxIgEBT5wmRN/XJjiZVJFgJU303vNZ50Y9LftvqJ9X0xOmKbFseYl5CGcWe5pxYOi6p
         FGsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436064; x=1798040864;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W0aO4ipShtITlNldVfpZIWLiBYSwfztOwd8OiQ3Wk3g=;
        b=Op5nzgfLrrEm3ErnFRElAcNYWZluyI03fHc0Kt24ficbwJl8TUqJARwEYbXZQGiQze
         uAfUZCzG7vjspMPojmO48PmBrlghWB4xYVP7NX9u7u+pdGdKVKzoLmThU20TZZSSlNv+
         Z/K+Y5orTBtWpM9xFxeaCCnraWZYwekfK801EuD/pp5Ncl8YUSS7DVrz1U/6ZlWP7UNw
         T+vR2o1nQ8BuSnw704PVmhtv8MwD12lA663JBzm6gD5Pnv2MubWtli7Gc6rkQaZ2o6u7
         m5l6qQtMmbLcF9cbyvwm8PV9131fYUeSN39b/ZHbFbfaTB0MJxyeja/4XKcrrDaV/7P+
         4+WA==
X-Gm-Message-State: AB4q+uEigRgO2Y40HFHfElY6i1oIuhPxCBfWoFk81GOqDM0TARSQrYv9
	h9wTpwsC9G/beSqS82zNylwPXI7CcK69VcFGy4flRoHk2OgoSECaDqI6urgQU53HdDE=
X-Gm-Gg: AZFdTZdrepBBGjpyzr4Om7YliL695t1BfYqbyh5pYCOO6UKsoePY/KntbN2faTjvx/S
	7GP1bFip2Z9ruxEn5MOTyOx19nT2VKgC0MwDmL20GvIvu7dtbGJ+jnq13+f6o977Fx2b2nDdPBz
	z2hXoCwo4rKEsOP3rewp0mW1f/jJutOezZbSyLXIsypdsA1laihc3s+pRbbsmBE9M89ov90G0o0
	RzWZVbNMbPTrZmo5tyxduPEZ99nnEqvZk+28Fh379a58Q2b1aJ+t0WbU1CC69C+1SO3fxDGVjCM
	jT1UjP8KtPgSP33MCy9DNglkKes+H7AtJt6dS3bNO/BiPOeIaksRB1q9qU3y0vvy5Z1KVuaX0Z7
	MgeeqNEftsjp8dwOlee5JYkc8x4xcRBbcKK6GGE03hajkrlK/jxpyeoH8oix/OznMbq1Qlg7VWb
	a1kLNwmssnj6bLUYl+xF03aMMoVpp53D6nur6jimEUHmDesnWaRDJORcio0K7loGogYfipfIsGx
	iiboJtQHlP8MmxEtpSm13sPBeAtzxO+ULl32DE7WZ/vDdXL+HEOVIP4eT49n0L3PYCGgsWsXYfu
	s8PP1VBFHBGwjYGFK7+SueIyGrTiBFCP6JbnALh6GLorlGTKoSX8hB1fvyh62uj33k/RDpImdCi
	EILMW5GuFmB2mm5oGygYk09A=
X-Received: by 2002:adf:e19a:0:b0:4e2:157d:9ec with SMTP id ffacd0b85a97d-4ea7d9938b5mr5036801f8f.43.1797436063830;
        Wed, 16 Dec 2026 07:47:43 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2715sm6529341f8f.49.2026.12.16.07.47.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:47:43 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Wed, 16 Dec 2026 15:47:38 +0000
Subject: [PATCH v3 1/3] dt-bindings: power: mt8196-gpufreq: Add
 #thermal-sensor-cells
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
Message-Id: <20261216-mtk-mfg-thermal-v3-1-46e033a34aa2@baylibre.com>
References: <20261216-mtk-mfg-thermal-v3-0-46e033a34aa2@baylibre.com>
In-Reply-To: <20261216-mtk-mfg-thermal-v3-0-46e033a34aa2@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-pm@vger.kernel.org, Alexandre Mergnat <amergnat@baylibre.com>, 
 Moudy Ho <moudy.ho@mediatek.com>, Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.16.0

From: Moudy Ho <moudy.ho@mediatek.com>

The gpufreq binding does not allow #thermal-sensor-cells, which a
thermal zone requires in the node it names as its sensor. A device
tree therefore cannot use the GPU temperature that the GPUEB reports
in a thermal zone without failing the schema check.

Allow the property, with no cells since the node provides one sensor.

Signed-off-by: Moudy Ho <moudy.ho@mediatek.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Alexandre Mergnat <amergnat@baylibre.com>
---
 Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml b/Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml
index ba7f506dee9e..173a5a72ecfd 100644
--- a/Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml
+++ b/Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml
@@ -89,6 +89,9 @@ properties:
   "#power-domain-cells":
     const: 0
 
+  "#thermal-sensor-cells":
+    const: 0
+
   shader-present:
     type: object
 
@@ -133,6 +136,7 @@ examples:
         #clock-cells = <1>;
         #nvmem-cell-cells = <0>;
         #power-domain-cells = <0>;
+        #thermal-sensor-cells = <0>;
 
         shader-present {
         };

-- 
2.43.0

