Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280133;
	b=dkIfg8acIki9jycjJaZ2cj3Om3tIj+Dd+Y0ZdfmCf7dWsarmHx65r0ixD+ui6ULs/Jmn
	 3OQ1zLarCPGtQxS///vEuh0l67NbB2KaeHTJOBcJ/x+oezX6D9w4/Tg62EB3j/b2lkl+r
	 3k0DDD9YwVuFK8oRyOmw5kQ4BDVhCt7YJbGKC71aiQBxceb5rFD0cuBHp6WPeOX8aDahn
	 E5AkgcjpgGLVhaZzeffj4PXqaBcaGIiROXlPH9Z6abeiwck9bD3J4DxTkOc1RiIuwlWNe
	 0Z/0d8g84km9gC+lTkSr/NdQz3oVX6LxwfVdEOEkKE2PYkIscddUDbxo4x2Cfv6jsgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280133;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=p5C2AUbJEFHPig4kZEX+V45zCRD1QYyBPxcGkH9v0i4=;
	b=hqI3zdyFaS1r3zq04eUsK0yE+H1DtwZ/XDVkJAVH0CffJz/PuH5Zyyqgpm7aQ9Z1FuK3
	 ncCrLJARtPMoXqBcAI/xFlBNIOAnNVgO7KnTO+ffshZKsNUgc9u3I5vGR8dtZR6buAkUU
	 TUQKlkb7P0T5CDCsnN+MyJC3C5XYuMH/myap/Zo5gkKe4IDJ0yboUqmleM/tBYuyHRwUh
	 KrRS+vmjzOS1xVkzIIhUTYQtmzhs0DRgR6jrBIgZoQ2KWxDn6yW2Y1D6emfR+KfDXYn3r
	 sZYWcglEk0dVRj/fXJfzIC/McMFjAjENz3rf0Ihsisr3d9+/+erCZ0GolUxjTiSJFOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ioEN4nb2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09D2D606A686
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 20:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ioEN4nb2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 938851F00936
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 20:28:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280132;
	bh=p5C2AUbJEFHPig4kZEX+V45zCRD1QYyBPxcGkH9v0i4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ioEN4nb2Qy+roOs8XeRTPEhnbjwMzFFXs+P38w5YI/y8FabGAL7hm46ji8x6l/tm+
	 ZhssV9YzNpmGJjSHz6zmih76PvRQhLmxWcA9pXeD6R0x7pzyZuSXlYgG+g8VREKfNc
	 EkSFpJrtuuEPrL4soFhgnoGuZi3xgcS7RUbzQUez6Qntwppp7WRbjvI+iM5Wka9Sq9
	 npzGyBfTvSnVTJZqZ5J5yKgsLRW1sBlnupm7IJXDqDz9PyxG+YIFO0DfcTDvIC1j22
	 l/bp7U+6GnxWMZ7kTMNX3osbaVzd8VPVAF7367uSfC3WRE8lI/XTJPDMCJjA26/qJa
	 CJoH9cTeMK56Q==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c37939f91fso423375e87.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:28:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHyF4OqJ6KAjgLZeGYMlocQz3S7hFc08te5OZkhgLvVVgPKNe6OM0CJFeBLYAJZzuJ0+5XeNUc4cEWa@vger.kernel.org
X-Gm-Message-State: AB4q+uGi+X6lAORLJHavC/Ouyh21q/NLZCzUssv92oBmG9Fi6zYeGZnB
	76gCmqjfVfUJ4bxEIHM9u5coDD+VL0bk8NoaET5/hHw17DgkRCfolY2tQVc2/vJQZrWhusYP0Gt
	76ZRj7/NQJuQ0EF1xmLX5RXakTOnYmCU=
X-Received: by 2002:a05:6512:407:b0:5c1:4ef6:ac11 with SMTP id
 2adb3069b0e04-5c53ef3d774mr28766e87.42.1797280131421; Mon, 14 Dec 2026
 12:28:51 -0800 (PST)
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
 <20261213173918.1574091-1-sashal@kernel.org> <20261213202551.3974476-1-sashal@kernel.org>
In-Reply-To: <20261213202551.3974476-1-sashal@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 14 Dec 2026 21:28:37 +0100
X-Gmail-Original-Message-ID: <CAD++jLnQqLZ9XFoYGCq=cDpJpFWZjFW0Yczs2zixvT_cZObZAw@mail.gmail.com>
X-Gm-Features: Aa3M54roSot1c9yoCM64_SgOxeO1z3Od27FJxnWeSQZiKhyIOEmCveoeJ5T5Lco
Message-ID: <CAD++jLnQqLZ9XFoYGCq=cDpJpFWZjFW0Yczs2zixvT_cZObZAw@mail.gmail.com>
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

On Sun, Dec 13, 2026 at 9:25=E2=80=AFPM Sasha Levin <sashal@kernel.org> wro=
te:


> One more thing in that merge: allwinner,sun55i-a523-pinctrl.yaml still
> has the conflict markers in it. Under input-debounce:

I did a classic: resolved the first conflict and forgot to check if
there were more of them.

Fixed it up now.

Yours,
Linus Walleij
