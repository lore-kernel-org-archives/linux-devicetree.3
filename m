Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798525513;
	b=tsUXwvOslGI0bb/FabU4ytklemh6WdVLWorkPdLVwRqvIJw5j8jOFoRsvpAUOGBCtX69
	 z8MCFxemq5VRaSpvjdNTJtqW2KLTf+/C4ohLwJhJaTOQephIKS4+MNjeSi+3e6jDnaF9H
	 DqV9F0XDnE9V2NhiJs7oYHU98CXitJgC0fIZ1W5c6yP6HFhChEngBRBaA3al8eA7WvH8B
	 va6w1MLQMmeeG/swXqC7CCjrWk51i1s3wyxoOi2gNNOY+7jSO2gQlnaN7ok91XGgLl4TH
	 o5kPt4VjtnDhS2vpBAICpTLpDGOMFlyLzY8fjUUXLuxxpAZS2bYLPxCmzZvk+uT4/0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798525513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6otE0tkCJEUf4jkPF4JRZFpCbygXA8MLdlIbmD4O9II=;
	b=e2DUwfb6XSwPCOhErJ1/Q051mKfDYbT018GXhKOPkQxW5SnNGvFQxf1BV3j7ke4BMpw9
	 49+zLRigGzsHts7n/dF6RcU/5xep2aIQWsGmDhPGs1BIalY9LITpDvbcmPOORd9eG4Mli
	 MPzw52szheZMAXWpV6qmgs0L4wXHNGRTSQYSFsMYBXh0CaM3WCqmaDjyd5C59MEPLX5yR
	 PYAq9whwt3uEYS/JX1uKtaZ7GzB6/CmSHpxkCyKz/ZEmr3qFHpRDEvZl2Lm6cDhbHGaAZ
	 UXS69bTw8aS7ZUOEVafjYmFbBHsu8bZXeTTDCFkf9P3COHzJwsO+gozJ0/d+O6cLi0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LshDIkxc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2798606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 06:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2798606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LshDIkxc
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c5a77c202aso4123305e87.0
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 22:25:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798525511; cv=none;
        d=google.com; s=arc-20260327;
        b=YRh4KARwIyH2GYBSUnYKygXhdPLU8R+8on05dCFjdi6s1PoIE2EHWDA7e/qYaXISix
         sfd84yjLf61gGcSsQ+l2XpnybDysoE3axpBcknn0Wtz/X6JXN5GYUXeBj1fFPVSPwt6n
         cKCpxufw06fa/NmcxsjSexRFJu71mUYQF8gZJbJQ1Aa53h/NAYKBRXEwmKljSIY4zPfN
         1w3bD8LqtEknSbPkgT0VOT3XUvP3oOtcysuakHTQgQte8Sh1C7kZ5oEP1Ydh53poLUzP
         Ab+wWBqJ6O57HTyNtifqTNmGOmli+92mLQfcRgtEi4MK8XBqbxZPrbqYA9SCmXHAJhGY
         i3kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6otE0tkCJEUf4jkPF4JRZFpCbygXA8MLdlIbmD4O9II=;
        fh=A0b+f2WreagY/U0f4lR6QhfA9fCcp9QXIQt5gylkvWM=;
        b=EXayS4XGtukS1Ha74fO+MeNs6ROq28QXOyv91eRAOCB1Si9/1t75f/EpkNe966Snj/
         HWjQXkQdWWtgDgfaXyP4HsS6m4tqU6+h64PZOv/z8arvomd8sLoyK9k8EtPojUy84O3g
         ot4oGfQ0m69gFJhEfLkj0p4LuP2WoW+4N8wF7KvpA79r8HHXMbcDZBtuqmQ5M2eoWlSm
         FepPSZbcFeMex3l605D8JI461tLbahKeXRsP+bUVkjdHzWnPR7CVOEj3D7ss8VvegG+o
         XP5RcpEDvhdNTFGGrx6QwdU4KBJBSGPY66ZCn0M89WF+gggkPS2jtJpBojDkIQcgw+aE
         4n6A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798525511; x=1799130311; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6otE0tkCJEUf4jkPF4JRZFpCbygXA8MLdlIbmD4O9II=;
        b=LshDIkxcHZa9otdgAXvwn8SAThoH7fUWEOGL7IWNqYu3YIG7Oib3HUjDmB2ooipit9
         MY8wwvrU2dE9tf276CIjbqXKtib3pLqOYT/ERNkclUfPpSa6PzQLyamEhz5qcEEHnA1V
         JDSQx26yXT6EKK/Ycjf7/gePEnmQP+Go6NCRJuuoZ6DsS3WJKaBoiCPJyVxaWjxJIUOF
         DJNneZqI4PQweoX9BX8p6X/ZmKE4+2PmcaZZzWZWN0lBJ2Vf1QSzDBHsEiWkTrBW+ckC
         PDxZF86vTyBQZP8dOq0JKWOKMmSRA6gp3TMJILwirXYWlSpCD5cgDQlj75i4PwHWuedR
         mQCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798525511; x=1799130311;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6otE0tkCJEUf4jkPF4JRZFpCbygXA8MLdlIbmD4O9II=;
        b=Vb4ctAfo62JMx1lVoNd1QRa44FVNlI4V8/+oRVySjt72aN/v1NNBI/zB4O1m6hCaOX
         XwQ8HTHbzeKc6OU4NWlaKkS60IEzl+rE/6WKQpRQ6ONi6aDYhOiXJ8sEcK1pp0k81rOG
         3xc5Is2QfUjGmQs18dbWDG84hP5CUCemx90qFSFw2M4m7iYk6Qqrz8uS9wNfCIrWNgs0
         wLmz1cRbvkx/QjGayC9IjWyVd7wLie6LI0zo+nFycBx4tcx73mpDxlvul3xUYoVMzs/j
         CUf/+4utu91aRaM4i8P7CbLLQogiNmntw/hSrjEb26RjgHf4tPatpXmDp01pgAQ0edC2
         F7ww==
X-Forwarded-Encrypted: i=1; AL+hErFFSamN/vGN29Se1SZTpJgGe4IpCWroISC25OMi3o/tVd2i+DQznzHrjgTnk+5MoSFBF2eYVWGEtMQZ@vger.kernel.org
X-Gm-Message-State: AB4q+uF/DZMmdBu6okQ0fB8lBFDe8C+JzXQBGcfW5p2zhMVJ21a6HiDT
	M7vx17tJemRGwSCzo6r0b1vKhOAU0cT+XOwgOfbH6EYibYWuCqLQTP6PmbAZqUOei/PXhbK4liS
	9ZVIrihjrKYiXY4lKCKUMCCMOAk+Kly8=
X-Gm-Gg: AZFdTZfKEluL6HRWN6iDL0UC3zqeAqbKSs6GLhmuTaKSOPkSsHpIupuBDppOXmOoveF
	FUhuw3S1KmcA6Zt4NqVcXCup45rrGouuIGZtyloaCqe86P/QG6Cp0eApoE738yiNoorEDdeEtLg
	UO2orfPfNG/lWufztinvUnwyceh4CmqdM9h5WyLi+Swxpm9M/bRIie8t2FWu0CWqnxKLd6KFqrl
	YkXs1bdhxG5jaqVcO6r6ZMgn93Jc5Qwuxm8eY+Hb1n2PvkUpZw6105rJAN36DVcrzc6hS1/bqwZ
	u/urNq14kDSqn6piV0Cv102l8FGxSr/gkgWnp0NhbtuhYwWUJhoZmoSoJogIK0Y478nDzV28XPJ
	EX/+PYDlJhzI7kndLe9FbBHz12UeXfcS/4Lh2evUrIZOm9wQ23tjL1TjQcahD857JYPIIsb3iAF
	biQjkCFr7/xe9JwS4Il9Jj2q+RJDajzaNdAbMeJph0Qnw1uTj5vykwl5wDPLXC5Q==
X-Received: by 2002:a05:6512:1109:b0:5c5:7a60:92b2 with SMTP id
 2adb3069b0e04-5c5a3ae57b0mr5010517e87.5.1798525510656; Mon, 28 Dec 2026
 22:25:10 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225121641.64137-1-zichun.zhang.dev@gmail.com>
 <20261225121641.64137-2-zichun.zhang.dev@gmail.com> <20261228165245.0de1c086@jic23-hlaptop>
In-Reply-To: <20261228165245.0de1c086@jic23-hlaptop>
From: zichun zhang <zichun.zhang.dev@gmail.com>
Date: Tue, 29 Dec 2026 14:24:58 +0800
X-Gm-Features: Aa3M54qRH1M9JM8lw4186LKPcRdsePeZgkl4CwhGt7_ffas3T1VSgvbGyi5L5jA
Message-ID: <CAHp7He4NnraP7PL6q3-LsefTE6Myod8=CovCmNQ+mE5+SyK_2w@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: iio: imu: bmi323: Add Bosch BMI423
To: Jonathan Cameron <jic23@kernel.org>
Cc: jagathjog1996@gmail.com, dlechner@baylibre.com, nuno.sa@analog.com, 
	andy@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jonathan,

> Is doing a v2, wrap to 75 chars not around 60. Otherwise seems fine.

Thanks for the review. I'll rewrap the commit message at 75 columns
in v2.

Best regards,
Zhang Zichun

Jonathan Cameron <jic23@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8829=E6=
=97=A5=E5=91=A8=E4=BA=8C 00:52=E5=86=99=E9=81=93=EF=BC=9A
>
> On Fri, 25 Dec 2026 20:16:40 +0800
> Zhang Zichun <zichun.zhang.dev@gmail.com> wrote:
>
> > The BMI423 shares the same power supplies and interrupt pin
> > configuration as the BMI323. However, the two devices have
> > different register layouts and are not register-compatible.
> >
>
> Is doing a v2, wrap to 75 chars not around 60.  Otherwise seems fine.
>
> > Add a separate compatible string for the BMI423.
> >
> > Signed-off-by: Zhang Zichun <zichun.zhang.dev@gmail.com>
> > ---
> >  Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml | 4 +++-
> >  1 file changed, 3 insertions(+), 1 deletion(-)
> >
> > diff --git a/Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yam=
l b/Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml
> > index 7bf8294a8f2e..468c4880313d 100644
> > --- a/Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml
> > +++ b/Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml
> > @@ -17,7 +17,9 @@ description:
> >
> >  properties:
> >    compatible:
> > -    const: bosch,bmi323
> > +    enum:
> > +      - bosch,bmi323
> > +      - bosch,bmi423
> >
> >    reg:
> >      maxItems: 1
>
