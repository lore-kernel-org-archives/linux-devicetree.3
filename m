Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908279;
	b=UkWepy53O6BI8kme/kYfLGEla14MFXQlE3/QOAyXDpCB3/aGTwKQEgP+ZfN9gOTKBiGQ
	 GgwSugeBmmd6sm7QLAXCfUXs8UjhfDi8mZVcpf6ggzZTFZMHuL2j74Uin6oPSCK/+dQoK
	 pArZ0O+uRCLpVJ90yxaIzXa514k+YFiNyDYxcW74pC+RMD6tEt2uRIN2On59GzQAgR65q
	 M9Hl5Dv63lcWc6e6p7TzI2N/f7vaSbtZKNxxqkN/NFHyDQ07qsCSjxTRa9hu+oOHPDV8Q
	 pYxb9mQUnl5uoGeZyVnAgVfJb5zjp99wCJD1PTpTVR+YU9kye+xBG4QYAuw+XSyhpwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908279;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wI+KDn80Xc9ZeJvO3hAAFLm1WyoBIF8PZw8vspO3t+w=;
	b=eLddep9wTI3Cg3m90IL+ySsvaaOLTDXyeXNF+JoBsLoOef2xfu2uqo77hlLPzdmHtGgh
	 DIW9gQ7PSYl0kz62wtdo6MGpGr3rF13EqWI++NUUL1fRfcHRiLK2Nqvp0MCAg25HDkIpC
	 8zAviaNcj5ImD6s2uXAjOicVQY9Xp6RHuarery6Tw6e9lMOOqVTMPN2vhOJKqKJ3xpsl1
	 e+e2Cmsm2a04HWeoG5NE9ayL+KxR4uPQtE6TG14emh/HqhQIwo8aFFhGZntvX/OWsZOKI
	 n9vdMKjscn4goFmwCL/arapOxWn//83M6e/2i8EVMzjqhXrq/SUtexXIHT2GNgVIkqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FzYqLqWW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B384606A33A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:11:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FzYqLqWW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3AF21F00A07
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:11:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908279;
	bh=wI+KDn80Xc9ZeJvO3hAAFLm1WyoBIF8PZw8vspO3t+w=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FzYqLqWWXSJ9zW01f4UGJTXCQzOZGB/hpKaNUHcxuFrjD7Ld5z7cCJEPoNFFlRqta
	 6skFlrjaXKMlrxyHGQ6zjE3nUx/pO2pbLb0obUGiY/Co82IWpC40t8yHXKT77excx9
	 UNU/nOHDXoc6e6QVf79QzNpUF21Sbq+sR+si+qqlHIQ8hb90rEKDikMrSW0PpoiNQN
	 6SN3y/hOb/XFizvMAToFDWTEK2a6+VNLKCQIaMhCg79IfWp4a4uYYOQnXMcJqlznbi
	 wW8+S4e2z6YDiurSqRt/nmNyA4kB+pk+qD0CoWPw9I29fQW7a6q6po+GkI/y3PwqCT
	 X0A6dSp32SWlA==
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b0967fbe4eso8173011fa.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 05:11:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGhJbW+dcSwJYbY8rTP3Pg9JSBz4BuguH+cfrjgKHqxwzSXiCa3D5q6lgqPWNsnPoaehP5tY5SmI32z@vger.kernel.org
X-Gm-Message-State: AB4q+uEVZBxd3Cao2heHRs6ITTmpxLKIZnojG1IF6C3N5KgRCZlmnkmW
	EuceMQbPt4B2n1f5fYNSy5UPI90w2LR16uIdG0USESP6EAZ8rV8i1CtQKKpXbUJQeQsZe0RGsXA
	pBWMN8YtlfKH85Mq8driB3K7OU9Gping=
X-Received: by 2002:a05:6512:308e:b0:5c3:3b2f:dc6c with SMTP id
 2adb3069b0e04-5c3b4b33d69mr1721221e87.16.1796908277776; Thu, 10 Dec 2026
 05:11:17 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-mt6797-pinctrl-improvements-v1-0-86e87235fcb8@protonmail.ch>
In-Reply-To: <20261202-mt6797-pinctrl-improvements-v1-0-86e87235fcb8@protonmail.ch>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 14:11:06 +0100
X-Gmail-Original-Message-ID: <CAD++jLnrzzQrZ-7gNKwnWk8ZxG99Bw8u7+1MzN4miCc_j21qVA@mail.gmail.com>
X-Gm-Features: Aa3M54rKylDFKWp7pR8my9LGaXqycB0-8QD-L7E199g-2EOyYqd_q844mCyzsW8
Message-ID: <CAD++jLnrzzQrZ-7gNKwnWk8ZxG99Bw8u7+1MzN4miCc_j21qVA@mail.gmail.com>
Subject: Re: [PATCH 0/4] pinctrl: mediatek: Add pin configuration and EINT
 support for MT6797
To: bengris32@protonmail.ch
Cc: Sean Wang <sean.wang@kernel.org>, Yassine Oudjana <y.oudjana@protonmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Andy Teng <andy.teng@mediatek.com>, linux-mediatek@lists.infradead.org, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 5:47=E2=80=AFPM Ben Grisdale via B4 Relay
<devnull+bengris32.protonmail.ch@kernel.org> wrote:

> This patch series completes the original MT6797 pinctrl driver submitted
> back in 2018 from Linaro [1] by adding full support for pin configuration=
:
> pull, drive strength, input enable, Schmitt trigger and slew rate, along
> with External Interrupt (EINT) support.
>
> Existing DTs that do not provide the "eint" register base and interrupts
> are handled by Lee Jones' recently applied Paris fixes [2] [3].
>
> The associated device tree updates (adding EINT registers and interrupt)
> will be submitted in a later series that includes many fixups for the
> existing MT6797 device tree.
>
> This series has been tested on a 96boards Helio X20 development board.
>
> Link: https://lore.kernel.org/linux-mediatek/20181107174844.5381-1-maniva=
nnan.sadhasivam@linaro.org [1]
> Link: https://lore.kernel.org/linux-mediatek/20261119204748.2558209-6-lee=
@kernel.org [2]
> Link: https://lore.kernel.org/linux-mediatek/20261119204748.2558209-5-lee=
@kernel.org [3]
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>

Proper ACKs and Tested-by arrived so patches applied.

Thanks Ben!

Yours,
Linus Walleij
