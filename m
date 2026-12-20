Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797775761;
	b=J3a+PuEfyYEdX66j+mnVtrFviJK7CvYGz/7RXlRD5jeYQAyizwSAyS4TR3MKaOVsw/X8
	 vM5m1UOTmVZW/441ta4qbSjN9AywsQK/o9vSt+UWt6E78joJXZK/0sAiL2ZBKC7CFYlob
	 Egg0iL7Igm2pkVMnAY9QHMuNHIbiM1wjpHncqvkIZoR0Xpsj1LsJPPSGp5Jv5Vc62My0M
	 ikvuaNZAuliGdFsVtpuCiyAwW9rClncJeO6TkCUur3JH1sDYJZ2Q3kke7kM5mePPQYbi/
	 0aRTl6D0YcNGua2r9IGDt0KVO8K7r6jcxLtRyioQTH2P3JqTwdw2bEPAyJzVHGQzOYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=k5HBlMliX9QdIZBSJQrhVXjYRPtpsn5/HvXd76J5ZF4=;
	b=j9VJrjokcNOxVV780nmjHWJ8tTXHPzy35X4F8Qxf0TpFYyAp+Uc64lHKuQfSzrkoSz+2
	 m3wd8X1xzDPEb0Kbk1N3gWZR2Ng7RG5lDqu+W/0rRxaPPJi89Hr3/Ev2DzZr8OylJx2c5
	 tBaolAhgxB7WLWeVrpFzYcJCigEM1K1rF0P0DspmbY7trGgi+Lb681pLkZU+5ye5S4Uo3
	 hY5qPJ7vn6R3BiwiekatQX53WigyeuJBZ7q18iB78XKKTWvGmLUrws2vQrztW5M5/8lTa
	 /LwNPAvLytO+axS/+2nfbI2X4kyhub/swmD7bqaC3lYpOSL30QmCyMf+DSjPKl9aT+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MvzV4cAS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0109606A32F
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 14:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0109606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MvzV4cAS
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5366ae57896so31508331cf.3
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 06:09:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797775760; cv=none;
        d=google.com; s=arc-20260327;
        b=gItnk9gsNW2ULJVG9lxvO5AqMxkP41ouraePV3AMVFXw4DOK5cg+dcxPbO8YiegyK2
         AHnNydXx+cqlWk/TuBJpEt43QX4s8Ys+OAhvGF2Kzgtkmz0wfrmPwJkVOeg57PcsI9jy
         1zr/DF7Lgoph6QxExvB6vQ+280NMohJPjJq68QOulsU2y4YMP0FU3JoJJKxsVPul8bqi
         816uRPsPVTVRZpvAql+BioYGPTGE8w1YGLLodzuX9mfXtv1TUq4/iMokbcNOZkcm59Nh
         R5Q1McsiFuAn62rxENEQIopTOsd1z2DoN78P43GUP+hvSO1qUJ8sn3FbCQJtSyiEdX5+
         90jA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=k5HBlMliX9QdIZBSJQrhVXjYRPtpsn5/HvXd76J5ZF4=;
        fh=ZC+KbKma2TxkxCHog13gToQJR1rHYsGDzphSj6nicNw=;
        b=KMu8VAnjvhNzXNTzkG/IXnRa1TOsGfYeU6NgwBe/e7j7OzOLsiUWH4Tfsg++qWH3H/
         SnnBsQ+M4OkHEHd76CQuwx/7A1qMOG1STORo0zJ4mJ7cs3ggJ7f6aku+qCCgD20srvYi
         2uNOhw1geVniqT5XjzLAZBb/NdopSiqKYmZUZcZjmEA5hxrenivbZEIsJm1ErTiv3qsw
         Ml6FibJk+jNDH/MJkzDTyasunfkeg/YbH70Mggwwt/ekA9Gey4gaTjigVJx7O4fzOjAU
         rJQMAnW4mbRgFb4sV+xM3Yo0Wji53ZrTIhWehRj9FZgT8cDptCtHfAPdNHzKcv/BJ1Ne
         jsQA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797775760; x=1798380560; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k5HBlMliX9QdIZBSJQrhVXjYRPtpsn5/HvXd76J5ZF4=;
        b=MvzV4cASuM15YAFSPkoz4w588WlKV0cERBEd23cRSH79LD3LeTfqySeMa4BYKXGmfg
         mTDRuh58Mj/tEXaZy0rNMRSC3p3L5jTZuC1AGjdcPGcKfTdwNi7zkicNizBlXLkzaVkX
         A9aCEZ+VwwW4wnilNkgtodYZqoYd10ZxMLh4v1NI3cetMpkYC0kpykGwlCuPsphqS1Vj
         Z2dvmYxKTVZTE1/ImyNpIi8n/dmf4RY5K9nuF+Tv/MlLD4fis8icOilrnd8qDNQwpV1h
         ysB4RQytBC0xlw21e/UPtlt0pWTTGXJSiHm0UsJcmt92TO4a3/dhc3/vD3tVpBYc2hW1
         DKpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797775760; x=1798380560;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k5HBlMliX9QdIZBSJQrhVXjYRPtpsn5/HvXd76J5ZF4=;
        b=z85waUdPlfTlNARJBTQtWeRfPAbC7F/YcBys2L4d4smt5FeYaL/jldL/QisfE1tiD8
         CXzGr17ABoKkOnSwqBR9Ftan7juqVwM4Lec78dyY7Zg37FhNWaR5xpmSfevkjccyaDKo
         j/gM++ZmrWpzub8FrQXfDXnWVU2cG3+g2MIbQVNXdh47fQkJRHPyaKVK9dGujG1QElgm
         W4ziV+JxjpJ8atcp4s7iZcJ55NlNrlU7adFMDUcXHH8VsdMMI6APSYC0Pnk32WUHrhWj
         zFSEHjNhkh/MNvr4zL9uhPMDxwFa740wvDviOyE25d0PvrhFiZPEOfXSc5s5YsLcKej1
         6ttQ==
X-Gm-Message-State: AB4q+uFKdpqTOFnWMDyJUMbNqo/VHXhJ1d/QuH+SwC2O3u5N9UQs0tFJ
	MQ4hlZrIkY/3rZGEBu0Fb1g9QRu1M2cfwNJ2ukavNTgdN8vDSx+vvjhyUNhRevpDMzJZyjb7LRm
	LD8bCPtka4Mne8RRoDIq6fNNq0L1EXDE=
X-Gm-Gg: AZFdTZex2dagCrZBLXTu6UXajDOUYW63CgCHaeOoAq0F1zygiS2SnHTgyQYd2YV0NoY
	r4S8fjRHCWfLA1OHQFoMQ1povbUxa5VcxfMXpNCXeGki3fath/zAx1Si0DQTqCWTxT2I1F/rtDY
	lBfKRxQhCQNH5wgXnlevkxpJOoL5kg/yr+7gwcyENC1628umvqbER6p+bpZCSiItloz1yMKx0+E
	F1cVI1toNkLvMBOW4HLb3GpUQdrSkGedeWT/Q4K2mf2IpYFuo97SH9ubQsg44o79UJ4uzenMi8e
	PHKFmhyqdkcXRGMzc9Y0RipZMJAxJvp4n2NyFaWKDsFlq2Y19//r3y34MK19fuxZ6H63woIlI5g
	gShDbrO2R2yI3jIe8mHUttOfbZdbnBBQcYIiy3RWU0F9mYjpbIBUpGQVx8gcytFgkZZP9Si6yqx
	jZvYIBnqhHQ903FWc=
X-Received: by 2002:a05:622a:4110:b0:55e:ad68:7a65 with SMTP id
 d75a77b69052e-5606a64e6d7mr76106071cf.26.1797775759771; Sun, 20 Dec 2026
 06:09:19 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
 <20261218-t2n_bringup-v2-8-ffed55f99d27@bp.renesas.com> <sashiko-outbox-278634@kernel.org>
In-Reply-To: <sashiko-outbox-278634@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 14:09:07 +0000
X-Gm-Features: Aa3M54oeGL2KPp-QOvZYolfEf4T7kmqzfU5_kUz6djH7VEdflgU_FTNUrqdbrLc
Message-ID: <CADT+UeCQ5YmyRcJps41M-3jrgCGQMBZ_+xk4QJs6uJQr4xHjtQ@mail.gmail.com>
Subject: Re: [PATCH v2 8/9] arm64: dts: renesas: Add initial SoC DTSI for the
 RZ/T2N SoC
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 8:22=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:

>
> commit 25da070a1abc57ed3b1bfea8be3c67e686876e5f
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> arm64: dts: renesas: Add initial SoC DTSI for the RZ/T2N SoC
>
> This commit adds the initial Devicetree source include file for the Renes=
as
> RZ/T2N (R9A07G076) SoC, defining the CPUs, external clocks, RSCI serial
> port, CPG, GICv3, PSCI, and ARMv8 timer nodes.
>
> > diff --git a/arch/arm64/boot/dts/renesas/r9a07g076.dtsi b/arch/arm64/bo=
ot/dts/renesas/r9a07g076.dtsi
> > new file mode 100644
> > index 0000000000000..5d09526e1ac47
> > --- /dev/null
> > +++ b/arch/arm64/boot/dts/renesas/r9a07g076.dtsi
> > @@ -0,0 +1,124 @@
>
> [ ... ]
>
> > +/ {
> > +     compatible =3D "renesas,r9a07g076";
>
> [Severity: Low]
> Should "renesas,r9a07g076" be documented in
> Documentation/devicetree/bindings/soc/renesas/renesas.yaml?  Without a
> binding entry, make dtbs_check fails root-node validation for boards
> including this DTSI.

It is already queued.

>
> [ ... ]
>
> > +             sci1: serial@80005400 {
> > +                     compatible =3D "renesas,r9a07g076-rsci", "renesas=
,r9a09g077-rsci";
>
> [Severity: Low]
> Is "renesas,r9a07g076-rsci" missing from
> Documentation/devicetree/bindings/serial/renesas,rsci.yaml?  That schema
> currently pairs only "renesas,r9a09g087-rsci" with the
> "renesas,r9a09g077-rsci" fallback, so make dtbs_check fails on this node.

It is under review.

>
> [ ... ]
>
> > +     };
> > +
> > +     sciext_clk: sciextclk {
> > +             compatible =3D "fixed-clock";
> > +             #clock-cells =3D <0>;
> > +             /* This value must be overridden by the board */
> > +             clock-frequency =3D <0>;
> > +     };
> > +
> > +     tck_clk: tck {
> > +             compatible =3D "fixed-clock";
> > +             #clock-cells =3D <0>;
> > +             /* This value must be overridden by the board */
> > +             clock-frequency =3D <0>;
> > +     };
>
> [Severity: Low]

>
> Also, sciextclk is placed after soc rather than in alphabetical order
> among the root child nodes without unit addresses.

Will sort the name.

Cheers,
Biju
