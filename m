Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938310;
	b=00jdCcsijaIwh82EXrbl4WTlB6N2YXQthKVQcEp9e2bCu0oBVC8azB+DwcNsNlFe9EVx
	 CXoAS3qg2wAwfDoX2H443SgptJvEyGf63T3v/t+34rzQpKRUt1AH0wWU3zK9rcF6xie4C
	 o1gJyAMe9Gsu5taT/iAnlQ4773GvT6zUXQUt+Efy2LS/27L8rLYYK8HgpNDgKEIojDoMQ
	 kL9oYfjkJ1/bitx37bH7NkEbeJA4dQa9t6laLrDLud3MeWH06kL79LTLGR7rrCrxLWjks
	 qKhwhOQ9GvTbb99UKpFrjlVwxkCbF+z8vO+FBNhHL9i4j00wqfIRzPYboAnXJdGxT9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+TmENWqo3tVSVLJMG4Rfieo08GMAVSk/jOVjqupyrFA=;
	b=Frv8PlNR+eXxfsb2m6W6VmM709x2ECsHbdcK8U3075oZCOoRtE7P+5XJCNu7jsl7QkTO
	 PjAeVNLRZ3rLE8Gor10dkTtKSBF6CTgCk+kIZ0LQ6877o4eIN1ZG/O9YtK+mkcml8gjX5
	 J044rPxoy8fuxwa0ywJpt4xE0otAzWx0Bwzp1qQqX5BtWJnrRIhuAMtd/xZ3nih1J7pHw
	 H1VeoKN4XE/c0JRJvMn/2ndaf78GX7ZRYumNkZNuqrvTwTQcYnxeHkB1GDrwoM954logb
	 Tc6eOk7K2v85IJ5SIv4yCCTNvMP0LpjfvI/1sZnXAMpAOFYUUrZe23CfX40u5oZ54oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="MTrwl/mb";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12222606A69E
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 21:31:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12222606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MTrwl/mb
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso405535e9.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:31:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796938308; x=1797543108; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+TmENWqo3tVSVLJMG4Rfieo08GMAVSk/jOVjqupyrFA=;
        b=MTrwl/mbjjP/bjkNHySBNtAAbnPZORvMg3QKlkCq6MZAPF6gmOzZk4ut5rMzVF9MzK
         lixXdlD7Z6OdOuoWzlROdzK5MJVwjkvS25r5cTkn/16YfhRLHq2z31TICFQcsvYx65sR
         EZl60+KZeE7CsdCDR7OIBD541UKO8ZbqUyRILsHJsaI8hjcg0r0Ek5QHJf7BLt8UhHNa
         f/RSg06BcTP0X/TyLwup6VEc4wBiRRwM5qAv/uHuu/CPSx/xW5zsXIJB1D0UA9hBjM0S
         f9wXRNrAdcqmt85bNkCKU9Bu7ebygUIQYStaBNjPyFednIBdvyJnS3BYzSYshYsGDUrp
         CSyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938308; x=1797543108;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+TmENWqo3tVSVLJMG4Rfieo08GMAVSk/jOVjqupyrFA=;
        b=ApwEz19XS4I5fWxxRz1HaJyX5zTCjSCMN8fgGLZutTnwfpFC0vrSCe7qEmM6apq2Au
         ffoXc+OrJwt7zvK6vwyD+4FgoSNJv8+1kOP7xENcyzt8B0ruDOqbDTmrpdWMRVwZdv6H
         +JqMuLN1gLOLSGr70HPySwDJJyBvagkKE0F4BQPW1X4w8ain+esR+pJGUTrHvN8ib6TM
         53tPqLGZpXrFpK9HujRc4Z3HBQv8vycqA7ZjTgGakk/lmauRH5WU3r4/JDpFCHJlFr33
         0cpauoSGbhIUyWMd38k+37dtO6xzezEeorljgf1vM9eAlddiGyLBQYxhXc0cfeYwPs8r
         twGA==
X-Forwarded-Encrypted: i=1; AL+hErFSS/If6v1gZ7PaXkTleNx5cEZ+dIW8+qKnWn3nC0zU39q+8CFeiwR36Kxiv+Zg7N2r4uVDFVhr42aL@vger.kernel.org
X-Gm-Message-State: APuU4Z/6n+hsDkaiSxqe3dD05Jqns+khNm9AgT/7gADtfxYfUyvVDgG+
	PQeWM8zDE3hdqLoaT8HWMl4uVz+VHbBQn8cGqZaoV1epF9/MY+1i/navWLqWeSo/Xso=
X-Gm-Gg: AZFdTZe/5SKDvDmdwawDc5dvVm02GawK+knCAQz320Px8kVAiTvH6z4dNOzhNhfePKg
	FkHEiYknM9PQurXkus56y3pxHdUHj84m9SmUCFHA6Q9+zfKhktHP60mq3Fuiu53qNSsE99lN9Ns
	1CTFHGzrJuSm1GvadoX13m0afdBoFoA78jWjnB/JG7CcCjEZ+phmhg8T9xp8wxD7zWL8peBRDlJ
	ClEYTz+MtW5F1hCgpMUjoP9K7E4YVzxlczDMZ2fk2JO3rU8bblU6cL58ta7uiqvgZUCWVi2kVEK
	Vg3DrR7ht5zsn+50NnyZl7Fz0KPxl/zWT83ZnXm7bBT4kDDCjubLaRk5XUAcuEREh55yQhEDeV7
	DEFj0Es3JIhjWl+TGWT5o68xjWaXQSGraS8xLoiWONe8tJxTcbSEoEb4F0sMAGTmuKphviIRnac
	1BPkoje0hV19LmKyjFuziXhC1AUbO8qnU2WC8zJW+jrYVsUncTxW6TQ2lqqH0PLs2hnb5vgFRLC
	6sJ+jvW+R6Gvej+s3IxiSb7D2xkh+TXB3zbwdnerqjHPhYIh1Yp3NEfEWKt6kMXtNuYF3lhEXNb
	vDuLhrN9obUZUVQdidDnfm5wZnpIU85v6dn8nmNRH0xqUF+s9+kogVIXBtTwgi53cvzKyWADdyv
	sCY/DFZDMC+yTlPIfcLGfAwEIhBDXLfZA1CYTMHf89XQjN9XXkM+a0RF4Hg==
X-Received: by 2002:a05:600c:4f16:b0:49f:ce78:356d with SMTP id 5b1f17b1804b1-4bc27a40fa6mr11642565e9.30.1796938308335;
        Thu, 10 Dec 2026 13:31:48 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27d31477sm12359695e9.1.2026.12.10.13.31.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:31:47 -0800 (PST)
Date: Thu, 10 Dec 2026 22:31:42 +0100
From: Carlo Caione <ccaione@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
	robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
Subject: Re: [PATCH v2 3/3] arm64: dts: amlogic: s7: add the peripherals
 clock controller
Message-ID: <axsXpfD46zosYyKA@macbook.tail959722.ts.net>
References: <20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com>
 <20261210-upstream-s7-clk-dt-v2-3-1b6840d5905d@baylibre.com>
 <sashiko-outbox-261426@kernel.org>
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
In-Reply-To: <sashiko-outbox-261426@kernel.org>

On Thu, Dec 10, 2026 at 15:19:36 +0100, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] arm64: dts: amlogic: s7: clkc_periphs gates unclaimed uart_b
>   bus clock
> --

[...] 

> [Severity: High]
> Can adding clkc_periphs without updating uart_b's pclk cause
> clk_disable_unused() to gate off the active console UART and hang S7 boards
> at late boot?

Almost. Actually on S7 the console doesn't actually die because the
firmware keeps the bus gates enabled in a way Linux can't override
but agree that the DT should describe the real pclk anyway. I'll add a
separate patch for it in v3.

--
Carlo Caione
