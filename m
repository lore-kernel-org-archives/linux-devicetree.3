Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798614077;
	b=EfhDL6+mDt0kVvrE/8U2j+Ddgb1nUObGZcDC6BMKgtrTu3XeR6gHrvBZv6wn+BZdQBJo
	 mpSuna3dlHpUv7kj+ICfkJr2VdiTQP2V5hobeh9FthWM/HmLPJp3GtN5Tgu0KY0wlVY4Y
	 qooSififQ/cRS1BWNbDOqA6nv6lpYkXp55/kT9tgLj+PsN3iTway10Czf9Rzo4tWDB1d5
	 NndrVoK4KWZHsnip8ae/SaBsE1RiONf1qW0LaYVR2vXmwf+dfskq684tX5Qa8Bx4RW7q1
	 2CDhJ1n4D7/hAEYzpWWitthT2mpPT7JisJqkm5TZ/yuaOnpsu5w9dxCFUkHSddYN9gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798614077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zPPSq6TztMTzmxCxn4eKTxy9Xs4t7QfMtbTWWTMOG5Y=;
	b=iK7e/zqc1miYkVjMboR83wzK+GwxCdV3nNvsGxynN2NQgH42xPP9cFeyZynndWs4LGc+
	 SHm9bbl4SM2V1bdH83aCwhj6ly2ehLJ7N76y9rTFqdwIXOi4x2fJytOZ99m5VZGYSR7CH
	 KrnqeN0MKiiDTQSUmvc2TR4Dq39UWBLfl7QGHFtu8CljUHxlpPtlcyBR0H4Y6ZWKCZPWh
	 VsGWY8ZYP/0xc7yQyeasnEMkWd4OP0xXQQAPkCZcmKmOVtJ1adzWdQTYtRFmei4XzMzgK
	 A4Ean41cuHtz1hzoV1zEvqzQhexKudDQg5GC6hz+4Cc6trot1bOvQ/5qwXCGsBI2vfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=N509XDbG;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BBA9606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 07:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BBA9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=N509XDbG
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bc6a363646so1502223a91.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 23:01:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798614076; x=1799218876; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zPPSq6TztMTzmxCxn4eKTxy9Xs4t7QfMtbTWWTMOG5Y=;
        b=N509XDbGPlBR7cZ1nM8o9eSfsuW9ylkJXO68Z1FO+jQFExJqIojs6vpXyNZMTo7y32
         J8Ja5p6umm54lQWWScMFfXjlTVZYxOtSc5kbRhrKjB6ncta8ycNnygzz7nUm7Ia1LZ7A
         aM4uS/0PHwfHRjGc84se2idrsT6Z0yWHo3xyG1xSzEb2Wl1FUZr8J3y8Lk5lNHdt/X30
         FiP+31SVNbu0NPE5JW+8JhoMJUNBz4sOoasKczOvgigYbY2965ADtLI8xjZIrJQIOJ9G
         14o1j5x2f1IwSaHT4dKfAq/zc4hgYO0UPsHqpy/XQQBf6srZl753/a4c8D6NElUnmJEv
         nlHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798614076; x=1799218876;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zPPSq6TztMTzmxCxn4eKTxy9Xs4t7QfMtbTWWTMOG5Y=;
        b=NyDOBY/nOoJ9s0DEmXaCAFeS3SXqzMWecTa20IoCcAD1MBgE2jDfcN0T4uxS9FewGC
         Xi1Mn0rj7nu7+T2l76eQrJaqw/2IFyqxQBdN6xLpVTmBGDAP5en42fhIbOrsC7ML2fVT
         p8RvtEbQfv1je/Wtv6/iN3tTzAsuVk4caRdTYDWche5x6bX4RJqy0Byh24bh62+T1vqJ
         XvUdwpDgA/oDWH1Bx+UunCi1M4UHzZFetY52OIEYncaAzmSbBhM8cqdvCzgjHdpnbfmV
         VEBRgGvNyZun3vaLC4dXx0MSfkECDzVTole3uR2cDfLguj/H+hMnGxs4ZuA2oxBOARck
         MgqA==
X-Forwarded-Encrypted: i=1; AL+hErHjcB6uezZUHDrrPAY7hAz1McuBCb2GziajeY/fklzwltU4XKKODgO0iMF1sSHqFzYBKUNbqXh7M4V7@vger.kernel.org
X-Gm-Message-State: AB4q+uEOhyHv9lTLlrf40Wm0naJmeNQ7lS/i/gMtMmA21bkHluTsnTHA
	+keYNXd3SMGGRHahZJawVEuT1xYaB63VsLISRzMMN3aey0Rq88vToz5uxHoWHM4LSUI=
X-Gm-Gg: AZFdTZftQrXblEg+1AtpySzIpEON0Q0pKOt/0D6vtiuzgwzH197IrQXrtx4BrKLvEtj
	sne+e7s5i1RSMFG8ye9TG0YOW2C5AFhstA+HPMy+xMHD2z+99I/ZGC877XIE64TTa9NoOSFwDJq
	wQHrpwBqnW78VhJ5AtNOrfVShTmJK7+oYRoNRD/7PHSIc4Vq+swIAMiul9OpspHCSwr6u+wDtZm
	DDeUqMENN6LwCwNHnRCa9UzKrAM+2qzMAwQRGyPfpx3BXrwLEKmc2pc9UQ9uB9+7wRMM2AP9Ptu
	y5fNpFObyVoA6QAQKacGqidwDGRgaiephJTIkhXz21da4Tr1cMBWGVj4LXNA/NM+ZRXCtoO/+XM
	PUbIph7BtMUbPi2lol+qwpXKydq21ysYb96IdSBIIZirUTGvz6VyVN2B8LOuQ8lsky87yKVDuGx
	BCZyaNPo6YKTNupTH6fHQrl/O0vc9wgPxP+n9SMfEKocMXMFFjoZijuLKJNsSE20HdwFGd4OKGk
	UXYeQQrH9O97na7K8p4O441LlJaCiEmhYQmio4NBzRGZk9mVfB8G7kGj2IZN1+CYPGeeUewhkx3
	NPsNziSeGMRTdWuIGXbZVVB6lcSqXAYNtnLkiU3GdMGpmILkE2Md0w/OY2KVKR4FHzPOrQ==
X-Received: by 2002:a17:90b:1b02:b0:3ac:a521:95e with SMTP id 98e67ed59e1d1-3bbbb7c3b32mr20871525a91.47.1798614076327;
        Tue, 29 Dec 2026 23:01:16 -0800 (PST)
Received: from plin-1878 ([136.226.240.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc453f585dsm25843384a91.7.2026.12.29.23.01.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 23:01:15 -0800 (PST)
Date: Wed, 30 Dec 2026 15:01:09 +0800
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: Conor Dooley <conor@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	pjw@kernel.org, samuel.holland@sifive.com, palmer@dabbelt.com,
	aou@eecs.berkeley.edu, alex@ghiti.fr, jim.shu@sifive.com,
	zong.li@sifive.com, greentime.hu@sifive.com,
	robin.randhawa@sifive.com, raymond.mao@riscstar.com,
	anup@brainfault.org
Subject: Re: [PATCH] dt-bindings: access-controllers: Add SiFive WorldGuard
 Checker
Message-ID: <azSsNbJNmT/1pWiF@plin-1878>
References: <20261209104031.190581-1-peter.lin@sifive.com>
 <20261221-inescapable-bipedal-boar-af7c92@quoll>
 <20261221-surreal-rewash-154b2d5272ba@spud>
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
In-Reply-To: <20261221-surreal-rewash-154b2d5272ba@spud>

Hi Conor,

On Mon, Dec 21, 2026 at 07:12:43PM +0000, Conor Dooley wrote:
> On Mon, Dec 21, 2026 at 11:37:23AM +0100, Krzysztof Kozlowski wrote:
> > On Wed, Dec 09, 2026 at 06:40:31PM +0800, Yu-Chien Peter Lin wrote:
> > > Add binding for the SiFive wgChecker, a programmable access controller
> > > integrated in the interconnect fabric of RISC-V Worlds-capable SoCs.
> > > 
> > > At this initial stage, the binding is designed for M-mode firmware
> > > to configure wgChecker partitions during platform initialization.
> > > Linux typically runs as an untrusted World and does not require a
> > > wgChecker driver; instead, it operates within the constraints enforced
> > > by firmware-configured partitions.
> > > 
> > > wgChecker acts as an access-controllers provider, with consumers
> > > (protected devices) referencing it via the standard access-controllers
> > > phandle to declare their access requirements.
> > > 
> > > Link: https://github.com/riscvarchive/security/blob/main/papers/worldguard%20proposal.pdf
> > > Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
> > > ---
> > > Note: This patch is split from the RISC-V Worlds and SiFive WorldGuard DT
> > > bindings series v3 [1]. It is submitted separately so that the pending
> > > RV-Worlds ISA DT bindings do not block the review and integration of this
> > > SiFive wgChecker binding.
> > 
> > Also, you did not respond to existing feedback, so anyway dropping from
> > DT patchwork.
> 
> Some of my feedback from the original iteration about duplication of the
> reg property has not been implemented. Dunno if that's specifically what
> you're talking about, but figured it was worth calling out.

Thanks for calling that out. To your earlier feedback [1]:

1. sifive,wg-region is not a 1:1 copy of a consumer's reg. It covers
   sub-ranges (e.g., DRAM splits for static TEEs or APLIC root/child
   domains) as well as multiple adjacent MMIO peripherals. Following [1],
   it stays in 4-cell sifive,wg-region instead of partition reg.

2. Updating my earlier reply to [1]: wgChecker is meant to be programmed
   once at boot-time and locked until reset, so runtime reconfiguration
   via S-mode ecalls is not a goal. In v2, #access-controller-cells
   becomes 0 (consumers just reference <&wgc>), and #address-cells,
   #size-cells, and partition reg are replaced with named child nodes
   (^partition-[a-z0-9-]+$).

[1] https://lore.kernel.org/all/20260728-sash-reenter-a46eb414288d@spud/

Regards,
Peter Lin

> 
> Cheers,
> COnor.


