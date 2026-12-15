Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331616;
	b=EFzfL01aJ0kWHJPY/BPEs+cCAqvQpLTssrLOc2jq8uOfjOD8EAuhf8N5UNYVGoI3Gc17
	 yPgMpLYprvbfXBRQz7wegxc7QMqsywcm38JJIA7XEYQTHjcAJYIWiH8c7gGwwc2zpOaWm
	 TjeOm29wfnO6A1ys6b9XPB9PHvsxjXJL2Ry83QIDv/FalAZ2c3+eRPAhq4xemmuqEeHFr
	 C/zY8wH8qAUPALCNg2934jwLQ8hjaxa/nPp0xQkl5Hz8OdnPZZKJbClCgpxNcnVPO5A6T
	 6J2v4RODPJeker6KGOn8xsGR/4gnZ7C7CkHinSIbeJ3ZoUzdc8FSvAEvVf4DgjEYzLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=bBKG6qEUjnX4IS215UMAx3sP86bEZd2cA4GtDh8k01M=;
	b=NpvmN2j2E+u5Q5e3fTOZdHCv9xNCBmG3BjWHQIPs/qoasigdRUtqy212J98av6nbBXxE
	 qbo/pYtLsofRxMDMvfV5nykeTnDRfiMT9EkfgWILnjPGnsiK/vOsgE6o/JTBpBrzg4yGu
	 7v2/dS6p1hV5ub0gNsMxyA5P0+9dvPN8AkFsxekopOuTOa2Z5jhGgAQFRxTsXbLomKCbv
	 R2b+04J/wyqZkdWLuOJi0z5SeO6gRYNA+arhqZvJi/in3rwTD1Ny7nyUO+GCSB22+aTfb
	 gPz2jppjY/0INT/hmKJKZilxxWMumvvkCxbE9nldX3Y/XZzLKAod9e2IV7GWNebkPKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VqBf3gub;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ECBB606A329
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ECBB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VqBf3gub
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-492f0a1b685so514999f8f.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797331614; x=1797936414; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bBKG6qEUjnX4IS215UMAx3sP86bEZd2cA4GtDh8k01M=;
        b=VqBf3gub0QEVsbVf8ciT4l028EeASnMuiygjvdEaBo0ffvON6SLk3sKzippBWOQXyT
         uaeaOnuDxZmpRyZIgxm5hjMDMbRruRQkLAW1PpYExL2ssdRdUMyhh9ArLNwjukiDw5Gs
         x92YUkrxSidpYELfRRQpe5zPv88gEqjPC53I5p9Xuo7XstL7VQpQjen3vT76gLuFL9Dk
         RCI21XLu/MxejVShF1h2v5g0BetXdpiLU2fBAZPjuwe+gtjMtUXH+gwNkABRXcRLTAMs
         93vKwnFEYzLdopO3sO1ik0iIt3dJuyW97tTjK9CPnLnZLDmlahIaPeOnPSZRdo/50DoP
         /cuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331614; x=1797936414;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bBKG6qEUjnX4IS215UMAx3sP86bEZd2cA4GtDh8k01M=;
        b=GmnNzvnSwyXCwo1cnnJ/nyyBw6qijSdbDe56b7fQ76Hze4UgCBsYPLK9LKUb7Ug2d0
         cLrQE6dvgK+MmtJnpFsiLvgURffQi2/LJLRZ0eCsMhopcVKCp4UPMYgRPUZleSjfYOmO
         N0E1I7BkaI/kl5F3wiObzqy1UDhzrBYIQ126cSzQq94VgDWkBDbgWo8DkMOG7DKixBYK
         9hJkwmzOwrxK9NYHbkwpVYJn7QJ8BQk737fruk5QQmlzQYzmAgQx9eHEMUkoyCbRaF6L
         UKUrHqWjGgYuKONrCnH2qzvkJo7QNw5WqvE/6CSp/FFZuQK1FOvOc+72UHLBgiz/pq/M
         m3Eg==
X-Forwarded-Encrypted: i=1; AL+hErGM5q0T7JP+Rjguodk4GI/ycwaIVJ3zZ5Djt7YDR38IiPbGVWD3POUWN09dniotcPWuDd+GgrT8JKtF@vger.kernel.org
X-Gm-Message-State: AB4q+uFtPJ+6Gank9csitSoE2vX9idRahQJKdbJsLD+mSa3LMo5iWOGg
	GB4VarDGoMbHyHday4y511zM9zZtM9+x/dsxl+HiBSG5rwt/DDaJz1zreXMw3pnP8ls=
X-Gm-Gg: AZFdTZeciMkU11xWbl9k+Np2QGAMvBlgqCGIhqseipX22U0TDnGNmN9W1MFrdl2dthR
	8J2M9ICs6qx8tUOVeIyGHkhpuzmB2OY50gDT5ZxfSChNtX8Ynop3LjWjCjc3ARMXXS1fGpmFXOP
	dPr4RJBux8asum8Dc7S1xnMZYiBgeTy1ewKV+3gZTtPCQxAMXUB74N9SmtK053COX8GXQGjrhrv
	TpjXBFxCyzq8Ru7S8S+1VELygRJRfzbodfRQDM41O+Pl4HWs+D9uBHUaxmYZT1HOJTXtg5GHPPF
	BzKi7Zqf0pSTsQtel4Jkcqh+EeXiFfQVOqglWpoOIRWuFPr4RuolmUIUQdJamOqKeMOICrOLiAN
	D9RJUEXSUr4ODwSjGA55SUCf294LIOY3VFyfo0XSe3U0h2oreqdc3hCaRiWFq5x5HeVlr9Z+Pjw
	SUAAPJdM8/8FQzdBkZ33/K7YO80vqh9VlbXB0KLH5I3k/tFzZNfVTDGGqHqUGUBj0DZYPZ2Fsfp
	iqY2s+yfY998P9vxJLMzI8Av6kFnLsFbUWfQC2fUINEj9bV8TbMPuQMoO4JqNufRy0/zVZUVRIE
	eFJPIYv6AG6jexmTRP4=
X-Received: by 2002:a05:6000:1a86:b0:4a6:4ac6:d952 with SMTP id ffacd0b85a97d-4e92468c6d9mr2817494f8f.31.1797331612235;
        Tue, 15 Dec 2026 02:46:52 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b65sm2884349f8f.12.2026.12.15.02.46.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:46:51 -0800 (PST)
Message-ID: <41625f53-dc09-4eaa-9503-424e6fcf130a@linaro.org>
Date: Tue, 15 Dec 2026 10:46:50 +0000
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
Subject: Re: [PATCH 2/2] coresight: tmc: Add support for Embedded Trace
 Streamer (ETS)
To: Eric Chan <ericchancf@google.com>
Cc: sashiko-bot@kernel.org, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, coresight@lists.linaro.org,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Leo Yan <leo.yan@arm.com>,
 Mike Leach <mike.leach@arm.com>
References: <20261211191316.1122535-1-ericchancf@google.com>
 <20261211191316.1122535-3-ericchancf@google.com>
 <sashiko-outbox-264408@kernel.org>
 <18f065ab8afd178a.3137322e31362e3134372e313234.1f41ed.0000sendgmr@google.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <18f065ab8afd178a.3137322e31362e3134372e313234.1f41ed.0000sendgmr@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/12/2026 04:00, Eric Chan wrote:
> On Fri, Dec 11, 2026 at 07:28:49PM +0000, sashiko-bot@kernel.org wrote:
>> [Severity: Medium]
>> Can tmc_shutdown() and tmc_disable_ets_sink() disable and disclaim the
>> ETS device twice during kexec?
>>
>> tmc_shutdown() calls tmc_ets_disable_hw(), clearing the self-hosted
>> claim tag while leaving csdev->mode as CS_MODE_SYSFS.  During arm64
>> kexec, device_shutdown() runs before machine_shutdown() offlines
>> secondary CPUs via coresight_dying_cpu() -> tmc_disable_ets_sink().
>>
>> tmc_disable_ets_sink() then calls tmc_ets_disable_hw() again, even if
>> csdev->mode were already CS_MODE_DISABLED.  The second
>> coresight_disclaim_device() hits dev_WARN_ONCE("External agent took
>> claim tag") in coresight_disclaim_device_unlocked().
>>
>> Setting csdev->mode to CS_MODE_DISABLED in tmc_shutdown() and skipping
>> the hardware disable in tmc_disable_ets_sink() when already disabled
>> would avoid the double disclaim.
> 
> Hi Suzuki, Leo, James,
> 
> I verified this Sashiko report and it is a real issue during arm64
> kexec: device_shutdown() -> tmc_shutdown() runs before
> machine_shutdown() offlines secondary CPUs via coresight_dying_cpu().
> 
> Fixing this cleanly for ETS requires both setting CS_MODE_DISABLED in
> tmc_shutdown() (skipping the second hardware disable in
> tmc_disable_ets_sink()) and tracking a shutdown flag in tmc_drvdata so
> concurrent enables on still-online CPUs cannot re-enable the sink after
> tmc_shutdown().
> 
> While auditing this path, I noticed ETR appears to have the same
> pre-existing issue in tmc_shutdown(), where subsequent CPU offline can
> re-enter tmc_disable_etr_sink() (and tmc_update_etr_buffer() in perf
> mode) after tmc_etr_disable_hw() has already disclaimed the device and
> cleared drvdata->etr_buf.
> 
> Would you prefer that I:
> 1. Keep this series scoped to ETS only in v2 (fixing the shutdown path
>     for ETS) and send a separate fix patch for ETR, or
> 2. Include the ETR shutdown fix as a preceding patch in v2?
> 
> Thanks,
> Eric

I think because this is a pre-existing issue and it only happens when 
kexec is used while a session is also active, it's not necessary to fix now.

I wouldn't even fix the shutdown path for ETS, I'd just use the same 
pattern as ETR and then both can be fixed at the same time later.

