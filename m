Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796195213;
	b=dKKLh4SIl/bUJ680LiF9TeHCb3GVIhTeFcZrfpuy98M29Pv0BElAB5RI+QnYcQzbN9jJ
	 uZFpkkhXNUY8+fL+H5Qz4uJG8QM5kWQbufq3enptPCTTgHtqBdiqKS0prLIARba57jo4w
	 IFlVHXwCT4KaGng/KDwTLy5KX8YtPxsq8cjDfjU+5xJmZ6ttWfGLtI5NrXypL1yZUXwtZ
	 lII6qir1POsRTyxjdNfHBGU7cIezZb5c6VPr7HtE03byTfuY8lcvyqLU6FCKmjr3dM6j3
	 iqdxG3KM/+ETCamZCTlAnXg56qQC+ePWY1ma9/yMT4odRJaUZZepnzb9DbzqPj7ELyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KTwzfNo4budaix/NxBTg9lOdMY/eQhHMHVmYkqiNOLs=;
	b=cmOg/p7HMjHVBkb1DBWgMukc8TzmRpic/O3bnj+AK+KtJHzJxiM4h/ZiacaO0hYTValD
	 7vy189Htx8C4+Njr8lpnFHhLx+rPtW4Ly8TAE+u8NQQxT0BXtKj9kNca5NBigxK7twq1/
	 s1Z3G5GQDTANSKHDH68CeDOYKtVCDpYmX/Jjhilu9GuXzYlyBQYRGKiLlFDB1UE71/RZq
	 aaPXMGXPaQ7GISwhApEUStQM1RGw102vm4pSWup8myItFPcL/X3H09oXJp9BEqCvRIRtl
	 0p7GEVE1j5JlEhQa34Azk2R/FRNzJ3q1wmXAuwNjtDQW9VFFG/BduIZrYF2v9uYrwZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3Cl4A+S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D5EE606A325
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 07:06:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D5EE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3Cl4A+S
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5786e099cso13129858c88.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 23:06:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796195212; cv=none;
        d=google.com; s=arc-20260327;
        b=g3qCpjsBvJbHUr/SfHlfecv5m0aAt7iYbHCnErJZKg/Qs9WZoZKeaJ3asOAt8U36HV
         U86a2tstXhGy/aKEwptiZQcqTVipi5PMvXJ3eMpUcsgkOQ0dWws8zdgRSzi81SbnVMG1
         H6VKAq4WLank3/bAOB6gtT4JxbrMfs0bV1Vw1p3qfhCJGTkUb5q5adNRwzHvG3ymSEEM
         9jfhhRwINYt3mwWT02w01sTn8Qg2lxrHcugV0avKnBTGK+nTEyy0yQAOufROSvjDUMhP
         ebUHb1gqGeX57f+VfnTw2KNaXjyV5pHSFjvR7fGu47T1Q6FXuaYnV12y2koVxW2Is5+X
         dShg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KTwzfNo4budaix/NxBTg9lOdMY/eQhHMHVmYkqiNOLs=;
        fh=4Mna4JDnjoeVFi3spsiYcQpxdyF00/MXzUdKMWpw+Es=;
        b=P0yN1zTjWShY9gFAUvEvXG/eTylrz4DzsMBLIFKQcOcWlooTuUJwhid/l7rYqzzN8N
         rYas6jCKMPuq+/u+3V7GvLm9vw5fPi3ae9DbFBLwRE7kunPBNiNiRD0L34xmZzvyhmVR
         HuUYiCOgd7GiApjm1R9xTAamKkOdS0qgJZP6jtqk/MXSX05B05ZNHizXMa9oAxNQRNfg
         yxJIj03FUAHKwcnNY9D5H64HoKUdawt3w0KmE4h20CCFbmv4Pb0H7tpWs7jH4hjahjTb
         0CAfO6QadF7N7oa4584SXX8BA1wvpn3SJG1C5B9TWqa0me8Ex9AnN4GNQuiyLKl4nq9b
         RzYw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796195212; x=1796800012; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KTwzfNo4budaix/NxBTg9lOdMY/eQhHMHVmYkqiNOLs=;
        b=s3Cl4A+SqloLJXfr1Pa+vE0tCLYiRV13dTE61d18DroMuM5eMJmbw+CIE/zeV1U3A1
         NfWpxyPtzZ9XEtd/YZb1EwLI12hc4bxf4jUtboq0ippY3dO/vIVZHu9hoU6Xuk7GQDw/
         QgHHcFOHdS9ZqOxE4njpqyw5oPtSdDmMTtOxtu2tu1dx9L1SArB6+nkWJfm8B2VNXdzs
         W3IJPEjBMpb8MLImgAX8qw/Gn7MBUNasZ3IfhxPKiGna9O2Csz+dDIGjW2BSFpg9cMPN
         Kh6VNTum/YYWt7ghl4yYfNfui6frNkF4Udkxqf+k0Fw8k3Qvc1G5/r+n0lnkqmkMvvuX
         XSbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195212; x=1796800012;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KTwzfNo4budaix/NxBTg9lOdMY/eQhHMHVmYkqiNOLs=;
        b=rNphP3Zp+VS/0EINn5XcGkw03Sl589lb2jpax0ljJeoGVif4OgMGHQAGxLMFnFJlQh
         RVEtvvxCNSkNNid4+G/uHUBPJKeMOvHc4E6peGoiepzIzw7ahHxE/Xdk7ME1NmZG0zZi
         cw7gaR7FfYyOrr5UbNryormWqCuUxEJ5znogr6AMGQcvfqodbgKeG9OhqgguWNEe0ni3
         O9pewM7p1ncnVJpZAtYVlM5WyBmJ42XdfAdZ/UMpqlmmEKiXYLZ4LcDe21U0ZONCvrGa
         SJWdighXBmEfYYQl2LvzDePYO7YbTrPbD10GWpg8qbj+rFtB8npIvFSZc3sopaPrH5/y
         AKtg==
X-Forwarded-Encrypted: i=1; AL+hErFXyXaZt9fS2S0FvlPebPBDeQL4f9Dt4RJ20nVCWfgG1r4p+1PIi9C0FQp4vv7csw9olC9yPmAnAONq@vger.kernel.org
X-Gm-Message-State: APuU4Z8J5rt0CNwMM9AdYue4kwd1WhGcB7lfR1+KiOsj/qu3b4XJi0Cb
	oYXgg2usB4/dqrUBMjfrH1N4l69vHhcrb7SAWxVvn+pdjrpMliZ+/MljQ4IxOjOI2L7SlM6il1z
	cM6nLwU5TpeNWdm158b+WhRdkYOvGiks=
X-Gm-Gg: AZFdTZePNY9OPubrECy7lD4ccxM7SPHcl5F9XztTGlnby5kSn+hOad7RE1ev0kZVt1p
	YDMal+v8qqqQlRpO+GZKslsvfLRqwwLpj7eBqVqRSyRxQVbzhjDqUP1O7mAWaQ0JBrmni7B5xY0
	ctvtWL1MzBW7Vi/DjEv7fqORP6L6mz4mPFki96XCYCovUcC+qAO+pDzSDI+i+gKrtm7+3IHOWO0
	1HuHCdFGPpvuFOaq/CGQF1nOX7GyUdjynypF4M1UUZTwMfGYSU1i+yUJDPfl6rO34OveailNoJB
	bJCYP/2p7OephPwUAmarXCjbXiqt5J6XDRYFz3LMu34OE3/BAl7Q5/SThCmzLQC8TFbGNSjpU8s
	YETzAVJgSOij1SYXaEKNv6JPqvqOIqdupc8o=
X-Received: by 2002:a05:701b:42d4:20b0:1b5:43d8:b82a with SMTP id
 a92af1059eb24-1b55689e7b7mr37464637c88.9.1796195211350; Tue, 01 Dec 2026
 23:06:51 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123-fix-bpf3-eeprom-v1-1-df8cce6ef2b5@gmail.com> <20261202064313-GKA94693@kernel.org>
In-Reply-To: <20261202064313-GKA94693@kernel.org>
From: Zixian Zeng <sycamoremoon376@gmail.com>
Date: Wed, 2 Dec 2026 15:06:39 +0800
X-Gm-Features: Aa3M54rcxf3VO91Q510yDl5IueJk_DfQUPPrktH6Fsp7NAIQ4wR5OWsv1N4JyFs
Message-ID: <CAKyUbwWLm=0-e7HatfeXx9Chbbuk=9K-PMCDzcm-x3Gmyr1XBQ@mail.gmail.com>
Subject: Re: [PATCH] riscv: dts: spacemit: k1: fix the EEPROM page size
To: Yixun Lan <dlan@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Aurelien Jarno <aurelien@aurel32.net>, 
	Vivian Wang <wangruikang@iscas.ac.cn>, Junhui Liu <junhui.liu@pigmoral.tech>, 
	Michael Opdenacker <michael.opdenacker@rootcommit.com>, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Yixun,

On Wed, Dec 2, 2026 at 2:43=E2=80=AFPM Yixun Lan <dlan@kernel.org> wrote:
>
> Hi Zixian,
>
> On 12:41 Mon 23 Nov     , Zixian Zeng wrote:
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
> ..
> > Fixes: bfce75e2345f ("riscv: dts: spacemit: add 24c02 eeprom on BPI-F3"=
)
> > Fixes: 46a8c01700ac ("riscv: dts: spacemit: k1: Add Banana Pi BPI-CM6 I=
O board")
> > Fixes: ac436e6879f5 ("riscv: dts: spacemit: enable onboard eeprom for O=
rangePi")
>
> Can you split the patch and have each Fixes tag applied to its own board =
dts?
> then, it would be more easy for stable tree to pick the patch independent=
ly

Sure, thanks for pointing that, I'll split it in v2.

Best regards,
Zixian

> --
> Yixun Lan (dlan)
