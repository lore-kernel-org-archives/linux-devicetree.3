Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285527;
	b=DAsodhUXi4eLxo4CftAG3Z35CAdUw9BSxnja227V40P5Fl0/y5PPaYUoU+TkxkZCNKpU
	 pTpHpbMD9E067uw/4eu+/Qa36covu8QceSaJOt9uBVThbU0tIcJS44GEuguCvILU/iVLO
	 mdBHGizT7qpBBCi+XLiqJ2zuX/JIPQKigToyXLhFj27hkCNVTdBZ1WwZI1sVZ3350Zsk3
	 O5eCSqSCgfHr6V5Q6rg5hQdNzL7rCs0+aTtNYEz15FyHnp1MyGo+Ze5xd70ZE5vNXTOOJ
	 vZu/5I8hJ+JUltW2av2A7hB+ULFzSWSoI4WZECkkBqx3ZFTHjEBrOh7AiDPcfJqPXwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285527;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MejG8IlGFBqV548pRRO9i/ObdmEGXA6og/Eey/Pv+3A=;
	b=tjWSc8ZoLNThq2g4PVB4jDu+uEUUA/6kqKMi6njR8K/XCnCRP3rI6/mzsgz4DAVwdNzB
	 nv/DbnPaJnTTUTZhEoMS5iHGhUINlcO0DvwpMy1t0xxRQFYgTuM0t3rPk0PTa5M4Ho8Ou
	 7vIWWLhBC7bNUiLsOaNxdWlW5Bo0RAwAwxRy03BLvajB/7s69rHiEOOl82ILCw7dzp017
	 +N3Jht4oop21nwKI5l+cQtOWyqc0ltHxqlg2KcJ8u1Yfv138x26qprLc8RvOSlsS8I4Bc
	 H79jhWXw7/EzdYXFX7Phq2+7CRXRV0FjgEik/7o5Ax7x4/jLevPDRxAcifzMn+hKGHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WzCzH1f5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40C53606A32D
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 08:12:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WzCzH1f5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF0061F00899
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 08:12:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796285526;
	bh=MejG8IlGFBqV548pRRO9i/ObdmEGXA6og/Eey/Pv+3A=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WzCzH1f5YtLkfFgUzzPrd44+o7k0PTvvy/aQRnbFoAk0R/y9XWo263hXp4f6p5c7W
	 mU2aGhpe4fmRR5UF979Fc+6qhCdFBCvi5LazDMcCv9bBK0OqIfs1kPeyxvYQ74WHkL
	 2ch3+/rhySXI3UotICMxrI4GGGhTLCHQRnCaO18C0O/28bPdtb3xs1r/CuVfX/KjAN
	 C0Yy8sPtnmd93yW58uGWabB4iPOl6/yv4v4ygYniVM2SE0J2vFKhFq6q//lERfEodu
	 ycz413edcSHSA7OxFawVrXc6T/Yorg43NxEKxmwGvXdM5OdK/fdOG7LjlvWD6XFtrJ
	 FHAEOflxH0/TQ==
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3ae417eb235so121032411fa.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 00:12:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEIAjXv/cxNJykpRLMgO1iECQLzLMQM4W2Zl32eMl5vzUIVdjr+x3SW95kt9tB13MgLkfwcCRfJsW0B@vger.kernel.org
X-Gm-Message-State: APuU4Z/jyg5b5O4GZMbP74M+GIgkH6JaE0FQ/393g4BVYttfx/QRxI48
	AUvskjGNpjRTqYZyxeaejcAO8HfY3g7+yWLiTzohZc0DsfqVHFKgzh9oZV97GnI7hj3Y2ZygoEA
	39ip67p7iMQ955x+zbmqWRP2HrkjFQjI=
X-Received: by 2002:a05:651c:43da:20b0:3af:9509:b62b with SMTP id
 38308e7fff4ca-3af9509b65fmr61511791fa.20.1796285525599; Thu, 03 Dec 2026
 00:12:05 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125060741.14033-1-zhiqizhangg@gmail.com>
In-Reply-To: <20261125060741.14033-1-zhiqizhangg@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 3 Dec 2026 09:11:52 +0100
X-Gmail-Original-Message-ID: <CAD++jLm6Gf9kvO8PiW+LwURv=3EUiMYE6oJFwz1S-q3Ywoz9ng@mail.gmail.com>
X-Gm-Features: Aa3M54qvtVbBjQ1uMZHrzU4TvEiLwhi59HpaLJvHg6mz_5XcKOZH63F45DSBO3Y
Message-ID: <CAD++jLm6Gf9kvO8PiW+LwURv=3EUiMYE6oJFwz1S-q3Ywoz9ng@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: starfive: jh7100: Reject malformed pin properties
To: Zhiqi Zhang <zhiqizhangg@gmail.com>, 
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>
Cc: Emil Renner Berthing <kernel@esmil.dk>, Hal Feng <hal.feng@starfivetech.com>, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 7:07=E2=80=AFAM Zhiqi Zhang <zhiqizhangg@gmail.com>=
 wrote:

> The JH7100 binding allows each pin group to specify either "pinmux" or
> "pins", but not both. starfive_dt_node_to_map() uses
> of_property_count_u32_elems() to decide which property is present, so a
> negative parser error is handled the same way as an absent property.
>
> A group that contains a malformed "pinmux" property and a valid "pins"
> property is therefore accepted as a "pins" group. Similarly, a malformed
> "pins" property can be ignored when a valid "pinmux" property is present.
> Both cases silently accept a device tree node that the binding rejects.
>
> Check property presence separately from array length. Reject groups that
> specify both or neither property, and require the selected property's u32
> array to contain at least one element before sizing and filling the maps.
>
> I found this issue. OpenAI Codex helped draft the fix, and I reviewed the
> result.
>
> Fixes: ec648f6b7686 ("pinctrl: starfive: Add pinctrl driver for StarFive =
SoCs")
> Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>

What I want to know is if such a malformed pinmux property and pins
present condition passes the device tree schema validation for this
driver?

I guess we should check for this kind of stuff to some extent but it can
become overzealous and bloat the kernel with runtime checks of
device trees that wouldn't pass validation in the first place, and the
boot chain should protect against attackers inserting invalid device
trees so it's not really an attack vector.

> -               if (npinmux > 0)
> +               if (has_pinmux) {
> +                       npins =3D of_property_count_u32_elems(child, "pin=
mux");
> +                       if (npins < 1)
> +                               return npins ?: -EINVAL;
> +
>                         nmaps +=3D 2;
> -               else
> +               } else {
> +                       npins =3D of_property_count_u32_elems(child, "pin=
s");
> +                       if (npins < 1)
> +                               return npins ?: -EINVAL;
> +
(...)
> +               } else {
> +                       npins =3D of_property_count_u32_elems(child, "pin=
s");
> +                       if (npins < 1) {
> +                               ret =3D npins ?: -EINVAL;
> +                               goto free_map;
> +                       }

Three copies of very similar code?

Create a static helper function to check the property count.

Yours,
Linus Walleij
