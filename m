Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332379;
	b=2G9FAmXjDz4TveAIrxvqYwDKM5hMALForkYEnJIHCp130BakgnXapAu+H2XSkmOetFzx
	 Sf1vVHXTZdgUz/oGRFM2664FhVFxCi52F8+Cxq3vmOhqiXmIXLvlesCXCNej4Lov9gyvI
	 pgkXk7UrpJVNDff7h5Od4mx5U9t19iXE+SZe4at2aFYC5fiTSbg1kSKbJkUlphqpeDcpJ
	 8YyQHorowfyV6/EJbjvwF4vRANSdcKq+8SLfHNs+KnNTKpxKq8umkh6xKlCcgRPmd/kAt
	 w3AZYCYA/Ovf/tgaVjYD6oabLk4fsP6VdJTDF8lzFPaSaS3JeO0TwHnDstkYTDYRaFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7g2nKeRJaVsq0u6QH5XhJ2L+rEdH/KutAx3jpxOjp3o=;
	b=cxCf+wsZA/ETjUgk+Is3BR1Lc/BxGTDui458NcIZgFWMFQEEiF1UNAwSGhgHcpsmvk1h
	 O6aKDTVxDiOu4eed4dLwiAvu9Sh/RR0QrTiJIsmkHevfvFaL/lgFWXW97TvNX/3GwC2qL
	 b6oD27xDAYiQfGM09fqv0kEi3TT/qgI85JhfBL2SwOS/PBJvgusU9BlRo8rECPjirvh+C
	 t1R7Zfjw4+eEJKLhKfz4gB7W1G67mdORItB8Jo2K9iNRDuiEwAP65q6PyNEnYY6H2n8yZ
	 Yvx9FuBQ4f1D8fPeKRo3Nl7Hl709W4gSn4MG3owiopsX5rVzrO6O3sR3FGjnYYQ2Www==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Liq1a/XL";
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C90F7606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C90F7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Liq1a/XL
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2efddf749e5so5074305ad.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:59:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797332378; x=1797937178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7g2nKeRJaVsq0u6QH5XhJ2L+rEdH/KutAx3jpxOjp3o=;
        b=Liq1a/XLlTDOf0IKrY2vY888+U8dd3xt4t+lnbKFOeE0k3oyo16vjb2TLxEKcZ/Qg1
         grS6lh58T+dAGWfZVZ05NarrEtFRp6knwi0zsn/SnlraL8NboaE8qy6zW2eJ6hLqiQhA
         IC0d0qXCugHY+7WzA3lyeNyPjV86xPu1zP0sh9X+Pw7uZBdVNccUBG+kxh3JYAkWjiD/
         zHmXnfb+TAh30L99QAXqS+zvlzJrPN89G2VNzruTvL84lFImq8xr3CDn9qgzc54I1ktS
         xuoFMD567C/NnHP03jNJoMMwKn6pDtJt1dxEp7OOFezJUUSy00O90tFTrYMYeMb1I6AH
         g6Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332378; x=1797937178;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7g2nKeRJaVsq0u6QH5XhJ2L+rEdH/KutAx3jpxOjp3o=;
        b=uRejCWzvc98cDZrMI67nRYEHWPUoUhR+Jw7dxA9IYMtKIQfmbuceJcKNsH2qbnidC8
         7B6rTpAYFUATLXJ8ehIQ7AtSdX7pPWtlpndsS5DcLsPzKu7z0mnzrSnAOWSuTyxmNWpN
         Q1MEn4yUuiADbnkl2QcBbfdidyLWtlVT/Tm8CzdOqz9rUjFhrzG25d227lx8i6Cxcsa2
         qTRyodyiFde1d7qQs8AQ7LbxSwIFkZXF/jF0hVKt+/y4gnGQzCDlafNUvv/NUUwhSjUm
         qnoKOYpBt3NnRao6BptJDelhPYiaE2sPvfzYPTnRtxwWWzK/k9IkhXjET+EffUMz7Vbn
         dmpw==
X-Forwarded-Encrypted: i=1; AL+hErHmb4ddW4Ix6t2ulE4hSCF1tE1XoIwnhPJlUe18snsX2zUs5R23pEMmBnoNtIxqVNz65ik5cqSOjVeK@vger.kernel.org
X-Gm-Message-State: AB4q+uGjMDbfxcACjZwduHrhi0k6t8GH8x/ZjCbldBNIb8etrvgoh7bv
	RLKB2S2mb+G2dZIkaEY+hYELOIXXMMcMSKI09WQkJHV7LWYN1XH+IOCuqO/eQ1d27sbjmA==
X-Gm-Gg: AZFdTZf5Rub6RTh/YBivhvUQaYXQzW6RMChYd+poSE30K1u5i9e/R/5VX/QZo7u+ayf
	DyrjTrcTKqNPzCAzBRvKoYMQxwQYDFwT+Kd4NvVYP4lEo4E9I365dH8gN/0f1dQfvYT+PnwayMF
	ccNEBZJDZQFxXMzsbNeZbPrTeIF5lBabBxWFA4cp1dJEtvkiQ9FfUl0fsjEpoX4MKAF+NLc69Yb
	hcxTvGdDlAgVQp3clWOwqNP6HRXhHuGmyPrKHW+qhfN+pLumBAThGSAbHRgf8pf98P9xKGx2PCK
	NFy/uctbz/rgSUDZmZm1dQ1063N9qTsN/EtO4uUkQY5rNOtlK7XHhjMLwVUBgLwSl4Hju8o9/xk
	yYhoi0Pg5yGlZSekEGNWVB+ywzJYu8cm2TXrSpVSF+k0GffWGVFwdi9wWEXdnbGSeIEQKadPXCq
	AKAjeaAS+oZwUzOnRpQFgyZcTH/HfDzWYDAPPQmlXCdlVFF3pAk17ojtovnjy3g9ltVJRFY6rV/
	fINM9/ceigvTzdfKUDyMlwErqb1ZvNtcch3SwYlaM3kbrqzhKg7p+GKthHq3nLw0XqSZnriXCkx
	9YyvQJ2yMaxHzouIZTj6JVY8e9ov2hDb6hc92PgBAmgYJ8szKFhC18X2OQ==
X-Received: by 2002:a17:903:388f:b0:2ed:1fba:e5eb with SMTP id d9443c01a7336-2f504168c3emr13518655ad.27.1797332378030;
        Tue, 15 Dec 2026 02:59:38 -0800 (PST)
Received: from SMW032656.wbi.nxp.com ([165.85.218.237])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509baeff3sm15338875ad.54.2026.12.15.02.59.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:59:37 -0800 (PST)
From: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>
Cc: linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH 1/2] ASoC: dt-bindings: add MR-NAVQ95 WM8962 compatible string
Date: Tue, 15 Dec 2026 12:58:10 +0200
Message-ID: <20261215105811.704-2-laurentiumihalcea111@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215105811.704-1-laurentiumihalcea111@gmail.com>
References: <20261215105811.704-1-laurentiumihalcea111@gmail.com>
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

From: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>

Add compatible string for the MR-NAVQ95 WM8962 codec integration. This
differs slightly from the configuration usually seen on the EVK boards
in that instead of using the SAI MCLK pin, the codec's XTI/MCLK pin is
tied to an external XTAL.

Signed-off-by: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>
---
 Documentation/devicetree/bindings/sound/fsl-asoc-card.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/sound/fsl-asoc-card.yaml b/Documentation/devicetree/bindings/sound/fsl-asoc-card.yaml
index 88eb20bb008f..c0a0a81633d5 100644
--- a/Documentation/devicetree/bindings/sound/fsl-asoc-card.yaml
+++ b/Documentation/devicetree/bindings/sound/fsl-asoc-card.yaml
@@ -88,6 +88,7 @@ properties:
               - fsl,imx-audio-wm8962
               - fsl,imx-audio-wm8958
               - fsl,imx-audio-spdif
+              - fsl,imx95-navq-wm8962
 
   model:
     $ref: /schemas/types.yaml#/definitions/string
-- 
2.53.0

