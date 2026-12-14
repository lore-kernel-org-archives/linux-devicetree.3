Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279972;
	b=pp9dP2kDXceTVu23aGa/6hMgUc536mmJ0T80P14xeUITDBo7Bs5ubMoOLaZxce2FnIR/
	 smbCcMdVdQG/oBGFVkWf8g+HYx1frfJcJNVNtaRRV96ec/hL6SGhYs7NUhuNXcjv8zr0A
	 0I+g+fM2DoVTq7oNzK63192l/WFdQ1YBXtekkeHemO+8QEjKJU6IasFqu3o1sA5ZussYK
	 h2/XqaFk35deSHDb11jYAfR32Fr1jIJcWbeO6745DyxlhOHa/+eD+ee5Jgzs3P+jFa2sG
	 nsmkvweW47bG6g7n63XYzkikQgCl/Qj8DBO53fgRg1lXp7efQYiUoNaYvOifuw71+pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279972;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C/Fk4aofYd1O4y9O0QbkMfo6RxoU08DSi6bDwsfhWRM=;
	b=UPo4kbKSggf0eOD1KW2yr1zEm6Ttlj0cfMD/WD5W8fLPotcjcx6TnCGsooEQ7Zuwveo+
	 pRVtfShN8x0z6LAU/VqMGDNEhqC5SDqi7Yam8THcddnInzjS7wbXYBGdzabReIU/rONkl
	 fnD+7ptgmvrs1TSWG/O8nR2JBhTlmNO4Ve0BWo/2KqffoM13g5b0sl9DnYwwGQlQViKJI
	 N4Km9GefagFlcNXDESsrplcgKBWFzf+CtjEqtrQ5zFEJgUPTnFdxUltf0SzX+NPWm8NF6
	 6xizV4bK4HZ88kGSPfcDS0rSexMWFvrCZP3ouTmln37bRAVepUnATcm4PtG2ws8l2Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J63CCt7U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FC6E606A326
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 20:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J63CCt7U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1C191F01570
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 20:26:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797279972;
	bh=C/Fk4aofYd1O4y9O0QbkMfo6RxoU08DSi6bDwsfhWRM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=J63CCt7UanJUevSppciie9huVK0tUDhAjiE78apfVQTF6NOiMkKWuePZp/tu2q/4L
	 5dGEw3rtzJbxvJhTWLoZEgpmBioDQ+dC9SPamJqNR1PDO8B9ese0EjJpy0i9G8VvD1
	 UlF2VutTGLdc7BwnwWbp4JErML2cFgqX4KrWQiglP35JMM0wUquFbaIXgsNWDh9TWa
	 GTsl6QT6Ju66+dknq689f8W41qsHeds1twKnDHtSyyIDjSZo0RNBX2tbZceWiDPO54
	 aji8lG92SbgPRBmnLQZAhqMg4UswoLYIf1xwD+DHb6VwLncfC9m9r1GmhOhejD1dIF
	 IW29IJ6dbXLHw==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c3b24a1eafso2696106e87.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:26:11 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFh9jrbEht/l18k3Bu7Tvvg/UscL6mzMJcUL1ydHu+dWiZBv3c4yEUUEp/BRprWDY5mWejG8+s9FL52@vger.kernel.org
X-Gm-Message-State: AB4q+uEUSxtaoleEUAdyHh6meoUP9slNjvZ4AAlRdfqHoYRICzm/DsmW
	48GLwQhQE/nnRUlY3bxR6rWC4e5hhhPhpJNAxBs6pabWI/L1ZFMa+yOYhV8+BIPQ0JyWDhgzB3c
	w4HGnS75XWoHt/P8BTSlwjASYGGwnXLI=
X-Received: by 2002:a05:6512:124a:b0:5c3:94a3:883c with SMTP id
 2adb3069b0e04-5c51836048bmr2052237e87.4.1797279970722; Mon, 14 Dec 2026
 12:26:10 -0800 (PST)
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
 <20261213173918.1574091-1-sashal@kernel.org>
In-Reply-To: <20261213173918.1574091-1-sashal@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 14 Dec 2026 21:25:58 +0100
X-Gmail-Original-Message-ID: <CAD++jLmFT6A6RybmaD-ogR4=3GfKQETrNRiYj3=ivYch45M+2w@mail.gmail.com>
X-Gm-Features: Aa3M54pL6mtZd5kbhpq1xxwhhSwt5JqGtflS5RvFM_qj55bRC36T-EsFWG5Y_rc
Message-ID: <CAD++jLmFT6A6RybmaD-ogR4=3GfKQETrNRiYj3=ivYch45M+2w@mail.gmail.com>
Subject: Re: [PATCH RESEND v5 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Sasha Levin <sashal@kernel.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>, Han Gao <gaohan@iscas.ac.cn>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Andre Przywara <andre.przywara@arm.com>, 
	"Alastair D'Silva" <alastair@d-silva.org>, Norman Herms <dockseed@proton.me>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Mark Brown <broonie@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev, 
	linux-next@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 6:39=E2=80=AFPM Sasha Levin <sashal@kernel.org> wro=
te:

> 88af039582e5 ("Merge branch 'devel' into for-next") resolves the
> conflict between this and 42d8300b7057 ("pinctrl: sunxi: allow a
> per-controller IRQ register base") in sunxi_irq_base_reg() like this:
>
>         return (pctl->desc->irq_reg_base ?: IRQ_REGS_OFFSET) +
>                 IRQ_REGS_OFFSET + hw_bank * IRQ_MEM_SIZE;
>
> That adds IRQ_REGS_OFFSET twice, so on everything but the A733 layout
> the IRQ registers end up 0x200 too high. It should be:
>
>         return (pctl->desc->irq_reg_base ?: IRQ_REGS_OFFSET) +
>                hw_bank * IRQ_MEM_SIZE;

Ooops, fixed it up.

Yours,
Linus Walleij
