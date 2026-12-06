Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796546258;
	b=li8vIthGdskua4C899K+r2CO/1LSNMEBkAk7NXFdVKUXXCxvuQZA+cGeLDmBhV+Qrwa6
	 7kJy3jPrWwIj3cLy66exKBSlTYIhDvV5wwaQBXKwjngpWJ1dy1XidOIZ8KDJNz+rf+5dJ
	 WOOcpAhHuE2PigllXCkbJQ19fUXv+VA/JYHvPgJSJHkrul/sokSt8rS9ve3nm7NZtUirx
	 4QKoYnyj47qivP3+Xa5I62FujeudYvCsB05QiKD2cQ3+pqlp9MNCtKQ3pY27zVpQVKRHn
	 5DbcoIBWCo2Lxk/BfD5mYSonz2+W1Qw3m2U7+b0XRJrZ25qARk6L/Fu2zIRRuA1KYhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796546258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fP8NK5GOR28zthYHptQ/++YatWn1ytkgu7MnSxr8AhY=;
	b=g//92ulD1zfoXso2ndvPC46ZRKcqwi01oRRD1o0JO+OMsZ7WQY+i7gB45W4ErsdQhtiZ
	 Hr8WjhcfaOfVF6/llKf3BmBvvIJraTVWz8UHPFYEQJfm8b1oTc3pXqVkahSB52kFxnYlO
	 JSzTPMV8YGUSgwqF34l7AiyGQ+1UW+HqReOQL0BNsyr4wvliu9UJluBn2Jpx4IaJts/0y
	 WYpMI8mYJ32LJQDtj0IkSVAbKELQCZiLB4xq5uUoXvsRjk4fPE0xisxm6uymQxW2P4SGN
	 +eDqXQxsq95xHTcVKakDmuV+b63m2wj8ORzQWsJhTOL7otZ2Qyq0Q7ZAtHboyvlYRLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=edaDlk2E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5438D606A324
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 08:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5438D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=edaDlk2E
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-921d556c05dso41171356d6.0
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 00:37:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796546257; cv=none;
        d=google.com; s=arc-20260327;
        b=d2NouxtkZrOYBCarcUxksqJCe+h7BG1ASdoeuw8ZZrl+k7o63YFbCjI880sCJ72zku
         CP5cSPBgfdsr3SMyrv7nZNKXv3Y81eZmUslfKxDEqDcgS/eaasJyxotAADSZ6kMbgrd9
         WWWFDirdEAi+VoN1b8aGHpw4YLFziDkA2hmCQDY2cY9VlytytxoYDT6+zeBzQ9WC4BEm
         llzQCIfQL0hpiLWlNZfK/ENxAilifMu7bNCRmLG0plaxhBElJRdWJwc3/rUeqYqY982z
         p8xQFFC5rp7TY48EuNPeCIlT3HJKgBw05XI+G02/Wvv51LNDv5sUK1rmy56q//Hr1j4r
         KSuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fP8NK5GOR28zthYHptQ/++YatWn1ytkgu7MnSxr8AhY=;
        fh=QDSt4BzgGRgijldbYcrGrK1gbrgtDKCj/M0Pj9uz0Ss=;
        b=L1RYGUcYQpqNbHNB8nT7QFgaXTPenKWNiG2SLm/RfVoyDqfoPNoVIEh7r0COd5k2wG
         IRQQQNHhJ1Y4vISs61khehAdr+1luQGodutZ4oOhjGkvSrA5rCEqK7v9vU0lKmF5/j6y
         7ddF/ot4oQeFIBgysMo4N/mZQnWPY7N+9fZuU4jaQIucwgVjB7q8w5eVGVD1XGqZioVB
         834Ti2zXLU0yTPbJZ7qSfL2gOoRl3EhSJKrGPF2cbZ56JTkUVQwV5D22PBKJszXfwqPk
         Vi/IUAlGouUspLUdOUoQz9DxcCKdQhmjR3U2Ice/+yMDoUdK4AMRhltN33NaEiQBznXj
         Aj7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796546257; x=1797151057; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fP8NK5GOR28zthYHptQ/++YatWn1ytkgu7MnSxr8AhY=;
        b=edaDlk2EwZLQkfxdcjEAcGhO2R5k51EX+gT25zK8xlGzLnhJDiHEJEO9BxCXIhWury
         OEVgSArs7LwvlrgmRED4aZMmVa7r05uwn1tkH1eGp+VvWcshsPB7TYHQgR/bbyieeaPN
         XSZL+WGIaEVNKajRZ+RH5EWj3bDRVkfrJqMcrp3buS8Y8qRjDYNJucQUd/q14HVS45ZO
         x7YXslvE+0FzsPmwg8zZOuP7bdO9ZN5ZvZd2tkmcQUlot7i6c6ijehkpkr/b6CA5bw12
         JTaPkMr4WkdX5AirywFAlYqu2KSMslecjB0m5ljQSRCkNzcP2hel/l3XceBkb8z3pxDb
         eBng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796546257; x=1797151057;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fP8NK5GOR28zthYHptQ/++YatWn1ytkgu7MnSxr8AhY=;
        b=fFkc7VwGxS5SDWHF4mnvwntuFZYhRTT7KYQOGy0MTVnLQsZA38FqNcsXslRrNNHFFP
         QY6CggTM6iwhnE2oeDyFukVpbseThCJU1S4B5acXvnRPO+6xw8LgDOtpSpNZT2qBS76D
         1jQUluqLKl9FFm6F4CfzhE9j/v/EU+JUMqHyRcbxTVoGSq1UWdFlYbQDeakq0OYLQqjD
         83uognT+AKJYcSGSW8lwBLSEwQj2LDa32lVgpVe4Fsn3bNmZRPvArCtkiD64I2ZkWbDX
         cwibTXuJw9FXlmSR2VIlGgFxjIcY4a3KWHMDX6HJgMBIZlmo/aMMG/z/FOczCKqUXloc
         2OTw==
X-Forwarded-Encrypted: i=1; AL+hErHifMvmCz570TDigC4SUt9Js0Pdx+BUYB8IYF4xkw6BnJOOulNwTYDc4oFstQWZB6QX7A/eCrppUDdn@vger.kernel.org
X-Gm-Message-State: APuU4Z9CzOUFT6zGsoe+2UPRRNJBAV1wEnNZaJ60sGnefGZIoYVUa/D9
	3J+rpMuapZP/I6O2D2nOBvnCTJmi5411jSYrgLp5oY0+AfHhnQzBCB8UDhlSXl/OVCTf7Jmuudu
	ZE4Ts+T4mAMSDHWjUsljgXycEMLS+PTE=
X-Gm-Gg: AZFdTZe+dzBEYmptYrHkHbURQTfYwym/orWdqHo//EmIR2ScG731ccmEA2C0NvTgsE2
	bN6MNTM1rnbkVo3ZqAdqUeWFpGy4okzGRWXD9wq16OxxN4mmXW/vBnyZAI85FGK/CXGVPMrQZ55
	e1cYaSgORKFsxtjkeJfTUzq99VR38eCnmh/+8XRotBuyt+q/Nm9wkADbQthAS5j22s/wkeuRvId
	V32Q/fw1dPGIiXVeKxtlqHrOd+LbFRAFffN2FHiTlPc7TZCdtKKGH3WmAU5fss/nnuXdGELvgmq
	i3LtfFZDBySI4rZqYBL43Di/i3w5PJazgd0WUfP8b5MQBg2CbxsKByDybE4ImFh+hBk1Fon5oOy
	GXJ+ecGgBfWDmRppJgpKYT5K+p1dS+PnYQBLsGg==
X-Received: by 2002:a05:622a:5cd:b0:535:1463:ec25 with SMTP id
 d75a77b69052e-55e38d64728mr98681491cf.25.1796546257283; Sun, 06 Dec 2026
 00:37:37 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126201959.28743-1-prachodaysutar7@gmail.com>
 <314807f4-dedf-496a-b4e0-d034ac97ade3@ti.com> <CAPE1b8XVOmBtyocoyXAnLQZY62xunSJEFvVtj=2SJsauG+jhEw@mail.gmail.com>
 <axRYaLqodDak3LTE@venus>
In-Reply-To: <axRYaLqodDak3LTE@venus>
From: Prachoday Sutar <prachodaysutar7@gmail.com>
Date: Sun, 6 Dec 2026 14:07:26 +0530
X-Gm-Features: Aa3M54qEv4Fa1wyiQFCt-DnFjCFh_JQu7dX1HLMjEhoIvdT9s7Vi4WblivQESj4
Message-ID: <CAPE1b8UAAcUWkTg-16vqUsYQqOi4YSgXvDAj2KojXMhgRSsMoA@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] Add TI BQ27Z558 fuel gauge support
To: Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: Andrew Davis <afd@ti.com>, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	pali@kernel.org, linux-pm@vger.kernel.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks Sebastian, Andrew. v3 keeps the fallback and moves the chip
type into the OF match data:
https://lore.kernel.org/r/20261206082501.10506-1-prachodaysutar7@gmail.com

On Sun, Dec 6, 2026 at 12:07=E2=80=AFAM Sebastian Reichel
<sebastian.reichel@collabora.com> wrote:
>
> Hi,
>
> On Sun, Nov 29, 2026 at 07:55:18PM +0530, Prachoday Sutar wrote:
> > On Fri, Nov 27, 2026, Andrew Davis wrote:
> > > I thought you said you tested this with the fallback? And Sashiko
> > > says fallback will cause a NULL dereference, one of these must not
> > > be true then..
> >
> > You're right, the test note was wrong, sorry about that. The testing
> > was done on a vendor 4.9 kernel with a local backport of BQ27Z561
> > support, and the board DT used only "ti,bq27z558", not the fallback.
> > In that tree "bq27z558" was in both the I2C ID table and the OF match
> > table, so the I2C ID lookup succeeded and the fallback-only path that
> > Sashiko flagged was never exercised. So that test only shows that the
> > BQ27Z558 works with the BQ27Z561 register map and status bits; it did
> > not run the mainline driver. I'll describe the testing accurately in
> > v3.
> >
> > > First, the `bq27xxx_battery_i2c_of_match_table` and the
> > > `bq27xxx_i2c_id_table` are out of sync, so we match with OF
> > > compatible, but use the I2C ID table to get the mach data.
> > > The OF match data is currently empty, that needs updated.
> >
> > Agreed. In v3 I'll add the chip type as .data to every entry in the
> > OF match table, so the two tables no longer need to be kept in sync
> > by hand.
> >
> > > Second, `i2c_client_get_device_id()` is only used as we need to
> > > fetch the name, but we only use the name in `request_threaded_irq()`,
> > > and we could use `client->name` instead. Then for getting the match
> > > data use `i2c_get_match_data()`.
> >
> > Will do. For all existing compatibles client->name is the same as the
> > matched I2C ID name, so the battery names seen by userspace don't
> > change.
> >
> > > Third, I'd just skip the fallback stuff. If you have to modify the
> > > driver anyway, just add a normal compatible and use it in your DT.
> >
> > OK, I'll drop the fallback and add "ti,bq27z558" as a plain
> > compatible, which also matches how it was set up in the tree I tested.
>
> The fallback is the correct thing to do. The binding is not just
> for the Linux driver and the only reason the Linux driver needs
> the specific entry is the exact chip name.
>
> > One question first: once the OF match data is in place, the
> > fallback would work without any BQ27Z558-specific driver change.
> > If the DT binding maintainers would prefer to keep the fallback
> > for that reason, I'm happy to do that instead. Otherwise I'll go
> > with the plain compatible.
> >
> >
> > Planned v3:
> >   1/3 dt-bindings: power: supply: bq27xxx: Add BQ27Z558
> >   2/3 power: supply: bq27xxx: Use i2c_get_match_data()
> >   3/3 power: supply: bq27xxx: Add BQ27Z558 support
> >
> > Thanks,
> > Prachoday
>
> Greetings,
>
> -- Sebastian
