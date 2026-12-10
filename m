Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943409;
	b=cEhamahZdNeloAKS+qO0C15oP5gg7ketsRhe7CyWEM9Rb8DCtkp8M+yQmOplupLvmEFm
	 ALAHz0IWYt6fO19ewr77smLmHlIwHW3FLYV2jE3cQ1df6/KF7bCmEwp1md2DaXxSV2Nxm
	 FC5Lk0WVMtMKzGaktVGHgfaKHhE4LvbgPOjPosKJHYiVziNg7UX9+QEZyxJnQKPUc6mKY
	 sZrCa1F7UVeRycvrchAUPRhhGKhuSW8aK+2CJN9pMOqcEP2h2fHCbkrPT+2QqPbNe+reG
	 PDT4Qm2VBSVUot/zZycw/RUs/MvtTNAJUoV6sH2kBZIWYS78PMoyEP04ISmaSBemCMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943409;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=r7w/FQKKB70QqHS+egxYkvHnBL2runldk5tiwcQIQ5s=;
	b=wda0rOS18d6sq/eBZOEY4h/6LN0zvshu5X/xYSVKdNE3rdzxjga6cXvf6yxOm1p4UoCE
	 6t5fpA+pqcYdI94EsPODUBq4ue0tp8gB2/SPvw+COmANXB3MjP0Hyte3i4u5jhg3vWX5g
	 fcM6pJZJ7SeVqmE6dZZp5jw4CNrMVUU9Yj+Xs1euioAn5l8nbf6JTDD26OM6YncqRzi64
	 RtZiwMeug/21YkBgeN2tKs0gtnCGZEEA3xZ49xzGi9d8UbvLLjfDm4idpa/aIA8B6UDAl
	 heD4UZ54UWUZntWR6IOx5Or1L3QKBN/sqTqcRXICMZ7CbVMTXF35iygKc7KHntFOwAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m321qajs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BBD4606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 22:56:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m321qajs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 171521F00A12
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 22:56:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943409;
	bh=r7w/FQKKB70QqHS+egxYkvHnBL2runldk5tiwcQIQ5s=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=m321qajsvq/6IvobxqhkRZcoDq4Oi2a3gvpVSnrMkEsHhyvt9cN1ZImXVKZ9lkAMR
	 oOABlVy5yxtH664eMTFEFAkOh/+1/lR8FcwcRRDat53NQXeyXlPh6fL1aZWAj/RwGm
	 RVc05gXSIKljphglHC7uJ2A9ie9LNtyqYZMDUZOB90oRHSwBZHOoH8myzPC+1FNUTo
	 LnFDGZgdKZbPAvf/8RXhjM7i5OAL8Gx98lop7P3ZfR5A+dfsno29tVhMgaFT0QiPHZ
	 JD1UwHZHqlZOkvifZLkvz11SAScxk+TQRApnwOXGSSgi+wI6NPRdP6OaqtWiJdFsI/
	 2BAznVqC3+HhA==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3aff83e1c17so3471121fa.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:56:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHsWEabYYoGVWy0D0J+V1ZuxV17iEwv2qTpL2wcgEXFVkSalb66qYlxwML+k3+3Nqc/es/XfWZWe/eN@vger.kernel.org
X-Gm-Message-State: AB4q+uHD/vazCd8wAB8/mQNSlv2plJdYphKG0X3PM7pFIvFmrXKX9OpW
	YRDoplGm4W8AkuvJBLr/IiRx+UK4ZYzKqbCqyLs8bq4dcvVotHXBRpelKtMb7NkxPn14aDo/urf
	fP/zfXUKzv08hQRzyUCCV59S/xQigMG8=
X-Received: by 2002:a05:6512:118f:b0:5c3:a7a8:7a76 with SMTP id
 2adb3069b0e04-5c505561c5dmr139474e87.39.1796943407880; Thu, 10 Dec 2026
 14:56:47 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-b4-cs7542-ethernet-v12-0-388c22942101@gmail.com>
 <20261209-b4-cs7542-ethernet-v12-2-388c22942101@gmail.com> <a85347c73c0d023cfa1c0d0140e79a84ae9d69df.camel@pengutronix.de>
In-Reply-To: <a85347c73c0d023cfa1c0d0140e79a84ae9d69df.camel@pengutronix.de>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 23:56:33 +0100
X-Gmail-Original-Message-ID: <CAD++jL=amcRugWKSQBSfSTZ3rvS8Kd+JYjvRx6KRu9_J-r-fVg@mail.gmail.com>
X-Gm-Features: Aa3M54q8FvxWCjE_p2ii0u6O3P7lwHg6er9rMG--BUO4Qly4DAJM76zION6RosE
Message-ID: <CAD++jL=amcRugWKSQBSfSTZ3rvS8Kd+JYjvRx6KRu9_J-r-fVg@mail.gmail.com>
Subject: Re: [PATCH net-next v12 2/3] net: cortina: Add CS7542 CPU network datapath
To: Philipp Zabel <p.zabel@pengutronix.de>
Cc: filipp.dunsky@gmail.com, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Hans Ulli Kroll <ulli.kroll@googlemail.com>, Russell King <linux@armlinux.org.uk>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 2:01=E2=80=AFPM Philipp Zabel <p.zabel@pengutronix.d=
e> wrote:

> > +config CS7542_ETHERNET
> > +     tristate "Cortina CS7542 network engine"
> > +     depends on OF && OF_RESERVED_MEM && HAS_IOMEM && HAS_DMA
> > +     depends on RESET_CONTROLLER
>
> What is going on here?

To me that looks like what comes out after a few buildbots have run their
otherworldly randconfigs and reported build errors because
this doesn't compile on UM Linux (which has no IOMEM)
and x86 (which has no OF) etc etc.

Yours,
Linus Walleij
