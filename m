Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420518;
	b=0H2GaNNAkh03x5izUvwljPNBDccEFfuMlQr7lIeWfxltvk4zeLlBpiPKw9oaz9CJW5GP
	 fWOn02zD4AA+poQ5MrrgsZw91z6KLbb/7c0RiNUuVVlrt6G36r4P09S9aJoi0oHOxe49u
	 aT7stQA6REyWMZQzhYVefLtduVIotAA8ixljKrzwbFcUAY/Au2Myv22vC4h/r4BZ7L7SJ
	 GG62nxWTNO3v5CFNELvtrM/u5HVXvxNbYupkq82DU0TTB4BGhQXPUiRWqqgLa8HK22ZaP
	 O6/gMmRmAMsJEcQSarVYRzLT7gjI+FhBqur+KxbcfyysvKdM+Iq3olT1coHxtAhUfZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420518;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=D/b657wCCzVU6eMHuXWkTq8kMluD3JQ0XM09S4fHcjA=;
	b=Re1S/+v/fjMdIpcPsKd25dsZpIKgwRUjWsO77oKwaLEJRbsdVdtUi8+uYwtIdbjEHR5R
	 bUvejf/VfMN1O/TVHZBhsLyUQucVEXBeXWtdJs2ITqNckMciXfzqWwmzkoGvVHaxOalrw
	 XjMDbSIA2o7yImQP4i5G8/j/CjcP0qoZ64bf/cxZph3zdKSA5KIKu+ONHEr60QgqjYq9l
	 TxUYb18r6r9Mfj5tWKLHsEvA7o32oaOU3pX1U3Tbb08hY5o7AZSEmcTnqMl8ebCTs1eau
	 Bn6ZEywNr6Pi9fHHjoVj2ksbR8DAux6gQlEussH0duzxJNP4vtOLEoCEJpDzrYRkIKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IW0ICoXk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F22C606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 21:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IW0ICoXk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A8A11F00A11
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 21:41:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420518;
	bh=D/b657wCCzVU6eMHuXWkTq8kMluD3JQ0XM09S4fHcjA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=IW0ICoXkkOyCgNegD3rS7+TxztS4MQTYOQzzk9wuOF0L49POhRVWgUmz/vQICfKcx
	 udSa6STsrSuNGPU6kruk2uLM5ROPD4f0S7BsLP7vVd1qWAOkxelsfKkovseSftjr6g
	 FIk/78JeR9xbCqLMJKK/gqY3QSRTZOm4Xy5J4egpJGmKbB7luGoyPXqbgDESLjQxBf
	 uiPjwsAC+090rM07z3DwDZedY43r/8Otzuxw+O5LGP0WLfqzSugqGUPdA341l/C8B/
	 wjf38AYQwG4MwhwFXFuQUqOEHqtnQ/OJtlvVnqSDjJQkp79p/8bv5zlYU+9bm1pBIW
	 d1B+9aJbsrSvA==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so1698796e87.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 13:41:58 -0800 (PST)
X-Gm-Message-State: APuU4Z/o4udSI8P6akbcgpOtC5Hd4L2y6sTjC+aG2dTzdakAqdH+RdJi
	nOa5TGtcWcpt5AYrNV47AuNoeT0OhwX8BW5vcK8Jf5kk2JH2hgW5aDwlhcBC7rSAaYh7ssQTFT4
	68d92NZSqNMiaElVCe/VfEWXEbVPfQD8=
X-Received: by 2002:a05:6512:1585:b0:5bf:d353:27ee with SMTP id
 2adb3069b0e04-5c3861a2618mr823381e87.59.1796420517067; Fri, 04 Dec 2026
 13:41:57 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
 <20261204-ux500-dts-after-powerdomains-v2-20-989e676de581@kernel.org> <sashiko-outbox-250239@kernel.org>
In-Reply-To: <sashiko-outbox-250239@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 4 Dec 2026 22:41:44 +0100
X-Gmail-Original-Message-ID: <CAD++jLmUtGQNz=b6dydPvBvEqOGgziYfoM1c=Fj_dVVMTZNwvg@mail.gmail.com>
X-Gm-Features: Aa3M54phWgq1b1VcK6MobDF73IILRSqdNAPM8oHQrx_LiMN2wBWEM3YLNnIWgNU
Message-ID: <CAD++jLmUtGQNz=b6dydPvBvEqOGgziYfoM1c=Fj_dVVMTZNwvg@mail.gmail.com>
Subject: Re: [PATCH v2 20/20] ARM: dts: ux500: Connect the AB8500 ULP PLL supply
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 5:52=E2=80=AFPM <sashiko-bot@kernel.org> wrote:

> - [Medium] ARM: dts: ux500: undocumented vintcore-supply breaks ab8500
>   dtbs_check

Nope. This is because you look at Torvalds tree instead of linux-next.

Yours,
Linus Walleij
