Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796075803;
	b=HobgOzn2fxNCV0a2TGFfM1i7X43B9nxsbCBrTHtLySK2k+292MTVjxampb4vprmJZPyI
	 d4k215qnOU1lmsZy87Ck5XX1Zb7jfpHpIuUm+r5lQhTw6uYRQFzZt9oJPBcFV/SNMtY6P
	 6DZzbcNaSonJavy1Q235sPYRv//ErblVzGddwYu3ZMsE+qjK6fbdar3lLnmf9kaR9dSqU
	 kgsAf4a9gT7XvIM9wBHrwwzYwvh7fdiqtCHpqMcHfpoObBoJVFtpqCeKkya1MLHuTKP44
	 bqkOjUSIfYyyNzfp+I0QoUtfPgFqmYED0MX9ZUYM7OHuNMr7L9g10zu7R/U1uitYNgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075803;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1IdK2/NqE9dHFLbXBQ7hy8KUCJ1kyPj6tzB4eMo7VIM=;
	b=qx+H39tnQR2wxXVlmy/lcNMBxjTMn/iuldbHH+e3dmwJy5W+AVPaLsmhMjXd7x7R4mPw
	 sfO50I6QhnMojcE/vByFhdDofFDI0ojocyMKuFJ8A27ncg000Hvq8YDppRbdEKi8saTmY
	 l9Ry5gWufNqD5EXBtVAEKP2ZeeXNPSA1McPV/uUtwDDsXNRrS0326uINHaaooZRVouoIn
	 4uwjdlHQA21e4f8YQ2mhA4cE1LggBgaCJz3V835Y3crTTn5oWmIZKp2vN+HcXtyWy5ioX
	 1PeZDfdgAnC3S7HAXaTUW1ArZh/LJrUpdSaWWg8rKLd/058xMbAnV3SF+xROuZhAbOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFYAiokh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF863606A320
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFYAiokh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D63D1F0089C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:56:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796075803;
	bh=1IdK2/NqE9dHFLbXBQ7hy8KUCJ1kyPj6tzB4eMo7VIM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cFYAiokh9Xi0ZPjvLnL1SuemkdDXl30MDrlcb1T7JqUkSr3Ol3V1lTuBmounhLb78
	 5V5KmWRRRrJ2adyMgnReA+6d4rQg8d+7wN9MnD/qZ4nOw5NKPNGJ8leUSFE/rN7eY6
	 mvsQ0ml/l2r7Th1vYp4kbnOdlmSq8PYUQy1NiqocTT9vHL0Uj376WkT51RVZXEuwvU
	 6nSyfmE4H6Hni5Z1kkJbQFU3i6nuOusU2lDvQ/PSk+iuY/7AdwrV78/gtXe2om2Cuh
	 txSAr6ER9f23DTnxWHgGToL0Zo3dRtJd9XcJVE83QF+xPM+UIQijEf/H0yc64VNa9C
	 11bD598UCZgtw==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3adf87fc0c6so95102051fa.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:56:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHujPAHU/n8+qFLGY27qfUUJTB8dTK6us4QmXij5q1+NVtDWunhmGVhwiUieILtixVeITkYUv4N6vRP@vger.kernel.org
X-Gm-Message-State: APuU4Z+OsS1UiUr2IaKnlZGPtMrkBEEIV3B4wCtEkLIUEm9FFz1Q2AeN
	8AvetkZZP4I7sI0zEZ1/elK2FInNjRk955is4IUk8CMuD8IY0jmKm+BshH9wUx7D8NttdMkh5ED
	Bq3Yf2FQMVCmvMmT/eo1hqWkaoOQW6Bk=
X-Received: by 2002:a05:6512:3988:b0:5c3:360f:2970 with SMTP id
 2adb3069b0e04-5c3360f2c71mr5206763e87.54.1796075802420; Mon, 30 Nov 2026
 13:56:42 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123142203.3860616-1-hjf3108@gmail.com> <20261123142203.3860616-2-hjf3108@gmail.com>
In-Reply-To: <20261123142203.3860616-2-hjf3108@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:56:29 +0100
X-Gmail-Original-Message-ID: <CAD++jLnGjXffxDd=ziBD4Rsg7+Ryg7KS=6BRoP_KdR=LSufrFQ@mail.gmail.com>
X-Gm-Features: Aa3M54rqdGuwmezEMooqIM3-hMawy3lRhAkaS6R0W5bN7e4nHd6IdWwU9R25KhY
Message-ID: <CAD++jLnGjXffxDd=ziBD4Rsg7+Ryg7KS=6BRoP_KdR=LSufrFQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: arm: cpus: Require cpu-release-addr on
 bca-smp secondaries
To: Ho Jie Feng <hjf3108@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, William Zhang <william.zhang@broadcom.com>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ho Jie,

On Mon, Nov 23, 2026 at 3:22=E2=80=AFPM Ho Jie Feng <hjf3108@gmail.com> wro=
te:

> diff --git a/Documentation/devicetree/bindings/arm/cpus.yaml b/Documentat=
ion/devicetree/bindings/arm/cpus.yaml
> index b83c7785f6..0b7dbc75ae 100644
> --- a/Documentation/devicetree/bindings/arm/cpus.yaml
> +++ b/Documentation/devicetree/bindings/arm/cpus.yaml
> @@ -492,15 +492,15 @@ allOf:
>            $ref: /schemas/types.yaml#/definitions/uint32
>            description:
>              Physical address of the 32-bit MMIO mailbox read by CFE afte=
r
> -            a wakeup interrupt. Required on CPU1, which CFE leaves in
> -            a holding pen. The kernel writes the ARM-state entry address
> +            a wakeup interrupt. Required on secondary CPUs, which CFE le=
aves
> +            in a holding pen. The kernel writes the ARM-state entry addr=
ess

It doesn't really use a holding pen I suspect, that is a Linux construct.

I think the CPUs are in WFI and woken up with an IPI.

>              before sending the interrupt. CPU0 is already running.
>        if:
>          properties:
>            reg:
>              items:
>                - items:
> -                  - const: 1
> +                  - minimum: 1

This is fine!

Yours,
Linus Walleij
