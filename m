Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796820224;
	b=WSLuhF8X7Ni+Q3NgbkhFSX3EmoTEnI1iL/qFmZ9i9pH3rXnWgPou50zTlWP81GJKh94j
	 PpJjdAW3l4m9L94keU050ZxZL/kTnppcduTdH5V6qun1nGTW5u0wGEXpYrxnuGs42NvSG
	 OBk8nLk2W8+Wjv9zy+fkb/ZreDCdp7vSITCNi5QZ+xln2qFMS6DQGDfIn4TPpy71c1WEu
	 5Eo2wASLpDovK6imzjFumm3Rxfg9PlIeRpEyAR6m4QPnmj+qT+yEsSI/126dAYPX9/4FE
	 vi7AxTheX7uO0HubeFATz4KkKUMUD3MZrFtr0FH73l3MhbjGtJIreb2YNGYI2Sv3z7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=J3tyEiWS6NoWfG1DhykbejD+wfF088P/w9jRmj4Bpko=;
	b=q49v5E2WmSGALiwnyrfgjWutm1Ds+Ij3XHImi2W45TuUddWEvcboIjbqQDe3FihXqdyl
	 DtLmF+6LmPrFSuwQZaNOjEQRgUTXtuhTaSbGt0PSUApYrE1WeIGE7TSuMjpArhgh0ujp5
	 SVax4QDlCdLkm90zh2tkZZI61Q6Aar/J8akLpnLKkYOLCM/72VCcAXmrZlYydegrTJ/2/
	 lUOmxhvDBTHIrm7JPbLaujUGuTcLBbAxf7ezMPgs9fF+JBKiomrLpdPjae6Fg6ulE7CEm
	 M8xbZBAevA094A6IgcDdEVMoc9vLOhjaPHMbxiAoUa/r/sgt4GQCDSyeH9hYqJgIqKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SptGPBLY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAC6E606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 12:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAC6E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SptGPBLY
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b5f67966adso8609397b3.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 04:43:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796820223; cv=none;
        d=google.com; s=arc-20260327;
        b=qeLEqkH6HMn50min4gOzpaHxdCJ1zocu6vFr3nUoN1DB/9dZNci1rhwLz96YiwgwPv
         Bm2QJ6aZKQI+0vYnnY4ZhWvymHy9TLBkwrF+HkF6CcryxHFOfVzL9uDw7zc75I2Bya47
         T3RX3Hr4CkAkCB4r+nyM7JYxcsp9dphWz66dvDzREALlyjPutELujao6xFCmIkvU/SBw
         9EwRPdDag10I2BVasrLuHjeepoVYpi36HZpv6dxhHKgsvjYU+hkZfjYUomuSDtghPt8H
         1epfPj6aywqicoDG+5pnmMHq299MTrqFwMUIs1RIErCu3DkFaoPIhIc4qcwjZ2pDN46m
         YsHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=J3tyEiWS6NoWfG1DhykbejD+wfF088P/w9jRmj4Bpko=;
        fh=ZMRIMrc4ZMLxZYEejJDZ2QoyuCf920PaD3iSF0n43Ko=;
        b=VAaaMRjwFEPT9V5+bfUvFvwu0n9oq0r8wuqHca3xzQnmhtg0wBFGJaCbG6CN8SFDNl
         ka7bkGo4YpLgLHpPhmrTEvUUZCQcf2k2h9tnzkMUWaDFJQP+NKpIEQhMAoZVpShZBeZ5
         orBEsIpGL8yLWwzHD5FYXelN1id1TS4XI8QH5pGrI9EoAPNvpLI7x7lOZ2EsPzd17eYF
         tRIHtVzzc1It3UIfqHHn/FnF8OCqsZCFVSesprgxfeqsGHcM9PdNp1uYn/KrE81Gu5Oh
         cYl0dydFDSpg4AxfpReflwTolt1CXHZfS47reheZwWaBZ+z9bW/a2rjf0bkHglI6FKaP
         u8mg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820223; x=1797425023; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J3tyEiWS6NoWfG1DhykbejD+wfF088P/w9jRmj4Bpko=;
        b=SptGPBLYwAL9ReNEfdBH9Jw2WWSOcyQXC74DOWD7Avp7WRaEP/xiviN1yDxK/aJrME
         0TJLrw4gvEcSIurbtBf9jsM6GdLW3ht8QwAHtHYgR3UgUTHT8WcmncNd+JbxiesLSla8
         d8DEpXISu/ygG5X0fSHcft07z/OzYs3BCST6FcI6Bufd/uqClbahyd3Y4c+amLpQD/Sb
         K05iPBX3ePGubUv3EwkUZJM/T5eJ94nHLGZ0OAkVgaDizph74XWjcWC/xGehOKiewzt4
         Zx/ZOsbJVgJntjgR7FFAYXpF/nlHIQmahpvS6h3jnu3724QKO/k0KSMvIX4UoRXh4AM+
         rcfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820223; x=1797425023;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J3tyEiWS6NoWfG1DhykbejD+wfF088P/w9jRmj4Bpko=;
        b=R9miz9vg5v5qvEQSZPdVYTfXob2Yk/i7B95D8Pl425QIOdQyg0vre8fFSJWQzP5mTv
         Z6sPtAGoLvQEiQC5cDJ9XaeX34tcCDGQLPpE60GqjPZLyy+BaaKnOepeQycc6u0OlLMd
         KoAt1/84d5M+iRhgEdJO6tBHB37y28H1vQkbCJsytCWb+57ef0tnSS7J4vBvtTnPafVi
         0FrPz+ZxarhXzCVOopkGN9hMIoXohDTTy7NlpR9TzYRdIM5W/SPbN5gPK/U92R1s8BFy
         aDuwCfHRybU2ctbStJsBe6SN8BJ4ur62GlurstPny/ZfFucJ1/6qrucFosJsxtaIqnRB
         EOhg==
X-Forwarded-Encrypted: i=1; AL+hErHdFKp0RfWfdDjIgujyidfVp0LyDWGoVJRmyF6QhlILORR/IPfOUhfTw43ji6Gx/8dX6Mw9Tam1Nx1e@vger.kernel.org
X-Gm-Message-State: APuU4Z+LBRO1Zy8XK2R/3P0agi7CBQD2I0JJ2IEE5eQCWxBLQMHUbGNL
	avw4rknpZa/4UD1y3mu2KRSUcnrXLyPpyt3+HJm7jAMCJdSVP7E1YcsavesQIGTi/7ccPmUK0Jy
	jxki3xx6gba7dWOZ24BXXtXMBrLWEzhE=
X-Gm-Gg: AZFdTZdbpTQUS2igZP4sUyJqjn4hciJYPEkxukMErEuNV0ln3uYpoCRN1ytZyoT4KWj
	qyQuXAsSvdBEw/SMpCHwJbkUaE88qCT/5hIbVaJi905I1ikwwfISJ1QOhquyObXolDZqZYfmw2T
	c6ZYwyDDQUD56MDX/qAyqZqWdK18WJtBis78c3RbFSCUfLRsFnImjJaHEIzLgEeT9jT1szeArht
	mfrDRBjNbQdlGK7yMkinJiiubBYI7oE9tv8ARZE5FWnd1EbbWlduuNH0q7aqJz4D009y2qCRLZF
	hBSVmkkyaZnBWGe8DlQjAA/w+cvAz1Mk8E5jYflAK2+B5IjeexR5eWelcQBDOC1kTrjROltDIDF
	FwzVYZ8uohLJ0aDzocv0DsBp4+DZ8Snc+KF0N84rIQMh7FnRf4Y47eya/yXUInEjf/9vxG4v/83
	X4ofYB5Equn6X/PG2WEgxyLaSGGtPyMUh1H18BFeSjx8ajm/OioxivkaeXcivP+7DNU3hVPlA5q
	c5Kf3NrT4C2Q4c=
X-Received: by 2002:a05:690c:f08:b0:8b5:9560:47f2 with SMTP id
 00721157ae682-8b735aa4d9fmr12928307b3.15.1796820222564; Wed, 09 Dec 2026
 04:43:42 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
 <20261207-b4-apple-mtp-keyboard-v6-2-5981a5a9700d@gmail.com>
 <20261207-haven-arrive-8f07b1223590@spud> <CANpmGNtJeWGsoBi6C581Dug7PDz5nbJDeSg9jn71ezsET+xrVg@mail.gmail.com>
 <20261208-snarl-unexposed-f932930fd875@spud>
In-Reply-To: <20261208-snarl-unexposed-f932930fd875@spud>
From: Michael Reeves <michael.reeves077@gmail.com>
Date: Wed, 9 Dec 2026 23:43:31 +1100
X-Gm-Features: Aa3M54psQaWhXHtdhx6s1jGR3S2l-sGBmD755BIEhWp7lhi9L_wyUk9UJrc1v8E
Message-ID: <CANpmGNs3Og=0CRUotYxgHk4wqB8Dp4Cwa_jCk+syO3WBUb1Qjg@mail.gmail.com>
Subject: Re: [PATCH v6 2/8] dt-bindings: input: Add common HID properties schema
To: Conor Dooley <conor@kernel.org>
Cc: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, asahi@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Conor,

On Wed, Dec 9, 2026 at 7:26=E2=80=AFAM Conor Dooley <conor@kernel.org> wrot=
e:
> On Tue, Dec 08, 2026 at 06:24:07PM +1100, Michael Reeves wrote:
> > 0 is the default value to mean that the HID device has no specific
> > localization ("Not Supported" in the spec [1]), i.e. that the specific
> > localization is either unknown or irrelevant.
> >
> > In the specific case of Apple hardware, it means that the bootloader
> > hasn't been able to determine the localization of the specified
> > device, or that the device is not localized.
>
> The thing with defaults is that it means that any device without the
> property has the default behaviour, which you're prescribing to be
> that there is no localisation or that the localisation cannot be
> determined.
> I think I would expect the default to be set on a per device basis
> rather than globally, presumably the default for some other device could
> well be something specific.

It more so means "unknown localisation" (and in Apple, that could be
unknown because it isn't localised OR localisation can't be found). If
a HID device doesn't specify this property, then its localisation
status is unknown. So then it seems suitable to be the default? If the
localisation is known, then it overrides it.

> > > I dunno enough about USB HID to know why this is needed, but it is od=
d
> > > to me that something like this has only become required now.
> >
> > This isn't for USB HID (which can report it at runtime). It is just
>
> Well ain't that confusing.. I think you need to reword your commit
> message explicitly to cover that the intended use for this is non-USB
> devices that cannot report it. As-is, it looks to someone like me that
> this is intended for USB HID!
>

Will do so in v7, thanks!

Thanks,
Michael
