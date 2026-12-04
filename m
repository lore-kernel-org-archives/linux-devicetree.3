Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401131;
	b=Ox4V5dv/vpk2WxjwkQOD0hXO7GUSBtjMV04gtS0sisFlCHd0s90/OoqXbrhtYXyOP87V
	 InYyezDDVlC3CUr1qA43rsshbo94gXV1NIAAz75BtUHBJUCiHvP2+AEvrOybsQ0xphZdh
	 ClqJuyU0uF81QN7rVbb/xwNhCfolj7++M+rwRLIVT3lpYitu9Df1xxtsP3FQ2Fl6Uh7dz
	 x6MlBRD/3HuX2NcjsOkYClf6Z7PB1c7aw63baHQhMIuA1f8vBEdqm/C6ln99xZr6hYW7A
	 2+PDXj4hX2f0kJFATBKftsQUWirRfUT1qYTvZFUxx3KoTmkspTVysfiy6LZ/3qKTImg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401131;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=7rpDTKSvVQJ88ihQkXyHO1N4XsHrP7Hi5fsETjkPgrQ=;
	b=4FuBKRfbp0Jf17DWsvJFef8FJ3QYKpIjiSU8+qs0p/tQ7E6njhAOEUfIPZblW16CxDV+
	 Am02/BnFD0PgEM5RVBE4o0qz62BfKNibJVALInbP1Eiy94y9WGOn/8I9pzbGgxJgDT3eo
	 NI4i7HPbe/UMOoG3Z3K6/FVc3uUxityhf+vd0MtfVBtIHjmu+Sxet7rUHWFbtRE9y5GvA
	 ZTJ7LVe+lDsh8ICtzkQI2xx8EgKZYtidmr7szZoLObcjf4EG11t7kyadFcK2RP/EP8MaV
	 gUmYy92Nw9GTO4okxly/RMyeg38zbj5958t0c2267qNko6aP3wlzbrh6q7H0lcl2wlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PEOBOnqa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F06F606A338
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 16:18:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PEOBOnqa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 937F71F00933;
	Fri,  4 Dec 2026 16:18:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796401130;
	bh=7rpDTKSvVQJ88ihQkXyHO1N4XsHrP7Hi5fsETjkPgrQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PEOBOnqaIDXg5ycS1PdpMCqgAdmSvk5AmL7NwcRrAeM73W6VOfQkwPuv53Fwjpz4X
	 9AHxnYP9NbLgweaXEjegpZ3zULl/aSJpF6XZObJSv58JZZf9al6yZyFBlIB7JUvOx7
	 b/yEFkKyk1ky8qbwjmXaMOvCWN5NET+k+GBfWWw4neAC5jyFv21Q6heSW7j5JW58g+
	 dyoYlAk2u8yS9BE2J5psbi05mb/rHZZDZmtpvvI/sspKV6lINDaPXc1Io62m2vU2+C
	 iN9dVWpl97yFSe6qtn18xHv7Oh8tuE3cm9a0p3mQUE2CSwR1j+IOByjJNCsXvsXOip
	 8MxaNZnWajfsw==
Message-ID: <sashiko-outbox-250175@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 18/20] ARM: dts: ux500: Move the pin controller out
 of the simple bus
Reply-To: sashiko-reviews@lists.linux.dev
To: "Linus Walleij" <linusw@kernel.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204-ux500-dts-after-powerdomains-v2-18-989e676de581@kernel.org>
References: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
 <20261204-ux500-dts-after-powerdomains-v2-18-989e676de581@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 16:18:50 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ARM: dts: ux500: Fixes trailer points to wrong commit
  ee04139d916a
--

commit d02d321e2f04b6dff0d5dcb21c8f4a1a6415a6d4
Author: Linus Walleij <linusw@kernel.org>

> ARM: dts: ux500: Move the pin controller out of the simple bus
>
> The pin controller has no MMIO resource of its own: it references the
> GPIO banks and PRCMU. Move it to the root and move the board extensions
> with it, since simple-bus children must have an address. Label-based
> references continue to refer to the same pin configurations.
>
> Place the root pin controller after the SoC bus so the GPIO bank
> platform devices exist when its driver probes. Found with CHECK_DTBS=3D1.
>
> Fixes: ee04139d916a ("pinctrl/ARM: move GPIO and pinctrl deps to device t=
ree")
> Signed-off-by: Linus Walleij <linusw@kernel.org>

[Severity: Low]
Does the Fixes: tag point to the right commit?

Commit ee04139d916a ("pinctrl/ARM: move GPIO and pinctrl deps to device
tree") only added the pinctrl label and nomadik-gpio-chips property to an
already existing pinctrl node under soc.

The addressless node was originally placed under soc in 5910de9e2de4
("ARM: ux500: Enable probing of pinctrl through Device Tree"), and
02234ee9e4d7 ("ARM: dts: ux500: Add "simple-bus" compatible to soc node")
added the simple-bus compatible that requires children to have an address.

Should this instead cite:

  Fixes: 02234ee9e4d7 ("ARM: dts: ux500: Add "simple-bus" compatible to soc=
 node")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-ux500-dts-=
after-powerdomains-v2-0-989e676de581@kernel.org?part=3D18
