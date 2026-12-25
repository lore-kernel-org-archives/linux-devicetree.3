Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798217586;
	b=xC8mzfluyitk5ZJAIL7dPk57g03VluVY94JFbq0Zhw3PvmUMjnCwsrP7sZOZxB0zAGA9
	 QhNcJfIxkMur8YoFQGHYqMT+zpEAcHVGgj9Hu+voZbIkaq43v630wU4fFC5jsmVdvse2A
	 s+uLXSIyCKy+kJ8dc2sPywlUdGnnVeD1GSRDmugb5kwm1+5GaNMsvuHKm0ixe6PbNwGx9
	 f598MJyxO/5c5iHk8dPiSGi+bnnFrNY3GVE0u1JnHPa9GaAmLSDYq8bZR7WAmF/pEPLgr
	 bZI0Zfm8JgI98q/DpXeBj2wjaOkQ/3N8hE08xt30xNOUVd9ZVAw490w1206DwdBrmMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798217586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2dEhZ1pNjV6YiATQA4h9IWpOs4RLRkKikuHIlUQddv4=;
	b=0XJB8HsHqNTl+o1yiFes+hniM9ly9sJF8ZClqMH4XaQoObY8SBpkRsZ/6ArBmeupEfn2
	 ONBv2ZQNTgvk6gJhRHUXOaJoxp2CeaeoielCLlCArz/muOHc7wekR1Oml+tb8aS9+w7cX
	 KkDSEhnxdfWfBhI5u0in2SdBFo2RVs1XQzxVQf2Xgp526zbIG/s+Uk2gQZe8zzfHfaXjl
	 LTUtWxpRO33wyb4q7QOrQU6NVb6OS+Huf9+YZJKrJywZ0gRmLtXYZ6onpoOO+OeSJFzv2
	 17ZqXwlUI7Spbt3r55qV2eH8yOsFwRzO9ILPe2idZoMfIOSIkT1c/dn/q6i1DP+9Ppg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RM24vPzx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36663606A31F
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 16:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36663606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RM24vPzx
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f7607efdb3so32359975ad.3
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 08:53:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798217585; cv=none;
        d=google.com; s=arc-20260327;
        b=hCAqAToqDpvZPB98LLTnbVWG7e6GyRPzXICuxEtjqNXUwoi/Gf2V8CHpzHjvqotOgH
         /Z9nLuU9A/WUVkCf2RCrGHiSRHVufbvljpK5uCBjULqUcmBpeIUMVKqs4tOr2eFsVmL1
         NUuhfA9TTZbrsMcIYmuBvn0e2WcRDrPmiLO3v0QdOovho+4vKuQB/N9Wvpry7IDrx5/g
         36U7wr++tX4GWrj2Pwf0KhQwZgLQeixBemEadcUvdHPJgyB9nYNsfVdckDlOhzmJO7iN
         MaTByKbZ+tL3UkAZnoValoxFQJq4pmqIIU50egpgOhy7q8KHxeVScf6NjqNvGfsR9AS4
         RV2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2dEhZ1pNjV6YiATQA4h9IWpOs4RLRkKikuHIlUQddv4=;
        fh=ElMIdnJ5bBbo0vWw7R26pFu8N6MvV5CS9nVOxr1PYIM=;
        b=SA2r/Bfqq5zcN9B8DsNWgHXsQuo7/MSFuMuWotdN097xtj9xLXunaIgMKeNWVfTHjX
         DWkwbXySVS/QoNVyXlYqeQLTlMwZLbX/H6fFPvOrLgvaHmUHjf73quqVZ3t9oZ0CwuYj
         +DI5kBiZiGhO8yDuLBsYSg9ItL2DhdztE0ZaW7p8hgZSzEttPcina4sg92kX1WddZAvb
         34w1mIv6fcivIQfHIrWQLjhBwtwD2lXRtNl9uoAx1bCJbkaN44Yr3zk0e0QXbSnkgN1F
         3C03Nua1iDp1wmCkVv3ZsehMFX2PaHtU0DLWXi/2c7JmVGqnUXb+ObOUmIYGEq7pio96
         sGCw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798217585; x=1798822385; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2dEhZ1pNjV6YiATQA4h9IWpOs4RLRkKikuHIlUQddv4=;
        b=RM24vPzxyxt3xI/z+3zKfsc7eZaaE/5iazoLTelZS+daWRBa5HXaLVhUMqpE0UZhEm
         GK1Em9cGOgwX/kTyCBYNsPJVQaDPhrX9xGZjfqVVy3cN6DPE2gJ4d5uBgRdOfAsXBJHv
         gZsde5u6DAhg36K4eGKeusjgt3A73IKmlML8CSXvG0Y1HmD0Nvi0lVE36YorExwf0v/d
         RdCPJVVrAm5Aoz7gmwTK+553Sr2OGfjCmh2cl7aqtFsyEso+jhbNKlu8WtEWNcLg14WN
         mFubqJ8cVXAFYGoaGVKeAAfvbpBdKdExoHK51ILQ1XC7FSeaaw8juaFuxNUMtofIyKHx
         cGTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798217585; x=1798822385;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2dEhZ1pNjV6YiATQA4h9IWpOs4RLRkKikuHIlUQddv4=;
        b=h9qqq8/12buMHG2Bo7wW9klvAW62HDYrEdOLnB6w+0atIqTASs/vdzXv6GC2adp7Hd
         utTRisG1t0nv/Ol4nEkIxa7gObjlhE0Zrma3iA7Upt8M8j7NrzI5qfuDw83WbzKCCQi0
         anG4BrYiYs7Rv8lpr4tchXVH42f0eGBwbhB58fPX3GDqhFnbQ7kY5zngSOy62Lza4V2Y
         1zY4QO6oVEvuw9Vay9wSQN7svG4wr5xSfOBFIQreZfySI6e6qQX24IckeRUHAO1pwGlM
         Ao0NHlq/wwX+WOFiWmf2tpFQt8PM3hmzM4Y1lacq3HPlvfqlW1nM9OQcJ4rLSDdpiDAH
         0Aog==
X-Forwarded-Encrypted: i=1; AL+hErH61pQiUrVGUS3S2EbbBozX7CL+VX8ni0aV2ZAswUX3E1kGXTvb1yi66mwgfQzUp2EdGFT8ENuyPn79@vger.kernel.org
X-Gm-Message-State: AB4q+uGVo1oyprtruIDyWFvmCesb8EyfiygNPiUi+z97xU2l8t/yDyv7
	aVDvjLlElx2GFOWIZ+/zq+Q/P0u5oF5ZqRvfkCBZSd/H5UYn45zkEW6UxuvHd7cjpqZfE17ADxs
	G6BjScfHnhSeKpA6I2aYKUYTlGnODKA==
X-Gm-Gg: AZFdTZfkdJ/Olg2sDgDC4qmco8+ZpNGDsqJA6ULrMsYOYAEViPmPuc0hG8GQ+j+ugRN
	GV7UYo9L8cKyirf5Tlp39uYNQqVx0ZNEzm0t9r2SsBKcM6KEfPoVUiYkRofxthJqTAlykKC72wm
	euD8vc6t41ax3TxO7R26pt15yLpOK746NZZlOQ/NKWBzcTDfQB6XEN1kCwiQEL9453ddmcC+KK4
	XZkikLz8qb/ZPx4LB+7wBkiI37bbXGvdfGOxPw7/WngzhXdkC0P5CXuNDB+0jXXr/KedtxM84Qh
	fQjdXJ3AEXKsQnLPexNBssoUn5GKGu3TKckwpLaVNOekM0Crg3f6n2kHF7+oHs/xhH8soVoGLKm
	fepbDcvrk5aIB8460NUkRQJdLvPhJXVziMASsnFP8Gq0tIX6qDowfqkcatw==
X-Received: by 2002:a17:90b:44:b0:3b8:af5a:a9e5 with SMTP id
 98e67ed59e1d1-3bbbb22701amr9728541a91.10.1798217585405; Fri, 25 Dec 2026
 08:53:05 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261108-b4-sm5714-fuel-gauge-v1-0-c659b6c0884a@dxdmail.cc>
 <20261114194800.503418-1-korryasdlerto@gmail.com> <0704b88a-c805-4277-94e6-f3428c548f89@dxdmail.cc>
In-Reply-To: <0704b88a-c805-4277-94e6-f3428c548f89@dxdmail.cc>
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Fri, 25 Dec 2026 18:52:54 +0200
X-Gm-Features: Aa3M54rx5pzDT1w5yV6NIDz8TRfApz2jP2kLot9sI80tXlqBjsZ6B42dOM8Jqk4
Message-ID: <CAARotkcJLk+N689u9Bd9webFYCU8wWsrFLAGDD9Tb++e2QNS+Q@mail.gmail.com>
Subject: Re: [PATCH 0/2] power: supply: Add Silicon Mitus SM5714 fuel gauge
To: Nizat Mikayilli <nacht@dxdmail.cc>
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-pm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Nizat,

Great to hear it is merged, thanks for the work.

I am busy with other things right now, so I cannot say when I will get
to the TEMP and VOLTAGE_OCV patches. If you want to add them yourself,
please go ahead.

I have charger and Type-C drivers running on the M52 in my own tree,
but they are not ready to post yet. I will Cc you if I send them.

Best regards,
Asdlerto

On Thu, Dec 24, 2026 at 8:28=E2=80=AFPM Nizat Mikayilli <nacht@dxdmail.cc> =
wrote:
>
> Hi Asdlerto,
>
> > If you're interested, I could send a follow-up on top of your series
> > that adds TEMP through io-channels, and VOLTAGE_OCV from the gauge,
> > once this is merged.
>
> Thanks for testing, and sorry for the late reply. Yes, please send it. Th=
e
> driver is in Linus's tree now. The Tab S9 has its battery thermistor on a=
n
> ADC channel too, so I can test it.
>
> Have you started on the charger and Type-C parts? I can test those as wel=
l.
>
> Best regards,
> Nizat
