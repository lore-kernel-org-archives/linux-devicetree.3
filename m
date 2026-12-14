Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240272;
	b=wdmiP2xtArjKnNW7aMBW0ur9eNLVi7TBc9dM8hdBCovfizAyBMvB23bzXwmfpBujb4Z5
	 xWgWUQ1c9M0k0ZVeycZp8xVEM4lsEZ8v9SkVUHVpx/oMlA4vhIezAE11zj/Tn0pw+l1EY
	 j/D2wT4vzGzeOFrs+uas3wafOlYYL0VWH+z8VDtehF/seYNoJESbIczzXKX5C8TigvXUc
	 1BtRPHZxSTIE8Vq2dhZs//TLmnNqchIRddBwK+QW5ZIs3yp2m6L5YEGqrJlJaFfVx96Ec
	 Y45Toa8aiOVZbshLbyi4TisG1AVIBHl9AYU3OwJIHA54B6+KPZLWx0nr0vyApZSEZHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240272;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=4o1CDyUlCxk+KUGgdpzT6IiS6Bl9HQBIGKPGqfyrTDA=;
	b=PzUcbZQhwxJL7bL2MJQGakzDkDIf2AO71mGBInYBy+zK2ifg8EC2J3wqGukHcz7yCOhg
	 u5BI8XhZ61yP9A3+x2bEZ94nCTWgqsjdOP9SE8eKtr/FMgPMHrZv1jfnAGIKprr75W4gC
	 0HfiYo+3CBeuGja3aFkuKRqJJ9ccklLAZNySZUgFUv4ewKuZyVQqztQWjeNv3LzIV0yvD
	 jOyeDcJ2RDy1n/JRGbVT20jsKo7w9dHsRJ5wW1bauhHfCnZ9dvQ+N8yfOoo5bRjcu0Sen
	 iEsbaWN62HbM7A6KqMD+VG5gDDvXsFEY5THgEkQwbR/LBRgrx62qQ75PbRq5jroUG8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=exY715ZA;
	arc=none smtp.remote-ip=95.215.58.232
Received: from mta1.migadu.com (out-232.mta1.migadu.com [95.215.58.232])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F67606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51F67606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=exY715ZA
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=hrJaKNycDq+r4EWqayTIQH6h/P/sefGjDgQRSTQER3M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797240269; v=1; x=1797845069;
 b=exY715ZAIKL1IctkUtbVaBiEs6fpbeLFFft4TzWNH0DWQ4X3EUxntRvozMqiqJy+5UtE7Ncy
 bj+ooKuvefv64NszW+O3VrZBpwJzO65lhmho633zVQqI2Av/RbX3SNX0Hb5BEF0yQxiP00pyAbB
 2P/j9CAUB0wKfhgpTEsNNoIs=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 37f6cb75efcae02b;
	Mon, 14 Dec 2026 09:24:29 +0000
X-Mizu-Trace-ID: 37f6cb75efcae02b
X-Migadu-Flow: FLOW_OUT
Message-ID: <4ea46c9f-8b54-4d53-925a-ca541548366d@linux.dev>
Date: Mon, 14 Dec 2026 01:24:24 -0800
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 00/20] Add Counter delegation ISA extension support
To: Paul Walmsley <pjw@kernel.org>
Cc: patchwork-bot+linux-riscv@kernel.org, linux-riscv@lists.infradead.org,
 will@kernel.org, acme@kernel.org, anup@brainfault.org, irogers@google.com,
 robh@kernel.org, mark.rutland@arm.com, jolsa@kernel.org, krzk+dt@kernel.org,
 james.clark@linaro.org, namhyung@kernel.org,
 linux-arm-kernel@lists.infradead.org, conor@kernel.org,
 linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com>
 <179680500590.1711737.8437743032289997375.git-patchwork-notify@kernel.org>
 <1a89bc07-b216-4a0b-90cb-2d3275d8a451@linux.dev>
 <b1c518a0-837b-27fd-78e4-875360d4a9ff@kernel.org>
Content-Language: en-US
From: Atish Patra <atish.patra@linux.dev>
In-Reply-To: <b1c518a0-837b-27fd-78e4-875360d4a9ff@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/11/26 7:40 PM, Paul Walmsley wrote:
> Hi Atish,
>
> On Fri, 11 Dec 2026, Atish Patra wrote:
>
>> Hi Paul,
>> I have sent a v10 based on riscv/for-next that you can apply directly after
>> dropping the existing patches.
>> If it is too much hassle, please let me know. I can send the fix commits for
>> appropriate original commits that
>> you can squash as well. Please let me know whatever you prefer.
>>
>> Thanks for rebase and queuing the patches!
> Thank you for updating the series so quickly.  I went ahead and replaced
> the rebased v9 with your v10 in riscv/for-next.
>
Thanks. Sashiko found couple of minor regression against mainline this time
due to previous rebase errors. I will send a separate fix for that. If 
you can squash
it, that would be great.

The other sashiko review comment/proposed fixes are new corner case bugs 
that I will
send a separate series that can be merged later.


> - Paul
