Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630547;
	b=HpDOUBizVyFvitjEVL09R3Z+RGe/645d7By9hi8nmGbD4LpNxknOIUu5zsSyHlXYbQHp
	 DxCuhMa8sQnVPcambiJGOgMv9llNW7G6hrOKydnr0WAPipzYcqcnAaSCa5z5i/5xC+pCg
	 T89+7N2I+Utv9R+kWagutWhHYGt2Ncuv9QSzAAc22XG+t8I0jz2UW+FbUKv/h248j0LXR
	 mIGEf4V+JCXsvgpInZ45GO45uYjYYVV3nE65GOYTdX+Tz7bvciyFw/MWd7UkWDwfjxbfX
	 xsWI/t7HCpgHj6269MEsawBkZR4oFvCzJyF+HqyDplzHL25yQ/mKORh8P7lG3zpMjIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KYV9xXWG61Co6pS6erfy2rfmDAtqmlqYfc0CvW/ezSA=;
	b=Jsf2+gy9++G3tO8WwP0NCbf5rScFe+jXgYkhw89M0cnOu3WQ6GBwJFB+dQO1uNR1bi9I
	 HVTz4OQxV7RuRLy1FWLQfia0wajjNDFhP+PHS9sPAhnHPkPsvFV+JVt+gmDBH14qJQlYo
	 CtqwbBJDJG3PzoOIRuyrUgcCNWGxXFDFvOVzGHowYht7fooPzSK31ft23McaxsX5P+iUK
	 XuimXlzxaL1dH/5r4R9oTz/xlPR4FJi9MqW0d47JiR8eiCDS7VWT+w0kwps94kbYd7nb8
	 mwe93XMGjHtkhy+wmOJzDv7NIhT3F5bjDa/MupjfdxkM6tXIetXkCfmymsLrhzuhQCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YZp+sEBV;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3490606A32F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3490606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YZp+sEBV
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f045b921caso20188445ad.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 00:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796630546; x=1797235346; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KYV9xXWG61Co6pS6erfy2rfmDAtqmlqYfc0CvW/ezSA=;
        b=YZp+sEBVx6tz2VxNYtGZY/MeAQQhrLMxS6pUKeg0XSIxzrTy4WfjjLEDXnOQwjWk4e
         VnB6YzZ/gSwbDbuuWwsQZuHMIjwNdNZ8VdSLnDK54UxU50wXPDobBFP7sEqrXx5BnWZa
         ffgi4qAYVW4x+z0A5A4Q4HWVvuf6vzHgsGOgksYHoGx6MzAw3PhGjGmcJIrKaVWFC20I
         jtSXftj684bro1WgXnJiBC7I0yb1MKBflx+X/M6eUN8UbqQymH1coFdxuT379v5nRi6e
         VcDRdR3WDdnRURgMYzVP5sPkWzY+MIqKfsQtYLKsdfYTc6KD6uisBtWXrUuBJJ8NS+3v
         tCFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630546; x=1797235346;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KYV9xXWG61Co6pS6erfy2rfmDAtqmlqYfc0CvW/ezSA=;
        b=w5mM8S3lKWIwcTv6ZGw/6KSGavCmLty33kCSLOxcRpa2wXupaNlIPz0RYOZdRRdA4D
         xJZU60Q20yCqOelkra7ZpQ/GEGyPA/MuGiZWzkNByjFeUGK1MFcWO8TZqEh0C/phXAK3
         eG4yTvJd2k4aM5pEac2KobkJ9R5n+31rNrPGwFT2iWEGDPZ8+3MV1S5b8+tS7fYzFPgt
         HqhGUkgpKer4HTK30DqQu9+HyVF6H30yLCyTu3DpYeJY/7bBW0OeR5T33ktM9WthxVkq
         OybKo7kAaOkegDGALgCyv3XQbsxGuMoSvwRLyvTLrM6pBbouaYX3z9307PY24stLFrzr
         dSYQ==
X-Forwarded-Encrypted: i=1; AL+hErHoyi1XtBygAQpnIniJBaRbqOgWT+qDzKECJoemH3uc7e2GXqiPDZXHpYxl/D+3DZK6p+grrPAx+pMW@vger.kernel.org
X-Gm-Message-State: AB4q+uGIdSCD4EYzfQAwC659FKd+QiIwL3LUa8glLHAptlKNXHrArFHq
	ATGrUczcXrmwNnvrHiWDlGeDrC4lgUPMC8B6UvfRguxulAKKScQ6m5tW
X-Gm-Gg: AZFdTZehKjhss5BBJv6HiZQIFPUYpDQuxup4BwoG3Rhqn8HTOzaHSHW19DnOXdTNihk
	yJbwTz729+sxZzDG6Txsg0tXqm9N/hyOSlC/42iNAJ5y1skno3+jc7lxKUQF4UggvIDwlb3JvAr
	QpNQP1Pjxkghwuo4YGigwYZNh76BbV/pxIdPG/A31PBtyCBvJBvUem5KNxaLaL43wtfZnLgej1x
	h69lRMCjL9vrTWdCgyRV886uVWM+0kBJnEuXSarOUZkI5q1VZE4v7tLd7YzM7HCDQTcbs0q57Oz
	DnymL09fahchS/OWlXN9yzcjezhbYKcwvyf9rjPLJDxQgAbOkxuvXKLXHGBNs/ZZ9pZv0iUgnrD
	ZiVwqFDTMvAlXNrSy5vsDYEcgUKzah/ndn441FfqjN8zwVDHmioqDX2Yhml15b1hryOpSVt7ygp
	LpiraUQhE6FRB6sobpQX+Fx6Pnqyy1V1wszX4Z1Sy4X2Uf3IkgNVgjOp1j//Qn/gTvdFY6+umo4
	cW7SO4AaQt7USNVKJYc4thSrLCL8AEfByXxz0SSxmsPvTcH0HefqCcfQ1etODLURhTLAQ4JJ0WQ
	hKtgjxnfsHlQRLA/RSX9WbRYRO6V6zaeTHgX9DOgy3kD
X-Received: by 2002:a17:903:37ce:b0:2ed:38c0:332d with SMTP id d9443c01a7336-2f1ba159d31mr89220885ad.23.1796630546100;
        Mon, 07 Dec 2026 00:02:26 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784e065sm44858105ad.7.2026.12.07.00.02.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 00:02:25 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Harry Bit <idleassetsd@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Daniel Drake <drake@endlessm.com>,
	Katsuhiro Suzuki <katsuhiro@katsuster.net>,
	Matteo Martelli <matteomartelli3@gmail.com>,
	Binbin Zhou <zhoubinbin@loongson.cn>,
	devicetree@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: dt-bindings: everest,es8316: add everest,es8336 compatible
Date: Mon,  7 Dec 2026 16:01:50 +0800
Message-ID: <20261207080218.22705-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261128034219.746038-1-idleassetsd@gmail.com>
References: <20261128034219.746038-1-idleassetsd@gmail.com>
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

Hi all,

Friendly ping on this binding patch.

Best regards,
Harry Bit
