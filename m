Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252802;
	b=F93ko5OGlGdYSGYdn3ZLZ+FYxJ/5goahfK/ZVhP/eT7xcBkSgaIu2mKmURNIrkN/4vj5
	 sXamkKpDTugxRiQ/MHqNB9Z6w2h9rTM3wk0VAveT2dazy055aI+UNuR296yTNGSTbM6m7
	 7Qus16+VAsJDJB/PGENgFkbup47G60/sHpwdSQVZ4wMZKQ2XO3P6HuAMWMS+aqylOdvQD
	 2Jy6c3OuSW41vR9xDqPW5eorUZU0CqmSRE3yv18ng0ELI3Y1C5/Dbh73lFde0BCyPb9pI
	 QiSZ49WRwRXiomf428b0dd3eWNgrQ/bAWVoWsh0Cwq++DUBYgQEJAAEN/sSFGBZSaHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wFDhzI8Cr0KbuIJoFnGZDK+NEi3IH88Xfb1vi/ATjZk=;
	b=2J6gtS3A60qcT5/H48bFo65Bcvx6MK6G2s8QOL/faf24hSXPtEKBnvd5Rc4hyMH+mAPI
	 2aybmcGe70wdQEwGVMcwTdZD++Mak2J6nhu4K7kW/Hab5HSeIGezgo1b0P6NudbkjKK0F
	 oXqOWfGE+ndUfY4RJ6TqePYznpI2XoV53DzkZvxAuEkOWJLwXtCDrxDo0FC1PW1RZTQ0w
	 x/kZy4b3BZ/U5+EhpIa6AyZWeQfODmkHP2J56f55PPd5qkYTCXSzXh7d/5rRzoyaSXxSF
	 5WPqfmYkOQCmaYnozFsBZcKZlWMaEthnz5UetiON7Qqhc4EZGSsUQUfnKNzP0AwNITA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dWpaKFE1;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17429606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:53:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17429606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dWpaKFE1
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so4250966a12.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 04:53:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252800; x=1797857600; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wFDhzI8Cr0KbuIJoFnGZDK+NEi3IH88Xfb1vi/ATjZk=;
        b=dWpaKFE1H+6ng4q9eR1piEpM3BPt8+0EKfvjI8Z2R9WtF1Graq896z/HAkbL+n5jVL
         5A7WZG/0WRJYKrVrA88248AojzNR9DISBjbYnc/xpiBXYdS8fTBMR/y9FaDilOBTKr07
         CeRLt6BEmA2bR6VocdgffjXzcZVYuVUv2XR2cst6wbaYyl4m+/Mhna7E17ruwFqg44Wk
         XsCeFlVIjv7ENFfNvd30op1J+nKaUqVONwzl+miSiJhVTbCdsRvumBfzCVjV+YbMdnhK
         AqNotYkA+aioW7+AJskAJOXY7Kf0gI3d7bV/g2vN6Dj9B4+rQbzcwlxXrY4frCVZmkfu
         qBIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252800; x=1797857600;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wFDhzI8Cr0KbuIJoFnGZDK+NEi3IH88Xfb1vi/ATjZk=;
        b=nr4wNWueldb4u/uisXk+Dr3ClyJXWaEbsrzH+GGhsoegwaSYMWOr1AORR9dRc8Ny1z
         D55KbAtTArJ4YQRHm9y/tuCCLJbzJzHjBjfgK0P9Z4Cvi+d2475aws5MZ+UzL/HntPOw
         tiZzHlp7MlrMvPcL8pqPAd8m1QJpaM/ARQGON56nk0Mk8pbtuNH4yu1YF6YMigxIkcE+
         7ykXotHFqbiXfLI092g5hX4Aj960lyNLpvmxv4iqEr4o/jyEuKrSe577581kDaFkSlvr
         oziQNo2tqALeTwY+bRtTpzOHD51CjYSAOLJXWih3yATsery6LE4awTpglcu7Km246pF4
         aYJA==
X-Gm-Message-State: AB4q+uGmHj4IeA3eP7J981T4m21t7OCp9ykqJsPWIQwDoiMpSJuKAsxZ
	8WVRr9QLnn4+kLIYPmcQdGr+uzbvH31ecylYB1vCbnnrLGONWwtgZlrq
X-Gm-Gg: AZFdTZcEPneX5HX5MScFhWxk9WXIBqaoVjCq2V5XhWM3JXOZwdKXI9AQR26e9lokhoL
	hVeMnNSt3qoh6XQB0oSkYRcZ2XLnL/3MEhb7Vdg5hoNldp2uuqbvnHtJxo9+4WrcQDLjzg+ys8i
	mSCaYksOHvsALe86u8fyXxZe4e14TsncfxbmocBvDY4MNlYrgwgQO+nf49yUOcpA2SdXESJPsfv
	sHs5LfQHbJqhQbUATBfcF21EYkYHME9OfgRzLFCn/nzI2PWJvcyi0bjpNNq88rAeGzRBtV6wzva
	ScCdHV0n5+rU+41jh8g15p3Z60jAoIOo17zlA+eJp8+JGHrMiLkX30qiLIia3DHNUiuSOvAY/m4
	BDAbSi5g0XLe4XBZEMPdlIaiPKqFTo+scjpKwGXdhOZohGJQ2RhA4rZ+H4S9YUGqJJy4UDjuKL0
	aU/01HnDkBmVUF8b41P+7wYov7yEDAG8jj6vT3PImTx7totrsreT2JFshiHOUXvLESOpyFBkUeX
	FCJ5Ea6OJHi3laZLK3zGA/r5cmPMX/79BoQv1nf1SxJTEb4OtQBPaWy0o+EGRnvHNCDtl7k3lb0
	8jgVrUWeRkGlnXGvoCpQEVSfyh0=
X-Received: by 2002:a05:6402:c709:10b0:6b5:8c80:d12d with SMTP id 4fb4d7f45d1cf-6c36ce342ffmr2318335a12.37.1797252800295;
        Mon, 14 Dec 2026 04:53:20 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40db0ef83sm1984849a12.20.2026.12.14.04.53.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:53:19 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-bot@kernel.org
Cc: devicetree@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v4 2/3] ARM: dts: broadcom: bcm47622: Add watchdog and MDIO
Date: Mon, 14 Dec 2026 13:53:16 +0100
Message-ID: <20261214125318.3215242-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-265576@kernel.org>
References: <20261212125311.1494299-1-wafgo01@gmail.com> <20261212125311.1494299-3-wafgo01@gmail.com> <sashiko-outbox-265576@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, Dec 12, 2026 at 01:12:41PM +0000, sashiko-bot@kernel.org wrote:
> Does watchdog@480 actually provide reboot support as stated in the commit
> message?

Yes, with Linus' restart patch for bcm7038_wdt, which is in the
watchdog tree. It's linked in the cover letter.

Wadim
