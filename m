Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796811536;
	b=q4vuqVC7zxyABJfNGuvNQuagLvy8GULmk8C7H60Xg9gua8G7klv7Uw71KBP8bppOUjyp
	 X1mxNVOK1HS06DLpff3EfRFZfvkk+Cgr6JKDy0wahPWMSOa2+ZxzS4q2gCsxeWGpo4u5l
	 6QLMdfX7ff9zZnSq/HIpaXEJODS/VoypjJjYLCiAqclfVYvCRblLUj6aa+cHGKsUXipsD
	 x5eELMdnx6CHHjo1xptD81Wr5s0xI+oCktGtthw/iasamFOchTaRAHivvrXeEY20C9KkK
	 Px1Gcsrp7YlyEhrYKQBSJaQtLeSQdkq7rJld67AdCS7VXke7FZgfF1293tL3IAt0JKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=mqq9hwgcrvGhtSMso48QQW3pjoqRE6pw57oNaeMIRXY=;
	b=CEG4JHlrFLuBJqmgXdDqt9lfF4f3WkDQMJL6KL6xvgwgW8Q0WELrjk6h237wvrnjWSg8
	 dKgOYoBIp3paffPJZCiYhXR07wXoJ8N7oo4GjPz6N4R84qMcn+I73P6DtXhkQzzxxi7Wh
	 snnH3PYvmghJePTadp3jrSJqcEN+WV7m+KV5RHbQVrkuugo6Rh7juHRHJfCGIlXHSEzpp
	 PuyIumWzJiCtpQK5QMm/tOLkBnMP5v4jd5MoqAdY1Itct8HU92ZY1pqPKPtQVkIdG0aWT
	 nph34VdH3snRqvuEOJ3bMFSO46+VOduG1fwYaIksTGg8XTQjxKg1oy9cmgI8jhdX78g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=thingy.jp;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=thingy.jp header.i=@thingy.jp header.a=rsa-sha256 header.s=google header.b=D3k8tzs+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B811606A33F
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 10:18:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B811606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thingy.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=thingy.jp header.i=@thingy.jp header.a=rsa-sha256 header.s=google header.b=D3k8tzs+
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1a2761c69fbso1669521c88.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 02:18:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796811530; cv=none;
        d=google.com; s=arc-20260327;
        b=B+VinYa0LvUxPDqa9ZT2hAR9iVYfRGzrt/GysVtWvobZx1SoclZ56MCPEYriU+eU3P
         ewSaArBEXhjozfYYZIo96D/CKmrDqa1cNMtY6vS1j8HvkwOILV0K+LdDcMShNQ06diVb
         DPd8FUnzZky8Y/y/4mbJy3DRF3aDvtI/7KdLO09um38stWS1lr5ZDi6jUb1XdOBRAe6g
         13SiT5bTjokq22E7FXG7qZJqFzFAc/Hio5qnxftdF5D90Y4LD9XGEMkIXcyA8shxEpkG
         AdGP/eRqj5XP0Z40Dvqiia/GkfcCO627vSyUCWJG6W9vcK7sjKX/F5qjFx23I2oISFwC
         XhZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=mqq9hwgcrvGhtSMso48QQW3pjoqRE6pw57oNaeMIRXY=;
        fh=KQd3uKG9wptIDqoADvxEa2CXQ32U4pUwHiLGuL/R5TU=;
        b=GOcAHpBk0KDBpFLSJylqVGn05qvo9Uy+dZXyPezHzwKoTS4+A7GzcnMd0TOTxgbiqS
         8Ez8lYZpVQYstFseAaU2tZGizJ+OAD2mYHGi9iHI7Qqm1ejPHOti4RvOjnIyTFfxLhJr
         L31IO6ewMgaaZGaHbPHNItgwvjegpH9TmiDwazQ+wTGrlEDF0FIKmZewKmjhT5upvK+N
         1gLTnbQPWPHTnw44hpjz3n4rw1Tw7z/2OBsdr0Vym02bj6ljPsaZinW7HMoEEKt9GqnZ
         fl//Kle6SzsEtMC393T3aQG+SxwejqufTPDO/uPdtyapsKlbD8vL6KOpPVIvgi1JX6rz
         4Xfw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thingy.jp; s=google; t=1796811530; x=1797416330; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mqq9hwgcrvGhtSMso48QQW3pjoqRE6pw57oNaeMIRXY=;
        b=D3k8tzs+B74MqVhJH4Pg3nciibTROn570gaGtNJw5MV4gd5dt6kPy8g6HOnu/UwMdd
         wtERz4R7FhURHV+HkU16v1iqw5prVjWwdwh4sconLnFFTphDERBEyAaN6q9xk9LFvJoP
         48eAoidHYRUlgSikMFUvQccWm8uzL2QSby/Fs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811530; x=1797416330;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mqq9hwgcrvGhtSMso48QQW3pjoqRE6pw57oNaeMIRXY=;
        b=nqJhbecqlJgDhfVdESF2CT0DEgdb8Y4M4NoU5Q0VGFYff+F3yHgXk687Tbu0YzS3q9
         r2uEtM81boPV3saz1doyYG4QCOaho++bc53d/nDaHHOF2BaD9zxq0Y8wTbbOxxzh/nb0
         rGqvZ7WFo2hsN6VbuNhKNGc6LrbCD0cq8PzVryJf2rQ3ojgHRZpW9yqSac4AifLeZkc+
         QqhadJzo6au5BpsVatxTYuV0zqvtSKEioy3VYxXMfFaZa46b+25+s+QCCK90aMLGZApE
         djN10IXTMNJPXfrNNyAWRvhGN41jhLfiQ4bDM+3LcP4Ksw1LoGFhvRp1kLSkvdyfBHFv
         386g==
X-Forwarded-Encrypted: i=1; AL+hErH69g6e/YHdmJOAKkucVnV972qB5LJRzEeWrpLKd8242Z2OcZYp+eGQD2Yv3BwWmA/yLNvXTx2M9giE@vger.kernel.org
X-Gm-Message-State: APuU4Z93XLgBL13Od9Kq+Rc4IZrvVSD6wjesCHKuI59gV9Y28TsN0v7H
	xnnF5q6+pGW5HMjNa/mx6nYphJ1VYNfd10rNk4uIm64QqMv3LThsaTDLmXaUT5OxIhqetJWFyaa
	vOOl2DAMNJWYVKoRJI8VTKMgIGSTYxu6ENYA7L8JPYw==
X-Gm-Gg: AZFdTZdsPcgQiunpI8uBtj9VQiEgHty9QNWV80FDKgifeOfwVRrijvM8eg5c074VTvu
	JPbnzWaCg4amaBwSYYERFvWAehZ03csw/DHDV0Hs9an3C+KCw3PpST6tj4giRSmsae2D+3iV1uM
	BCPr60iUQlvMn8+um4xdBpdoJF2GfkNmCckGl59qggTJOUenBSk9gEUSTyjgBdjPgvfh30WzQgo
	FendR4GrlMkfnvBDBc4IMoEgdk2RHN6z0Xa/if4f/BVS2haI16N0KWThYcLqnOx3YqLYeQOK+ao
	px/gkC7NtfXb22+dWgxxjYw4La6fBdeEnzq3uVBlg9uw+zTmfd46j6kAo+24Wdy8PoFoRJykuxz
	hMML4BHfUCaIBkJJBotkhM/O3l/lMusLXJ5VMHw==
X-Received: by 2002:a05:701b:4247:10b0:1b3:a22c:7f37 with SMTP id
 a92af1059eb24-1b5fe8e31f1mr1892462c88.39.1796811530132; Wed, 09 Dec 2026
 02:18:50 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208073144.2257688-1-emfox@debian.org>
In-Reply-To: <20261208073144.2257688-1-emfox@debian.org>
From: Daniel Palmer <daniel@thingy.jp>
Date: Wed, 9 Dec 2026 19:18:38 +0900
X-Gm-Features: Aa3M54og7wvC_i5CfKDcJrkLwyDnZKWL5LA1czDoD26PfC3i0zS_GqBQDjXFJcU
Message-ID: <CAFr9PXng9w7uwU7ZA6Aff+2mGsfU=WmSn_sZOVLrRpWzctvfgw@mail.gmail.com>
Subject: Re: [PATCH 0/4] arm64: mstar: add the M7642 SoC and the FFALCON
 65S535D Pro
To: Emfox Zhou <emfox@debian.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, arnd@arndb.de, romain.perier@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Emfox,

On Tue, 8 Dec 2026 at 16:32, Emfox Zhou <emfox@debian.org> wrote:
> Everything else is deliberately absent. eMMC and USB have drivers that
> work on this board, but they are bring-up quality and need cleaning up
> before they can be submitted;

Are the IPs used the same/a variant of the ones the related MIPS, 32
bit ARM etc chips used?
I have ~700 commits with drivers for almost everything on the 32 bit ARM chips.
It'd be nice to get some of that cleaned up and mainlined.
From what I remember some people managed to get my drivers running on
the MIPS chips too. :)

>ethernet receives but does not transmit

mmm I hope the 64bit ARM chips don't happen to have the same issue the
32 bit ones have where you have to manually flush the memory
controllers queue for DMA to work properly.
I have a memory somewhere in the back of my brain that ethernet not
working properly was how I worked that out on the 32 bit ones.

Cheers,

Daniel
