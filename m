Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131557;
	b=htkh0GUFhEv1EgvSpqXEjA666LcDvTNlHsMPcaBIh9mFG5htE0FQsLaOR1SBc2vQcFbG
	 5ldYZHFhZ4gLpjcM2aJBtqtjd4VisC/om8sFRP/L+6jP/QdzbCi1EPnl+tCSAJ5Matb8+
	 DVd7a+RD2k0Igeg4+CaLfzeGJcXfcQ8GizSWzFOpck3uXZNga4kNR2WR/R8X7mjQtJYay
	 5DK/Cpsje2rXqZssXF9ebid+0o4RRUYJdSuMx4xcNy4LjVM6/gaGsC/kHX7SjlhjYyPAz
	 GfG2ktObXx+s2P2vMiDEmm8jenkdXwJ6cD8XyHkGNqrxCSKJu8Rxyzwsl04RYTaCYvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131557;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8kLohyUZgvP8rLGzuGLGcHPUB6wKYoehXfBscOg/vfs=;
	b=X7y8ZYp9Cq/liUbmT60cjfFhJk7348vAgRJLkdn3Fhf/+TfyrQkh4oIbB0KbwdJxJQxe
	 E6bvLunONrIiIuY3Ffc/Dhee6vYelzv8IXEZCE8dO9h6e7LanUnHDjdWWzxVOj7+OaH7Q
	 XyiSL2OFK5OdLS6FTc3DC/LmO1j0sX6hFB/o3JVXb++L4MinRLJy4NW1Zeh/vI3ObAnEC
	 NIR3e3iPwLamfguJW/P3UYHJxxvrMOulD7xJbmMVa3pGuYJJTBq1rqsXW5v/r3sdqX2gk
	 AIXBhJYIUikxCVGozQ7aUGHnGevMPkq2B43C4zWtIp7mJSrHt7Q/wSa0pChs69iL86A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=df0GDhoo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54FA5606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 13:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=df0GDhoo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C27CB1F0089A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 13:25:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796131556;
	bh=8kLohyUZgvP8rLGzuGLGcHPUB6wKYoehXfBscOg/vfs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=df0GDhoocFXcANYv9SD+MVHL5brE34m2VAJDy/EziX6VDzQ5pVVx3ca3ctP5eQTZq
	 3Mqs0Fezd65+nSBjZb4kA0Z/rW6yXqt988ekR6vuuBQNs1XZByGsM8p1QqGXaGW76D
	 E32r7NvweZQbjLoebuUEZmLpqAUE69Xmjpbs6g4S562spQnA8mZE+Cn8NJEVK2ZU8p
	 cBudjXBJSZcj0GRWhJ1dQd0xSDfY9RefmwprhZuBfgMaC8eMqnozc4evFIvV45X5NZ
	 RxptRH20OUcN3vH2hO3A38jKFHCxA9rBJPlwPLTzOdn0lRjZ0RgfJY3Iclh0jlNL1/
	 DXlr41adt19KQ==
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3ab3b29a1d4so94202881fa.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 05:25:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE/VwFzrdzhRouymArKOupbCmDBjc/Z0noAH6tg6aW2oGPnBXZF2W0WqxTfJ/KXpTsfe0w54xzXhJ61@vger.kernel.org
X-Gm-Message-State: APuU4Z9cKzJSdXfT7ggNkLDeKoGc0pYWht7+Oh7g2a39Dux8srst8gVE
	2fSCq1H3TEPSKayKpPt0ySXZ0lrHFXIvP0SI5J8EejJv8J2gO/4wn7RZD6vUj2l/QsYYVfWd3Yb
	qjKvHck1m+/gnpwHvE6tfmARnDht5uv0=
X-Received: by 2002:a05:6512:3087:b0:5bf:f2ec:452a with SMTP id
 2adb3069b0e04-5c1bc84e69fmr10513146e87.33.1796131555603; Tue, 01 Dec 2026
 05:25:55 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124215048.42074-1-pmazzini@gmail.com> <CAD++jLmUpXKE8b-2twbSON-JcaUbruM6LqZyiA7juDFSWT77jQ@mail.gmail.com>
 <CAD++jLnmjgrm7vsYxxHtdPGyWBEbaJsqA91Vqr66DJjgFwy1=g@mail.gmail.com>
In-Reply-To: <CAD++jLnmjgrm7vsYxxHtdPGyWBEbaJsqA91Vqr66DJjgFwy1=g@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 14:25:43 +0100
X-Gmail-Original-Message-ID: <CAD++jLmxAS+JTto4Q52jqdJcUkOLkCQddNZ8zD30ZgEaCx-SUA@mail.gmail.com>
X-Gm-Features: Aa3M54rEI_T_R437JXPDltmyIdlyUKIiiinjfPTSVvNWb5EVj6RLx79b1RS_zds
Message-ID: <CAD++jLmxAS+JTto4Q52jqdJcUkOLkCQddNZ8zD30ZgEaCx-SUA@mail.gmail.com>
Subject: Re: [PATCH RESEND v3 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 11:48=E2=80=AFAM Linus Walleij <linusw@kernel.org> w=
rote:
> On Tue, Dec 1, 2026 at 11:47=E2=80=AFAM Linus Walleij <linusw@kernel.org>=
 wrote:
> > On Tue, Nov 24, 2026 at 10:51=E2=80=AFPM Pablo Mazzini <pmazzini@gmail.=
com> wrote:
> >
> > > The DT pinctrl helper numbers the IRQ banks from PA, even when PA has
> > > none. The A523 got a DT interrupt for its unimplemented PA bank to wo=
rk
> > > around that, the A733 would need the same, and on both PK is written
> > > past the end of irq_array.
> > >
> > > Number the IRQ banks like the static drivers do, with irq_bank_map fo=
r
> > > the A523 and A733, and drop the PA interrupt from the binding and the
> > > A523 DT. The B288 (IRQ banks on PB, PD, PF and PG) then needs no
> > > made-up interrupt.
> >
> > Patches 1+2 applied for pinctrl fixes.
>
> Uh rather this goes for-next because it doesn't apply for fixes.
> I guess depends on stuff merged for -next.

Andr=C3=A9 tells me these need to go into fixes so I'm awaiting a series
based on my "fixes" branch:
https://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-pinctrl.git/lo=
g/?h=3Dfixes

Yours,
Linus Walleij
