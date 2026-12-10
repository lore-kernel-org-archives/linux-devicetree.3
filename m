Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916497;
	b=BLlM+QzM6+CZQbSmbrO9vjLNs2b7B+mwebakXCEKiSIwHF2B5YIFk0GGW+hP5mvPD6sC
	 wVT3CNo8v5tyD+bYR0yLmLLK1h6jEDIDqZKlvkoUogrghXF8SkebODEKYa391daXpGq3n
	 Lnh+VlQj/eJIKtMEmkZdqTCoQtpnoHSeJyzLfCaOnxRoYBA8A0qMAQNlOXrIXw9ySQ6BC
	 mLrl7TZ3VDBsDitBu1EGL4K2dTLf/lwOvfsn1MV/jjgHXynARqcyHhPLNA7HM2UGw+YhJ
	 4+k3bB06sCmaMzgDoPpC70qdTJcU/38fbH/Y3tWcd+phlT8TPH9mD3Bcl6LbDyqTPFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z74NiEPyYDCLRYcPtomtUjt3aqwXQQbSi1CXw3BSYy8=;
	b=pcI261zySXnaiBxXV5cnN+BONopP8qssx084OdimHGbrPTTsWX8zCTbyKa9VNhBlOjZH
	 Iq4OWKdlHnodL9TOTaFghikXI40wvQWyPj50mzP0NaHdMOglFIbNi9PuWrRZou+43fXDV
	 vtMzDnZYbuTxnCtxSS8BDV077oaPfY/hCYpbkd8YVNeYSaIJF0hPFgxoALr1tmyQAOlCO
	 Yc+10L2ideR3Dqf9InGFI1UDz4Ce9+MjeQIzpxrf+IbPE2r1nlivQP1Tb4cC6icqGVkZK
	 aeFWKDjvOaw7/PXcxiL207ECW296UIasHMKnRFYOqHQpq7xTC2rIZPpZ8QEgyzQnqqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GvPOTWNY;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE91F606A32D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE91F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GvPOTWNY
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f037bc348dso19228035ad.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916496; x=1797521296; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z74NiEPyYDCLRYcPtomtUjt3aqwXQQbSi1CXw3BSYy8=;
        b=GvPOTWNY/84nqvXemhPILmOtZpSe9y0Ko6MGp1hgfuGBwosmrEq+CqzxKA5uqhU32l
         YP9CWLaKDIN/x50v/BD+0DpDdXxy2KlW6nATEiskFG41o2DiHxcZzU7CnOLGMhsLelZm
         BgZtVlLVneqLj795A4ptslLFE4sQfl06prxjaEuQqJ9qS0ITDsxyhOFwTWbtjsFMIHsz
         evPFEe7864jVUS5vNk5ENvA1r2WHiUi6lo9GEV49oRtECKE2SOvhovOfrgDfiF7MBYTV
         /VzFNPBN339IYUzykhm28yrBz4Xk1HS2CLseMbjEJbmFocV19GuAuDqgwo3Pi5eS1IC7
         03JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916496; x=1797521296;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z74NiEPyYDCLRYcPtomtUjt3aqwXQQbSi1CXw3BSYy8=;
        b=WyIfw5Z4XCMLZP8uO1gOpQL+nqZijiWbBAjCmTqw/7OgGmJ6dAOMWFh75uaTivoO6W
         dexndAolTmlTWQtd5bJs0jYvrpNZpcwnDtHn7sq00qeh6MkY7RL6wjOACVrzQtzAiPIR
         Mruxxw0uPWabPLjAc/5YoAXuJz1h0/W+NsS/OP8vERBEdfSbC1GtQy59rLPH8NAK0vZX
         2oB/PcoKmHA0e6AfIC7pyL5qjTIqZp7mnYek79LtV7JvDAvOE4tGfUwCf6P9f7ycFG0L
         ESWZx9nvZqb/MKJq64bNHUKSJpQcsncGo0KfGqjKUhLABYun+4iXpnhnlHwykxQKG6xr
         /izg==
X-Forwarded-Encrypted: i=1; AL+hErEfRuk7T+eCOf/fdAoYuY4mHIZZmlFZCWDfr/SaZ6OfrTOyJTDsH3c+EjCaW18PVlf5NPGcvIkhlP5s@vger.kernel.org
X-Gm-Message-State: AB4q+uGLb5iHCnNNK/dxAF/pjqnITWPAbIsil8pUDM4Zt3JURypxCv2K
	GDzkXFOQ5kgAVCbWKRLfs3Jxp3F4y3TbHOkcgBlirpFLGCcI6rWC3Jaz
X-Gm-Gg: AZFdTZdckzg4F9pVAwsOyRdtMsiAaoXAMZvRRUbvYJfHoEjqMx24HGbEwg6LgYw8vNe
	jiusvORHufq9EVHlNLoyt9AsUvy45bylVYzoDcD538qdT48YhpbjLwDq2kxDndl9jwAGywML0EP
	DB8nOS03vifwRe4AAyPlMsLXeoNgTx/RrRxM8laA9wKsQuw9ZAOuejenRwKXbenfZYA4eRDGj+V
	AgSZ+7+aH02kv2eT7dhIYgjrjqO6ITCVjLfnULffwSDgJVTmaTxnvxT6WsyoAd9ui2YTF5W0Axu
	sZaVtHU6lcsnYQGn+RB3x0sJHvymxYlAT9vEI4sM0OQZo/TLrWqUKHGel/+SsEE2CVHD5SnMfih
	8NHY0DvnuhbcPWuYCU3l/bjmT7mwIc5YDv+UQonk12IzU4CDoiXIUgVpKzJqrcV99uLkG4hyRq8
	l/VWuPVftDOb0FZNl1yMpsjLoSAMegfuXEfVksCxR/2F7tivQLjCCMDDb3GuNgOf5mrMenk3ozl
	1jaX9sjyNxKD9jOrZOkr1c2I7dqzxCbmM1VwPwj18iDXy2K69nvYmuJawhuVvmlBV8V3AEtfEWr
	i4cClDEXGHFmSkZ9RXAVY+g=
X-Received: by 2002:a17:903:350c:b0:2f0:b56f:d865 with SMTP id d9443c01a7336-2f42c54e7dbmr74670515ad.31.1796916495951;
        Thu, 10 Dec 2026 07:28:15 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.28.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:28:15 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 5/9] arm64: Kconfig.platforms: add ARCH_PHYTIUM platform option
Date: Thu, 10 Dec 2026 23:27:27 +0800
Message-ID: <20261210152731.95070-6-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210152731.95070-1-idleassetsd@gmail.com>
References: <20261210152731.95070-1-idleassetsd@gmail.com>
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

Add the ARCH_PHYTIUM platform configuration symbol for Phytium PE220x
ARMv8.0 SoCs.

Based on original work by Shaojun Yang <yangshaojun@phytium.com.cn>,
Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 arch/arm64/Kconfig.platforms | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/Kconfig.platforms b/arch/arm64/Kconfig.platforms
index 49dcd7be82cef..bea5ebb5ac874 100644
--- a/arch/arm64/Kconfig.platforms
+++ b/arch/arm64/Kconfig.platforms
@@ -331,6 +331,14 @@ config ARCH_PENSANDO
 	  cores for a minimal latency/jitter datapath, and network
 	  interfaces up to 200 Gb/s.
 
+config ARCH_PHYTIUM
+	bool "Phytium Platforms"
+	help
+	  This enables support for Phytium PE220x ARMv8.0 SoCs,
+	  including the Phytium Pi (PE2204) single-board computer
+	  featuring heterogeneous FTC664 and FTC310 cores and
+	  integrated platform peripherals.
+
 config ARCH_QCOM
 	bool "Qualcomm Platforms"
 	select GPIOLIB
-- 
2.47.3

