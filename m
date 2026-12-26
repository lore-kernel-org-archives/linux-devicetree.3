Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798274465;
	b=jQv4jX3/8L2WzadzwmT8zT+S96VHv5R4CxTLla6GHE9BWFeMx5Zu/JZFUH+dHHylUDt3
	 WXlNgtaSXnhk0zjzOXH5GzJdE8rFXivlwkiZVnl60UxzpR2p27o5MohAhd86hUmhQUYYv
	 iV+eDLePfzvJGs49q5TL+q1oWBTtUVbJ3du2Z2FunYVVKbn32K9l/g/Jhml0g7R+Mht7L
	 jw8xxU9l765nxCnjkEFZewTjTIOCegTBxPX91/j5H/O1ItHnavvJV5pTwqmZnwa2LQG8E
	 BxjEB4YdOiP2+siwTz8RUtOWoevoYjEQtEV6WHuEifhT2nyvChk3VbFQ5a38NwlMGkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798274465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=WFN0fXx3vCgO7tfu9pNpzui/H62mW/+IPiWAje3fuis=;
	b=eW9dAu2ZKoMHUJX/50jrWuIjn/sQC5hQz8vaQYMaPCxtr8PWFeDAJJRyhjYtEKld35Zf
	 VHI6MWLeyYG0dp3S7MZg4lpuht1+fzduAbuFIkdbJdDHqCu3CC35EIHmSh84yDRtrK9rU
	 /EFPlbmQQx/I022kfI8iab8U0qO8/+Q5MYIvMWp7lbdrATqQzNC4hAFTCGRoVSngP2hoZ
	 SpNo2NyE/zFw0djTtg5DZD3alM1GWeLM+IpxicE10Tws0oRnLx5CvDY+d9n+X4jngpusS
	 ZgxmMeImSSCtTbxYyIWlrIjZVp7KyLw7zoCfQmBIGrJMWPeH9urE/m9pezgjJFiNPfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fBkR10Bj;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B8DC606A31F
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 08:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B8DC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fBkR10Bj
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso3528203f8f.1
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 00:41:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798274463; x=1798879263; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=WFN0fXx3vCgO7tfu9pNpzui/H62mW/+IPiWAje3fuis=;
        b=fBkR10BjP1osKqjWl8Fn4lExTWHQeKnho/FhkKFip69AldqDlE375D4RAtn0RcHuA+
         r+Ebwng2zOLocByJUbwfZIbb62qSg4MWhn+8VxtqEnyfdlrSyI2kg7yWWbikVxCyU2KY
         4gPtEMmQfDy8oLiH8jOKEiGMLnfu+NIh51+7iw7gMzbGL/L3X/lGzd3Apc7++K5Impx3
         a53NUwyIUvnp6N1giRNn6+QnYR1LVQCykHYhEWJggiV5I1XDrvKTSpxNo/ujiONhhlor
         l2+d6HXRN0EX1pF6JKViGJF7yze594S32779dLscUW1daq3qxD0PnBEiC2rcPGsGWsCG
         16ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798274463; x=1798879263;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WFN0fXx3vCgO7tfu9pNpzui/H62mW/+IPiWAje3fuis=;
        b=RZwmrDIkncAvAZNi0FpMAsByVHNT0iC/P0UgsCcB+QfXmcfp3C5g5bpdvCmLMuJvZl
         u5V3CZwykhdKoleZdkatCQ4Xb1Tx8tirAEik3XO8N/OHmFql2LwC4zUbCXcmiU2zBJUe
         A/zFPAuDPaj2JbthMit1qnE3XIBXvsum5NBanO04eh8Q0wXPPYTmOJ1UVVPI+p7Gh2F2
         lZqdKhCp++lhDfJj5EPvF3OOt5plXpcKxXKUYJICeQHNRTNCIQeW5Vg6O0tao0GyPmhd
         BUt+wz36EBBbeGkHf2r/V0NsOlMiVxHivDvKvIGA2IBni3MqXL+Lh5Kkjvqw8pSsjVsr
         kRMg==
X-Gm-Message-State: AB4q+uGxN96UmJNtNFUZkOixXmtr+f+OKa7HbYU3oUmM/4ktCG8DDDtG
	L8rPipyD7/If3JyNvg5zhk5xx0r/15xjCoCTn85kvM5KpP92nYkkV37EaRat4e5R2TI=
X-Gm-Gg: AZFdTZexmwu9P0NcALVXEhZbupyRQyGgOvkBEzuwG0d1uYGxQH/IFIxHLOA/CvKJyze
	nwwjSoanJTdaZwBSAWUCZOr8vQpcRkbqyR+Lmy4K7Hi3qVC7kh5ePQWa/zx9x6tcgAyOA92uDoT
	p6uGS+oi82C4nre5n4tZvbIq4tpTXeLx5SI6aSoxr3/W18rdeS7G9St53pbTiUWy+W9G00qJst3
	IRE6rlrcnFlI7iSsT9MkHd5dKNUkEqYYIcvVVH9nX3Ax4Je6upgVcIfRGyg3Aruzb/27nX9TMrC
	C8A5iBgEPM03a9sgVdNDGFvDmE9CLKZNVb5rvYbr5qDurLnEDYc/meRdYdHOg/u8RDCKMw2kexa
	tWu+pAlEOvwHFR6dZ5F16I+oI2fkAtIfatPab+xC1rsXRhkvlKRvCJI2AxtE+iMs0DQzOZ1PUq0
	SIIJK7s/pCXGJ10yEjnvfXjTk5XZ9fRcL1aFoCC5nsg0HP+yLHfeDu4ki8cRpdy84Xgj60nKJ1a
	sKdaVlDZf9Lac6IA3HoXP8Qqf0RZfDEYfYil07gHUDvBrID4mHfv3VBlQy7GDw4h3ZSZd4Z4V+L
	+1rg6w1bmA6hkmLvLg1xyf2+xP2LEm7mO+pvpIZhcuwzhnjHEOv9zUU=
X-Received: by 2002:a05:6000:4308:b0:4f0:29a4:e36f with SMTP id ffacd0b85a97d-4f029a4e3e4mr24834423f8f.1.1798274462982;
        Sat, 26 Dec 2026 00:41:02 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm43774667f8f.21.2026.12.26.00.41.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:41:02 -0800 (PST)
Message-ID: <10c6dc0785729a8d3c79f759e35da52a31d2b3cf.camel@linaro.org>
Subject: Re: [PATCH v9 3/3] dt-bindings: soc: google: gs101-pmu: allow power
 domains as children
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Date: Sat, 26 Dec 2026 08:41:51 +0000
In-Reply-To: <sashiko-outbox-288755@kernel.org>
References: <20261226-b4-gs101-pmu-bindings-v9-0-838d7d490cd5@linaro.org>
	 <20261226-b4-gs101-pmu-bindings-v9-3-838d7d490cd5@linaro.org>
	 <sashiko-outbox-288755@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, 2026-12-26 at 08:34 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Does this break make dt_binding_check by referencing google,gs101-pd befo=
re
> its binding schema exists?
>=20
> No schema under Documentation/devicetree/bindings/ defines google,gs101-p=
d or
> samsung,dtzpc at this commit.=C2=A0 A full make dt_binding_check runs
> dt-validate -m on google,gs101-pmu.example.dtb and flags the power-domain=
@1e00
> and power-domain@2000 nodes as matching no schema, breaking bisectability=
.

This is a false positive:

full `make dt_binding_check` (including `dt-validate -m`) passes with zero
warnings on this series alone because dtschema extracts `google,gs101-pd`
from the `patternProperties` `compatible: const:` entry in
`google,gs101-pmu.yaml`.

> Without a companion google,gs101-pd schema, additionalProperties: true on=
 the
> nested node also leaves all child properties beyond compatible unvalidate=
d.
> Ordering the commit that adds the google,gs101-pd binding before this one
> would keep validation passing at each commit.

The `google,gs101-pd` binding itself is in the companion pmdomain
series [1] so the two maintainer trees can merge independently without
an immutable branch. No in-tree DTS adds `power-domain@` children until
both series have landed, at which point `pd-samsung.yaml` validates the
child properties as well.

[1] https://lore.kernel.org/r/20261226-gs101-pd-v9-0-82aed26e3e52@linaro.or=
g

Cheers,
A.

