Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.59
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410260;
	b=P0shFRKkF9xp1vsni2CW0Fps7q/g/0zotddD9xrEJAhRYkANGPBFXxoIdFdb1S+uB1V1
	 WHU4yFYKvHOyOWNpN7S7dkg6Zf7g0nlrMsP0oGGCnPFG6cwSKANLk+XBBWUg2+Xp2I13u
	 WaisMdQ148LMjbsdvolo1HQZPLHnd6AiiKDF1hbdm/UsO+6hactgnuhIGjQhxTI75CnDd
	 KhziFf9dD/W105ttZg31yCMyTrL9DupVWuatcHTMubb1ooEHsoaDmfRUYMMDW/ran0NPM
	 vKhBKwo58sctBhrSZCzAf95M3bRioFLiAEE68M+iQdUAhtqAG+iOVre7YLXoFMYTzBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410260;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=MZoq75uIviMS/uvvKd+iScOr7MW+Vp2dkfN+Gzzd3tE=;
	b=3JPB7A4TEr1gTaL8wmNOjkB2/yJOy4QD0KQnOTbCoWcs32d57RmSo7NP8sLdv1BMBJCX
	 hkDKljY6D3aGgfW18TVQ6IcSFMBJxF8rx7899QUmrKHABVpU8U/RZFdmvmLXq2AHK4OsA
	 8AelNxH6z8XAoqPaC94si52pyy3CKZB+hIMQuZn5tr8tzpd3kBj+88PPJuBNrOWNLEv7v
	 oAbzjdANdQ6HvyC/Vj3kU6pLeB/W7WURim/4+LcVQtt3frYmKguHvSm/oRQRfJhXgcwRk
	 49UClIahRtNrAXvsw4aLvsxx6qnuGFxsmkMjMb64INpNp44LDm0d6tZldfu9AyZjlDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=t8E7vJ7t;
	arc=none smtp.remote-ip=91.218.175.59
Received: from mta0.migadu.com (out-59.mta0.migadu.com [91.218.175.59])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A464606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:37:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A464606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=t8E7vJ7t
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=XYIeME+Yw0o0kbLCyjAfAUB9tNBFzG5GWNqcATYWTtA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797410252; v=1; x=1798015052;
 b=t8E7vJ7ty+kaLbFbTJ02Sk0ZQPjqMijVxKSBmKLbtwegbNs8Euvm3Hl5ONWNv3mKD9SShlvP
 BxgXUVwS+sTAPyKNvwN3NjQ3mUGKLBannc+skVftC2xdNQjK9RovCxZPU6ek+/8QOCbZ1xPFFsn
 AU/Sl6V7S3Ez01Ujlb79lX3U=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 85fbae40607bdecd;
	Wed, 16 Dec 2026 08:37:31 +0000
X-Mizu-Trace-ID: 85fbae40607bdecd
X-Migadu-Flow: FLOW_OUT
Message-ID: <69a037b4-95ac-40fa-8f63-1f9e6b2b82ba@linux.dev>
Date: Wed, 16 Dec 2026 00:37:24 -0800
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
Subject: Re: [External] Re: [PATCH v9 00/20] Add Counter delegation ISA
 extension support
To: yunhui cui <cuiyunhui@bytedance.com>, Paul Walmsley <pjw@kernel.org>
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
 <4ea46c9f-8b54-4d53-925a-ca541548366d@linux.dev>
 <CAEEQ3w=LcsYmOX-NRdj-_ximD+TpQzMb2+1iwTbDkGDDu=Swrw@mail.gmail.com>
Content-Language: en-US
From: Atish Patra <atish.patra@linux.dev>
In-Reply-To: <CAEEQ3w=LcsYmOX-NRdj-_ximD+TpQzMb2+1iwTbDkGDDu=Swrw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 12/14/26 5:32 AM, yunhui cui wrote:
> Hi Atish,
>
> On Mon, Dec 14, 2026 at 5:24 PM Atish Patra <atish.patra@linux.dev> wrote:
>>
>> On 12/11/26 7:40 PM, Paul Walmsley wrote:
>>> Hi Atish,
>>>
>>> On Fri, 11 Dec 2026, Atish Patra wrote:
>>>
>>>> Hi Paul,
>>>> I have sent a v10 based on riscv/for-next that you can apply directly after
>>>> dropping the existing patches.
>>>> If it is too much hassle, please let me know. I can send the fix commits for
>>>> appropriate original commits that
>>>> you can squash as well. Please let me know whatever you prefer.
>>>>
>>>> Thanks for rebase and queuing the patches!
>>> Thank you for updating the series so quickly.  I went ahead and replaced
>>> the rebased v9 with your v10 in riscv/for-next.
>>>
>> Thanks. Sashiko found couple of minor regression against mainline this time
>> due to previous rebase errors. I will send a separate fix for that. If
>> you can squash
>> it, that would be great.
>>
>> The other sashiko review comment/proposed fixes are new corner case bugs
>> that I will
>> send a separate series that can be merged later.
>>
> Thanks for the update and for working on the fixes.
>
> Sashiko review:
> https://sashiko.dev/#/patchset/20261211-counter_delegation-v10-0-f1cf3eba83ab%40meta.com
>
> Some of these are real functional issues, including:
>
> - Patches 6/10 and 8/10: with perf_user_access=2, a cycles event can be
> assigned to hpmcounter3 and advertised as readable from userspace,
> but reading it causes SIGILL.
Yes. I am working on all the functional fixes and will try to send it 
tomorrow.

> ...
>
> Personally, I'd suggest sending a v11 incorporating the functional
> fixes along with the rebase corrections, so the complete series can
> be reviewed and tested together before it is sent upstream.

IMO, these are just fixes and can go in separately. Some of them exist 
mainline while some present in v10.
I could group together the fixes based on various esoteric use cases 
Sashiko comes up
so that it would be easier to review and we can land everything before 
7.5 release.
If squashed into the v11, it would be just lost in the big series.

But I would go with whatever Paul prefers as I suggested in the other 
thread.

> Thanks,
> Yunhui
>
>
>>> - Paul
