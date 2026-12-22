Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797941066;
	b=SOdmhma7IsdksCPwmZzd2e8wi7nBJ4DSjptkVjqSMPPCxPiAHV5c5wFGyXCryKGcnTZ7
	 gv1gLGJmX0xPFzJyCFywaPwebNdrJZvfq/cdZvIcYGtNArlzpq9B05jUcFSk2HtLMnyaJ
	 PVKSRQQHb+tkd5njNu6EI0I3eQ1ZGx/FFHGrb4Rzt45Tzt+PAb2LWpZ/P7CO+ag8rpdAE
	 mtD+h/Pm2Pth8zQI1658kwy/Swc7J5mqqA5gqBu85MTdQCgS5CmdhxvaSECk0pKQooEa1
	 q3nukezgp3FcI4hAkl2+h8vDOe2ToI/Yezf6uYczz1YsNy8oSfqSXW+R13BBlJsDq+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=huj1HCKUoq4w+ROMVwhpR2ZwUy1qt2y3dMRqwtEOjt0=;
	b=I62OGM+mYENYgwbz4x+8DzgXk93Hhs6QnxEhfHulRZa5vLcNjaFlZh8YaAWfmLiVosum
	 9R+FHgr1PwAHALQaEPvFJDcpyGQ6cQ8532/S2Rf+sdAvgnO75R4V7KkVwkS2OsrVkeRri
	 cXTt/1dseSBLsDEwPdho6bjUvBbNbjAeiDAO4Yr8seGCiD+HTdBYOJ5VR3OcCnl+7dntP
	 dy2biI4vZkIjUkxQ2N+UCvZpj+sL0BLhmc7oWm7e4VztOr06nFXwAW+5COZd0WXbVdlL9
	 aaCX8tBTKz9sRfJXaGbhibfvXPKAKU2DctN0ijVFMfSD2NGMfWE4vYSycARZq2CCyZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u3+yJ7md;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.44
Received: from mail-ua1-f44.google.com (mail-ua1-f44.google.com [209.85.222.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E08606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 12:04:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21E08606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u3+yJ7md
Received: by mail-ua1-f44.google.com with SMTP id a1e0cc1a2514c-99f22e15866so201276241.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 04:04:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797941065; cv=none;
        d=google.com; s=arc-20260327;
        b=Y9FstITc6Mtz/JQEHFqtAnL9iO51ShAY4tFq5rSwioJk4TMzsJ/ho/82nuQM7BYr++
         8Up8Zdt12+iPPNufCvLX9xWhO/xBZGSYn6YaYW1dlDD4EPA2GcYSafZVbX6/6Jtzaxb7
         8w92DvcYsJNDODFq9LnnlauIZ6UOIyUiRank2thV3pAXlrdZvFm9YEavVz5865UQQKrt
         LK9why/DI+XpeUxsF/J1R9Uif6PvhK3XM0rW/2mvyUgzLBki0bJUYJn9cJ26GZsLjTtc
         QXMCeMNx/QEOSDIYUOA++/n+mKXpZYmT8VBkc16hlNucZmMKt4Wl3CUacmrMX5yz4EHP
         BsfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=huj1HCKUoq4w+ROMVwhpR2ZwUy1qt2y3dMRqwtEOjt0=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=go4TQRY31sckqwwwOOWpfZUVeRqsVli8JK2IarvohfWuWLg5dYEhOpH5GVj6FK/mEH
         i+A9gTuBm79X9gYEDS3oPRlAxnLyF4Y2tdRG9zB+8OZ6jOWOxiDuslYqu+4+54zzI1ag
         8r8Rv8hfla8GcJAYXupQck4/D3nX5ttd8+84NBcNrNsruJRQwmQw7hmdmkOB4QdVmef0
         cBTH+bifa/YK1TtNNxSRH24e4NpB/XKtDxZGfHRsx82lBu8uXO04Xo4DNYpEThBjhSho
         tU6v4ZdAjBBmKWCF43KUTMr0spOHuNWFnvJBPJtmTkLdxBHE/pv5zna/tPWFx8qIarJx
         gVtA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797941065; x=1798545865; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=huj1HCKUoq4w+ROMVwhpR2ZwUy1qt2y3dMRqwtEOjt0=;
        b=u3+yJ7mdHLrjf37fSAfQs4SVLD1yQxeQPhFh0pgZBalmQCvDFBRBcMDTkAnaEjAjLP
         WaaKCx7K7UAJijtGIQfH8y4NhoHAQqlBFyJ+76+vEwx1C08vxtjmhm1FrpOOzTNBCo0w
         iz8peKvOryO8lpPLHfgbzSvS5xxwtzRhnTkyopfUO1OlfSlDOG29nSFMFAHp6c2t8QAA
         v45uPpHszU3M5/Gm3K0AbO6ZQ2IyAav7CHiTaCbSe4I1I+aBKa+dCEXmdshrUvs3TXxB
         kn3wZxAZAL1hgqz65V1vkulMz3cFEQyqyuqjvT+0284jP6pfhMHyzb+0c227p1wP4Xix
         Pv2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941065; x=1798545865;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=huj1HCKUoq4w+ROMVwhpR2ZwUy1qt2y3dMRqwtEOjt0=;
        b=Q0dcP6JPVgkyomhCiHChLHQxNsk6561HJMLZOiMQFVssGIFtiu6d723Y6Y1J+RwAjw
         uYhwxjgfeXPjgqZWCM2r9zstj/fA9KJt7Spac2rD9Ai4mwFM+cqx6AbLUQxpIIWBzewN
         +hmO9qTJymtjdXHVECYFIEwLbbAG502CJraPBlpKdQyNNmN4N/MvKGhnkkjzfc4IoNq6
         Wce11Bo2ioKPL90yw7XSRK7OVCtemITeZnPAM8UBu6HC0m3dtmqY08axXY/OrhXXdbWz
         YYfB8vpQurCtRDTN6coCeY/l0Mv+NvLBGMSziKBgia8XV1fiTDAUHjR5M1XTQCHQIsjL
         PUsQ==
X-Gm-Message-State: AB4q+uHQd9AxpnbKdGMmCQ8yEC+XOs2ezvJwv1K9g+V2L6qX3Gy8BgXI
	sNluMAePZegmNbZ2Yf52JmuCfvGLg54umVPVNovidgfJ5ZbLqd0yFJqD7mKKNCndonEMBvIPX81
	QsbObUvIzIDSzOOF6DYhvvjJoVZwB9zc=
X-Gm-Gg: AZFdTZeb8ojHSQd370EjZeY3HjBYk3zxrSexXhUqQLY3QsL8kc4FtFvh5Lo5IGe01tD
	/AgXHzHvoi2RAQvBl9tMsaegV3iCB+Uwu4aLE9h/v3Cu33Q67jVsMLciqSvZVSm2ocZndmuGtkf
	UviwCcjtmfAK5OHhS6dvh3maRksBDYOayQjJ8RQEUkWMpeaUlzDdAZsgSoBysGwZUopUPz9QYSc
	W7rUoxc3fQHoDOAU1g1f+iAt3YDooysdg6HSTJFmjTGAAYaTeKcKxc1y8S8aN6TPO8j8wk0gYO7
	cJioKO7PZMJp8+0FH/3lRkg590yzK/ibR7BXsmu2j47Azjbayx0/L0hxhPuPtX1rWmjuRUsHI9V
	kdvJDSIS1HQdKQiVA0fbYklPOk09jLVbXpLAYjBdtnC9MIrwXsN0Qm30uhcG+MCx2m1drMQusiO
	551Q7y5yYIZkvI7IVghi1vn/dEwA==
X-Received: by 2002:a05:6122:ec5:b0:5f0:4b0b:d836 with SMTP id
 71dfb90a1353d-5f1f4b3559fmr453947e0c.3.1797941065103; Tue, 22 Dec 2026
 04:04:25 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-overo-fixes-v2-0-8543c7e5609c@gmail.com>
 <20261222-overo-fixes-v2-2-8543c7e5609c@gmail.com> <sashiko-outbox-284232@kernel.org>
In-Reply-To: <sashiko-outbox-284232@kernel.org>
From: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
Date: Tue, 22 Dec 2026 05:04:13 -0700
X-Gm-Features: Aa3M54pCzWQCZ4-vk9R-evGICAXABs_nsFFN4di0SMzCr2AALm3Nr2Es0qHqqek
Message-ID: <CAKs2nDfasBc+KLtfY_PrtovjN_0DAHO5+=AvVtiV1yF4SPTMxA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] ARM: dts: ti: omap: overo: add the CPU supply for
 voltage scaling
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 4:56=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] ARM: dts: omap: missing Fixes trailer for Overo CPU voltage
>   scaling fix
> --
>
> commit dc9934082a5b6db8bfb26cd35cc7cdfbff5dcdfa
> Author: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
>
> > ARM: dts: ti: omap: overo: add the CPU supply for voltage scaling
> >
> > The Overo device tree gives cpu@0 no cpu0-supply, so cpufreq switches
> > the MPU between the operating points of omap34xx.dtsi (125 to 600 MHz)
> > without changing VDD1, which stays at the 1.2 V the TWL4030 starts
> > with. That is the 500 MHz operating point: 550 and 600 MHz need 1.27 V
> > and 1.35 V, so under load the CPU runs below its rated voltage.
> >
> > Link the CPU to the TWL4030 VDD1 regulator, as other OMAP3 boards with
> > a TWL4030 do (omap3-beagle, for example), so the voltages of the
> > operating points are applied.
> >
> > Tested on a Gumstix Overo FE (OMAP3530 ES3.1) on a Tobi with
> > Linux 6.18.67. VDD1_VSEL (TWL4030 0x4b, register 0xb9) read 0x30
> > (1.2 V) at 600 MHz before this change; after it, it reads 0x3c
> > (1.35 V) at 600 MHz and 0x36 (1.275 V) at 550 MHz, and the regulator
> > summary lists cpu0 as a consumer of VDD1.
> >
> > Signed-off-by: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
>
> [Severity: Low]
> This fixes CPU undervolting on Overo introduced when omap3-overo.dtsi
> switched to omap34xx.dtsi without a cpu0-supply, and adding a Fixes tag
> would let stable trees track and backport it.  Should this include:
>
>   Fixes: 1e633d713b64 ("ARM: dts: OMAP34xx/35xx: Add CPU OPP table")
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-overo-fi=
xes-v2-0-8543c7e5609c@gmail.com?part=3D2
>
Good point. 1e633d713b64 is where the Overo started including
omap34xx.dtsi with the 550 and 600 MHz operating points, without a
cpu0-supply, so:

Fixes: 1e633d713b64 ("ARM: dts: OMAP34xx/35xx: Add CPU OPP table")

Andrey
