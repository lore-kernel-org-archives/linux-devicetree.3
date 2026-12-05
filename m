Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796504947;
	b=U15U8TqhLEjK1ve4QuvAFVhTVAxzt0STufaONYosWP7OmU3zoIURnRb4T9N17EVZpS0A
	 q8W5QfLl1gJ83x823OUPjPy4yMCXb/lKJapwUHbJWWlCPLspLlzHtUL4TuGXt/FjLT1Jb
	 T2t1DPOCoy+sUpu1BJRewuwpUITY10kVNl9ulAfXSULrWfVajaWmU/68SeIYlvJ3FlXPM
	 yzCLaHPD7E/lzZVkQp37ZImi3LoBK0Y0WIZJiIq/hcYAQgU+gWFBVZGpo07EPrjjA0+K+
	 aLCDQpkTCuXLZvW3SW4DJ1oYE+in5HIQ0j222VNN1WQgRLFG39kpyk62UVH8mjl2mCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796504947;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=a81723tGjt9h4sZsSggZKd4iMdfu2pIZoTTkXI1GwyA=;
	b=A/eyONnvjdreaWoDd9Z0V71/72dsy/J4OQVqqxZPBRicpVz4ALNHlnUZyyosZUU8NLqG
	 uM3eTNHWG6281+tXxtq8EoMBdDSW3NtQYeyMSwdZD/WthD6/8dnKFLA4rtvQycc/m6QCb
	 dSI4FPmnYYl3tHWXfFXQSlAQFHeiBSZBULS4+yJg3wTtE0yV8tKgRtnZg26QlgCdbAMdz
	 IrM1I7PvWgHwJMk3XjBhzMIoKmRGqnUCKSH4Kw1JGPugJGQKOFuvoO/eQuNAE+Da+EqQ3
	 /fzMiQcwg+0yer3Ohthk0EvOjvJ0ARhiN35stLmcMLZ86n1vKJfjsppk/lkMoo2/TMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bmbucx7f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CEEC606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 21:09:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bmbucx7f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 862D41F0092B
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 21:09:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796504946;
	bh=a81723tGjt9h4sZsSggZKd4iMdfu2pIZoTTkXI1GwyA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Bmbucx7fUDUd4S9ZU77lz8/kY83L2S+n3InkPl051lOIzClKt5mt/Ss12Rt+mkzoK
	 wyCA4VCPK6z4fbfQ6lvrBPxXdR+cefp6KWkThD+cASfRfUruK+hCLmzn+tuI4Et2U+
	 6kF4cvhOzPmUlIrPgKqD9Jt2tAc3TFj45NZQ3idOy4Sr5X5XCUxFAJr8HRahbymzqN
	 NTQ+y9KXT5NhaWtMNZlrDsaDoGfl1ySzBx6sUfgnWCsZ+LnCihK6ed/hcDMMDn+XWI
	 1QZgIyfiE4bbF0FxahfMi4C2QY9h9Z61DLHpk+pCS3fEznC0AlEQr+t0Gei4UvUr+k
	 GN/gKsj87HAtg==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c14f3dab0cso1592456e87.1
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 13:09:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEWPoJbE3yx37pbRhjQjuVRMd4+2IJ9T2BhgfKu3dPVNUC1ggQdQHvEV1nloHdX63/xra9aeBt8lDj8@vger.kernel.org
X-Gm-Message-State: AB4q+uHAfFb1Jvm6UbbHMwOBxmONdOd9ismgUmU+72PMf5ZJUgozPjCx
	rdRGArAZaNnCPWUa79D/xa5kLOV8E4g9U1CSqGXrB+Yd/N/p1D49cKgIAcCc6G31KUT8FOkYfjx
	jW6x8VBDwU8jPsIkDX+TRrB7qH8G63+c=
X-Received: by 2002:ac2:51cd:0:b0:5c1:6071:76f3 with SMTP id
 2adb3069b0e04-5c38618a440mr1372250e87.34.1796504945382; Sat, 05 Dec 2026
 13:09:05 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205080738.1477219-1-hjf3108@gmail.com>
In-Reply-To: <20261205080738.1477219-1-hjf3108@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 22:08:53 +0100
X-Gmail-Original-Message-ID: <CAD++jLnNGFifafBPW8mGZurxDJu1jyiYac3EXQXrD89_KC7bgg@mail.gmail.com>
X-Gm-Features: Aa3M54oovYMYYlqG34OQ48m2J5qcWWIC1CIXp6vtyV2ytzEmfUH5H4WoaD2zfKc
Message-ID: <CAD++jLnNGFifafBPW8mGZurxDJu1jyiYac3EXQXrD89_KC7bgg@mail.gmail.com>
Subject: Re: [PATCH v2] dt-bindings: arm: cpus: Require cpu-release-addr on
 bca-smp secondaries
To: Ho Jie Feng <hjf3108@gmail.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	bcm-kernel-feedback-list@broadcom.com, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 9:07=E2=80=AFAM Ho Jie Feng <hjf3108@gmail.com> wrot=
e:

> On BCMBCA SoCs with more than two cores, CFE parks all secondary CPUs
> on the same mailbox. Extend the brcm,bca-smp schema requirement so
> cpu-release-addr is required on all secondary CPUs, not just CPU1.
>
> CFE leaves the secondary CPUs in WFI, not in a holding pen. Correct the
> property description to match.
>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
