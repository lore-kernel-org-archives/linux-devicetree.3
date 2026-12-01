Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132053;
	b=lfZ+JNRrQqYe3KCva7FEYQ6a/hDAexPzW/DXsS1E0o6RkbKSQi0An7gglw8eFVnnVfSU
	 7N6MxC2oETOo9bZiXnzHWHzT/yXKnv64x8EC0y2DQa5DtYZJRUceEHR5SYVTCN8CZaZMk
	 AXnHWEfHXEcdTxUR1534JSYsbPOADlKffeWg9bnQcDwnyuyONn6E/U+HrBZmqwgy97Qez
	 Adx2EVDjj3bK3v0C5Rb1ToH8PhCA+U6v2wb9xVEq4rRSqJ+W/m6MMnabWTDOmeGUWdjl3
	 LD7UO26p++kB5u1yXqKii8lJcH0wg2lXJiUbfEpL1M+RmTsnhRZkPKKgcVpwrY/TiMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132053;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+DbCLtEoW+A7j3M21hwTqXypN4NJMF/mh+QGwipJK6g=;
	b=pjIwIjC7Jvb4/ijEDNmDm/8TKgX1SJm3cU9eUV95k2VscAJ7zp9RYn9C8dZWGHDFQNGL
	 9cJZaGkQJ/xeMAsLSWfAFCYgMQx75X8IzxDQlHjon9COd+7nPaclcUCxo554UIpw71yc2
	 jCm2JSHzpTKJz+W1RfLVOZzI2mR6GLTer78oZKIO5nB3d83/PHk02Rb50dx+iGQOJAeXr
	 bEvJKxUbFB4ZK7Imr/JH9LdH0o46BM9rf4VTeMeNylWdjnSosP387l7D33AOtLtCeGSVB
	 nYADYVAk8Fk0+M33UIQV45ZRtpKKM4LOwZq6g3NNB917ke93DOyqbPWOC5TlHRdRFBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lEfThlpY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B1E7606A33F
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 13:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lEfThlpY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEF711F00925
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 13:34:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796132052;
	bh=+DbCLtEoW+A7j3M21hwTqXypN4NJMF/mh+QGwipJK6g=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=lEfThlpYD6hz/QKIoTqQTzyxF1r0mfqN+i8PqlETvRfq7Y3Aw0GD+f8FY6Cn/0GJ0
	 ulBsXuhlMOwoJhywSN309b0Kg+vdpoRHQFDj54k/n57RBEO0EMpURS7RLozZuUh9mA
	 72Qur7sEGEKqhrkAReO7SVlskf3pn6RC8ghMIg5QwJ7TZqasjNL9pmlmgFwjJ6iIbA
	 NerxuAeAdybAyRirLzlZhswIAuYJ3RlM1ghXvNclN/Q3Qk8g1sjPgX0/TWetiiQ6zM
	 JQrD8L2MZzQWYUxCPL0egLPPAE1X68PiAsz8ZwaN7XbsTBCE6CVCofmPemgD8htcJ7
	 N8WKAb6xt483w==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3adf87fc0c6so101142561fa.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 05:34:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFT+rF/0yCMqmOZoFGfwwqdf7USka3MMIX347NxHFPEZEdWyqF56E2AqilX0Jk13m30pnyZpC569LOZ@vger.kernel.org
X-Gm-Message-State: APuU4Z8LArjM/0ImaMPVsqXVemof+tJFXTP5LFUkeT5jKDO4FYDFzxSe
	dY8e0S9GRpqBRcc21znBcRTsls93g55/2tuzlbAbyBjnl2XzHxNPuuZi5yr4af+vx0R03CcCRPU
	nIPk4srqyU2Po8iM+2I+5YEEdO0tD/zY=
X-Received: by 2002:a05:6512:1042:b0:5c1:4bd4:9913 with SMTP id
 2adb3069b0e04-5c1bc662a16mr12949274e87.5.1796132051618; Tue, 01 Dec 2026
 05:34:11 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-cs7542-syscon-v4-0-3337bb0d3b48@gmail.com> <20261125-cs7542-syscon-v4-5-3337bb0d3b48@gmail.com>
In-Reply-To: <20261125-cs7542-syscon-v4-5-3337bb0d3b48@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 14:33:59 +0100
X-Gmail-Original-Message-ID: <CAD++jL=Eb2dVZHJSSZmmzFnA1wZN5j2pC28AjgAff9gVmMJ=9A@mail.gmail.com>
X-Gm-Features: Aa3M54qSNaO0Tw65i8fEKiKC3wlWZmwtBldDWPHBeQJ_3bdPtdGK94FCzVxeIhY
Message-ID: <CAD++jL=Eb2dVZHJSSZmmzFnA1wZN5j2pC28AjgAff9gVmMJ=9A@mail.gmail.com>
Subject: Re: [PATCH v4 5/6] pinctrl: Add Cortina Systems CS7542 pin multiplexer
To: filipp.dunsky@gmail.com
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Fil,

On Wed, Nov 25, 2026 at 11:34=E2=80=AFAM Fil Dunsky via B4 Relay
<devnull+filipp.dunsky.gmail.com@kernel.org> wrote:

> From: Fil Dunsky <filipp.dunsky@gmail.com>
>
> Use the global syscon regmap for the five GPIO mux registers. Each
> bit selects GPIO when set and a peripheral signal when clear. Support
> GPIO on all 160 lines and the six UART pins exercised by the OpenWrt
> port. Do not guess mux settings for the other peripherals.
>
> Use masked regmap updates so independent pins and users of the shared
> block retain their settings. No register changes are made merely by
> probing; only a selected state or a GPIO request changes a pin.
> Register and initialize the controller before enabling its own hogs.
>
> AI assistance: Codex prepared this change from the existing OpenWrt port
> and GPL vendor sources.
>
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>

This looks good. I'm just waiting for DT bindings review
before queuing the two pinctrl patches.

If nothing happens for a week or two, poke me about
it and I might apply it as-is.

Yours,
Linus Walleij
