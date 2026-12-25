Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798174753;
	b=URQlldssrEWgxNQScCxV4ZLuhwqrbMwankcATFkp0Dzf8UTpzZHZK5PUViOVXfZrGgr7
	 Zy/z0p/Y98bRwVI/trDjk4mH1I3vrgEModym14kaw43n/jaZSi6arA4qzdbSD6c4kgae8
	 29G6gPTpr8Q+BPGXXJzKYFNejOrZqcrnrVu4fk8ywQeI7BNpJrWBQ7ra5VBQmy21sjkEZ
	 dgEQ5v91ivrgf65kitwvG/ZV9CintGtp4CUxSM/e1Mhktthd7yYaJ4/sfOa3BnHFMZ6iN
	 j9ANFTmlXl5I/GCne7Wp/D7ShzeeSUyJJrVcL0t627vvc2YJ3jazfE4t9EG0EvxarMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=5glhOqg6K2iB/O5o8VbYCLDVPRKUaVMJUwWHnfM/89A=;
	b=VpY6UuaO7vGa9JhjsuHWdMzNr0bDckmjMPOt6xw4Wykjd2FQRja0LTcYDpcQTqvvc4wd
	 UpeKdSr5H+1ZPRlQHTBYQL74yswI3RKU1U9736YFgf1qheUpFjNbfZnBzOIvKAESkN45v
	 9Ic1Q2oAoUpGH+BhqSorG1fjPkRGyeD4hJqaJSU7EiQLOn/Pv+G0DD+c45emd2b1+HFjG
	 3EhW3nbgGrKbbS1yYkCZ5aa+/20zGPWuAljISXVWez7POtx9QxfaqqGtEO2mmv8KUoyPQ
	 VG2Aao2auCqQRfpBcc+HQqiuHR9rg0gCzDU8zN+EA9Zv/fsMxPfbsXhkUoXDadquFYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=icLYb1Ce;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5CDE606A320
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 04:59:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5CDE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=icLYb1Ce
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b7839816d1so2789983c88.1
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 20:59:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798174752; x=1798779552; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5glhOqg6K2iB/O5o8VbYCLDVPRKUaVMJUwWHnfM/89A=;
        b=icLYb1Ce0lDJ123a2xXq0r8pK5hLnDuJBnnuEeRjIjtTI97UK5cTf2gsfBcrzfD6NQ
         9VkGhAq8jdQadfgwunnKMj1PjL/pZWHpjtWn/t18BnyPPM2p/x0C1a1MILt4u0lZfIQ6
         oz0uv+FgQVJkHSeW3AzXWyA8AaK05abCJiFciF7yqEJqw+ISGRDKsLDMm/Bx4aS36F93
         LnAB7VHaOvQE8Xfl6RjmcPTwxFrol6dSbe7Kjo8OjCElnkxVyNWnlQIuxsiHL7AOjXb5
         cQ+k2YL/w0P5FgxRIruJCTWRWsGk/jwVsrgtJDFCWsnYoPPx2FBhKDLVZUDQzuZ1bn/j
         QvZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798174752; x=1798779552;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5glhOqg6K2iB/O5o8VbYCLDVPRKUaVMJUwWHnfM/89A=;
        b=QYXe8d2pJCCpnwuD3cITEbXBklmxLy9HnjpsNJMNc6fdeGBX0mash5hHAL+ygeep7u
         CJqDeUqJQtD7WPx7nKHxrnPpbIKSZ9XPE+kjJTw++3xVl0LedZxPR3r63ztMWgFKvei6
         j0aKw281xAuqIbzFu1h2+d8nsF8wsitSVicL3Ht09/UJzzQb50KVcb2N4xvjB/6fHriK
         Un6QUOZJ0ZXCkzS8tKU2LxYO5fwcahykBuZCqy2W3YOfqoZcrlb+LdWdwMDEk2F5FU5T
         wi/JFEJ1ILJsR208g56tZfbBwlrCZiWs3gcIO1J9+o9XQWFzxEvvxA56eQ8dRhaSLD/W
         SqiQ==
X-Forwarded-Encrypted: i=1; AL+hErELGr8VwG31euBChG2dYXMWklRUG4MT9JPjieXJYTk86f6xLKY0hA6FmT/uyhVs6gm67fhHohe3apvg@vger.kernel.org
X-Gm-Message-State: AB4q+uG2MWMn1Zs3c4J9tACoVLnJguVizeV5VNb75Z//uvOfsyUVuh+b
	UZHkI5bo2C0uGwqXsh6yjDsE9CP9G7XzxkpM4dldCUfqrvrVQ9j3grm9
X-Gm-Gg: AZFdTZfcS9AVcfc6cABopLqgduVEEsEuJRhBwQL1Qt8u3J5BTOU8/h59VPZN0P1IkHS
	0k7QQve6T5Uhz+VrCiu9kjF9Fpm2F+R0ceRUkIuCC9/XMDBUDrQEXNvpFeMp0ZZGLyiUESXDvrQ
	o/zHa/i/G0mNaaCfSsvDxEZ3UsDJxB+InoUhcvFwVTKmDUVWQWyZYKV7ErHVOE6NoyCPdNSpFSI
	a4BOxTNXxwFpHxR+g5tjwup33WBSU1gDRQ3tVhVYDVlDx6flejBuyWI+27HwCaJOK7uTADLrjxv
	eRcQatjZYesoWBSNWI/hNFZ70uBaVHI22pvwOKv29KuHJ+6p2Kom6v5ipvlHz4B9VAI4Cku0wRQ
	SaQGFdI10T0gx/CVj9OSZ7Jv7NYYQgxuncc9QwVmKfwesrieVDdknl7kkZb3YLYzWR1tzVsDphb
	h1EgJYXwck+6iGdoUjKcjPRyQoCTDgSC8M4h9KlzjMCHEhkkG84DZOgA5uxCH/Atofv/JX8DNT0
	z8YMjcagcuD4KGuju3+Ooik9HF9gKWoq+ySxa7N0jzCs1AacmcDBxoEhDuzirPlr6xJNCMCjH1K
	IyAJyQIdoHvNEKXck3K+1aMD4LiRKuZ5wiGCl2OT0svKsF8=
X-Received: by 2002:a05:701a:6949:20b0:1b7:5dfe:be32 with SMTP id a92af1059eb24-1c9b76faceamr9956281c88.9.1798174751771;
        Thu, 24 Dec 2026 20:59:11 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm53458229c88.9.2026.12.24.20.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 20:59:11 -0800 (PST)
Date: Fri, 25 Dec 2026 12:58:48 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>
Cc: daniel.lezcano@kernel.org, rafael@kernel.org, rui.zhang@intel.com, 
	lukasz.luba@arm.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	dlan@kernel.org, troy.mitchell@linux.spacemit.com, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de, 
	me@ziyao.cc, linux.amoon@gmail.com, shuwei.wu@mailbox.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org, aurelien@aurel32.net, 
	srini@kernel.org
Subject: Re: [RFC PATCH 0/3] Add polling temperature monitoring for SpacemiT
 K3
Message-ID: <c2vjogifvaetctng2zdoshorvqha3gkcb6lydme32gm3xtnxxf@asnbtmien6kb>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <b34e7630-412b-4242-8f85-ca32b3074157@redhat.com>
 <bsbtm5afdsu7wkt2dfdqk5fzpftxb5e4wqiuy5q7k734vxrp24@dyqjwlpwjur3>
 <54541b31-6364-4b6c-9489-3f191196e1b6@redhat.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <54541b31-6364-4b6c-9489-3f191196e1b6@redhat.com>

Hi Iker,

On Fri, Dec 18, 2026 at 10:03:03AM +0100, Iker Pedrosa wrote:
> Hi Jiayu,
> 
> On 16/12/26 17:59, Jiayu Du wrote:
> > SpacemiT confirmed that setting CFG bit 25 enables auto-zero
> > calibration. With bit 26 clear, TSEN reports temperature. Setting
> > bit 26 selects an internal voltage for debugging.
> > 
> > On my COM260, bit 25 was already set and bit 26 was clear at probe.
> > For v1, I've set bit 25 and cleared bit 26 explicitly before enabling
> > TSEN. There's no need to toggle them afterwards.
> > 
> > Would you mind repeating the load test when I post v1?
> 
> Happy to repeat the load test on the Pico-ITX once v1 is posted.
> 
> One question for v1 or for the SpacemiT thread: does auto-zero need a
> settling time after being enabled before the first DATA read is valid?
> Is the 1-2 ms channel-settle window enough to cover a full
> calibration cycle?

I heard back from SpacemiT. The temperature reading is updated
approximately every 100 us in the worst case. After switching
channels, a delay of at least 100 us is required, regardless of
whether auto-zero is enabled. They recommend keeping the 1 ms delay
to account for parasitic effects on the chip.

They also confirmed that disabling auto-zero can introduce a
temperature error of 3-5 degrees Celsius.

I'll keep auto-zero enabled and retain the existing 1-2 ms delay
in get_temp() for v1.

Best regards,
Jiayu Du

