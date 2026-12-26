Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798270536;
	b=4eyoZfI1TawW3qLijm9IdU9KemMQGiHSdAMTlS2TP4PLZuShEVltCYFY2jrAtYxrm76o
	 A3UCdA46MNzUxiaMpu788Wc6IFkvLcJHOHzJt1SBKQUPjbgOSReHbX+iuAl87r6TU6WC6
	 ZUXcdjZdUctID7Btlox21AeSqyIvtp4NR/i78V8OdbL6v6IVUgpuqLS0INi1pAGby6eNL
	 htVw379fUG4R/WYTJI69NIwg/cQmdvtPQRZUh0oCEcvZWOJk5BhhwWk4B90y0iqjoArEl
	 MtxA7h8ZZizlVK4f7qxHSCNpJdevEx/j28qWnJqCJG+zz5SSCPWXDN9zWsbvrA0d+9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798270536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=iV70EwhNgmVz+JjtHNEIpabEjapsjGEvCgqCCuH67KI=;
	b=2SDsMVUzB3NynDXki2cTU9FbVuyztknoFGClmtIFLarBsDd8i3vxY7F83KP2NB5H1ItU
	 H+WGFdcETACSRQPhkz4eJkCFqQzobDTVewtTjc3vBQvfYPB0WYww5zLw2iKqlI/CVRHOc
	 jKY4gq9xSbyxm9XucZPxs6/yxM2yrn6XqpKM+qdM2DlBfSZX1IA1yxZtI8GpayvSgcEEs
	 3a0yxDMEMiXWXwk6/0lrgHgJ9/QGDJZSQRbggg1kRLj4m9ol3O9nwUsC7aP8ljEU1+MLw
	 2UeKrDyRXnxAiVTiY6r3MJYqjPsoskqRqA2C4vYRKC9uJwAYzV7MVsR0Jr2exMiBD/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FUCANMvK;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 235BC606A320
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 07:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 235BC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FUCANMvK
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso24606635e9.3
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 23:35:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798270534; x=1798875334; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=iV70EwhNgmVz+JjtHNEIpabEjapsjGEvCgqCCuH67KI=;
        b=FUCANMvKa5gFMCz/OvSFtyYGIjnwU5PKPyF5gwh4PpxYBGcO7oUIPHXvTcbJy9QYzQ
         h0+WxSn4/Kv/jy4JyNzDAkpYbpFm3s1/0dX5u/u1LPjAn0ywdiOiqdqRxP9bF+8QYngQ
         1mNW8BvI2z6+xk6uUz6PJp89CVLgPxvXog2nsiw9MwRgtuiVKSvW3+i2rkCcDlndJyQz
         f17Ssf0AFXrR52lJekdwwt8L3QmPqSxTEgwdry+cQKk02isgKC0FBB9uTHh56w79IQcS
         EIYZFdi/6fbIr780NRX/Qev8bkIwhaa/1NkIpH+/wMoCD3mAG+Ot9ncHeJ87vPUGBodI
         G0wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270534; x=1798875334;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iV70EwhNgmVz+JjtHNEIpabEjapsjGEvCgqCCuH67KI=;
        b=qSj83F8xJEwcg/I19fNfDBvCOMN91kW8vGHtKYR4FQi+NJeflhAllYjjEoS1Raq6eJ
         AqdF+80lyUyhwxyYsu95OUq6hD6W85I7OY8y+W2b9g3AfMUtmwS1ldarKBkdtsfQ1jGI
         fnae0HY4okczNQR3MwtxjSj+ewq7AQPpnF/SMs1jo9GAr8PQKlN8BBkxfavcKuvFHVNd
         w+pjRS7eOeljhanpzasVTV3eo4ml/t/tf1xalbh8cBACn2N5S8EJ5v0mnFo/rv+/NWGE
         1iNbxWt6tiDzAvX+jFrzpHEXS+CsV7lH5tf9+PLPcEfF4U0CHQxvuWkwzTIeJ9P/gQ2m
         KbfA==
X-Forwarded-Encrypted: i=1; AL+hErG9Pl1pCQ/YM/b7JyDo5blS1xtOAmdI0Y4AJ2wEQUeWq2ZDkNxfHUWJQG3uY+oVptlrvFjuhY5f2Ydg@vger.kernel.org
X-Gm-Message-State: AB4q+uG/9y8LvYfFQPIWVHJMrIJhSJ1DbGQwYhWa/VWqEvcEFXtDx09g
	GTNDel7/RsHGDeveqq4xZv9fB/1wo3ZuAFxT0MkG2k/UyOu730oCz0qUI64iRCEPXWE=
X-Gm-Gg: AZFdTZfMNsDrpexcfXw1K1+Dd9MxVtYSLlIft+hQybpUXVab3cMOCby7qELTttUhLy3
	4YP2/VoQiFok3C1FiK0kUB3lOvL05xq445N3XY98gv08jzNqZ6kTBth76oz77mknJBF1xm56KKQ
	FfNctWmL5Pd8KefoYJtHX6OvjXlwqLox/3VRpIJ1OLtPJqNer1AtzOEfur1PEbIO+CGskZHkE8K
	GuWp3aYx8HJy0Ynb6IyK7qb+lrzXYOAxKfVZBRYSY/cBnnCFxA173FyxePdNyHumG2MBvX3b8kr
	Dep8rxVhH20e+qBEgJkpqKH+C+uJh0CmVz2krJdon+GgU5lraaTnv4U1LZXBFFxAgoBd4u9xLry
	Oo+sQcX8BJBcJHatb7o7lhW1iedumLhIZgWQ0EMEKiQgE4s5qfJBGU0MACzrJSLHXIZnNtXlkWv
	8rXhu8MIGi+xZd9CDkRZdU4nfEU5mT8T4gXhnD/EX26uZdY5JOGabFpgXj8EgOeV0TvAx9XkiH9
	Uey/BmL8igehCyA74burdl3pnLM4/MRp5WvUQRvzywi4QtqBpydEUhAjjzmRLiMnvfJLznv058D
	ymVTXciVhBa5iZ0SyGJ3ybJrlDAhIAfumokzyhvibxGeiIyxz4GlV+/WGs9uf8byomYL6OFuwnU
	F
X-Received: by 2002:a05:600c:c83:b0:4bd:a3fe:3ee with SMTP id 5b1f17b1804b1-4bdcf8ba123mr226606115e9.5.1798270534557;
        Fri, 25 Dec 2026 23:35:34 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm483838025e9.1.2026.12.25.23.35.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:35:34 -0800 (PST)
Message-ID: <e51020888cd229189467ef0e195d6d8e5bd6b4b4.camel@linaro.org>
Subject: Re: [PATCH v2 3/6] power: supply: max17042_battery: Report the Age
 register as state_of_health
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: emcp@enser.io, Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
  Marek Szyprowski <m.szyprowski@samsung.com>, Sebastian Krzyszkowiak
 <sebastian.krzyszkowiak@puri.sm>, Purism Kernel Team <kernel@puri.sm>, Rob
 Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Sat, 26 Dec 2026 07:36:24 +0000
In-Reply-To: <20261224-b4-max17042-v2-3-56e1d576995b@enser.io>
References: <20261224-b4-max17042-v2-0-56e1d576995b@enser.io>
	 <20261224-b4-max17042-v2-3-56e1d576995b@enser.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-24 at 03:28 +0000, Erik Peterson via B4 Relay wrote:
> diff --git a/drivers/power/supply/max17042_battery.c b/drivers/power/supp=
ly/max17042_battery.c
> index 9217942eb59d..6c7f53dc31fc 100644
> --- a/drivers/power/supply/max17042_battery.c
> +++ b/drivers/power/supply/max17042_battery.c
> @@ -123,7 +123,8 @@ static enum power_supply_property max17042_battery_pr=
ops[] =3D {
> =C2=A0=09POWER_SUPPLY_PROP_SCOPE,
> =C2=A0=09POWER_SUPPLY_PROP_TIME_TO_EMPTY_NOW,
> =C2=A0=09POWER_SUPPLY_PROP_TIME_TO_FULL_NOW,
> -=09// these two have to be at the end on the list
> +=09// these three need current sensing and have to be at the end on the =
list
> +=09POWER_SUPPLY_PROP_STATE_OF_HEALTH,

The comment in max17042_probe() still only says "CURRENT_NOW and CURRENT_AV=
G
properties should be invisible".

> =C2=A0=09POWER_SUPPLY_PROP_CURRENT_NOW,
> =C2=A0=09POWER_SUPPLY_PROP_CURRENT_AVG,
> =C2=A0};
> @@ -392,6 +393,14 @@ static int max17042_get_property(struct power_supply=
 *psy,
> =C2=A0=09=09do_div(data64, chip->r_sns);
> =C2=A0=09=09val->intval =3D data64;
> =C2=A0=09=09break;
> +=09case POWER_SUPPLY_PROP_STATE_OF_HEALTH:
> +=09=09/* Age is a percentage, 1/256 % per LSB. */
> +=09=09ret =3D regmap_read(map, MAX17042_Age, &data);
> +=09=09if (ret < 0)
> +=09=09=09return ret;
> +
> +=09=09val->intval =3D min(data >> 8, 100U);
> +=09=09break;

Unlike CURRENT_NOW / CURRENT_AVG, this case handler does not check
if (!chip->enable_current_sense) return -EINVAL;, so an in-kernel
power_supply_get_property() caller on a no-current-sense gauge can
still read the static default Age.


Cheers,
A.
