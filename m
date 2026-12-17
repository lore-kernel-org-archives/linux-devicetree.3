Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500805;
	b=1Xu2Uv02iIfSivp9Ce3EkGcKM1Ba8r4l157T9THOVkp45rzt7zpm2UYez/KcSocGymJQ
	 yqTZ3+JiCkNe3DgGzTw2HmI/8OTxgpUsKWPi6tfKXADjtAjjcffuIcXJioNBwXcdsFkfa
	 bQm55+o/HTkBGNS2GxGAkLWcR6j2pd6Irbxp99n6mLAbyqdCBO2CkRBGRRMLmiHN7SgOa
	 DPC4RdROgsarnGTnfKmQD6O9zoNTnaxBM3+YmtuaPLCRQIEHPUdc1lSTLogrNyNRrjvgL
	 IeByxc7Zb374PIm+4wykbZSWykk9j7y9yVPciWcya2cp1p32WKFJvKeQdITr9outoDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500805;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vSW+qkmiKz2tnkLRjwgT0I6J5xrDBQCnpKpScTgeMek=;
	b=YxmuDVTGbllgfhv/5RJR9YQiU6+3JYt9D3f8Am9qbIuqyWEIwqznMi7XiSP8OwBjnzek
	 YFUFbrOPUHa8Xb3zNTnX4fDI55HEwxVZ5gjUF0G+tVjhg83mEqUgzTleJrvE9gCU68+eP
	 60JTrilF2bNqk8KNSVtUFpFYu8tFzZ5+JuA1OF+RH/imQnnwbvzXGhf9ar8HcZU+RNayu
	 0vu+SWv60Afvto/SuQmUZeu18SRJQtmMObWP0AE0fXtXrSsBBZI3EqMDbNjXZzhfr6tX0
	 qRJDRbbc3+oD1sAM9WF/Via+O8x7uHYWa07dkx1sj9NXXEqEiYuWrZMF/F/gbDlkMpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mlO0eEeR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E67FE606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mlO0eEeR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF24B1F01566
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:46:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797500804;
	bh=vSW+qkmiKz2tnkLRjwgT0I6J5xrDBQCnpKpScTgeMek=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mlO0eEeRrpnlnMcCVswLtJJwjZYH6tHmqH+E17W1ULDvRx/EuwL16QCI6sp7GCs5g
	 0TX420G8RaPscxGd42AyrvMnCA0OPy9Sv1SMwMMK1oFCS/VLIaGpXHmAHNrIBLvhtk
	 fjCTPqX9jjprVcysxEi137FiLSQ+1QuVuDCeMaF7/MMoYSAXmoSQD9mNtMoDRGY/cv
	 fUSlbjJ3rIy07jLTbfE7ojsXipi5aOHXvObGJf81ZKDdF3nOlpOwxtPM1z5XxC1kX2
	 DG2AIBvBmPWtkxenKLWxlKBzyI7xrfqL4w75T6gMg5MgwrnzCYOksx7uRdGSgIj7CV
	 wVx0D4aH5C7Fw==
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3ae5ab4fcdcso5311961fa.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:46:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG0rS10MDy+uUThoJJ+2D6odXJ5kHp24tiNfY0J3Ccc3X7giUyeapA3AKAwXWJVioSdCA9c5/1e71KG@vger.kernel.org
X-Gm-Message-State: AB4q+uGCMZeHDRvvlTu8UC35CVkHC1f1RXkvhS5LMot6K2sANHB1/Soz
	N5AsH5EconVTeF/cBz17kfcEGA7+M3PumtedgZcL49sx9ng5yf5zm4pdCEpTZCEMBpraXNNcP+X
	d6hc7Zmwz6XEvcQGOFArmmryGOLd7hOY=
X-Received: by 2002:a05:6512:8001:10b0:5c4:fead:5f31 with SMTP id
 2adb3069b0e04-5c55ac84d96mr254957e87.28.1797500803331; Thu, 17 Dec 2026
 01:46:43 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213174812.54542-1-adilov@disroot.org> <20261213174812.54542-3-adilov@disroot.org>
 <CAD++jLnOAKZ4mk+RDXfDjDbZNvhVeOufY53vt48adRA7Q779DA@mail.gmail.com> <db2a003998b317a5cf13a330cd13899f@disroot.org>
In-Reply-To: <db2a003998b317a5cf13a330cd13899f@disroot.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 17 Dec 2026 10:46:31 +0100
X-Gmail-Original-Message-ID: <CAD++jLm0ce9NRVY1DnaA4BhsoKZJSV_xNUsBFQiMKjJiQJE8Lg@mail.gmail.com>
X-Gm-Features: Aa3M54o3MZj8IO0aGxr6XxZvjXhEs3_TxE4TQr4nIW9Db-fyQ_44qroDUqd7668
Message-ID: <CAD++jLm0ce9NRVY1DnaA4BhsoKZJSV_xNUsBFQiMKjJiQJE8Lg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 net-next 2/6] net: dsa: realtek: add new mmio
 interface for drivers
To: Rustam Adilov <adilov@disroot.org>
Cc: Luiz Angelo Daros de Luca <luizluca@gmail.com>, =?UTF-8?Q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>, 
	Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 3:36=E2=80=AFPM Rustam Adilov <adilov@disroot.org> =
wrote:

> >> Add a new interface driver for MMIO connected realtek switches.
> >> That is platform driver just like realtek-smi but uses the syscon
> >> to get its regmap.
> >>
> >> Signed-off-by: Rustam Adilov <adilov@disroot.org>
> >
> > It's really a syscon connection in Linux terms.
> >
> > The fact that the syscon is actually MMIO-mapped is an
> > implementation detail so keep it out of these files.
>
> Oh i see. I was under the assumption that since syscon is MMIO-mapped
> under the hood, the mmio would be more correct and also kind of matching
> with mt7530-mmio. Though really syscon is there just for convenient regma=
p
> initialization and we could just as well use the regmap_config rc (with
> some modifications obviously). But i am fine with renaming.

I'm fine with renaming all *mmio* to *regmap* as well if you prefer
that, the point is that the abstraction is all the driver sees, regmap
can be pretty much any kind of bus apart from MMIO.

Yours,
Linus Walleij
