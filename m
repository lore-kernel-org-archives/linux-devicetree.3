Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796996380;
	b=D0g+PsPTo2PGYvhc/GWsjRJEMQa2rplN0GWHHiaOna8RCNcKB9yU2TqnkV89n9LbFJSK
	 gyF3UBtWpODeGAlkwrDu/HwMHQGn50zbAO1VeHRq7nrvkalBfoC6RVYV5IHgO2KV09VpW
	 HAOx/vF1JvdNKAlAOKkVgzUd5vGjs4fpVjq9p6/LXqSP7Pmpt5/rQP+t+yxisQxXWqdT+
	 1J8/L5k/p7t5oaIKLeUMWWOoiglaPb8qnaelCRFw9Q7cQDlmbUPG4idB/s3x4SUMEywSj
	 K6FCJJYfekUZ/SkEG7wKo4YtfDCsSC+EIYyeukjloTeh5FCIQz//d9tvhDrDmPQSvsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=afeBs5dn+/bBfwMtnDUiFTRwpFKTZGDndUhUFWFw0ZE=;
	b=XviBw3Ak3tzrX18rhlrV1crfTbmrZBs9ifPCQstWJoU92x2IBgc3O+dr4wbFPS+bLtiM
	 JkPub6+5yDE2Y+2r1drRgQhgYcayXSrO1lyaZZBm8HuA/xmb5txm2TOitmZhxuEiSfaPA
	 i7Fx6Qr2Ls+tzTCmKGBqhakdahqoUcWwOKekCuJzwpMSaHGm08jG64qD6H+KLePw/9adw
	 E9Kl0QPR+eiIt5VkGX2SFTuC+hksZgZbbC8opIor4cHjXj4fIbWoK7Pu9pet8SyTvosoO
	 dsbnNrd2wsqbQGKGyHCrz1+kBFXVFxDGTPC0ZXEPLuiHC3IQsXS32VXXEcAyGWKp6IA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DHX4xRA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6EAE606A689
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:39:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6EAE606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DHX4xRA
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo465536f8f.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:39:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796996378; cv=none;
        d=google.com; s=arc-20260327;
        b=DpwEPYsixj3vGVS2bIcEARO8py0Vj2xtgkzPO/hFskmUjdCbPBoGZ7Cz8/Ar2X2cUh
         yI2O5KQsPtCGm9aAvn+xlE3adphfHmJduFrLutzwnIoiou5UY+r1IYsdDCOFFJE39lD7
         gSrvgYkAUrTc3zYkUcKZ3PrSsvsTgRbXomlO7WaYg1c5a7JnexHyd5FQk4M5UnT0jIma
         mX+fGotZ+M0uDPuFAqphoDgZ0C29ZJ72SH0G1f7Kg5kI+wxnH/1KprMpz8yC3SfNDSmL
         GoZ396SVSk01C8GvrfCtIyKPfpxskwV7NKto0lW08pls2dwxoZqA4bHNWQngRbe0BpEv
         CxJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=afeBs5dn+/bBfwMtnDUiFTRwpFKTZGDndUhUFWFw0ZE=;
        fh=Jk7G+TnSFO/pUcmYVNOd/x44x47mAVwwKcFNLmih62o=;
        b=CuZAOw5MddxhfxTKw2A5RTzzFHgwEGzsRPiFL4zUuiNlvqwpDat96S2UVz2An4fnrj
         nrUl8NEfRzddFXSNGZS6/lqrePqmItNR+cl6EjZwxhUXpFjT5gt1k6Wy5/xZlbV2oU1V
         RSyuJz43fqx3+mfk82i/cgEUMAcviQzNMmyV3S0DcuGm0OmWfYry1TJsB3kckrMBzsZA
         3UToxvmiFBWsnqC14RGfOZ5Rp0alVJ7PJOyafsHxcfOgavQxcz2gnXPF1VGHzhe0PdTy
         CBNe8aAlKNEz27IeAeXPTXAEmXwngdi1FBonwPSFI1CxjFYD2CguJ8/4Jv7P3fSZP0nX
         lUBA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996378; x=1797601178; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=afeBs5dn+/bBfwMtnDUiFTRwpFKTZGDndUhUFWFw0ZE=;
        b=0DHX4xRAh+4ZUgy7BnTSIltz5QdADSyqxm6+6NzqBzjYPYONo2hv4AdkWhilI7D4Ji
         pc9qKc/2/Jf7lZ/lJP3KIXD2xbaIh3PvIWBnQa/L7+bSQO89o3Wpa0kiy8f/tm8JoXJD
         ZnpDVSTFuR9ASDqQ7hgZ8z15PhPPjFGDPN9n0UpPF3dxNE+bz1+CM2UEeK6Bor32wbKf
         HlRy9mlwCJGq+Xv4sjdAlePGj/0vC7a6dqlQH9fzqC1nglT3q2H5WeFoGB2PavlTayhW
         OydDiivFqAtMzNZcPsnlxPqf7/87/qQpCrtSDSer9IxSePOTj/v6DvR1n7yUV4sCu7xG
         xg4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996378; x=1797601178;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=afeBs5dn+/bBfwMtnDUiFTRwpFKTZGDndUhUFWFw0ZE=;
        b=I6vcKNNFQ0y4qyBTUC6Rh0Spmu8cKPsXg4N6jVUasHlLmubhnboIFclw2z6q/ZajHN
         og9Huuy9vUDGEkiLfyHT3WNEtQAdM9g9C40Nstz/6mfjVodZdMoUb2zjRaKnqZG2fh6+
         yt3VzxEaEh5nh8bntDXz/TnhbcEdLku/0P+VhxO3QG8Mgen8KjpHuetUxL5qvCeuhptO
         +VVvRhhZ54jPCyO80L9DyxErNMj8mkxalGF1lvod83EwDsITmGj7PqP9XkixzWgH0Grl
         CT62beVPYQKbaGEkc5KhpJKlbnD9jC8691BZfzVE3+ybNRBgkt+q7eIDB83dsAfhQtWd
         ueog==
X-Forwarded-Encrypted: i=1; AL+hErF6j4Pelrt2o7Nwv0N7ouVG44v+IThMJ2RaFfFiPYyGjaSEQzDUZsm7ckoFr451SFiFixudAtOcbMbC@vger.kernel.org
X-Gm-Message-State: AB4q+uGQv55g7iSw/mUEuUvNRse0hXQ8hLLh4uWVJBzESt85izfFIgeq
	YUTVVNMeLwf06WqzDSWIpaZX54At3blQE0ppknoV2qEyNvXZZGf3UjjvddjhqGMe/VAM7+5ZFyN
	DbTN8a/qpAXyFPjFlTLJrlDzpYbBzkRk=
X-Gm-Gg: AZFdTZff84+qNb5e/mN7hCp8OOlHMGw7plsygsejmHu0eIE0MzRHUoOC09UFdQUsbFR
	g3y2Nvxt151a3+cwar/cgK6UztfYdrASDXbdkOvG1/h1SFIpOL8YvPh6FVVPT0R4to85FnuQuq9
	3XNgeFRENPXPGR5lPc3V1MGwK+h5v8bdsohAp9O8f+ek7A1z8Deq+TYhzl2jcIZHxeG3YvCHg0g
	f1u2umeSiGUVhiQxOVz4nuSFUMY83b4z7oe702Dthi1nGvQzfSgEb+A7prLB6T/TDae6o8KHuVU
	DDkAAKjsz15EtDdO8YZF45lqN9d7yEbpEjmwFPjX3E6IMkCFa4Eykk91ATuG5ZIvXw++gswGpSP
	BJ1pY4U8rd8+oG1AgwBvXgjRMeXpr11+WdiOmY9Jd+ZZaz7qSFeDsThzlapVEjD2QaiG5aElxUp
	xw1X6VMQwCFqH68q25KgqX4utTLpbEL+J2dfLOeepZnbEGoqvWlU4ulmb6sm957DZZD010QgtAg
	RHwa5UtRg==
X-Received: by 2002:a05:6000:2004:b0:4e2:b53c:87b9 with SMTP id
 ffacd0b85a97d-4e393813044mr3569928f8f.25.1796996378025; Fri, 11 Dec 2026
 05:39:38 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-b4-mali-c55-renesas-cru-v1-0-af710f42ded2@kernel.org>
 <20261209-b4-mali-c55-renesas-cru-v1-1-af710f42ded2@kernel.org>
 <CA+V-a8tu-YJ8qSvzQ5p0ScS6KnZcLVzNAAoY-YXd5CW_UG0XwQ@mail.gmail.com> <CAD++jL=hkSainFRFNKXgkMPr5QssaR2wNaFRDexHyUTjpZz+hA@mail.gmail.com>
In-Reply-To: <CAD++jL=hkSainFRFNKXgkMPr5QssaR2wNaFRDexHyUTjpZz+hA@mail.gmail.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Fri, 11 Dec 2026 13:39:11 +0000
X-Gm-Features: Aa3M54oVaTdmHd5RLq7NiEaLRO-mqPvDZ3QrDLQOc824xm4GYeirIcKixXlvHlY
Message-ID: <CA+V-a8uo+iFLexA7b+DCTSdP9QhpT0B=_6qk9PN7W+k_jyhxng@mail.gmail.com>
Subject: Re: [PATCH 1/2] media: dt-bindings: renesas,rzg2l-cru: Document RZ/V2H
To: Linus Walleij <linusw@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, linux-media@vger.kernel.org, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 1:21=E2=80=AFPM Linus Walleij <linusw@kernel.org> w=
rote:
>
> On Wed, Dec 9, 2026 at 9:57=E2=80=AFAM Lad, Prabhakar
> <prabhakar.csengg@gmail.com> wrote:
> > On Wed, Dec 9, 2026 at 12:07=E2=80=AFAM Linus Walleij <linusw@kernel.or=
g> wrote:
> > >
> > > The RZ/V2H(P) CRU uses the RZ/G3E register layout and resource
> > > interface. Describe it with a SoC-specific compatible followed by the
> > > RZ/G3E fallback.
> > >
> > On the V2H(P) SoC the CRU IP is not identical to the IP found on
> > RZ/G3E. There are  fourCRU channels on V2H(P) SoC where CRU0 can be an
> > input to CRU1 (and CRU2 can be an input to CRU3); this configuration
> > is not possible on the RZ/G3E SoC. The driver for this needs to be
> > redesigned. This work is in the queue and should be posted soon. If
> > you have bandwidth for this work please let me know.
>
> This sounds like I should rewrite the patch such that RZ/G3E
> is not a fallback, simply?
>
The media pipeline for V2H(P) will also change. Since CRUx can be an
input to another CRUy all the CRUs need to be in a single media
pipeline. So this would mean we also need to update the driver.

Cheers,
Prabhakar
