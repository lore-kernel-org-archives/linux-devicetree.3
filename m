Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410885;
	b=orPW6g11AC7zCCjqTjGgY8MRUezPX/Q+QkVr5fsgB0ddTFUxIENZuUFBp0pJELlrlyn1
	 evVmaHjLwbBjvvS7wQm3azg9oZvcRMIGdMQ7j+gdN6CwS8keQsDQxMu1W7vXZ4kOswL63
	 OgY5zZgXyniAYyG7LXDiDkW64P4Pg5JbSc22IT8pQt0BuPyLTXe6G0MnQ41uYmRb0aVlg
	 dD+47cAOm2Z5lZS1Lz4/NVAgayr0w0/rf955rJtOJyDog8VpWKComShUVHjd6203qjQQX
	 0ylChEIE9HbEruESv3lv5kbY3L16WUWw3g6tsYPABDmZE/B5mZ8ufwy356Jf/fLFkuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410885;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gM+BFyEmzX8vBgZNV2J/KJzRdKa6LQ8skV74SpuQucs=;
	b=cr4WfTXrAp+GAsnBiuTmGns2CGu5bZuUkejZ9NM/gink1i0NwHaGjDb/yDYLYqvxDhED
	 ewZle7APuGv97gH3KO2pb+hnSgUObwDTwAuDHBfuqPm4z2B65pB137XaQ9s8sdKmPzFTn
	 8cA68Oqnf6XCPZjMYnprioKeTxsy58wQSPWO1OXge+EZuddZQx8Uyftj6iQPBSQhuaPvH
	 KULuYfQOTTAE5O3XSdwE0AUHp9s5X8CeUNfLl+95Z6ZpwSu8hNUFJfgFrd0jcRLSqOghi
	 +wipkiZXufhUsafLqdQy98WVTi5S5/CP+BJf6+iDwopAzYjOGbzacTa9co5Qkl+r5zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IY5/ZC7z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C22606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IY5/ZC7z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F2701F01566
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:48:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410885;
	bh=gM+BFyEmzX8vBgZNV2J/KJzRdKa6LQ8skV74SpuQucs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=IY5/ZC7zB1yxmAcHOqqUW+yHS29+85m5xERUluTFx0OJRHGND5GrLkjboSvvM6TqO
	 uPu6u4xqAtuoZlUSwEVtoCPDdZamtreUXNr7Vmm1wT/BJt+jAxZpD0TOgGtUvakleg
	 pIiyD5O2cATlw4qF6FEUgZF6NWoVdCm/l/lTgrUigVPKKtqi7gd3Jzy0A91dXk9snT
	 D7vIHqx40bHKiP6vlRFF29J85KsIlgfsv05nycsjOes/y1cFvv42562VSG9kY8PbEJ
	 PCFS7yPcIUQJcvpWW6iCl2sat79sttyXvB3X0sfnIvawm7d/uWvHTwQB9X5x+/rdn8
	 SFIi83pRrKIMg==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c39cf38c31so1004952e87.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:48:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEWAht5o4nZB3yrW3qWt4Pau0BWhBuIw6ggRP/EQPj+m8VhjNQZ5iYEGtvWJ5lN35055A2wYu9EdwAP@vger.kernel.org
X-Gm-Message-State: AB4q+uHrvaTB9UMTfze9bWEvTmJj8nGSeeGTg78He58F96fZgAWyaebq
	42bg4bxGydAOV+FKeOD8y1845LrYPO7ztHokbr4pJnnE2F2Nyr0a0COGeqgOIYHsDwB1P8KqF7S
	7Pj9+SM18+RmxFlhptrBYKm8zM3aex7k=
X-Received: by 2002:a05:6512:1108:b0:5c3:97e6:b9e0 with SMTP id
 2adb3069b0e04-5c54bedf9b2mr589714e87.27.1797410883850; Wed, 16 Dec 2026
 00:48:03 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-3-gianfranco.mariotti94@gmail.com>
In-Reply-To: <20261214170603.121255-3-gianfranco.mariotti94@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 09:47:51 +0100
X-Gmail-Original-Message-ID: <CAD++jLkyJ7m-B397vD85OgpHkUWHTMQDVu2hDxaTTETyJKaC2Q@mail.gmail.com>
X-Gm-Features: Aa3M54qY5HSLqtbjMTxCFJfn7-Xy1Ig3v5Q-ZajXyVZmLfhlZdfAXpavSxiqLQ0
Message-ID: <CAD++jLkyJ7m-B397vD85OgpHkUWHTMQDVu2hDxaTTETyJKaC2Q@mail.gmail.com>
Subject: Re: [PATCH v2 2/5] dt-bindings: gpio: Split fcs,fxl6408 from
 trivial-gpio and add diodes,pi4ioe5v6408
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Michael Walle <mwalle@kernel.org>, Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	Andy Shevchenko <andy.shevchenko@gmail.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, Francesco Dolcini <francesco@dolcini.it>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 6:06=E2=80=AFPM Gianfranco Mariotti
<gianfranco.mariotti94@gmail.com> wrote:

> The Fairchild FXL6408 and its pin- and register-compatible second source
> Diodes Incorporated PI4IOE5V6408 provide an active-low hardware reset
> input, dual power rails (I2C bus and GPIO port bank), and an open-drain
> interrupt output.
>
> Move fcs,fxl6408 out of trivial-gpio.yaml back into a dedicated schema
> to document reset-gpios, power supplies, and interrupt controller
> properties, and add the diodes,pi4ioe5v6408 compatible with fallback to
> fcs,fxl6408.
>
> Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

This makes me feel trivial-gpio is a bit harmful if it classifies complex
things as trivial without a blink.
Anyway:
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
