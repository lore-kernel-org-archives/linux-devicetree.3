Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408854;
	b=n9yWyFX6yXW3EqY7IV+nNEKsJic1du5Tsnwq45XXMG2KaCsY8SJYWqskReEGei1ZteA3
	 a/cMjiQbsegBw9/esfrUyKYiRUaWOAJXmdjDS68+StnzWq+gEqQNWvdcvMJdSe221KrCw
	 YsX/DoiNd8FG+1l5T176yBqMSlUc9PGt18joazb14oq01IoB+EgQkusFCR+0fTkzayq6n
	 nggUtKzy0JXGAQPKqsBz0SVXW3/k98gulP4HZWoLAD9JGz3prmTvuKivhH2gbfHPaMme9
	 bE0CiEzWBt0FW2X5t4VwOdrUwMmRTVLi6/Uxcwz9zKyCJLNg2DioJimomX/GRPyVnEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408854;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=TJ27mnRxvLFSqvrmCAX/f5ZuZB/qY/GoUCY/gA9el88=;
	b=CaFXm1HcxVIBFJ62HU8qAHMBIZsw5x9rW1LkB2Drkt9M+aEkDf56vLiumoOWhokXuUd1
	 cjLcABJzDZ7eB9m1bpFOPJdttP/L+AJ/f0zNk4VJH7hTHb8IGj3DG6qeSzhn2eIr1TM9J
	 GDMRbyeprrOh4AND4v8BOxqHkoaQEEY3YTo33Mwr3VwEXBrcRE8T634QQxxDKxQshvtJy
	 uFY6v80XCkNX+r8nK8c8w4GB2oOhOLlsmxLGne7+iCQCZaTveJH4l0lPNUlzSt79GW+nI
	 SINJ53znJ/7NGvMtw/vzKZAoqx3m/burR9x5wI/4yqBy69fDghuiX+R+lpxCi8KFwqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=I6uHpOUU;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40833606A322
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40833606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=I6uHpOUU
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id D7832C0728C;
	Wed, 16 Dec 2026 08:14:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C963260887;
	Wed, 16 Dec 2026 08:14:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 39E74103C1BC6;
	Wed, 16 Dec 2026 09:13:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797408848; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=TJ27mnRxvLFSqvrmCAX/f5ZuZB/qY/GoUCY/gA9el88=;
	b=I6uHpOUULqAFITBT7wx/RRmo+CvaspKPokEWvLZ7EjMjU9IjcD8x0hYgX0qgKN9zXAngRq
	Y0WCq6RuQIzvHeZfLx49Re8NGCsamNrOdE0N2rxNOx0hw9im61YuBSXyWkoRWgGu8IiCmY
	FaGbQaQabuPHOjMDmnLTr38iZgGLiXglvi2u74y+4ZrOVgdP/NtI9cxofYREm8ZFXJHOxB
	/BXK03fd0MSMi72wuWVDFJWmbEMIou/9olFkhyiM0AerFuJFO46S5V1wws+JqTCLMJ0CVt
	a0hyDQjf/T0VDfGIxDjYAsoulrLMi7NVwoj9DTk4P5TAba2FPm7BgY8ItCk+2w==
Message-ID: <f5d14265-6f39-4fee-b2dc-29af6575fa70@bootlin.com>
Date: Wed, 16 Dec 2026 09:13:51 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v3 4/5] net: ethernet: add HPE GXP UMAC driver
To: Andrew Lunn <andrew@lunn.ch>
Cc: Michal Gorlas <michal.gorlas@9elements.com>,
 Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>,
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Heiner Kallweit <hkallweit1@gmail.com>,
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>,
 Russell King <linux@armlinux.org.uk>, Tan Siewert
 <tan.siewert@9elements.com>, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 Georg Hackel <georg.hackel@9elements.com>
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
 <20261215-umac-v3-4-8197af91cffb@9elements.com>
 <69183c0a-f326-4f94-ac74-5a91af0f4985@bootlin.com>
 <e8f0db77-a7ea-4282-8b98-4b8864be90ce@lunn.ch>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <e8f0db77-a7ea-4282-8b98-4b8864be90ce@lunn.ch>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/15/26 20:23, Andrew Lunn wrote:
>>> +	if (!umac->use_ncsi) {
>>> +		err = phylink_of_phy_connect(umac->phylink,
>>> +					     umac->pdev->dev.of_node, 0);
>>> +		if (err)
>>> +			goto cleanup;
>>> +		phylink_start(umac->phylink);
>>> +		return 0;
>>> +	}
>>> +
>>> +	netif_carrier_on(ndev);
>>
>> If you use phylink, let phylink handle the carrier state, you
>> should only call that in the non-phylink state.
> 
> I fell over this as well. But take a second look:
> 
> !umac->use_ncsi
> 
> If we are not using NCSI, we are using phylink. And that block ends
> with a return.

Ah I missed the return statement indeed :(

> 
> So if you hit the netif_carrier_on(), it is NCSI, not phylink.
> 
> Thinking about this again, it might be simpler if the NCSI case used a
> fixed-link. You then would not need to special case it, phylink can
> handle both and carrier management.

That would simplify the code quite indeed

Maxime

>        Andrew

