Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528085;
	b=AAjEvjtM8XmqUfMU+fgNaPuEqK8uluGSdWOV3Hirffjw8lsqyF3WbiKd2FXSfvQIXnhZ
	 6CrwW5ikXNoQqIHNM6id4Ug5sqrWWioccCCpDyjEL0SDqmM6zA7h6wCTVsDKOBN2nojO9
	 QlRI4bdvfVSjkrXxiw2JHPydXpHyyMe3LhyQqCtlCY4JNkPx5EVzJCoxkagYtTRm0w3BR
	 PUjobFNAHe1TKtgM9GHBotUepsiel/Vaw8RGnsxMe3f+mGX+MVIteGEu1tdjf3R1N1GwE
	 RT5KRi27y8zOfvLJh72WF1sXOJIFAiKblQRhAxDsldrmz4+O37NIcjtxwUJWw2AjlMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=bGAaGSbTeVj15Vx8VmsXITVKJKxbdj6+naUJp9y/L4M=;
	b=JVJZSCYAjdSQzReEZVEoxVr585rQXyjYsF60lFs3tFIFijji0kwHJf87K7/VKzCorFmJ
	 oVePNvBmi8dk/yG/Gfu286NwbYA6bXgFd7KkbTZoMWv/dC0/BxmMxfewiG46VhdFicOcK
	 VaOKjU8YbnrhxuUykyFKg0L5Z6Goxwi74llHmteSIABkOWXcYS+YlBNXdAJwCHNWmhj3N
	 nIIGKEkw3bYV1y6fgdEJBVDuIRIuA0qR2FHj0mc9v7Lx9y/CTSMs416I1H1pvV8NPmadX
	 gUmIm9tgGbwpFvX5hox/6TxX7PGBawxV8Ak4hKJ8vfNwyJT/Ev9CDVhHans5SK1WAoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=e2otw6SJ;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F4D2606A680
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 17:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F4D2606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=e2otw6SJ
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ec721089f9so631907f8f.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:21:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797528083; x=1798132883; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bGAaGSbTeVj15Vx8VmsXITVKJKxbdj6+naUJp9y/L4M=;
        b=e2otw6SJhGElxkXlE/NcteBupvc6Vilwy9kpS2yjRFTZ9kFGt04CvFn/fO6375l77Z
         hO6Acc5X2FsFoewN2uJklAl7m1q3PfbHPG9cNEkcmoQ+UWlU+cXVqF686pyxVFL7ryj4
         Fv6mumG8QlyZxiKNvTdcPj2RaNO0YBp8knFto0Z9aHGojMptqD5Rh4QenjWAAONwpLJu
         mdiIr/GrEOZOoPYI39jMOYvp7zjNclwscTW/gxjYRoaRlmM8+PzpBU2Ov7s8xPnE/K9p
         CelaKTMK6pDW3G7HLTpTamPxSrBMeeVuyVs153hkTuVvg8RJs/4uRxN8ADC4Bcqf8Xiv
         G0xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528083; x=1798132883;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bGAaGSbTeVj15Vx8VmsXITVKJKxbdj6+naUJp9y/L4M=;
        b=Ct9ufLbWqfkPXHExaTY33N65ySngRrmKxgmC6515V6mKZ0tFc6MvK3ejQGMqh7epnM
         wGHF/ND195ogGF+3YBDJEDhK+rJgR7rGUqpI0HD8N8JD/3Awo9l2NfN6PZOeAjQhtYVg
         8uikN3mzsoEQG9NBW+AbQk4isAVZQ/Dqg2edX2RcW9W7NX0Y/g2azAGrf2Z+ZT3QfwAm
         Fk0x2EkVOon5nbw3ygL/L58aUo3nzx3BP2n8xYFrPDM6JpL1actvYaN56gRo9i0nM9+g
         eYCE6hah87CPJgi5+KDXYxs+9NMaVsJ7HX0ljcyM3Ake+EfuahxnB2ub7l77JVybOfyt
         t8Vw==
X-Forwarded-Encrypted: i=1; AL+hErFvh+7x7ma4VLz/wAg3ZJA/nI3nF/wOqXgAIXPPMUXwL9sU5XfbAu6J+INnOsck1I0ynJzzD2zjcmmI@vger.kernel.org
X-Gm-Message-State: AB4q+uGIOYxn+7JahLRLaHaUCvQ2ZVeqLx7ipLSBC+ylMv5/WIv2cMsm
	+K63XiB1rSL3PKIUwJsQVhPY970jqh0wKwHC/8pQWn4CZHuTqEn/Oik0zGe3oeUcjA==
X-Gm-Gg: AZFdTZcB4s79WvMwIcQAdyh02F1qGkheL4d8gJYzSH4pHSX7EYFKPHaU9yt6KjDCDpU
	RHP3qPztssV9X6ZVOqrCtaF6FcjcbG5B5pd2BjFUQHqsqx0K9Jq+bEoBfbl/eYhTR/lnPtplezR
	gUIafvdrLud305asmd8qwD1r6kec4otTbw79xYjAWXKYFr+A79zRrXBgVOSsa7zAFJ5EMSoPcU3
	VrtxQXsWivR3kGQ/4KgyOnizqHeBeniTdcspBX5QKOWPM9ZlmrudpJxXHX7Ke8d1ruDyG9bUPO4
	cRZWJ81MM+WnqQ5F2wnVUYqZ7lulldt7rHjqXWsvzTZmybpagYuOxyUxO/xAnIGSWn4vt22HSeo
	DGzIsevy9W5gDFoD+uoDawgDDF/u8e1ASp5mQ5U9M62UHkpdmQbskYcssxcOIhQzrHA61MyKUq3
	bQdEO536SGnFVQIJ949WWH9wuXo89nRtsi4DuJ2w5RtocCAu0xI7tdg6SvG0orbHDZ3vbGIMeB2
	+o1X1hAVyA+wV8+BFGRLrdqBGy7CAGIyK98dDxiBHxMR54RFbG9Ndio6pLQ/xQeq99x8BluBcTo
	XCBEMhjZgZ5RG+lEI5jDUrd8syoOKVg/aYZU9oOzaHo7V0W8c3g4YMSZo9CMj/5Xg95palYQJVk
	zHZs=
X-Received: by 2002:a05:6000:238a:b0:4ab:1d39:92c3 with SMTP id ffacd0b85a97d-4eb84e00274mr8485553f8f.20.1797528082836;
        Thu, 17 Dec 2026 09:21:22 -0800 (PST)
Received: from localhost ([151.241.171.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb6d1e21fbsm9918963f8f.47.2026.12.17.09.21.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 09:21:22 -0800 (PST)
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
Date: Thu, 17 Dec 2026 18:21:19 +0100
Message-Id: <DNN6IVVJ7N2D.3GEDP49AA2LOG@9elements.com>
Cc: <verdun@hpe.com>, <nick.hawkins@hpe.com>, <p.zabel@pengutronix.de>,
 <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <hkallweit1@gmail.com>,
 <marcello.bauer@9elements.com>, <linux@armlinux.org.uk>,
 <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>
Subject: Re: [PATCH net-next v3 3/5] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: <netdev-bot+sashiko@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261215-umac-v3-3-8197af91cffb@9elements.com>
 <179743125681.3136.18174532911063210337@kernel.org>
 <DNM8ZTWZXPD7.2C7XZ731TKN6Y@9elements.com>
In-Reply-To: <DNM8ZTWZXPD7.2C7XZ731TKN6Y@9elements.com>

pw-bot: cr
