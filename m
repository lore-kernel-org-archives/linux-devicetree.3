Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795942164;
	b=v9VeX7kgwC0f6Q5JH6Rhij4rKBXhc73NOQQIY7vd/E0k93AIdJDiUi6BJMAHKT4unPnJ
	 1nuei+/N7/XhzXUdRXa8qJcv9Qg5Urd9onlPqJqKMkVjBQF4k0a1pcpsVx/JVkBWrHIWJ
	 QL/73sE0VOrqhOdDOurocDp5bcqAvvSkc0wJa876uiDkGyiAWRZNLwufSy0ptY6PxbAXj
	 ODr07syqM0CRD2XRh7tszGB0noa45VgLJGnzgE5vFgGIarfkSeWS50dwcKjc6wRORuhSu
	 Ig0dBLwNRaQzmltzTbQ+U1Kr1X0hwFjfb2MHotmm3kiX/bxeB9LJMn7UiBjaWH5At4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795942164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RXWg8BhiV8HMPIvxQTv75Vja8pLffqLkgqBwU3MVL0o=;
	b=wWi3qxrmHfgehE9lT5CsmULyTAorktUUpjwWHdypN9pAkAsDB3zIrAXFIImqwErifNxh
	 po0OEzTAbQV2woAjm8fprsoKoBRDngtWfV7Gtdq5dM1u7+MdYPbzWsJsNngsUJ87DilTK
	 6Fn9aUgzCia77Ws7mePpIofbE3v96ZpHM6kUjaloguBy4wjgbYH4FkOMyYVRCkRajnvA+
	 SBTC0Vj86kcREC/XZmFfDdRI7MGKsA4MRHrL3D0ei/8kiCsVjcR3IoFxtkiXPaYK+Ib0r
	 ysdW5qPoKWUPg8jpBlFnyr0P4rqlvRAMjUXUbtHzGKKumWd9PZwwS9v2EVOVM1ZX/8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="Lyd/Cpwh";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8E2E606A323
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 08:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8E2E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Lyd/Cpwh
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-9496473b511so1127212685a.0
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 00:49:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795942162; cv=none;
        d=google.com; s=arc-20260327;
        b=EL6XgEpLpgqhOzpVLlu1qrnoodDPm/+CQq/kuHgDDBQh4UMbrRiKhnpwVzBi0er/uU
         CEZ3cP23d4l1uPlKS/8RaqbLoNrxOu9N3M5jxwdwbNMjrQ6XJkn736bOD2T0upyGLVp9
         T9VOI8jmOt5BZRdSjUWS7xIgSGQgLR5zL0wOq2iXrkzzNcE4PQeK9IPNS+NTt/QxfIZd
         aE5FzLJGBmKJChzx63wEKjEM1GuTEUy43CH0JmIvCHIZUum+GQQqzIvKc2GtKb2k3Vtu
         lC/jthwcK/kjztiEAHfD1SKddYhuHx9EI/vRWITxTtqz/dwujZRszv9UCRR6tUHfxWmW
         ckaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RXWg8BhiV8HMPIvxQTv75Vja8pLffqLkgqBwU3MVL0o=;
        fh=rfeRbj37LzbC9nRLg1DL7UA5Up74KkUMLx7E6A5A0UA=;
        b=YxcCbUIDknOJS2zcpt5Fh2Lqct2qua0IIMTvCXabwu5FY9BLeSoKbplBaciopwjQxL
         tSor5GCghC/MN2vGtmwkuzgAYzlwkKMgTgZyJk1EutlU8KjZRkGwxMLOYlvIwlHSlpcX
         367zdbjefCDNKG9iX1Vp8j3cglCzPC5yx2hkebA36FgqnKDA5r/JdsAo1EA+XxVLxZF+
         1fxK7IKxrLR6vshfbT19mpofTRKlPYTKHkoyjGXNkQVj4rw8f4N2N+CuvnmFErClzTa4
         OatHKigF9U8uavbDXl43BzGL2aFOErWXoGypvJVlWk0tr3n2GFkjXVJaJreFuD1ZpPVN
         Nqjw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795942162; x=1796546962; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RXWg8BhiV8HMPIvxQTv75Vja8pLffqLkgqBwU3MVL0o=;
        b=Lyd/CpwhziaZqroXW4mHNbNKcri2pR3UEOLTUdH/hTeWW9m90ATVAiYVX+K2s7ziTb
         Dik+Y/M4yWBhHXZquvGyN9S8iuukn6SR8au+PSspd09Neqvys4Y5ixgpDSIrfGibwFpv
         xWCTToPGKjFJBVq1fg9A4O37Bz338U1txqqBjaXT/auzra2VcbeEV5EH3dYlAENCQRpu
         O2d3l9gwj864TOZUiJTnD6rUdTLjQbfr/mkOqrxpPJgKWgKELiwCr04pic9r+b19HXbT
         vP/DKwcRm1q+4a/bjIUhOMy9ZD+lCllu+pXRGrEAzMS94EJsIWwWsT7OWKS/6s570FTy
         wKug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795942162; x=1796546962;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RXWg8BhiV8HMPIvxQTv75Vja8pLffqLkgqBwU3MVL0o=;
        b=CY/+CZX9Z72a67/cSs52kbzAK4z7Rbr82etXDQTAxFvdfcfLqbmfY/+OcvKisXmhas
         dfWlqGw5Y4TbUemfrBhc1cdhIP/F0wwOSsNZ8zgij4GwRAs4WNc6UMEnPVNLbsICwr+l
         ENLTzXxe70Q1Seq72WJouWGn0p5LZYuhrq64bX7+ZY9paHmtsnkHfdjmnSK0UxwDMgjK
         UYCg+wtmARhDgXLQXesAQbSt2EW3DJCxXOE1Oi+0aojbqeqJ3MEYgmCBE9H1JbnH5cX6
         umgEIENTH2sH41cNVyav6ZpAnf9V24/ex/8kEdly7+kggVl4YRIPp8IfbK3fnEiFzYzM
         nZZA==
X-Forwarded-Encrypted: i=1; AL+hErEAbDp0K25eOyPNgZBxBGMJ58g2NLHBa0gnxpEHRlv6JQmaI6GkxiJ6mDRmSLh9UCYTKXD+G+66i8Ow@vger.kernel.org
X-Gm-Message-State: APuU4Z9rSBd/UEyzjAthLg/r3+eDX+ePQEnzMwRll287NZHf9SKTxkv2
	kiwvbXAdv4iVkIR/H04IET8OXrxPK+gl516ZdgRJWn2MkLGX+bYpQoW/g6cYNuEG0CVNJl0+IYN
	6oKl4R6jkFGWSrHA+lutrqkfqfXgpdXldMQBFqq9+HQ==
X-Gm-Gg: AZFdTZd5Eox00/iQ/6XJKoaeMHk9YHgGkyD34K/7WeO2W335Dj0hBikFw/bDq0OyeQq
	BaGZY9DPXt/NxCrygnhx3Q2nzpEPBzrPDShxZP4abd4EocMAJ/OqVsW2s1Z7FuHhREIwApWkasN
	qP42J+kIxp0hYG9Sl1ZYCNiegOeUVd9W5zWWnm9dCCizxJCQ0pL+nQhVP09WEcT5q8cZf1AwKY3
	K4rD9nXbqH3jCYWhb0RQRJqfjjcKKzoh25SfpveyAgIXtpeMSvlgIXUnwNfsDyj3SdtpbuSgbEH
	AOm7AEYJHo9knp+t4RZbhqzCyQExtFewzV0ewQrwDNJKIEgcDkzBUKsLiNJh+hsC3ktvK3gDJF2
	cWFkWYU1hgqEXp9+H5j4p9JOI5u5LPvoU3V9DuiCooP9jKmL8+5GepLWz+1boswsmMJ9fAl0OBc
	VtmOCDhE8lPLK+UxHYW4E=
X-Received: by 2002:a05:620a:29c8:b0:93f:2bca:2cf0 with SMTP id
 af79cd13be357-949baa09d3cmr5138971285a.35.1795942161665; Sun, 29 Nov 2026
 00:49:21 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261023-thames-v3-0-3ab40aa17157@tomeuvizoso.net>
 <20261023-thames-v3-2-3ab40aa17157@tomeuvizoso.net> <20261026-illegal-gifted-rooster-047a1a@quoll>
In-Reply-To: <20261026-illegal-gifted-rooster-047a1a@quoll>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 09:49:10 +0100
X-Gm-Features: Aa3M54p7GJ5Ss2cjXAcaMR3h4-G0ruol84bIbd8RXtmKmjpssIV0-_V6Q9_Kr50
Message-ID: <CAPsqS2Q=ykF35p-W0QQQYKqt6VoZYtux2QEZU78Ys7gb-1iEbg@mail.gmail.com>
Subject: Re: [PATCH v3 02/16] dt-bindings: remoteproc: k3-dsp: Allow a second sub-mailbox
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Tomeu Vizoso <tomeu.vizoso@gmail.com>, Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
	Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, Andrei Aldea <a-aldea@ti.com>, 
	Chirag Shilwant <c-shilwant@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
	Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Jani Nikula <jani.nikula@linux.intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>, 
	Markus Elfring <Markus.Elfring@web.de>, Bjorn Andersson <andersson@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Oct 26, 2026 at 8:49=E2=80=AFAM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On Fri, Oct 23, 2026 at 08:39:27AM +0200, Tomeu Vizoso wrote:
> > Allow specifying a second sub-mailbox that could be used by the firmwar=
e
> > in addition to the first one, which is taken by remoteproc.
> >
> > This is required by firmware that doesn't use rpmsg for their
> > communication with the Linux kernel.
> >
> > Assisted-by: LLM
>
> Drop
>
> > Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
>
> DCO mismatch.
>
> >
> > ---
> >
> > v3:
> > - Initial version
> > ---
> >  .../devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml        | 10 ++=
++++----
> >  1 file changed, 6 insertions(+), 4 deletions(-)
> >
> > diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rpr=
oc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > index 278b88b7f906..d6319c8e96f8 100644
> > --- a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > +++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > @@ -51,10 +51,12 @@ properties:
> >
> >    mboxes:
> >      description: |
> > -      OMAP Mailbox specifier denoting the sub-mailbox, to be used for
> > -      communication with the remote processor. This property should ma=
tch
> > -      with the sub-mailbox node used in the firmware image.
> > -    maxItems: 1
> > +      OMAP Mailbox specifiers denoting the sub-mailboxes allotted to
> > +      communication with the remote processor. The first is the one th=
e
> > +      remoteproc core uses and should match the sub-mailbox node used =
in the
> > +      firmware image. The second is optional.
>
> Instead list the items with description and minItems: 1. Don't repeat
> constraints in free form text.

All feedback taken in v4, thanks.

Tomeu

> > +    minItems: 1
>
> Best regards,
> Krzysztof
>
