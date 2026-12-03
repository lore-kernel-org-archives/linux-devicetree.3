Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796256487;
	b=upbOeuNuKa9/6txbevjBZ2gUKti68xj7RfVWSJrq0nBeNekk/3RonU0IV79oSIdid7FH
	 mNVFaxhGPR9zbNsYV8ryORdleiog2ll78Ku7ghgk9rOj0XP6xTTNW5iivOV2t8fZq9BwH
	 1qD8F+gZ9I5vgL4tH3ULW7YKaRDs8izs9IIAvWZKRZqHMnJPQiebuX11dsC29p6b3+Wa/
	 dy3/h7P22JoATp4ITZy9gLH/R2jeF6WlAubkL0xtAuSdY9f0AD9Bo5ne9TsBwAEwN3XIg
	 3Q8Sv2oH6FfMMSlPNQY8RSkMw+2JtRSMcO8xdYbxccBzI+X6HLTP9X0lx2EgUjznq+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796256487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=3tBDirwpHaQJNj5+VCjvNrEUoiuvvSv4NNx+ZLJFUnI=;
	b=1dqGb7k5ub6mDKUE+F/OW1pDSv2uFctQeMOoo8MiggKiKIaDuDsKxmGoYLbKt4Oe0MoD
	 HqfSuYxC55JXQsTzFOvFs3+bZ+f9rXoZQfQfBOKxoB5mjdSYByDOHa4XGEtCrCSoAUuFr
	 mPVVF9NwR4cqI1LBxTCOow8ke/UAT19UuMw7ENy6PkrMAvCrUtsYwIZfkPOz+IG0lJmGv
	 M7uTsTU5hTmrzCeRvsIXWXoSdVANak+Hs7nwB0RbP7v3agZ27gllQmU/6TQi2PYzC1Ip8
	 SIJ6HP5EigDjJ8IRLemghoApEIS7B5KX6BqfsMUWub2MNnOm2XjhLJUglSxLOKNDo4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eaEkq1Ad;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09FB9606A68E
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 00:08:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09FB9606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eaEkq1Ad
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f048476ab9so94678765ad.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 16:08:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796256486; x=1796861286; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3tBDirwpHaQJNj5+VCjvNrEUoiuvvSv4NNx+ZLJFUnI=;
        b=eaEkq1AdQ3JMLthOl7mMxKCPWN9awt5+e9fGkcO1zsVUBsUNVNAzBINx7/BV3B26tN
         mcDoqUQt9UlGuSEet6tpbWSkwwfTqfbOR06mRnMYzHRFYL8EmdhdPL0RN7Jd8ydZCe+v
         7Ay//iuaYL01eTdYgwRF49Ec10uqYITGWXl63kJ/kadIpefZBRjqYTBtP9wIFwmu05Rz
         kQJfN0CD8nhbF1SenwOrEM/vfBBq9E41shaksL0OgvaCIYcNSo01akd0ak6TkpWhislJ
         q9d/gGDfHcx/eOXgezK//Ub6aN7fU2vW0W4T6gbIgETnRI45CVGPQOjRcl+W1LpkgFdZ
         2yxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796256486; x=1796861286;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3tBDirwpHaQJNj5+VCjvNrEUoiuvvSv4NNx+ZLJFUnI=;
        b=XHS3J2iOL3/jrIfxr2G7SAKjO50Cg9KtI7+fwz4pk/zOwmRZfasOZTtu42/BIxoT2z
         8Tq3h4hROf1L4vV1dn8dQbHLS8t94Tx1WpCLEbOKs/V/S0WRmnfgXV9GNv22xmw8JOXM
         RX1AwDxIaKyYiplNxHLS24sp/HmfbmeQ60kGUR+Aed7CiZhsp3NmorV93+/V6qwncG7b
         3l69WloaBNQi8UYAyoILj937wxucsYYpgPPFECP8x1gJKgeS6nSL8RjotWQdX7DK2NbB
         HhO6RPIqzXfWM4XbUr7J0q4WE0jDshthXVcqawhZZZkmzWOM4G7GBlGP4BMySSYR0gq9
         VGMA==
X-Gm-Message-State: APuU4Z//jQrB1k8d7Fx7JrNCxSIxcdigkFIt9ki50js5KyMEOrDdz1mG
	gCWYZZvk84ChWUdDHEqSJ1a2UKS9KMiet+QftKpQ5vV/GF17HGtj1maOGmfAEoZoeQc=
X-Gm-Gg: AZFdTZcZdrbb+UKl31qr9AucKJlTswsX+v7SRXFjO8rAjV0kUvfn5ZC7OcHRCx1Pif5
	CLDt6gO9hhnZDZG0yTC7jLlIydpaKM79v4fw3/MGpoTdl5ymA0KWexCOy2kb/z6KqZx0at6dyDf
	b/B5A7HcIjvuAr2vNKBNWEfF+4s2gkjrOo+9CxuHDcgaHBVkC3x8npuax7AnhSVtaLqsTtz1thr
	4rSMhJFXJOMz3Vtv9+b/26G3Cdn635Me2FjlDL9vo1blJZFo9MNi7uvtykhxlZZTGFMggXNj6MA
	n30YmUz8AumJaerkwtInSesTZ5kEcPmojlb1Lrk80bYl9XT2cASqGa2hpNKB7I+IDvz3jhUnY0L
	uF6tvoXpBUQwmHtPEpb1akmPXL8M+pJV/29EOPebJTKPmV1t7dltBDPKNeG7bxyepnCGH/mx/G0
	sG3YnINWVCuTPkEfiefPpZojUSPP5La4Re9Wp5blloycPvPAp9rod5c3SYjANAGUAu/f+kvGrt/
	7x/+PTcK+KaSSGNUjAipEM2+xHMjlW56i//KfGRmWptD12GR2dq1DT8K/JCG2RDID3YQesNhzIs
	DdAeMRPeryvwkEolxfBGU9nfQw==
X-Received: by 2002:a17:902:da83:b0:2ef:e5b9:5841 with SMTP id d9443c01a7336-2f050c1d8cemr449303935ad.35.1796256486254;
        Wed, 02 Dec 2026 16:08:06 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f03ee844acsm215110485ad.2.2026.12.02.16.08.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:08:05 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Santosh Shilimkar <santosh.shilimkar@ti.com>, 
 Sricharan R <r.sricharan@ti.com>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Roger Quadros <rogerq@kernel.org>, 
 Tony Lindgren <tony@atomide.com>, Bhargav Joshi <j.bhargav.u@gmail.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 goledhruva@gmail.com, m-chawdhry@ti.com, daniel.baluta@gmail.com, 
 simona.toaca@nxp.com, linux-omap@vger.kernel.org
In-Reply-To: <20261113-ti-l3-noc-v4-0-5084dcf4ffb4@gmail.com>
References: <20261113-ti-l3-noc-v4-0-5084dcf4ffb4@gmail.com>
Subject: Re: [PATCH v4 0/3] dt-bindings: bus: omap-l3: Convert to DT schema
Message-Id: <179625648538.815688.5717637829390443719.b4-ty@b4>
Date: Wed, 02 Dec 2026 16:08:05 -0800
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
X-Mailer: b4 0.16.0


On Fri, 13 Nov 2026 00:24:01 +0530, Bhargav Joshi wrote:
> This series converts the TI OMAP L3 binding from text to DT schema.
> 
> The text binding grouped OMAP3 (SMX IP) and OMAP4+ (Arteris NoC IP)
> together. split into two schemas because OMAP3 (SMX) and OMAP4+ (Arteris
> NoC) are different hardware IPs.
> 
> - patch 1 adds a missing unit address to the ABB regulator node in the
>   OMAP36xx devicetree to fix a validation warning.
> - patch 2 converts OMAP3 L3 SMX interconnect.
> - patch 3 converts the OMAP4+ L3 NoC interconnect.
> 
> [...]

Applied, thanks!

[1/3] ARM: dts: omap36xx: Add unit address to ABB regulator node
      commit: 07eccee40ff78350759b809ab2f61116f389398f
[2/3] dt-bindings: bus: ti,omap3-l3-smx: Convert to DT schema
      commit: 0115d68cc6bb8d5e2bbb78b298c874c1a2921c69
[3/3] dt-bindings: bus: ti,omap-l3-noc: Convert to DT schema
      commit: ab8bfe5aeed8130f0e6e3f63d3456622b9e7e1e1

Best regards,
-- 
Kevin Hilman (TI) <khilman@baylibre.com>

