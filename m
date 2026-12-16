Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416101;
	b=dTKP4eYoTkTPz2jOns1H3qk/QfNphs0seAPzW4L9xp3NyUWLtxRDZ2gZfCoxLPcvY4Wp
	 9oymAmEVQkzhjHNGgOaHEZowiO0kqPqqqkDEIEDUgQCIukgHYDUA35i7u8sWj13infxJX
	 VNxJapHl5dzB7l2k9SQtm9/LAVfJqXAY6rDRp3pqPg2PHcv3Yzm+CsaY12/su3apPYSem
	 +iWIsguXh7AvbsMUlgl9DvMtVv2UwnWTjgBHFK5oGgB+TKVVzhZd8vfcIMFfcIJv7Wjzq
	 umJ7ybzsmQHh5GOZPmOg51FccNuTB4CezM+7BfZ/TFlYhYmRH3PFIbOnQOceSrnyapg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416101;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mbdD67nBmO5nq48mCh1ySTxFXhpJoZF9Zl1YSmo1/F4=;
	b=eULhrpImfHxqcHmw2oKaOG4maGqPZVAXE1gdzKkU6p9H6hz0rEljGDj61+4N9ES5fC6w
	 R1VWr3gYvL6ukPOS3OdXDI4iH45TqiE2MsS45AZg56LV8/4Az6GJL+s0mtca8vsm/Gxmd
	 XJbwPPeOWZqlIhuGpqEBrnO2eTiikUKoTOxAgw1gCxrAgDv0CdzwZOkWTksqBaMOWhWAO
	 5lstWRRYwclo/fSIR24S5oqaAezRuxzB9y3nrGapkleDQ58mNash0BLt46KMcHpdpPx+K
	 61GTcBtnFUI/ElctfKpr36ujD09eKQCzxHJvw+9xpxUacP9QLyeuqYhnVyZT7LESJgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZh495Ce;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA172606A32E
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZh495Ce
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88E581F01567
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:15:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416100;
	bh=mbdD67nBmO5nq48mCh1ySTxFXhpJoZF9Zl1YSmo1/F4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=NZh495Ce85TWjK/TX+NFiVrnq/NjtQLWGS9giVPzaNvcIWJpoP6xbCTes2/cN1wm0
	 bh86/M+yDuL8lFP5cYxw5WXlpXdAQeUnPXoCNNxxGRfzDiUECnIMB20tf0NwKpXDLQ
	 m8r0QXBk46TMTsS9LlWe0wxUS7Gm2LsOJfQ7LV7ykJ71Pxs4Wfnf3jfbeudCDGaESD
	 OXOar7Pul0nJzHLNuue57yIErbEJSKUm58rkvdaa7qBFs31R7g0XfLamWVabIvk2Ct
	 KcNdFDJVLq5uaYGX1qamikNx3JU8qkbCmywr+gLOn77m6DnGGqKPjZmumPExSUhUeG
	 DzJ+/Q29AJjAg==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b03abeb440so13101891fa.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 02:15:00 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEkSan32sz/6DBS5wmzoLVJZXGMDPdHjpXraG7yZ2pGn8+IdxE83HBA6N/xuH4Tb9NKyf5HulSX7fQY@vger.kernel.org
X-Gm-Message-State: AB4q+uGPqqH1pM6ubLBmWtbhNTwdZqsOdqVFsdpIAFVC0wEJBEbD76Ih
	UoZWU+8hw/hnvm2SIS6q9DElqAE1FqTlovIQ51bRE71dYT2eM6iY9qBB6eBqlbnISVDR/7ZL+fM
	j2CSGxOJ99tPFbBDfl+CCe2djlmPwZsc=
X-Received: by 2002:a2e:a917:0:b0:3b0:2e25:9f58 with SMTP id
 38308e7fff4ca-3b9c940356cmr6660241fa.17.1797416099085; Wed, 16 Dec 2026
 02:14:59 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206023035.36598-1-zhiqizhangg@gmail.com> <20261206023035.36598-3-zhiqizhangg@gmail.com>
In-Reply-To: <20261206023035.36598-3-zhiqizhangg@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 11:14:46 +0100
X-Gmail-Original-Message-ID: <CAD++jLkOk6+ft8JsC_onqSg6pcz9r4Azo3LjNvYzsgKAFOM-kg@mail.gmail.com>
X-Gm-Features: Aa3M54oL5D9Rd3Iu8iggDiK4t8TLa7muBwe_6qA1y06HqJLIvXBmOl-uKJqlqX8
Message-ID: <CAD++jLkOk6+ft8JsC_onqSg6pcz9r4Azo3LjNvYzsgKAFOM-kg@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] pinctrl: starfive: jh7100: Reject malformed pin properties
To: Zhiqi Zhang <zhiqizhangg@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Emil Renner Berthing <kernel@esmil.dk>, 
	Hal Feng <hal.feng@starfivetech.com>, Drew Fustini <drew@beagleboard.org>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 3:30=E2=80=AFAM Zhiqi Zhang <zhiqizhangg@gmail.com> =
wrote:

> The JH7100 binding allows each pin group to specify either "pinmux"
> or "pins", but not both. starfive_dt_node_to_map() used
> of_property_count_u32_elems() to decide which property is present, so a
> negative parser error was handled the same way as an absent property.
>
> A group that contains a malformed "pinmux" property and a valid "pins"
> property is therefore accepted as a "pins" group. Similarly, a malformed
> "pins" property can be ignored when a valid "pinmux" property is present.
>
> Use a helper to check property presence separately from array length.
> Reject groups that specify both or neither property, and require the
> selected u32 array to contain at least one element before sizing and
> filling the maps.
>
> I found this issue. OpenAI Codex helped draft the fix, and I reviewed
> the result.
>
> Fixes: ec648f6b7686 ("pinctrl: starfive: Add pinctrl driver for StarFive =
SoCs")
> Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>

This patch does not apply to the pinctrl devel branch.

At this point maybe wait for v7.5-rc1 then rebase and resend?

Yours,
Linus Walleij
