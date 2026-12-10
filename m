Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911844;
	b=SYrn0LE4Bvqs6t3zI+xYaX2xvzwERnz0VzDJoRTcTxiK4/fpxLoHFpxtEGPO80x4AF9n
	 7ZGND2E9QxUfMEFunJMmMaYH5Nnj4Otl2UxlrXHXWSGewdGLX5gfWce9xtc6FYCDWDo+b
	 efacNeP0SCPWVDoodlY0DN4DTv9PhRznZdWQzdMjguy8ueWxBKzzreQMRvxyFuE0WCGJe
	 a0eLmRS7xg5ScrwKUZaIL3Iw5ViKxArUiKTSEXv9LPuloV/9tCvCEIoyapI6Ej1ppsW3i
	 VAnuSguYcbuFRtJSN8+GPq7eHYqM0Dv8WDLdhot5lmKNnZfKZdpnJwDYvr30rvbFIBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911844;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1oBo6lGf1iIETLLWrDL/Iitu3n2qH0ogfmeJrQ4N8Zo=;
	b=JFybJSoQprB68O3tPzlUab2+gCc/6vdupvx3GTk5CcvANeNbccE/WBb8TaUbnNAKvFBM
	 ADqBhsA9WAT12MEPcMXLVj60mfXNAW2IFTQj3Sf1HUUL96zAawRTGVqRxGCxgqlY6YFvA
	 Y5CToBSU/F4QhXmx46agmll8qcEd7ovjbeq66eT5CqPFD8JkVtCjtJNKPszmgGQWoo4aH
	 OCN/bcFsMV0IaqtX4+nspC4/HbcKNqAX43EQk3JHdwaHI26Fy+PuU0olIPZZ97vdAv6PY
	 OiPUqyTbZPjBCidtIy6LMPKCAOSKwccQPbNM6LxrR8kQyF+ucTdwbmm8yDeA7T10oUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTqo7HIG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB9B606A329
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:10:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTqo7HIG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56B0F1F00A10
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:10:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911844;
	bh=1oBo6lGf1iIETLLWrDL/Iitu3n2qH0ogfmeJrQ4N8Zo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mTqo7HIGBt/YjA0NzDxGVk50XAYQ7Rmw5reDnq6zY4h8XYqmxvNIRC/plwNTUl+cr
	 ofouyi729mPVCGmetPQwziZEtUEApIWTwc4z9DvN70xI0Q/XVNcQ81b6c9Fnc7LkhS
	 9wI0ArfowLJgVx0sbf332rb8j4R49Ny3k7/O9fx4ArkPblN7blvfm5u+KVthQXBMib
	 NFKUPeKBIrFh6e/dWxlBozeJzheOoF7bGk01tuzl4y9/zUol2lqQgQ6m6lKPT5J9v1
	 I4neMRDdqu4lIXa0y8KvdMpDX7AYkqUaC1gzh5ZBLtE5akSg43E+1wTQ1aCknCeSY+
	 KPwQwnrMyTJJg==
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so2550832e87.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:10:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEF4JYIpbRF2p4/9JEeqzJwIhNsKAO5PihqYfCOm5BNPqYUs64gpPERsCswyXz4oZKW1HiHchwFmWeZ@vger.kernel.org
X-Gm-Message-State: AB4q+uGmq9qCvHJ78fCZLDgYhECQaDy+ppWJMYG41aqg1st6tBaisk6b
	ZexeesbYNggjMMuDLRYIIq5KS8pA282iGEucimcVrx8+dSPUyC5UR35u33UN3tndNnnBJU0BuDj
	0K73t07lXO+rftIQv/7B31XBird7Cj4o=
X-Received: by 2002:a05:6512:1103:b0:5c3:4a63:c4ac with SMTP id
 2adb3069b0e04-5c3b4bc6759mr1624976e87.21.1796911843163; Thu, 10 Dec 2026
 06:10:43 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-mt8196-pcie-pinctrl-v1-0-3ad964dca8a3@collabora.com> <20261203-mt8196-pcie-pinctrl-v1-2-3ad964dca8a3@collabora.com>
In-Reply-To: <20261203-mt8196-pcie-pinctrl-v1-2-3ad964dca8a3@collabora.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 15:10:30 +0100
X-Gmail-Original-Message-ID: <CAD++jLkQvBTeJW3RyJK1KhOMm7VriV3pg4LHqsh9Ptef+E6arg@mail.gmail.com>
X-Gm-Features: Aa3M54oX9x7krPdnMSDLI_cZQDZM879mEYw1Ix6l6EiptOp4S-weesZgfFOiIOo
Message-ID: <CAD++jLkQvBTeJW3RyJK1KhOMm7VriV3pg4LHqsh9Ptef+E6arg@mail.gmail.com>
Subject: Re: [PATCH 2/2] pinctrl: mediatek: mt8196: support PCIe functions for
 pins 169-171
To: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@kernel.org>, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 2:05=E2=80=AFPM Arnaud Ferraris
<arnaud.ferraris@collabora.com> wrote:

> GPIOs 169 to 171 can also be used for PCI-Express using function 6.
>
> Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>

This patch 2/2 applied to the pinctrl tree.

Yours,
Linus Walleij
