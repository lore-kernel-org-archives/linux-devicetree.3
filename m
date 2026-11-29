Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795970445;
	b=JX7n9ZuIJ7bg7E95UP/zmN82GPjh+ND3PMlyecqNMrjIkaREHs2EJZ7NaajAo6YIpcnU
	 l751teEBSFsg4ahQRZCSkaNVcesrM7YQ7Ok0x8XwB+qssHeJgmD/LG+BeLnp0bfuDn2eq
	 dREdyv0dauo5l2t5GgywyIrEkKUpz23EIEU+wDVbqwbrUNaoDXfUNgx+CxfGLftnQw1Cu
	 i1dpa3SlrtS3V6RklGlW3zEVy4Kp6PBwQ48sqT1ILjyoi1yCd788qjWBRoVO/Jn9EPgtN
	 EoBWVjrOgJyKB9+PgUb+eBYhAx5LjVCbjZYv0r+u2ZyRaB6AiQKLYyqMocpwnuuMnoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795970445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/qXwDwnw87+KduykkHD1CwzZQCLd9Ji20aR37WLEpuE=;
	b=DiSt3Mp49ZSMheKYeLmvoxQoC1hKj5MBdYErM5benMXha2sLVjm2H7y6gKhiAQz87o0n
	 iBNlINr3Y/KwR3W5Qd/TpsdGWWKsmp+Gd2d3BQZmXYVsDbY4tDPDVEtu1BRSbrQho9dZQ
	 /9IWKowU7tNUIsvK1Qpl7YUHPFXbPIGTNILikZKqvtdT0+lau9niAesF+2fMsBm68oCBd
	 R53ITbPt1xOfIivBhqVpDIc6cITONrWxkJhhDOoohFCkN8FXbq2fZYfIv0v9C0tL1a8Wy
	 rGjQxeVbIU5QPfDhVxle8x2c5Y0TVSG5vW1D592+LLLsHHZoBKrDXp4mh5kvidwbB0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yILRTYU8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42BE606A31C
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 16:40:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E42BE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yILRTYU8
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38692f62b22so14100638eec.0
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 08:40:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795970444; cv=none;
        d=google.com; s=arc-20260327;
        b=Y6dzh7VK+TJB426+Muwmctbf6fO/eV0wZOifMW+IPn5KliL1SCk60teF/J0J2DaLeZ
         DT3SFryiLE26fPsRlONuHXLuzUq9mhCGPp+l3nbe47x6QH2H51++NoheRVl6LPBsf7cS
         tNdYDFKyKvRxoUhvUNUzjaXRUwrNLFqP7BIcqlq5i7WTArJLVRSOo6+arJE/qJLPseXR
         o5pvG5gfT1S8g5vglEKt+lI4jAAd1wXb/kiWOtwjx5UdqREKA2orb2AuCK3Gr8cRNrZG
         WuBWe5VvjxlPKPAH+cv8MIOTb4/fZh5JOASXHxSOXkP/800XKQDkoJzkZRV3F4/tqOZp
         hQMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/qXwDwnw87+KduykkHD1CwzZQCLd9Ji20aR37WLEpuE=;
        fh=5pdKJI3NaFktCOjcZWI4lhqziS383OlwAtcTLAPnl/g=;
        b=pEPUUxIJEBiGyank03jgFvoLS1P505j5OK09sKCm7nq78jwfolnyj+ZqowMKhXRy7I
         Snznuxb8bWRrp/yDNBujk09MBxbFOhl2mRR12Z0kNdk1KKaSuQSzJWni9YK4mhjcR5Gd
         IA9NcDdp+nRh1UVNfYauOx5AI2O+7os2ISGGVrgG8G7KTlHYi5cYM4J3rvDEF+YBMCQd
         OoMvxMaFuPJEmoczvveDGEBPuEkHHMN4cMn5/NVyXRUaUMkNxO5a/WBaIfjg9fPy7wJS
         KC2LST/D9QxyjbQE0YMm9Sc2WhLvUh9yaxP3wOhwuGYdtIcSpVYltAuqcx293YmDOPoQ
         xC6g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795970444; x=1796575244; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/qXwDwnw87+KduykkHD1CwzZQCLd9Ji20aR37WLEpuE=;
        b=yILRTYU8zcDNqtfFHOHg6hg+z6uFfjcROb83ZL9LXeMudtSptLaktgnDQ2RrADUSBx
         h7IyBvPQfccQGTsmWqrENdBVZFIiTk1Nir0cxJV8EJZWzeYM5iHY70oBxWoZZOB+GhR9
         lCut66FpkJl6JA4M/23m5svwrlVbd0soOwKMVuTbnz2yTyIVXpI/uvViW2PdMh8ifGBo
         yeq/b4hB8MtuPJdSVD6M/X9JfZV9YcQYmPFV34lbJCVv7eih1YC0kMmLpa6HsohXAUUW
         v+SyAo/Z4vlyVNLJeH6tX0D3AYAdp/k4ZGjlQ1g/7UPeVQTFGr3Smpt3Py1zZsF+iwel
         3uxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795970444; x=1796575244;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/qXwDwnw87+KduykkHD1CwzZQCLd9Ji20aR37WLEpuE=;
        b=LjWt8PAvWd9DZfvh6CLNZRJsPZihzV9HdEwvyxU17glk+C4WQPECrAiip9cWSlGCWA
         h/CVeiUTWboY3Ob09s6NJ8fWDBjkDCaG0Mk8n4q1k2dBp3FT3Y9BDvv4JE7fKbIn8yiU
         3EJYZQyNq/CxZafBgJ4PRLSVdPHDBwBTeShb/oPfiGL89BbbwzuCKqjZEsDAxC2oqYRr
         seY6FJmJqUO+xLSsHxj4re4fUDL1gIkpa3DWxq1enRkJRzEiOPRErJLU0iWmufQvOoHU
         FsXlPUHmcztkA8ETd5T7r9JsCu//+4JNJ/4sxAh+FzhXJEe13gFDw0WdqGnNied8Fu4/
         rwpw==
X-Forwarded-Encrypted: i=1; AL+hErGPXZFRhKTzWk+UV9knScBBWgcxZf+MVYT1nuLjNkyEWFX6eAXSX85fIwcAv8MEOua58D++HOhaeSUr@vger.kernel.org
X-Gm-Message-State: APuU4Z/EedUkl4e6BXFXyLF4+fXl1Hq/Tr395XT/Pi6B/zNrvIH7+fsq
	rw2sBr+lAbi2wOncAHLi30evbo61zvuQzYZQTDmETYxBLwdTfvvy08IswsGWHcWjPs6lOclFJff
	fp/2ZzdUYfjrOcH9h6j4Ekk92K0D0SP0=
X-Gm-Gg: AZFdTZcVhM5ACJjgEPQmPmgXKHYeMFBbVFXw/zSEANBar6ULqr0OJLU9M0eLooCHA5T
	WiLJ1GYvwZGRAkQHV4OR857a7DqVjbBx3MJOe9YBlGlEGcNKGE4gZD46FZL4Boidem0Jfv5KhsI
	L7hselloWknouoI03kI2osqWjyGHsoQaVcI+xoinbKO26wJ5SKVDTFJjuJWWMCPkE8ENVYf0xk3
	aCsTtKXKBVRBe0PbLAig8jSJpKUK9D0Z7TnTeGglx4r6jWecPeQYAdIW8tESVW4kDUYA5G80g4D
	DhmF0sIcr5uWEShU/SK98YbV3xZVcBawo4sjIDHhR2bB6sOzLmx8EUPmbShgfydFLopCeiq6G6v
	Eybd+93GxLrjV0nh7lFiQlvTOPF0yucOUZnBCzfVCHniQoRVH26JUolD7rLI6Z/myiPYIAG66o/
	XmJUfLCkMTP6Q5RqdU7T7sn9BpP5zeUw==
X-Received: by 2002:a05:7300:8188:b0:382:61d0:f375 with SMTP id
 5a478bee46e88-3856e63b050mr44820296eec.7.1795970444056; Sun, 29 Nov 2026
 08:40:44 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118134555.195479-1-clamor95@gmail.com> <20261118134555.195479-2-clamor95@gmail.com>
 <av24x_dcu2hggP5y@shikoro> <CAPVz0n2jSrZ+ya=7JgARDRTFZ8-cu=209GGiOK8KYAwph1hGDg@mail.gmail.com>
In-Reply-To: <CAPVz0n2jSrZ+ya=7JgARDRTFZ8-cu=209GGiOK8KYAwph1hGDg@mail.gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Sun, 29 Nov 2026 18:40:32 +0200
X-Gm-Features: Aa3M54oRk3gcjm9WuKY5YXy6tu1947fvOFvR6cJXEZ1n4KoXYGi8jr0XnJdamv8
Message-ID: <CAPVz0n2UGgizgQpWgO7KnT-onHMDhcepxCLWRw9eT9R4fNgyJg@mail.gmail.com>
Subject: Re: [PATCH v1 1/2] dt-bindings: i2c: Document ASUS Transformer's Dock
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Hans de Goede <hansg@kernel.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>, Andi Shyti <andi.shyti@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	=?UTF-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>, 
	linux-i2c@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D1=80, 18 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE 16:4=
2 Svyatoslav Ryhel <clamor95@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> =D1=81=D1=80, 18 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE 16=
:40 Wolfram Sang
> <wsa+renesas@sang-engineering.com> =D0=BF=D0=B8=D1=88=D0=B5:
> >
> >
> > >  .../bindings/i2c/asus,transformer-dock.yaml   | 56 +++++++++++++++++=
++
> > >  1 file changed, 56 insertions(+)
> > >  create mode 100644 Documentation/devicetree/bindings/i2c/asus,transf=
ormer-dock.yaml
> > >
> > > diff --git a/Documentation/devicetree/bindings/i2c/asus,transformer-d=
ock.yaml b/Documentation/devicetree/bindings/i2c/asus,transformer-dock.yaml
> > > new file mode 100644
> > > index 0000000000000..5f4a40539c2b4
> > > --- /dev/null
> > > +++ b/Documentation/devicetree/bindings/i2c/asus,transformer-dock.yam=
l
> >
> > This is not an I2C controller, so "i2c" is not the proper directory, I'=
d
> > say. "connector" maybe? DT maintainers may have another suggestion.
> >
>
> I have placed it here arbitrary. I am perfectly fine with any place
> schema maintainers point to.
>

Hello schema maintainers! Would you be so kind to point to place where
this schema can be placed? Thank you.

> > > +allOf:
> > > +  - $ref: /schemas/i2c/i2c-controller.yaml
> >
> > Hmm, this bindings only uses "i2c-parent" which is not even described i=
n
> > the above file. Not your fault / problem, but we should describe it
> > somewhen somewhere central maybe? I guess the above $ref could be
> > dropped still.
> >
>
> Child nodes too. IIRC i2c-controller.yaml covers those.
>
> > No comments on the general approach, I'll leave this to DT and Asus
> > platform maintainers.
> >
