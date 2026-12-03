Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286272;
	b=tRf2p3CBODJzh0rgaiw/5/ggYqpK7wY0PiRHWs+oO8ILLE7FmyDpFE7his+GXQpfrnCh
	 HoYWmWotgbXJXGYJjB1MHvPIsWAXNETHPqRyqcjFfzLbrBkQMJ/N6kbBwYKG37Vb7MnMz
	 pnUq72dHNabpRGJgU9ZmxBbepEV0ZkXS2URl/lLnVifMhA2O8Z0JoxYTv6xDH/tJYKCh7
	 N+g5i3ZJeatdgYyKZE7V/mDABzGtXpRcGPiBQ9qKbI41nZLainFvqbkQRQ07+j5Mz1csx
	 eXtikSDOGPV0QQ0phfTyIQ9e7BbC/g56rEFVLWqNgT8M9zghwSMfBJ5TMfjZ6GmcvPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286272;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8lctGH7PPy3HqPTQLhJ0u2I8hP+cUrj6LNcl6S9mcEs=;
	b=QM/HsKB/nCEy4nGk5x0lZRngqiogUeGgInt3d0I2sjSRdDsEOkRlP93YMbWdGo9jsp/G
	 KYCMPwMStJuKnH0311E4lgzE9496xzHPfVV/7f6WaZ6tNVW8D3EYl1NyGvLEKr9R78+vo
	 h7u6cC7HLNvaZmUcWHdOHF1wuWudVpci/VU6g46LJ5+Uyvc7ZIL/0IQYz0P1Sy85/bVyt
	 x4A0+796eRBRdH0SB2c0xO7Kw4ceH1N6AHS6ohIsvQfVwYL1D+Hmbp+fyJrzYyZxvbbFq
	 sQxqRBUdjweGuG0c9mizRD1wrikXiNp1geh+RDRhagn2+RZfTPeTUHLoES53F8WCvEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXzS2vSD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94597606A335
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 08:24:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXzS2vSD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27FF81F00896
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 08:24:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286272;
	bh=8lctGH7PPy3HqPTQLhJ0u2I8hP+cUrj6LNcl6S9mcEs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OXzS2vSD6Dp5xVNBadYEGOfjiScAsLVimMGGqQHn0hM1xLz28101bLI+BjVdGItbs
	 iqM9ALaA50AXF/Exvd4CT3e4pEQ5PQmLx1w1q16B0LK1yDGnkcEc4xvJwaGIxIdMzI
	 q0uVabgGWLbi6d2uF2HRC9TDXrKRduzrSFj+OYHomuNxkWN2VwMTN8fvONEOyAX7r7
	 tGiOSeTis5Vxt2LJGpogcOFhUgyVhmto3LnzBDjK4DR2SP9uB0C3DWnYXENeuFWUy1
	 ybQPoeiCPx2KvxgMaII6lzCorovw1Nod+E3jeJZs8x41tGqaW+OIclcyqVnLurLp10
	 Y3RuwS+J8Au2Q==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c3683680edso2187032e87.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 00:24:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGuk/6gnVnUONNr/P2UUA4YoS+zrxG/2oVR6TqUTlLRNS6f2mBdACNM/bEwY9m/H/Ug1dgOqjIpzJ9t@vger.kernel.org
X-Gm-Message-State: APuU4Z8/uLQ5ROl7UhufDqpw7rE40X/Ld91OfHObmEwbniZZ2Z5Ra1uH
	ScoDVnSfG35kvWvv9st+16UiAydhmxjDdEC6bVIQ/3HZnOAZ7s4bp57C6VvXx9SvsVlgB6l+P+h
	D//pGywpr4r98dR7aR622M8GANlKmPTk=
X-Received: by 2002:a05:6512:318e:b0:5c1:5a83:4285 with SMTP id
 2adb3069b0e04-5c1bc89ad5emr14517579e87.60.1796286270843; Thu, 03 Dec 2026
 00:24:30 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-almondplus-offload-rfc-v1-0-703175c6340c@gmail.com>
 <7252b836-e375-4550-90c9-b0e3ab7fbb6d@lunn.ch> <179564372798.5.10006827612276789857@gmail.com>
In-Reply-To: <179564372798.5.10006827612276789857@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 3 Dec 2026 09:24:17 +0100
X-Gmail-Original-Message-ID: <CAD++jL=DtpyBEo0JZB7ki1xfDCHK8LAfxB7ECPQLT08Nv7zU+w@mail.gmail.com>
X-Gm-Features: Aa3M54orIWFII6VmMC299NYBuxryT_0POzcFa7CxXRYWmHPZBhQLoHy6ypn0AQ8
Message-ID: <CAD++jL=DtpyBEo0JZB7ki1xfDCHK8LAfxB7ECPQLT08Nv7zU+w@mail.gmail.com>
Subject: Re: [PATCH RFC net-next 0/7] net: cortina: CS7542 wired IPv4 hardware
 flowtable offload
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <f.fainelli@gmail.com>, Simon Horman <horms@kernel.org>, 
	Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>, 
	Hans Ulli Kroll <ulli.kroll@googlemail.com>, Russell King <linux@armlinux.org.uk>, 
	Christian Marangi <ansuelsmth@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, netfilter-devel@vger.kernel.org, 
	coreteam@netfilter.org, linux-arm-kernel@lists.infradead.org, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 10:55=E2=80=AFPM Fil Dunsky <filipp.dunsky@gmail.co=
m> wrote:

> The proposed CS7542 Ethernet driver exposes two full Ethernet netdevs,
> eth1 and eth0, despite sharing the DMA engine. Those are the conduits
> for the external QCA8337.

The existing gemini driver has the same characteristics so this is an
indication that the two hardwares are actually somewhat related,
it also has the same characteristic of building up descriptors in
memory.

Yours,
Linus Walleij
