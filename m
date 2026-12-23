Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060606;
	b=tcj9e1VYSB94vcyF+L1Cq0jfH2+so6qXutxeqvLMUCMectcA/o/nk4QbExWW5PcpmT8j
	 y3Lk6Xng6N2M1a4WtiNlRC9F84wgIRW8NSAQIgx6i2WxU6VRvFq2FMlT3i3W7qMAHtyb/
	 x+Z3F1WIsLIZGWim1FQMPIKHzuheF9clDzjNWYI+Dmql9mxzXyOBSNulFMYJ0iHhqu4IZ
	 njV1v7p4Zh8hPCqeqlcgAIBDv7iwp1k63vfzvl6CQ+uLFQoZHJVfCeRJ4yjwOCFUh9mHk
	 E46vcQwkImuUWXX0fPbziLr6EKM72wlWj9tLCfF6pxMcPFHCGBxvKmNZYF6NuG7gM+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=0xl1rhxnYsRdWaCCqLaMf5/1adQQeUlbvQFyGwzSM70=;
	b=kQuDn1D8cPkzG75YgmNWpCQyt60lWtk9OdRM1TbymfeYit5FCkBBdp+UoSzBibbVvid/
	 nFyuK+BSnGIa+j3CcDdDB8Z2Ylvgu0UsNWM8qMqdwMzDxMd4TPcKpV822wTH3bxk/ai4r
	 6sSKjBKVvGoXr1MBu50KpuaxfGMUuQB1+jyHPHrXzgc+DrXlnAe9lTEqjdfYSRIcw5fle
	 5/Fc+QiifBEBhD/qaCcPXbdgQVh+hUQ6NZIAfugRVzdZ3A7e36sjtKelbGd27pfSBs41G
	 7fHBdIhOae3sYSSFKo9qoZi068FbQB5rnoYHG7WUak4okl/uEMwZELXzG/cDgHnom5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b="UH0/PlHX";
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14147606A333
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 21:16:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14147606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=UH0/PlHX
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c55995a9ca3so262194566b.1
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 13:16:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1798060604; x=1798665404; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0xl1rhxnYsRdWaCCqLaMf5/1adQQeUlbvQFyGwzSM70=;
        b=UH0/PlHXAHMiApJTH8TTa3TTloMGNqoEfGTl2mePUG6QFc4rzuOUeQbDBRVCykJRl/
         a5eiQguEunzZMFEaxKl+Yqutde7XyKkfmG6mPv8KLyDSE/eysC7HSEENqQei+V5sTam2
         mfDsGBQ/t+6V7VQkr1LycvgfWig/KmHsY/OhbrmdxyXJWuaVZTma71Zr8fDItCOV+kUd
         VXxBp3uumTGfypNtKzhJDsPnyJd9yLAypzlGZAcwU4pjWd9GnZriQED55o7H6exOm8f5
         l7O7raR/iEQRKVedqjHjpNnCxlEdr+VW9NFYNfmbzvy0nHgtCNIoW4MR40bswCMiWJz0
         sMlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798060604; x=1798665404;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0xl1rhxnYsRdWaCCqLaMf5/1adQQeUlbvQFyGwzSM70=;
        b=jh/D/+k5iOoukiKgZ3AFgaroPrPQsevCh3FMEjN5NphBx3gOU4DJjwXxDHfLIDwHKq
         FMVZStprj4E5fteAgkzhEtiiBF2VJacszHg4WxM1KCXejoWAhXWvPPJ5qe54VSFboXUl
         lhDvhvY3EwV5tvv4quDNkZVObl85zzVG2a69LD/GTh7tHzHGlHhnbPrwlWqirU4ecKCG
         d+/qYKMRH/xeDHPY1Nbnm4gGNXh8TELVsvmWhn4B/Mxu2YS2KOUEGVReGBP/nqftd9us
         0ZBRFQal8O06VCaGcjn1i/hXto41FxmweU3PRyoZZ80rrn9hzgKsyLGtxuN5z2ogGXu1
         0NuQ==
X-Forwarded-Encrypted: i=1; AL+hErEUC4VG3vFgIKsPygZisZrdOa9uen16UQSlNPPno4zFYKNt8lg4CBQldBcr3u0dLhE6qhB+wVl7s7Lc@vger.kernel.org
X-Gm-Message-State: AB4q+uH4ohTKSaPddxFGLLa1tt0Me2Ut2M04YWqQe9QgvTG05JPATa7U
	BdOcUMb62IwCpgXjr8UClPqpfk3S1B49yWNOxCEwrBVo1bK1v107PTKUMw67VseJWA==
X-Gm-Gg: AZFdTZcivrJJYoCjVmSJn5+GhIW3PjYBZwL+mx/c27yr5Hsp2kQTJYcsXZ3lDpTnLwN
	Sqh9IWWyyXrjOvU5uDM5F6EV/Im4HNlxIuYR/c8qtB5OiT05O7ol+nG6QOPjbw5g4J+VIFdMEwJ
	GdTigd/WT54BdYd7Snai0E9dzsXU7UOeEpGUPRu6IzurofymR4v0tWOmxo7aC7ISSbIUEiSQDSG
	rLpugDkxFizS3ZT/EsmrhLDfm9k5QIBSyFDDSUVmjgP4yaXhyMndTHJyczm+L5LJLXUDjqw3wL1
	TgfnBveABUOUvT/JbOS1T1/lZNdlfgSyZD+0NHCLLhvdSeCscoT72SIBN5O3oXBv4rkAuvlegE/
	IUe5t4H9HKXxgE5i5/twEwTQWtf2ICS6FSNYEYKLjh0vBLD7wNlmErNJ6VeDbGD5ET7p+yzna4B
	oxOIIanGBK+niBtPvR7Wo2MJe9qmFVKRvz2bTn9BJjhzFb39fk2D4o7qaXmOQxPbv472aNgNo2q
	292v3HTgxXZmQXnj/abvan3E1/zpCVgr+ylm2lq01SOX2r/SdHx2q645g1B57coj5P9q4Vr6HXr
	7tbKZgJ8oxbkvuQfjSSlD77RLEd9VdRqTpS5G6ivNvropShPeCMTmte76lpDtiFwRXbssLYjIvr
	VYGZ9Jzz/lj6BDrQ=
X-Received: by 2002:a17:907:7294:b0:c4c:ddd1:cffa with SMTP id a640c23a62f3a-c59ea81c1f1mr440230466b.29.1798060604245;
        Wed, 23 Dec 2026 13:16:44 -0800 (PST)
Received: from localhost (c131-94.icpnet.pl. [85.221.131.94])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6386e5sm361757866b.66.2026.12.23.13.16.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 13:16:43 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 23 Dec 2026 22:16:42 +0100
Message-Id: <DNSFADI4LFRO.2EAN29JTKISY4@9elements.com>
Cc: <netdev-bot+sashiko@kernel.org>, <verdun@hpe.com>,
 <nick.hawkins@hpe.com>, <p.zabel@pengutronix.de>, <robh@kernel.org>,
 <krzk+dt@kernel.org>, <conor+dt@kernel.org>, <andrew+netdev@lunn.ch>,
 <davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
 <pabeni@redhat.com>, <hkallweit1@gmail.com>, <ratbert@faraday-tech.com>,
 <marcello.bauer@9elements.com>, <linux@armlinux.org.uk>,
 <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>,
 <georg.hackel@9elements.com>
Subject: Re: [PATCH net-next v4 4/6] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: "Andrew Lunn" <andrew@lunn.ch>
X-Mailer: aerc 0.22.1
References: <20261217-umac-v4-4-5b09ed224277@9elements.com>
 <179787964602.3147.1865819792049186051@kernel.org>
 <DNQS97RVBW38.2T8Y0GJN7PB7Q@9elements.com>
 <e10fb559-4ef5-43d2-a1c4-c69caa7fe58e@lunn.ch>
 <DNRDFFK56LWU.3USPL92JU0SUK@9elements.com>
 <d47172c8-6f0d-4c63-9c08-65e42ec20eae@lunn.ch>
In-Reply-To: <d47172c8-6f0d-4c63-9c08-65e42ec20eae@lunn.ch>

On Tue Dec 22, 2026 at 10:46 PM CET, Andrew Lunn wrote:
>> The MDIO as independent dev was how HPE's fork modelled these. Tho, the
>> reset line that is used for the umac also covers MDIO buses, thus I mode=
lled
>> them as child nodes of UMAC.
>
> So it is not clear one way or the another. But a shared reset line is
> always a bad idea, and often forces you to make two otherwise
> independent blocks of hardware one logical device.
>
> [You should go talk to the hardware design crew and get it fixed for
> the next generation of the hardware.]

I wish I had influence on how vendors design their hw :D After all, me=20
and my peers are just doing OpenBMC enablements on whatever vendors=20
provide.=20

>
>> What I *believe* could silence the LLM is to allow
>> the nsci block to yield only the MDIO bus. Not sure if its good idea (my=
 gut
>> tells me its kinda dirty). Do you think it makes sense? Or leaving it as=
 is
>> woudl be fine with you?
>
> I would leave it as it is. As i said, there are other SoCs out there
> with one MAC providing a shared MDIO bus for two MACs. They do tend to
> be symmetrical, both MACs offer the same features, so if you ever only
> need one, you pick the one with the MDIO bus. I would leave it to the
> poor sole who has to support a board with the wrong MAC in uses.

Alright.

>
> [I would also again go talk to the hardware design crew, tell them to
> stop penny pinching gates and make the two MACs identical in the next
> generation. The saved software NRE will probably be cheaper than the
> grains of sand needed for the silicon.]
>
>> > however extend the commit message, to try to give it more information,
>> > to avoid the comments. It is just a tool, so don't get
>>=20
>> Sure, I just didnt want to make the commit msg overly verbose.=20
>
> We have an interesting problem here. LLM generated commit messages
> tend to be way too verbose for a human and we ask for them to be
> shorter. Human written ones are sometimes too short, missing important
> details answering questions human reviewers have. And if the commit
> message is to keep an LLM happy, they often need to be more verbose
> due to the lack of context between reviews.

That's a bit out of topic, but it could be interesting to see whether
sashiko could include the whole threads in context for the followups.
Just a thought, there's a lot to consider in how this could even work
and ofc more appropriate channels than this thread for discussing it=20
(i believe).

>
> The happy balance is hard to find.

Indeed.

>
>     Andrew

Best,
Michal
