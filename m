Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340944;
	b=y6IOCKgGkOepWCjAN2BRCdWtjmD0tLhDFBEIxeSPrCj9ZnSw0yDfY+QtAOpzTzQDDsdL
	 W7AkNJ2zk9yZHBWogAVOqJdfOCF9f4/PWPG9JP8DXaxUxuf+NEMotKP4x5BUPWeKKpK0u
	 2f63UQdpR+2jfnTECELlvDbvo2I94YbGpKQFtBDjTWGOiRWgai0DIhqaFKh2jLXkm200N
	 uWZvYWE6mUpZjz4k86Lu2WcieBN+jvrHGnz6xPH0uNB7IuYppjEUOLBAYVAv1U1kHGeh7
	 OXG2FRFgG0263FzXs8mm9UXLsgagMb/LAUtLvFvHNhyjYAXBUMowtAMMtLs2nYvsmYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:In-Reply-To:
	 Mime-Version:References:Message-ID:Date:Subject:From:To:Cc:
	 Content-Type;
	bh=DzXWrjSHL+jnN6pL1O+3AgSXg8f3Af1rP0fM2TuPUgI=;
	b=xH+C8iT/pbSAiJH1c8rqiiOZdFOPV5XYnArjBsAmqNJdyX5rHI3DWbrRQMvbPLq5u5hc
	 Zh3tRfdLiPhWa9tsHLfyrv6SJyugMBP8++i5uubaszXgVM/yAXZkREMMaOgjLzCi4UfYV
	 UA2gN5a8jVwQwjOeHtQ3/nArrPkLRsJ7GyHcwmsCNmUUjSntMVTdDwTSIlbL3RGB+14g+
	 P/NNBhKPRudPDaSRmNwN2D8APIXJiOw+R3WmsCutpg8cIMXMhRHiCNElRgykQpjEt6Xxb
	 1zUXmBVsgcZSoTZyTxopSIEZVkZM8uXq3Oux4suVR8JBRheUTp+btGVtFTEGQ6zcLdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PxRRgZ2s;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FD33606A324
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:22:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FD33606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PxRRgZ2s
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f17b9759d2so12661705ad.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:22:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797340943; x=1797945743; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:date:message-id:references
         :mime-version:in-reply-to:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DzXWrjSHL+jnN6pL1O+3AgSXg8f3Af1rP0fM2TuPUgI=;
        b=PxRRgZ2snjdDyD2Bp3oLksLvq5zQHX3ocnbNUdx4ALVwR//9ZRFZI3tfSlZvXB88PB
         jZA19fEcbmfn2aAKja45NQZ8znjnipLd8M9FG2kI77axFckNwhv/iJBWGvjsLR3LpkwB
         ylQhGqB+zV1al0RQsWlWORcHOns2MO2w9ZsCgfAMK/0hrzp8WUEf0PlIH/HA7vWaHFlr
         +PYbVOY+W5HQcbsFv4Gdot19ZFDdN1gfMk0II3hmHf0/Y9czF+m7tayFl1MHMGOUjB89
         lqGLkE5p1Byn0i4W11hqzW4AiOPhWuQhgnteY8SdWbEixiiC7jjGRYHzO4vuayitzVX7
         l9UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340943; x=1797945743;
        h=content-type:cc:to:from:subject:date:message-id:references
         :mime-version:in-reply-to:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DzXWrjSHL+jnN6pL1O+3AgSXg8f3Af1rP0fM2TuPUgI=;
        b=YmnwuIu14JS3WIql5ueTFDrS6pNDgMWoHWYy6Vy9SKz1G0UtWEXCAAEqsP88u7k+UL
         HrAIH+mAvwsf9tShbUyPY7V1t7+icnRmn+4dJbWQRtuPL/XOYoCfwKV5ST7haSuRsYJB
         xfyRwZ2VDuvKEI8Vsto3gPpjPumloJtxDx6jOScnYRoz/NrqRMmR0ShhJCcTy2hD2h7v
         BKefFh30/C2ezQcVbvF0B+zb0VJFVQXQe+DtGNIkRIbCK+GCixY3gHrpsTHImTTX1R1+
         iIv5PT50vIIK28z4R1xPMR53aggh7FNdjf0XH+5Xlmm5MMPQ29WRVM/jtCuuwYZTHVSh
         5ETw==
X-Forwarded-Encrypted: i=1; AL+hErHJbRavsrMMHIK/yJgRRHo+8aX/pCWTLGxLmfzNSkFyrD3suyYiJz/2qZD0Hfcybw7cyd8/1SIQO6TZ@vger.kernel.org
X-Gm-Message-State: AB4q+uGDdzG1mAGJ/f452xfATGSvyZ/Rg2WBn19mA7bf+WkPMoNcBydr
	kAHu80fUbxliCAXROvnaj8NOy6YgBBIehEKT2qRH03asDHZJfk0VZAHr1IZUNaSBL9fTmRFfEqk
	3uVqgeZfGF4Iro75T+dvyAQ==
X-Received: from plnx12.prod.google.com ([2002:a17:902:820c:b0:2e9:5b68:4b7d])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:3c6e:b0:2e9:5772:9ab2 with SMTP id d9443c01a7336-2f5049ff0d7mr21749785ad.41.1797340943149;
 Tue, 15 Dec 2026 05:22:23 -0800 (PST)
In-Reply-To: <9b870969-d68f-4be5-8cf0-0e2ca12a5413@linaro.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211191316.1122535-1-ericchancf@google.com>
 <20261211191316.1122535-3-ericchancf@google.com> <9b870969-d68f-4be5-8cf0-0e2ca12a5413@linaro.org>
Message-ID: <18f17010a3ed2b9a.3137322e31362e3134372e313234.2e0add.0000sendgmr@google.com>
Date: Tue, 15 Dec 2026 13:22:23 +0000
Subject: Re: [PATCH 2/2] coresight: tmc: Add support for Embedded Trace
 Streamer (ETS)
From: Eric Chan <ericchancf@google.com>
To: James Clark <james.clark@linaro.org>
Cc: Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 15, 2026 at 11:06:36AM +0000, James Clark wrote:
> Can we extract out a function for this into tmc-core? There are 3 copies 
> now of the same thing at the end of every device's enable function.
...
> Minor nit, but you can use the new guard() thing and avoid the goto and 
> unlock.
...
> Ditto. The rest LGTM though.

Hi James,

Thanks for the review! I've addressed your feedback in v2:
- Extracted the common sink enable sequence (TMC_FFCR, TMC_TRG,
  tmc_enable_hw()) for ETB/ETR/ETS into tmc_enable_hw_sink() in
  coresight-tmc-core.c (left ETF link mode as-is since it uses a
  different FFCR and TMC_BUFWM).
- Converted tmc_enable_ets_sink_sysfs() and tmc_disable_ets_sink() to
  use guard()/scoped_guard(raw_spinlock_irqsave). Happy to follow up
  with a separate patch to convert the other TMC files as well if
  you'd like.

Thanks,
Eric
