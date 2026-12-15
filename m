Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797329682;
	b=CbJJE5ZmIJXAR1n8MqCs3QefD6OAnod1oCdvBYLC8Y/LNs59pBG8tNI1kxAYbT8wGRx6
	 OatRKd/pBCUSm7EFBqyQs8TA7Sr+CJTI3Xhl4sNPbdX+dQn6XNX69Up6MAVjdx+VnEXgZ
	 ZF+MfhLqdguFuMjXOWZ9KOkI3uV5C4vlttI4ANgEFjnTobxtqHO1idWEgwqbvP7Telywx
	 N0VGQ4NTLRWA0yz3E8wVFqPV0gqhz1879f3faHjMh4q2ktW7aHsLFtFGhPckqkiCXC/nF
	 EjSImriQfvZ16hV4oEhnkZKTgrqoSXSJCcowFzQ4JeMTPqEakFgzWwQ4hN/C3MFnv+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=qlYr2OCmpl9psdqGkBo5agIDX4H17Qe7M0Az6GKOPOg=;
	b=o4ogZ/P2wlClS5YHjQSm89iQYSNAfxBs0jfeGyX22QI48/fss6L0VKgj853/zmNeDFpm
	 T5dMzewkbY9Z6xfon+RcWkFU0vKGbMSDv1rEV+u1Z6ixNDOHK49xz2JnL6JZOKS+SX5LT
	 tUvpce4RXzewKrIoN0VATo0NJC22mKC15DvJrqFip8vqrttSiZK9RT+I2Te8mwnTrVT0X
	 268hNjOz+xd5lJBZ70AhLNrbWigj+n4sJ/6NJl8gjXFZW+YFPznyXPZHfUxPbmUOgxAdB
	 dwW2Axm4W9I0E2DFx/L4hPhqBthcdkOkgHh125GE30Pjm4Mr+FNbnO9mnzWk0w8/tuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uaEpQ47u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D7F606A332
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18D7F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uaEpQ47u
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-679aeeddc6bso618052d50.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:14:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797329681; cv=none;
        d=google.com; s=arc-20260327;
        b=JDv7B7qCm2EIaIjCiReJaoRh/5LPqXu65iAu5qf3PgE0OAFmcYAct/2o6yMUn+IfWU
         nP55QuYfzhVSjgZI+3ntMfuLBBSteQmuTta9JZuuEjSNB/O6g79dE76xhsbequ0aAHGU
         /u6bq1pYZ79JcLtZGiUuEpNcthwoDkSGiv61Qk4jsnv8WiuO6Jx0h0m12cIy2Tve8dzM
         PmsMP/5mE/eIDCUNxeb+OarBEeNzATMF8fkHVZoh+oyTS4ZzCSfkMOSlrrEF+FcprA31
         K8qeypQX09sBLIAmgFH/vVC3x0laTq4rQc1U9gwnmI/104HPdfELSxbu2KsFtNMFyKIL
         zc4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=qlYr2OCmpl9psdqGkBo5agIDX4H17Qe7M0Az6GKOPOg=;
        fh=DxaKEDR2BEFD/siJ9EaM/28OPsPnlZ+8xNv8/3bbPkk=;
        b=XRtjhzizamPiJehcsP0dKEX9yRzdxboDKejcYz34+oX+/3NqLo9QlCM8PcAhPWiaZX
         k+3PtT0GT21ysCLatHv+Lu+EnZo7civcymAh+7PsespM41RLoYVEfM9mSqyck4dUkcCT
         hKQomRyncR8QHWdzQQF+9Iavy4G7Z3Pu+12UoJp3Bnpx7dDSUtT2pWUn/TbvPsUR9f8X
         RgfHFIKpcwmGmuDGJMjs1ygH9+6mkzSuKCv0o+w07KUTk7qaOFno2PZV5pMzhAbRPfUe
         XQ793OklPKMYhkBeQ9WAqXc0Hr+Mlt0A6hYxGEzLJuzFK3T2PolW2WjJoWtR9luEns6x
         jcdw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797329681; x=1797934481; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qlYr2OCmpl9psdqGkBo5agIDX4H17Qe7M0Az6GKOPOg=;
        b=uaEpQ47u63VHDdm24l/1wfI1TTsL9wkYV4stPaLoOcSNC2aLSTpNYsHmmZUyAset0I
         lx8xMTklSxfPKB9lGto/dkQfEWacb7WZuGLOqOAWKqhw0AcvpzaKoNTjlZGHAqsAp98Q
         q65Sn3ertmMWpDYnrvHIFu+pqHRxgq1ujtj/oPCbvx6ZCTAAAAzVf0hmMO8BEt2XBqCr
         gqe4ywm2j17J/ZJTpjmCbrG7LStBmfgJsqgR+2r6kpspPJLusdEphpoa211Z/afFBbVY
         PbAmEEaYS7gGVcJTdK4i+IXlXprImgKlbNcKWTOeh6NBLHOuuV4zf5iDxQWBKTpgiHSh
         EThA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329681; x=1797934481;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qlYr2OCmpl9psdqGkBo5agIDX4H17Qe7M0Az6GKOPOg=;
        b=NezAO2QQKZ1LENtoT1AVZ9SmZZo7FxqDz1aQSY3NkKZKk1cFsv85SUb8fa1r0oOfXm
         Ie8vBZYHLBynnfWALESAz0j71C0xpRI+2gBCtYCQWMw+ys3z+vw7iXOxM3l4cwbZJc3+
         wCNu9VbQMzuQOxjYg2BQlHkVZVY5Be1HXJRzT9mqNEFbZDwT3QXexd3dH2Lb/PWdZcvO
         z/Z2w6KONeXDrCjvF6NUCRj7aKw2DyPHO06bbPNGzx1rcUL/XQn2/H0RZSywi4CLusKa
         wpwXoJAuD0Fd1rXzLkqAFJoLbEb6io21UMurNFueYnfN8dSabzvWWUdxIwz5jINZ29J6
         aPhQ==
X-Forwarded-Encrypted: i=1; AL+hErEIKLchDQLcK1ygq6iYckGKZxFiZySt/sWYavWiZQk56Nfnzy7A+XzK+1H2hRdEn1UCXeUKqDC5LvJy@vger.kernel.org
X-Gm-Message-State: AB4q+uF70Xfuvcv5hEHlL7fN4asMqrxVyMCloc6rxXXtZH6kQ9wOwGC3
	IyeGTE4a3cM9QZsAEmiOx/gFJQfU4Vj9/2/Fg6Xuss+8acfYVoPkH3Ks2LwTheSYV0oNpf+PFUC
	B2swq98iOGGoHu7p+JzQlw1MrSWuy2Qs=
X-Gm-Gg: AZFdTZf5zNDEhWxaSDv+JhfL9BnzxCBuqMOFt90V6lVDDbRPCKpQ4SydmR/EM4iKKJZ
	jz/CccBsHvuG6NttgfxqMpxXzvLtzgsE0/hQc6pXLoSuJJ1P6BQtNbG68i2LJu92XCHzgoJhDGA
	R/DaLoUxiD/J1EMhHy2cpBhC0FOdx48awr57mkyGtshnAn/cJb+urpEOmUkHOPoH1aouJHS+lNz
	cV1TQ/QLdRWbOevRi4hLBzd6xMzstyNVL5nENGyvmFL/Rb6drZI6K8JIPKRHoR+eDpbqIwsnsVT
	NkahGFdamFYLyb86+Kv80juAEpM1NTll6AVvo1LBZkdZDA91UMrIrsmv/eqMhhxfDs0xn8cCzGo
	dDhuZzsTs3dn5EMf3qqFVoRCSvdCmrP9yTh1bSRQo0REWlT98xoFGVL2zGdTyK0jCB9hwDXw+6B
	PdDYsRagsZvSFMMBjsWNAaSWLR61/9fJOc9xOfAHiute7LUaWFITcOYA2YwR6moR7d4yfrqscSO
	25kCOOdu9fcbY04UCt4rpgfN6obHc104li4wThbwA==
X-Received: by 2002:a05:690e:4845:b0:67d:bb89:acba with SMTP id
 956f58d0204a3-68067e1fbf9mr1761921d50.74.1797329681205; Tue, 15 Dec 2026
 02:14:41 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 02:14:40 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 04:14:14 -0600
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Tue, 15 Dec 2026 02:14:13 -0800
In-Reply-To: <sashiko-outbox-267504@kernel.org>
References: <20261213-mt7620-ethernet-rfc-20261208-v5-0-a301d5ab45d2@gmail.com>
 <20261213-mt7620-ethernet-rfc-20261208-v5-2-a301d5ab45d2@gmail.com> <sashiko-outbox-267504@kernel.org>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Tue, 15 Dec 2026 02:14:40 -0800
X-Gm-Features: Aa3M54rcxs5rlYVf6D5HNxlUWj2nugEbqFl4_uY2TTannDvYzf9wii8R1TZfHZE
Message-ID: <CAKb52URkGFwvPZWviqkJfUDDxzO6GoiVGQ9ssSeZGGsQrqLp4g@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v5 2/6] net: ethernet: mtk_wed: serialize
 hardware lookup with teardown
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

> Can a racing mtk_wed_attach() still win hw_lock ahead of mtk_wed_exit() and
> leave the caller with a freed struct mtk_wed_hw?

Thanks for pointing this out. I agree that hw_lock only protects
lookup and assignment. Rechecking the ops pointer would reject an
attach once the pointer is cleared, but a client that attached
earlier can still hold dev->hw after the mutex is released.

I have dropped this patch from the MT7620 RFC reroll. MT7620 does
not use WED. The MAC teardown patch keeps mtk_wed_exit() ahead of
freeing the MACs on removal and also orders it that way on late
probe failure. That ordering does not protect the lifetime of an
attached client.

I have not reproduced the race on WED hardware.

Thanks,
Gleb
