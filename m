Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953865;
	b=FsoNLfPHD/sSA+PKylG9o4Xfq9tOYSoOdjA7+/N8ZwBZ4TfrXTm6YBou8igYyAawvae5
	 xiWkQjFl0cD5EMO8aGE6r0rfloTjyp9pVHbo+WHvwtuI4KgeqEX+12PVmvWg6cE8rTD/e
	 zDnaiX62CRf9VEKfsXWSqm96KXLdnjQO0bKqiUB13PYkioiJ3zm/hj+Wl1rdSlus6QtdO
	 OeyrRVLAQV/jAsXEIladABxBmvkSskQuqLYPzJCQc9P5rsFw2ayoKevIclFKfVOrzBlJi
	 vtO4TjTtkdqG0aKL6mrZLeP7FFmindlx3AEhPUfqBzmx3+VKgxZ4eiMDxVc6PYW+XFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=cUC7vAe2wfLBkrbbD2ISQ7UN74hXccEo2ljDq6NNjLI=;
	b=nLELr0d6f7LEqZ2Q7FWFUMDZnyz98+uZ6rl0PUH3PcnTikuUIsG2dpxNK4sGJOadoSXI
	 lLKXqIKRhdnOuvLdQocArwa9aZwAwG6tY6IQymYs7YvX6lUlAgVgo2CCSgHuEpuGjYavq
	 2R1mHUshne9icLiIeytwZ01jkrqpvm1pYJ/8Z8fXJrktTJUOtkStQtpseQVCoJA57O48k
	 5LchWf69pl8jJo4KTS+j+iurkzJeyvm18EqTwTiylOfXmzP9utRAYivr3DvkDsncfHXN/
	 u3roTUjTeSNvVgi32S2cG+bBsPoGKegEjn/u3OQwsRU2jfCMWOuAT6f6bTpFeVVRUPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=ZJ9CbLXr;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CBE4606A334
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CBE4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=ZJ9CbLXr
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so9103755e9.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 07:37:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797953863; x=1798558663; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cUC7vAe2wfLBkrbbD2ISQ7UN74hXccEo2ljDq6NNjLI=;
        b=ZJ9CbLXrtCQ+4Q3YOr40+xufGnzXVv/NA1fW+XESofu02Mt6brvfJ5KiaOKq0AtYfa
         01AamW6/mXXg3Z2ApvFLll20z9Dc9MO2YKZzqHWzIl2oFoSF65bSHnaw0e5qP8WXq+ny
         1ie5leulbUALOGdQxzm+IlX6ZNFxv8QJNyPk+V3fCkIH0iccOTcTzIRo54SWPlZH6kKf
         q+QioOkB6UK5sdNNbSG/o+oPPuN3qLecRaXbK+apfQhgj+k2OLmCR+IBkGJby111G9Bo
         GNHjDDlvjVmWh9/A9v3D6O38UDNfD0HKuYjvQpMnswL/C4kPD2pcxhq3olARS97Zk1KH
         Gpdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953863; x=1798558663;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cUC7vAe2wfLBkrbbD2ISQ7UN74hXccEo2ljDq6NNjLI=;
        b=OyyMbGj042PN1hd+AjXYzsMkWjBnVyXNn2P+0AuYbS0NTGYkDbBTMbGDC9vZD0q9QU
         H6u4eHWOFwE0Cu1mAw6yryoV8/6++CqQgEBiqdh0r/xxKw8RMTF5DBvJ+0rECtmC2pVs
         cqDK9lhsHyYv+6/rnp9htNhWJS1fevw3slDy7YOVrdKZc7Nk40jqDnE8egHnGetDhzSb
         gtZDRindFJraCyBhTNoBqpO6r4wDnHvqqlEepfUisy6v7q9Ffp5hnFtQa9SXgzesN62q
         OBEmP9ktQhQT41E+yGztk78smuO5rWfPJQ+/ItsZWDcNxYlRwk88ofb+qTC+VsaJlCjG
         EQbQ==
X-Forwarded-Encrypted: i=1; AL+hErEXViIJLUfmiKPJTh50c4h01yVBHlp69dWIoZ/BuVU1d0J8pDHZM4de/JeKlZGnLD1EBC1rWQ0KdOdH@vger.kernel.org
X-Gm-Message-State: AB4q+uGMjFGrIfWkw5igbibo7GJS1nX7ABLUx83vAVUR1pjVPb5ytG0K
	9n0SSC0edW/6MiUznYrgZzPCI0AvBLqR0yktTjkLRlWBY5WQGt1XD6LyHngJ5EXj5Q==
X-Gm-Gg: AZFdTZdfPz66TVIqAp7Ehtw8/D2qaZB1UL2WAbo3kGJWMETQvZCHboL/4/dj2okhhrM
	zeKO+zYkPvwgJga9tSClQSRV+lZp5Sn3oVoTsJJVK8SrMJ9Nq4v/zB1Qsu4FfJmxtPyluzLWCNg
	v+QSeJKH9Z9dBZm7jpwLMPenZ2ikawXHDOoU9HkYzGuLKqKZ/GU0SYUCAI4H7nuW4o4HVpNjyKc
	0chjDZ2I5tbxHuC5DLl5VXRTFcE5egaj9uX3OcJuRlwLF01gtSIwUzK4gBmX/Z5grAqFBKo+fXm
	IXSN9JOfNW3YLL7Cb5ZS2fDX3TIDkm2CcupZfXEadvQ6jMzd0ug2zm3y4f1hkGZBWWRNoQ68Nn7
	hMwvYjdehemLwsQ8ScOwQaOU0cSFcAJg0aNzdUPFOaL6uj/bOgWRRGIrdtWeHfpdaB5biOWA9pP
	zKf2tguJXcYVHRBeI3Czivw1rnOBEpP3W/SLUQlOsEHyhktFb6Tgp+EoYudSylm3Yfdcp7XZ/7t
	yUScNX+a5k1/ihMGmmDhBAbMfBE3FVsv+aEMYq6lrEa4at9PmuFmQ8kmTFc7MAZyMefWC5TveoQ
	GVY9FXh1RZBkG0r5DvHIICSdPuJxtiyPjcFHl6BH7E715RjAKR1Ya7s2N2d5/lXchegE6g==
X-Received: by 2002:a05:600c:8b74:b0:4bd:c248:797a with SMTP id 5b1f17b1804b1-4bdcf88f629mr46415235e9.5.1797953863532;
        Tue, 22 Dec 2026 07:37:43 -0800 (PST)
Received: from localhost (c131-94.icpnet.pl. [85.221.131.94])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm245379275e9.11.2026.12.22.07.37.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 07:37:43 -0800 (PST)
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
Date: Tue, 22 Dec 2026 16:37:41 +0100
Message-Id: <DNRDG9I7P3GX.D9QYP9R6GTB0@9elements.com>
To: "Andrew Lunn" <andrew@lunn.ch>
Cc: <netdev-bot+sashiko@kernel.org>, <verdun@hpe.com>,
 <nick.hawkins@hpe.com>, <p.zabel@pengutronix.de>, <robh@kernel.org>,
 <krzk+dt@kernel.org>, <conor+dt@kernel.org>, <andrew+netdev@lunn.ch>,
 <davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
 <pabeni@redhat.com>, <hkallweit1@gmail.com>, <ratbert@faraday-tech.com>,
 <marcello.bauer@9elements.com>, <linux@armlinux.org.uk>,
 <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>,
 <georg.hackel@9elements.com>
Subject: Re: [PATCH net-next v4 5/6] net: ethernet: add HPE GXP UMAC driver
From: "Michal Gorlas" <michal.gorlas@9elements.com>
X-Mailer: aerc 0.22.1
References: <20261217-umac-v4-5-5b09ed224277@9elements.com>
 <179787964766.3147.16663954144813611385@kernel.org>
 <DNQUBW9A0PT3.1JZ9BFTDCSHUJ@9elements.com>
 <51e8987c-a0a8-48ae-a938-044446d2270e@lunn.ch>
In-Reply-To: <51e8987c-a0a8-48ae-a938-044446d2270e@lunn.ch>

On Tue Dec 22, 2026 at 11:27 AM CET, Andrew Lunn wrote:
>> > If the reset also clears the PCS registers, would the management port
>> > keep reporting carrier at the old speed? Its PCS would stay at reset
>> > defaults until the external PHY link flaps.
>>=20
>> It does not clear PCS regs. In the previous revision there was the same =
remark,
>> and I have checked that case on the board.
>
> Maybe add a comment to the code, if there is not one already. Knowing
> the scope of a reset is something a human would also like to know when
> debugging issues.

I think that I haven't add it yet. Will do then.

>
>> Again, all boards "in the wild" are having two UMAC's (phy and ncsi).
>
> That is not too strong an argument. Can you at least make a single
> instance design fail in an obvious way, an error message and return
> -EINVAL?  That should keep the LLM happy, if you care about that, but
> also make it clear to whoever designs such a board that they have some
> work to do to get it working correctly

Alright, will do.

>
> 	Andrew

Best,
Michal
