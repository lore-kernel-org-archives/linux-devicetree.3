Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907146;
	b=AhgvJZd+5ZmxxjThqHMgwp930efdmkrtHndOgNfP4bQKHmIWAoL6XsaHTyJL7EW8fGtT
	 cO0PzDt7o34tSMlDkj5vzz+g6fsNru468IdCHtMB0gJHXN1iujSeHP0qqYBHN/HfiX16T
	 CzKZZNMk+hVkcaL+wUJyTNBtd2yLGkdsFW4AR/BcQV6FDPTIBS0LlsHSLR4Pw5AdJpshZ
	 QCulLEgrWnn2Mz84GsWBIhxj+CRzttkwiolE2iv5HwGLoKFcfnrud+kfUDI0vVgVLTogL
	 vx4i5ufEUEp3WKFIeXGEFwSjoBOF9EeQLQPtfv7N4UlXrxetQTQtqEmxyxBkzH+ld4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907146;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ojr5eOEDDoPdhdAqRj+MymgdgxsbV6dQAt+PusuAEjM=;
	b=hN1XfwdTPNvl5bjEz9tM+b8f1qLkhZn9dPt/7eci3Cgly269QLxSPsWynefcvRRtEl0P
	 d/CiX3i91vSA6PkdIs5WTL36OOwehzyi3Klsm9TxCYdKuXHvjO1+LNibTTbYBs3z0wIW3
	 IhXYmZnQFK9elPxo45FMINAECioYTdyaNqISX90+as+uy2iSXA6qI+1SaMyI0RtGCxwLk
	 C8w03gRa/RNwz85VNms7aihTsM8Hpgjt8ZqDjjlMI7INYOVCH34eTYJYkc4viOU18gfYa
	 nzQPZ495zH4uawvIJIKNOV4uyk0dDpiabIOSpP0NXHaZBbGN/4kyvyXedWC4/ZTu2Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VbOa4L7H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A09CB606A327
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 12:52:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VbOa4L7H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E56E1F00A1F
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 12:52:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796907146;
	bh=Ojr5eOEDDoPdhdAqRj+MymgdgxsbV6dQAt+PusuAEjM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=VbOa4L7Hxh/ebMqUxqZlo79hqSGiucfCTocOL7znCYt3SqEUH8PMe5YjMNUZ/aMfO
	 ug59v/zfC87ZuL3Mjm9EJ+bYRami7qEq8KanBghAX0mMkOPLSsQi7lXNT/sFUcZson
	 pJ6w/4rNac75J5wnBjyFdCqZhGxVHQ70Lu9M0GTZo4byF3iS80bG7DQcRaTv9OMI8k
	 beJwrOdX6PATJdvcc6IwBRustJN+C4zDEmE+z7t76g//PXNAGkiuAVZwcMvazWh2Wh
	 2HDqL/OKtRNrK4GQYs3M7SDI7OVGDcizvYbvjU82E0C4opPI/I0wWxyLBOoc6RQVPr
	 aeDYotvlb5v8w==
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c39bb7bfc0so416425e87.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 04:52:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGGsibDJSKV3yo7YDg8sonw+ecsdm7OpKUS3W0oXw0jfaOKknbuH5otUe/zNeKjnoS+g6bUPYp1zaxc@vger.kernel.org
X-Gm-Message-State: AB4q+uECB7sjT6e1r89t88KvDbY/uM/t9rJI4QZWO3Pyj2ZDgQp6m53U
	nDlAoBoCsaK4w7bw6gaYPEsXmoAPaO9Yb9Ewptl5v9q8gv5W0Odt/W1OxJHKFianPr2fR+CRuJA
	lQ9bLCtRHnY94hvPdJzCu7sHlvGzgWv0=
X-Received: by 2002:a05:6512:128b:b0:5c1:ae60:9b12 with SMTP id
 2adb3069b0e04-5c3b4c1a6e0mr1547179e87.60.1796907145332; Thu, 10 Dec 2026
 04:52:25 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204140732.31223-1-jszhang@kernel.org> <20261204140732.31223-5-jszhang@kernel.org>
In-Reply-To: <20261204140732.31223-5-jszhang@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 13:52:12 +0100
X-Gmail-Original-Message-ID: <CAD++jLkrXpjaL74bkG+JhnY29O7=Gy=BhmhLXsms_O4z3M62Mw@mail.gmail.com>
X-Gm-Features: Aa3M54rxu477uVeVoyalwh2ihgvOQFPlEcsY_PmAT1gv3ZfBpT0L99vD-IDykDU
Message-ID: <CAD++jLkrXpjaL74bkG+JhnY29O7=Gy=BhmhLXsms_O4z3M62Mw@mail.gmail.com>
Subject: Re: [PATCH v4 04/13] pinctrl: berlin: add optional pinconf support
To: Jisheng Zhang <jszhang@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Lee Jones <lee@kernel.org>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, mfd@lists.linux.dev, 
	Richard GENOUD <richard.genoud@posteo.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jisheng,

thanks for your patch!

On Fri, Dec 4, 2026 at 3:28=E2=80=AFPM Jisheng Zhang <jszhang@kernel.org> w=
rote:

> Add pin configuration support for newer Synaptics SoCs.
>
> Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
(...)

Look into Sashiko's comments on this patch especially the
 [Medium] ones. They look relevant.

Yours,
Linus Walleij
