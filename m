Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796383477;
	b=io9APQAuzL5AxijthltbASJnRdnaIn8zALRkVoQlhomYVXu1sAaVO5bwNMIOj9CKq3TI
	 tzjFgMEvw7rzKdXS0cs+8kJD4bxZfVIENRBdDOZthz1dWMRf+QK5EQ3QXVwBrgH28L8X5
	 ZG+LKotIl66SYwCwHl+gc81DLGlkrNzIkD2ExhrOamvDvxwu7yhYNAmC2k7aQO3GcY3V6
	 YTH+fF0Ojmtx4hE2nHp6sPegKeBcENzT7yy/vTUgC/+kZDyRj/6Abfn4X6cTbLdxfjMEK
	 83JIt4D+F2hW/bi4L30jho/LZTRfIJfrskCxkYUEmr4eplTxjFD0MVMzxhOKjzXu1+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mwS3thYGKssgL5we9uBO2sKZxyY0spYH+o44N6bpItU=;
	b=SCz5jM8ABd5gvx3U16QpmxjpL7YX9r+11ep/1Id5P+MHlm/PkTBiVeoDXLwcAR7120Kb
	 Fv4OUIimNJF0X6j3LsmzTWCMrA1v3Atkb+vefsj3fYUwFgK7g03FKYH4yzDpum1emgyhl
	 4a+XokapMAkTnp+yQHQLVHJcJiZ6yksSzf0YTrSABjuoSPOT+xLLZ9VW7WpsGhekwtfzx
	 HzBwdik29Gpcgt1WSpL2l5xXYy/vOS3ldghdtuxPPkpkCvHhWjBpj0/99UGBt06kH7INW
	 O4FlmRTLZn58bsAo9uzJLdPSg6qFShisM22whmrCZfn6ZtDz51+xLn5WfjuL8c0v8Cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=RfXM7xzK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E669606A33C
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 11:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E669606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=RfXM7xzK
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c516a574bffso143731966b.3
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 03:24:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796383475; cv=none;
        d=google.com; s=arc-20260327;
        b=Xxh1TLOS3zmVTy/3PndtIlsr+doyTQXBVNfduZ+/CSpmEUge1zqlAGqcnDSSAhzNRw
         PqQ6BB1ShDbXr3xdQUpSVGI4qSSdezIiRJE7kMZb2TqFqU8T3TwrJjjhhB8aesRvplVa
         X7GUi2N0J0NibwNqPbgHEcQn8w1tb6QEQUtYta+j2HZURdC3pze9eaAV9jjNm8r6rplo
         oN8A9cNez7Qrl+wSgWAo5kUyNX3J3RJqYpam623/AiI0PGv00DvrYwsZm99AAnswM+jS
         isZ1QTXuKlYaZsd27OLuG5eo+dwGMvq//wBWjFnELt8zZAQ8PNt3/+ttYJi5HwgFIlFs
         nurA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mwS3thYGKssgL5we9uBO2sKZxyY0spYH+o44N6bpItU=;
        fh=brvO/pMx4y0DLVvADNHg4EkWLjcFtV3tiKAZTxgSZCM=;
        b=pawTEoN2/Dn97uxLa3iVdg7MDbTS+da+oha9ZIWBJ3rDshDH0N+3qVzCe6p42F8Oyj
         rKFVPzIdeIZ4BuGNNK4Gp5elFW8rne84Z+4s6p5mBLz6fuRh5SvM73v+SXPgXgXmPXCX
         8oz/5dGjH5MyaYzPpcRGSr0hdG7kqCzvffM50IdB7hAgvAHr9sR9FLQtIdbpQYB8+PCT
         vhHzsacd18nmSSV/Jyyke2yjEmQr2hX/eE3yWZpNQj/FKJYQxjTiV/FyxTXvcrXXxkZH
         hqgQamHgN3B9c/lFpSP4ZL4OVU3KaeB3MfWH+UC6L1Vt8/Pqg8D0uJYC5aji07pWXwcB
         lo+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796383475; x=1796988275; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mwS3thYGKssgL5we9uBO2sKZxyY0spYH+o44N6bpItU=;
        b=RfXM7xzKf7R2kS7MtXZ7r3XndxG/iGCbklMmmuQdeZy6DCk8f7z2Ze3fPo2rMJm1Ww
         jEmxUS9aBNLKt2MA0sCj563On8jkGkYGoUAF+f8i7kRhtOsOrbAeakbEON8Uj1jtddWr
         kVwJLdRs5okIHrQS07SB8e9v7EBfbLPrUel7vLu1tQELkyWmG+TK8bo5+zmUEInTLokA
         ESTT2NCbfRhyFItQH7CX3rK89aIwToKdvLGpjW3oazxXZB/VyGdOprOW6vQcIIBRZpNT
         Oea/XwR72rD6r067pYZLF35O3TnKVNvcNNQJR4Am5DgDk0jPYExnLSOtDwlfMB7ndCsA
         mvzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383475; x=1796988275;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mwS3thYGKssgL5we9uBO2sKZxyY0spYH+o44N6bpItU=;
        b=MNxfvzM38GGuv8BrMdIJDO21vv9ISQaMqYQMWhNRZWksTJnDLgQCxy+gDr5Doe8qJn
         4LpTOvqtpb3d1tgUgIzdapu0tcLKsz5ItgFgZ07duCqUYdUKiHcJgtOIEXk061bKQ4tw
         qL2jwOLBDwdGn2/J+MIXxc3E2IIdKn0Ju0zz3Ie6AKSO+JXjVY8EvUQUICffw83eAEmr
         tkVvxGu6WflBf2tjh+2RO2IJI+Xg6D/gXrnWVI5hgV0cn0M0SBJolDF3xkPbyJpNoRkk
         wlZg2La54CAZ4uYufz8LdLA6rHy5avxThJOHPORQfgLCHBvC2KQocibPh6oYwcj/5+2r
         odEA==
X-Forwarded-Encrypted: i=1; AL+hErFgpy/zeECcPhVxYP6cahaTBFbKb6W72Cf/OvsPOOOgRJQ1GD6DZLghH3aml7d7GZkfmHzJ18njDja7@vger.kernel.org
X-Gm-Message-State: APuU4Z+ISSX0R0I8I5lHzVwwtKfbaITLgb67Sh4W6PHy4RAk/ZacIISF
	pruhMJvSQG06TTRhXtwyyKFs0wIACcONcZEGfacAg80GVyWlbMsgVzfqL+NTNr6dP2UF/TrWiCw
	hNmfFU6aLWHW74SlrWDMfnoXIL8OVi11X6oodTQ6IpA==
X-Gm-Gg: AZFdTZd90L3UJA2VqmZ6jz3yIf4ky1DTPjA5u6LkzlCLwj3BGDAiGepy2p5l71lUGXX
	WcPGPPKiHzDK91dX8FVOJUxqH6xsjoM/UFcjaWN71MHyyMfDtr3hZy9TyLAXpJ8zY0P4dHXCNrg
	DiDQSInAtLW8rqJOCGPb+ZF6O+F9B7S/iolw4t3z18QG/NgSp0f6HLN7wV2uKaDYUawiNFT2cpV
	CXQThp/okPOFyMKgH1HWXHpfGRttigwwEEvLVPEMzhWf8MlZNcejls9vLCNT+cQqKOis5CeQ8gS
	C8gpCQ2pQMlBCegiPnb2IBDdjZYijLbwxSxBRaxYgriPqnJlY7h/aqn5p2IH44EftqRSQrRcr9I
	spkr4OlKeTBRi3AVyHNSCnxVzDIyX9YPPKUmUTeDFFqmPesT2QTb9xpl6S8d0EgVGHL34
X-Received: by 2002:a17:907:a88e:b0:c46:8913:d89d with SMTP id
 a640c23a62f3a-c52621cb828mr104163466b.14.1796383474925; Fri, 04 Dec 2026
 03:24:34 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-rk3576-otp-cpuid-mac-v5-0-b3125c9a5fc8@flipper.net>
 <20261125-rk3576-otp-cpuid-mac-v5-3-b3125c9a5fc8@flipper.net> <20261204094552.62ffd53b@pumpkin>
In-Reply-To: <20261204094552.62ffd53b@pumpkin>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 4 Dec 2026 15:24:24 +0400
X-Gm-Features: Aa3M54rSU9mht6NKRyu_MMROgD-Wwj-sxm4Y2kYV8PS8KFg79gCP5D5996zIUtw
Message-ID: <CAKTNdwEF6nYP5-TuzkMi2CP2eV5TXarZEnEW5SQ4Cc7u_p4ovQ@mail.gmail.com>
Subject: Re: [PATCH v5 3/5] net: of_net: Derive MAC addresses from a unique
 device ID
To: David Laight <david.laight.linux@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>, 
	Simon Horman <horms@kernel.org>, Ryan Leung <untilscour@protonmail.com>, 
	Ricardo Pardini <ricardo@pardini.net>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi David,

On Fri, Dec 4, 2026 at 1:45=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed, 25 Nov 2026 23:36:40 +0400
> Alexey Charkov <alchark@flipper.net> wrote:
>
> > Bootloaders on several platforms derive a stable MAC address from an
> > identifier unique to the chip, such as a SoC serial number in OTP
> > memory, so that boards without dedicated storage for an address still
> > get a persistent one. They patch the result into the device tree they
> > pass on, which leaves kernels started any other way, e.g. straight from
> > the SPL in Falcon mode, with a random address changing on every boot.
> >
> > Derive the address in of_get_mac_address() instead, as the last resort
> > after any stored one, from a "unique-id" NVMEM cell. Doing it here
> > rather than in individual drivers lets any controller with a device tre=
e
> > node use it, including PCIe ones. Pick the derivation by the compatible
> > of the referenced cell, as the algorithms differ between vendors, and
> > index the addresses by the device's "ethernetN" alias, which is how the
> > bootloaders assign them to interfaces.
> >
> > Start with Rockchip, whose bootloaders hash the CPU ID as a lowercase
> > hex string with SHA-256 and XOR the index into the last octet. Follow
> > U-Boot's rockchip_setup_macaddr() exactly, so that both yield the same
> > addresses.
> >
> > Suggested-by: Andrew Lunn <andrew@lunn.ch>
> > Signed-off-by: Alexey Charkov <alchark@flipper.net>
> > ---
> >  net/core/of_net.c | 105 ++++++++++++++++++++++++++++++++++++++++++++++=
++++++--
> >  1 file changed, 103 insertions(+), 2 deletions(-)
> >
> > diff --git a/net/core/of_net.c b/net/core/of_net.c
> > index 93ea425b9248..1f9858d2d444 100644
> > --- a/net/core/of_net.c
> > +++ b/net/core/of_net.c
> > @@ -4,7 +4,9 @@
> >   *
> >   * Initially copied out of arch/powerpc/kernel/prom_parse.c
> >   */
> > +#include <crypto/sha2.h>
> >  #include <linux/etherdevice.h>
> > +#include <linux/hex.h>
> >  #include <linux/kernel.h>
> >  #include <linux/of_net.h>
> >  #include <linux/of_platform.h>
> > @@ -97,6 +99,99 @@ int of_get_mac_address_nvmem(struct device_node *np,=
 u8 *addr)
> >  }
> >  EXPORT_SYMBOL(of_get_mac_address_nvmem);
> >
> > +#define ROCKCHIP_CPUID_LEN   16
> > +
> > +/*
> > + * Rockchip bootloaders hash the CPU ID as a lowercase hex string with=
 SHA-256
> > + * and XOR the index into the last octet, see rockchip_setup_macaddr()=
 in
> > + * U-Boot's arch/arm/mach-rockchip/board.c.
> > + */
> > +static int of_mac_from_rockchip_cpuid(const u8 *id, size_t len, int in=
dex,
> > +                                   u8 *addr)
> > +{
> > +     char hex[ROCKCHIP_CPUID_LEN * 2];
> > +     u8 digest[SHA256_DIGEST_SIZE];
> > +
> > +     if (len !=3D ROCKCHIP_CPUID_LEN || index > U8_MAX)
> > +             return -EINVAL;
> > +
> > +     bin2hex(hex, id, ROCKCHIP_CPUID_LEN);
> > +     sha256(hex, sizeof(hex), digest);
>
> If you are going to use sha256() (or pretty much and other hash
> function for that matter) you might just as well hash the ascii string.
> sha256() does seem a little excessive, jhash() would do even though it
> only returns 32 bits.
>
> > +
> > +     memcpy(addr, digest, ETH_ALEN);
> > +     addr[0] &=3D 0xfe;        /* clear the multicast bit */
> > +     addr[0] |=3D 0x02;        /* set the locally administered bit */
> > +     addr[5] ^=3D index;
>
> That doesn't look that good to me.
> Setting the 'locally administered' bit doesn't really help with uniquenes=
s.
> There certainly used to be plenty of physical ethernet cards that had
> 'locally administered' MAC addresses burnt into their EEPROMs.
>
> It would be better to use the same OUI (first 24 bits) that Linux uses
> for 'random' MAC addresses - just with a random number that is fixed
> for the specific hardware.
>
> IIRC 'locally administered' addresses mostly exist for DecNet where the
> MAC address was set by the local network administrator and was used to
> allocate a 32bit value that identified the machine (cf an IP address).

I'm following the existing derivation used by Rockchip algorithms
already implemented in bootloaders both upstream [1] and downstream
[2], so I'd rather not deviate from that logic to ensure we arrive at
the same MAC addresses from the same CPUID.

[1] https://elixir.bootlin.com/u-boot/v2026.10/source/arch/arm/mach-rockchi=
p/board.c#L326-L364
[2] https://github.com/rockchip-linux/u-boot/blob/1c535d65b8509f388d09e49fb=
6961f49fda35a1d/board/rockchip/evb_rk3399/evb-rk3399.c#L77-L108

Best regards,
Alexey
