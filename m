Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287335;
	b=Nl3BPBXplIiO2zfQhQ2uvVUSKxfzwgs4Y9LjTarfMsnRj6jvHMz6Dys1CPQWi331WjD9
	 /4nwIVSU9rD6SPQtKyUi5oln6jQHCEjeRqPTKsNV1EX6YjQubok92Df1kYk8vRRYXXCkl
	 3/L7vs8sjX27ogT3CZxxDS13pLAYzLqZw3QSvwmKgM6CFC/DQJYk4a4pqw8TSYeTAHTxF
	 tnRMK3wYEiLX5uJxJLT9MG1Gnll5LTOIUcGJNSlTbv97DLlTfaQCLzH5V6lF1lflagJ2z
	 uFoBZYg7JyGkEkKZYed+3YWCqvJ/4Nh4mJSvfhNNH6sH+a29Rb67Z6KwCIWQ3XImBGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287335;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/DfHXUjfw4ZLQhgTVi5FJiiPD7Kl+JvFYMFiTVAoppA=;
	b=Ok/ecNC8wkd/tFBfJ90XdNf+HG/WDmb7UorI/Nl1YVjgfzIdFjkWilVTLaP6/FDVXA0V
	 yzJqVEwqot3a/wCAgynUIqclNz7ZFD00FaoqvDB9LU6x1fY9jOCSKRwYkBt761Sxr2HIm
	 sOWwK92aXrt08auWXDzRgPOZcS7TimdEWiF2UwvSR0MTfXIfkvmmxr04jwDhboLf+zbUB
	 ZoIVBWbHLec3TP+qZJt9Ps/3pibyyx2BlQ9hTKjA1CW2FFSWZn4hQ/YZWeqho+vKnSeHK
	 +585nQy6xtgU81D4Rg+AXyD7w74J1YBXu20V4iwgdNrm01LOMUsrL/6P6W+BboWDg2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCJj7bl9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 218B1606A333
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 08:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCJj7bl9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0FD91F0089C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 08:42:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796287334;
	bh=/DfHXUjfw4ZLQhgTVi5FJiiPD7Kl+JvFYMFiTVAoppA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=aCJj7bl9Syap1+EmRF+hrovX5314ZgK30gDAlMhdvF8z1+VlO+LAeJms7gvxsHrE8
	 gseXSeuy2mjyNKn71fqvGHo0r8v2wnsmA53AfnJBTV6RyknALm0c/wCLJ94FbeRyFv
	 TcLE/3FK56nZHgFNrBfipml7dWnBg3HI0R0weK0x8dyvTfMeQPdn/kRjeiAffjEGtt
	 H+5NIqCAlMmZoawmIBlawX4cwsWvaveNnysZr8mAfyggNMkwBz05DykP5AmgieHC5l
	 Lj24WyhgR5d1ZifB1zGqWJ3JGJI7aylyOGuEZIPUbGUnR7UQAo7qrnF5YF3mG7/7ci
	 +TnOFUZ0rokbA==
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3afdac6a41eso28285611fa.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 00:42:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFXh+xP7APtxMyxb5MnnJHA1/61YPyYk67WTh7wBygImdhUkxmEMG5JC2HifpgFkUzfVkuCwNEZscvk@vger.kernel.org
X-Gm-Message-State: APuU4Z8rR5sDHEuoiTOUG6uG3GuJH51nzkgMXjmv+SDQwKTsfZgzLkCM
	f0KkMIPhTL6QQIgbxuGYkgFOES6+acQFhml79KdHAaHv6L3aqjQAHuoUqXgn0I3C1kvapRC5hT9
	xQvZy0IExpmuFk2jLfyf59by8og6jClY=
X-Received: by 2002:a05:651c:a0c3:10b0:3af:9509:95b1 with SMTP id
 38308e7fff4ca-3af95099631mr63143961fa.3.1796287333533; Thu, 03 Dec 2026
 00:42:13 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-almondplus-offload-rfc-v1-0-703175c6340c@gmail.com> <20261125-almondplus-offload-rfc-v1-7-703175c6340c@gmail.com>
In-Reply-To: <20261125-almondplus-offload-rfc-v1-7-703175c6340c@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 3 Dec 2026 09:41:59 +0100
X-Gmail-Original-Message-ID: <CAD++jLmwxKNUmXPX-3t+ee9wLPRHEps2g0S+c+2CErOO2v3O3g@mail.gmail.com>
X-Gm-Features: Aa3M54rhWkkfpqXSEz2bnUqahuaL9GFN5H30HqveGyA4nkC3GmYOnY8ol_VUnNM
Message-ID: <CAD++jLmwxKNUmXPX-3t+ee9wLPRHEps2g0S+c+2CErOO2v3O3g@mail.gmail.com>
Subject: Re: [PATCH RFC net-next 7/7] docs: networking: describe the CS7542
 flowtable RFC limits
To: filipp.dunsky@gmail.com
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <f.fainelli@gmail.com>, Simon Horman <horms@kernel.org>, 
	Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>, 
	Hans Ulli Kroll <ulli.kroll@googlemail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Russell King <linux@armlinux.org.uk>, Christian Marangi <ansuelsmth@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, netfilter-devel@vger.kernel.org, 
	coreteam@netfilter.org, linux-arm-kernel@lists.infradead.org, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 9:50=E2=80=AFPM Fil Dunsky via B4 Relay
<devnull+filipp.dunsky.gmail.com@kernel.org> wrote:

> +CS7542 hardware flowtable RFC

Why would a documentation patch describe itself as "RFC"?

RFC is just something we tag onto patches, don't reference that
in code or documentation.

Yours,
Linus Walleij
