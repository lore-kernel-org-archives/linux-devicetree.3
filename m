Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647355;
	b=Yt3BkKjOIsVYo9k94IqjKKn8im2H2ZOfyR+nYz1ELmMVqTlqy/KpBQPixvI9s/UQGELH
	 uG0rSSiREobKyeNCqpU8pYHIjzVKXl5IuUfy8CMayf52a7z6ygCeajGbJ4l9eAS6X0haQ
	 2a80VsbdnAyCL6ZgquE/KlVvTksvZFWs1XOYHSx1qNVbxoISqBBjWtsTOHQOfejzizNi8
	 OeDkuD4HhQf+Gbh07L4nTw1ySFI6b+7G6DEucRy+5LahhTD0/t6+fZuG3j61APsm/VGWx
	 v13sLlYarxgeXRV0q3CgMIdl/MiB2pBxhz/IfgAX/aDvQZE918MqFUNwYaK9gBIDEQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hMZxT6Lt5wQSWUe5zb7zxtfyYQATmj2CiZAyY5l0qQM=;
	b=sXyHyr1bB9WJOAoQd2SgsTdAf/kgNXlITil+pz9aLvyHhFpqMbrTMNyA6XcVUNFQ2nmx
	 rofkg5nEGOWjdKd0sUv1daFbBs3GIvDUmYdit+cN5Zg3r6E1ImktKS2A3FjWi5eiF3KcI
	 q8ckVsTxEIYAgwDodOth4I1uGL8LQ4pdb6V24MiOGMkBeAv88aZwWXjJCKuoZcCI7cp+J
	 cN52Ln8IjBdWBD5SNPYGlHcR1tw5R18clOF/KZ39XHU1VCb8R18yNeLnlCdVkxWePYTNL
	 I1FprRAQtJabUUhTKpp7ZE38r0cTrfhkqintOxG7a5Np2NKMmJZ/XsGDoRI6OSbiJmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p+hzj1h+;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84902606A324
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 12:42:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84902606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p+hzj1h+
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c553eed3da8so193799366b.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 04:42:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796647354; x=1797252154; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hMZxT6Lt5wQSWUe5zb7zxtfyYQATmj2CiZAyY5l0qQM=;
        b=p+hzj1h+1Z8G/IoXWxspMJUU2W/4qN85CPN8FlLv9LreQ27sLr459bIfikzNi5q0Fk
         HhLoRyO23cIBgRF+xrgJcl/2JbKmCIEuU3aOhKpy1xpb2ul3J4MYzAO9JhhNpsx0dJ6J
         i4KvaarOA8G14m6W0OC9yXeqW0xEe+3wwkCRSkHXU33r683O8ZYXS6uxePnLToefr8Sl
         atlJajVeaNoyczlK1b5iM+f8j5gi84d2qjsCSUboyz+/Y8l8EDlAsUiExhVglZLC+SBT
         pJoeWghlrDNZIQGzoF/ahT/dxAEDx0mR+33uVG0JAMEVYXTFyIjwrVpWvLMjrtuaNDJQ
         BiWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647354; x=1797252154;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hMZxT6Lt5wQSWUe5zb7zxtfyYQATmj2CiZAyY5l0qQM=;
        b=G2SN0tDFd4lzrSkZz64+cHbsS4btZCbnI1IhnnFVacDowSTJknN8zzwS6969Tnqm5m
         Y55M/hwr8ZzwNz0BBSf0wH7QnOYezBIJ+5meSbR/ddSGwH1NdDzP1XEsUnxv//NWlg0N
         rg49BMsO6QJ8Gu7+mjGoDNblMeiZZUiEy8Rj2A6c8B+vz6rHPWRwWXSohZFee5ZZY8Oi
         tfdXYnAE3K3wrYHbK+nVN5SIpJxdh8McKojAqG8cPJjitvEzrG6K6bgYAoBZF7od+BVE
         QVSELnNBuZELbE1p6xtzD/NvjKi8tW8FdVaT6dgDMz1ChFTZTmK+HtFBt1HzFf+dS23F
         xl+A==
X-Forwarded-Encrypted: i=1; AL+hErESuvzzeYIweypC4c/G54Abn+AKls7kNpkM9p3FXOvuwbHFMNMOOGDzWSQBSRW4ckoe9HbxmF6Iqp2x@vger.kernel.org
X-Gm-Message-State: APuU4Z/Nzy84z/2P4PoCf3hWT3MBjEr60ynT77r6lsNcnLGhkeY3iWG7
	oXyUtoWRQVIY2ehZMFFrhz7HSHXcAK0gqprcNE3wEcq3L7GbSYSLQbc9
X-Gm-Gg: AZFdTZcuSF5MHVGabKMhW42xLiDKOyuxTxJ02Ejp3vIBwb2WT3VZ2vnwLhs2Tu/0/Bs
	6WvYpk0ngpSiPEnh/GBc2r+sVYUQnhSlzuP68sJ1nDs6eqbKeigAKMjrw0FYuNKpAklv8OoMPwJ
	y/KIK796tkGnIdKUsrbwCv3HRUQ7qvhYO8EeEP7bCvQx9tVLj/TdNDiejYhRq3ba+5/rsb9E/y6
	nYKNoBZisMrxdvex+PNLfJYTlMvgtficGII8aM2k8/iXr42naDXb+nAT6fE9FcJyCmdRJBukmCv
	7LDcpGAeFNN2f9Zjpyp0bjjvUJ68U+hR/pV1SFtwAIKcciez0xF+HK+C6oqBR7X+8aLnq69Gth5
	BJb8vrN/l+XtU91ZICFpWiYNc6iqq9QIjj6wOQSSSdBS/uilQ7VoBBWMWY3Llku6ftoh4aDRU9W
	JeJj5P6hyQvsioBUUuPacA6YWUTXP1UzK86+hioqPBVVKGc9VNhqdFCPqaXHv4wGL6VDwMoX60o
	lGHj4P6fzqhkFurkELOPNRclWJcX6FcQ6NNu6GKVOXCPNY5O/JPBKuAfwI1NtiXeFbKY8IXKuIj
	k7b5VYYSC6WX0c+6aWX7V0WFJje8TiiXWDTStwM9jS/l8103by63+kQV8oqiOlv1
X-Received: by 2002:a17:906:595a:b0:c54:c9de:953c with SMTP id a640c23a62f3a-c54c9dea567mr275364666b.24.1796647353706;
        Mon, 07 Dec 2026 04:42:33 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3fbc2asm424992266b.46.2026.12.07.04.42.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:42:33 -0800 (PST)
Date: Mon, 7 Dec 2026 12:42:31 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Janani Sunil
 <janani.sunil@analog.com>, Marcelo Schmitt <marcelo.schmitt@analog.com>,
 Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Michael Hennerich
 <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Ana-Maria Cusco <ana-maria.cusco@analog.com>, Conor Dooley
 <conor.dooley@microchip.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux@analog.com, devicetree@vger.kernel.org,
 Janani Sunil <jananisunil.dev@gmail.com>
Subject: Re: [PATCH 07/18] iio: adc: ad4170-4: Fix overflow in sample rate
 fractional part
Message-ID: <20261207124231.7ba72193@pumpkin>
In-Reply-To: <axZ_tQ6rH7UtdRm8@ashevche-desk.local>
References: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
	<20261203-ad419x-release-v1-7-18578ab50524@analog.com>
	<axGjK6SiqLf3lzKd@ashevche-desk.local>
	<20261206201358.57b7a7c2@jic23-hlaptop>
	<axZ_tQ6rH7UtdRm8@ashevche-desk.local>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 7 Dec 2026 11:43:17 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Sun, Dec 06, 2026 at 08:13:58PM +0000, Jonathan Cameron wrote:
> > On Thu, 3 Dec 2026 19:13:15 +0200
> > Andy Shevchenko <andriy.shevchenko@intel.com> wrote:  
> > > On Thu, Dec 03, 2026 at 04:19:47PM +0100, Janani Sunil wrote:  
> 
> ...
> 
> > > >  		tmp0 = div_u64_rem(st->mclk_hz, 32 * ad4170_sinc3_filt_fs_tbl[i],
> > > >  				   &tmp1);
> > > > -		tmp1 = mult_frac(tmp1, MICRO, 32 * ad4170_sinc3_filt_fs_tbl[i]);
> > > > +		tmp1 = div_u64((u64)tmp1 * MICRO,
> > > > +			       32 * ad4170_sinc3_filt_fs_tbl[i]);    
> > > 
> > > A single line is okay in this case.
> > > 
> > > 		tmp1 = div_u64((u64)tmp1 * MICRO, 32 * ad4170_sinc3_filt_fs_tbl[i]);  
> > 
> > Sashiko calls out some issues with the patch description.
> > 
> > I also wonder if we can tweak mult_frac() to deal with 64 bit division?
> > Would be some fun __builtin_choose_expr stuff.
> > 
> > Not sure we need all the options, but some lazy LLM usage later
> > (this was more or less what I was thinking it might look like!)
> > 
> > /* n / d, using math64 helpers only when operands are wider than a long. */
> > #define __div_auto(n, d)						\
> > 	__builtin_choose_expr(						\
> > 		sizeof(n) <= sizeof(long) && sizeof(d) <= sizeof(long),	\
> > 		(n) / (d),						\
> > 	__builtin_choose_expr(is_signed_type(typeof(n)),		\
> > 		__builtin_choose_expr(sizeof(d) <= sizeof(u32),		\
> > 			div_s64((n), (d)),				\
> > 			div64_s64((n), (d))),				\
> > 		__builtin_choose_expr(sizeof(d) <= sizeof(u32),		\
> > 			div_u64((n), (d)),				\
> > 			div64_u64((n), (d)))))
> > 
> > /*
> >  * mult_frac(x, n, d) - compute x * n / d without overflowing x * n,
> >  * safe for 64-bit operands (including a u64 divisor) on 32-bit arches.
> >  * Requires (d - 1) * n to fit in the type of x * n.
> >  */
> > #define mult_frac(x, n, d)						\
> > ({									\
> > 	typeof(x) __mf_x = (x);						\
> > 	typeof(n) __mf_n = (n);						\
> > 	typeof(d) __mf_d = (d);						\
> > 									\
> > 	typeof(__mf_x) __mf_q = __div_auto(__mf_x, __mf_d);		\
> > 	typeof(__mf_x) __mf_r = __mf_x - __mf_q * __mf_d;		\
> > 	__mf_q * __mf_n + __div_auto(__mf_r * __mf_n, __mf_d);		\
> > })  
> 
> We need David to take a look...

A quick look before lunch...
There isn't (usually) a big advantage in using __builtin_choose_expr().
The code for ?: is pretty much the same unless you need the type of
the result to differ.
That then lets you use statically_true() and check the compiler-known
ranges for the value rather then the limit for the type.

If you are calculating a 'sample rate' can the values ever be negative?

If not there is already a function that does 'a * b / c' for u64 types
with a u64 result (allowing for a 128bit product).
(Something like mul_u64_u64_div_u64())
It doesn't come with a compile-time check for small values.
But there are run-time checks.
OTOH I didn't check whether it's division code is actually better
then the u64/u64 code on 32bit archs that don't have a 64/32 divide.

David


