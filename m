Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322496;
	b=wZ5yE0YBKuzG6t01IWh0IoGupY9zeQDCSwa7lb8BhuXz9u7UE/TILkfdVXIyLIMmPoDl
	 u0wwkij5tylhjqZ6sc/UX6Qpv1GF8RxbNfFvgNGMRkEoFl6ykPxHcfmb3xkd9OdI6y3jB
	 q2b5ybMa3xw9rKDMoJtsai50JPLWhU3KjoafXEGgZuT/+VgVIOY/kPdWADQri0JqpEhJ1
	 LFEn61QapTSgC3gVeE7K+GIqM7YXyjY0wtKt7zXCJJZDrjCVipzJlufo4Cic4X7/ne8d5
	 06BsRHV6/p8lBRpG3X+CUN8oWo4SNTX+TtHiJaSjuZZHtK9z2F7qlLRBJAGF8FRjNpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NJCmYyCFYf1XQptj6Q1Sqjz5RX/2WyDA5Tb+Lt/UYWo=;
	b=TFvWPVxca6AMRoNudmne8fiP38sySecT5MjhqK003qvxnIwvNR4t99RlBVzStQCerw1c
	 AR+05W/o4vgUTYZzL8gZsycPoaXWAJrIQZrQP8hBcKBaB0xmeqHRccBjVXE9LqNFVD2lB
	 JTL5HEPzG2iWhkVKVVdaxsSg4fMGyXA+qQ9wB/g3MKLOC5lUAwRK9t3b74aKldlYC4Zxe
	 YifIpEkEIFOJV9uXUiZ0gcuqgEDtgHoqh9M1OTSXCrIZkK5Cz3F4kPepfBsCyLkQx4jX1
	 +ksVeSY7ssQ/f4CBcFG3DOXbuHPsA21Z2c8XeHo1HZHh0h90hbZeViZxrnmc1y24SMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YnWh/2cv";
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5462E606A322
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5462E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YnWh/2cv
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6c413d329b5so535261a12.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 00:14:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322495; x=1797927295; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NJCmYyCFYf1XQptj6Q1Sqjz5RX/2WyDA5Tb+Lt/UYWo=;
        b=YnWh/2cv0USewe4o8WntsBQKMeozO0rXGc5g5Q5jOGWKPZ8lQ3Pm4Y41dCydxPV8Ep
         wV97YGLvxtpjr9Dj2UeTpSOS0WrtA++DNUTBmwL6OyccKhv6P2MI4AXURt9M7AI4VyH8
         cFyQTpu8I7ev1Y2JewBce4aJMrLfATRG8DQwgTX3ZATBYIDMbpl9f694njWL5im3OO5D
         jGsdmrqUTKOuG7uW7AHeNP/hubboKj+fRMeMnlKWnQlf4Ra/i8Dnp+CP/+5U7Pp+pV9t
         xQUNYYltJeFlnQmYkEefoiLe2gb+6gRkqTghldzEsQkhODMsDKmPAST21Aruxg1cuphO
         FNQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322495; x=1797927295;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NJCmYyCFYf1XQptj6Q1Sqjz5RX/2WyDA5Tb+Lt/UYWo=;
        b=ibcx8wtm1jAljMQty9oNl8zAZmDPtPgX+E0yohovTbb3deT1pgji/aCBm/fYg4TLJZ
         /4PcqrMxNJe2y8qpsgc2Zi2dS5rb6Ita1Rb99PAjkiNhhamE2kyGYQhFXRlYiK/DRLZN
         CGsulkiGec4YHF6h2R39Xlc/1s3Ae87ZlrIMampLfEEDxQkKna7i30O0EDIk+IA5ZzdF
         FQxSkKAqO2wjzd2EbigT1CNM8k9Ty+ydKPAbaEJg4yeAiBWI9zYvooFfgn9q1kr0C30x
         jM3bPC7xkUhIy8MIHhCskkKV8b9aSkSdlIZNR4oDmF5Ea47+Pvf1fEPZZG+8jaRgrWOW
         DtTQ==
X-Forwarded-Encrypted: i=1; AL+hErFCTugh6gcQtvEK+Q2J0MRhV8kPweVgP3zgZz0P49SJX5hKDmjqRp4PCzc834e8E847eh/OT2RlAeTf@vger.kernel.org
X-Gm-Message-State: AB4q+uGjl/Ai7114m3ipn9KqJP1HVjci0BwVLrjk67abuFG52b03oihG
	00J22kmz+WJ7CtUWpIEfiuebtqLvhir5pnwWHyTXHv7lIF/Ytv39L3qp
X-Gm-Gg: AZFdTZdfrVyTf8Dgy6udcfcM3TmKgwr9drd/Lc5T+e+I4+WcbtszyvPp0QdtzG4Duqi
	/VX5F9ohW0eIRJ1dKaPRhM5NkrrtA5BVZxWO7FJtsSLlz+wNUZEXJ260Mnx0V7GfyrNUAxY8Mfw
	Jd4S2vhGdiLS9UelylrrEIuYS5H7dx5L2qv+rnphRCZaKhX10FvVBNM3hq9p/b7/zmxC53OkyXQ
	v5OrnoZGfVAh1vLQq0j6R4I3gu7yVUoPSGuGDuuaZZsxHRwbddA+/KAp9218ld5FRIhqkvT5MRl
	ZPAjxABuDOQBJr622EI3WxrRas8aynHHihfwM0AxCyTQoj5cG9Wq3XxvSJOTR8UmUFUiuel5sfy
	DYVki9grOV9yh5EASvaWXeTmVpdDO9QUYuneF1RPO0b9pl4W2sgojup7Kpyhh8jatC66uruaMld
	FkPLlCwi+t4VHdbI4tk+teoZyOUCFFRxzXhzsNH6wM1YxtFLt74kkibT72ZaxL5uLla1oBR5zpl
	d241JJWJ9beJgAy2cCobkk4G8fEy6A/QSMtT93H93Cgkx4sh7/oPqPu5/TYGpet/9DSeCjSce9Q
	adbZb+2DgUy305OYXliQzGd8qt+UOzarcdlKDRw1V99gTTCZCaSGm7+ewdU7isTPl1u9G2tnP5F
	hQO7GcN5Mf1qjjC3hng5Vs469Ekr1DqOp7YMqdRpwq85KhlulZBW00mMdI7ljYiLpdYgoTmYLZq
	OpHN7AeklLnGoQyovz
X-Received: by 2002:a05:6402:ce49:20b0:6c7:18ee:18ad with SMTP id 4fb4d7f45d1cf-6c7fa4b858cmr480843a12.25.1797322494481;
        Tue, 15 Dec 2026 00:14:54 -0800 (PST)
Received: from navid-pc ([2a01:4b00:a856:6220::a10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f29592asm2720951f8f.52.2026.12.15.00.14.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:14:54 -0800 (PST)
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
Date: Tue, 15 Dec 2026 08:14:50 +0000
Message-ID: <20261215081450.828949-1-ghahramani.navid@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <nSura5MsSLGCgD7f9h5mUA@gmail.com>
References: <20261014072109.1759502-1-ghahramani.navid@gmail.com> <P2sItgLkRqGZa4OOeZAnJw@gmail.com> <20261214074654.1277033-1-ghahramani.navid@gmail.com> <nSura5MsSLGCgD7f9h5mUA@gmail.com>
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

I repeated the timer2 tests today with the same v7.4-rc1 console-only
RAM image and added bit 0.

Stefan Dösinger wrote:
> For clarity: What happens when you set bit 3 again? Does it stay at
> 0/0xffffffff, or does it show the 0x22 and 0x12345678 values again?

It stays at the cleared values. After bit 3 was set again, control
read 0 and load 0xffffffff. While bit 3 was low, all timer2 registers
read 0 and a write to load was dropped.

> I guess you mean when you set bit 4 it started counting down from
> 0xffffffff? Rather than revert to the pre-reset value?

Yes. While bit 4 was low the counter read 0xffffffff. About 16 ms
after bit 4 was set again it read 0xfff9f9da and kept counting down at
25 MHz. The last sample before the reset was 0xfe71d3d8, so it did not
go back to that value. Control, load and enable kept their values.

> What does bit 0 do?

It looks like the register clock. With bits 0 and 1 low, the timer2
registers read 0 and a write to load was dropped. After bit 0 was set
again, control and load still had their values from before (0x22 and
0x12345678), so bit 0 does not reset anything. With bit 1 low and bit
0 set, the registers can be read but the counter stops. The boot value
of the word is 0x218, so timer2 starts with both clocks off.

One warning. Clearing bit 0 while bit 1 was still set locked up the
board, twice: once with the timer running and once with it stopped.
The console on the same LSP bus stopped too, and only a power cycle
helped. Clearing bit 1 first and then bit 0 was fine. I do not know if
the zx297520v3 does the same, but a driver that can turn off the
register clock while the work clock is still on could run into it.

> In my reset bindings and driver I expose only one reset. The driver
> then clears / sets both bits when that reset is asserted / deasserted.

That makes sense to me, and it keeps the bindings in line with yours.
I will do the same for the zx279128s LSP blocks: one reset per device,
and the driver sets and clears both bits.

Best regards,
Navid
