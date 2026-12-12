Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797048040;
	b=X9RieH+BP1L6XNZYoXzDJxERY2D2p7AK5QNkaArRilM6Jzmag2VVp4Yx/1yzHJe5GGcx
	 tN/2XYS1qbww5oM1MDjOF1duuVNQ/TJSk3Q4p+qw77HT5XfBaxdi8L506XL1shs6hjOtZ
	 uoDPxE/5z1rjyJAd+dhRZfKYc+K1vgueBgcb7Po5CgjAIM16/xhLY1vlAHCg+ZwiKZOOX
	 5RA/X0jli/yY2E9FvD3V7F3jjSPyI7b3hZp/pI0KaI6e7LN0x+ci1icNCHwAUx3NQefSE
	 uELQIpELwyLp6MkkQRdQFHgFDytyVHrIMoH9uPunSJ34c+cshA0bq1zbUwl5IjShBMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797048040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:MIME-Version:X-Received:
	 In-Reply-To:References:Message-ID:Date:Subject:From:To:Cc:
	 Content-Type;
	bh=4yPEHpYAU1V6JHBEZDZOr/FAYguEwEM/NjgKK+XFSCA=;
	b=tvY/2UTVs26BbKkTRjL2iuw9M7JYITyp7j8LEx89/bYdif8DLpAGLmInJQ141CbKTcqd
	 HrPBD3OF1ixkBpiMZij39gii/1RZSR0je0wcn8lZsUyzdEBVb0QNh/Qpdz/QXlJBxzhsN
	 S+hBpEx8rK9H2+jIZrd1R7HLKuH7+OyS/rpy0w20rsLiu+XDUlAMyekRR6IXj3NlyPbRp
	 iOMnwjEe6Bns6kx8htIt156lK9OVOedEbIMhDRdAnmOF1tRrdS4t/VJRLda27UhjEnzNp
	 APMXUJos9/BW2k5ZnlCfBHv3jx3L9imR+hG20FiKX689BCuz5eu/XM/M6Peu/8h392A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b2LDMwCK;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9AAC606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 04:00:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9AAC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b2LDMwCK
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so2139263a91.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 20:00:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797048039; x=1797652839; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:date:message-id:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4yPEHpYAU1V6JHBEZDZOr/FAYguEwEM/NjgKK+XFSCA=;
        b=b2LDMwCKmR01nPCqBmOn15tRFnWIlFPK0oTt+kv+ZJwYhExPnw2GoSmuapCmc+93TB
         jh/S9qSSKKFLgdWH/3js+cEHwv6AUaFHeiY13tCsKA44qPcoBp2X+rOhOsnuZnctMxdo
         Y+PvzMRV+oT0MTbdAKG2d9fIcE6iksYdRi6tV72j3goMu5EZmvSPLJ8yXrCZkFost/kH
         AZxmjL3GgsyizQMriHDZGB1nRAUqlf8M/kNqEwiP+CDWzbb/qw5fQHL1JDp7HTC2YHIk
         nVA1sredUbLa7meWnPLahgwqM5OpEB4xXJqh3ikMHDUnw1bTyjwDWzahyigpKpdCJk40
         pyvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797048039; x=1797652839;
        h=content-type:cc:to:from:subject:date:message-id:references
         :in-reply-to:mime-version:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4yPEHpYAU1V6JHBEZDZOr/FAYguEwEM/NjgKK+XFSCA=;
        b=xkSBth5+BvcF7PygoS0Z/ye4JD5ZzEx9mJWWWyJmL+gspwZH7wDc+nTCKwbOVR1Z8e
         lWXFQW68PPfeb5NPvwTPf80ktWAWE45p9LVjZBmrCvb9sPAtCgwGVV94O+MwANBGdd7C
         DqEP0u83zV2M7Iyp5CN4Yq8Db6sH8PiZX4IBrWgxHi3Yp7iC0ByfIY3SOfAaLjTG6D4/
         GXwI0ssGVkOaisADIMhNgtT4sJVj22FdfIGA9rMgmuJa443j73Slh9tlO+JXMwIlIE+J
         HLkjk9nL3R7LLVEYTmd27WH0yYQeeRZpo8E+qg9sXNI3M3A/Q1BOd+hRkPcLjehHge09
         eQQg==
X-Forwarded-Encrypted: i=1; AL+hErH+lIaXNqW9ATSkl7uQmvaKpaY/zgDFGKdY7cD5eH/TyBQfCgoFTIeuUsLc5zR3PVWnk1/paEBb53j+@vger.kernel.org
X-Gm-Message-State: AB4q+uGGLAFio4ViVViO6lihd830t2va93dIti3WCd5JFJ2TghffZFA0
	voSk1mYoXZZQFHrlmwsiZ7ttWzPNeZyd0JUMDq/nsgnLj/AcMMUAceDONFZ9sHsgSjOanlFEPiJ
	Q0SJNZVx9IBA4P4fzFGm2Fw==
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: from pjyt4.prod.google.com ([2002:a17:90a:e504:b0:3b4:3d61:7517])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1646:b0:3b5:8f72:e47d with SMTP id 98e67ed59e1d1-3b8ba7e28a7mr4245052a91.48.1797048038853;
 Fri, 11 Dec 2026 20:00:38 -0800 (PST)
In-Reply-To: <sashiko-outbox-264408@kernel.org>
References: <20261211191316.1122535-1-ericchancf@google.com>
 <20261211191316.1122535-3-ericchancf@google.com> <sashiko-outbox-264408@kernel.org>
Message-ID: <18f065ab8afd178a.3137322e31362e3134372e313234.1f41ed.0000sendgmr@google.com>
Date: Sat, 12 Dec 2026 04:00:38 +0000
Subject: Re: [PATCH 2/2] coresight: tmc: Add support for Embedded Trace
 Streamer (ETS)
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Leo Yan <leo.yan@arm.com>, 
	James Clark <james.clark@linaro.org>, Mike Leach <mike.leach@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: sashiko-bot@kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 11, 2026 at 07:28:49PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can tmc_shutdown() and tmc_disable_ets_sink() disable and disclaim the
> ETS device twice during kexec?
>
> tmc_shutdown() calls tmc_ets_disable_hw(), clearing the self-hosted
> claim tag while leaving csdev->mode as CS_MODE_SYSFS.  During arm64
> kexec, device_shutdown() runs before machine_shutdown() offlines
> secondary CPUs via coresight_dying_cpu() -> tmc_disable_ets_sink().
>
> tmc_disable_ets_sink() then calls tmc_ets_disable_hw() again, even if
> csdev->mode were already CS_MODE_DISABLED.  The second
> coresight_disclaim_device() hits dev_WARN_ONCE("External agent took
> claim tag") in coresight_disclaim_device_unlocked().
>
> Setting csdev->mode to CS_MODE_DISABLED in tmc_shutdown() and skipping
> the hardware disable in tmc_disable_ets_sink() when already disabled
> would avoid the double disclaim.

Hi Suzuki, Leo, James,

I verified this Sashiko report and it is a real issue during arm64
kexec: device_shutdown() -> tmc_shutdown() runs before
machine_shutdown() offlines secondary CPUs via coresight_dying_cpu().

Fixing this cleanly for ETS requires both setting CS_MODE_DISABLED in
tmc_shutdown() (skipping the second hardware disable in
tmc_disable_ets_sink()) and tracking a shutdown flag in tmc_drvdata so
concurrent enables on still-online CPUs cannot re-enable the sink after
tmc_shutdown().

While auditing this path, I noticed ETR appears to have the same
pre-existing issue in tmc_shutdown(), where subsequent CPU offline can
re-enter tmc_disable_etr_sink() (and tmc_update_etr_buffer() in perf
mode) after tmc_etr_disable_hw() has already disclaimed the device and
cleared drvdata->etr_buf.

Would you prefer that I:
1. Keep this series scoped to ETS only in v2 (fixing the shutdown path
   for ETS) and send a separate fix patch for ETR, or
2. Include the ETR shutdown fix as a preceding patch in v2?

Thanks,
Eric
