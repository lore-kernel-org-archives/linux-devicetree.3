Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796937781;
	b=lMFxEd9nCS86mPDkgSN76tg1Q8I4JWgkEr2vyZTDhTDEnz0sYX093vE3ggJPGhjiClPk
	 rDpGoaDrCOe7rgOKwdST1ZpMsVW3VAEqe8R2cWbVKN4RDiXFUDmBGVxwHz4KW8CN836jF
	 Kty1rma2jbQ3PNwyXuMO7HGUH5920/RsZ0MwElYOo6NRxcDqTJPkxM/3n+s+C1e7BCoS3
	 1ExdRzYLt4TIynAiqKz/TI5ghgXeru/BshgU6qbsnBAxsJKO5H/2JIXoguPPyMgIJ79j6
	 0ui67CgCS2+nKwR8aZTw9M5OgNjKDYiH1nu6+ypYPyKC9nmTOBNlhMmCM7rxdHA9MHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nAwdzx9yZ1AIAAQPlzysXb4Ijqt6KvYuJExBD9Vy6tU=;
	b=ab1xsthJRTm4cAmWkdlSYpgIi15G7wns30ORpnvQhBmAtWvetkdHuhbAmw8ADVKANp8s
	 3GfuFtghu/xXwIDxLbo+sJ0lik2LGakM3rjQmbfpah/20byBTpgEs/hNByVI4k1ZOcX89
	 gPZas+w+QAChtQ8GNW2g0ifImtTR70eQG2XA1CXxHP/hefSw+RoYXHPDsnf/PQXLJJk4B
	 z9iRrJneUskjaEJHSceKYpYlHk/wPs9PVVfK6xQ9nd7NAbgtKLjCL6NN3qy/MSbylIP9K
	 1d70Q3nvGR3Bm08mORcGBXK1EMmrfQEd2UoxLycA+IN0mHOuzycrNn1lpfZf4yVReAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JNqdfcSN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1CBF606A325
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 21:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1CBF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JNqdfcSN
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6ba85ac95b7so16559a12.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:23:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796937779; cv=none;
        d=google.com; s=arc-20260327;
        b=IT1tnPVhDfE6mFf/tqSbcsP0HpYQXYsl3lHYLt2OBl/IREFzN+/aRfMyk4O5GJaU4s
         7SV23jGatTVxeSUoOF8vFAsooT1q15jMwgrBFRBZ85oSjvj2EyevnTBLJ+l+Hq4m75hp
         q0tuc8cVs0ss2z6dTK2L6d9oMUlwR5REdCIoJrV17FgZ5tcFHhQzciRjKSXcyKHta4oz
         b7nG/eb00gqbVWqD6OlSwMHOFpejJOxRpaziU3NRfSSTSFnkpIBPZMBQK+W1Kj7fFi6z
         FRbG+Vi8kvgvzLmmV4pEf/oggxELFeuruumXWNRHjctUq92lkXy9W5HRlalQNXIY3bLr
         hs1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nAwdzx9yZ1AIAAQPlzysXb4Ijqt6KvYuJExBD9Vy6tU=;
        fh=YhU8QgsZdSsMmPbcFSuC8Ls3xHt/MEXfeRJC0ue4sFU=;
        b=b7+UDhV3Kxk9WyD2hG1bRZiW1EdDmbdpCmOpam4JIgXs+hwSydtJ6JxymOebl4f1Wf
         XmYsRW6xLigu7K2lrnFHOW4dkMKKp3OCdNAyhLnq2RjbVFCO8nNzlEGarZIct0OSeJTw
         jYMUSUGdgMrrpOLJaSfuV9+Xetd31t+bcJQnXAMSX1A4qilh5R88Va8ZaPbyey6hh44F
         hYEhiTXBQNp0XFPnPm3jYF4hL/2c6YZAkO6syk1gKRy/n2dA3FwFKXFL4szem3YdFadP
         P+PUhHYgJhX+N3hT9unvp9+DKXvTMKApOtqmZlM8o6myk+Aoeyq72NYWO/AJ3PgGHeo/
         bf+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937779; x=1797542579; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nAwdzx9yZ1AIAAQPlzysXb4Ijqt6KvYuJExBD9Vy6tU=;
        b=JNqdfcSNkop08cJPXdQ4TOAF/f3cZ6iTtx9D8cuPWnWTO8cAaxcOVtThynYn/9LJpI
         ENFlPo8uNQYYav2arQ3EmeEjZgt+WTI99vFoqLvaejgcbnobP8u70/toy2Gp57UJ3QgR
         m1aadx+R11hPtpX3goxpPu/6B5pAeeVi45WThytG1P2PxppoL74qaoE7P1wzWL91rO1H
         81PT07RG/UgrubmPi1OFFL+5tVfjlrSFuyiyvHeQJGViijEnEwlZcMRlU3gQE9xtEXPe
         re/4R1Jc4zHIF48iZBOawfvnxpYiDa/TBwh6yKb8S4gzJhIv/93HlNCImRzwoP/IWrM/
         5JTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937779; x=1797542579;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nAwdzx9yZ1AIAAQPlzysXb4Ijqt6KvYuJExBD9Vy6tU=;
        b=K8m4/wdf/sAYsozAqerloB3Bamclb5GXvjW/2OPAr7/P/yBld9Xymq23Q3qRN8uPSS
         XTzdup47+F3qOis/SBiI3FWJ6FSw5zEQpIHSPgLkrj9BwWDlHvsfJmMQ8LFNXF/9c0Zt
         zW+XOVGboYnCeNKjQMa+v2cuQoZEeTd03KmTOEeI+BEx9MWkbGZWOmszlW2T0Dn4i4md
         16whpNaUp7CJkMGzqGhTluaj66KwE0aG043d+6/WtFfKUWmRZY/nk+VnVN734UY/V8iV
         9xVeNU4Z1jCg/ztQj1sru/u+3OqGvElaYpUN0m+dNLWc/WZ1byyEX4CZX8XjBSfnfDZR
         lyUg==
X-Forwarded-Encrypted: i=1; AL+hErFjNjV2DQ/7opOUHYQ0gZcYvzZ9CKhzEXYTwll0g21iOC4lUkWTP3vU6qC98fyTZ60XxdcfSetDZm9U@vger.kernel.org
X-Gm-Message-State: AB4q+uEuA5GM2cVDfjxlPA8W0BDRatxm8U1+ydU10GaK2+w5AtCrr/c6
	hp4SyIlwwT8GeEC9e5nMWJ81VQlDJsZvHX6c5Q4SlLVh7DbyYfWJzf1q5bH+ZFB6yqJrK2hZpVv
	YgwFVHWH57emZkkdlvEJyR5JKsaHakII=
X-Gm-Gg: AZFdTZf8Djyl1bEKoGENCqTJGVmYFS8ThO0Vj9KyfFjkG2Mnyb1QzmKcsVni6j5Tu/j
	05o6YaJV7ZyiFYuGJgL96AbHfV9zKpinUOeFD+fWr4BthXgZ0YPoqZIV+D35vE3MWs7IKp9lXAD
	qlcOqgGn4BEdwSKsc0ACO7M+xFeKwkxHC6++c9Vcl0ADx0O1GeTlnKRgnem6Zkuf28uYflhgm9X
	W/qIsssusHB0npl7Ce45Pw6td4HLYgpsqM5PytVlZEh6GtW6V6pPUUbm5xVDKSRDK6To0caLGbT
	xSU9/+1rWYSRRWM6EHlkxx4wrIcC2FPxl6mj74KnTYb8Lv6BHfp8C6YJMhihlPx0forjF5dYcYq
	uhTxutlTotV7nvjZ9X2GgwMcXkAsUf/PXZLMXjhsIN/9MYCdQtCEwefx/2aURYUGn4dsrEM4=
X-Received: by 2002:a17:906:704f:b0:c52:3341:b4f1 with SMTP id
 a640c23a62f3a-c55d0ccf3d5mr32471166b.1.1796937778893; Thu, 10 Dec 2026
 13:22:58 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
 <20261210-ti-omap-dts-fix-v2-5-4b0904c4688b@gmail.com> <20261210-healthy-tricky-loris-fdc2fc@quoll>
In-Reply-To: <20261210-healthy-tricky-loris-fdc2fc@quoll>
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Fri, 11 Dec 2026 02:52:47 +0530
X-Gm-Features: Aa3M54rr6JgCdDCPHfF24ISwPrIjrglE_vb1-f6Zex7Hyep4nQSUlKzi6eT3YfA
Message-ID: <CAOWyW_74rf_Bju4+sxUfCKwY63U761GC1tN4qFFmbpq6Ezs6pg@mail.gmail.com>
Subject: Re: [PATCH v2 5/8] dt-bindings: arm: omap: document missing OMAP3,
 AM35, and OMAP5 boards
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
	Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
	Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, Mark Jackson <mpfj@newflow.co.uk>, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-omap@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Thu, Dec 10, 2026 at 2:44=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On Thu, Dec 10, 2026 at 02:45:12AM +0530, Bhargav Joshi wrote:
> > +      - description: Incostartec board variants based on TI OMAP3630
> > +        items:
> > +          - enum:
> > +              - incostartec,omap3-lilly-dbb056
> > +          - const: incostartec,omap3-lilly-a83x
> > +          - const: ti,omap3630
> > +          - const: ti,omap3
> > +
> >        - description: TI AM35 SoC based platforms
> >          items:
> >            - enum:
> > -              - compulab,omap3-sbc-t3517 # CompuLab SBC-T3517 with CM-=
T3517
>
> This should be separate change with its own explanation.
I will split the patch with explanation and send the revision shortly.

Thanks,
bhargav
>
> > +              - compulab,omap3-cm-t3517
> >                - teejet,mt_ventoux
> >                - ti,am3517-craneboard     # TI AM3517 CraneBoard (TMDSE=
VM3517)
> >                - ti,am3517-evm            # TI AM3517 EVM (AM3517/05 TM=
DSEVM3517)
> >            - const: ti,am3517
> >            - const: ti,omap3
> >
> > +      - description: Compulab board variants based on TI AM35
> > +        items:
> > +          - enum:
> > +              - compulab,omap3-sbc-t3517
> > +          - const: compulab,omap3-cm-t3517
>
> Best regards,
> Krzysztof
>
