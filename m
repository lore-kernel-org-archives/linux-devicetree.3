Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366328;
	b=BtP+BFtzoxAvNn7Dh7FhdnaWXqVapXHA6p1uJ8IUvf/mD6jM9sx5MqM367pkFbUAdbSb
	 IFtbq2qOqnhjvT5s4OaDD8bCNaK8cId3OkK8TIV5lli43rt/hWr4URz3ZBxJdXrnyr57i
	 JMLHWJpebCc6IO27FTZlVq7A9LixVLhSKd/MVw5CErqnFud45WKLAN/L7Cb5CxVq29+ka
	 l65sDOTNphRtYQKpedUGIyCn6TJcIf71UDcrLpB1dv5VNThdIPPw0iziuwhdXCFgDh7Sc
	 FTylRtkDLzY71ZfDf6rof3M/9GIys7S9V8mftga3g1q/trF9QLXAF5iwW+4uUH1pRkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=+4FZC/Hi6Bym0g/roDZzK9d7c3NriOHr2slyZ6Wjz4Y=;
	b=LFgzOvr4LNE6Crc3PyIn/TAEgOf/HElST9ffo/xZKq1ks8K+ritokqgC/vQuU8YD5wCa
	 VfsQNV9gUVusBImCYYkKr4+7ZXtXQVyKkJV4FW7VVPMQnMfu+zPjM4+gKAODsG60e3mpH
	 0hkAl0osOLhAU1HqiNY/cNxhwgbLwRvgffced/4qoIA4rs6bjLE2eNV+QarxYYMM7kif0
	 BRZrCikBt7T73SsMgX1wZ+X6mtxzum4YMoMQmyBmSV7HaRmqCN9fCG7RlXj7yPPK11Bcu
	 JSsWHjBkb6SQwWTT6fMtScmKdxn8pv0P6GtFPcDmJ6i8j70cPdPHK3XNRsMq8OrfmSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hctWXAuj;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C80DB606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 20:25:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C80DB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hctWXAuj
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so1341206c88.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:25:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797366327; x=1797971127; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+4FZC/Hi6Bym0g/roDZzK9d7c3NriOHr2slyZ6Wjz4Y=;
        b=hctWXAuj8b4tKy6A43aAunPDBMrNmEjCW5cJPLsJW7K0Q8VAUh0eSVvt2HzF3nRRqr
         +fKaIhoI4Ce+d80Vku5BMquZLXniTd0Fy8xJflHrwk67BH3h6pDLryLrGyCp20xwhVXU
         +pHjpTCXM+FP1qBnpXoZ1mtpvFFmfy6TUnPp7Y14x1iT4NHxWLCTKdrWhw9Hg47M4ngR
         nFOZlTCmetLGhCvXx2yHDC0JSngLXRfbOQcKR+rhicVY8Z33/AOm6hntJEWZywq5W1FI
         5HRNT0niXCrTs2RuwyVPD1ZQlY4YEwvQQzFgsSI0T7bWXspeJ0fAr/+VBbjD8D4RjZjW
         H0mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366327; x=1797971127;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+4FZC/Hi6Bym0g/roDZzK9d7c3NriOHr2slyZ6Wjz4Y=;
        b=YEGALBULuizEOaf4uqUawEA7EjkESU0q80VCO5wYzj3QOO/ER4ey5NDifR1eJpriW+
         H6ltjbLq5ab2guP5wj03w04cnLtLlb+QIvLVtGaqZtYHxkGZnRsqdzGcWBEjgwn7eKpB
         948xDT3UpVwvQxSDqypl1uVCC6C3h06INEAOOit59p7y8BEH6ohvumW/rF7ofn55pzaw
         8KOV7WzkMmNgP9zOLRzFLwpNdzKocD6FsIYLs8trHvB+Va9R95L2uztraGFGJ1JNx0Q8
         zMKB1+VFVqIrsih8RzscuQJ5q4HTBTDrRXFNHsxvqNDUF9bKIMmAjXWt2McX4AVdSHqc
         Aehg==
X-Forwarded-Encrypted: i=1; AL+hErEo7WnpRcNJgM9SgaUZ0NcLRBWZA6bLTQ+tHKhmylShz4CInrEwzTF8rXhe4WLaHzGO+jFbNb843nXX@vger.kernel.org
X-Gm-Message-State: AB4q+uHkTKOZhQnu6WXdID7OjOeErzs/BQfddB2nnoEPumhykkzzYlRQ
	uxpBzMeqxzhMrYj0qXsu5nC6eP8Z2zckt/kCVktwKqlLEoqUkDLej78F
X-Gm-Gg: AZFdTZcBPpzwSl2pJI3i2DtfpUhgW87r+9uIpw+dIfOlH7xm7imi/bsfxYwtu0AgRCF
	kdSH1bkIwXbBfLJEYHzilSCNN5sJRpMfySVSg+OT7ULPOTAYNpHyvlsJOWmTT2SpfbfbYdizanA
	3XKRv2Kmb1MpGgj10EoFM5sy/h4Bki0B+BBNFFQvgTz20CiJvQVnqi7P8aEV1FfRe5qX8osyZA4
	cKritrlh5KXa4cx2YY/6zFZY0+jDaGtTr0Z307/xFYcjj9pG9hE/2YHaRK5g5+ODHQbEPzw+8N7
	HkWxqjyqRi9Vwav3vnOZ1+NNucVwJFiGvkSuqGowVWBNjG8fkCFrNPsgzZUJEg5nxeYuPl/ajfa
	DNEJlb0lSJ2rOdmbSqOFWfLW7nHTIRFSHlWNR7en9XTXeOVh51wfaAm4tBKqDT0CJT5d4cnFpON
	vRPQyEwp7MTHVac1O4rtaR+9/TK34dB1fjHU6FSfT6nYQe1tfqHyJYemRhWI1K2+ZGJH64KOK36
	3nwcLReykGpWXVGoBQaUF2cNd64gIRDh6DQHpCMrplQg9eWUXbSb3Je9Ta+Dh4F+M+U2mYeyMeY
	TrikSpehYSq5Yyck9rmuwH30QSAsPfBFDicAH3ZDLPX1BRTdUCUAS/ehZ01PxQ==
X-Received: by 2002:a05:701a:ccd4:20b0:160:a80f:3ed2 with SMTP id a92af1059eb24-1b85bac923cmr563755c88.10.1797366326626;
        Tue, 15 Dec 2026 12:25:26 -0800 (PST)
Received: from strix.localnet ([197.250.59.173])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm6219684c88.1.2026.12.15.12.25.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:25:25 -0800 (PST)
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, arnd@arndb.de, krzk@kernel.org,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH v2 04/24] dt-bindings: clock: Add ZTE ZX279128S CRM clock bindings
Date: Tue, 15 Dec 2026 23:24:22 +0300
Message-ID: <nR8UNBfyRruUre-ObY-mkw@gmail.com>
In-Reply-To: <20261215160949.2137542-1-ghahramani.navid@gmail.com>
References:
 <20261014072109.1759502-1-ghahramani.navid@gmail.com>
 <20261215081450.828949-1-ghahramani.navid@gmail.com>
 <20261215160949.2137542-1-ghahramani.navid@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart9rtjqH6vS06SYJTZRHoNLg";
 micalg="pgp-sha256"; protocol="application/pgp-signature"

--nextPart9rtjqH6vS06SYJTZRHoNLg
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: Navid Ghahremani <ghahramani.navid@gmail.com>
Date: Tue, 15 Dec 2026 23:24:22 +0300
Message-ID: <nR8UNBfyRruUre-ObY-mkw@gmail.com>
In-Reply-To: <20261215160949.2137542-1-ghahramani.navid@gmail.com>
MIME-Version: 1.0

Hi,

Am Dienstag, 15. Dezember 2026, 19:09:49 Ostafrikanische Zeit schrieb Navid 
Ghahremani:

> For v3 I have a small patch for the shared code in drivers/clk/zte. It
> adds a gate type for work clocks that names the register clock gate of
> the same device. The register clock stays on while the work clock is
> used, and when neither has a user any more, both bits are cleared in
> one write. I tested it on timer2: turning off the register clock first,
> which locked up the board before, worked 200 times in a row. Your
> zx297520v3 tables do not use it and their gates behave as before.

I think there is a nicer way: Use CLK_IGNORE_UNUSED or CLK_IS_CRITICAL for now 
and let a driver for the timer handle it later. Two questions / ideas first:

1) Is the timer running when you turn off pclk? If it is, it might try to 
raise an interrupt with pclk off, and that might cause the crash

2) Could another part of the board be using the timer? On zx297520v3 that 
would be some firmware running on the M0 or ZSP. On your board maybe the 
Ethernet hardware/firmware accesses the timer?

3) Does the proprietary timer potentially feed the cortex-a9-global-timer or 
cortex-a9-twd-timer? If you turn off that proprietary timer, does the Linux 
time still increase? I don't expect a cross-link between the proprietary and 
architected timer, but it is worth a check

So my proposal is this: Mark the pclks with CLK_IGNORE_UNUSED or 
CLK_IS_CRITICAL for now to prevent them from being turned off. Later, add a 
driver for the timer that consumes the clock and turns them off in the right 
order on probe and turns them on and off on timer start and stop. I suspect 
your watchdog(s) will need similar handling.

If however other devices have a similar wclk-then-pclk dependency, making the 
clk driver itself know about this restriction is certainly an option.

I am not aware of similar interactions on zx297520v3. There are some devices 
where register access will stall when pclk is off - e.g. if the sram clock is 
off, attempting to access the sram mmio region will cause the board to crash. 
But that's something the sram driver knows how to handle.

--nextPart9rtjqH6vS06SYJTZRHoNLg
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEQxb0tqoFWyeVMl1sPRO8yFRPGiIFAmshofYbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJED0TvMhUTxoi4QsP/iaVP7rmuClOy3TeUIPc
LBd72kjXCcdx4g8kL7kOx7mctoTYV4YMyL86g+YMd+OBMtKtV9QsXHQ77KqsGuJE
DItp4F31Ox6+eckTx0VzuikVPoGNAD4jaV00Xh5YmFiSZt0b172qjR2vUE8MPrJz
Y7niteeV+stBoaifia79+b3yZ52A836sLyzweN5cCQxnxL0lvwaLWgwJgSI0Wdcx
DtU505TyOmGtMvagxQhTZFY+epsYvpagYIsXE+uQy5hjHGwtiN9TI1TD4Fxs2YKC
MlBgS7Lw4YhBJk8pvFpjYqGU7YTpRjRnpzIHK17V/o+El/cimZxOIbEGtxl0mT2q
Rr6ZnhH22oDW34sxBUj9PLveDoApQ+ZHEnQm5X+xLisrwc72np6pClujWF3D/6Uy
D1ICYZAkfqzWUkxtiSGcECtWMroAO3kp1MXxpuIstHoj/vPd91TybHtLM/s/CZzj
BvGiCA2B6pq5gJTPkQoTMrtB3xVqZlD3WrYqkWgNIeTMM10dscTglSym4YTLf4NH
21/nRcdNNgcg2nh1aW8zTcZpqgtwGtKnHGu2sDJUscm2mN/6iL2PebqSP6p8fwdd
iHvtbGSvUT1M+2g5HYTwiMtNw17Bi5ljao+y9YbRlPRmQkqnDe/urACi8O22+zZz
9rtfiKXCAXxnGwfGOh+/eb1C
=S+Du
-----END PGP SIGNATURE-----

--nextPart9rtjqH6vS06SYJTZRHoNLg--



