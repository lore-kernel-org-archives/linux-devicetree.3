Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796253867;
	b=f2kXlzTEE3NNZ3DvPx0+7GuUEHmtaCSBnLUvT+cpeNyvIjSvkx9NRW9ZqTtJZQvDHs/V
	 x/cBePghrh/psR4JQp33nlcs0bG9HYk2N29af+JG36z1d7zMtpV26sxAIMxUWyc+bhAhA
	 U/myOGZDcNarUMul6+ss8pToiOgL52gDmoUhPdvFrd+5NY/v6AVdDtWfYKXvBpEhWjp3C
	 YyWDBBWo1ba6I1WmYGbKCVeeIqScVn3nTj5EElou3hcujISz4jxmfBUkPQCpzrm9ZZAGi
	 iWB9fgdNpEHTr681lxDAK9jMUJ6lMulPQ38eBO3UMX53IBs3Vz7U8JDb7Xi7BPbow2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796253867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=kNr2mPSCQfeUHbUI6A1b6Bq2UUlTIfVmnE/xWCchA4o=;
	b=hVBbFqpSJaH9GgOOVBV8g3kOnWgyMu3759dbW/q1rMva2On2gtMj+PdPdhNLwZRiDsWY
	 t7opyh8F99ZYJA4KvoU+e6FsL8aAFzRWoO9UG/ouOkaA6/Pz/P4t/c2qdF9uhERem8O1n
	 OvR/IB3afEdm6X+A1LJvRQ5DNBrs/45a1TULimOo3V+Zes/G31vPpDy0x+Yb/Ji5JOysR
	 Ben2rmyhqGsydE+dqMdmRy3y5h7pFOV7Z9G8+lnKmf9UzJp1EtJ9r/yD6+OKbln6Vdwxe
	 rtGm7H2NaMQO8+qSfpNBj1nsU2rSfj75eBY5pwkY6smeEcsseGhiS+lo40Vcq6fDn2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BkEtaV8m;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F92606A32C
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 23:24:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1F92606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BkEtaV8m
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f0458cc9easo106129705ad.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 15:24:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796253866; x=1796858666; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kNr2mPSCQfeUHbUI6A1b6Bq2UUlTIfVmnE/xWCchA4o=;
        b=BkEtaV8mnGN7Nsa8Pkhb72SUxki0RhrBdOB1NGi8Canu5uV7t+FQXaJpa9cMCYk6EB
         SqQwcgJdBEZ0idVRwUjJ4YEghewXxLBiseQ3c5o2kUbBH3pkqnwCmu7snwW+CBDGLkhL
         cKjhiHvDyKs3sTpetjZb6IBcVnbnq/u5b7FrReebNp7+48FYNN1WP3bL/HwG2GRWGRiP
         bFhsXSXqXwfnh9OaxCALb3mzkBT0dJcttOJAtE7OYxfYj84Ux+ZZjD1wQ01SkAfOkBHS
         v7onh6u+mZmYKmDeSyZzNwGtrYSKxE2UmRIDNoxAzWmmI5oC35aBf0xgcby1uxG8H/gn
         CkOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796253866; x=1796858666;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kNr2mPSCQfeUHbUI6A1b6Bq2UUlTIfVmnE/xWCchA4o=;
        b=aaGjCt3gIiZ9RTxshohqHlhYSoZmnXoGeHiODfaIz3WXPjOb4UDwH3KJRWSuHBt7Hd
         rZGetJct8HwWs2bPhQ0NwT+RWByQeLpYLNH9LIR2dHTlmmpQyNCVNfLTN0s43F8xwBLS
         8ydLIaqVnxDIfoYwGtDVrUSeEqbsFju/hOJ1SD5zeNcdmAnYxNMQ0XZeidfocd2VedCJ
         ybiSe1oNmJsPvdvlQ+FKUQ0QvBoyi8TJCanQTSf543iH5YmmAKeNWi7TMkR88F96YMuL
         al6LXsyGzLhjuFtA3+lzpdo9jUk7YUMMXGy1BXZI7lCJVTPl2IZlwW4Wo9SM1+wnXn7O
         vAGg==
X-Forwarded-Encrypted: i=1; AL+hErGD/i5lky0I/eBIx+aySbLAVGWzodddOkxKoHqRL1NjAbY5wNXGZ14SZOWEYnj4feS37vqAbbP6T+DC@vger.kernel.org
X-Gm-Message-State: APuU4Z8P/G8qcjjIzi84SmRs1wWUe2uDt36E1Rf4n/vS13fTwSqUNREe
	fNQb/KH7ff9fBnD1w1LH8lME1gSOOoW/5OneZ0u6bneBknRAZufEQjbV7OsVb+qtc9Y=
X-Gm-Gg: AZFdTZcrTug8GyLGHwoJqg5QAwzlkDAWK1sgDyiZ+hjEWks7or9NNoqf+OFsWJi0aci
	wP4LEwvfrwZafQzAggWHMe8xZvQaQu7m9HMmWP+xZnF/p3oQ7djBdB+i6oyVwOLaqa8f1kiGrbH
	xzOvdFaiyhtcr1UqaXRBIDFwUWksHgX4BxwryLgcPDRcuNKiwjIPoNSgvH+CnoEBGchpqLZsWy2
	Z8xB4MxkKJSyoGySfI1Cai+9PSBf8ydLJw4pwAiyXDjLNZDEirHiUq8Tac22pvSHX5bN803ng1X
	feecbWbYdQddY+kO2720Jxw/lV1KtR1OjCgT+J9bTxddX/7Ndk4ebqoQi2qEWrU0/DlUu3/NHDw
	AMqszenAgLyElLIeyA87opnaMzPLlkZkVl/+ls+EtZN2rlzV2hltsTF2sSNq2rCnqCTAU/lt40B
	45EljpJ+e7mhCpdQ/aMiugbZUFgugWn8In4/VOqt42V2nFYPvbdT7vjLrrIS0W22zN3bRXanUB7
	1zZnY5GdwLCl403iBn2baCXpNkqVYfwm1+0ENBXjcpLWFeiI9KJSwBrzSuBowmM3hHvCX7lYCrt
	vYQpzU8Z/j1pyAoCjPc7LFP4OQ==
X-Received: by 2002:a17:90a:ec88:b0:3b3:b0f4:1bed with SMTP id 98e67ed59e1d1-3b41c8d4855mr39816587a91.19.1796253866069;
        Wed, 02 Dec 2026 15:24:26 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b5c78561fesm1294394a91.8.2026.12.02.15.24.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:24:25 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Aaro Koskinen <aaro.koskinen@iki.fi>, Roger Quadros <rogerq@kernel.org>, 
 Tony Lindgren <tony@atomide.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
 Thomas Richard <thomas.richard@bootlin.com>, 
 Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Paul Walmsley <paul@pwsan.com>, Russell King <linux@armlinux.org.uk>, 
 Andreas Kemnade <andreas@kemnade.info>
Cc: Sicelo <absicsz@gmail.com>, linux-omap@vger.kernel.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261110-i2c-sysc-v2-0-490cda69e350@kemnade.info>
References: <20261110-i2c-sysc-v2-0-490cda69e350@kemnade.info>
Subject: Re: (subset) [PATCH v2 0/3] ARM: OMAP2+: Convert OMAP3 I2C to
 ti-sysc
Message-Id: <179625386502.703815.14219477543642588260.b4-ty@b4>
Date: Wed, 02 Dec 2026 15:24:25 -0800
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0


On Tue, 10 Nov 2026 21:56:02 +0100, Andreas Kemnade wrote:
> During suspend on OMAP3, I2C suspend oopses. This is a longer standing issue,
> in the past I mostly tested runtime suspendidle behaviour on that platform
> (including uart autosuspend). A change in the I2C driver fixes some corner
> cases in pm for ti-sysc based systems, but breaks systems using the deprecated
> ti,hwmods property.
> To avoid that maintainance overhead, convert the i2c definition
> First fix the I2C quirk needed for these older chips. OMAP2 stuff
> is not touched due to its planned removal.
> After OMAP2 is removed, arch/arm/mach-omap2/i2c.c can be removed, too.
> I may try to check again if there is some safe fix in omap_device.c
> but changing things there has a very high chance of unexpected side
> effects.
> 
> [...]

Applied, thanks!

[2/3] ARM: dts: ti/omap: describe omap3 i2c via ti-sysc
      commit: efcd493d813c3eefa7a769382b3406b658636a89
[3/3] ARM: OMAP2+: remove i2c from OMAP3 hwmods list
      (no commit info)

Best regards,
-- 
Kevin Hilman (TI) <khilman@baylibre.com>

