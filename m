Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796071374;
	b=wsiN7KIazrWii0clGO+a11D2A5SZEPEAvQFabYa/dRo6gJjiEzu29KfIUnndhcpq5UMM
	 +2jFkszdzU8Fwhb2mx7d1hEy/j1obGHSYYPzs3svyBeyokkCT1owdUaWYc7SAYn/ch215
	 /+jdH4S37UNDONnwqWlg3yguzDQOdJZpyQF6KmQn0Q8fsywry8+mcLII2Kg7LUXyytPaG
	 noX0p7dIKdfSl2be3wW6Q6GAqwJWDR+XX/fi1cHJf2mJSiWB8wQXGnIpb+YQg9J6UjIgc
	 znM7oNm0lAjswc1iLXzVRVb7b1KgEjoKNlYySDo7jaxzOk2M0kWiHBkZRbc4i+llJPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796071374;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hM/N7OIzJy7W96t9t/k/UjxsnS+mGevYeMsTCou/8ss=;
	b=DrXUltQJSDaRfHYFjRlq1Sd/ZEKqPlR/Lt7omj7nZhRYiN6e1BwQlU3+2m/XJ3PHVeJw
	 KqRo9PHvy6FrcoTekuRmtQIGaCTm+lgduGSC/dF5vCwmTqe6ZiFCUeMAiHsPj5kyMngFT
	 DYNEHYwGsHXYEZrp1abtPS+BIddKjJx2idpyLKM6lxfsBTTkiExwpmWoaEWArs7YZDV6J
	 0jPyJg5lf0Nk6ZleIPidlJXom+OWpGtBgCW4EoWaXOTkehnJLE7MtzWMCOK9aGHsF5Ok9
	 U0MtNoVr1d5OzYd3V8ppQqGFbBqKlkrvytBURLgeKBTC8H9CgJ1YEEobknvV+fTDmYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hP4xxIj/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D06B606A31A
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 20:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hP4xxIj/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B1541F00896
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 20:42:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796071374;
	bh=hM/N7OIzJy7W96t9t/k/UjxsnS+mGevYeMsTCou/8ss=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=hP4xxIj/jXDIvCcOdAhtiW8aDwUO8u1LOgbIY1YUAGT4rNf8TzvwUKOCUTULgJ2pM
	 AXH+C6K+J1aBAGVw4fchryZfCQan059fPjNb/KWQlmXG+T8YkvhgH6mzO+mXWP2/oj
	 kL7vGV0F67u4SOHbgd8BcSr4KnjU/Xhtujk1j5c/Va06ER8Ag8X5WouFSV9AjDy/R7
	 Wxb2ZraKf7/4zTMJ9X2CIz+TNMKmx5uTMBSRfyPrdTet3aX2USNT4s+Gdgf34qEk8T
	 WwB98t40GtxQ5QVM6UN2C+W8yhkZ/MssRQKJMBl682v3IGYtd+DrWfwvD5UsAP1+xh
	 kONPQaSV1VPJQ==
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3ae0a5c1715so105243831fa.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:42:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGVzgWeSx08qQf6uGIzUrKw7EO98AJVAu2TBXEnIFPSqHzPg52GAyGDs+GREmNw3vcq/RyWd0F1wm86@vger.kernel.org
X-Gm-Message-State: APuU4Z/GT9Mgf9J5QvbwfiLrliBQzY2pYq6G8AFtQuvj/AZR+0jdH7hQ
	aDGXznhgmMjp/F8c8Ybx55MdPp/4yP6MHJJcUsoxzAHypzVGPxuNCOka/r4A2s7Wy6cXH8gol8V
	tgsNQrbtzQMIwEuewx55WSy6KaxcQMbg=
X-Received: by 2002:a05:6512:114c:b0:5c1:4bb3:afbc with SMTP id
 2adb3069b0e04-5c1b7c42d53mr9310510e87.26.1796071373067; Mon, 30 Nov 2026
 12:42:53 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118-pinctrl-mt6895-v2-0-0728c4eddcac@gmail.com>
In-Reply-To: <20261118-pinctrl-mt6895-v2-0-0728c4eddcac@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 21:42:37 +0100
X-Gmail-Original-Message-ID: <CAD++jL=XK=V2vVO=HN+TtAcyC+spXTsGFJWCAJ3o1D8x+OjBMA@mail.gmail.com>
X-Gm-Features: Aa3M54qfsERzy2BsijqfDhWihIu67gF80I12Gtc7imuF9axRXafVJE0WuWfO0Ys
Message-ID: <CAD++jL=XK=V2vVO=HN+TtAcyC+spXTsGFJWCAJ3o1D8x+OjBMA@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] pinctrl: mediatek: Add MT6895 support
To: Alexander Letuchiy <asalde.le1@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@kernel.org>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 18, 2026 at 5:17=E2=80=AFPM Alexander Letuchiy <asalde.le1@gmai=
l.com> wrote:

> This series adds the pin controller of the MediaTek Dimensity 8000/8100
> (MT6895) SoC: the binding and a driver on top of the common Paris code.
>
> The pinmux macro header and the pio node are part of v2
> of the MT6895 / Xiaomi Poco X4 GT initial support series [1].
>
> The tables come from the MediaTek driver in the Xiaomi kernel source
> release [2]. They were checked field by field against that driver and
> against register dumps from the device running the vendor kernel.
>
> Tested on a Xiaomi Poco X4 GT (xaga) on top of next-20261117: pinmux,
> pin configuration, GPIO and EINT.

Same story here as for MT8163: no review and the driver looks
OK so applied the patches so it gets rotation in linux-next.

If someone objects to the driver or has comments it can always
be dropped or augmented with additional patches in-tree.

Yours,
Linus Walleij
