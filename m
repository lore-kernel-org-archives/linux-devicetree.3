Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607711;
	b=xofANadpmCqbIxSB5TUuqYirjLDcixssozl+e4pt3rXxVTOGjMQlmSqd9br6vPpcURNy
	 iMMCF9KepHWWbEiAMg6DhwzyLLGGkg2DbF7ZzEvPkY5ypIfFtnFiEHu/oGYAJ0B8yEaWk
	 tMmuve4A47YVmn68rTJ7wiSi1j5Neh5/KcjWPw4Y6wugZIRE8BQYpd2nCSVgwedzsNj7D
	 5UiYM05+l0McTx6/BMGw4EI9GL0Rtl/+kqXfZgQ1jqQ0rN49KnidlstXJz8jDA9Sp5fqR
	 BCmciX9xx8VjViJEs7UTWnD2hvUqw1JDqPcsWEqO7yiA0ASyKD3v/jTgoKNT+AW2qPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=Kkc7awXuHRFpLa3MItBJRgWXuyHzuu4Dj56n5PJoFuM=;
	b=m8eSL9vRww9B1GttclrelROpJe5uEJ7nZI4hwhOgAZAxo2clJUQozVhhc8A1R5SqDEM5
	 PAFrsXJSPRrpZA1TvC6JqCysmIpp4QvPAZGV3WiyqgKEqAq9dUXcynVO8ZF5EBbVoi8fa
	 cOXyfF1/g/qczn4S3YQm5hZRcHOXJdlxNYC8do1uslacugcsIlx5/0WsXQ8iWHHIG8CMR
	 6/sRC2OE5cWF0Q1gEpJNb3ntiJFDpXBYikB5O/v6GpnmBq0AzibFAMwbdfJWrC3LkjU6q
	 SJoFeseZqavCS0jTMvJBeZhZQQX7/Oaahb1MkvceAHtZQ0jJuQSjc4i/a1ZJqiQqGTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Z2ethneT;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B0C9606A684
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:28:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B0C9606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Z2ethneT
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c50aaad19fbso247925466b.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:28:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797607710; x=1798212510; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Kkc7awXuHRFpLa3MItBJRgWXuyHzuu4Dj56n5PJoFuM=;
        b=Z2ethneTslwtanhHAWhpeZ9XAwqmH3mB8xmtVoeKPKJyYsu/BRSoZlIUwt8xWksRQO
         ngZxOv+0D+WJ6fHGsdhMZ+KVpbky5zHITdt9k5ScjvcDfLCmXhCBLE8GSSV9z3yTHcGk
         H4FTZ6/mM46IvRjtWOYzFQj4s30nhIoZK9mdb3kNu5vL3unZmOriwXJtCMrgvmN5LKKl
         740wIjqi5qT35IB+TRBdJ4yaaChFkpTMDHco+lUevLscndGkaaaft3TxY+X9etOHOFrH
         rdMFVV6cb/IjoohaLikvGEKDSfj3s1zRkMKLs8ms7w8C+aWgFQKzwGxsx4CSpAR/v9rd
         Rm0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607710; x=1798212510;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kkc7awXuHRFpLa3MItBJRgWXuyHzuu4Dj56n5PJoFuM=;
        b=ppXX07p+GX5jf7Y6mC93UL0xNpwfrnO9LfJHYBpbeeJy6+Z7NJ4/pK4id2ytD/PH3w
         Dm4ZsY/wo9WYrwohA2NNSA0BKzQny50fsT8BRq2NIBeMv2MkeawluRz4nKabyddkINsG
         fZRjSfYSqTx1WrWMJWGXruI0rc6Srgl6sQXE3ptDMIwrTu3dlxeYppDkikqyAGYPFGhj
         DXcgpzgnY7hbRKQXhBJtvQOjois0d5Jqk0ieGO2zRTkHzLp6uUC6PxoB7A/EaebSq8IT
         eh/0cHJqSG+7yXbbBwG++pw6VMmqfs6kxhKABKfSdZirx7cngFJn1vvbpuFyC6qwI0FE
         b0Pw==
X-Forwarded-Encrypted: i=1; AL+hErFde+bUh41LtrScQzoIhXvHww+VXq1ndePg4CXoi8jnsajLn8U0Mc/RXOyEhTc6l1nNFZK0HHJEZrUd@vger.kernel.org
X-Gm-Message-State: AB4q+uFxaTentjaLyECfd/Qg9nv7h8yyf7K92datGAanxZ+MDikS4eef
	pmVRPvD0dss0/KI8cU64YQZMKNn7+jl3mKt2dHl5/HUr2ek1zSmDbb5n97VohELzhg==
X-Gm-Gg: AZFdTZcp4Sc9oODEkVnoqLUgdU7LslSjHqY4Ky7kA7UmTPu4XdRglf7Raw2IF04JAFH
	CQbP/8mRr6R0rLFzFgLTXOfYHYqrXzXZkJuuOfmS58wY6hoyeWo+APT/3X7ZrOG1RYwE2m20N/Z
	uUW7OiNIUeW1+FwmQ85MexvbgOnJr/wgmT0aFZ+n6XJqvAR2WJKBB1MeGGwVgk9gVa9V4hItkCP
	xe5UfES6DYceSuZEzDl1ChJw/HMem10bU+0DwXzyzTq26ZaTPYNMCZ35425lxzbvmJBQ9czEbvc
	OXqTMTECQDwgk1VHJHJhcWWvg00gRBD9nPxhYdG/TgVoneeLPBxgokhH+hTg9oe+xff/myWY/vY
	Jr3zFin2SWKA3bkJ5716zBu0TXwT4Ea6ZTau7jTQC/f/S6cAxhx6XkTzyrF2QkULSsEBgkUsUnd
	efqi9MfXO878+ADpHo8KsaPADdTa/IiZZSaqRljL3PsK1h2FdKB8d54plShD6SrGzp91mud1Z73
	W5MUo5X+YlZzan59zGDwq0DjXWrhw1cvaXTjqSPRn7vZdrDEqAsilpPuDPtxoiQo+U7hNgtIWNZ
	sd1h5hZ1f2imn/foU+r9EBDBeqhRSpAMxJlywdJb1Rvcr2JNMY2fTwfEUYW8
X-Received: by 2002:a17:907:3f1c:b0:c50:4a70:b7f5 with SMTP id a640c23a62f3a-c56bf84198emr209588566b.17.1797607709704;
        Fri, 18 Dec 2026 07:28:29 -0800 (PST)
Received: from localhost ([2001:1b81:8ef:a200:250f:209f:fdf4:5c77])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e901f1sm270943666b.19.2026.12.18.07.28.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:28:29 -0800 (PST)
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
Date: Fri, 18 Dec 2026 16:28:28 +0100
Message-Id: <DNNYR0Q61041.ZYYF43PNR2AI@9elements.com>
Subject: Re: [PATCH net-next v4 5/6] net: ethernet: add HPE GXP UMAC driver
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: "Andrew Lunn" <andrew@lunn.ch>
Cc: "Jean-Marie Verdun" <verdun@hpe.com>, "Nick Hawkins"
 <nick.hawkins@hpe.com>, "Philipp Zabel" <p.zabel@pengutronix.de>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Andrew Lunn"
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Heiner Kallweit" <hkallweit1@gmail.com>,
 "Po-Yu Chuang" <ratbert@faraday-tech.com>, "Marcello Sylvester Bauer"
 <marcello.bauer@9elements.com>, "Russell King" <linux@armlinux.org.uk>,
 "Tan Siewert" <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>, "Georg Hackel"
 <georg.hackel@9elements.com>
X-Mailer: aerc 0.22.0
References: <20261217-umac-v4-0-5b09ed224277@9elements.com>
 <20261217-umac-v4-5-5b09ed224277@9elements.com>
 <3aa94eb9-14c9-426b-93dd-518b8c2dae88@lunn.ch>
In-Reply-To: <3aa94eb9-14c9-426b-93dd-518b8c2dae88@lunn.ch>

On Fri Dec 18, 2026 at 11:13 AM CET, Andrew Lunn wrote:
>> +	umac->phylink =3D phylink_create(&umac->phylink_config,
>> +				       of_fwnode_handle(np), umac->phy_mode,
>> +				       &umac_phylink_ops);
>> +
>> +	if (IS_ERR(umac->phylink)) {
>> +		err =3D PTR_ERR(umac->phylink);
>> +		umac->phylink =3D NULL;
>> +		umac_cleanup_phys(umac);
>> +		return err;
>> +	}
>> +
>> +	if (umac->use_ncsi) {
>> +		err =3D phylink_set_fixed_link(umac->phylink, &state);
>
> With a fixed-link node in DT, you don't need this. phylink_create()
> will parse it.

Alright.

>
>      Andrew
