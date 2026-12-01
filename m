Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114365;
	b=l6Qd71VQOt/PQKjmC9li6feorqmCMYRCO/pjYr+GZh0Wg104Q3GcNe/PeXzFEHukanqX
	 cHmSTZbBnQwxCpZRY1zQor94c2XKipsKjHIvhVydom970aop+WUS1W1ywu3rhxc8pItYq
	 60ZkIZwQVBwA8c0aZb2qYwEonD9YP1K0qr0au72Cl4u3BKYDHNXpRsCJuZ64IBwHgfg/k
	 gLBQmKLEvFk49T8M0WiU0NSx4LlDYoioxGf8v74/4s6BWG0clqgBPgtbf22OJJ0j8J2y9
	 cddw+crlJeOEFR45k3nccSW9vpcozIhgEQsHn7SNrsp9fblOqJj5v30SBQqfy0M1PGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114365;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EPtZAhUXfobF9lg/lb6dZD25DUbPsizeGYmN+SOCSK4=;
	b=RYyJIg3U264fqBDNmJydbOI+IEJ2+lUZJiI6xJw7UyhCNInBcCQZRwlaYj8jHfqAnU10
	 JXbXTxVnFWxNsisAW1cxkYNiu+ODm7y9pJ650x9YAGKWWMHrNnzraa0fa1uWBJa2Usqs0
	 nlJdhVGYO9ATJOHeAFIAuOue7rDCZXnkzcIf/3SBSt1N2DkrXwmcuRsyTS1Xs8Yuaokf3
	 OniCiWN88uFJkdCHvMd5+mighg8hh9bCr68NRZdswNy/9Lvu/R2daGnKtRYu0OB4CdTkd
	 XERzHdlNWvTs7HOR/6Bq57vi9UCsGJEw9HdffAhS188ZW624tvZ1indI5y1fMPu/u5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkGAcEuZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B80C0606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 08:39:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkGAcEuZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94D6A1F00898
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 08:39:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796114365;
	bh=EPtZAhUXfobF9lg/lb6dZD25DUbPsizeGYmN+SOCSK4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=DkGAcEuZ9xzX7lh/hgdbWES55YB75+ZCamjKupqwvn24FuuFqTWx0mBL7TxnKXIxn
	 OG0+14oAzmbNXqM8sRMVtONUxB0qYBaXiJJUChOi9Ck8NoxD6T1Esp/CPePqDMwN41
	 a2Bj0i/WUPZnLnhq7EB64eZUcXk/L7+MK3shnGHDaPzZbpM9iIYvcrdF2upHC84QNJ
	 RduJLYTnUc1jOQUqUJ8NKVfId5012kwZuXBognuPU5cih3xh3nRrcUKCtD23F77Cwf
	 Cft2pH5BREHhI5mSgG3skHzagzN+zvmPj1qztiCoJUkI0u2aZ6JSZdfPYkcbc4whew
	 JjdM/0HEbUs9g==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3afa1c39cbdso59581231fa.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 00:39:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFZJBVPAZNajyAfQQ6oXQ35jBhXhdA5j7aYKQnEMEAA9zrQLps+uU0LQ303LeIkTIZutxGqmvUkjAfZ@vger.kernel.org
X-Gm-Message-State: APuU4Z//6fxLsKbqUCU97EzycMB+aeVD+H2p0SjT8l+oEBCaHi6AF5Eb
	EhHgrSzYm5RxkjrtDw1obaN6L2yxcRV1J6uiTRmgUM1SB9gO6nn5vPpsGE6X+IjeRIszJYq0gQP
	fx2EDEBkGlaVrgwEPHCE5gpu1Kywpug8=
X-Received: by 2002:a05:6512:3e1a:b0:5bf:b67b:6915 with SMTP id
 2adb3069b0e04-5c1bc895413mr10341341e87.55.1796114364373; Tue, 01 Dec 2026
 00:39:24 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120-ux500-mfd-ulp-pll-supply-binding-v1-1-2740b61bd839@kernel.org>
 <20261127094756.GS38590@joneslee-macbookpro.roam.internal>
In-Reply-To: <20261127094756.GS38590@joneslee-macbookpro.roam.internal>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 09:39:12 +0100
X-Gmail-Original-Message-ID: <CAD++jLntYJ4EFxWXvAJatBdKeWFr5ODnR7HyNZzXath9Ux0gBQ@mail.gmail.com>
X-Gm-Features: Aa3M54qZjVm_j9kUYKvNVV_agOg_2XHqgERhbLoPMNZyGbYMXKsYodH7z8FI0o0
Message-ID: <CAD++jLntYJ4EFxWXvAJatBdKeWFr5ODnR7HyNZzXath9Ux0gBQ@mail.gmail.com>
Subject: Re: [PATCH] dt-bindings: mfd: ab8500: Describe the ULP PLL supply
To: Lee Jones <lee@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, mfd@lists.linux.dev, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 10:48=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
> On Fri, 20 Nov 2026, Linus Walleij wrote:
>
> > VintCore12 supplies the internal ULP clock PLL on the AB8500.
> > Require the supply on its clock controller so the PLL can be powered
> > while in use. The AB8505 does not have this dependency.
> >
> > Signed-off-by: Linus Walleij <linusw@kernel.org>
> > ---
> >  .../devicetree/bindings/mfd/stericsson,ab8500.yaml    | 19 +++++++++++=
++++++++
> >  1 file changed, 19 insertions(+)
>
> Needs a DT Ack.

No hurries, I think the DT reviewers are overloaded. In some
instances I am queueing patches for next just to get rotation in the
tree, and I'll simply add their ACKs later.

Yours,
Linus Walleij
