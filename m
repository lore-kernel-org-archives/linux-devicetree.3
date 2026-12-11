Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797016646;
	b=mnPzJk2Ur5M0ftNmT4AwtrVZPPH/BJqPz4F2dxOPgJfyfIDYlc3xFKrkurcgqNYsaeo6
	 Y23skdOtZNYGqwG7Xqs0THY937amKFGOG4EVHZFl1Hh5Ud2gyu9S/JDqQO6/BGtKpF0Fd
	 pSeAxC72R8r+SQP61+ATKRQa2+jT5F76uFfN6mZ6zXn4XS09HVKK4gegLY7lMwiDEKFVs
	 Zu4GI7xyh4Rtu+sEpuYqQrEiA8neDpkf2NG6olsPWAD6EQ3u3iT+XquGQNI+xwuoB8FFK
	 3bShLbaI1zRM5OM/qDCrCwe/t53EaZpRgW+0pyMAGpEuQGkzbqPexara/TWaF0+/zng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=FMaRRkDry89K5hJzGgzdh+710gzwlubJx0HhC1jIFYo=;
	b=cr8x+PqS110IpNA8JZYsd+B2nHcCQMKD4LNknLRMQRgp5K3WDNlKz7FZNjmOTklRqY3c
	 pIVrqOTXDIHw415a7Krb08P8+JyPY61seWziVsXoR3qPxcLhcatalgT0kdbxKDiWX9rhs
	 lvLYTB9hw6J+e1P4UzL7njIZnuA5yxqiAboRZYnmL3hWIxd+rzE8jTxpzJMuu/15hlI9D
	 lVTJsC6rJyG0ht+pSzFX96iLSEhLNVTgTntzc1Qh4U2BzJmg1YjeMhMJY6640Ou6qygQ9
	 j85qeSvJAgvJlkXUKUkyDv3GGB/ofS6VuyVb1iE5no/xV3fC89ApuXngRBLcnXdmQ0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="HSXM/v0/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6705606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 19:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6705606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HSXM/v0/
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-9497a167a6aso109729785a.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 11:17:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797016645; cv=none;
        d=google.com; s=arc-20260327;
        b=sBaY4djwcX4PFUrcgY5ABehdOj3biB1GQnNvErDEko6EcYgaYkGzOVm6RT8arX2jgx
         1xkb/Be3ZIJzamgf8PhLbD+KtXzbTXqpmEptg3wAv/oLctoSebZDm2HaDsKmjoBUJJ0D
         XezpbYULdisAzV//UPgcEqghaWHKRG+xUs3FnGz2dtEX75isLr3YTCMXe4YaJrq0kWyW
         Uv8Koby3z5vjFa5qKhbyrBjFtFGXj1RCsSuypS1VHci4V+lwif4/He1Gx8YCpyCQdWUq
         sl9z06P9VA+Uegw74qv7nIndJN7zp2XwTFFzcIeZy2whJfkJiXaw9czcRiwdhFRAkPTQ
         FA9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FMaRRkDry89K5hJzGgzdh+710gzwlubJx0HhC1jIFYo=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=dZTGbUEV4Oy9zi6YKYMJK7GZ7qom8kU3omkjr55aH5stagm/HLCEMsuDKECSysmsO+
         2SOmfbZRW+cBTbKBdisJavMYJ5SSPIg5oPZGih1Mb1lpa4dsozBpXwbIGtlSgFyfmOtn
         or4rwxWLJqsk6yMWGlDhjgDogYrIrUtmHNy8vUZdDIMXk9MpnGnmIwSFVsSHY80cMUOt
         /SgX+Q7hyfr/xfLosfv3+fD4kOaeBNKiv5xlEsvwNK6+eHa50nhHj4yjGzcqGg8Lq/df
         RB+P2cIJH3p9suSaH6/10fCqmP9SvXmM7e/TYvESFSqo+zMXm+VUO1h7lJDXep3N/Uy+
         fwrw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797016645; x=1797621445; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FMaRRkDry89K5hJzGgzdh+710gzwlubJx0HhC1jIFYo=;
        b=HSXM/v0/3mSKf+Bxedx+S2NCw7o+V49NBgb25EMcWiJtwZELMyoZh/VXC4ycgi0w/s
         mtnlnwTCGILnC/BlcQdEcJ50pMcBE/YU2u7RaFZgd26Dt7wmZ5aBNdUJFEm54K0GOvDJ
         vXFiEL2byazy3/3rsnD3QMvVoDN28pAqHrIuh0bc+ySC16SBP/fLaS5xUu4RcgUexvcD
         IWIzoad1MbUcIlY0/Zl9JzASgItE5tOrcwsJiTeGrg3skP4eaTmRQ4fmmg49c8w5KKHI
         8SSn7WXIP4b+tVXlKW75dURmtOLHnMZv6kXwDoK9plcf/CRlFoaBKRK2uyQB64q8Dx0J
         MNNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016645; x=1797621445;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FMaRRkDry89K5hJzGgzdh+710gzwlubJx0HhC1jIFYo=;
        b=oRkbW9MfjmGthiQvMO3BLpPvw+k59SCtuGW8hK9MKtoCmjhjH0GL1Joidz1P9EqFXx
         byq0+w3VLTLBOAb1ypFnfFG/TAOeViRvBlXm7jw0fXbzgs2z/bH51/wGdiVQ++PPZXfV
         9buAdrn8Ssl6w8Dl5NJA4x3J4EeX+AkI6DbZ/dbalroldojbdmQwCcpLvxW8TkG3ul3F
         WLfceSe/Fk69wxDvGoE1k41WtVZ0qToXckA4mr88EGow0ECADfy05W2LuCPFkEgF9PtQ
         mYQYCmUAcMVYJwpYPSdMLmNpW2pdabtk+5lICh47WqvHCUJbFlCMDIhDySz4eM0xpQ0N
         sduw==
X-Gm-Message-State: APuU4Z+DsjZyzTqOgpNBQHkZZwxpRkvnnHWgOGwGhIbn+lU13sDMvAqX
	F7eKpYaPCuqXADf7yoR6qLRDYZH9XrsJR/vEZKJyrB2Px2M9NvjrOCkmMizEt0MVUrrC/Ru8k6R
	mXkLat20XR4q47IldvZxN5hlc7xEzEt9+nrlPscc=
X-Gm-Gg: AZFdTZdrfotlaU1fzUtURaZUAkaiiBnl7Tq1TCsBEvKgzUwbTA/PNMX4ZapjosvEoh4
	fSeEnOX6+jWi9G9N2bjPEb5uV78nrfaZNQ8etAxY+Z4NrEee5HwBFtkk/lrW5ytHJdPV8dX4dvm
	qPm0Z3/bdTw5OsXSUVcsSkB9oCcCXay/tm3QnanDc6qyx0YMIMwXCROSX7YSwnwXZenarIyzY6m
	aVjBZu224uc+twZFhpXRLmgMAfTuEAEvHwPpXYJV6SMEbQpOx+TLvjoAbmwCoSme7qSOfPxHnwj
	qE/HwaGfP/ER5ORWf6uwmMqLhM53dWFs6Ju6OIwl8TodWflqDVjH5uqGtrZfrxjrPQwO3MLpEsr
	vgBu9gKEUi3HdnK9v8w++slLa2L4oCnpi2ZPFhahQxBRwAxs7LcTAhqrlMWVdl+hJcF3FK3Lv44
	delc722Xh4QDYH+voKaW+QR/Rg9iZkPYhAuoSBLnSmlrcoUzeZy6AEV5u61dUZPRQS0pOChq0ek
	3QswvMQRoEHEhgipCf2ZeUSQVYs1XdHSIqr23X5/nW3rO3AMymYuL35pk2uGZ3Cw3osCMhlnlxZ
	lKa2322/ABOHtlEiGF50Tk0o/iQhSO5ErOlGi6U=
X-Received: by 2002:a05:620a:31a8:b0:93f:4a02:ed99 with SMTP id
 af79cd13be357-94af85e0ed7mr32628785a.20.1797016644567; Fri, 11 Dec 2026
 11:17:24 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-rpi5-wifi-bt-address-v1-0-63c92e781bb8@gmail.com>
 <20261211-rpi5-wifi-bt-address-v1-2-63c92e781bb8@gmail.com> <sashiko-outbox-264285@kernel.org>
In-Reply-To: <sashiko-outbox-264285@kernel.org>
From: Will Martindale <wmartindale@gmail.com>
Date: Fri, 11 Dec 2026 11:17:12 -0800
X-Gm-Features: Aa3M54rs_L1aFJOysuiIZy0mQYQ-AOq16eSEGfX9y0hXf0MrSboisbVI-Fs04ZI
Message-ID: <CAEgUAZxb_=ApVcDM_ouUJ=3gPA-4BjV4DaX4RBFrm_o1mH9K0Q@mail.gmail.com>
Subject: Re: [PATCH 2/2] arm64: dts: broadcom: bcm2712: rpi-5: Add bluetooth
 alias and local-bd-address
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

I had not tested bluetooth0, so I did that now. The bootloader does not
use it.

Same board and setup as in the cover letter, but with bootloader
2026-12-02. Two boots, each with a variant of the v7.3.6 DTB with both
patches (the one tested in the cover letter):

A. The alias renamed from bluetooth to bluetooth0, nothing else
   changed: local-bd-address is left all-zero.

B. Three all-zero local-bd-address properties instead of one, each
   reachable in one way only:

     1. the bluetooth node itself, with no alias pointing at it
     2. a dummy node that a bluetooth0 alias points at
     3. a dummy node that a bluetooth alias points at

   Only 3 is filled in (the Ethernet address + 2, least significant
   byte first).

In both boots local-mac-address behind wifi0 was filled in as before.

So this bootloader does not find the node by itself (A, B1), ignores
bluetooth0 (A, B2), and follows the unnumbered bluetooth alias (B3).

Nothing in the kernel looks this alias up, and of_alias_scan() skips an
alias without a trailing number.

For what it is worth, bcm2711-rpi.dtsi already has unnumbered aliases
(emmc2bus, blconfig), and the comment on the blconfig node says the
Pi 4's co-processor updates that node.

dtbs_check is clean with both patches on next-20261210, as in the cover
letter.

Thanks,


On Fri, Dec 11, 2026 at 10:26=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] arm64: dts: broadcom: custom unnumbered bluetooth alias violates
>   DTS policy
> --
>
> commit a1e9a9ef159bb4dea68fe607fa39204e916e743d
> Author: Will Martindale <wmartindale@gmail.com>
>
> arm64: dts: broadcom: bcm2712: rpi-5: Add bluetooth alias and local-bd-ad=
dress
>
> This commit adds a bluetooth alias and an all-zero local-bd-address
> property to the Raspberry Pi 5 device tree so the bootloader can populate
> the board's Bluetooth address.
>
> Link: https://lore.kernel.org/all/20240731062814.215833-8-iivanov@suse.de=
/ [1]
>
> > diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi b/a=
rch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
> > index 14cbdaa89fcd7..462dc0b124659 100644
> > --- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
> > +++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
> > @@ -11,6 +11,7 @@ / {
> >       model =3D "Raspberry Pi 5";
> >
> >       aliases {
> > +             bluetooth =3D &bluetooth;
> >               serial10 =3D &uart10;
> >               wifi0 =3D &wifi;
> >       };
>
> [Severity: Low]
> Does adding an unnumbered bluetooth alias conflict with Devicetree alias
> policy?
>
> Documentation/devicetree/bindings/writing-bindings.rst disallows custom
> aliases outside subsystem-generic ones used by subsystem-level code, and
> nothing under drivers/ or net/ looks up a bluetooth alias via
> of_alias_get_id().
>
> The other boards under arch/ that expose a Bluetooth alias for bootloader
> fixups use the numbered form bluetooth0, making this the only unnumbered
> bluetooth alias in arch/.
>
> Since the Raspberry Pi bootloader requires the unnumbered name, this need=
s
> Devicetree maintainer acknowledgment as a bootloader ABI exception and
> confirmation that dtbs_check passes cleanly.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-rpi5-wif=
i-bt-address-v1-0-63c92e781bb8@gmail.com?part=3D2



--=20
-Will
