Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797411761;
	b=DCcrYY/h/MXq4yJlVZV+BiC/skHKcbyEF0QLUmfCoHrOg0I+hYl+onIApeeHop+SCPqu
	 7MlWj2YqGzpdOr6H0T4cPlmjsEhN7OHX6QSpMED2F8lnIlkqVnxEcRCCn+iJUTkAVamLb
	 DaQKSMJwl6PUMdWZUUIfxoGX4ooFvnKovB05xvvq2Gt8vXcle9VuSAozS5XyZFFlkgEEZ
	 c36/rj6uRDWF+tZIXi7/rBp0Zoffw00CWCldMtpbxAfNPpKzXHG21fLhmqCgOACe699if
	 nxux1x+80mCiRb20DJXx4v065j53W8579tCJ5seaUQ0YB2SWwSHElxLhMFDn2SWNqWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hsMrilwiblKFYB/Wq8U080HBIhUh0C6HZKvw4qxeDR8=;
	b=rUZwooC3uxDczrUYCHfiXzJK32KKCQd0IzgW2xlOs/aUDqXS7DVv3EqC6c58W/GvDTDj
	 k/Feg48CaSF/dWINfDL40w8j1Xlc4lgw0p0mzsJjN8aUio8a2/wq0DZK+As1my0Gc9P2Y
	 3VvfJ6sC2ORIOF2AtIkwSK5Qd7AhNw7phOvS9sf/5AYEcX/BqlqfHY0hb9IL+/GVgsdZJ
	 mlLppvzmLShgJTUuLi1JOz/p89iGw/G97kao2nzWxf7n8X+zj6FNgjm7gvdR4WNH+JRas
	 YPP8aN+ltNx1E6hoE9pgn3EIq23ZnQSSVjjvCAn6Xk5MzDO8bNvBY4sbU/itvSpWChw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sd9Tt2ju;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E95ED606A32C
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:02:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E95ED606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sd9Tt2ju
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4f4095a7aso20019307b3.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:02:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797411760; cv=none;
        d=google.com; s=arc-20260327;
        b=mivlWJpzhNHWCByWpVyuESg6aSUX7d9r546USQppKDt7faB63ZeIoOMTRJqeInNOEH
         1FEt6VFAwNyTofoC7yJQKvASsU2D/1C75Li5qlpCThBjVD2vVAqWq5clzjJ8vn/JU/+5
         kZabi7K1KtQ/hflesf6nVi/yHgOpiIG+XVRoR9kY2UH0e+q9a2p+0WzIWq8UBU237tYX
         zkIf6TjObvxh1PCYWP4ebJmn5hl13QV/lg5Njoc2b0sXkROMobRR978FyWuIpjXzP/Vw
         n93t/AyBem6JkqJb/wXxuGU3f++j2ChSUuapFwnCNHAADOUUhaBZlWeQzLR/RjTpuHrN
         RGXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hsMrilwiblKFYB/Wq8U080HBIhUh0C6HZKvw4qxeDR8=;
        fh=ILJc5qTJsUZOFXuSbcQapHDKj3EL90ojRTORiUgIq4Q=;
        b=gndyY9n1ZYNXzAFl9FzCbvu1l6qp4p6FHOZpAKQbXwiTT15U/MXL0mg2siWYuwWoXI
         TgGcEVwuPZNdywXt3KnA90yytDvsjXAoisrSl5uEeTrFf9ZZmU3s/dPnJeKXC8J6ZJHo
         0621IVPAAY2CDXj5nXnzIEW0Yc9yU8eZR1CrEDPAimmuEql66KtyWHPpEKs/JaSuWcWV
         EO1aXYtEiaaLWLGH6rFzjO+sMB63UGenlrWFQM6EhDwVjkuzRDRT5bFC4maHfSeTVBzn
         Aw+T44I1WYHSLYvkD36bl9vPngtkOCVdPzN2D1KOXZQ+ZcCxRUQ3AidYtmKbVdYBmC5E
         KJdA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797411760; x=1798016560; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hsMrilwiblKFYB/Wq8U080HBIhUh0C6HZKvw4qxeDR8=;
        b=sd9Tt2ju9BTaCgS7/YeaBPFRWiXx3QEqsxuj40VZQp+spFSoaj1RU4LL0K4MuIoEk3
         6wE4govdSvGs0c/rn+hnqKEtKcCoGOL44eUuhfPJRox2cyeXenw3up7SSWdEmeDuu9Z9
         Olu7taJY3Xz44HRn9x1hJ0tX/Mo0bPkmT26o7GKUR4fxAOEq/aDMK0wrM1NAZuEAnAg6
         xYwtskDC8TWXymsl1Tnu5Cl397NjOYSLMlSIfhcc/rOVv0noLFkuoT4Gl5GiCbfcmVr5
         fmpOu7MKV10YASyejJWUEd366xAkz3542NicimSxN+LjTGaaB4hPSNOhIiMbYjynUQZc
         ajuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411760; x=1798016560;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hsMrilwiblKFYB/Wq8U080HBIhUh0C6HZKvw4qxeDR8=;
        b=B56roYFbBk1MsP/YTBfJWQ7ro+gf+AjRs1mzEoudm5UPpq/WSAFlFECtLhk28bZTcj
         ZUtX2gmdbdraRtEY/e+HtPKbrxuavB8Kvc8YG5yEzXJgjSm/zhbnjFKHtP7c71OFUvg4
         F2Msjifl1fH3RigArqXi85ka46wQaNYUbIv9I59Z21moSojmYgvxnLG/r7P0feUmx6fq
         YDMIiqzYCXKtkvaiyT+YDypW1V0yBE1LhPrBD8pB0xVROoFlcQVq+hcfL1KkiY4Y+Kzp
         9dmOK28FvOByaGhQQCQWUZZAJM80C9rOx6eBloSrVyFDlt+WoW7koE/uYrKWORdehGo5
         7b1Q==
X-Forwarded-Encrypted: i=1; AL+hErGB//uyJ+V9H2LMILCG2LEWEj+LECnSYV+Xmf8dCBDKqlub08L4CdGrmj3eKFfdbiKNCb9yYz9gDHLN@vger.kernel.org
X-Gm-Message-State: AB4q+uENctZjh+AN1RDpoEO/87Hp1m6OI+Y9hc3wQheAAKbexD5VWqtA
	WAPAdx1EBdOQvkdqFieFmxamPXW3+mlVNe3fR86StxymaZ3yzE1mpkbQ8JjrNXgFZt/JlqnNm72
	uzNSS0KSmfjog2qs+7q9FIbMcK3utK8I=
X-Gm-Gg: AZFdTZcDcbmSJh0GYA2yKd9ZZgXyDz5wR8iR9URiZc0HVCHsg8hoejETeXjVfK9blpV
	2CA0DikJNDXklBoD/3W/2AxPnFqHYBKs1at2s+zl6u8yxRxEjmtL+ZbDN0BKcZSpuaMuB8OhWGC
	M2dTo0e61ksT7mm5ZqaZ+ZONAJppKAVaQ28rEXHqqJ5ChR9hsCMmmEoiZz4OyLSMWeZhcZSPr36
	lNnWIcHj+0DHl0Pli8qX275cklYstJZjjLNPCnE1V4s7rcsmknIPf8S0ZjWpl0MIiWfGS09rhHT
	u1Zwb7zojH9uvagRsIh8DM0IZh7yHIR/a+N42FVYrktnug5OZk0sBboWkfqHbk+xur/r0z12Ygx
	LUMGPgJpDLX7Oi3auBSW44efKWYDOBJJvd6eJJxrFfXHpA/BkekoAPzuFwQLWKewoV44WU0z6LG
	AYNvLUm+PKo9xAWbA+XeTDwFu0CRIaZfMw2aKMicBnsAuraPDJqn5IOb/kzWHPVPT9+ft1gjiE1
	PNljqXuE1jsNVHF2K8xawnkTE+CoUwuXue94g5E41c3ghScLE33ZT7Sqrc9BnCEx60mxwfqFYiQ
	Y/tOxlg=
X-Received: by 2002:a05:690c:9301:20b0:8b3:47fd:a020 with SMTP id
 00721157ae682-8b7bb125c6cmr7532587b3.35.1797411759973; Wed, 16 Dec 2026
 01:02:39 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com>
 <20261214170603.121255-5-gianfranco.mariotti94@gmail.com> <CAHp75Vd7eSK2ArEThxbrPY-wSOfNZR7MKjCcxURoW_Xe-KH9UQ@mail.gmail.com>
 <CAD++jL=uWwB4w63v3pKP=n2qGp9iMxSvBSo+yWy-cpkVJu0jhw@mail.gmail.com>
In-Reply-To: <CAD++jL=uWwB4w63v3pKP=n2qGp9iMxSvBSo+yWy-cpkVJu0jhw@mail.gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Wed, 16 Dec 2026 11:02:03 +0200
X-Gm-Features: Aa3M54pwDKf1k7X0QD7uxA9sQLF-sCrPnznclxTE6cdXwv5MgqDQthwAqO12Mp4
Message-ID: <CAHp75Vf_x5=f+KOYr9=tZSc9q7fx7eykMROinZsK8VLysBm-6w@mail.gmail.com>
Subject: Re: [PATCH v2 4/5] gpio: fxl6408: Add pull-up and pull-down bias configuration
To: Linus Walleij <linusw@kernel.org>
Cc: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Michael Walle <mwalle@kernel.org>, Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, Francesco Dolcini <francesco@dolcini.it>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 10:54=E2=80=AFAM Linus Walleij <linusw@kernel.org> =
wrote:
>
> On Mon, Dec 14, 2026 at 6:31=E2=80=AFPM Andy Shevchenko
> <andy.shevchenko@gmail.com> wrote:
> > On Mon, Dec 14, 2026 at 7:06=E2=80=AFPM Gianfranco Mariotti
> > <gianfranco.mariotti94@gmail.com> wrote:
> > >
> > > The FXL6408 and PI4IOE5V6408 GPIO expanders provide per-pin programma=
ble
> > > pull-up / pull-down resistor selection (register 0x0d) and enable
> > > control (register 0x0b).
> > >
> > > Expose both registers in the regmap access tables and wire up the
> > > gpio-regmap .set_config callback to support PIN_CONFIG_BIAS_DISABLE,
> > > PIN_CONFIG_BIAS_PULL_UP, and PIN_CONFIG_BIAS_PULL_DOWN.
> >
> > Ah, I don't think this is the right path to go. The proper one is to
> > consider this as a pin control + GPIO I believe. We already made a
> > mistake with gpio-pca953x to not converting it to pin control at a
> > time, and now the burden is much higher.
>
> I think it's OK as long as it doesn't start doing muxing.
>
> Gainfranco: does this GPIO chip support multiplexing around pins?
>
> If not, this should be OK.

Ah, got it! It seems it's okay according to what has already been said
in this thread.


--=20
With Best Regards,
Andy Shevchenko
