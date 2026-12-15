Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344062;
	b=QjiE9qDL56XNkjwBTtIUuwvK2TVvmK+0JyEEq6jUC+PtBBjd0xUkQ/Xgvymm8bRp7xVI
	 QsKwAWTBM3VLs1yw0YzrbJ+23XawewfGFQpA2ISq+et6FGOrICp2j8CC9gMkK348i9Zr3
	 d625KuMMb88tgXTNgbcCaVx/o9R3WkAshfjdyAVvFRYR1Au33oXkfQhxDEWkmkfTYryDh
	 r2Kki0xvZzJ9xuTzPfZkZVGCB9lgM2dyHMZP4I06MyCUDK17cvSJ7rrCvOtiNADkLJQi7
	 nKT2TUynRqhJbolWPrxQvlNgOPmebTbUixte4MEauwhZMzHSZiyEDKT9qLHnCvktSSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lVfQC3rZYJ9ospTGb8jHo8URjUIutZAiNFk6y6212rQ=;
	b=vxcZJm0AIUBeVwJt/rygKk5nYFuhqJy0CcpTUe2B7vMVFtx7WncclpKaxggm0k+jt4RP
	 UMS4jWnHYdKF2TNnjw2u0gqjDeP6NP4tC1PXS42gGrT8LXNV1bFkaiQkOhg8mm6NRqIdt
	 ZjQQ9Z7EmSPPUyN52I7Gd8BNBxkvQvJsvQ4c8/H6WxMyAapQY/v2o5ikpdcwo2BoIGdFo
	 A5otAfORS/LzxsHQnlt4VQtPePh+JOYs50e/Ab2euOnQXotqErvhx2LgJOuVX+OqKUhAp
	 B+TV4iuQgxAXOs+afo3FkR6Or2OEp9nu4qn9q0hcEae5pbNnkggNKxG4SZRbsm5XK+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Sio6BKQ2;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D16EE606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:14:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D16EE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Sio6BKQ2
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so485281f8f.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 06:14:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797344060; x=1797948860; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lVfQC3rZYJ9ospTGb8jHo8URjUIutZAiNFk6y6212rQ=;
        b=Sio6BKQ2hP1W3kgnmOevaihbwdVtHN6x3NuLgcvkrL13Y842C/yGhZITIKxkO0wuWR
         qKc8xoudB2Ig587Ap3iqXK+cr5BmVRm/+D/nGK18IsmRnR06dVzM4Seuw4o3Y7Yre5rh
         k2vLkZb5xWnYJxkgnxgJVb7nqHHCQt3/RV8B6w8n48paR7ZIgif4Pmmk6lj/e28xzsjE
         jZg8oIW1Tf1sGxqqQMxNYnBdpp5JkcAAVpKeaL3SskG7/64F8wePJ+pl/fbpoBoeVl8X
         ffgMRpGAqYl7h+b/rqHZ1dK+uGB/nSWzp13CzlkZgJ0wMBBm6bjeghPhHwP5evZoAwhD
         k0Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344060; x=1797948860;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lVfQC3rZYJ9ospTGb8jHo8URjUIutZAiNFk6y6212rQ=;
        b=clGxw00vDKdwGtmMqbPTFWKZQfF0FC5SB+Xh+4zy56qqo3PVCL0K/LOut/r1cMT69f
         o47xSpd1pScDVS5dPqacqoDDsM7EtT42iMbElnGl0QCIQX9k+HLa6aRzKkG+6HIbdJ6f
         oOSkQlsmD1Zo1s4hHoOYT/Gcf8gUoWNYHo3zymogZZBVJtM8gFa3GSoCGSF1izsi/bwo
         Dl0GZfhQCYTWNGwJgAmYym4ubKZR5YflcrzFazGJO9EPR6c11ebsIkflcH3zV6R7ZX25
         ufYJ1cyQG8GAioiIl0yP/ZCmPkZZfzsi1zlTTWTfPaNqWrBu0MYuxHGm823ixMAe5qnu
         f6fA==
X-Forwarded-Encrypted: i=1; AL+hErE7cBqK7megFzzw3pgAAzYeTEUPk0xMvii3b3SPBIMiX5OnH90HtSmRPLKqHLLWtbDbXnljBDEoltJX@vger.kernel.org
X-Gm-Message-State: AB4q+uGEpihB+V8Rtv+NAV6Ttrk14nadzwKtZGhalseCENvLyMGpKxDx
	Xmln7D02VaLlyHVO4h5+7GKbHATV6IkG5ANTVsn0sIZHiKoYCUasCy7XAT375oSZCPc=
X-Gm-Gg: AZFdTZdpzo8BytEyIMwVIiaF2VREjavZHRMBHUr0YAbE8mLcSYf2LfbmH8/paKhQ/1n
	9vl7tlj3M4XnD/RxhtaY6nKKTs5r8yd9oMrYBRgBBbDnpxAGyUO4VNVLNoFC1YHCG2r5DYw3XZT
	tHKjLtFc2aHs8KDa3Ydu8lOGyDgauQRf5YBUZYjKqOygsA5kj39quTbbvHmFmZ/wszmX+x4oOpW
	OfpsDO5Md7Iy/f+OjIk+DVFSXjlU6vf6786/nGfJ0x7oHAyW0cITfoM1Bo8OeG3aPU0P/zLgfcC
	t7nyYRLVZlY12Vcu5XuZEdnfetigcCjhjUak3QRS/6uGvaxJycjJIW1y7CLUgKEKrqtyjy27yL7
	bUjWGRt6SEW3E/G5qawUFpheFSitOA6+zHmU8eRCn/ybkqMTEn/qfMYWfWzwurSnMW+J70Hbn9h
	pbC/TJ9nuNzWDjzpUJBAdRdrCk9klF5Qg15/uw9Q12gM77lAz1stDzbargntav5Z3Uu4iTLfDWa
	tGogEyAiOthCrKDuYYy1MtPR4yoQcFbxVaFEIRq+KKCm11EbSpadiZpIEyIl68l4TdIAJZtaLKS
	oGJNCY+ngSDTSfovulQDAYkrgi+cwqQSSw==
X-Received: by 2002:a05:6000:2c02:b0:48e:3767:d885 with SMTP id ffacd0b85a97d-4e925403574mr3817195f8f.53.1797344059929;
        Tue, 15 Dec 2026 06:14:19 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b07sm3906702f8f.19.2026.12.15.06.14.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:14:19 -0800 (PST)
Message-ID: <de990a59-1e0d-4540-926a-4b96b87fcb05@linaro.org>
Date: Tue, 15 Dec 2026 14:14:18 +0000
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
Subject: Re: [PATCH v2 0/3] coresight: tmc: Add Embedded Trace Streamer (ETS)
 support
To: Eric Chan <ericchancf@google.com>,
 Suzuki K Poulose <suzuki.poulose@arm.com>
Cc: Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Mathieu Poirier <mathieu.poirier@linaro.org>, coresight@lists.linaro.org,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Mike Leach <mike.leach@arm.com>,
 Leo Yan <leo.yan@arm.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
References: <20261215132233.3017967-1-ericchancf@google.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261215132233.3017967-1-ericchancf@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 15/12/2026 13:22, Eric Chan wrote:
> This series adds support for the Embedded Trace Streamer (ETS)
> configuration of the Arm CoreSight Trace Memory Controller (TMC,
> DEVID[7:6] = 0b11).
> 
> Unlike ETB, ETF, and ETR, ETS has no internal SRAM or system memory
> buffer; it formats incoming ATB trace data and streams it directly to an
> external output port (such as a USB trace bridge).
> 
> - Patch 1 documents the ETS configuration in the existing
>    arm,coresight-tmc DT binding (no schema change).
> - Patch 2 extracts the common TMC sink enable sequence (TMC_FFCR,
>    TMC_TRG, tmc_enable_hw()) into tmc_enable_hw_sink() in
>    coresight-tmc-core.c.
> - Patch 3 adds ETS sink support in coresight-tmc (sysfs mode, no
>    miscdev, omitting buffer_size) using tmc_enable_hw_sink().
> 
> Changes in v2 (thanks to James Clark for the review):
> - Extract the common TMC_FFCR / TMC_TRG / tmc_enable_hw() sequence from
>    ETB, ETR, and ETS into tmc_enable_hw_sink() in coresight-tmc-core.c
>    (new Patch 2/3).
> - Use guard()/scoped_guard(raw_spinlock_irqsave) in
>    tmc_enable_ets_sink_sysfs() and tmc_disable_ets_sink() to avoid goto
>    and manual unlocks.
> - Fold buffer size and max_burst_size initialization into the existing
>    switch (drvdata->config_type) in __tmc_probe(), and generalize the
>    buffer_size ABI doc description from TMC-ETR to TMC.
> - Keep tmc_shutdown() matching the existing ETR pattern as discussed on v1.
> 
> v1: https://lore.kernel.org/all/20261211191316.1122535-1-ericchancf@google.com/
> 
> Eric Chan (3):
>    dt-bindings: arm: coresight-tmc: Document ETS configuration
>    coresight: tmc: Extract common sink enable helper
>    coresight: tmc: Add support for Embedded Trace Streamer (ETS)
> 
>   .../testing/sysfs-bus-coresight-devices-tmc   |   3 +-
>   .../bindings/arm/arm,coresight-tmc.yaml       |   5 +-
>   drivers/hwtracing/coresight/Makefile          |   2 +-
>   .../hwtracing/coresight/coresight-tmc-core.c  |  55 ++++++-
>   .../hwtracing/coresight/coresight-tmc-etf.c   |  10 +-
>   .../hwtracing/coresight/coresight-tmc-etr.c   |  11 +-
>   .../hwtracing/coresight/coresight-tmc-ets.c   | 141 ++++++++++++++++++
>   drivers/hwtracing/coresight/coresight-tmc.h   |   6 +
>   8 files changed, 205 insertions(+), 28 deletions(-)
>   create mode 100644 drivers/hwtracing/coresight/coresight-tmc-ets.c
> 

Reviewed-by: James Clark <james.clark@linaro.org>

