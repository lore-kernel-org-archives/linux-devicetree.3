Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798821413;
	b=pAbhYrfYFQ14JLacWcCYxSlAI44n2Ydk4ggN/7sReHnN1z5ipxZRxqnpC1u2386c/75e
	 AqP8tCbZkc1BzpcWX3BssH9zRGuybyaOB8psF2bbNaKabhXLnoQ+m16p0A27re0hq94gM
	 QCuFnJUOfy8aW3Vxn6U2/r7MljzhVeTjwND2ZiRIpQIp77/prp9RqIgdHhHssGlokdrt5
	 lrO/u2MhT1fWv2XzHy9sz7f/5DGHeajqlX9YCjxdgopUb8Nl6EmvLl+2FVbESVEewV9g4
	 0PAL2U/AWsihuArWN7tNiZcnhn9WlFFvc+36lnZyFdy/F1f9QrotFg1MAHWOEkQzJ4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798821413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=QGM56Y/AuLWHwX258MAwzJr7P1ICrB2dlbqytIjkLh0=;
	b=AO3l9lRYsk8YEDjlYGmP7UGPM/kTmqGSkfreQHzJrzx2XLb5uQfoO24tHFW5EdesSMru
	 r3B8pmIC6WZ6/48imPfvq4CRQZKDCH/qfQ9ntbp3amA0iGtcV/vSydohR2ilK+OP4KH0U
	 vJPn1taUGoS+dtlP2ZUH1YlGbYDHYTGEHNHiuW7Ax/0sY52ohUUwU3No91g5kjSJwa7x9
	 6ZH3tU+LSBOVGjdkkX+8j/I+18IvyAWWYssTma8563kpvgyTDdVnDVtmfZiX4ueBSWLzM
	 GHM3A4BWwcTY022plx4vZV57AZMzjCnXfMOSdKkRYnHVGr7q00AUZTF24GDAD3JryYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HqXy2jLI;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 448EA606A31F
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 16:36:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 448EA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HqXy2jLI
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so4647384f8f.1
        for <devicetree@vger.kernel.org>; Fri, 01 Jan 2027 08:36:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798821412; x=1799426212; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QGM56Y/AuLWHwX258MAwzJr7P1ICrB2dlbqytIjkLh0=;
        b=HqXy2jLIjS3kDMsiqnldq8FjdxbQ4q/9xpoowrCoRK3OrMiu9q0NCvKJQddsAaJvyd
         uNDcR/IIeOFbqX2GhWJEpTddZ+5CvxHcDZAR/maNLO7ivqJRkgaeBKHBBGhPOEbqURKj
         ARHV5AezFu5OgDyTTvtuDFMq1e0Rn80SK5NgIFCppYo/PuwoJHtmIpsUjV0L30bX1bIc
         6FVExELCZUWLL3hL+bnZ59LR4/PDdw/d7k2Qo4mV3driuOI2KlnwJO6zjnq74FW7Ls25
         r1n3w+ybgQLvwzS8k9KgMnoRidhwRYx74wTj2AViDu4DlLPwr9wMNh4tArmwzVHXnCq8
         eYiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798821412; x=1799426212;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QGM56Y/AuLWHwX258MAwzJr7P1ICrB2dlbqytIjkLh0=;
        b=owUiwklIm3nYXOGwJJWkTlH0EXQTBuQOHw1SKbYAUZNsjovKCm8NkuE2iqY46x+qRG
         D+AFqvlXMnSufth3TNtCyblpnkDYkS+8hAcNFon2Ezw+IPha88iZy3HR7iOXzU8HK1sn
         qLpCA4jiQjlgK6ib6FFQ4XhDHLHoBcypJRwy85ADgvvyn7rXxH12qiwzuvBfyd11k4ha
         D32v8gKg0wusHIqQyIFtmRfsS/9MiRwp06duTPQGWvF1DTZopHalMlzeuWJ63IstDZEe
         lLPW1mR23RZmNJWODvqGcLKGu0rTYUCnGnHoYWrQNGTs087+ycUqo0wi25JHLCEpLvve
         5Q2g==
X-Forwarded-Encrypted: i=1; AL+hErGoGzM4HBJtDkRhglFWiFLEg3+2zBprRQTMO6xdDux1npUneNrYU032z81hrmbnDEvwoPMVpVEb44rD@vger.kernel.org
X-Gm-Message-State: AB4q+uFvnZzUxm4YfgBRjU62E716bkAKMXwlGhOukps5yph5EiKCtc49
	yuB29zM8OxttsIyKud9Q6xV455WILJ0IzLFetxle2wbHTjK/XqSB+O/U
X-Gm-Gg: AZFdTZfCL+divq+L+ohRt1RPEbFHu6AmVQ1hkzqXvCGltphuOp0PSIhuOFuPi/IBaZY
	NH5jB1AUBHV9YAawQABwUwlwYIvxsVx3KBnZQUvHT6IJapgSyXGnKvG9KnSetjs18AkZ/1ChKGx
	e8nir8Md8ztbSDr4Y927ZSegYPvcZAFLiDgkcysYu5A+yFx8duvBlJ8NlJzpX3AHlnVUUkAQo32
	iHaTqls1OW3y5BC5HTrc0x8wrsP6TBZPYJZwd3snrEabJ0bF7GBCMCAwr4nsZwGItOq+956ZBUl
	RrtkWyo1bl0Jj6YsYh23iBtqGWRMGK3tvsltxUDOx78MMybSFVytP0Z+pQ3lPOJtENK5vgGkThZ
	8Go2fX5wQno0fuCWq6z0aNtljDrBjxpkqaIJ/niK2+2C2cjHvPvxfpucE9uyocVAAn5aDl1AjT+
	AxVWhjzh3eUoLtPRJoUETQcw0j0j4PgVjzfRFJZPTaPG8FX+n1Z6dKBO9eJ4Fo5S30QWQ8xP2Xi
	l2joMOcAo6jlUpyabutF3zTYkqKzhE/Pugtk5ciJxahZVf1dypNefsHF40szYE/msGMP7/zcfFr
	JUCGpE7o7pveIUZqBspmP7hlEVxd+EtOHfNaV+itROo+2EMtnvTeXEpi79u6GH+gH9VkjPTBDSr
	o0T8OPdz9+UbqhO167EY5123+pZfXSdhv5eR6cg==
X-Received: by 2002:a5d:5887:0:b0:4f1:5df5:4fa9 with SMTP id ffacd0b85a97d-4f15df55293mr35922039f8f.13.1798821411392;
        Fri, 01 Jan 2027 08:36:51 -0800 (PST)
Received: from [192.168.1.11] (a109-51-194-97.cpe.netcabo.pt. [109.51.194.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ddb8cb2sm58026461f8f.28.2027.01.01.08.36.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 08:36:50 -0800 (PST)
Message-ID: <d20d46776a750eb0e5361a7d346bd8a9f9aa980b.camel@gmail.com>
Subject: Re: [PATCH 1/4] dt-bindings: display: panel: Add Samsung S6E3FA3
 and S6E3FA5
From: Vladlen Grachev <webholt@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang	
 <jesszhan0024@gmail.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>,  Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>,  Conor Dooley <conor+dt@kernel.org>, Bjorn
 Andersson <andersson@kernel.org>, Konrad Dybcio	 <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, 	dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, 	linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
Date: Fri, 01 Jan 2027 16:36:48 +0000
In-Reply-To: <20261231-conscious-quail-of-artistry-44f82d@quoll>
References: <20261230-op3t-panel-v1-0-86800fa5ea80@gmail.com>
	 <20261230-op3t-panel-v1-1-86800fa5ea80@gmail.com>
	 <20261231-conscious-quail-of-artistry-44f82d@quoll>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-31 at 11:36 +0100, Krzysztof Kozlowski wrote:
> On Wed, Dec 30, 2026 at 07:50:17PM +0000, Vladlen Grachev wrote:
> > +properties:
> > +=C2=A0 compatible:
> > +=C2=A0=C2=A0=C2=A0 enum:
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - samsung,s6e3fa3
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - samsung,s6e3fa5
>=20
> Missing actual panel compatible.

The panel model names are not known. Would names based on the phones
be fine, like samsung,s6e3fa3-oneplus3 and samsung,s6e3fa5-oneplus3t?

> > +required:
> > +=C2=A0 - compatible
> > +=C2=A0 - reg
> > +=C2=A0 - vddio-supply
> > +=C2=A0 - vdda-supply
> > +=C2=A0 - enable-gpios
> > +=C2=A0 - reset-gpios
> > +=C2=A0 - port
>=20
> port should not be required, if this is DSI only.

Will drop it in v2.

Thanks,
Vladlen
