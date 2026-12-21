Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797858614;
	b=v4dCmy1I0VmhUKx70Ach0yftro3hy/jCrbF3nK+bCoWk+ihfEIFszH6+Nh2GBKmj0seU
	 GwZwLgwlAJUSA7rk7jBjZ7gJyMFbyd+ehCP3I1JDWY5t/y/wojXpNKk6ZeX+gUqhZa3yT
	 uJl/85LYUko8eXR20LBl0sZZB0asKhC4KmvZuumTBziWOl3LlTaqXrqrm6Gq9xP46z4c2
	 c1jqf+joxovmk5wzQUuJT24sZzURnlE4eun0YYSwD+/fFR7iNLt0x+0I0dCv1oxe7l2qh
	 j8ZQnD8m5dieHJEEzfMkAuvNIw75S+f1U+QbJLWP+EhdE95sLDr8PRrg4I6CsaEsUUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Cw7mkq1Vb44y0+IhN773U3mMTvML/h0yVN3M0Q7H7uk=;
	b=jfOic+ZeMmZJHv2nAVHQeAbA78JqP2PPGX1FpyO93A+8DX7nZt3x6DCWUeAmEtnuKEVr
	 lN9ldiF/O45jCnQge6b3Mcb3VukdiRIsxtZr0kGDWgNQ9aBGr/R6LGLr5+5fgR6fMIRH/
	 JyKo1bL+RVnaidJuTWnV+I2Mt5bngIVRxoFr2C/WwEZwo3rElrdwJnfpuygHTU5sztqsF
	 gwzZNqYFdV1FohVZN01faGkCSwAeDsfvFTSy7nJp4bscoMWxCSwJixD8IgUFfSo5qU7Nj
	 /ctYK9yLx717iY3Ht56GwBrAhlgBblOGjl+b5DkeRFTiHNcVr3+UEy3Ji4AZtkKFa9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FA061+Vc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D319D606A688
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D319D606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FA061+Vc
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3bcc2169730so33424861fa.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:10:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797858612; cv=none;
        d=google.com; s=arc-20260327;
        b=iXGZqIvla3DicIFyU4w3nkC9Qom+JyuCLodNW4QkXU9qWEkhJLnoFe+XImNZoFNQxX
         a801sML7An5IcgKFozGP5+qYWhhfC5trIvZzQR2m/6R9NEUfuHzhjGx9fh4lCHEwxcjQ
         xDDn/9wdufxIRm83D0FXc5w53Z8erKqMhYRPx8hKsk4MBxfwf5Y2i4PwXbpuGGRcU0wl
         qibKlZDV/aest8bGQC73IRCXw4g76uQopqdw2N01vY6suPpv5eyDMNrSMY8d/wIclbhG
         Uj3b/CdN312VcI91/pfJc3VNUABULLGq3k16kiLi+aVskLJeB79b5XxZlo43U0Sqvnun
         idwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Cw7mkq1Vb44y0+IhN773U3mMTvML/h0yVN3M0Q7H7uk=;
        fh=PhfX50q23AAUdrSQBJRdZE5P5hG9/zBoUv6u3I2EHs4=;
        b=iykknYtzfacHQTrsRg9VAlvpHTsFXF1lo40UHnd6CYitnwts9nTa6Pob0ta1sb8znn
         eJfS6e1V7gMmTd86T+fTnQf7M52BeKB5ffLQyt8CfRW64rnyeeueMBhrl6hhTYVNO6a9
         t7w8bgt8QTotfCek2uOI5YFqE06/Hn0bpspYneLpVjenseFMDUDEXB9r0UsHVmG86yZk
         p0c/SwvqBKJTVi3Duk2UM8ti5SgW2HkzU5aT/RKBNQaN6tKCTiV9ql7Uck1/7I+07JGE
         i8kfbsjGAsSgK9gGKF7/Xx32eWYi4O6hqi52HBfhGMPCTxaU+jKQbIJhWOU+X75kNd+S
         d4NA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797858612; x=1798463412; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cw7mkq1Vb44y0+IhN773U3mMTvML/h0yVN3M0Q7H7uk=;
        b=FA061+Vc3LXxHbQjIa1LpSm8kmsD9J8LTdtfNvEwt/tBexKIqIDwYR+2Iy0YYAY0kQ
         tdFSaVuw4qpUVSDyFnYBpNOAMioHDhwIMQhC30UMjOm67roqp1kmbv3bBgqTHkI0Lh6h
         QePqJ/lYNhOwjUtS3bMFXxNFywe6CoIBZNT7DlLzFRgUxQRarPdB7mDx8BJ453+Ytza2
         SG1s7W0fVUs3pICTUiE3GBCjGzZSHhtrGDFYUQ5SxqzRHDdheZ3k+5Whc2wggZQfBdrE
         Znxsg0NyKmN9iLQ/3KCzzRhJyFtf/t7YOQR/umerIgM+Xiy7Wg4uXSwfSLZzrqcXLBtK
         JaqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858612; x=1798463412;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Cw7mkq1Vb44y0+IhN773U3mMTvML/h0yVN3M0Q7H7uk=;
        b=O+xREDE0PX0AidfKTJpw/SriIkoO+dFq6DIYgaToDoN6oeRGN/1DQMEVnUQxEVdKKQ
         ByeFMpYiSsExxcYGFCabvMcZmbiXzM3D/ttoXjhUzU8RPIYJ1SINdAccXm3kwCFAu1yv
         +anlIvrEepmYESxWowjRFhKEc4XgIBT7j/V3av2E9bk6MzuRl8ygniZMxW3eLDIvttIn
         B0z9obYg8rnMgRnYWR4oXkquQx3mZ3WF8n78Gc5KnFlrUoowIlgHJq0e2K8JoH6xuzzr
         bsgm+n64kcsbMMQ091ZASGf83X86JGfs2j97TcvlOhaSvul5IJeEMw55tPEApft725+H
         9FTg==
X-Forwarded-Encrypted: i=1; AL+hErFSJuveFxaaE2IQ4ngqrlQ6/y+jegH6kAdAWgYR3lEeuGS2Fk4VTNf8aBEq0gancW++YaPAl4HqN9kx@vger.kernel.org
X-Gm-Message-State: AB4q+uEx1xOcX6hkXHaxnbeSBf4SDYSNWG/b2OLacSE+SgJeaMeIS7jc
	NQwQs9ttHL0Z2KxvVc70NVAjbqBDwGeXliHN3MrvqmecWoIIlHktZcbsuJs+M/PB1PoTO7SfgOb
	x/JCH845N0VRhVEXWTsBHSBv9jkJeSSA=
X-Gm-Gg: AZFdTZdotLPMdesW/OT3neaCYS/LwLde6XlyJq4UrwtPQW/dWEpe2y/5hgMOXRoyS4p
	t7v9VA6MRD3A7z5MPDI8i8zOGp5fClLoT0/Typu+65sNsTwo9F5HxyJA5TceID+8fExZvLgcPF0
	Au+N3bhAATzEYdVAXowrgLoOcCRi22R3GTxrV4e0PfL+UQU/BQ0RC9u8XwJcKjIK9AJTcgOm080
	/KauWjVKsqIfiK8GDs2W/XPfx/zg20bV5MZ6QCO7iasbhRwirm6lBcph0GOxP4A0Fs1YDX32ZY3
	/W/BDbwTMQ2RgnDLJZxnT0rTCP7JihGur9JGbm9EB95yDsdiutI4/0a3lIsSat790kP3rH/oo0R
	1KW3LtASbtjgjUDRDYJERbcm7SGwE+ew4djn5L5OelkIft3af8w9MuVxIUZsAsLIpsM2N0e3IdS
	x8/Ns5RKdiYO0r0zQ8
X-Received: by 2002:a05:6512:1092:b0:5c3:9b39:cb4e with SMTP id
 2adb3069b0e04-5c580a3b490mr1467797e87.24.1797858611640; Mon, 21 Dec 2026
 05:10:11 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com> <20261221-fluffy-lilac-mantis-12720e-mkl@pengutronix.de>
In-Reply-To: <20261221-fluffy-lilac-mantis-12720e-mkl@pengutronix.de>
From: shun peng <pengshun2007@gmail.com>
Date: Mon, 21 Dec 2026 21:09:34 +0800
X-Gm-Features: Aa3M54ppuikHO6ofLafagLzQLx9SbJ_25ckVsZYNXOu2-q3VXj4np9rwJuxi9r4
Message-ID: <CAAYdFTd-u3nDQ6nTn7qD8T=NctZcJ0uSD7zHgDQYCWwua4XoDQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/3] Add CAN support for SpacemiT K3
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Peng Shun via B4 Relay <devnull+pengshun2007.gmail.com@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Vincent Mailhol <mailhol@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-can@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, Liu Changjie <liucj1228@outlook.com>, 
	Conor Dooley <conor.dooley@microchip.com>
Content-Type: text/plain; charset="UTF-8"

Hi Marc,

> When the CAN controller is not in loopback mode and connected to a bus,
> you should get first an error warning and then a error passive IRQ. What
> show the error counters when you start sending CAN frames?

Both error counters stayed at zero, and INT1 never triggered in my
previous test. However, I noticed that I hadn't configured pinctrl
to mux the CAN pins to the controller, so I muxed GPIO45 to
CAN0_RXD while leaving CAN0_TXD unmuxed and tried again.

Without an external CAN bus, I was able to trigger bit errors.
The TX error counter increased and INT1 fired.

> Maybe the busoff and error interrupts are wired to INT1.

You're right! I tested BOFF_MSK, ERR_MSK and TWRN_MSK individually.
Each triggered INT1, while INT0 remained quiet.

I then registered flexcan_irq() for INT1 as well. At 50 kbit/s,
I saw the TEC reach 96 and then 128, followed by bus-off. The
driver correctly reported all three state transitions. I also
reproduced them at 500 kbit/s.

I'm planning to add support for this two-IRQ layout in v3. Would
a new quirk similar to FLEXCAN_QUIRK_NR_IRQ_3 make sense here,
or would you prefer a different approach?

Thanks,
Peng Shun
