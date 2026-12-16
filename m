Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454830;
	b=WBPRQ3OOtiN1Lp9B3d1eV5wkDuX0gXmPuqp4dPB0JruBmqlA3Of+iwTQpGTN6RZrQ7sO
	 sMqxz3+oSMFImGLKVwyuNPc7Irfy4r46pr9lmLqd3bWKHqE2Jz0nQxn+IZ5Q9yrf6/8IM
	 MrYG/ZK4hrSsC2+4BQ7Eh6Px9B/vpwe4RDZIE6vMOAein9PINhwcm6P/2ATDW+J78GEDw
	 SaYIGXhjEkoY4kfGSUhh9zRFTsgXNYJCMgt3/5UfHI924ntzrqJplqn1n5N2Tzy+W87P8
	 UhgzsiGshE8zs/JMbXnn+ULoqYJRBC/Fgh3p591CxreSR/LepgQaadM6k5wARbQiSMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454830;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Pd/07eGADujmtZpXHo1XEgIGp/yARbtSCVmKXTsO9V8=;
	b=pmQh3fZGhafH+wVflj0Mu2sKzDpWFn8HIb72g8Ka2oB31XilA5OMXPADELRxfx0Q/kse
	 jCRr+jrDynaD7MePjd94TKzsY/eL6P8cNkAjawH7zybqnRUOItAfe+By2vB/EtTphwZZU
	 1yWxne88VKPSxnh+DzhYHaBCsAoie7xGmcPOSwb5YkoqptA6BWlSuvJcn/v15sByf+W7N
	 9xq8UxVpXhlqjkkkVJfFj9G/n3zg+znNpTxTSCI7+2fnuloKIRv1BFi+rw7VCU90jgSFy
	 TFg/ydhf+r2D+aquFNaant5TjNQmyLCkjHDI53aUnz7Iz6H/h0QvRxMSxj3wjwQsv+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fsqJ5vSd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06DB260A6F43
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 21:00:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fsqJ5vSd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B6DC1F02832
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 21:00:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454829;
	bh=Pd/07eGADujmtZpXHo1XEgIGp/yARbtSCVmKXTsO9V8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fsqJ5vSdZiKXzNTIhLt/X30/dm1vwEXoUz0j6/H31d38QWSqpYtCGMahS5VZNlTEy
	 9ILTICILSqEvREhJjXELhWPksEocg0f0kbqfvBHgnbzHm01edjqeHIqbwuTEyst4YC
	 WX5w+Cxsn48yslLtgj/YbruORK4iDfT9snbFE8ZbE2/4ZarraXh2GxxklWWKVcmfhI
	 IYsWYu63cFjtgUkmRKTFaVQLxcCWEnzSvzQwtXeGaj0CH2hkSGfu2RPNoiZ3Smghb4
	 7uwi2oNXW7spadt2k3QWvxlL1Lo4zuINkRhzQDN51+ok2EUdahe3Ww1dGkqK4o4JUY
	 I4JX79kJh7Isw==
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b03082c3d9so1132511fa.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:00:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH0ULdr2gpIH+bNuZ/Oi6WCUoFjXUQbu7KB2M0/3qZJdpnBGwoZHguUTMhnFz8c4y17lzag45fj8+VC@vger.kernel.org
X-Gm-Message-State: AB4q+uHZKne7W7rd2rLw4xYnugyKoB3oPwF8zU1ap/cWlwZJtSdQMJVC
	vAs4VBUH2tkw0jsj9ysDB6dwoqyJgLYBTSoJVv6y2QjGfNL8Xz5OSx+FOYc5n1FIhJReVGvPLew
	zc/FcI9MUvtpKI/LjmTaXysO4EM9vCD0=
X-Received: by 2002:a05:651c:e0d2:10b0:3b0:48c1:f514 with SMTP id
 38308e7fff4ca-3b9ca2c8e10mr8356861fa.27.1797454828115; Wed, 16 Dec 2026
 13:00:28 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215224738.191955-1-wafgo01@gmail.com> <20261215224738.191955-4-wafgo01@gmail.com>
 <CAD++jLnQe=juJ+FBxLTEuPuVuth0wgBqpsqC5tNJ8Vh6Q8Sgkw@mail.gmail.com> <20261216203107.123295-1-wafgo01@gmail.com>
In-Reply-To: <20261216203107.123295-1-wafgo01@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 22:00:15 +0100
X-Gmail-Original-Message-ID: <CAD++jLnLN0oKo6XpK0igLm8MVuT49NMyR9OSR9FnKsJPirn2rw@mail.gmail.com>
X-Gm-Features: Aa3M54raPFv0ejBsATYVAc38SYf31cRekIxJwmKQX2dd21UDGlTVJGsUJpTTV6Q
Message-ID: <CAD++jLnLN0oKo6XpK0igLm8MVuT49NMyR9OSR9FnKsJPirn2rw@mail.gmail.com>
Subject: Re: [PATCH v5 3/3] ARM: dts: broadcom: Add ASUS RT-AX56U
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, 
	Florian Fainelli <florian.fainelli@broadcom.com>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Jie Feng <hjf3108@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 9:31=E2=80=AFPM Wadim Mueller <wafgo01@gmail.com> w=
rote:

> Not yet, and I should have looked earlier. Yesterday I sent a series
> that adds the BCM47622 WLAN power domains to the old bcm-pmb driver,
> with its own PMC3 keyhole access [1]. Your bcmbca-pmb already does
> this, so I withdraw that series and add the BCM47622 to your driver
> instead. First the two WLAN domains, the WLAN driver needs them. I
> will send it after the merge window, on top of Lee's branch.

Aha I see, yeah for v7.5 we have an entire PMC complex modeled
the "righ" way with MFD core device, reset, pmdomains, hwmon,
clocks and all.
Series:
https://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-integrator.git=
/log/?h=3Db4/genexis-xg6846b-bcmbca-xrdp-reset

I think these could be massaged to handle also other BCMBCA
PMC/PMBs with a few new compatibles and patches to new blocks
here and there.

Yours,
Linus Walleij
