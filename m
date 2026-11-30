Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076404;
	b=B1wGtbT/z08ghUJAi2qv4sFxcagRNYfPRAwj/g6Gp/U/NSar0+jd2KZGz9TVN3RLRa7X
	 w01oxIAGci1Fwam7sK6MA+dEo2EVGEVSMA7jfyMVoZMpbxZ/QgtTTuhR6JQ5lWrq9jie0
	 sMUY9spPhHfHy05On8dStSwKBhSyeBhNYcc8hK+BumxxpBfjiNnysuefPNsmh4mZh/yyB
	 wJm9okFaKF3OyhGDKDG7Ek/VKMSI7bOp16ptt1g27aGflnrW9SuZnPovWQ9Ew+EmpTXw5
	 k1P53gC3hV35bpwqeJ8ScOEG1B4w6ZFI86/T5FMBDWK8DKyI7StFagMhKA0EvU7Lpsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076404;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cQD9619JFqCRp+OjjrNABLUrMH3Xcr1uU0Nk1BerClg=;
	b=p/4ZRkR9J6D3ZsfCeigEFp0LUdTliyx1SPIbXZGq0ou4Xt12ktWWihtfp+Ea+94vJ8yz
	 pt/cRHcqG8f6G6kxLEVwj1G/ev3LqAOwzGAc22BNKo5qO9doVMPbYadXVaRpLqAWXauYm
	 atfJGMcwDg25Y6832aUOnvuuq7vlSpd1jaIS0txSVhCn+uyUA8pMKZWopJgyOw9xAajfJ
	 T8HepVzpqUG96MXJ2TfDnqtNZT/mCc9vMNSRQZXR3SpDQq0DSJxl9aqyv10jaD2Zh+hd6
	 Ts7icnn4zU6w2fBLMd926WfkRXB8QiT4NkK1cgHv1i/qfUYKK+x0K+BvrGMnuVX3YTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZA2MjYyE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2047606A320
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 22:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZA2MjYyE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93DEE1F00899
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 22:06:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796076404;
	bh=cQD9619JFqCRp+OjjrNABLUrMH3Xcr1uU0Nk1BerClg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ZA2MjYyEXQY9qNKKESqgfNWu9uZjQLo5JvcHR/09s2wH1YktQmIZ/eP/5JhFeZsth
	 alZ/2BO9p+NnPyP39vkH3e5JbDCZLDkTvjGEddVVebpxkas+9XMZ8mm+Ho4ELQj1ah
	 /4715YO2w0kY3PZ6tVl+tQ/xBluD5kZfy7+0URv7LImLdMEM70/WA71QrIBV0nN2Z/
	 DTa0zLexGWzWjIdko1eNSIzLdlNBsThwMDv+PDFkyrsgSqYkv0ytWG3amKkRo6+TH/
	 Vhsa9qwdyiuCotl+LdWuKNMmvHnujpreGubyFSD22KZMqg4/suNOy4EnS10SDyGxzJ
	 iAISJqGN9msQg==
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3adf87fc0c6so95171491fa.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:06:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFUSb2V0CYd1qCtzGZo4jaQD6rfVTFUCzwzs3HpnVArSrXLbQas9Dd1bUrJL7zmSHZQEdw4Y4/p74N0@vger.kernel.org
X-Gm-Message-State: APuU4Z80UHysLDKW4Wlb9+vDvh3fhW6DW8hteY8ZYt/zL6C5OH3Bcmpb
	XwC0P5NkCsVGC5fDx8JRyB9HviMlenGBso0YBmLMEb4MwObPHMhgdNcaveF4YAwMGC6oY5VFQlZ
	T4CoxVtDu0JowyMWSY03d5n7eobT4dT0=
X-Received: by 2002:a05:6512:132a:b0:5c1:6060:c0f8 with SMTP id
 2adb3069b0e04-5c1bc812dcfmr9989461e87.48.1796076403374; Mon, 30 Nov 2026
 14:06:43 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <sashiko-outbox-228534@kernel.org> <20261123040142.48880-1-joseph@telaak.dev>
 <CAD++jLn0uqJvQPb0ZTZsuaVANe8GqO+jADj0fSFK2g=jf8cG8Q@mail.gmail.com> <CAPY4CJ7ycP8GzvC9CWtnCkro_6eHavk3fUsEmMy5qE9nrkyNjg@mail.gmail.com>
In-Reply-To: <CAPY4CJ7ycP8GzvC9CWtnCkro_6eHavk3fUsEmMy5qE9nrkyNjg@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 23:06:31 +0100
X-Gmail-Original-Message-ID: <CAD++jLmENgYFzO2Ci_3TrxV+9n_16qA=f=xOzjekjk6oM=q7VA@mail.gmail.com>
X-Gm-Features: Aa3M54qHkkiMb3w1TrA8F1e5293NS0zZlxm5-tmLLUo87SeOSm4IEQ2lTYOoLwg
Message-ID: <CAD++jLmENgYFzO2Ci_3TrxV+9n_16qA=f=xOzjekjk6oM=q7VA@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] gpio: Add Siflower GPIO controller driver
To: Joseph Telaak <joseph@telaak.dev>, Bartosz Golaszewski <brgl@kernel.org>
Cc: sashiko-bot@kernel.org, Michael Walle <mwalle@kernel.org>, 
	Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-gpio@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 11:03=E2=80=AFPM Joseph Telaak <joseph@telaak.dev> =
wrote:
> On Mon, Nov 30, 2026 at 10:49 PM Linus Walleij <linusw@kernel.org> wrote:
> > Does this ever happen i practice or is this Sashiko complaining
> > about hardware glitches?
>
> Not in practice and it's not a hardware glitch. It's a probe-order
> window between the IRQ domain's creation and gpio_regmap_register()
> returning, which a consumer would have to hit by requesting one of
> these IRQs in that window.
>
> > If you really want to fix it I would say approach (2) persued in
> > a separate patch.
>
> Michael's IRQ domain cleanups series adds that as create_irq_domain()
> [1], so v4 will create the domain from that callback and depend on
> the series.
>
> [1] https://lore.kernel.org/all/20261126153600.299724-3-mwalle@kernel.org=
/

Allright! Bartosz better apply that on an immutable branch then
so I can pull it in as prerequisite for the series.

Unless it is already applied?

Yours.
Linus Walleij
