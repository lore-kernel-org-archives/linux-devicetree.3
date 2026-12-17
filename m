Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797513591;
	b=tAmefe9iYp177EabX9lbbHfxJjG8/FPNhPXfQe56hAwLeP5YSLRaUQCQsfyvn5+8T2tK
	 MmY0ioa0hxbo3BhqtxewSpwYCrdPy4/B0gOjnSS1Dd0Uhv0f9znLSncDPACiSq/dOHh9g
	 9hHE7KikoDuNMWTlrg3rxEeqIkL9XUqNjXXEei6AuHIpcUlXwxTwQ+kh48RMZOcASeI5+
	 rNcystzIt6P8MLpZpgT9qn/g/UIw7Lct6sCd2on5soIjYtdLaSIIFUWxqVpuBbK4CNzM5
	 FSHt8F9PxQWMXLIhkFAJJzswvmILoG02pmqQ3yRGtwjH636Oo8hVx/TwWYN7J08kcPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=uVcJFUAwF8IGOBRt8nD0iXVMTxw7PL48g2zbdsjJn5c=;
	b=2PpOM5EW6+Xll2CiLxiEXB7O0GYUO26xDlebLOienj3rBKSBY4q1XMLbmG8GEbqHn4mR
	 /sh2YY0PHYSaSQkUz58hmSyM2vfdseNpqMYHy2pgX3Vx+obL3HXZ+ZfvSh60zKrBNUptN
	 6WfHPjpLsTkuketVVmo32P1LM7a2PL7lyCXSErvxC7ymPytDho8WLijjRCVpVvJfNxYOD
	 jwYrA0E2gbEUW+AWV4Dpotypwwnc3hDxwwHfDji1mtl+5zwEG5DesjTaQbcbqoN6/HTlh
	 ww5x4AEGKFsTbRWMzv5W9rVu27+UJGfETcbzpaz87n2xett6m9PzgOm5WAnGKesvBdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="a8Gc/esU";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A19F606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A19F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a8Gc/esU
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b03b687cbcso6981921fa.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 05:19:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797513589; cv=none;
        d=google.com; s=arc-20260327;
        b=J+qKaF/Ev9GX+CX93FmmtURtjdnAi8pJVsAJ7824PknsC5pSJnr9H79C2h8+Ph2R9H
         4OY3Pv1LTda/hcTPgMyKNpLSF1hUV4yYKLHelDTDvOdsbv8knJLWG0fuO/5P81jkP8CU
         yKZbuf1yAXrRgdeXWdOCgdBgfFx2WtzfL9/0hmG+3fmSgG1D130ZESizCaEPb5EKrg5m
         keajBHcroZ2Fb6DuUPg4cj2W/N9fGC4TlS2vULgHkK4Omt3O/WvWjIgVPAbB6cOr0m0P
         4r96nqD/6HqoKOQiP1rdKuMMYX188GipljYT5kRnq1yJICnP3sacRqZhpNJjW+wc8x1d
         H9sA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=uVcJFUAwF8IGOBRt8nD0iXVMTxw7PL48g2zbdsjJn5c=;
        fh=zypH+wNZi+b2ql3eqWe+THkxv0ZM0Blqs47+1qd9+MI=;
        b=eNSEiSy8LbRD2i+mJsiJ/f7elQG1ohWESJW8BWI6vVkpEjzrO8hItlWDzMkvDwEg/x
         rX03ZZXV0hBuJppofoiFZ84e9Lq9pNMm7MgyETT6eDh3HwP4mCAKoZtW6c21zA09Co2s
         isXmDYM5zcEKFUOXDkLMwBez+nxIwvMYy6wEfaeLYnDZt5s/MwM8ZGbcKvla3OFjTnSl
         eJY5C1+/uGEZ/2n+e0V4z9q8WnNDL6tYXD7bpYq+km8FMLv3V5sRzEGtweAfRrKfgiMO
         /nvU9LrLqcLZtDOqE8o6veNIcRwWXecuS+belCtuDdV8C+PbuPg+Hn85vC15dT25fIwn
         Imhg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797513589; x=1798118389; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uVcJFUAwF8IGOBRt8nD0iXVMTxw7PL48g2zbdsjJn5c=;
        b=a8Gc/esUIEIx0U4iTaHhWOtDBoH7YBwDuaZaSPRJTFrmkn0bB7p1eCx/lL3MBMzHci
         mUpyoWyp8O2tKhd6u4G6ife0UrUMzKxd02lySr6T9BZ6tkPKkBoxTw+UpPTMLUYFu2PN
         izrtGWLdOZKJOVlHWoLXgkm8tIu6X4NDY8+jiCYhODOKPlUqzdp8AMaIgt8XFQgvPaET
         xCHrhx2Nb2CcL2257G31oQC5hmIj/haAMKy/sQVbJTtArAv392RptRrSgI/OYZkPdJ/X
         AVc79SZA9y2xYPXUkmP/DZhmKqxhNw1qsKoPTuntZJIQ57o18bZK/fumhzwmtgbZvjwA
         1KEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513589; x=1798118389;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uVcJFUAwF8IGOBRt8nD0iXVMTxw7PL48g2zbdsjJn5c=;
        b=cLwDEIMPIDit2IvexbYXWb7R5ssZpDH2XGPtXJErWFJ/nuHH+YKKyk+BKU3yMzktsr
         TAJD0NDgGUji1jkItd2j7jZGPaPaVgEx2j5hSIhCKCDkUyB1X5899xhFp1OQQIUj4DLW
         bKezdhvjhkjQXaVtDih5Cb/9SN5kYfgWxzeHMMdeVRGD3gRdXZ+yp6ZltsbgD/SIfpEG
         pKFXPLPR6DBLK6Wv5z8Jh0xie+cEgRSxg2De/XgV2oMPTcpmCUnayPgogYFUcpuzEcbA
         rwdjd2oj65YpcGzg1HI7Fp2N3a4r7hGL+tSiyMJGSS2rydM2zY1oIo5aBRlkwTzuK/5v
         Iz+A==
X-Forwarded-Encrypted: i=1; AL+hErHHMFedsnSr8LDCnEuksaVcl35c3neRdt/KLxOXxuPfL+2DHWfWX5ijBWr2hy/WYPieuWSnetQ3MDzs@vger.kernel.org
X-Gm-Message-State: AB4q+uHFzwAqvrQK1hyDeBcQo3s4dBNfHBqda7ER/TjROcaeI2V7qQ2O
	9iY58vKe3gMTHDHZJPf8NWc02gAc63tdw7vTFS5o4QbWh4t2swtHCham5aMqyes+PRkq0LyG8wt
	nET/gu3Ex4wCTFuwqSEdx4qUj3lrxexw=
X-Gm-Gg: AZFdTZfM+lss88fqA+ZpHQevJhxg9mqal7xoSmXTNh45ALDh0YORQt/mQzFGttloIJ9
	ZLC7btw+1IBosb36cmSzFXNHX/sveQOWUFB5ZMnl8ECnm545UoGya8tDrCu1uBb+PwgY+0g3j/d
	YEVSmxrBiZDv6TsgFOT1gqGxhfagPNdaUxGxNKDttFnqbTd7W/UTztutkAXP7q7d+IudheAYZJ0
	x5ARXBACkWYBWYw6/2mI9DVwFEZRaYb434594QMU6TMO5mAeYfc3CSHuApsNX/u96oBqwHTjRui
	zhYdHIECbMJQU39yODwbTmv/TRNb7no3Qh+gdfHjCk+d/FS++82qoFJxTbaZtOs9NASo8PQn4+1
	URWRO8CLEzr8ir2oVr/vgqGthnMjqA8hS0nU0efM7GCi5re4jhtmKCRXEyjuJQ+tQrsXdVd370B
	BZ7VPWVA9vMC2iZbw2
X-Received: by 2002:a2e:9a10:0:b0:3a6:660d:a83b with SMTP id
 38308e7fff4ca-3bba1b53799mr5051591fa.3.1797513589133; Thu, 17 Dec 2026
 05:19:49 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-glymur-eud-support-v2-0-74c7dcad717c@oss.qualcomm.com>
 <20261215-glymur-eud-support-v2-2-74c7dcad717c@oss.qualcomm.com>
 <ayPUnHC5uhZCPZ8w@hekasnap.home.hekalab.eu> <e7887b91-4fca-487b-9464-44ffdbf60a67@oss.qualcomm.com>
In-Reply-To: <e7887b91-4fca-487b-9464-44ffdbf60a67@oss.qualcomm.com>
From: Troels Vognbjerg <hekatombe@gmail.com>
Date: Thu, 17 Dec 2026 14:19:37 +0100
X-Gm-Features: Aa3M54qcPZQlWGdb6H92rSJI4VEBHjGC3mtBPwZ0zpyAJEHqH8TkCNbWDMywuhY
Message-ID: <CAPMyOuC6brC=V81oMbLorKMOYR73F3nT-phc41sWePsnkKmqTQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: glymur: Add EUD node and route
 USB connector through it
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>, 
	Souradeep Chowdhury <quic_schowdhu@quicinc.com>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Elson Serrao <elson.serrao@oss.qualcomm.com>, 
	Pankaj Patil <pankaj.patil@oss.qualcomm.com>, Sibi Sankar <sibi.sankar@oss.qualcomm.com>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 17 Dec 2026 at 14:02, Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 12/17/26 1:45 PM, Troels Vognbjerg wrote:
> > On Tue, Dec 15, 2026 at 23:07:47 -0800, Gopikrishna Garmidi wrote:
> >> Glymur has an Embedded USB Debugger connected to the primary high-speed
> >> UTMI path, allowing the SoC to be debugged over USB.
> >>
> >> Add the EUD node with its register regions and PDC interrupt, and
> >> describe its connection to the usb_0 DWC3 high-speed endpoint as a USB
> >> role switch. Keep the node disabled by default, because the driver fails
> >> to probe when the usb_0 controller is disabled, as on the QCBs.
>
> [...]
>
> >
> > Have you confirmed it working on either of those platforms?
> >
> > I'm asking because I get -EINVAL (-22) when attempting to enable
> > EUD on the ASUS Zenbook A16 (UX3607OA, BIOS 312).
> >
> > Kernel messages:
> > [  898.047207] qcom_eud fd0000.eud: failed to enable EUD for role device: -22
> > [  898.047234] ucsi_glink.pmic_glink_ucsi pmic_glink.ucsi.0: con:1: failed to set usb role:2
> > [  898.047376] qcom_eud fd0000.eud: failed to enable EUD for role device: -22
> > [  898.047384] ucsi_glink.pmic_glink_ucsi pmic_glink.ucsi.0: con:1: failed to set usb role:2
> >
> > I tested with both a USB-C (A16 side) to USB type A as well as a USB-C to USB-C kabel.
>
> That's expected, you need a debug-enabled device (i.e. either a
> prototype or one loaded with a vendor-signed debug policy) to
> enable EUD
>
> Konrad
Makes sense. I suspected the reason was something like that.
Thank you for your quick reply.

PS. sorry for resending this mail, but last time  I hit "reply" rather
than "reply all"

-- 
Troels Vognbjerg
