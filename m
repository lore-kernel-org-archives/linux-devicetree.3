Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294396;
	b=NqHwn8xTs3+RylgbStEDv9B3ktMogLBfwV/PxGRo9dryH7vBoxYZ1MXn5NnySI8Lci0V
	 0H7Y0Lnnt1PpcRR2WvAWQ7uX5lK7CInLfaheUinPHLVKzuE42tVNJd9w8ewEjPKeS8WfA
	 RcwfsBSmak8pWrHF3EC4JBBjF5lT3vm6Cqz8ZMHunsha+Gw3fjktNIJieJeTSGljIcZll
	 Y4WS3XHGf2GvoXBMVAanQPe76R+pTlFK9CmcLEltVNsgeGMkNg6/wrqGZVEpzLHr37kG+
	 azr7Qo9ewauzwjVsN0gSJpCJGo+aDaphDI59nlUwz0Vauph7ZFufQjT6xnhu68zFLMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=b9XcaaqB602lEFRDvBmePQ3I4M5057dBNgvAmTNXdDY=;
	b=mq8FA/8ZGojN82BZXaQnXXN5WjGzkUcJruqgGfTv/YO0fRbKitmW3gYg73GyEwCzJoqj
	 36UAUteZulF9zXXork0+sqI8Pky7DvqLezBuy7oT/r8ZRhKOYA4GBHyFoK+maD4NDtDA5
	 ZbDwYMeAXnPX+5C0b5BzLH/caqdLDGH9LeRSqKjw9KTmELhgdIL27WgxEE1jXVcsX2I5q
	 FbT+oNWt1ilzqtx/jZuR8NaQh6mqNQSxptDykI/eOMCPFO+u4RBiP1cGVwXfFOknos0D+
	 LDfRwkDq/NE0I+27XuDMBsjDokCrBRJVxpBEjpWjSrRFhH/X2DT2iqUm83vdzqqPfAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=LPFAxNH8;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E3C606A31F
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 14:13:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25E3C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=LPFAxNH8
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f1540b4945so680527f8f.1
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 06:13:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1798294393; x=1798899193; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=b9XcaaqB602lEFRDvBmePQ3I4M5057dBNgvAmTNXdDY=;
        b=LPFAxNH8XTzKw5esXHY+5rnl1bRCSNU7Kj2qXaoBZE2AKDqzAJOt7eor0CyhgdVds2
         sctfDCX+RwvwW0DTJl1MKCJO6Yy7/Q2LHjNLeaQAXTxXN/fn8aBqe4ImlVW94XaPM4mS
         OoAjP6eC/re9zByHzXVcFTYrd1UT6RQNrc2xf6Gjj+PO4qCpi/KkF3CCzFTf6ovo/zT/
         UaOPKJfUOU3dvzx+fQJuB0ZBwNjYv8dTDDjPWpnZK4rr44Bdah2i/70X9rE5uYBM8r/4
         y8aQYbHczKYUbIi5Aaum3ZBZktVwL4u7Bm5l3kMs8bzcYr6RMuScfZ7ElDw/YSaLpOx/
         xEng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798294393; x=1798899193;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b9XcaaqB602lEFRDvBmePQ3I4M5057dBNgvAmTNXdDY=;
        b=N/7l4r9BDRgn6rY3Lyh8VMaH5zGmRVyZAs82BbZ32LvC30v89g3xrIDsQ7JPhmt0S6
         nqv383iJBzuq9N2MB/wTkDku8RSCc5SxspRgMxwWzDl773i1RAqLWhhgzcFPiD75Zgdo
         evNXHLzDpK7ZaAOIya/3VFd1fley1e7ng/SpmNEWuf8RS4LI5O07B5DoCVWjXdM+xwXE
         Sn58vAFgNInxNBojNgpFPySwrlpCJf6iimuKPMGlMCEwEsIKwmKfO3YJs2YhnJs3hI/n
         qv2s6Qu36zCvBNSQ+Ow0QK4goNS/INIuUpu8fKxBA2rPXrZdqk6iIEyT9QGtZKnZJVIC
         MALQ==
X-Forwarded-Encrypted: i=1; AL+hErE+8sNlQHnjGru8+N85MBrfgM7KWV6u9IWceIAGxvrRIP0SXXXBIANMV3lxL/DCylulQngDrF+olVQz@vger.kernel.org
X-Gm-Message-State: AB4q+uHQ+1zkgcRyj7jewtgfK+Ce+XM/2uzqJyGPUNXGFjPAXGLueUF+
	gJeeGNNL8gPsEA8h5iWJhl8Y1C3grgqj8hh6ByPSVkMOxihMMhQMOxcWdvka5BcyKA==
X-Gm-Gg: AZFdTZce/bAzkhp9lg6IsT8W1kZtzQ5uwZGr0CmSQoNW9aS1fErDfYO5H3nSejB/nZM
	2pQrEUGt5DWl7ZhJ3vkvnK86aV26sOdOQQ9SYraBhRod9w9RhH/MSmEcxg4UMQsNVmNGUN4gSRL
	SxF4qwzekLY/cquUNRDT9gp94egrwavWbJTVhdjNgmtWOyIeHapceV+Jxjui5KiPPiXM58wtQMb
	G2KTqG9PZN11LYhDBysfvwVIiVyWwSK+8pyU7/kd5dtECKUuI9HZx65AXjmtEjh+zOsuzGMJIrQ
	gOCUSkTJlTEFhrnHC72jzjnX3jC5PAUoVPJsvJfP4mIjr3RvYavApMJDg8EkEl04reZmVv+a8Iz
	PUUVLjNrwk0mvl9LT2G9MaH1+9l7BwjmNR+G17AfEz4bGEU+gVpd9f+CwvC0Tp5sHSiFbTjs4so
	AIItmSDHRXzKl70vt/rF+uG/1ditfWrVkBlsEwB76Yoxg1uonZ1HhYvHoFcKnHZ2JWINMZgzRsc
	vdxazrO+IpopqaX5oYxr6VcMpXYWcLDSLrPd/m9vApeKGicwYRMabFyx17XTkuG932TD139SVcc
	48XYJVwhBNkZFiUQun7pG7KlmkfGpgztBzTQbYazbG6jMcea4uQHXgcGGzX8QbjzIP/iJhXf
X-Received: by 2002:a05:6000:220f:b0:4f1:5f15:6ff4 with SMTP id ffacd0b85a97d-4f15f1572c3mr4794560f8f.37.1798294393490;
        Sat, 26 Dec 2026 06:13:13 -0800 (PST)
Received: from localhost (c131-94.icpnet.pl. [85.221.131.94])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm22289812f8f.43.2026.12.26.06.13.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 06:13:12 -0800 (PST)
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
Date: Sat, 26 Dec 2026 15:13:11 +0100
Message-Id: <DNUQ5QOLZYHH.2PWFE2U25PY9A@9elements.com>
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: "Joseph Telaak" <joseph@telaak.dev>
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
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>
Subject: Re: [PATCH net-next v4 4/6] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
X-Mailer: aerc 0.22.1
References: <20261217-umac-v4-0-5b09ed224277@9elements.com>
 <20261217-umac-v4-4-5b09ed224277@9elements.com>
 <20261226061322.76856-1-joseph@telaak.dev>
In-Reply-To: <20261226061322.76856-1-joseph@telaak.dev>

On Sat Dec 26, 2026 at 7:13 AM CET, Joseph Telaak wrote:
> Hi Michal,
>
> Heads up: Jakub applied my patch that moves nvmem-cells and
> nvmem-cell-names out of ethernet-controller.yaml and into the bindings
> that use them to net [1]. Your example uses a mac-address cell, so for
> v5 hpe,gxp-umac.yaml needs to list the two properties itself, as the
> other Ethernet bindings now do.
>
> [1] https://git.kernel.org/netdev/net/c/ac2d0345734b

Yep, I saw the thread.

Best,
Michal
