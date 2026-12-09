Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841472;
	b=2W+CBY4JqWOdwXNGUSK6A73S2g3xpaPHMuuwCvfKl03b2gSsaJT0YY1tOoK7vAmhe5lm
	 tx34JSDOLR/h+V6kgAe/VnakQ9zcYFo0doTpEk7AzPAxfAVsXq9xFCKjfLK6uYciA+pUg
	 sHctI7r5/B86q1qKHuyhg8LrsKSahHP1+aAD8b9vDdLGn4XHNyvkPD6x+Mv8APZE5L+a9
	 1v7chovv4QC0/dxFhOJEciDHruo8FGPDFX8xP0BYzqZ8JbhIWMt12Do0xQNuzY1UwaIs9
	 y5Z2No3ybRO6MDw2yb1kuqYNn6iLi4VgJMtkS6DIl+DNC1TbXJjNhgobBNBSClCVqXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZyHQg4zNhOepJ3yqqXIcqLXl/dWkCBgQL49t3k3bBPs=;
	b=ehPM0vcjsv4qoAawQhg4qDzs82qCbqiSAZnW3zavbe3yeHZBL+cocmO4j6a4KPa6/yVn
	 NqwDQc6QgkJojLYF2uKZ6pflOpM2k8VUnxgbCaCJqu+iXN1GejXByISJDRqx1uw7F0Sdm
	 QHZfRwZyYH63CEuo3JaqOksrxwvrbZVcXLH+WVOArcrIA7GOOHGQTA+B42c96oKGmrWpz
	 352qaPSNqOSOxicsj6b8L7kuPuzviM1fCK15SiSNx1AZdryAQO3aLEK5XuKVBzoYzWh5c
	 krUCCUplkPv17xIh/cm7syOMoFMaNvxphXE+CKe8F5AvyeBYeeHbkkuo7sConN/f0iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="n/DuaSS2";
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 327AF606A31A
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 18:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 327AF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=n/DuaSS2
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5545be03b2so180174566b.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 10:37:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796841470; x=1797446270; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZyHQg4zNhOepJ3yqqXIcqLXl/dWkCBgQL49t3k3bBPs=;
        b=n/DuaSS2VPiqAWYWEhzAhxNTAMwdA//aeZhCzk6YnuQpZp/m8sDotQCwWsowYz32Jc
         +7sxHp6KYqChziwy8Wy9SzQlAAl3k8tvK7SCXtpUSz+YP5VKnfY7mI2Z8mSOZuF2Qvdk
         p12Rf0JgNGHWICQOjeP41qkHBVknHc53kYTTg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841470; x=1797446270;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZyHQg4zNhOepJ3yqqXIcqLXl/dWkCBgQL49t3k3bBPs=;
        b=ODlKPnKS4c4G3FAkAXUV50eXyNSdty27O8Zn8Sx7An+Rv2dd7BJnBbg5kbv0ln/gts
         GHWllb4lS42LR1IdLhr1Sk8wKbsoeTSSPOqsqr2XNK3OdGJ01ED3CqdfoLGbG2x4Z5/f
         7O5nj6uQ9FzWCH69bz7lUAAkRBE3lCbIzXbX/2estd+seccM+wO/LzKu+dnKa+QpLiPt
         QBNGfd97ZQfoUdHajBOUEBscNSyOQGNdECdS16iNIBkVcrxQ/5rCwe9m+eu3+xfAGM1D
         n66HhlD0JcCRVgEXDORXFcnTZsBLfcHbOmrcZf9mXmnnOzcadJe6gnpA6FsVIYEvWKrI
         AXgw==
X-Forwarded-Encrypted: i=1; AL+hErFe8lHAMjUlD/1jXGXvt5hGiSPa6uPUxiJW6kanZGfRMEm/ZC4up71P4Kn7u+MHjnlm74Jf61cJRD5h@vger.kernel.org
X-Gm-Message-State: AB4q+uFUjILjnLIGPE8MxU1G5dZHfGEHEvgdyOOHAyKS7eIxrMOiFrFR
	laRrdkL2cLCZ0Cenx1Ck7TXqhUW0WppacI4pNTaKlmx/YBFt9yK1GTlBGw+2758ZFFwyASZTtnL
	4GTJHwPzz
X-Gm-Gg: AZFdTZchA5fb68+EWYbpy2ZWeoKCAiE+EUhXsom/I8BC8CqVLste0a5BS+4xiPCXjqR
	zrXBj2R5WCaGKKCvpkT+f1TgiMlJmv6VpjNLABk/DtoXBkO2FN0zAd6Rj22PmA+dKWEk6SF+MOR
	/QI0bOt5X17Tq5hA7YVbSk1aiIvfMyf2u+K26xl7Rg95LB7xeJ1ITOaSX6BXx6IkZIXg179IUSV
	rdhw6++FSgwx8oPeBROcvIN9l1lhb7PR7gFbC5n3HATfda/pWhbHH0dSJSXbF6peBtUgGbC6R/W
	GV8BEYd8dIOTss2Viga1nLZOOaPqdYWnuRWi79zJ69H+9oPyW3hFb0SoiRzqjqeW4kuz0iFsTKX
	VPHIP7ygQ4V1MvQE9PCpN0AVif/2MV/ZGHbXDkvV1/tEIITB3q/n8A3kt0YDA1cAEcKdjr2kIaz
	SVLjy3bxLO2ZzUmP/wHIDWvyG38t4S8BvI90KoCtrvyi/9mLkQv+xuvJiKSyRnD/cD+i98KQyZg
	hfBRTtVkj2pd7RTy/xzLhg5cBgXYG4XfVIvth0vNg+Ey7eeF0Slt4Iv9BiNLws+/N5nYuW/joD8
	C/2NkY1l6dqLK7jPNNi7NyCWwWM6RUY5RZfCpyfIHZhMMEQhl8qyPfQEZTYFzrfc5vY=
X-Received: by 2002:a17:906:6ad3:b0:c55:4874:e8f2 with SMTP id a640c23a62f3a-c55960f5b55mr230995666b.15.1796841470334;
        Wed, 09 Dec 2026 10:37:50 -0800 (PST)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com. [209.85.221.43])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7e49sm102802066b.15.2026.12.09.10.37.48
        for <devicetree@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 10:37:50 -0800 (PST)
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e09aa5264so812560f8f.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 10:37:48 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHyozYUKYQEkPP3JahlI6fNNokJgEnWhhnc6INPdamf+1e0DcQzSX91KU/jr4CPm9XxcRd9MCC7M2CC@vger.kernel.org
X-Received: by 2002:a05:6000:29d9:b0:487:b50:101c with SMTP id
 ffacd0b85a97d-4e040259e0dmr5289829f8f.5.1796841467707; Wed, 09 Dec 2026
 10:37:47 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207221902.1761867-1-dianders@chromium.org>
 <20261207141749.v3.3.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid>
 <14ece239-497a-49ce-8d95-d789432aa142@linaro.org> <CAD=FV=UNvwncoGxBEAk4SXw7oFhDSOCGV0UvbVihZd4e1EH7RQ@mail.gmail.com>
 <cdf3ffa9-7981-4286-bb5f-78914bdca1ef@linaro.org>
In-Reply-To: <cdf3ffa9-7981-4286-bb5f-78914bdca1ef@linaro.org>
From: Doug Anderson <dianders@chromium.org>
Date: Wed, 9 Dec 2026 10:37:36 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WJ2u4TAqfSbEMeAWXZ85W3h3iqpw1ztn+d8cJVVN8k0w@mail.gmail.com>
X-Gm-Features: Aa3M54r4XwUYSo7zcH_F9eUjrrHhL6iI4J0m-OJ2qN3bkLIhesvRX7W_gHkpEaQ
Message-ID: <CAD=FV=WJ2u4TAqfSbEMeAWXZ85W3h3iqpw1ztn+d8cJVVN8k0w@mail.gmail.com>
Subject: Re: [PATCH v3 3/4] dt-bindings: mailbox: goog-mba: Add goog-mba
 mailbox bindings
To: Tudor Ambarus <tudor.ambarus@linaro.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Lucas Wei <lucaswei@google.com>, 
	Joonwon Kang <joonwonkang@google.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Subhash Jadavani <sjadavani@google.com>, Peter Griffin <peter.griffin@linaro.org>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Brian Norris <briannorris@chromium.org>, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-samsung-soc@vger.kernel.org, Juan Yescas <jyescas@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Tudor,

On Wed, Dec 9, 2026 at 3:45=E2=80=AFAM Tudor Ambarus <tudor.ambarus@linaro.=
org> wrote:
>
> >>> +  The "host" of an MBA instance has full access to everything in the=
 MBA
> >>> +  instance. It can access its own private set of "host" MBA register=
s, the
> >>> +  "global" MBA registers, and all of the "client" MBA registers.
> >>
> >> would it worth to specify that the global registers are read only?
> >
> > Yes, clarifying that makes sense. In hardware, almost all of the global
> > registers are read-only identification and configuration registers
> > (version, mailbox count, per-mailbox buffer sizes, etc.); there is a
>
> Can configuration like google,{tx, rx}-queue-payload-words and
> google,rx-payload-words be discovered by querying the global registers?

Unfortunately, no. They are a property of the remote firmware. The
global registers give us the total amount of memory present but the
protocol agreed upon by the remote firmware and the local processor
decide how that total memory space is divided up into messages.


> >>> +        mailbox-array@5240000 {
> >>
> >> mailbox-array isn't a generic node name. Shall we use mailbox?
> >
> > I guess? I don't feel super strongly about it, but to me it feels
> > weird to call this a "mailbox" since it isn't a mailbox itself.
> > It's just the overall container of a bunch of mailboxes.
> >
> > Do any DT maintainer folks have any opinion here? I guess if I
> > don't hear anything I'll change this to mailbox@ as suggested.
> >
>
> yeah, I'd keep mailbox and mention in the commit message that the
> parent isn't itself a mailbox provider.

Sure, I'll change it to this unless a DT maintainer pipes up and overrides.


-Doug
