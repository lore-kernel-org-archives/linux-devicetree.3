Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621184;
	b=45IJXMlw+kBxdFanFYkx51l+n2fslgt/XgmPBVYI7Z16I+3DUsIS0AdRhdSH0lCsUfmp
	 xeb7Yt7S/Te4Z3WjSnDgZyE8wTMhb+KnmKo51MJld/UL7BhdAMW0GHh/krgTZDh97bsa9
	 XVODofQKbHpI2dql64hIIvae72L89YsRlZNavT3XFk47T8+TGaHWnfvqTCMqPlJ7sfQrn
	 ZP6XzzXSiDTGK8VEYk3T7GPexIqNE7aJxJRBIisXQuF/PnEjhhKt0mqFUrGo+uplDTcrK
	 ZpkMnOb0N9obozwdVo2envj31gDI9dr8LS19TNTBR3zxxF2PYTLMfYfqg/OkmbE75pQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uNsTmAVA/a83J+jQs/tjIxfGGtA6Q6iR9e49YN2YLU8=;
	b=TekGFZr1nyE/yM8nqK1GAwtYG/r3BJD7tAVntDbZ5D1E9zwfu/eLu/7sGlPd7VQDVG4F
	 QVR3MaN3Jsm4xgnmTRhbaLCI6z5FkWFU5Ryu/+nruve8zoSHIHVX2axX3RZvliZlkyKbM
	 eLhulKEzzpAOXx2/kX5mTzHHNyLoUUZEsfjJcNGARUh3iW4QNLrRcKetYUjsE0sAbPgLN
	 CqIwiiTDGQPB9NdLYCKQzp2u9QGnHXT3Anc86GY8fYhdp7qh7/RcJ/d0c/ea8SJAW+0Vu
	 2Be32aIDJN5wAwThoWsJi2yA0pMoQAMaNXZo99grClgXn7G+vSlVyL6CQPpvkYEHuNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uYo2jCmS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5EBE606A331
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 19:13:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5EBE606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uYo2jCmS
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b7e7436bbeso16630177b3.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:13:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621183; cv=none;
        d=google.com; s=arc-20260327;
        b=QLBF3g/SLPcynAYttpeVrGlDC4v4Udf2W/stj7ny32/bm5StWSruqPFqkUZcAbx6Qt
         dUOVVA3X9/AP1XGrd1nbroN3vP67ORu6OMQ32NY1J+kdr92aQQEDM465BiarBQtbWxce
         sju/WdVT2IDjqdLG+Hi0E9+LAkZ+jQmWFbn9SsHTezcA9XbyTCEb/9trfwFF+0+bEeDD
         pTB84+WCQwMbjcJQpQG/bcEPyCNFS3b7tCMAfzEsycs/12+OOW21JEjOjLwgHoI8Zu/q
         sAyz4qtDq03udb5U55VlaLtHFG/r0CZ/2nDlkdHbj/KVtr3886h4ZhC4KqcpJcGwo5om
         zv0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uNsTmAVA/a83J+jQs/tjIxfGGtA6Q6iR9e49YN2YLU8=;
        fh=YzYe4qc1X87jF/AXTOVkD2yjLvGZWLnEqvVnZLTkkEE=;
        b=f6rTHp3NEVhXBfnsRzcrP1ErJvwO+SEH+6CEdsA4gE2gmPONTneukGDPTN856OXIQt
         4s1UwFKdL6TTLnwPUwLqvNlt8Q/Gj/VqfKadpjWNDaCAokIlD7oos80GbqmRCg+VPvAu
         b1PAUWevs1WgouCg9sZygi3MSIPTptKQ8JE4T3WZKCXGTyG+CBaxykdtVWEtvEr+L0Fn
         wSBNdUSXqch0gEQe7IX6+gWfNgKCNyaZOq25Mtrc7MfJAMLybY1H4kAzOJTrEqJcGnRO
         PeCbwo9d3g/7EbeNra+3gj7BArtcRZEPMDsZCIvrxKnXMa0sLqSPEsxdyg+OeO8wRHSE
         7b6Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797621182; x=1798225982; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uNsTmAVA/a83J+jQs/tjIxfGGtA6Q6iR9e49YN2YLU8=;
        b=uYo2jCmSJzEWzG+aM+kv3imL13oueFMC5NFU/cZ223mDnw1GzLzGvU/tbkHXSsT/ZX
         in3kGwLKvipSVaRrSNrH4RIQVAwwbyfTgt0oW1MyVfBiQlDr6eboBTXHPd8a0JiXshER
         ret0OOmR0bul5ix8UZ443oDcEoiRRG6LlAdE8/tRUl7j6vZ9BlCY2R+9Xq4bFYUceiXf
         38V1YQceCnpUr4xxbkg8WNdEGulIVSLLaDVWWwgJycXdr9HFoEQPp9Xp+NI/+yZOUOjH
         lfERrvaug+gWRjeL20MOaVNHUwTvpsjbKgMEzsrHs/hJHGUXJV5BdqjAHtZAlGcZhFjc
         DRpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621183; x=1798225983;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uNsTmAVA/a83J+jQs/tjIxfGGtA6Q6iR9e49YN2YLU8=;
        b=Ikm2SHzS/6a7xMrMKaJTgT8x2n/E3UE08Ah9acQxBlFybyBuD5VeksxjN+ez7V2/2j
         V0FXMxha4gmDv14x8IdHw6JQh4TqaEGBZ4V+EyVJpuvbRZW+kkpTJcMtOQtlK1RT3dPo
         3vfO0eBIBMpe11y0WBy/7uGRhidfXS0/SwjUpBNYwHTTQZZNa1VJhPo4sYElqtu8QxhV
         ICG1uZ4QeCZLnd9KqxkCUFnqtl+DJZ9URYAVwAYjksKm6dgdp0xGJllu5uH3KH4hY2rD
         mgLT5/m30l9tb97zn64bqmTtGWgty/hcdzGNVmEoiCo7xwGRLSUUSHvhWNhynraJxMTE
         HojQ==
X-Forwarded-Encrypted: i=1; AL+hErFxa2NLgndge7faEX+PXp7n6WWDe+GThG4/sLk9DJ9tkGfC0XJy3hC3xkPabedHEhFYjOr/nuokFpxu@vger.kernel.org
X-Gm-Message-State: AB4q+uGDHiCKlojl5CFpxVavp1kVAGU54bT/M5OOfOvDMzu8DvUL0+eq
	Kwj6cQ7RydKVDzPrFomSC4nQE7JZ68a0bj22I/ib6k4EuLPwSIqANpTlBQDNFTZ1dMIXrHGJyz0
	gEn+2qgkwuzBBHmRqZr/qZutIguDmCsY=
X-Gm-Gg: AZFdTZf6rfB1grAn7w4hmrF1e0Y9JwQdLkupV6q6DDmEQIqqD7EkddFwHf7XuTJtFLr
	Od47CxxuoPuXsVA3QH7mmFF00KweM9coybwxrdln2ocQuBtaEWlm97VJBNJHQghg7fKL+jdiEJ5
	TCv6ais+9ctzYLMUJ5jWzxnJ+ok9jSnjDhGxAbezDQQa1dRR6jgaLjfGPgkLOJil0g456cWAxh/
	NkykZa4mplDfJvLr35lQc74O5mJq4zxgi8HoBYCi37f6NG2//S+uMR9LV1y0L4yfyIafRJ1cqzE
	DK6V8su97SjiqrBN8JyZFqjBq7lxu7+XYKhM8YFD02qy3JzmjkxgntskUzLy73aN6Xk8TE/rIFV
	6E5wgkR30hMB9HP7MjFOkiiDa12FMhP/A/cfLy6HBltAebBYG3tZz/OB9HHQ2ehL33Icr3sX+oN
	fSWMDREjC7gjLXsPE=
X-Received: by 2002:a05:690c:fd3:b0:8b7:ede9:5386 with SMTP id
 00721157ae682-8b7ede9547cmr17506737b3.53.1797621182662; Fri, 18 Dec 2026
 11:13:02 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-max17135-v3-0-812e15abee9d@gmail.com>
 <20261218-max17135-v3-1-812e15abee9d@gmail.com> <20261218162238.765007e8@kemnade.info>
In-Reply-To: <20261218162238.765007e8@kemnade.info>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Fri, 18 Dec 2026 20:12:50 +0100
X-Gm-Features: Aa3M54rhsUu9-4JIwCOzgccwm_C-lrj57wBuKsOX1h59NssK8-iL-Vq1eZbT0tk
Message-ID: <CALcvxfH0sdgeO5ODYqEDD_V7W60CR5==WAmE0U6yYV28ksLU5w@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] regulator: dt-bindings: Add Maxim MAX17135
To: Andreas Kemnade <andreas@kemnade.info>
Cc: Michiel van Beers via B4 Relay <devnull+michielvanbeers.gmail.com@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	Pablo Mazzini <pmazzini@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 4:22=E2=80=AFPM Andreas Kemnade <andreas@kemnade.in=
fo> wrote:
> it is hardwired internally, what about just adding .desc.supply_name
> to the driver?

max17135_vcom_desc in patch 2 has .supply_name =3D "vposneg". My board
names the rails "epd_vposneg" and "epd_vcom", so the lookup by name
fails and vcom gets the dummy regulator as its supply, without an
error.

I would rather not have the binding force the names, so I suggest
keeping the property, unless you see a better solution of course.

Regards,
Michiel
