Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409157;
	b=qnh/LE2hrsu9k1xe+NzU60vTezKoyPRhZTH/jF9t9mrKvcA1AbQ0iXdgOe42HLzXTNY9
	 x4sI7dM0PvWmparuliaEzXYibJp6JAEOz/w9mPegXfAZ423Uepwrv/S3Sd2fIMs8y0J7Z
	 XI1e8bF+35Vp7qb9STHsk9036FwxdyCyLXHQJOUqkG2Im/FmR4nP24U1FA9Gb5DE2b5NC
	 aaHNIKeayquXeiuYMCN1yXqk5n1xOmvgUpq/5/D3bZlCeQ3JpamI8ePFcy5VPY1SeSzVs
	 Pw+T3YhudhEd/vGjUz/DG/HU+IQ4xLhY0ui14uBwgR/cQO4eO46Y9i/wsWpc0pkBXRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409157;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lv1r2DdLzZSEy64DdiY3AwbwkTDWmSQbWd/b+cdEm2A=;
	b=4PU1ETQOZjx+EJ6R9OHWbTSAv65SlLZ4KTE7t2366BLqAr58Wv+W+bklXY3WExzl3PD8
	 UE23xwBS6WTGllrptMgkmGA2Ws9ODLYUPsNUH7HK60dr8rughd9mEEKaQZXN4SDfjv8oe
	 NPxGIoVruTFo7kGL/LbAU/1dqjrCoID6EJxuZxMllX4jUl5BS0z994n+5ihHLxZShA5YV
	 EopBQAecJUUChFs1CpbTto2sc81NrMcPI3UWylqXnApkucygJA0SHRdU7PD1+iAWCw7/z
	 p2sGEEc8meDRugO7rFlq556CXFdX3aRkkXlCe8jslxN/bffeBDMSLbML7c4JnDU8+UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUxHjjym;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BAB6606A681
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:19:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUxHjjym
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE44E1F01574
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:19:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409156;
	bh=lv1r2DdLzZSEy64DdiY3AwbwkTDWmSQbWd/b+cdEm2A=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CUxHjjymM//q609hHZvJcpwtV3W/7/9AL6up7aZcxfUbh+yEjYf/ByQhHbD2wQ0Nr
	 qypn92kP4GyAUC5pr85XhHwRpsWSM6WGZavemuxdxr3x+oxYHp1J3rzAjWTSOaXqrf
	 SM8VJtzw79YwSk+stPY6GwACSxfi9fX8u2oFVMItU7g9V9FyCg1lvk/+aAopv5JHAT
	 Rjb/Klf3+lzaATyKcR2YMLhVyv3r66EtGk+qkCPby99pD3CWjA5TU0M3ePcKGfLnop
	 Wbsk/Q5zTGzUavd8VoGO/vsJSgVR/zRr6AMj1QwaB9OVlzlMaIKbRwLD9vLzGk2yKC
	 yz2bpYB1/WGZA==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso1471946e87.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:19:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEknFsueDlpm0HahgTAapH7r11tHfFVb44P6B4ZGXdR8GEt9PIoH2pvS5wgNm7ZYx23ZPOPIdT3heWJ@vger.kernel.org
X-Gm-Message-State: AB4q+uHvcAkSEN00bPnUTGQaKiWeUnmyqdEbwHLeYpxCdZ3ffqQGLExd
	+3ifN1/3qmfYn0GQZyPEvTJByASLsinkIJzJ3pJQJNBHwHMHGHMlQ1DNIqpmePg0S1MAva3hRg4
	50sdfx0x1kIotoXg44C+W6Fmg1yUzlL0=
X-Received: by 2002:a05:6512:3e16:b0:5c5:93e:ec9e with SMTP id
 2adb3069b0e04-5c54dd3e1f7mr429419e87.63.1797409155523; Wed, 16 Dec 2026
 00:19:15 -0800 (PST)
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
In-Reply-To: <20261213174812.54542-3-adilov@disroot.org>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 09:19:02 +0100
X-Gmail-Original-Message-ID: <CAD++jLnOAKZ4mk+RDXfDjDbZNvhVeOufY53vt48adRA7Q779DA@mail.gmail.com>
X-Gm-Features: Aa3M54qig7zBqXWNYT4Dsj_zB0fLPSdYaW0LB-PoXMSp7ccMQt3TviOEI5ceU1g
Message-ID: <CAD++jLnOAKZ4mk+RDXfDjDbZNvhVeOufY53vt48adRA7Q779DA@mail.gmail.com>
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

Hi Rustam,

thanks for your patch!

On Sun, Dec 13, 2026 at 6:48=E2=80=AFPM Rustam Adilov <adilov@disroot.org> =
wrote:

> Add a new interface driver for MMIO connected realtek switches.
> That is platform driver just like realtek-smi but uses the syscon
> to get its regmap.
>
> Signed-off-by: Rustam Adilov <adilov@disroot.org>

It's really a syscon connection in Linux terms.

The fact that the syscon is actually MMIO-mapped is an
implementation detail so keep it out of these files.

>  drivers/net/dsa/realtek/realtek-mmio.c | 84 ++++++++++++++++++++++++++
>  drivers/net/dsa/realtek/realtek-mmio.h | 29 +++++++++

Rename these to realtek-syscon.*

> +config NET_DSA_REALTEK_MMIO

NET_DSA_REALTEK_SYSCON

> +       bool "Realtek MMIO interface support"
> +       depends on MFD_SYSCON
> +       help
> +         Select to enable support for registering switches connected
> +         through MMIO.

through a syscon.

> +realtek_dsa-$(CONFIG_NET_DSA_REALTEK_MMIO)     +=3D realtek-mmio.o

Dito.

> +#include "realtek.h"
> +#include "realtek-mmio.h"

Dito.

> +/**
> + * realtek_mmio_probe() - Probe a platform device for an MMIO-connected =
switch
> + * @pdev: platform_device to probe on.
> + *
> + * This function should be used as the .probe in a platform_driver. Afte=
r
> + * calling the common probe function for both interfaces, it calls a com=
mon
> + * function to register the DSA switch.
> + *
> + * Context: Can sleep. Takes and releases priv->map_lock.
> + * Return: Returns 0 on success, a negative error on failure.
> + */
> +int realtek_mmio_probe(struct platform_device *pdev)

realtek_syscon_probe() etc.

Also look into Sashiko's ramblings.

Other than that it looks fine!

Yours,
Linus Walleij
