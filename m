Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796374268;
	b=Z9rfcGTwsidZnoVOamwEKJzfp/MjdLHJ95ib7wBHZc+YuzQJ4CRpIrICxnt8YU+jUsNV
	 0maKs7B1QpkRT7e3m2sauRny/VEB11lUhCjD30xEScCrhCxR+VEdUQX6uMiDjRHuXDnc1
	 hWAryk33BS2HYqejL0d238uRVsbCTcMYPZXY2oP6IOx7QeajkfVqFK/VBeo0W3vxNKX7e
	 tMZWzpCv8zab30O+8Zh1adm8uX3ieF5hN/I/Y1jQGgeCi6/Mjs8HZGGwXru7dfWN0/1FE
	 Fm59t+5oGJZ5ewpPqJZIku+M7zHnrh+GZJVXymc8g1GQIJsfpRzG9luupoLGMZbAhmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QyD/St6digQmIklhZETzXl93st5tQMFiaeLW+Lu0VlQ=;
	b=440e98X5nLF8Sr+pZQQCv6MTKPyaq/zXt7BEsgAVcUzsbvLput10TZ+ElVxUIFpjagjF
	 fDxD1RwdnGQ8tB+epUncxMVgH+HgnjFYON2rgwmpUtwPr8rsTtRH2EXwuZpy3L1SyFET1
	 8qw5U00p328dM7y8IoXbVGRyYZ58anGsbzUuTZJRvN5TtNdHoCDvS9a4LNrBBu3EHDTnr
	 sb200yTuLmPFqtL8jU4McMMwUfk3wYGMXIYo/lOSah5I2Fxb0m4ekjMb7wUItFHLTxruS
	 +FjOdGbTUMzvoYZOg+2c5Xl3EN3pu+oG8GmNSNZCjULpze+kkVFQFN2w6foAX6XNoiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=cQcbmnFq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D93AF606A683
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 08:51:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D93AF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=cQcbmnFq
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c513a854320so73391166b.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 00:51:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796374266; cv=none;
        d=google.com; s=arc-20260327;
        b=Bm7wma3x2KOrI3gjJw8ujDH0OkfIpnb/C9wt4lJukHR6BGsa99gpztyFMCJmI1W1cS
         YxFJLLZ1OnBer9AOR5ZKSZ5sn/7RnSkObbHUFbDv/BvEwZgVIl/sULB/25WMlcRbx6hu
         0nqbMADQxccdGDSYxYI2Tg7jjdYW9oa7K3TTxU0/VKC0/iutZIOSxrNcCuu+g/u6uvV5
         E7aIzzgsnZ0KdjJXohqCqSmImrStwH5JbaMv5wHZ1Gfr7w7+ErVzbs/N+DnMI0/953jS
         ueh2ucxCu9exQRZQCUEsB2FGwHi4pqfZweAGGl9dJDObEiKnnboj3tWUx4YljrPsLczx
         MG7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QyD/St6digQmIklhZETzXl93st5tQMFiaeLW+Lu0VlQ=;
        fh=7Udf6up91+7T38zwZmf4AmREKT6sBnxuUe69zDW+U4I=;
        b=PMg5v9CTqgBElMAwlsQJYXfNH5z3o6VrH5V0IFTPFCu9tLalClVKnIv5q2PDsGBtIl
         NY6dm3rusFT+918zelHDC2hnSfWf3AiTSIsrV5dPSKxv2hBEFA1BmrQffJjGlvNf0giv
         TA9cp+lUbGMq17yfgkugIGT5AnMFsTwwpik917cy5YB/hofjrOSHmt/wTXTkTLkIsl6X
         jzb1SiU4R6vDMiESeMxrjTKsC82q6sYTJpThsnTbw1cuMBFa433g60Ce1N6DDbhOLldL
         VtxS35HYPcwtOH5Q/ef3oNGMt3fznk7hcoeN7gXyQQfBBVXopqypc3YRecTSUOus/sa1
         Hblw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796374266; x=1796979066; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QyD/St6digQmIklhZETzXl93st5tQMFiaeLW+Lu0VlQ=;
        b=cQcbmnFqeowuKp4rZm8BZ49As/f2p3LX1ewfeBFB6Q6366dqShCrh7FCpMgomiPwPD
         QsUq68UGg+I22SFZaRaC0K5URbdUWL7XI7rdcIcFBWvEqVllf9TmSN1CKd9l6/PUMWsE
         nY98d6IsbY4/Kgngp2qIMAbHbNDxjOgIgowJE+TBb1HagwZXUXM0H691Kz9SiL+GCA7R
         NpStPuEVKsaDmLccqeLRh3ptFMw2ZC52bdvmVNGAzfiNRuQMSIeNtXYmLhKsqiqEN6E9
         zMdGMMofPcPX/gXB5/9y3rJz+mQHudPuoUA/i2bGdtIe2VGij3cFgkm4tBZstf80XpvU
         AhLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374266; x=1796979066;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QyD/St6digQmIklhZETzXl93st5tQMFiaeLW+Lu0VlQ=;
        b=FJgncPwaJgfpcgHyw12BdlNqivfOQGQ4n07Nv9XlNj13uGd6KsOB3bXHe5GLS9mFt9
         Nd9Xr8uqWVmqfP9xdPaztaneoTU28Xsl6tbFaDTpsa7gYRvk8ySOkzqJB3hQNpdaptBR
         Vwon8jAGDBMSKefxniHaG1rU58hY2WUTrcDKcKjLAqL9UVBpdZ79ilPJViQJHuqPbTs+
         dsjFhOkVxgCAProAT6kDLT2b9WfrYn6i/7iO2yHz81zHAEWShcYu2WlOrxoA9unicmbs
         EmNec0bluIasCbI9BdjGa9q2jTWVMLnyYQbvEkyUT92VUjQePG+jIDRsaTWPmMgH5Epr
         8u3Q==
X-Forwarded-Encrypted: i=1; AL+hErFv9n5XKuVRavi0sjwBghjuDJnNzXoh5Q8IbRGncAEHOFQzrtz/1UgeujvCbPl3YWDLjpWFqN21nwP/@vger.kernel.org
X-Gm-Message-State: APuU4Z/qOggdt+7C59KuKIgbpS3mOlhU7ihPpGBiY/ZTCJIrkyVVAeIm
	omi92yAM2wgyU3aOUFi1eJ1/FxoH69cqGSpT4eyEv8qWCJPr3Rxg6bzPAXszjcXoNQigo6jiU/Y
	J3Q7CtTsoYqwxJYYkU8Yuolw1RaV61zy/suErXAZdsA==
X-Gm-Gg: AZFdTZdjEygK/eHiyMJHfGNH+5u0dPuTOwQtxDABD0HbCWfJMzdIuU0jUomBqovLdi3
	m1ufGMHjR0hnVIx9g2BAfG4mL7kwpoyjnVPb0DrWe4BwckiKHd3+Xhyuno7Uxs/sHc57azyRNYu
	QOQ0nw1RaipdNwopm224LjGWCosmEpriDJKqaC5j0FKYMdBiJqtkPsxq6XL2yt29ZufjnxnM1bw
	0a7NY346zUEMmqbjhFsec8O+LwQ85fGsYX8O9tTkqaw6h2rPNBBZ0fPUB9S+PvkrR4gLKgBUmSo
	LO3y7cZQc81bLJv9MvnINIyo8wgKGDlvJjyb+kP3A8eCQ/KcD5fFOBrVZBJcP6Slu8OyGr1FvVj
	qJq0gCsiuODQ0hWGGd8s2IsoMH2/r+1rwptWRT5NfSsiwx5JjYuXP8KYsxSIkGomDNS2j
X-Received: by 2002:a17:906:ef03:b0:c50:8d2b:4392 with SMTP id
 a640c23a62f3a-c5262545a9amr69143466b.49.1796374266289; Fri, 04 Dec 2026
 00:51:06 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-rk3576-otp-cpuid-mac-v5-0-b3125c9a5fc8@flipper.net> <7fcf8e87-fe69-469a-a116-2eede651f843@pardini.net>
In-Reply-To: <7fcf8e87-fe69-469a-a116-2eede651f843@pardini.net>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 4 Dec 2026 12:50:55 +0400
X-Gm-Features: Aa3M54pq9MU_5KFOQ-ycMbeFi0xwsWRAg_XJjyhO_j3aum571I_S39E8Sr4sE5U
Message-ID: <CAKTNdwELt+WfahUyM9sc6CsAdynvC+wfVWciS877e=d5HQcGaQ@mail.gmail.com>
Subject: Re: [PATCH v5 0/5] net: Derive stable MAC addresses from a unique
 device ID
To: Ricardo Pardini <ricardo@pardini.net>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>, 
	Simon Horman <horms@kernel.org>, Ryan Leung <untilscour@protonmail.com>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ricardo,

On Fri, Dec 4, 2026 at 6:18=E2=80=AFAM Ricardo Pardini <ricardo@pardini.net=
> wrote:
>
> On 25/11/2026 20:36, Alexey Charkov wrote:
> > Rockchip SoCs are shipped with a unique CPU ID in their internal OTP
> > memory, and Rockchip bootloaders use it to give boards which have no
> > dedicated storage for a MAC address a stable one anyway: they hash the =
CPU
> > ID and patch the resulting addresses into the device tree they hand ove=
r.
> >
> > Kernels started without that fixup, e.g. straight from the SPL in Falco=
n
> > mode or by any other loader which does not implement Rockchip's derivat=
ion,
> > fall back to random MAC addresses which change on every boot.
> >
> > Derive the addresses in of_get_mac_address() instead, as the last resor=
t
> > after any stored address, from a "unique-id" NVMEM cell referenced by
> > the Ethernet controller, so that a Linux image can use the same stable
> > addresses regardless of the boot flow.
> > [...]
> Hi Alexey,
>
> I tested the whole series on v7.4-rc5 on a Seeed reComputer RK3576 Dev Ki=
t
> (both GMACs, ethernet0/1; DT for the board is submitted with an upcoming
> v2).
>
> With U-Boot (mainline v2026.07) the fixed-up local-mac-address still wins=
,
> as intended. Without u-boot proper, it gives both GMACs exactly the
> addresses U-Boot would assign, and both links come up. Thus:
>
> Tested-by: Ricardo Pardini <ricardo@pardini.net> # Seeed reComputer RK357=
6 Dev Kit

Brilliant, thanks a lot for testing and reporting back!

> I also carried the approach over to RK3588 and RK356x, and it fits them
> well:
>
> - the RK3588 OTP cells move into a fixed layout without trouble, the same
>   as your RK3576 patch; RK356x already had one
> - the "rockchip,cpuid" compatible goes onto the RK3588 (id@7) and RK356x
>   (id@a) CPU ID cells as is
> - the GMAC "unique-id" references apply the same way. On a Mekotronics
>   R58X-Pro (RK3588, gmac0 + gmac1) both GMACs got exactly U-Boot's
>   addresses, and so did the single GMAC (gmac1) on a Mixtile Edge 2 (RK35=
68)
> - it also works for PCIe NICs: on a Mixtile Blade 3 (RK3588, not submitte=
d yet),
>   the two RTL8125B behind the PCIe switch get ethernet0/1 aliases and a
>   "unique-id" reference each, and r8169 picks the derived addresses up
>   through of_get_mac_address() with no driver changes.
>
> So all in all, the approach works and carries over nicely to RK356x/88. I
> can send the RK3588 and RK356x DT patches once this lands, unless you'd
> rather carry them, just let me know

I believe it would be better if you send them directly, given that you
have the hardware for tests, while I don't :)

Best regards,
Alexey
