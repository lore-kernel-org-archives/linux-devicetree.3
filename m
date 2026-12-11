Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994320;
	b=JzsnaemWdbOquIHWKJGI6E8Y22u+6pIneOFj3STKepKxRaInERGWP3GWVRhr3PLxi9Ya
	 zfijjodNXZh3TGfnugSNr3+tSryk/XcLK82SSNj+G7VtsptjzCNJcevJJRYGS//boaK7G
	 6ysWEnl7qQBfOT8rMUWn4ulMhlKDxLXvLjR33iBgdl4nZ2RtKYTopwzSQx7KqA9HZf5J8
	 U9n60V6ZpCwVy5WEL6JEkzfUbJ5/UfvtkOKWpYZ9WhOH3emk0id2/GyBBh6PviS47nduw
	 HuVlcqThL0Fqz/vdWcQpMX2ANEp1L8gvkHPKLINKha7YCmNgPJGbj1CXggTWr70PWjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994320;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oxMo/sNyQk5n67WIQxEsemyRKo9eXqp3RUI97mChb4M=;
	b=2zE94vI74zidipzE5AzrvhqpYM45Smp8ZW+1cJY3E4rPqhEP+R+ACD7ySBsTLGSI9nLL
	 GO+nINLSDx1i8LcI306/b4tg/cedQuNe9PHf8rtebIfL+mlas2dRsce/IB736BOrX6s5C
	 q74CYscGdZA54CMxP6P/QZS33jZGcT4GsBl8cTEE5JwW4lB6OVk3cO7o+uekGk8c2poPP
	 R/2MDGFyCQOh3G6WSM+5O9zZC53Tu2dbRH9n2WvRQdNBI4/TpWgdebR3AUcnojLTlQRBE
	 y6IgEON+fWZrRSMOamRlOsGX6HNY1pozvlK7ZA4j5vRk6XCjM/DeXLfNpGb+j9oaPcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PkMZQJAe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDC3D606A327
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:05:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PkMZQJAe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E5271F00A12
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:05:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994320;
	bh=oxMo/sNyQk5n67WIQxEsemyRKo9eXqp3RUI97mChb4M=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PkMZQJAeDCTKOqN/lHFKZPAsTcRkkPIJeaF8OSxyPmuQNUbzrY0gAHdTwGoXitUKT
	 N8gPWfcFeEsNAw+AbgARQIkxT4i5Ovlr+rBHxk5Fn9Lj6nCSKL5oXhFp1KExZSEazD
	 qKq9Rrg5+HNe4oVXkFFuXKd7iYOK6aAEEc2m06Q9y7OcAcQFbkdI4qEVxpiqu1BGQJ
	 g4vry7duuXWcMmOQdIa3ZImF8P+B+f13d7ZLF3TvJWbnZorPanUtgjA8zWRgab4U5c
	 rbYEc2TGlqIV1Yjw4yeONw5izm5EATqb7wGIvR99OVODlvbRSwV/DysaZKl/m2BYaK
	 KT1Z3yoBqJ/pw==
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b03b687cbcso7891621fa.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:05:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFUf9kJGwaOzy+PalMmjMIJoKNuVdaWjB3tyWA++oi6UxEZn/G9QPdCEfpp7tYCJXTdBtdQxsObi1gV@vger.kernel.org
X-Gm-Message-State: AB4q+uFNzxsw/k49DirKYOqpt6H9vOS2zWPS/UJHvnjiG6AjNpyxPrrS
	5Pvq/tthwKixxuF5ltaB9Hq3H/1pvcBotN0P9zgR5gUrJFz6K8FpVxM4eMqde+llKsmR71Ry01L
	EFk6eke2HOtYj9WU5DydrwN8gNArlIA4=
X-Received: by 2002:a05:6512:3e08:b0:5c3:a778:9d06 with SMTP id
 2adb3069b0e04-5c505561c6fmr690327e87.64.1796994319286; Fri, 11 Dec 2026
 05:05:19 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210182619.377618-1-pmazzini@gmail.com> <CAD++jL=C5ygECzaQ=VK8OTpnDt+dtjvw=FnzpOP0YuzDn6jvTw@mail.gmail.com>
In-Reply-To: <CAD++jL=C5ygECzaQ=VK8OTpnDt+dtjvw=FnzpOP0YuzDn6jvTw@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 14:05:05 +0100
X-Gmail-Original-Message-ID: <CAD++jLn=iwGBV9OJiU485FzdpzQbuOEf8hu6A85NzEwWnwjqYw@mail.gmail.com>
X-Gm-Features: Aa3M54oxQWYdoPswsyPquOOkWIERfI8zfpYicTrpzfZlAirMKZJch8xHmBuDg48
Message-ID: <CAD++jLn=iwGBV9OJiU485FzdpzQbuOEf8hu6A85NzEwWnwjqYw@mail.gmail.com>
Subject: Re: [PATCH RESEND v5 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, "Alastair D'Silva" <alastair@d-silva.org>, 
	Norman Herms <dockseed@proton.me>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 2:03=E2=80=AFPM Linus Walleij <linusw@kernel.org> w=
rote:
> On Thu, Dec 10, 2026 at 7:26=E2=80=AFPM Pablo Mazzini <pmazzini@gmail.com=
> wrote:
>
> > The DT pinctrl helper numbers the first IRQ bank 1 on SoCs without
> > PortA. The A523 got a DT interrupt for its unimplemented PA bank to wor=
k
> > around that, the A733 would need the same, and on both PK is written
> > past the end of irq_array.
> >
> > Number the IRQ banks from the first one that has IRQs, map them to the
> > hardware with irq_bank_map on the A523 and A733, and drop the PA
> > interrupt from the binding and the A523 DT. The B288 (IRQ banks on PB,
> > PD, PF and PG) then needs no made-up interrupt.
> >
> > v5 RESEND:
> > - rebased on the pinctrl fixes branch (Andre), so 1/3 and 2/3 no longer
> >   carry the V861 context
> > - add Chen-Yu's ack on 3/3
>
> This v5 version applied for fixes!

BTW I queued patch 3/3 with the DTS fix as well, I suppose this is what
you want and means less trouble for anyone as well as long as there
are no conflicts.

Yours,
Linus Walleij
