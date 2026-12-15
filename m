Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350997;
	b=m6v6v193BZL56bJrl6dHOWP5eQTch7s82mzFIv8D3DQSlnfwM4pl+BGIH3sfnvwtWUVY
	 za8iTQxy87ACrFnHh2ApSfS8G6zftHSOMmoovNtc2C0h1y61Lnc5LPTUsL6tGsGxRsz2T
	 znTGjo+i1L8T+vF9JhBLwFy8d0to0EEaghytW4er0yQlieB8UMblxQDRn0wUcAEMiBqS0
	 ZpmYqb84el2YCAaMKZpHeDTABtE23WT1zMxVMhWVVIe68LlOlZX3E3eSIVhCc3PuYl3EK
	 qiLy+5xzVmdzvkUu+K9zGaOfZaV+nNLBJScvv4/yKdk1XfCum0K5mK84iggxjAtP3qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xOKjsfu/OZJNc9ocH9B0lsaK4IavOfm7lpNtWe2dl9Q=;
	b=eZ8SaPwdkVpqdPC8YOoQ0O5AUV82kzUr9VsAtgt77FEmo8QOjJR/DO6zgy7hyt0e+VaB
	 WWUmsQxrxYR2n/IInaNbMWBgTZ4llx+SWmux15jV8fWNUvvZq9/aB3kxjQC55/4+0qeOy
	 8I+pS2rnSyE5DAR33jzTysiQUNDwrXZEXEd1ncS0gFC1CxisIta8P1kwEvr9m91Vyjs50
	 xNKQ6nVyPnn1h74bpoLa2M6quiV5yGJJF8ruGRrAx+K5gLXW3IS5ctTzIHVa70V5gtYhm
	 BzStToiNfoQ1JM+gIgRz3SHvQuGz1eXA5S0anahkqkxU8emViK+7ar+QIjEyPeUGr+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="y/oWQZCg";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07259606A326
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 16:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07259606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y/oWQZCg
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a357b1c649so740792f8f.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797350995; x=1797955795; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xOKjsfu/OZJNc9ocH9B0lsaK4IavOfm7lpNtWe2dl9Q=;
        b=y/oWQZCgDtGfNl3iMRWkWGb2ZmZf5RxFpNzb6ygf0d5o99KVtvdXU7RLrMgKvPsKGe
         gfCgg1I+bIVCzKebWCOHTP+EK8GvUtfFJe9+En2z4niqeQok4k0J/hVAms1kUj6aZDQs
         tZZtyY6CYsfuCSUOsu10k0hR99E3rFGGyJSLVCXpYl+SQmtuefVzkpNGh0Tu/SEkI48K
         HPQQSjaSm3RUzFKW6eKHpZ0wsM8y4m0dxu3ypxCkm+oGEVnD3/3dQx901hNpjy+tKdbE
         Sdkyxwz2Jun68f3h/5czb+kxfV137kjF23KeNW4RxvrWzk5EZg3k32nQ931LZuajTygT
         8xqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350995; x=1797955795;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xOKjsfu/OZJNc9ocH9B0lsaK4IavOfm7lpNtWe2dl9Q=;
        b=hLFid1OQaInzRUj8/8mcGUrQOnRqC6G6iHEA65y7MFprjN5lnV6ma/BH2t33lSxtiU
         0SzCLSog1QI2+/AWftUSmUaxurtUJGtzGAbEQkXjYmzoz2dk5HqRIQiCA2875zKbx11p
         fA1XY+CNRcrV+kYDYxnSqogRS1vY94Qf0I5YFo8rzDq/KTwK7/bjvRNP/PCOtNXtsLmg
         x+jKRmVWrlSKjunTYvANdNvVPYDDfG60MQWMJ+m311lGpK1M/kEr+x7j6RC4AyIHDD/d
         k75PBzuHA2cMyUDZEJpRFA1IPecZER+JtFKvXB1NBV0YF0X1QSgg7Bd45UGO9bw4xTRv
         Ju1A==
X-Forwarded-Encrypted: i=1; AL+hErGa9fT3lqSs81yXPtudqWK3kIe0v7vFETRudDTl/JHZsNeCqP+yXiDF0qO+MoYPfIcIa1UwIU5LO5US@vger.kernel.org
X-Gm-Message-State: AB4q+uHJ3Awg46meLlBQ/6CUQRTasb99+Pn0uCvBgMGyqADT5h9eGzyf
	YD9MC/3wKTdgP5EN6NXatXdwrznuYUZ5u3JEtWTrI6L0/B02DBaJ8u1Q
X-Gm-Gg: AZFdTZeyfIzkubLOLsmfwU4GkWhqpNvkoaVQVJtzRssL6Yv1kLb+tWV9+07Fnceew7q
	9ighfdLRd79O4ixP4tBjnhtDaCLwFK0L9JU03tKNHoNBaNqwYkJpwD4YppudxkPapL+i6XO0Enr
	gmqXsl3BaHpH16uf5TKpwtw1sT/OORLEL38E0rFI4d1EpkdhR+txLZB1bZNQDs531Yj4SXGjwBv
	K4tz0E80YU1MlxzuG5WF2L4aJysNS3FXBRhVimN4Jmz+bPXDRh9hS9qnRLVlly5Sz8T1P0QmHJ1
	D6nTHN5JK98203Xt43CWeYcFbS5IXmSainHKvn/p0GQtlypczEw9vg/+iQ53yCot0kWnOPmTlF5
	q7QtM6EOsSkhItQmW2hvAnhEyk7tSGRToEAu+PEMNuItHyzD6/jR+GUsfqbx/oO+P/VgYg+eVE9
	RexvUQanJiMHBwdmBESo4mOOwgUz+2sUxmk0NTzUXTos4wTh6OgzeQwWK5GFqVyv+IiwfmOGEX3
	O9KaHeyiG8rhiR5C/TDJfFG6epqTR2OtDESmiAUejmWNbuDIoufaIjjUnMfzZswrIpvT7a4998A
	KOZYTC6cC0r6YBjsbicDkzQVwKaeXaiSm+69TN/4eKlQ1qmie9v67seCj7ld9zEzPc10yObl2e/
	eZHWrbrk8jKSUkSROC/dQT9AHZ7CzlCrRYKGqojl6k38RhSvYc2xYvdIvTbgmIWf+Y6r3Bu4Zjq
	OnT+ORUBPIZ/G8iGKQ
X-Received: by 2002:a5d:6f15:0:b0:495:5c83:51b9 with SMTP id ffacd0b85a97d-4e925da2584mr5216404f8f.50.1797350995186;
        Tue, 15 Dec 2026 08:09:55 -0800 (PST)
Received: from navid-pc ([2a01:4b00:a856:6220::a10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9e96d4347sm1598211f8f.9.2026.12.15.08.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:09:54 -0800 (PST)
From: Navid Ghahremani <ghahramani.navid@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org,
	arnd@arndb.de,
	krzk@kernel.org,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 04/24] dt-bindings: clock: Add ZTE ZX279128S CRM clock bindings
Date: Tue, 15 Dec 2026 16:09:49 +0000
Message-ID: <20261215160949.2137542-1-ghahramani.navid@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215081450.828949-1-ghahramani.navid@gmail.com>
References: <20261014072109.1759502-1-ghahramani.navid@gmail.com> <P2sItgLkRqGZa4OOeZAnJw@gmail.com> <20261214074654.1277033-1-ghahramani.navid@gmail.com> <nSura5MsSLGCgD7f9h5mUA@gmail.com> <20261215081450.828949-1-ghahramani.navid@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Stefan,

One correction to my mail from this morning, and a heads-up about v3.

I wrote:
> The boot value of the word is 0x218, so timer2 starts with both clocks
> off.

That was wrong. 0x218 is what is left after Linux has switched off the
unused clocks. I have now read the words in U-Boot, and there timer2 has
0x21b, so it starts with both clocks on. It is the same for all the
other LSP devices that have both clock gates.

So clk_disable_unused() switches these clocks off on every boot, and
nothing guarantees that it does the work clock first. Today it does,
but only because of the order in which the clocks are registered.

For v3 I have a small patch for the shared code in drivers/clk/zte. It
adds a gate type for work clocks that names the register clock gate of
the same device. The register clock stays on while the work clock is
used, and when neither has a user any more, both bits are cleared in
one write. I tested it on timer2: turning off the register clock first,
which locked up the board before, worked 200 times in a row. Your
zx297520v3 tables do not use it and their gates behave as before.

As it is your code, please tell me if you would rather have this solved
in another way. And do you know if the zx297520v3 locks up too when bit
0 is cleared while bit 1 is set? If it is like the zx279128s, the router
freezes and you need to power cycle it to make it alive again.

I plan to send v3 when 7.5-rc1 is out.

Best regards,
Navid
