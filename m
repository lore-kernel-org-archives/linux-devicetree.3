Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797241240;
	b=Ebw5JCjh2s6ij01Q9EeguOTgBVPD5yTYq5h11unFWcQ/Vy7BWC20XluP/crejqFUtRuO
	 eCkPFbI6m2ll2FtthGb8gyCJeUHL0ZcMQKXpqrIsF+5u82pTuhnaIT2MwKMTnVc8Q69Fc
	 FZf4GjWCkq7XYUrMGB3ZKdxjLVTVXFhneNJoW44kCz1cIYgEPe5o01ycQwkGQqgitHy5S
	 y5+0FSgGpNiBMAJArRTCbBqQ+kZaSBbyfIeiPujk/313hYZnKtvEC21WVwHQJsm8aJ/iw
	 6f3R0rVpYoMt8MN6WCdyZ0hsxxfocIV4+YHl5JGqDr+ILnAeFMFlf5FAD46EziLgmJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=c75zTdz/bobVphpdfmLF2+5zc5Iz0lBveM/Nex6JFvE=;
	b=qsoqDhWveqX6+W1BoVVAvAzBQi5sDfoSXpddTDBgymsF0rWbNIDxbZ4Nv5RgidiCXWqq
	 vnH38GOr2tiS1arNZoJLokbdUpqWrEBKSPtU+PTow+uINc11koAIbZyRiSKlJ+8kUE0d1
	 sN47GAEVbM9mbaITn1ckk1aFrk8Covo02vhAFQR0din39/g87XkbMUFqLJEYPXhLtEM8B
	 BzfZF6P3hvhEWaatFf7qbYRN7lsXIVc1oAbtHGTSVk/B7eYmefTyAMfOpBfLm5oBU6ZeL
	 pTYj7e+RIOBVOrjJf2+qBdv8+iSItimlh1vJqUXftj45k+Fq3qfBWjS7SEt4kmv80YA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iIGf2o/g";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD6C606A329
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FD6C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iIGf2o/g
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67db1f6f50eso2828785d50.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 01:40:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797241239; cv=none;
        d=google.com; s=arc-20260327;
        b=SpgxSAUH6JwPOIkhjQ5zEnAqT32LE1ivzrAWRv5Z0lcEPgOqVhXYvryLaeMndovqW0
         uGw7Nw/Eceeu3vqgHn03Tmn8+9iC0qvtqIcmO5OeWMJcvtV9j+ufw+6E2IBdYu4z6Vv3
         R/BRjLeXEWYFtkhV3YEJafpOfxncTyPk3lLVyjSWNotTqd8WrbXkQZzCCnjdbrRBGPVN
         Vyr7K8okrEl/JUQ9gz/ZNQR2ofjA2A8RDy59WhfgftghXnHeprHzIzI5OlsZAw8v33w3
         WJ3K52w+jw8YEEch7H7Gh3c/Ts5n+B5QpCUR+mD56oz24rDwccfrZ+Tg+3l4zRbfJz7+
         decg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=c75zTdz/bobVphpdfmLF2+5zc5Iz0lBveM/Nex6JFvE=;
        fh=+tysmqWqLLmGEyLk0jpXyr8RIPgntNzcK1lDamCqKhM=;
        b=UBIiHTWW2ikbzNjJt/dzDtjEITr3RCHLq6RB9pnHGOCG/e3skqZoLlbRpOvwWMqZp5
         YlDGjMP09PsRCvipOgHYojhFCeyd6PFkTlDbhFR1oRkNOp6QfYGdWLWIZvp8WZIhZSWl
         6j9J1MWHWRL5itl+Fl6D4ulwuXLbDyOHgzBkWnYetHK4eTAYxz+z9dj6gXutQoouF15f
         D5Qy1+sE1hzBMMkg6ZciRJI0Rg/MHzof6XTkdYO2Hy5WZqXhBNpygnSzk0vIv0e/x2J/
         2I5bUZOmVQUDdpnA4U5aABouXBq4TNE9SOyESYaJJIrSdWeoZGULfLQ/rV2DuhuYuwrN
         PKSg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797241239; x=1797846039; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c75zTdz/bobVphpdfmLF2+5zc5Iz0lBveM/Nex6JFvE=;
        b=iIGf2o/gFajDr1EkoVogtshiVvV3QhmpTxrtueAw9+MhmPbbQ10HdU512ffRrZNc3t
         T13vuoTSyiieauBNkvcO31aPU5Arq7Li6auvJKpYvelJncwJ8DSxcXAYWyhvhd9xFY4n
         F2hqTk2a/vYAS5Bp1nAZoiZPfnb4lG3XUjLWP4XbtFYm89Z8ezq2fTApDom8LwK9Lat0
         RCcw0Uy9/uG8XNBSuqQnKwpltJih4IuGYleuErWKIpdFuRBR3raTdflOllvKHW2dM40B
         BNGUBP5mr8/Z7/68s9B8xHijEHBH7VYbQeMqRPXk8lG4pyNqbNtvThNK9Wq/STz9Xrcp
         jI/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241239; x=1797846039;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c75zTdz/bobVphpdfmLF2+5zc5Iz0lBveM/Nex6JFvE=;
        b=Qao1i3aM/K7qSlcim4AAcjEU0aaTwOuTBR7LmOCJiP3K2/ZWr3iy1w+nDumz0bVQGo
         CafJ+htsst9d6+X3gug/aOy3xaWsSpi3aRljbvWNQ09Krl8P/p7F9/5puHpxcCx7/rlR
         TKZEAGmLZszkRUqAx/YDoSvA+Fz5XqiEClzPw2jwHp7CgAK6g/TOhqBi0V3KTPpNdWz9
         Mr0snRlkouIEu2rcWcXXkwYhyTQa1uv4Dc45zmiaH6d6a/zf7V/wfa+Cl3yUaEKR8fwy
         SyZib7Gn3eIuIKeqMqhF4Glb//7X8GRgjJSUu2e+cSoDYUxO6LpJo/ERUX5fXCCKwCLk
         xR1A==
X-Forwarded-Encrypted: i=1; AL+hErGz5yGVzxlxwpVcAlE3PRF60t8wADb9ilum+5BRokgSu6dHdws1eE4G+5P2dlgy2O9MD71musvcOMuF@vger.kernel.org
X-Gm-Message-State: AB4q+uEY01zij+Wo7K2BKdK+yBqsvXIXZhcqCfm3LaDapZDOPM+n9QzC
	owlMj9Lq8QzXg3vhvRJiYFx/OrdP2MIzHL3BkTKf0uTiC97QJHVouV5xZr2Fb920/ghfEDA32TQ
	U24C0ZDzoTsG9zgv0ZOXMDS2yofHZS72eXHlHifU=
X-Gm-Gg: AZFdTZeY9kvzfMge62olAvwtS8PPADs38ZgFbGX7knkQZwQpfjawCCiCBJvazF8a+ek
	xKwHJzJ5xA1vekM9B4MQokS8OMUQEKuvF3SE+9CJLIZOgOLZderaCuoWHrp3xEtrvgTrueTiUFT
	JEMDRvzqP5UoVEqyWevHSndgg6E6rt7FUc9W6lZn2S9ikGVS+wVLCELeQ7fZbeuiWooLeQmvbuo
	BFCv32krQE2cpcVq4zrmTaYbextXlmshN6DBfDrjvbmy7Q7EQU1nwSwl03oJaFVCzhbNhovvmDN
	EM+E+Wd2Gdvf0yroeC8hX6pzjAyuylCd4ycqERocPC8jyc/v76YO1miRtfdRYLn55A2iP76doyg
	U0HleAmvEeVwcb5Jn5abxTViYkHQjNtOWjInXr52FjA44djXHJ2TaKR1wsdThoXWysVIU3Q==
X-Received: by 2002:a05:690e:1699:b0:680:3741:9723 with SMTP id
 956f58d0204a3-68067cc1d69mr2418142d50.3.1797241239129; Mon, 14 Dec 2026
 01:40:39 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-max17135-v2-0-83c7d4e04dba@gmail.com>
 <20261209-max17135-v2-2-83c7d4e04dba@gmail.com> <179685379814.65207.2456386783788588697.b4-review@b4>
 <CALcvxfGgeYzXB0hpvrnk83ByoaUBm2cgsS3B_BM9wrLStrdb-w@mail.gmail.com> <20261212182723.10b9f120@kemnade.info>
In-Reply-To: <20261212182723.10b9f120@kemnade.info>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Mon, 14 Dec 2026 10:40:27 +0100
X-Gm-Features: Aa3M54q1lEQ7O0IYCnLCfNnbn-JRu9n-2XKPdXQW4tSP9_x2cb4K0FIxs71LWyg
Message-ID: <CALcvxfGBD_fB49EPPpn7M2yMyCBubHCV0fARYP9LAeD6Do4=Kw@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] regulator: Add Maxim MAX17135 driver
To: Andreas Kemnade <andreas@kemnade.info>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	Pablo Mazzini <pmazzini@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 6:27=E2=80=AFPM Andreas Kemnade <andreas@kemnade.in=
fo> wrote:
> There are differences here, while FP9931 and SY7636a do not have
> calibrated values in nvmem. TPS65185 has.

Thanks, good point. I'll use the TPS65185 as the reference then.
