Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665717;
	b=esPCzQQxku/FBIk1pjBOQOZ+ZWzARlcXH7jvHxXt1dZuJfDPVuoVV778HCSycSti2QQi
	 ttRGjHTqxVd7Rz5/v5TSkN3M5XMHXXOt2xn8xhsX6Jl79+mWNKpuTREhxyBp3tDzNl+z7
	 96rVwy9c3tadSLCyxw4olxeYRwiPmhwr0fwp88Y4s+4Ys+5LbJjPmyfne3FR4kM0QuhdM
	 n3g2saTALpNFPSOrIasE2NMs9IrkTNS4ulKVCdMj2x9b1QDhTGfMoNtqFTQ+ma6PM2Pss
	 RFrcERRfHYKe0htenbBMJMwPG8ge5b07/t6ew8uMRnRYlBbBDnBePZUEPg4IZcQ+33A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665717;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9/7+n2rDHkLXIQNas5fx0jIeBN+qiUtU5DO0falv8CU=;
	b=ux09NwUEwLH7Z7FMT4G91l2p3Q62Kl1DL6qO/8Ta3DUPk0dhZQoipL3YC6SG3od96AgU
	 xcIqbr+jGn7IxySUSSn+xdbrfnoVLks3IbCbAelryPxCPE8WCHM4PI6jdQyaa4jOvNVoY
	 ghYlxuBldLteaPAtoVWg7GUUktRvZTUZszwE71j63sc//rd8AGpHwsSVEYs0hVaebUITO
	 qY9HnCNh72zAJn46oNUbzyAeB2Zoe40qo0s+uUpsaKwyluWkTW12Rs4WlCrYydk8KmYMD
	 MHJ9ZdS/V+ieUNAUrHkBYoj2ENc2jgAW15mN8PYKJGqU2GIM6Jb1+Dw4CAGj7dthw7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJ7SJaD5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12DA2606A32D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 17:48:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJ7SJaD5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C22A81F00A14
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 17:48:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665716;
	bh=9/7+n2rDHkLXIQNas5fx0jIeBN+qiUtU5DO0falv8CU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OJ7SJaD5EC3myAfl2INCxe1+6X/FO4h0UzKcdvqmtWwsFbRvV+Fljo8/7wx/SHNIF
	 yWjmJOa3d47a/45bkndIwNIw61M6k1tFL8eiyln+8HfDgTaiB0VVA4sSMgvF+6YF69
	 mc8uDFbZXyLuEaLLxqDTOHM5SHVrdqc87oKpzdbjceZ/uOTX/07RtcCphYYDLfCkbZ
	 jbAZWo676ynKE5f+UxuTD0LLFcKmCLpmN6dthZL4seoQbNcqas2jZ+GwBEyHDBH16l
	 5vshsw80oMTTOkB7V94tFmT0tA6SoET2s0K2Wj/isnFHNw1GywmCm7gfVQwzZ2DyYb
	 B0bdJaFzpKpuw==
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso4340480a12.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 09:48:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF4jLvbrSqbwJ74iJhEqLwHCrKXDKAwfU9Hh0ZGf4AcbFPaBXbi3FZqldHAC3LTaQ2C3TIsJ77xDVDU@vger.kernel.org
X-Gm-Message-State: AB4q+uHS1odmzexEP+lP9bv8NMF9iCpKhWE3QpLZm7tLezJAc4Niv2f0
	RxMbn/GIpbDYlPnBoVcl2YrwlehvWGG3XVmedCs1MzuH1pmvV9G13KpxzNQENK1QoeOFdTwRpl1
	HcJS8sGasDTfU7C18/YVA3YodXXr9yA==
X-Received: by 2002:a05:6402:4593:b0:6ba:a79a:348 with SMTP id
 4fb4d7f45d1cf-6bcc213f1bemr5938573a12.28.1796665715288; Mon, 07 Dec 2026
 09:48:35 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261121-t8122-smc-dt-v1-0-898f3f5d6228@gmail.com> <179633215469.35928.14067100508861678749.b4-ty@b4>
In-Reply-To: <179633215469.35928.14067100508861678749.b4-ty@b4>
From: Rob Herring <robh@kernel.org>
Date: Mon, 7 Dec 2026 11:48:24 -0600
X-Gmail-Original-Message-ID: <CAL_Jsq+P0bvckEWCTXbKmPw4gokOJQHm_OG0wiLzTGS_ChC8vA@mail.gmail.com>
X-Gm-Features: Aa3M54pWV1tiC2UEo3wc_JtxQ6Wzc6xlWk95bpQUXP5FET0abpI3DNzOM1eQz0E
Message-ID: <CAL_Jsq+P0bvckEWCTXbKmPw4gokOJQHm_OG0wiLzTGS_ChC8vA@mail.gmail.com>
Subject: Re: (subset) [PATCH 0/4] arm64: dts: apple: t8122: Add SMC and NUB
 SPMI device tree nodes
To: Sven Peter <sven@kernel.org>
Cc: Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>, Stephen Boyd <sboyd@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Sasha Finkelstein <k@chaosmail.tech>, Lee Jones <lee@kernel.org>, 
	Michael Reeves <michael.reeves077@gmail.com>, asahi@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 3:10=E2=80=AFPM Sven Peter <sven@kernel.org> wrote:
>
> On Sat, 21 Nov 2026 08:34:14 +0000, Michael Reeves wrote:
> > This series adds the System Management Controller and its NUB SPMI
> > bindings and device tree nodes for the Apple M3 (T8122) SoC.
> >
> > The SMC node includes its ASC mailbox, GPIO, hwmon, reboot, and RTC
> > child nodes.
> >
> > It is based off apple-soc/dt-7.5.
> >
> > [...]
>
> Applied to git@github.com:AsahiLinux/linux.git (apple-soc/dt-7.5), thanks=
!
>
> [3/4] arm64: dts: apple: t8122: Add NUB SPMI controller and PMIC
>       https://github.com/AsahiLinux/linux/commit/ab8224429ddd
> [4/4] arm64: dts: apple: t8122: Add SMC and its mailbox
>       https://github.com/AsahiLinux/linux/commit/ffbcfb46cc0e

Are you going to pick up the SPMI binding change too? Now getting
warnings in next.

Rob
