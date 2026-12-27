Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798399869;
	b=qrRbhUxmsf3CyaD/qJNJ2uWwQxF0wbwzCdt+165z6kVBT2L3HR4+2MvXTfbaVNo3e9Kp
	 B2vtfJSi5MJqXiesOlDtzMV1WyTIR7hDDiwJyckh3Z6B1qs8t36krpeEC0wEw/tmCgoM4
	 E64WjLEmoAy7YZrWHuzAYGMhPtbpPrsVNpIgJk+TGPlTiyLw+XbkUZRlokKvD1xavoi08
	 JUgFX6lBvrKVV+V2lw/gzzyf92bWPYLPOaycR0OkFrVyCUo0WsDp3iGFGtXIl+sz6/LF1
	 d3ppGy6Grs0c538jHN63K71Jl/77vdK1XilrI0hyCMHd+cqk7AtkW9pG/XAXUaQb7IQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798399869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aVGYsA5BMq3bdl32g3N1dRKL9Gvm8I+7yitEd7LEY7Y=;
	b=JRKSHrVoMQnrSqkNu0NspNB0HYJL6i3OoV5hxanm1jmND6bpmVUSpBRd2IHFRG8A1TK9
	 4cewhhqnavgfMCE2XTjHmp69PVk7T4vlj6/Gxx9XihbNLBOj19vTya0v1U4PnxLwLPYNO
	 wAzOMTFXTxWfbGJIDFik89/OXgCxxR1B6BJYHxc9dzqt5QWuVHIxPTAJgxYUrE2IRFKrQ
	 F2A60yM8Nwrj38Za2XHkZMqNdQVF/yOBymQOaTJscYb+DTB4/Jr5CTKcPhCG5/JgrgzuM
	 pdt5kBTLNNAbrCzzQKsEWD3EGBR/iYHDcihROK9TW6cd0FKBRS5VBwHZNdairPEX2ug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jIL3sJ/2";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.51
Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com [209.85.222.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2C4F606A31A
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 19:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2C4F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jIL3sJ/2
Received: by mail-ua1-f51.google.com with SMTP id a1e0cc1a2514c-9a362aac46aso3911512241.1
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 11:31:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798399868; cv=none;
        d=google.com; s=arc-20260327;
        b=rwx7yNE2US6HVmzCCVzTdl9Sg39RonqKiFUPH8icjrixGuhpZpKui8IgupoH+Fzztf
         M8pfVHHWdnAmH1mspNNbQAAymD+l24M4njSX/pfdOrP9/BivYhB0n9exvKR6c80sDz7V
         UZbgJq4cehOPByxHBsI68kcSTatQIvoalQ2/MpX0o3rguPbpselbrCJejfZ5ZI1LUbPp
         oVeTwRsiEm2vld9iyJzwYPZbkhVIp/GLu+GDEPLdoZhbo6y0BWokMJ+loTCx/koAy1bG
         9Tz+XtlSBKMH5IO74wOgld32+YzsaKxSZRbxjdmM5UN/SXCzPOzJ0xfWkrHAqpcYWCnf
         v4mQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aVGYsA5BMq3bdl32g3N1dRKL9Gvm8I+7yitEd7LEY7Y=;
        fh=OYM7jwpZisi1VQioDoMO1LKCVAnyMPBXPF6e9BtgO5A=;
        b=MUXz8BwlBVl2OH7+GenfSKrnmSLXKGcoR9m+hgv/lPwejb9lRBvb7zc2Pta1xEdiBM
         5hXSRDPwdo8lfnoBu1E7wOOfVwZiLFPorKnU/v8q+sj2jS/SbcFVyH+klS+4NSb5YF3j
         GhRdfj3NQlm75HBNahm3NfO5NfCKrQqPDIOhfjrDFtUCG5DpyTN7Q5KiLQD/u5aJca8Z
         mBFoLi9y02RnCr37brxfflQ3w92ECBm8PmGggIhWN61BE/c/ELiHxK+iFDrTZ34pdtWk
         mhL47hkdnAjWgJVErWZCr5Xp7/UHC8Mkiryq9nJSkAfVTShFAdqbOrr+gVBrhl6IozmE
         BQag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798399868; x=1799004668; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aVGYsA5BMq3bdl32g3N1dRKL9Gvm8I+7yitEd7LEY7Y=;
        b=jIL3sJ/2ZUX4Iz9KxHb522R5T71WxXrAlZGXjMxX2i+EKCFuOZ96zanc/K4gMkY0FR
         6mi7H6hndVX7b9cs3jMiSHKAYacJaX26p4K9rieV3dUGvITH+EOeqF7TKwaYvmbuQ6hS
         n626SQfV7DhOO7seNF1dmRlP/6cd0irBH6cmmEhXYkVknVpPYG/12wv1cMwEHh8XEh3P
         M6XiCXNAsGXPBhvpY1jAP1Raj7K0Iz+wQkyymmozRmNKBC9zxQ6tGJ1Uh8WA7UMKl95M
         cD5q992+lVBXE2FBn1KwK11DoCTF5KicZl4dqg+Wkn1cosV3/czW9WFvcAd7X9lfAQxT
         tajg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798399868; x=1799004668;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aVGYsA5BMq3bdl32g3N1dRKL9Gvm8I+7yitEd7LEY7Y=;
        b=Cgb6WVPZHK0tXoQBgePFh09Kf1L3p0WO5MKUMKc6DL/h7slzelQaTHHsCOlLtdYo6K
         JS30fvvxLY3mIfaHQjlb3uwNj9zUa4MYkv9JiqLa57hBboDOOFRuiq3wQNc+un0y7fPr
         zvr3hJ2IgsYHM9tFY9+SolyKNfqgniueGDmPVSduyAkB4lh5P9whSN2xeHnGSZDxM3id
         Vjy58+5Eu36OYt6NzocWXH/8iYyLlwiynYV7lnYSAdDsxVEKu8Rl0ODicRwMn4QHrg0j
         eNvme9sWeM+Qc0y768dKeg0fulDdm6dxXoDlN2TUgOHjFOsBkNVvoipmbnZrwrV7vtxz
         BGkQ==
X-Forwarded-Encrypted: i=1; AL+hErEQRCKzRhZ3FsDPMLX5x7NXL/wbEASXQyfibnpjcxMxcZTn95QrMlIzxsvIn6J5qh6195c3Rxdn/IAB@vger.kernel.org
X-Gm-Message-State: AB4q+uE2b5UeCgIiYBIPpYxMlYutYISfOI0aUalhvvZiXKqYa56w2VUL
	aiWSuKgQWmFqxokA5Yb4CB8+qLcQuRMIJzqz1W426O8zFP4sWephoqnpHsHZLPBQyKbgQxV95F7
	GuFzRsGPXDqjgcUpiIxmpFiXF7qnzDr4=
X-Gm-Gg: AZFdTZfroKIU4pYrlJsJUkXwzaTYIZVkvakdGxU09Si+ie8EY1V0yBf9saKmSmkM0mW
	l+fc3FGu0Oe0ZxIJtDzerFyXrO7bvrI3sakRGMUBXwFijAsjYVSFqRw9zBhj9+g5owjY1oK8Xgr
	aDzK+YPKrG5IUGdMg4jFCD4GzrKDiwBF1Qq5h2lpR1Jj+2d8BT53AwqYcIPRtmTTg7cq2cxWaTd
	uHvBvaGje3TjCWcfRudzI6qebzXyIZtp2IxRXamyDiKbXU+uRamBgCE2JYaocwa6vlVykNFnBiX
	kEAdGDeK2JmkxxpnmI/WZXv1mDTLzcGSxrtEmgP4/VaKJLdyrTZ3mGckoxAr0kKrNdaIndl1MY8
	XqECgB5M5uy5GnDV7jZzZT9sFGxQ9IgiLJvhvA5h+W67JdiNGIq7RMFG2i+N+C1CApTV+G9RyDT
	4CrHkf
X-Received: by 2002:a05:6102:cca:b0:7db:110f:d257 with SMTP id
 ada2fe7eead31-7ddbc09b268mr3843065137.12.1798399867830; Sun, 27 Dec 2026
 11:31:07 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-overo-fixes-v2-0-8543c7e5609c@gmail.com> <20261223195539.34aa0052@kemnade.info>
In-Reply-To: <20261223195539.34aa0052@kemnade.info>
From: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
Date: Sun, 27 Dec 2026 12:30:57 -0700
X-Gm-Features: Aa3M54rNwadyUXilf6FoBB9kkCoeDouGdJj-bF6N36jQMR2p__UuZ9fZWxnEKdM
Message-ID: <CAKs2nDeUx9b7+s1iKaQVRySftdZQ8W49tVo3_G-CJyAvx5e9UA@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] ARM: dts: ti: omap: overo: WiFi nReset and CPU supply
To: Andreas Kemnade <andreas@kemnade.info>
Cc: Andrey Vyetchnost via B4 Relay <devnull+andrey.vyetchnost.gmail.com@kernel.org>, 
	Aaro Koskinen <aaro.koskinen@iki.fi>, Kevin Hilman <khilman@baylibre.com>, 
	Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-omap@vger.kernel.org, 
	devicetree@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 11:56=E2=80=AFAM Andreas Kemnade <andreas@kemnade.i=
nfo> wrote:
>
> On Tue, 22 Dec 2026 04:50:02 -0700
> Andrey Vyetchnost via B4 Relay <devnull+andrey.vyetchnost.gmail.com@kerne=
l.org> wrote:
>
> > Two device tree fixes for the Gumstix Overo, found while bringing up an
> > Overo FE (OMAP3530 ES3.1) on a Tobi with Linux 6.18.
> >
> > Patch 1 makes the on-board W3CBW003C WiFi work: its nReset line is
> > described as a fixed regulator without enable-active-high, used as the
> > vqmmc-supply of mmc2, so powering up the card holds the module in reset
> > and it never initialises. It now uses mmc-pwrseq-simple instead.
> >
> > Patch 2 adds cpu0-supply, so cpufreq raises VDD1 for 550 and 600 MHz
> > instead of running them at the 1.2 V the TWL4030 starts with.
> >
> > Both were tested on Linux 6.18.67; they apply unchanged to mainline.
> >
> > Changes in v2:
> > - Patch 1: describe nReset with mmc-pwrseq-simple instead of adding
> >   enable-active-high to the regulator (Andreas Kemnade).
> > - Patch 2: unchanged.
> >
> Reviewed-by: Andreas Kemnade <andreas@kemnade.info>
>
> BTW: regarding bluetooth see
> https://lore.kernel.org/linux-bluetooth/20181110232034.17277-1-andreas@ke=
mnade.info/
>
> That is missing reset handling, but can be an interesting base anyways.
>
Thanks, that's very helpful, it's a close relative of the chip on the
Overo. The W3CBW003C has a separate Bluetooth nReset (gpio_164), and
it comes out of reset at 115200, so it also needs the CSR vendor
command to switch speed. For now I do both from userspace with gpioset
and hciattach.

I'd be interested in picking this up as a separate series once the
current one is settled. Would you be fine with me building on your
RFC, keeping your authorship? And do you remember whether a
device-specific compatible was acceptable in the end, or was that
still open?

Regards,
Andrey
