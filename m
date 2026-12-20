Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730225;
	b=WYucO4nl0GfCzUDJ5FycVYhrcHVOnW9pwwUV3BsZkiE9ZcTrOFixcrG7lU2luH0pSeyX
	 ADYBbPfhe2xpqVvmGkglf78HaA00DTxIp+e6Es7j5zu08kynuu3C41KRjRdGr4kmAYR1W
	 Lj2hpb26qKVfI/CA7vAaJnskJDrCB1r3C6h+jdiHL1Yt6JBwgS7lcdNhQHDQx8MrbwcdE
	 XTJXn3S4uxzWuuPvzCwGPralilNy/58lwAUlrNmj6Q7yao++kkahFxJTnUA7vR3oWWR0A
	 tkupofZzOVZru3orKcBLyamJ9uG8NuOjPP4Y14gY7mDDemjBC/T5jkmz7kMGbJgq5EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wI5HsuOD4QyCHqwYu9VJTXGfI45M/ps/LT54B5bQ66A=;
	b=uhsk1esH01DIjPQ2L8uUqwS6+b0dHCdOICmy4ZTZuO+o29ZYwqmB5vlk0vt3iLe91Jas
	 PwDGHYtg6l1gD2qNhwaoL+YZ6Wwsu+NsBoRZc4nWK5ArScJoDNJRrYnMm0imkiKuq6KnV
	 pbKcWVofj7XcZii/z1YDdw/Fcp2pgvspWHHIe165zA3lRuPnL/HBxHwTAN8DzqA1sP2wy
	 NMygeUaAHdA8NEa3OCyRwTPj8GACW3YCU4flbiqdAcy2DMPCpnCP/ozy5fpZw3r8S7ok5
	 Y/qyOAFzLmKU6uGxPFLZ/NFAr1eMV/6Jol9TaMw0A4tgrlb9NehSDFRy2xwMQbX+R5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EreJKwiG;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70246606A332
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 01:30:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70246606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EreJKwiG
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso1438899a91.2
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 17:30:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730225; x=1798335025; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wI5HsuOD4QyCHqwYu9VJTXGfI45M/ps/LT54B5bQ66A=;
        b=EreJKwiGN7FQZxbtMJ7m8eA2jvLzt5a7UiME8vfCMLvEChNl/+74SbvA8JqPJ/998s
         uw8p8lHFRSQwGfX/oXELYEkT/iMv+9ZN3stGu6Jr+0V5zIR7iPI125BXpA5QfEDqd8i4
         EIqC4WDwGhLkAG8J1bc0g/XhOWvLNz/v8FuJ+9+P/oq+sAMkgtrEtUfVGEIasf5NMmgh
         QcSwof3ETvKiQV3XWJzbdSC2ACBW5SVu8x4p0O0JYznDPFBzVDUEW3tMtj92i71Ysz8q
         RGqmuuEgdNoreZcVUYAHZxxry9HYrPBgeAeqZQZ6d1C7IhjqhkdC26jqxZxY36flPmVR
         wjkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730225; x=1798335025;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wI5HsuOD4QyCHqwYu9VJTXGfI45M/ps/LT54B5bQ66A=;
        b=HJzxX4frqDTqi4em0ZJRCiAjz+mN4tK+/haoBAP4EiLjdr+w3cPBrx6Adx0SSYwhgb
         4H8RaqtXAeyi5Xd3wqBchjSmY7S6QZb+25cKRtqT3mOxX7JprVOyqYHdHRd71Mv2mcw2
         yDlWYmmNHkoiXZWtOqWaEUXXwtgLsOIZzcYRiSfqBQTR9NYel/89SiS01A3+XQ2EK46n
         E/NMWEEzHdSRkgTFl0PW/j13o4RZ1VQPWy8TPP6qhq7IfeCJGtNJlnyjKx1QzR27uESE
         0CtyVN+c5gtWmS6y+h7VizYXFCoZ0foF3P4F39cE/x1w/DWB56KX4/99xBTx9KKYd3x8
         kNrw==
X-Forwarded-Encrypted: i=1; AL+hErEq8p2T6vN2Z4L8tyV05YWMkpyVRpsTtRobBs0wGZFYYFdfWNOUkBRy+03a6LeqbAmhxEEEGmfNtA02@vger.kernel.org
X-Gm-Message-State: AB4q+uEiWniIju66wsdEqnXVSa51Oara4on0PPdSl8Nuepl9QNyrzx9x
	hTyVNHLx789bL7Jxc7i348hNueGYuqpe8r9wqD1GOiAL6qI0ufRWDgeOS/4/FgnM
X-Gm-Gg: AZFdTZeOVjYzwBY6zGcnMqmyZN/VTYfuHKeTYNiIiVEPEcWseaYgCNs2IhMkqWVGx23
	TBw8FFnWjqbGQB8eKUgBYEmHxxJumb3I6aHYEWeo0tz3nrb5LtL3T1AH2zSs0X1hARJNlz+TRb5
	1SLYniJYSDYaONT+am6qV9N4T6FxmrMvFgZrApHALmHkBafFwF+WTnPZjK9DNFJ/3e6RdTUbEJi
	hnUufJliDijDgf+abB45Ymk0MQ7nXpvCKofVREveNBFuVC6+BNzEmiGwcbwvIbMRjd0aactvTq/
	vcVYaXNW6V+fxYWVIlg9qf05vtEvrm7zGuV3mhzQ1zPCELYLQIglZkbkSvhv6izzVsPcXriNGA5
	035Po/m0oAhgoySMtdhsY6y7AVFumbIe2AtvnX5+w6SBLHIs2kWWmw8CMVjxGGUU+VYKep8CieA
	d9Ec/ZUUjs5y1Q+BMPQkWy3vH6+zm5sEM3/8lr2p2znfm1xHrVvZVIMp7SzH5AnSt01SgYaSjrO
	LLzgc/bXe06RK9A5SS4Bi6spx69Sp5o/E/Qt5BQXV2wRYKCVTbH0pGa6zGfAW0w89Vj8Lk7KWAu
	7GqE+nNmnsFtvvaldyrIsBUDjJg3N1IdcAlpJexN0UdJo0yjoPyHr2ndFIxze8XmkQDh2O1smqx
	FrUN69Gs9BSz3zHICOBgIA2WKHlWz22KYH2kbYmaILK848HegNCV5DP03LkcCyX5t9I2e13yxeK
	5iyA08OYYK7m4XJxk4RUoAIIcEIiJzUpB5vQW1EIuEQWTm4VRSx8/USSXQ3610qPtjQUQEWY0cL
	MA8bih42A==
X-Received: by 2002:a17:90b:2fc8:b0:3b3:c675:d923 with SMTP id 98e67ed59e1d1-3b9b6915d41mr2196298a91.28.1797730224756;
        Sat, 19 Dec 2026 17:30:24 -0800 (PST)
Received: from localhost (c-76-105-152-216.hsd1.or.comcast.net. [76.105.152.216])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d08f7c0sm2368839a12.1.2026.12.19.17.30.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:30:24 -0800 (PST)
From: Bruce Robertson <brucer42@gmail.com>
To: Patrick Fischer <admin@tsv-stahl-riesa.de>
Cc: Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Heidelberg <david@ixit.cz>,
	Dmitry Osipenko <digetx@gmail.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	=?UTF-8?q?Martin=20J=C3=BCcker?= <martin.juecker@gmail.com>,
	Mithil Bavishi <bavishimithil@gmail.com>,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] power: supply: smb347: Set the USB input current limit from APSD
Date: Sat, 19 Dec 2026 17:30:21 -0800
Message-ID: <20261220013021.59268-1-brucer42@gmail.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261121-upstream-smb347-apsd-v1-0-ca46b92bfd44@tsv-stahl-riesa.de>
References: <20261121-upstream-smb347-apsd-v1-0-ca46b92bfd44@tsv-stahl-riesa.de>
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

On Sat, Nov 21, 2026 at 10:30:19 +0100, Patrick Fischer wrote:
> Bruce Robertson posted an RFC for a Rust SMB347 driver [2], which does
> not handle interrupts or USB OTG yet. This series is for the existing C
> driver; I am happy to test the Rust driver on the Nexus 7 as well.

Yes, please, and thank you for offering. Sorry for the slow answer.
Everything I have run so far is against i2c-stub, so a real SMB347 on
a real adapter is exactly what is missing.

Where it stands: the driver is still small. It binds, registers
"smb347-mains" and reports status, online and charge type; no
interrupts, no OTG, and it does not write the configuration. So the
useful test on the Nexus 7 is modest: does it probe on Tegra 3, and do
those three properties agree with what the C driver reports for the
same cable. It binds the same compatible, so it is one driver or the
other per boot.

The current code is here, with the patches under
patches-v7.4-rc4-smbus-io/:

  https://github.com/brucer42/rust-smb347

It sits on v7.4-rc4 plus the first two patches of the I2C SMBus
I/O-backend series [3], which it now uses for register access. I
built the July version for ARMv7 but not this one yet. Let me redo
that build first so I am not handing you something untested on your
architecture; I will reply here when it is done.

> Is someone able to check the meaning of the remaining STAT_D values
> on SMB345/SMB358?

I wrote the original driver from the SMB347 datasheet and am looking
for my copy. If I find it I will check your STAT_D and APSD bits
against it for the SMB347. I never had the SMB345 or SMB358
documents, so I cannot help with those.

Bruce

[3] https://lore.kernel.org/all/20261201165508.39336-1-muchamadcoirulanwar@gmail.com/
