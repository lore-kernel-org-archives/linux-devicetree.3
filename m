Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796392736;
	b=3ZtEcgeY1jmZSro5L6xqFm4HLjmXub/gcYs7yOZB+iottkkh3LpOdi21iooekQe3mErz
	 YH358SEoDvO1zrqx+PBWhpbVzPq9g2jntqK/9tZuzJpAxQ5YLUsdeBhJYFfdl8O8cHaJj
	 pqBtcUFGxYSNhJob1etaDSB3naag7yPvJicFCqRPEza1GKF7tadLnHnn0s38y+BKVEpuv
	 Y/46f7NDHprHPeCcnm+/V4zFWA5HDHXpT+z+BzRbcW+eMBaclWjn8HUcDHfKo5nIh8jpE
	 SWT8iy4M8G9zB3HBwH4nYBA9mU9Y3j3YA1zhiGH+ds2x/MJ88vHMVevtRIXatYM/cZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rUarRVXy2suWKO7m2Ivu4eoDpkyui9Wty4YIyRu5bS4=;
	b=ENiGzuz6ZwEXIhEUU2CMP0k1cbzU5+zgHm0j3TU3CAtkVnD81QMGH+XLOk1s2dZQT4z0
	 YkKV3f8AN68sMeT8gy6kpDpR7jZdqlOLOmGUtLTP+SRDb8gV5esW9f6TIl3OWFVDjPJqh
	 E2Dl+wS4hA4O0NeMtfDAPJUy0cSyhJV5s/zrWm+XTiCeCGwA54FlUJHnpqBfSLA1wjQ6o
	 S1P8mD9NKaNSn/5YqDrQKWPHoCrl9UaO/xisarXnn8mUs6LZzLFtguhTxwcrvaGljuKvp
	 y3VBbiEFpZVxuANcsgENIBtJSX0Wi3fB5uIdfKX9FrDt+pHl+cCVbezVNYNPjgcVqtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b="t0C/5NVB";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01E9D606A68D
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 13:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01E9D606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=t0C/5NVB
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5118deebcfso167256366b.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 05:58:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796392734; cv=none;
        d=google.com; s=arc-20260327;
        b=TMzzYAYvIJLQYYDlJQn3XZCRBV8YCSy3U0FrHYtf6CWAIU8l/A9ZiiYRGty4qENdlk
         CEP++/Wt8ij4ZemWkOlaG2XY//SddvMu4DFB9eV9LlcntHU+qI2cEIp3bklZfq6tTucu
         yKKgmlaArfelN9uI0icGDpRd6y7HIQxYw53Dh492HWYkUUbXvRm43ewJ3NWcqisfHfKl
         kDhBQb6pSKp/KNqitD+lNRjZjzQ3SWu2RJ2I+/9hqzvkIK+CfLUWKLnF/b8EI1QbArDR
         tXZMkP8TjAGNHrIqckFRnajqpkX7pnkbTL8+fi54wvIinr0pUE8uxhhlvRNv+74y9Y/P
         GC5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rUarRVXy2suWKO7m2Ivu4eoDpkyui9Wty4YIyRu5bS4=;
        fh=uD3HBjtygUPt6fSEhGeGkgyAWoB+dr381LDgMDDIcHU=;
        b=MPfI/7Yn2Ea5dCUK7hX+1+vxmyWWHD0LOFroYqV3hh+G6yd7ZBdBTidBBg4hBWdaaa
         vhsWhN2ZMOQHv6sL0Wrd10x41GwxZ7KRN7mdHegntxjU7dSG15/NYLDK793pICM2ftHb
         Vh9K/q4xZyokN6f+77cU7ZikUjGZXr6TTBOB20xi3hICFhA5SablZrw2RO/RdJkn16tq
         PJ8dk8pQAK22mL42amEtOcwuPueMlM3tsz/zs0YOjOTmJ4Kstxw9CB3Irdn2djw5UG2J
         d+q+Srv5t8OiDXeIZ7wRxZSjxaHkV8iMJ61BCQRSo7RxGg0LnyaVSSzqKiKPwzp61r30
         +YzQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796392734; x=1796997534; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rUarRVXy2suWKO7m2Ivu4eoDpkyui9Wty4YIyRu5bS4=;
        b=t0C/5NVBNZ1B9BR3Uf6g1Wz/1ChZb/R16I6sQ8joNWSfpLpK+eQkGCp45riMyDthEr
         hsQvGS6Ws7fI66mnqQ2YDKH7jdjUMiXechMzOHkb4LLxkgU+vE5X06z6vM3slsvuI0sW
         qIEZPU17cf2vZJUQwCWwoByLtN5aOlSrHLZiaOk8kxfQuyoH6FKB/E1UMgFOPKPBYGFg
         9ZSnoCLswB1Wyy9oXrPdw6YTBEWYTZYtvSqhTu8YCvS05nfGk8WoZD/Q1rrCcYvgA8sQ
         TZ+gxubjH9eHrhQWPoLyrOl/TOKBwfJ/2T6SWm9yc2JtnO27QIje3/fmem/E7sFD25V+
         wN3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392734; x=1796997534;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rUarRVXy2suWKO7m2Ivu4eoDpkyui9Wty4YIyRu5bS4=;
        b=mY1UGVEvur7XnXdoY6eBAFs/uBjyo3dxPXbmDQ05ZzT+b1d9p5d0pNwaXw7MTwnEBV
         zOBFO5DfFm1JPuyaa87uWx2wr02Q8rT48EwBLeh5PIOcwOHueftMcmv34aB1Nm5L7VhV
         qkifKkbdZFu39IuwIwBclUYBYf2lYIpUmxprbhgQUsI4lGq12JaxatyN9U7vMUMUpxZJ
         ElGFIvR2EbQf//rBXszPseYQ+0MJ7a4tEekCEGxcUtbF0SX8T18qhzAWM8tyAvl6wXiy
         1Gr63lpo2dwA4xguze3Ee9cknq8KwhlHhPPaVEQKhkdM/cxmH/pV0QZetMEN+/xAZQPi
         MClw==
X-Forwarded-Encrypted: i=1; AL+hErGzUJsda84Qz7hAC5VKiuyIjL2K6D78W9Jt9qKdtxDmLdGT0QmFuyRfuzDGKDMDGdFAf9zANPShaNDx@vger.kernel.org
X-Gm-Message-State: APuU4Z/FGQ7ZRAprv+LSHNR0cKnG2OEUHkr2c3PfUgumiiGIISGjnEd5
	j2V0cu6R+83XQ7urHVLz7jFA9LMj51jgXZTec8VcsFNf6z5gC9XjV1HU7tfUksP964/6M6Mw42s
	GVR+4FO0II/FdiYSmaQ9nz+qDNNuP/YeoNxWXS4aHAA==
X-Gm-Gg: AZFdTZcNWkRbb1qIGT1pZnEqUx1PP3xVt10Kvz1BTvHbcfzRQAuhTcRD6AcJ09FioR2
	Zr5ZQB7L0i8+HR6kg7I6UHJmzppRGFvZUdHKjdyEna3HidRn5coZfGzbww3DApPAp8aKmkm3Ax7
	sgdVwpAhcrS3FBua2RRrnf7f/gvdpoK61GK5as4fEVMDN1BREOgwz28EbQJlcIcTrMWP5F1ZOgJ
	gYbeiGjVgqU21rgMfnhjSuqsRQSKidM3/8Wa2+gp2iPH/H5ndE3jg0EAvLhrQ0UJWdsRbDbbljX
	xOxvLu0lI2cJqQtkr4Cm801vo+w+UzPCrZs18OX/Mrg0Qu6LWPhaoNVCvFRt6CGuB8bUZ8Yk03G
	HKCkClcXbloqaK159uyiUzk9zSgm4/N1h9tLuJf9lu50wMpLTnv9r+FBL+gAlq9sccOQ0
X-Received: by 2002:a17:907:3f9a:b0:c52:5646:aea2 with SMTP id
 a640c23a62f3a-c5261a3b3d3mr129569966b.7.1796392734391; Fri, 04 Dec 2026
 05:58:54 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120-rk3576-phys-v1-0-6382cd14e3dc@flipper.net>
 <Cu3H0uEZRa63R-pg_rJRCw@sntech.de> <CAKTNdwG470DfHBHOxsDs=dtoYT6_DHCEnYLuq9s1PmHn5mOKiw@mail.gmail.com>
 <AXdsrwhBTt6858K1mivVWA@sntech.de>
In-Reply-To: <AXdsrwhBTt6858K1mivVWA@sntech.de>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 4 Dec 2026 17:58:43 +0400
X-Gm-Features: Aa3M54qX7g9W1O7WvTjClNIvWv8G7Lw6CaT-_pZpx28hfQIMlFmKAV-4pXIpTJU
Message-ID: <CAKTNdwE6qYhyXkpMUV9U04X28Cbb3j6PR1nx3a-vZYq6Vo+jog@mail.gmail.com>
Subject: Re: [PATCH 0/7] arm64: dts: rockchip: Updates to RGMII PHYs on Sige5
 and NanoPi M5
To: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, John Clark <inindev@gmail.com>, 
	Detlev Casanova <detlev.casanova@collabora.com>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 5:48=E2=80=AFPM Heiko St=C3=BCbner <heiko@sntech.de>=
 wrote:
>
> Hey Alexey,
>
> Am Donnerstag, 3. Dezember 2026, 15:54:17 Mitteleurop=C3=A4ische Normalze=
it schrieb Alexey Charkov:
> > On Thu, Nov 26, 2026 at 2:08=E2=80=AFAM Heiko St=C3=BCbner <heiko@sntec=
h.de> wrote:
> > > Am Mittwoch, 25. November 2026, 22:58:09 Mitteleurop=C3=A4ische Norma=
lzeit schrieb Alexey Charkov:
> > > > On Thu, Nov 26, 2026 at 12:21=E2=80=AFAM Heiko Stuebner <heiko@snte=
ch.de> wrote:
> > > > >
> > > > >
> > > > > On Fri, 20 Nov 2026 14:48:08 +0400, Alexey Charkov wrote:
> > > > > > Both ArmSoM Sige5 and NanoPi M5 boards use the same Realtek RGM=
II PHYs
> > > > > > which currently share an issue preventing them from enumeration=
 unless an
> > > > > > earlier boot stage left them out of reset: at power-on, their r=
eset lines
> > > > > > are asserted, so they cannot answer an MDIO probe. Until they a=
nswer, the
> > > > > > OS cannot look up the ID to match a driver. And until the OS ha=
s a driver,
> > > > > > nothing releases their reset line.
> > > > > >
> > > > > > [...]
> > > > >
> > > > > Applied, thanks!
> > > > >
> > > > > [1/7] arm64: dts: rockchip: Describe NanoPi M5 Ethernet PHYs by t=
heir ID
> > > > >       commit: 693e0c4f00389a097d710577ed5c24c4ac3f75a7
> > > > > [2/7] arm64: dts: rockchip: Describe Sige5 Ethernet PHYs by their=
 ID
> > > > >       commit: 5d839ad9553f90c727157c45471a911f64cd067a
> > > > > [3/7] arm64: dts: rockchip: Drop NanoPi M5 PHY reference clocks
> > > > >       commit: 9c83b53e6c858a9a8f00ca82ecd1f46d2d723b70
> > > > > [4/7] arm64: dts: rockchip: Enable ALDPS on NanoPi M5 Ethernet PH=
Ys
> > > > >       commit: 620ad5b09bec5abd83d35bf23c1af1fb68eed80b
> > > > > [5/7] arm64: dts: rockchip: Enable ALDPS on Sige5 Ethernet PHYs
> > > > >       commit: e48f1d304f7b69b47c6f98b701aa6f8c84ffbb9a
> > > > > [6/7] arm64: dts: rockchip: Shorten NanoPi M5 Ethernet PHY reset =
to datasheet timing
> > > > >       commit: 5efab9e7c28448f6035e7216255f7b76b28ff97b
> > > > > [7/7] arm64: dts: rockchip: Shorten Sige5 Ethernet PHY reset to d=
atasheet timing
> > > > >       commit: a2a390e7fa9e73ff07d2a9fc002114e299483202
> > > >
> > > > Would you mind dropping the last two patches here? Sashiko pointed =
out
> > > > that a later revision of the datasheet prescribes longer reset timi=
ngs
> > > > vs. those in the revision I had, and with those in mind it's not wo=
rth
> > > > the churn.
> > > >
> > > > The rest should be fine.
> > >
> > > I've now dropped
> > > a2a390e7fa9e arm64: dts: rockchip: Shorten Sige5 Ethernet PHY reset t=
o datasheet timing
> > > 5efab9e7c284 arm64: dts: rockchip: Shorten NanoPi M5 Ethernet PHY res=
et to datasheet timing
> > >
> > > force-pushed the branch and re-created my for-next branch, so they
> > > should be gone now :-)
> >
> > Sorry for the back and forth here. I've just run into a Sige5 board
> > which carries Motorcomm PHYs instead of Realtek, so patch 2 breaks its
> > Ethernet connection. It's revision 1.3 and the schematic still names
> > RTL8211F-CG (like the one I have on my "main" Sige5), but apparently
> > ArmSoM swaps them randomly.
> >
> > Could you please drop "[2/7] arm64: dts: rockchip: Describe Sige5
> > Ethernet PHYs by their ID" and "[5/7] arm64: dts: rockchip: Enable
> > ALDPS on Sige5 Ethernet PHYs", too?
>
> dropped now. Hopefully that'll be the last changes :-)

Fingers crossed, touching wood and doing all sorts of pagan rituals to
make it so! Thanks a lot Heiko!

Best regards,
Alexey
