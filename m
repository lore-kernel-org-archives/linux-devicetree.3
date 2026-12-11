Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999249;
	b=bP7Edtm5mJygpUURCwl1vlKbmg7kT3UT76bpG7Qotm37u2krxkfuSHTDWrM5Hb/quASQ
	 +wO5nnuD7BrdSN/68Ccgp2CWxdJLVK7tM4Lil3vJzD/6rbI9PPiTsY7GXQJ/pnNnQfwTJ
	 x0Rg9Qp1LdMjM6DLeQtkZVBO+wHGoKWdKBswKRhzKHtz1PHzG0vot/MC3xb0+FWmN4d2Q
	 c4owMdnAsuesmcuGXsG/ZPGm09AId80zKPUXz6GIYe6DYD61R6PWT/SlzLqFjvqh+2WQS
	 ip8Xe9gVsVR6eKwMD2zCsE09WMfQG7HjoVwTBB0UdDQNPh6UZ/1NIJ/AlaqqRLu4wBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999249;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rVYw15nrYDJoMQE9MXdzjCUhipN1XVb2J/BEXv7+7Xs=;
	b=e+7gKDHhmiLArFCBNDw2/mpb3GQvkRQQU+5HvCFX1JoRWwHexl7R8d3k/Wq3gxjRAY3P
	 FNNXuuoHhF7aRqywpHI7k71WNanufKsO81IMNRhAX2tjaHt2OAyZoGkBfuwh0Fm/RGY7F
	 BOoVWvifuqxk00hp9PtDfOZ2mT1hBUdgYsL9CsNz120X8LuEbhnfyHK4QOT07Hp2iwDZM
	 vhx8ZB2tGgZd7UO5YXpBkv42H+Fz++byE5y/kTfPN8vLPkVV1fF816kxSTitD5/p+d+ND
	 9z1voWe/L/eXGRCec/cAIBEtx+mXsYmRV2UP7L3dBEx/RTeN2E1Wnrbq+JBvbDTrPFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHHY+WsE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B31606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:27:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHHY+WsE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3781D1F0156C
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:27:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999249;
	bh=rVYw15nrYDJoMQE9MXdzjCUhipN1XVb2J/BEXv7+7Xs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=DHHY+WsERz4gkPOnYv10n6yA1v+AW44HabWwB6QUIvBiOGUxLaffZlKMYk8QG+0+M
	 KmzHvwwGx/xBvijmVbPD7b/7pfDwQL16efKngKy/hQ7Ve4FbW/ic6vG46Zd5WdHgzt
	 4HdLXF5Yhc8WOoP7psGedTKPJ7pPjhfpW5pU9yADI9Kqo1Yj9aItgRjoZndt5mJaXT
	 2WVt8r7+KBJOcXVoNtynAWTxAw6zMl3iIh33i0VeFz+jAXjd+jO+lmcbpQ3hma+c8C
	 WkmnyGliTZYMJMbA6CGMx74tA+7KEFt27THa8XTaDobUWxg8os5pEQEQKu+On6XsSa
	 mfEFgbHbPy5CQ==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3974c774fso648157e87.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:27:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFrc3TCklUd/Lm48GrnJzkX9WcYeBXQ8fj9kuAiObo6yiEkIiqjeR0EnDpOwJjBLfF/zG0RypVEWjQv@vger.kernel.org
X-Gm-Message-State: AB4q+uFD+U6egPo6rfw0GLaXGmOQzTpGK42hZM73rZyo2fRhDZUDEVyX
	Lnk3+MfeI/t0DOdG8wC4AQwirJtfPOlTe7vwAt7oAC3gK5FX+kNMETukpMkdLEuX8cjBdFj43zA
	3mPn3MzUK5yvDavU3SbBhB6luPD4wR1w=
X-Received: by 2002:a05:6512:b8b:b0:5bf:dc0f:5f07 with SMTP id
 2adb3069b0e04-5c5054e5c5cmr690755e87.20.1796999248010; Fri, 11 Dec 2026
 06:27:28 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-b4-mali-c55-renesas-cru-v1-0-af710f42ded2@kernel.org>
 <20261209-b4-mali-c55-renesas-cru-v1-1-af710f42ded2@kernel.org>
 <CA+V-a8tu-YJ8qSvzQ5p0ScS6KnZcLVzNAAoY-YXd5CW_UG0XwQ@mail.gmail.com>
 <CAD++jL=hkSainFRFNKXgkMPr5QssaR2wNaFRDexHyUTjpZz+hA@mail.gmail.com> <CA+V-a8uo+iFLexA7b+DCTSdP9QhpT0B=_6qk9PN7W+k_jyhxng@mail.gmail.com>
In-Reply-To: <CA+V-a8uo+iFLexA7b+DCTSdP9QhpT0B=_6qk9PN7W+k_jyhxng@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 15:27:14 +0100
X-Gmail-Original-Message-ID: <CAD++jLnbdDXF7RzY_UgTYiSYNxPZ+MX3y6+5df_hsu3ZB8k6Hg@mail.gmail.com>
X-Gm-Features: Aa3M54rJMNcVJCGpTH9x6NyaqcUz9C4skZnh1A_BIbRhYBI2LZF4XFNA9gYvKb0
Message-ID: <CAD++jLnbdDXF7RzY_UgTYiSYNxPZ+MX3y6+5df_hsu3ZB8k6Hg@mail.gmail.com>
Subject: Re: [PATCH 1/2] media: dt-bindings: renesas,rzg2l-cru: Document RZ/V2H
To: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org, linux-media@vger.kernel.org, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 2:39=E2=80=AFPM Lad, Prabhakar
<prabhakar.csengg@gmail.com> wrote:
> On Fri, Dec 11, 2026 at 1:21=E2=80=AFPM Linus Walleij <linusw@kernel.org>=
 wrote:
> >
> > On Wed, Dec 9, 2026 at 9:57=E2=80=AFAM Lad, Prabhakar
> > <prabhakar.csengg@gmail.com> wrote:
> > > On Wed, Dec 9, 2026 at 12:07=E2=80=AFAM Linus Walleij <linusw@kernel.=
org> wrote:
> > > >
> > > > The RZ/V2H(P) CRU uses the RZ/G3E register layout and resource
> > > > interface. Describe it with a SoC-specific compatible followed by t=
he
> > > > RZ/G3E fallback.
> > > >
> > > On the V2H(P) SoC the CRU IP is not identical to the IP found on
> > > RZ/G3E. There are  fourCRU channels on V2H(P) SoC where CRU0 can be a=
n
> > > input to CRU1 (and CRU2 can be an input to CRU3); this configuration
> > > is not possible on the RZ/G3E SoC. The driver for this needs to be
> > > redesigned. This work is in the queue and should be posted soon. If
> > > you have bandwidth for this work please let me know.
> >
> > This sounds like I should rewrite the patch such that RZ/G3E
> > is not a fallback, simply?
> >
> The media pipeline for V2H(P) will also change. Since CRUx can be an
> input to another CRUy all the CRUs need to be in a single media
> pipeline. So this would mean we also need to update the driver.

There is no reason to keep bindings and driver changes together.
Bindings are in all essence a separate project.

The only reason to keep it together is if the driver illustrates major
changes to the binding (such as for new bindings).

Do you need massive binding updates for the RZ/V2H support or
is it fine with just fixing up the compatible to be unique? In that
case we can just do that.

Yours,
Linus Walleij
