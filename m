Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797654642;
	b=TGjQhrc39BUDh0Vg8V/oEK+7vPx2m2Sa5Ku2taLaS17OxqP0Bvag3WRq4fffGfXzhdq9
	 WsFdak/PkWIqRq77adlVLpgJCthYrAm4h5ExmEvAZLwmpvdhK5aSbgpvHHdhj+qn3C81E
	 a4SE7ohbU6VsXEalijBxAsNcBWTYianfutZY9hWEtOKDxGiSTloCJX3t6d/SxIos+6qt3
	 2wZFC/E9JDrbjFvpHmspUjpor2sXKYJwN1bXlHWq5txDd0CpG97IIfoudDems3e0XTmo7
	 SQlva4NXQWyWJFFSjCD1TcFar/n9p43xoWQqAdvvn2XuthYPQaifn7Ctsgt2GSbEFEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ikYqLiLRxpTGzaYD+s05oE/qBvipZR/hHvYbiKrth8M=;
	b=Yoft/xJf+H8cYTf/IgwGn1f8ii5mwpCvkXULro3Kjgy6z1ruXw9W4OMcFb4FWWO7q/B8
	 J8mbxJQL+WT5InZ7Fwmr2NSwWUmLarb3c2lQka9BRK3C7gOAUJlGjjUlPERhAU3ukLfmg
	 tSxra1Ca9dLepEKKY9iByhwM9krXszfvrvvzFrFtf+o5dsNp1bUJ48tPlYGkujsY9rEyv
	 DP5KKzToIIkTaSmgWRlRnAswXe7sBjRbigP7K+XS9olC7dFqJEo+2Ww4KNrP8MJk9+M0p
	 R5syCdxaZH5zGj6+xvVdY1Ah8we2rLKGYTaKEZmBbAj3AbfPdKtGqPRegse+KQ5I0pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHGJ4opW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B54C1606A32D
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:30:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B54C1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHGJ4opW
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3bca49451cdso16225341fa.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 20:30:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797654640; cv=none;
        d=google.com; s=arc-20260327;
        b=GoLWawRBsLFWwVhOESFMogCVCXOCCSVr0EeipzrKwa41KVveURRMqzBXatr1oemzUE
         b+VKQg12Ci3WAbFYaaAej05oKB8FLrr6EIzDfFsNbEf3bNfKQTMwKNJEnOL5Cfq3Xq1N
         P/e2G++ZIW4SaRn/Ncqrf3Evhkov4rOyIIybcz0FIOxarZoVdmP54nLL4b2vtCKUEoHY
         H8hs75fR8y/thngPajT7p6OMvxu/rrR4bhpbVKPgTMtaRCYHgO9wZT4gQl4j3JGoB64+
         J9AHLa1T74+UxlWxPbS3Pr+1M1du7ma3HG9Ep8Ckqq9Cbp4vymLk7kD5jL2bsRKS3kBv
         yYWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ikYqLiLRxpTGzaYD+s05oE/qBvipZR/hHvYbiKrth8M=;
        fh=xqpDmBjZoW/1fjbQswYGW4fJ9LJua3NZudL/KjHBWPs=;
        b=kbrfKSzO6R4KQZbcYznojFIG9fs6e4wocldeAtUw4gwRjOdYTBETAbhPvoy+8+Zt0q
         AeLpnHKqmvgHjuy10CvxicD61zAuB8uJgzN8hSs5i2oVygx+RD5ImuA8Xa00Sc7wiltr
         4ulvJxXuLa4ru1wC+fIbAVOXbUlSu0SFhO5Cc+mMrvG4LMRs6UpFGuNV42IfeczKNK66
         Vo0MZne7JVIxanrbpxQGaVKEHLhmX73KdmwHp60AM7Tl7NwPMXv7UWPbLLygLgedmAOO
         i6KQ/o0aJuTolSdeMh3vnW6ZjCNGTjhAOO7NF84fONfZRPfCFybix+vcL5fcdHgTpAik
         exig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654640; x=1798259440; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ikYqLiLRxpTGzaYD+s05oE/qBvipZR/hHvYbiKrth8M=;
        b=GHGJ4opWGZpwb94fQ/A2Y4AGMFJCLGX4zhZ9OAMnVkUin/qLZBet2L/5CZgrwfi2Cx
         ls/vyR9THQ36h4ue1UNWuOsjKXXzt2kDdm/hMqkjcWHDiYnzBlAHww5iCtf6U1YuRAx0
         fzNZ7REgcpvxE4hnDpqlcvuBml0Hv7TlZdXz/BIhysVTOJh8xGm78/cdN5R6s6cZeSRd
         RdtDGgLuLkHnclDPn9QXRoYf7KkgHQIf+BTHR1q9HWUTALEjc4c5PorkA3teI/WUlA3H
         0wjFbRcE6h6/gh22e4dTr2ZJKgFELYawp3XIKz/xqps5wYq0/Py/r0su4scz6UScUJDx
         Irlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654640; x=1798259440;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ikYqLiLRxpTGzaYD+s05oE/qBvipZR/hHvYbiKrth8M=;
        b=mSB/PSAZiL0yF/xPiwuj9+ikCkzK7dO30NY2lDBsdL7lenRC5POwrT4ovyhcB6texf
         WnfDf8xCSJdaoD+HXejrzZDNk1v5wheToupfosdVQhAm/BvYmQjvAKv8OL9ctalKRdZe
         r6srIfgwKOLX8VteIMn5nkQxcoDN9fwJSSBl/KNz8A334rEhEiUvbGnyVpr4YUdUlUEy
         gkyxO6WcjOZ7uoqpkSDqUv/vePYVMuF+Ew7ELJ9kitdvRAtTMCtSkF+8mc7ZalnJAud+
         Wsxe+4cQMXF4Fy+UCGDWGW8sK43ZHXWeoeO95u185urH/JdWHT9XYJZIXRcF3rCK2Kdg
         rryA==
X-Forwarded-Encrypted: i=1; AL+hErHq0t/dVdC6JuqSt2+JJFxjT9J2B0eW1KhZuEt/9w3kuMU5ykq834e04b7LyofHXwXUoq7DZXRsorLN@vger.kernel.org
X-Gm-Message-State: AB4q+uGBxqZoeup8BMZFeGcZeaL6sX5zcT0hg213CkcxgSBRN/UhF8x0
	9yGRWXNkYg+vS9iDGdCHwp9JOfdwM2sfh+b3Bo0vHJdy6R2XHKwUD9tHEh3gxvRMqHcbQ5bpLXY
	fwcHe4Sm5NxmKUnFRmaRCSy0CzFA/YaQ=
X-Gm-Gg: AZFdTZdmUN0XUujvaOVtvAS+KM3PNrKTF8Yyrg93VaxZ2j8heOxouO/+L+pNPmyBBZx
	WSa/+ExFnl1x5Ks7nqoWhoysN9TXV/buEuN4zNjv0m8boliz1fLHBrHX6hbm59+47u0SYCJMdY+
	dJuf4lAczhCh0O4s6g7rcCeLv9Owb0+JQbxjtepSXh2RwYvsuZmdEu5lYCtolVtT8fXL30N7W4J
	Lf9SCbX3OLjk9nDOiYMVgk1LnM4Bi7ib92kuWA3VuUOuBk+sBbU3zk7IkqJ5hhLgFwwEzzbq9e/
	ycSUMc8wxswKPbJ+zkXKBD477OAjRsGDVZ3Mo2gPx5BdET0HgOhKmG9BoYTdC5LFHvs/97MsWeK
	YQTYLgRDkmUjIwgi2aIEloDRB3VYDZcGYXmPL6Kc1NmIAqiQuoHNvjq8qCajn0BMj4FoNjrK1VX
	u5dduJXCs68iKXKxhrJUY=
X-Received: by 2002:a05:651c:3136:b0:3b0:2257:511e with SMTP id
 38308e7fff4ca-3be735cc149mr891191fa.14.1797654639927; Fri, 18 Dec 2026
 20:30:39 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261029205751.3513474-1-holofermes@gmail.com>
 <20261029205751.3513474-2-holofermes@gmail.com> <20261030-dynamic-oarfish-of-dignity-feaef6@quoll>
 <CAB3Lz5a67uvP3+1fXd8iUeJWzH8wUoPdauu8zVW4t4KXMbTN8A@mail.gmail.com> <xlv1wlqgsx3g.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
In-Reply-To: <xlv1wlqgsx3g.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
From: Fabio Piparo <holofermes@gmail.com>
Date: Fri, 18 Dec 2026 23:30:12 -0500
X-Gm-Features: Aa3M54rkqVijroQgNs6QYTQQf2rD2XbVp2rzF4-nER6MYuwbz9r0ALxg3681L3g
Message-ID: <CAB3Lz5Y3h-xTo6wBQYoDb8xEU2dCjyhKf3Wwcf5bwWZWzktORQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: display: solomon,ssd132x: Add col-offset
 and dclk properties for the SSD1322
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Amit Barzilai <amit.barzilai22@gmail.com>, Mario Limonciello <mario.limonciello@amd.com>, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Javier,

Sorry for the late reply.

On Fri, Nov 13, 2026 at 8:02 AM Javier Martinez Canillas
<javierm@redhat.com> wrote:
> Fabio, I suggest to just drop this patch and as a first step just
> set a default_dclk_{div,freq} in the SSD1322 struct deviceinfo.
>
> That way, your driver changes won't be blocked by the DT binding
> schema changes. Later, once your driver changes land, we can figure
> out what to do to make all this configurable from DT.

Sounds good. I'll drop this patch in v2 and keep the clock defaults
in deviceinfo for now. Once the driver changes land, I'll start a
separate thread on adding the refresh rate control.

Thanks,
Fabio/
