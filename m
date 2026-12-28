Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466058;
	b=Qmuh+ZfrcLqw1vTIYCZ+4A0gwCsC60Etvzah52vZI18v89W5rD5TTF8W3+U9PtZoFNHC
	 CsAwj/XqwJ1HC1fE2bn2tgWvZrti6W30KA+Fwxrqy1jaNNMTXj+naOzC84PhiUTHLnp4a
	 zWmFO+dCkQOSCm7rDntEsiy9oC8+o5iZO4BCVfrdbmvF9im8QcCCszF0bs/Tkchc05+xE
	 M5iYMotCRDZJR32AeirR5Q+KbwuUWRbY2yxljBWYztOV2Qc6/zx9VLsLO+9Ll2M+CTc2E
	 UjAwXsb64grhCw93qg+1gedEB6nazrvEi2Wg+Wl2xoMvs1FLKFmrUtyqLjY2qb1QJdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=zpHFbDx7jMWuwyfaVRYCAeovAdmDdO5qrU1rjFJCfcQ=;
	b=jZ5VkMfgNMJdpBoWVZpRRrKShgTWKpjsg5M2eHtWWnvFFqXPPG3BKBzB9TGIb2xrAkNy
	 yVJKMkcWHEd0bZ6bQcWprchI1n0GCGc1Bun6tmZWWohaBaIqwGGoGHIgY+n13alSEkW70
	 GX3Rc4NS0hibOgoB5NuGJMHN/Dwb0iPtMSzr2fg6/fU5CS49DN0RFAYawr9m6gU9II8OF
	 w3gYY/o9fEwCRkFYJJdobr7dhKpUd6gFv3skDcrbeKkfZ+qrmKeDgSjm8taQVmbsANTxI
	 oSpBT8lm5fcVFo1JzubNkoB+qDiEHLMudYzlU2HeDI27+Ka8s4PM6AJRCkyqtXH6pfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T4qWPf2F;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C94606A69B
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 13:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13C94606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T4qWPf2F
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so1206225f8f.0
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 05:54:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798466055; x=1799070855; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zpHFbDx7jMWuwyfaVRYCAeovAdmDdO5qrU1rjFJCfcQ=;
        b=T4qWPf2F7qoJkZnBgtkq8dYQj4izvZT9cYBpOfFNYIRNVq3ERUx/c31uSWRXASYiw9
         6vtT7ZQB93DkMDjj//duHZZg81r2E34PsUjgVfOi0VjuJlkIv4D0xVQhb5ulaeVCeQtC
         T/tYAsP3tsKTdNBlAga0pL9rvFH1m03WX4q+lOLYb6ujMn6lSi0UFVDMxexjGca0G86Q
         F4zVdyyVDD6grp/9/enpcG7wmr4d8eXqcf+pC0/1P7biH8Us7YjoJoO9E1y6nem0BGV2
         T9sd+2/0jIYmNPHqajEVqEuTnky4w5sZ4aEZdjXrYLsfbznVLCbSVBIiWePzwNuGRml5
         Cbbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466055; x=1799070855;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zpHFbDx7jMWuwyfaVRYCAeovAdmDdO5qrU1rjFJCfcQ=;
        b=aebjiDZ9oI5IFPB6GjgDY7zR0NwM7NNcse4MCZs4m81nZfxh6yuuFGQN9Cl6/85ml0
         V3oXg3Dr+eas32oiIZNqlsfzPfGedxYhFjKHLWlVyueygLy91v14lXkFh7NMtmf/7yMe
         CS0Hn2Kk3lXW5i6vOjuOpNE3O468EOcjl/bRssbZKokjt6Y7OkoKRefJQ+vU0tKXHHVk
         F5S4J8j/JfW6MBfCOFZgQChn5dUUcoD+bCx7Enl6vE0O1HchM22p5hshqTbrKkt1wtNJ
         y02mD/dgDSnnI/itDzYHRlpBq889A3ua1ATTwTRz4qmhTnY7oEAleVxa7JfM4I9Djs4x
         P9Gg==
X-Forwarded-Encrypted: i=1; AL+hErF8siLgtH36ELeNuVpTcbk1DTtcVxHbxb1TS7VUdgdp5z+lzP3lmCY5thEF9vNUu8magviN10LOQ36b@vger.kernel.org
X-Gm-Message-State: AB4q+uGj/gQ9bzF1Q+2XQKL7p08/1Pv5vZ5G+CJPQdo5wmwma4gV07s8
	yHIZMTdC+EfI7x9EpcjuF3C8SyXxPikWBFsaN1F384Qz04qraye90csYhuUmzljdCb8=
X-Gm-Gg: AZFdTZeKBc+e7KMSZ/qahjCktjZIzo0AkVMmR4oe3i5dpsfgfPdEUDyrhInsR7EclZ2
	jiUVeTkMP8gViwN48UeEawNCHPL4BHwMFto0zYTqqajaAJN6SVxtKbPm4O84eCj+/zKFTOj6nzU
	ASXuun/TrR0OJevkL/g2sSS0Jza45iw8R6JD8zRqa7kxF4FHztZR2r+4QLnDZzx0EWYYx+6ow+v
	3TQR7gfaIk9DjHj8ND3HBWwy09m3SNeN1dnmIYE6cTEu9b3bAfAJ8DBSFR4PnSfDv3KiyLpoREO
	7bg6mnsF5aAtJDZY4pb16pokcD3Ljc1UdUkZEvNSZiZMz7c6exK1aKJ4lzamezDLXQBsiZEWT56
	ythJdFa8ALTroeqvnV3h18yQKZQy2kk9YeYWfj056cu1MqiU87q7k2YepoxDJ+d9Pr+4ebQIrz4
	HRs967AmvSbuDfqvGDDekRLD3qXp7QqTJuRjltWdcK5CQx+zcXCl/KMoMS79WqOplnspHQ46/OG
	bVfdyjRNiDR9Tibk687nZ1S+nIExCMnCiDv6AXyGYuxn989PO2NKDJ9NSyPYTkfKShCssLLKp7w
	E+Fs0QP55RbGfzpHfvUOAJnWVdZ5t8W9YONZU9ukna5QGkTIfq0Fol0=
X-Received: by 2002:a05:6000:2f86:b0:4eb:b9bb:6c48 with SMTP id ffacd0b85a97d-4effe8b8679mr30751330f8f.33.1798466055328;
        Mon, 28 Dec 2026 05:54:15 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16cdb738dsm5295185f8f.22.2026.12.28.05.54.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:54:14 -0800 (PST)
Message-ID: <c01a73f9d3cc4600983ac14620982d3f0b541b7c.camel@linaro.org>
Subject: Re: [PATCH v9 5/9] pmdomain: samsung: use dev_err() instead of
 pr_err()
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,  Liam Girdwood
 <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Marek Szyprowski	
 <m.szyprowski@samsung.com>, Peter Griffin <peter.griffin@linaro.org>, Tudor
 Ambarus <tudor.ambarus@linaro.org>, Alexey Klimov
 <alexey.klimov@linaro.org>, 	linux-arm-kernel@lists.infradead.org,
 linux-samsung-soc@vger.kernel.org, 	devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, 	linux-pm@vger.kernel.org
Date: Mon, 28 Dec 2026 13:55:05 +0000
In-Reply-To: <20261228-radical-important-badger-830dc6@quoll>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
	 <20261226-gs101-pd-v9-5-82aed26e3e52@linaro.org>
	 <20261228-radical-important-badger-830dc6@quoll>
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

Hi Krzysztof,

Thanks for your review!

On Mon, 2026-12-28 at 11:35 +0100, Krzysztof Kozlowski wrote:
> > @@ -50,8 +51,9 @@ static int exynos_pd_power(struct generic_pm_domain *=
domain, bool power_on)
> > =C2=A0=09pwr =3D power_on ? pd->local_pwr_cfg : 0;
> > =C2=A0=09err =3D regmap_write(pd->regmap, pd->configuration_reg, pwr);
> > =C2=A0=09if (err) {
> > -=09=09pr_err("Regmap write for power domain %s %sable failed: %d\n",
> > -=09=09=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 domain->name, power_on ? "e=
n" : "dis", err);
> > +=09=09dev_err(pd->dev,
> > +=09=09=09"Regmap write for power domain %s %sable failed: %d\n",
> > +=09=09=09domain->name, power_on ? "en" : "dis", err);
>=20
> Your patch #2 seems to change it, so that should be squashed there. I
> wonder why I did not suggest it earlier, maybe the patchset had
> different layout?

Patch 2 essentially just moved the existing pr_err message. I'll move
this patch here to earlier to avoid touching this line twice.

Cheers,
A.
