Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797801268;
	b=w/CxjBedsTjal2/U9trQBzw/IwRLPvFofpylIqvZq90XPbvIFO08eRbmT+4vf3kkp+GK
	 EV0mZR/CY5AkpvmmxjYFQSelYjyogjGQYBcDzLwrBXV8ZzK1VkAiOEwQNoKv+ejVxS47c
	 lpeUlB5F6SbYtRHcwDqAw/TV1s0N6WddM5/WX0xfZPoZ32Y+aSK2yHKaKcpt8XFto9aqq
	 CytPuyUdQJPlBctfP1Sq8H5aNqCa5gPrZ9qrTNpe571kO09x0IwQqZfk3+f1o/gwViADt
	 wOFiqp6B0ly1N+wi+R+zcAhUeQb/r/vb3l92PGtm8kkLJDJK7cSdVKkUVFaQwhc5t3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797801268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZtOktFNas8XiKABEZpnBaw1tembFad924p6thXYaTLo=;
	b=q+hNr/2rsBscv/kunWCmUds7cZMwUioJj3lpE99p8Yctf8lBfERwr1pNWVtV3P+lhAcJ
	 C4MLMk9nc0UkEXZFOk1HOfynY0a0+lsaiwQ/akpftK0V2DBe6K9XZBcax9htuOwQp7iyc
	 UkEONJ7DcroJ7mElZl7b7p/8Kw1lJx9h2aLKlk+EEHYHU4pkvhZ+feHqoVo1R3GoBG8pB
	 O2mpcthPu3gkDRU9Mm+37gRHQ9WibZBHWBVxt9QpfujKzRNVTnFUMvzpiq81IxLZMF7sY
	 JcZ2LTe6j1jcBwLYCdxw11AexgfwDYkiy3+UFwqu1tI3EXKdH8cCN+1FtG62onRfsOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=xgVMOgse;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA88606A31A
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 21:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAA88606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=xgVMOgse
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-680b4095e4bso3026359d50.3
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 13:14:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797801267; cv=none;
        d=google.com; s=arc-20260327;
        b=Ked98IQcGm8cHhImUgD6BJIG+AP+p6AQGd1/h3eT2AuNZih87XQSFVWyL1jtltHRtQ
         TWmdt1XIKaZWlft+K48AbaGurO8b3+UB2oZV51rUeykxcLydtrCTCsvVXh6X+1Pd3g8V
         QE07VB6hLOAnmsxgzyQI5kpCD6hxr2Iw80uMAdKRgY9irrhs1iDoVqfNSsJcTZ+GWWiw
         zSzZky1atUbJGBjzK/quHMtAqXhkwBK/EbKRScwQcJUWxnbkwDRwrOXt9mz2AmNuSJaD
         eVrQx7vJF4/1ArHLWi9koJh0IWoa/i//UuJXJeLfdAC8W1JkD6UflbjTPoL0nrXTjgLv
         CtmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZtOktFNas8XiKABEZpnBaw1tembFad924p6thXYaTLo=;
        fh=67MWeqe6z/K0LOz2fVnGbfIYMgp0LAl41IXRNWDYjeE=;
        b=XmBdIoMy1XaIXdyxpALcdps1gCUn53j8Mhc6cwWw2a57S48aedSFOD1homip5j/7BT
         FGwODmPCum5ktSCf726/eu194tx1ugO2lDLhJUXoIZ1CDnVyHLkZPNzWORrrre95a2Wc
         o10YbkpWeHRUTYaVhfWvV/xRjVVFphZhNkBJt4NaLuDchAMx9ezeH6kulWgwK51+dIzA
         HkvgftjdTpb0LpAI9yhH6uP+iXZyX/LzEPTknt6+pa52B645+Nyoubts4jFGfD19Gurv
         BlAinwEcSmO7XDBuUo9wBawE+GUH8t7a62sC33mvcBCj4YvDROURFGDu5+Jdo8xBVy7j
         7LWA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797801267; x=1798406067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZtOktFNas8XiKABEZpnBaw1tembFad924p6thXYaTLo=;
        b=xgVMOgse6N9c8fNxf2+xRTsGHrXBV/HaHay8XlyPZL05rnrA4qTEUOzwd4CaLTRL2h
         1IOsw9JvYE00xAarE7mRzEde6gbmf9FG4Nc71f5RhL1/EycgTQdlHibfSIyXK2bbgt3A
         awo7FRS5E55VggXJsVPyIdvJdeL/F5aqihrxx9jk+1X5gzzQ/4pKae2CqmA72vE7+sNd
         ffp+5y11skY9ZQLKmARZJMxABASz+vBJHAubDfWFmQXNVLvsY1vCQsT+I8YZ8KBwdrlL
         fvbHASMy0X5a4vcGoXIUvkY80zHYmzgBQhGOuiI/yNwUC1YUqdkOVMjJ9KWfKndNLrAD
         MGOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797801267; x=1798406067;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZtOktFNas8XiKABEZpnBaw1tembFad924p6thXYaTLo=;
        b=WqFzQScc4L1W97OGtl6yZRI03Ns+3edy2pVFzIQ9mJMPHF45uPXVSPNul8DEFg05jZ
         rIwNQs6/L6Ey5/et4Z+KFTcrlcN9GD45+cWbPh67UFua7B56I1qkG5v1uWWxux+/3lTz
         bSk2B64Gx0D+mzJQE+jV3o/cYcwyFz0+0IGOLlRSlboGeQn0IkX+qnJgqKdv7Jh6QmKc
         1ZU+pI2r3goEZuf+/JYrB3bT94v9hl0CLgOahjWH3zU+01TA3+xneleS8TOvLF2aBTIK
         /+4RSvXSntC3esdeR3Fk67RGgZIXWCE+a9F9fwF/hVxOLnJguH4yfmmyKHPdG3ip0fE+
         07ew==
X-Forwarded-Encrypted: i=1; AL+hErHJpI4A0G5lX1qfsgnBfUQ7+9eQOxs3+aOQN8L/YjGm3R5sV3LPk5SZvZzOKX2WjiygYoDX+u2CJQvp@vger.kernel.org
X-Gm-Message-State: AB4q+uF2QyF80z4GTx0cV/x0yFTRL/0VrO38nGQHJ2y67u95BGr8ayuz
	SPa5eKZ8FTvziNQs2Je0fwPfHcDZAywUHTbaqwPri4FSkGFe9cqhHGVdn4PXJwqySS2Lv/CjNeW
	z/dhSNiAYBYphCveRN3k8FWiK/q4xnwc=
X-Gm-Gg: AZFdTZeRDx1fLrxtfCLGANDFAV0pMzO6FwH7dQZMUtN0Uf2L4IVQjIFZwMQAsfp48pZ
	F83mEe7QABLlfA99SFE8ED9vBSY2AIb7wdj6M+2zWnfTeiOzxpYJ7xpOZXWTjStLDRE6UmV65jE
	goJwb2njDVIw40RA8XKSkkxbQ9JCxBPskTopKWkKM4DaM6nvY664vOyrwUWqYVksaH9HeHUx2hR
	oTv/buH6cYzRSvrgT5AHNikIBVu7V/6qgWdLqbtF2sxFCpMBhitsYMPdfPsbJDYp6ydmcbdKdfL
	2ne7IPhypBdzyiACB0c8soRoR99qSNtYc7nNvhbDpJGcWD+tjeoO/RiZEEWAHa8OwDEsATG/dDp
	8y7KCSReVWiP2x+cL1/ro+LYIJs0Unm+Gj0PLOx41TFB46b5fKt4AoCb5qHG0KnDfCfLukUHm1E
	zuCrRvFwHxE/Jzrd8L
X-Received: by 2002:a05:690e:4147:b0:67d:c1e5:9094 with SMTP id
 956f58d0204a3-681d9de2f46mr1711813d50.34.1797801266960; Sun, 20 Dec 2026
 13:14:26 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com> <20261217-audin-increase-reg-range-v1-2-701446172a8a@baylibre.com>
In-Reply-To: <20261217-audin-increase-reg-range-v1-2-701446172a8a@baylibre.com>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Sun, 20 Dec 2026 22:14:15 +0100
X-Gm-Features: Aa3M54ov8HdYAtk0FF8BMFKJ1G2VXrgjJh0gD_o34VhAieWUYGfe4n8drwJMKF4
Message-ID: <CAFBinCC7m60KusaOe4=zzEu5=eOxToc2UqP26ERw4U7Bz--Uwg@mail.gmail.com>
Subject: Re: [PATCH 2/2] ASoC: meson: audin: extend regmap range to 1KB
To: Valerio Setti <vsetti@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, linux-sound@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 11:53=E2=80=AFAM Valerio Setti <vsetti@baylibre.com=
> wrote:
>
> Following an offline discussion with Amlogic engineers, it turned out tha=
t
> AUDIN actually takes the full 1KB range. Extend 'max_register' to match
> the full block.
>
> Fixes: c8874647313b ("ASoC: meson: add AUDIN driver")
> Signed-off-by: Valerio Setti <vsetti@baylibre.com>
Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
