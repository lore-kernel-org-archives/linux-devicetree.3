Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797247515;
	b=WQemkPQ/6m8sSZgRMlHzNdy9s84jwOISYg9uS/yQI9qQdLmek0ryNkACDvHWkuIH2/E7
	 lrPIDcnUBDZ3aIlh3WZk0y/upUEC7DaE0KZdfZOvW8oRdGUoIxaKc8NFY5E/qxebpimLa
	 L5LIc34u40SD6UtAergKdipdzmAI89KC13yNLEHTs7mMO9JuFNYfKaIb9W7e24NIc4p/v
	 YFgb3g3/lbGyR19yLUuS/oBeHSKppPuP3d0Yx6FwAjBbKwh46ZE0ki0sa64dxN2pjGcXF
	 6zz2LsHWCzaiuMRecpKp2GQtbgajBstF8hP00+c1+plH9QfQYCRh0rknpxm9Tm8TNVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=P3D1LWG7qQxUIFdIWFNyHfPfhZZvRObyIqNf+PrqeZI=;
	b=LTEQMa7k/8kq0YZqyTwNhVO1ulnEmkr7CDL2M90BOTBPQ7FqShtAXjfXNI45OTD+RokS
	 qtrl4odnL6/C752S9PkwuvwDSvBWk9YlMXolvfOyS+ljFPrfgj/7iXxlR6AaRwxmBiUGI
	 BxDpB2m7uSiN1S7rVpdnlMwr3IM6gB+OI5b2CkauhthhP1GgagDY2n3/sVijlsEINCLO3
	 eF7Ou43hgpJKhReEplPTsTFMHH2yrbAKMkXdGo9iRtSh+Gng2wYPxsT4wGlmCrGkuUZek
	 kMIul5KMik1oEY/+mRJUi77ohX9Oq1cM3Nh9X3Zadl9H9oy0txMU9WqvD0Sdv5+DX4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QPv3ZJCQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25467606A329
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:25:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25467606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QPv3ZJCQ
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f05b465cd1so18165385ad.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 03:25:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797247514; cv=none;
        d=google.com; s=arc-20260327;
        b=U7cGY4y5nObzi3KdmBBp7yGXk/sopiXyAEFK8WFAUt80WlmYUJlgFJuoXWeeLxFjwu
         gjT/Mif36N6IhW4CVrMZcfmmEDTpTQAIicNqIPLJZDXZSS7yXstSbxvCw4xpmD2z3cLY
         b/BKP98xlTCcfWMs4v9MvhY1QJ1YKdmBDU5/0TWQiwpEHyHo5e6UL03G7WQaREVcIf9p
         u1H93DpbklWkL722H5MfwIGUklfGFGTXq6CrzJ6AHdI5rAsOI+TzHzE/KIiSTq3J4btt
         pvtdfUM4VnqSLffMbjJQJ6ujD6+7C4MFokjC1W4OF/U13NEWLmKHwoSv2am3Rsk+XiPn
         TrHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=P3D1LWG7qQxUIFdIWFNyHfPfhZZvRObyIqNf+PrqeZI=;
        fh=lowllA28HH59pR7x2xHOaW2Adyrn7h2VMZy8LDTU5eI=;
        b=fTMd2lbeJTVeZLmyz9WoZskr+cwqcwdzCCa17aHn2PaZZmJurLIdbTiZnPJR5A2VRO
         GlPEl3X+HHOAxwvUZ5wIuysLoXyjeCAWyZAzXCzXmSPoHhQAu2h3omKMGmlJz02QKlwC
         6PD/uZqf3UrHQHB999/5Qq1pq2SFMLAW2K2V7dKemlXJZp3SFPBZolwiGU/k75eEo0QO
         kWnvbEVwTNXmjR6NmqkySZpoalqppSXTOmEjcM9eFSsNC3p0367A4Dy0QGsq4Kik4cmQ
         JepMEnK5M5c8TZWg4J7Y6wXD4TBWEvH6NdSO7CVdpvEm/CQoj9IXgvj5FnO4qe7Hj8Rl
         BEew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797247514; x=1797852314; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P3D1LWG7qQxUIFdIWFNyHfPfhZZvRObyIqNf+PrqeZI=;
        b=QPv3ZJCQiBRflBvqGpgj5GqWC8LF7nnJ8EPJ0g3ubkQM8ePh0hOc9WoRObYR5x6zIh
         2dVqTgvfgVgSMDDL1aFXnkAzM7mO6A5G1QZNSiwRUfqqgIvnGEQjwseSaqK4H5PT2nNY
         3UBR3Wa6rK5/sLaLpn0+5IIENqnLCb34GRpEbeQsVOLjOLqdQKEOB/5rRxQ3ReoSnvAL
         UeZ2F1IDn63daerTomD8ajCvLfQrQCNVVY6sx7hN8B4viO+mZKIRm8GdVjRijnlokKF8
         /XCllb3EmhzL2Ftaov9IyYIM4qSlR8juIbBKfLrPjcblodF1Vmuy83C7XdMkpjAQXqR3
         vr+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247514; x=1797852314;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=P3D1LWG7qQxUIFdIWFNyHfPfhZZvRObyIqNf+PrqeZI=;
        b=mtTj5rTL/IG+XM6gs76oFxBgTkRhCyH5Fg9rFnImT8QcSsw1qPwIB/3LQGLxrKKOqp
         4XPKl1KpBkO4LpL7Dea8lID5Mkpf2cXsMha8gMWuX3Ab1px0ipx9MQ1i4hZxxgmFuZE3
         0bFBLWFGzDvSIgORSazMFMDEdZR64pmtxGDt8ObzBAGAwkcKu3UIvTkZukV8UGe6kZPX
         qsSdvIi1i2i/F7nqFBT5AyOKJt/dt2JamsHScFvsgVU1AdK4Smmvs7JMVhKX1lg05IhJ
         UHaJTBhmQcRWLRIGWxOPP5x4mrY03NQnc46KKaqM+9btKZIpyH30n4PkavrSRTJ6Kotl
         QwoA==
X-Forwarded-Encrypted: i=1; AL+hErGDAd1/N+9R+eFw60tSSZZbwLMFXW/I8w98KOCKc8C/eDAm0hKHiTebX26ClpbhxcZRcsrLHbqFeGHv@vger.kernel.org
X-Gm-Message-State: AB4q+uGOFW0Jhf9rxxXfS819XrMU46lo3KaTA2OuaM7yzzy3E5iSMXpm
	xDtaGpNZ+of2Y2YlQvY9JVGB8UIccJL7qpyXFy+SRhx6r5rEXZWr1y0Peid1hC4IoRWz/ACg2DK
	v6ndb2rYxysfAGznhpS6Vw+YE/rImm8o=
X-Gm-Gg: AZFdTZdwAY3haRdlVT/sTBKiBiKaXs3abm1GgxTg9luvEC3qp7WgqrJ8gP6D0mX8C4G
	CNjSEuPgBDf29JBXmuKv4xYqPC6BS+QoYdlnhLSADyxPc83zka0sJaf60kL5Z5L2q+GlqMuwkze
	KzxHIejERS0wcaqIEH4rHCRLPgbMFuj0CLqt/jebPE5KGRS5JArsah0o03z/eFPLYt1EwV9LHhr
	RwD1cexU+B7ce54fH5fijVcGz9QB9yudT+BuNhinlfwxRCkjYJWXnAkI8wfd3b3XpDljrfDK4XD
	0fbs+dGdArxJ2EdocDT0aBjwx2PknlvsU4BmFS40MirhRC98dfFPdl+3RunbghYK9ZvBlCtVJ2m
	zaBLNv127Qn/3z4+vq4FT35mQsX4SCfG48DFb75ej39HIjKMaWn0hOmj9ArG1Ezc6SRnxXXZ/pT
	FU8Dx63OC5ADl2
X-Received: by 2002:a17:902:ce8c:b0:2f1:950d:f7ef with SMTP id
 d9443c01a7336-2f49f53cb42mr49620815ad.34.1797247514395; Mon, 14 Dec 2026
 03:25:14 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210182619.377618-1-pmazzini@gmail.com> <20261210182619.377618-3-pmazzini@gmail.com>
 <f48a2b76-24fe-4240-825e-8e4f0182e199@kernel.org>
In-Reply-To: <f48a2b76-24fe-4240-825e-8e4f0182e199@kernel.org>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Mon, 14 Dec 2026 11:25:07 +0000
X-Gm-Features: Aa3M54rqMHittXI4yqsGSM592jWvU50Unfhd5UfQFjJz1HnJEj1R-UI9LkKsGII
Message-ID: <CAAxh=jtci-wmVAiQy7dLV_FHGYvwvOW2hfgQU4nxW0c5ngV9Fg@mail.gmail.com>
Subject: Re: [PATCH RESEND v5 2/3] dt-bindings: pinctrl: sun55i-a523: one
 interrupt per implemented bank
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	"Alastair D'Silva" <alastair@d-silva.org>, Andre Przywara <andre.przywara@arm.com>, 
	Norman Herms <dockseed@proton.me>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On 14/12/2026 09:41, Krzysztof Kozlowski wrote:
> And how does driver going to behave with older DTB?

DTBs from v6.16 to v7.1 have 10 interrupts (PB to PK) and work again.
DTBs from v7.2 and v7.3 have 11 (PA to PK) and break.
Their PA interrupt was added to work around the off-by-one numbering
this series fixes.

> I see no driver patch (#1) so impossible to say.

Sorry, you were not on Cc for it: "pinctrl: sunxi: dt: number the IRQ
banks from the first one that has IRQs",
<20261210182619.377618-2-pmazzini@gmail.com>.

> Please start using b4 to send patches correctly

Will do.
