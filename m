Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796692684;
	b=KPtMa5dOtrMR5Z8+xiBathuOMiaFin7/9CYaKA4P9+8y4eTGA12OOe5Kp1viLAocgJpL
	 JVaqVWL2nuET05IlWoyKFSbZ3LRdmDxSP0gC4gS4xob4xOHs4HpB2Sep+971Fo0OYOSrX
	 CuucsXhs5QDqsfDGuJSlgRjHBVpbFyxBa1YZUIxW03q9pNWRQ8BOI1oHUj0bWi7Jj4bek
	 XX2dtj4BLCmVLDVOcHBEqEi6WA/JADf0sWvds29/iHw8iPFovNeGLOVBDkybzCuRIJx2R
	 N/Jbl0y2wu3TAnUWyBMoA8ZMQql2x6KEuyH7K2jTfuHGt6NLKRC4sE4ycNnyGJZnCCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=NeuorQILAVPgosWQU6W+4T3J4ODsxNw/f+pM7mT+z2s=;
	b=BBDN0SJdHkPV7lvQHZ3o0vuQSTMokHWycJu0bq6dmdwNG/YCTySJTL6Bbg/tgAdOFJaj
	 5Gq22UUT1EjqCXCXM1exqhLaQ2XGodJbgwziRLkLoH85UwiK8XuCAg60LXgvM7Q9HP9i4
	 4VEDfwA640USDCeWbrIVf6WwU87jIFMvBTzBT0lQb56Hj0Sf1S/1DPXsKXlWvYl7qwmS4
	 flenIqceUW2jKKuVlYH9zsN5SSFKVlMlADNv0I7bOBsA15santMYhq/SchClgEpeHvKFU
	 GRkTALxJVwhvp+uCS3IqU7H7YraCFu43c7SEuUYyf6jzvkPar2hnG37fHslDC8MZtnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGeasXj6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DCE3606A335
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 01:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DCE3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGeasXj6
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b5e346b658so33053227b3.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 17:18:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796692683; cv=none;
        d=google.com; s=arc-20260327;
        b=aXT2t5gkYGg8C3+4PhElOe23aNO1yr0CfYXKekZAyhLU1HetJtQxmJSS3Mb0EDvP2T
         Cwy2afhp9hZhpZxzggKEpPNABnjRMmuw7tchIxb48cAj5mSncgOxm6Z9eLVyd0AzBRtl
         6fV3OK+XJAwdswy36LqW+PUAm0uuqGB3Nd7jnnY/G4JJX2zlWjpqZl7p3pOwat+khv47
         yLGNP0eHTRqE/TtTIhkiyvuDIPpyc83gz8slNHnoNdK2t2fkWN3oSAB4WESOOaaejvqc
         onbT7OaCp+2jGHaPdSBpKfvD/5Xj2WO0HcDswk48ZxORToyAoU7qd/aXoHEBA7bZp19R
         iJrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=NeuorQILAVPgosWQU6W+4T3J4ODsxNw/f+pM7mT+z2s=;
        fh=wL8yl68v2L876JELqGN3gC8iHOTmOctLbUqdfRLGtRQ=;
        b=BqzjJmQ8d2XENQo4zu1oNvluFQ/OAGhz/cBeBLQ+pyoETMFUadEWz6Dt4Z3YXOYv9M
         9L9dgTemXAe/LzkxDzLKxpcozZpCesm7wAze/AwpRp9P1fD3HrBDPvPyaD/fyzjKEYhJ
         HmhsU594XyU8oG5ts5bgeM2rIiIYRYVLo7RWiC83l11P5Oxp9y6FPKbjnQIx+YcoZofi
         tOSMBEY1pp+vbC2LYd5eQs5MpNnNdBGEyDvge4S15cL7pgqd2iONUXGTpTzTJ7pKqfXE
         Kc0zZdqUcamZDGnC2OLlKH7dvk7uVHEZolY6A1EhwXNOlSZTW6cvVJXrQqY+u6rlZcP8
         aSSw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796692683; x=1797297483; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NeuorQILAVPgosWQU6W+4T3J4ODsxNw/f+pM7mT+z2s=;
        b=JGeasXj6eU5V2xbjC0z2ZdTDqeJ0p/4Nk7WomMiXiG/F+CN3uM5Z2NiC1SZkzqc5Bo
         XrAo3NHdq552OvtKNh8MaI5yZ5CbXGMg6yay5s9SeWcecDaTVJx/AuIALYWcuK0Cfrpu
         i0IbMIkGa87Skjol/lcTlUbxUtrZ7GCSBw8sY7I5CaSxcuiELvSFRlFNN1uZ0Dhea8Ro
         NQm5W+tOdbNXEpKilV48MvntWQv+eREta1dB1P+yxjRHI96OsrnRj0va6hA2Ta6jL4F7
         bqa4Vc7LORCjqmnB8cCgzLsL77PyxfEMA/1BAQ2Ydnxok/wFAgHt8YJ3EtocwQItjco1
         kB4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796692683; x=1797297483;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NeuorQILAVPgosWQU6W+4T3J4ODsxNw/f+pM7mT+z2s=;
        b=Yh6RS2O3B6LDk0ip26LEzI7zj6/KHfp9vB2aicFmnpQ1bE8YtxuiqSd2oT750zPQ8m
         o5IPUGhW3k0Bj9eK778jgO/g9Ab6LGBpE+0iWuZeaCnjdSFH/4pz4Pm7RBDGVHuaOVkm
         9oXK/Kvl4BTwchxvbQjjZ0zE5TRhg/1rLw10lTGs5oH9Yi4KrW0C7rgrs+J3KTTepAcZ
         g/93Q6y4NmkYGow6OrAn5OwcuC51m1/GeBrT2P2PHPqs2e191mIGZMsuNMLPGiPNu0w0
         kkvApP6ArTuSlrc3vULOTIlPBoCn5vxQoC3GtNK0SmKotuwSOOSAzP/t0TmV8P+mjeeE
         IBCw==
X-Forwarded-Encrypted: i=1; AL+hErG/XB9aTUIVGq8hPLUSptEzrCoNYojk2fIUvQE2aT+V6/vlv15Y3k5RLSpJHcJ3kT2lzEmqAWBDZJul@vger.kernel.org
X-Gm-Message-State: AB4q+uF0jr1dMKSYCrzhBUu/tK0ZSYO7ShP4i3ULCPNI/TtMRBlNWvIR
	xP8yhWQcZnOnGL1ikI2vyWJCjJxR5gOQ63wPbySucGkdlrCXgoZNNuIQSn8GCcovt30vos6YBIF
	+evhsark90zZDQtNukZWADuSVQPAnkRI=
X-Gm-Gg: AZFdTZeZt4FHZANPE1VSebERcGFBh4ktZXHJRS0U/fo0PjHoWh4jxPC+itR+CKoZKdP
	hI220AqOdFB3Kpr37EdexnCgzc4ClGCaeo/vujsY75mbafCmfvON4yDa1dIS7YU4yrVFgTx/WlK
	mUFI9ujES7bkVzzrwIqP92eIA0T3r+aRqVhChU1cLPYOcsasUSRcI6UURhTGr1dVeCtT0I1PTuo
	LZJsiXbiFFq7SzwLjTPa197Mk/pMCBAkz7Z+hS3fGB5xszenZYv1Ou+vzPtSLgGelEb+83Uiv00
	CaOp9xkaSgKeaKnuyuReUgp21AD+kDGs99k/glanUMeuA/F7o0ZT4V+IS1g3z194i+VOHPQmhsH
	AN54UnzqxwSDMfkGPuI7/6G3FUqn9/0WBRo9+OwM=
X-Received: by 2002:a05:690c:6383:b0:8b4:c9b1:ba6b with SMTP id
 00721157ae682-8b660d4a910mr57487027b3.23.1796692683531; Mon, 07 Dec 2026
 17:18:03 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261029231339.9497-1-prasanth.padarthi10@gmail.com>
 <20261029231339.9497-3-prasanth.padarthi10@gmail.com> <333503127ea31e23726731aebaf4f06540c835a3.camel@codeconstruct.com.au>
In-Reply-To: <333503127ea31e23726731aebaf4f06540c835a3.camel@codeconstruct.com.au>
From: Prasanth <prasanth.padarthi10@gmail.com>
Date: Tue, 8 Dec 2026 06:47:52 +0530
X-Gm-Features: Aa3M54qujuW_liqPN9XFEt2evc1lbuJIFrR7ANW0LNCrUweTxMkBVP_berQZOYI
Message-ID: <CAMFFDGjtaDjE2bTMBomcbAue_djGg9RKDz2T1BDqW47CiVh8YQ@mail.gmail.com>
Subject: Re: [PATCH v10 2/2] ARM: dts: aspeed: Add ASRock Rack B650D4U BMC
To: Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: joel@jms.id.au, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	ryan_chen@aspeedtech.com, billy_tsai@aspeedtech.com, 
	tan.siewert@9elements.com, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, openbmc@lists.ozlabs.org, andrew@lunn.ch
Content-Type: text/plain; charset="UTF-8"

Hi Andrew,

Thanks for the review, and no need to apologise. You're right that the
cover letter and the patch 2/2 commit message describe the devicetree
in prose. For v11 I'll lead with the platform overview, the use cases,
and what's motivating the upstream work, and keep the technical
description short. I'll add any public product links as Link: tags.

Best regards,
Prasanth
