Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796093026;
	b=juEiBIjVMO987hIf25iZbstJdqM0gOnC0cK+haT4wqsTm5eEJRdxEGwa3QBuf9fkFPWy
	 lSw4poaIKkGgfBo6ixIyjEmQPwsV0jxvjac430sFcX4V1RfoRIJdak3ry9jf2RSSRWsaV
	 VNmSLIDHjGf5nrlS9EmhvbfsfdSRFPYgCvBcZ7sfu15aUttVETWiuEuLjyD9VA9UIl4Sa
	 GSB+elxeI6cv7K3zY90XvgL85tZOUtuP8vs5zTy/kksPtvmrrWIM3Kt4cs32ZHsQb2eHm
	 cki10KebuijxJHHDLL4Hkn1ZJqJaSp7v7UNrdwvsl4b202OT4MAN8Jb/umND1INzSYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=R4S06EuehDcgUGdCPDUxXvi5to4OIoRyq1HD8ROmoL0=;
	b=l/oamKAQrFod/SsBzp8xJPv+0RRRHVHU3VwgfvPC50JA6jUl1++e7j17/xKmf2FmFMb6
	 QEpz7S3H0dHWiO4Hd/dtTmjogNj/P7lrbCJzgiGq27qt3dXsDxoFXcBgTtE5RcL3ZDNMT
	 scE2FSE3tWQirImsMudmx5jI6saM+WtLFjdBEJLVpoJBBNJhnpJ8a4uqdoR3bjhlmslO2
	 6n4iLkB5dgAuICMEhJOKLAs9rck9MxbsFuXX8K8wFxrlFKvDzOs3MG/YShbhNxztQszms
	 NIg9UkBoexiuN/AUS2pGbDn1kooeBzUsy5cQ2SfK2OlxGGfM/WHS+W6L/qAAdF3SzIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v8dyDKsm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08F64606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 02:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08F64606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v8dyDKsm
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5786e099cso11191595c88.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 18:43:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796093025; cv=none;
        d=google.com; s=arc-20260327;
        b=ML8h+ys/HzWQNLV9XKnZvc4ffBAZFbS4rNSAJFPXVU+q9ihPBECLrXRRvNEDMx0XBj
         NvhMf6Ro+qTd1zHIIEMXCuMK1xtD55I8G+8jdKA6vzSQfAwZcbxdoPdkNc8bUjGaoEYJ
         9GOv6nuu3ebMNZJJgONBPJMWYxWOGxzm0qiAZ7A/n8HCqS+80BjHUgLU8bh7/rltWa6n
         0lM3HgSj4jZG398IcuA4pAlkL4tpqaHuq2a7/wEf9sUflgisS10+JgSi97BirJBR+CDL
         YARxOuCo+ynhM6h12sZMIcnMWrOff52RM7qrpWA1fcZaPTVCJtAIPuOVXFt1YAaAzoPH
         hJqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=R4S06EuehDcgUGdCPDUxXvi5to4OIoRyq1HD8ROmoL0=;
        fh=77XJoDFqeHD42rkjFbiQgXDInZMwoxhr0wChbo76wY8=;
        b=ovYJms04k0RIK8w5EtmB9yjIX/59Ospiy84K8zGrDYF5cMISygVwftjgt2cHoDIJku
         /yU1MM58qvPf/X0GdT/CZQDpVHkC3Ml0XiBiVFQQO+ZpFvY7VX1OA0RoNvghIgEZljgn
         ffyhjFA3oU/PmmbVrSQ7q0hGRE3ImvMTgiE2oaKWk/zO+f7lySTWDAel3OjpD7pxEsGf
         XeIxyRcGFYOdGebIC5wEzwasIVucLvvFlwpZgf3enMEoQbi1HeSn/MySmG6X3QXl4kR5
         iNCcG58vYm6j4Ba46AUCsvlwRkR1VOOwnPpo2e3AzPXUwF70UB8Rj0tdaeJTpTdQPSXu
         /HTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796093025; x=1796697825; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R4S06EuehDcgUGdCPDUxXvi5to4OIoRyq1HD8ROmoL0=;
        b=v8dyDKsmhv1xgNDCS2gfLujhL9fg08+AF0Vk7fGlhF7JJtTiOEDklKZOx86vZcyXRf
         /EPq7HNSKHeIkILBTkaehdhaG5010nLaVSflBnJxLG/nEfkcm4+akQOjgrAehQvpLRcL
         AX9xAs1ocQD8F3VM5bv3UUgcD38oyyccubAGdvuzFPIViKseNEo7A4gbxLmL7Yld7r+Y
         ERsllcfzqyNN9Wj6vLrlZTyrg8KSVjcZiujX8ZHQzTlXCRAjTkNhkyFy7w3LvMzCyqWm
         oEIo0FJ5ogkAM1AmifyPTKwoHWK967TcLMzLrY2x6tNNKDADoYy3ies7VTLuiXHPgq7Z
         bO3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796093025; x=1796697825;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R4S06EuehDcgUGdCPDUxXvi5to4OIoRyq1HD8ROmoL0=;
        b=qAft8heQ9J08ycv3GsoW/39lkPWLtaDSQgENARz+hICL8J8IDjc0A2V2gXeU37Qjr9
         6ScJwZs0Bkt0L9sBN+7copI43cFTl1ydjm6PuljUSB5dxAdh3uEGf+IpvK0V3dkwB3RS
         0PeCRHy2ayyp+30C6kUbiXYwMGnFbM63wvRMCC81OVR0HiB4d4R3E8PQab8eIttlIvHR
         MWKsB0GEPUA3dFElDBqOjF23xmdjENz6rkblblr6s4ocC7CNO64ceUn1u9Qwbj8+38Wl
         +4tPPsCJslOtEmZcMDoAgI8DaMO1Fj+GDdAYyuk641TwWc1Px4e0N1nHc5mDB7BRCin6
         DH7A==
X-Forwarded-Encrypted: i=1; AL+hErEs+nWox51RwZhZlmdUji/10+nTWXC2rLmIXSIlS0juZO97jyImyO1Fj2LDBpojTY96X2rjLDPWy+9y@vger.kernel.org
X-Gm-Message-State: APuU4Z+a81x7OkuT+GBkMvAHfFrvyemQBD0RD0ij5oI/sZRVIwtcg3Ar
	FJ2MlaO1i/3vJ9VYcAt+hoBIaavPq7gTzB2XEXHvd6U2dL9FcNhjie6vkmqX/XMQP2sQ35qLKS+
	BmItsPM2N5BAKfxyUJMvbPibsxJS76zI=
X-Gm-Gg: AZFdTZdTeyDaioR0eT8GDc/B/OQ3zkZ06WA/eaAkYxocK/T2me6Ht69WUwp6crr+IM7
	wOtKwt6sFc9VQ2/k9rsIKX1PlJEFJXkVOpSxsRayrVR29mZrxPqVd1bzMQf8FcW6idcXActBAc6
	Rn0rtRUIKf9jU0HURLRHVmGJklDoyCn5NoZccjLb8psCVqzeLKVaq4ic/XDzUmwJf9oc04zLqCd
	peWJpbKvHvyV8/zHYONjUuCZIOy5RXAgzc3fddfkcWrbwp8cs8sd36UeMNR41wLG/DtPEyEZSsT
	lompnO78mseKodPJl00Ql3a20csyMmTp/qzl1WfvIDks1jy96Dwgkl60Ait5y1IUUaOoICy5/1N
	x+kzQPsG4HtVDLOKSJicaEnw5wjnoCkaeEgY=
X-Received: by 2002:a05:701b:291b:b0:1b5:3878:a9d2 with SMTP id
 a92af1059eb24-1b5568e950amr29158549c88.20.1796093023368; Mon, 30 Nov 2026
 18:43:43 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123-fix-bpf3-eeprom-v1-1-df8cce6ef2b5@gmail.com> <DN89FVSURM42.1ZYQK1K2T0CAN@pigmoral.tech>
In-Reply-To: <DN89FVSURM42.1ZYQK1K2T0CAN@pigmoral.tech>
From: Zixian Zeng <sycamoremoon376@gmail.com>
Date: Tue, 1 Dec 2026 10:43:30 +0800
X-Gm-Features: Aa3M54pGPmcUWivSlHOnkLk8_GU4NEIvXfAO5UfcUMlAb8PEsCayltL5JZv8lEY
Message-ID: <CAKyUbwWZbbecQwqVO4u_m2zjrDXxuRjNjj-5d9bKjTUubATwGA@mail.gmail.com>
Subject: Re: [PATCH] riscv: dts: spacemit: k1: fix the EEPROM page size
To: Junhui Liu <junhui.liu@pigmoral.tech>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Aurelien Jarno <aurelien@aurel32.net>, 
	Vivian Wang <wangruikang@iscas.ac.cn>, 
	Michael Opdenacker <michael.opdenacker@rootcommit.com>, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Junhui,

On Mon, Nov 30, 2026 at 12:29=E2=80=AFPM Junhui Liu <junhui.liu@pigmoral.te=
ch> wrote:
>
> Hi Zixian,
>
> On Mon Nov 23, 2026 at 12:41 PM CST, Zixian Zeng wrote:
> > The bananapi-f3 carries an AT24C02 compatible EEPROM GT24C02B [1]:
> > 256 bytes with an 8-byte write page, which can be found in schematic[2]=
.
> > The device tree declares pagesize =3D <16>, which does not match the
> > eeprom chip datasheet which declares pagesize 8 bytes.
> > EEPROM pagesize of k1-bananapi-cm6-io[3] and k1-orangepi-rv2[4] changed
> > together, based on the chip model shown in the schematic diagram.
> >
> > The TLV EEPROM on this board holds the base MAC address and the MAC cou=
nt,
> > so a corrupted write leaves both Ethernet ports without a MAC address,
> > which is how this was found.
> >
> > Link: https://www.giantec-semi.com/uploads/20230414/GT24C02B.pdf [1]
> > Link: https://drive.google.com/file/d/19iLJ5xnCB_oK8VeQjkPGjzAn39WYyylv=
/view?usp=3Dsharing [2]
> > Link: https://pan.baidu.com/s/13UTY_qM4gGuVxsZ9U7_Xpw?pwd=3D8888 [3]
> > Link: https://drive.google.com/drive/folders/1pcI_U0C3VJKTCg8A1zj08CwNb=
ohnONSR?usp=3Dsharing [4]
> > Fixes: bfce75e2345f ("riscv: dts: spacemit: add 24c02 eeprom on BPI-F3"=
)
> > Fixes: 46a8c01700ac ("riscv: dts: spacemit: k1: Add Banana Pi BPI-CM6 I=
O board")
> > Fixes: ac436e6879f5 ("riscv: dts: spacemit: enable onboard eeprom for O=
rangePi")
> > Signed-off-by: Zixian Zeng <sycamoremoon376@gmail.com>
> > ---
> > A TLV write through u-boot's i2c_eeprom driver scrambled the EEPROM
> > contents and left both ports without a MAC address on bananapi-f3.
> > I checked boards schematic and eeprom chip datasheet of bananapi-f3,
> > whose links can be found in commit message. After changing pagesize
> > to 8, TLV write and read works as expected.
> >
> > Other k1 boards which includes k1-bananapi-cm6-io and k1-orangepi-rv2
> > changed together. However, I don=E2=80=99t have these two board. Be gra=
teful
> > if someone could test it. Schematic of k1-orangepi-r2s not found,
> > so keep it as it is, but true knowledge comes from practice.
> > ---
> >  arch/riscv/boot/dts/spacemit/k1-bananapi-cm6-io.dts | 2 +-
> >  arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts     | 2 +-
> >  arch/riscv/boot/dts/spacemit/k1-orangepi-rv2.dts    | 2 +-
> >  3 files changed, 3 insertions(+), 3 deletions(-)
> >
> > diff --git a/arch/riscv/boot/dts/spacemit/k1-bananapi-cm6-io.dts b/arch=
/riscv/boot/dts/spacemit/k1-bananapi-cm6-io.dts
> > index 2c2d78aee98a..23a1323df30d 100644
> > --- a/arch/riscv/boot/dts/spacemit/k1-bananapi-cm6-io.dts
> > +++ b/arch/riscv/boot/dts/spacemit/k1-bananapi-cm6-io.dts
> > @@ -101,7 +101,7 @@ eeprom@54 {
> >               compatible =3D "atmel,24c08";
> >               reg =3D <0x54>;
> >               vcc-supply =3D <&buck3_1v8>;
> > -             pagesize =3D <16>;
> > +             pagesize =3D <8>;
> >               size =3D <1024>;
> >       };
> >  };
>
> The Banana Pi CM6 has two EEPROMs: eeprom@50 on the core board and
> eeprom@54 on the IO board. I checked the schematic, the EEPROM on the
> core board should have pagesize =3D <8>, while the EEPROM on the IO board
> should have pagesize =3D <16>. My actual write/read tests also confirmed
> this.
>
> Therefore, the CM6 change should belong to k1-bananapi-cm6.dtsi, not
> k1-bananapi-cm6-io.dts.
>
> Best regards,
> Junhui Liu

Thanks for your testing and correcting. I'll fix this in the next revision.

Best regards,
Zixian
