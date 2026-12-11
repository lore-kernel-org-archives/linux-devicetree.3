Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961265;
	b=IQnx5I8uo77etS4QvHqjg9mL9aBXqAkxLNckvCe0rIOWATkwX/8cyfMNhOJ3Aw/iciko
	 M3iwR3VO3oWv6PTWUQ/3gsxJ4OfEGsAKXKGtXwShthXorFf/TbcmcBrRTEo5PdfOCK6tK
	 M6KjS1BzNKlVdeQaK6+OBZqI09zcSzu4xP0+RtI/NvEyGieus+StAtRmaW4W+q1oM7YXf
	 l0y8LLycULFscFTdWK7zzQ6j8sJTl9nthNDx+QQxHKsB7jBEZenLF7D1RttqRcWhfG2rq
	 NWR5EgaON0w0yK8Z2ZuhQLSTPHFicvMWPFvFQ4JJwjyU+g9BRsUHkpIc+3k/hH9gZJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961265;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Mb9rLyJ6YpA+CtdXKgjIvUAeZfW2G3/3Qryv0++aHTw=;
	b=s+5MEHrdhMh0DhtImTj8nROFsqcoK2MpnEdND2Ss7kJ26/PkcFLVb4tDDRQBR1sINUNu
	 c9OUob9eC/fOL/2j46Wo6CvEwpLivLDOt9O1vJ6puuulcewaZgGv8IFnggpVeeR+D4Ioc
	 kSk3n1oVofInHIJCGAIDRPZk7RCnXx/nBRPH+ofNrbEWDsWN5wzmr1Dks0Ar987GbYI3g
	 Q5ZY7/OB2uQ+ILtl73vQe34b7RptQJJ7TTEUeI/7lGfWrpRJnL/iPFuKf3tVRQD6C9hEe
	 6xqxV3BQCex7ZXOtsHw5ZSLiF48seBBBko/gSjXCqA35dsJM64znL4rHtIAGn3Is7TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78BF3606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 03:54:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78BF3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b0ca1ebc8bso2123427b3.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 19:54:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796961264; x=1797566064;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mb9rLyJ6YpA+CtdXKgjIvUAeZfW2G3/3Qryv0++aHTw=;
        b=eA0F6iHt5uT/6MICT0K+/ahRVeZun87OQ2pjtX/g22ISSLbkyu5v1DooR0HqIHYNxy
         a1P3/7KB/eivAFoWl1QQxLoWHVoq1VJBrQHASRln+P1QglfCvaKNovsgeZzz+tZBldJS
         GH8nxrI2qUZNHaqZ+n0vAAomHJ7voDi/LymMHp0Vtc+iFyoDvDNZ17BIdv1ciCKsLbzi
         uzqism3bbjumMbT+XBv2MjYEMC5dr/bSxQ+tNQBPJuJ/VCEQsbe02WkO+/fFvbcCAw93
         hZab5nKjszE64LmmA1LUr4cg4fLnp9aZ63stsOLbc7MbcwDw0g1jg3mhOBLSCkIO/I9h
         R3mg==
X-Forwarded-Encrypted: i=1; AL+hErENyV9e7MTirGqSvHaugfmHI0UHsKoqN2UxZSal0FQ/tcdDDymmY+WeJTgMvntnkZ/dy+mmUEFaou7f@vger.kernel.org
X-Gm-Message-State: APuU4Z/1s5qQDaXRetWg+4f25lawzsDmi8YvrqyUQggwFE88fOCgHIM7
	ccJPAo7/OT3jcWSz9lsoGkqHhbNE0egTp3uhnP/ehaB95njRA+kNazXj
X-Gm-Gg: AZFdTZd0nr/tz0leTMXvZVoElGFhoa0GOU9KF6PcL14vwah1ev4lYSQ2QKDsIm3jZpU
	ZityY8MTO9c6Uy19b+BbbOSEKO5FQmUUIGWvHrrfqH6v+LqcfeVkEh/Utu38NkJ4oJcRScyi8ER
	ns/ig3lq1MOVKDvlrcMN4TMSptwftxxn8GHTXTsTScQgVposBqOyZWOydswNdpLcrMyxXWhXJkM
	G4/RWyntP9KbH2jeiadWRoYKpdFRhPwQ1Tt1SXXjoWTeTpIxLun/x+xWAgIvu83/miBhWKJoURS
	9EYtziRMQYca5kgQsDrzudzjIByQYGkd7PYKhyNBsZIrppfjyTjfh6yM4sIQCiljmnW/Q7VqP1d
	CDG+HKg1n9+tCSr8090cf4vc5dhMA614LCEStJt68r0C/y6cU1FiVgdOyYEYf8J9ltqjglr83JK
	62nKddEeQmhTQXu/4LAtmCUCy5a1XoYTJJcm87dSW0nJIysnG0ajFqiEIIEHrX3VGatnro5GG+T
	dPmeuTTUUa2y/OcujZLYaVVXeuyUCdKeOPum3pLxX9a3ZSl65o2gEaYznuAM77MRX+KI0VYnhjV
	X261k7zIDNQaKUsHGhZeuVIeGhr9HjR+h/fOoCD2Vv+VOxeW7uVR6vLGfekHRaFZzNwEsEpQYtf
	Bc4kARgKSIuOq/iYWC7hAXKXfWjZ6RAwA+Ey3ZGowLHOP4+lIl1I4
X-Received: by 2002:a05:690c:f15:b0:8b4:d6ad:5638 with SMTP id 00721157ae682-8b75ea81a78mr7270617b3.13.1796961264465;
        Thu, 10 Dec 2026 19:54:24 -0800 (PST)
Received: from localhost.localdomain ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ebc71adsm5315977b3.29.2026.12.10.19.54.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 19:54:23 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Burton <paulburton@kernel.org>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	Chuanhong Guo <gch981213@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-mips@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/5] MIPS: Add support for Siflower MIPS SoCs
Date: Thu, 10 Dec 2026 22:54:21 -0500
Message-ID: <20261211035421.11095-1-joseph@telaak.dev>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAPY4CJ6wCWTVUdPeGuWGddjAQW_R9U7uXtpCcpUA6RHAQ+hkDw@mail.gmail.com>
References: <20261126-sf19a2890-mips-v3-0-1f808d38ab37@telaak.dev> <20261126-sf19a2890-mips-v3-1-1f808d38ab37@telaak.dev> <aw6Czj8lEWbt6bOE@alpha.franken.de> <CAPY4CJ6wCWTVUdPeGuWGddjAQW_R9U7uXtpCcpUA6RHAQ+hkDw@mail.gmail.com>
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

On Tue, Dec 01, 2026 at 04:27:17AM -0500, Joseph Telaak wrote:
> I'd suggest it goes through the MIPS tree with the rest of this series,
> which does not depend on the clk series, and I'll drop it from the clk
> series.

Gentle ping. v3 still applies cleanly to mips-next, and v7 of the clk
series [1] no longer carries MACH_SIFLOWER_MIPS, so this series is now
its only copy. Does that work for you, or would you like anything
changed before taking it?

[1] https://lore.kernel.org/all/20261210-sf19a2890-sysm-v7-0-5a360dda8091@telaak.dev/

Thanks,
Joseph
