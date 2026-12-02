Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209148;
	b=D7rR6Vb6x9tkdVwcdBUKpZE7va7KZmc0boLH4Z9eEXf8z+KlJ127+mVDh/GC1QWSAP60
	 P8154JuTV0l4EaSO3m1RhYz/5skNjroqvYp5ONb3sfLiMgtbqCMYwS1Ikdx3ASGFIr7e0
	 xMMhbo5jUDlKGlsA8Ogn4zN9eMHMOsyVIKhwwMa05SrqZKDimH6vmNhIp9C/AuqTQsk+B
	 XyOdQ0oRb+OBmyOiuxgii7+lz8KZVX583awp1W1ER4Gysn2Yr79+CLFHE/TY8kKbWvbVt
	 2IRJmkjAYu0fs/1J4e+sgFPc8OD+U10k1PLeNt3RP8LABOG2FH14zTZUW7okQkH1TTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=cgQeqw65Kn5S9IgIaDgYxHtcPvV+67RLXYlUY7LAYRc=;
	b=FUE11AWewy14kkvPuUhSAthz7PzlMIVra9yttmBnPWSf5x9NyviEJB6vrTifzqKRSAn4
	 BTQBX7HTKINlhySWUxdbjOUiNTfMPQwMuvYJzGIP9HTQTUAlrw+mu1iq6PwoE54qQZcO3
	 GW7n17i9jVcqnWdfPeMwFmAHmjiCtURbVrIYcwnujjEPmgN6VbycKfzrf4jcHzxmAVNGW
	 Sv5yYo+YDcekzLM7NfeOupf3YMfaqc2s+0azyAMX7dCrqv3vlM3SNSeiciF9oqoSTD+6m
	 0cydVztNYWJL+Sb1d+5y/BG60qKviWKnoC/dlFc7rSAiFjo89tvChz9+tyMwl12cOYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MYSb+U58;
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E3CF606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E3CF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MYSb+U58
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3ab1e5a01a1so9517071fa.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:59:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796209146; x=1796813946; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cgQeqw65Kn5S9IgIaDgYxHtcPvV+67RLXYlUY7LAYRc=;
        b=MYSb+U58fn1m9p3bBW8Ah7Wsr34vCmGTe9hsRJ1CsET50s1r2ds5hCeFVMAk5pFYPe
         pX0sNR4dJjsv8fHsiIYbJg64XVVHqDrjssYOL/DIwi+Ff2GZoCP+eaxx3tac7a2/rC1p
         99SqhkmndotpJq+edBAwhYQmTTTd3MP6jDoHC/y38OeBUtRs3ddF63dXzdW0fnRrIy4M
         2/xj6sP+i6Rm8XedgNexijUhh67t1ZjRutDz991nwT8UQ8pFlavB+9J85TrSSwGXONVg
         9YyUFlmuQuOVLMJST9Ar+VRbIXCBXD5rQjBFzfbtF6ctlAd1qfGlfHk3QZu9Q+T50W/+
         I4rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209146; x=1796813946;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cgQeqw65Kn5S9IgIaDgYxHtcPvV+67RLXYlUY7LAYRc=;
        b=FRhuLcN/aiqgZU5tX/+MoqZ6zO0Ui7gC7lVMvBVpkU6susX8uKmxJPRHJfJMQJ9gAV
         V3skQo3GLSEZzfefsf7qi/fbWRQa2eIUNt//OXnh9WhMoifrEb/4Mm1Kks5VAF2+Z0uG
         4C3cMnq+4milEBGg1Pv/bZwegAIXtuAB91Mk2YNUsNzWtGs16+vkgHGlWMP1s6reylrC
         yJRZlBG/vzx5cASfg0z1y1oxbbUSGm8+GFbSVDqM6O/Z4IF2dz+Ur/hpknqhJL92Z5+p
         FVji9Ydr/e5uYTnxtvmmzC2SfxiKnfIM60+TkXfzw6lbGTHWHoQCV4RtP5R5MpB0t8Em
         tAWA==
X-Forwarded-Encrypted: i=1; AL+hErHjbWKz6utdoktoEcqtFa14EnmeoBtMPM4hkM/9BitSFlxNrTyK2gN3Rw4JINC2SW6lfp1D49JtRy5x@vger.kernel.org
X-Gm-Message-State: APuU4Z9hhcaMaFOJlzQycvLVUGp6mtb1ztuvXYherpMAxk3lQYZ9IlJy
	SHu2VnyZAAOSr9Jaw4Rm+34Nz2EqNKsBxre/KCU9Bz7Tu/Xy1JLIT8BvoUODsMHyVQn08whqJqe
	CWt0das4=
X-Gm-Gg: AZFdTZfuJk52I4gI+gkOkNfwaqMZ/uodrRBEQmTgnevX7z960VwLQPY2TdyNN1X2UUx
	Ems7HkoXKZmyztkMFAjO/cNq0JJu6PL5MbkYVqwK6hwVDIg7SeGdI5Lge2yhdXnkbw4Zn633nAg
	fdjEgRrvIr4W13KcjzC4aZkxbBubfBqZBPHXV7nGwqtxeM/A8Do04dOaWq+8t9Q4lKO8IoEuoBb
	Mb5v0DDfz8xV3b/LRarEnOnotvo/+1oNa86VL1K6jXrZzeG1FrNTDo18IYvDtq5FoRo6pXeJ3ke
	qDCeG8fdwx9xt4U9pLZyoUoOx2LG9XPDHuiGpeYloOiKXAqlPeiBIPcoJD46wj7XOzdAErS5SJC
	6Kqa0qyFuB/T+FQYV+otUdDQ45ji02zeT1Qam9K3B72iyBwzR+Y5ldHz3OiIGfSk67OOfYlsygq
	/mYI4vL775lomrWu2mfVFlmo5BH2z38Agbl7w6yB604g+PAlM7RQKDZUYMUtwPqvUhQVA33KTdC
	g05jQOnhIcPR/3URNI4kwdoxrsW5yMtNNxzS5xFxVNPeLO0FoMcmjnHBjQs0FUDd7zzqbTE5lFm
	54k39O05PGzmGWLoYXmkXyW3UGs7+agBbzrpiSdi0UtWi4VgcVbcI1/SgvFDcEBhzPVQM8MchFd
	uwogimw==
X-Received: by 2002:a2e:965a:0:b0:3af:c9e3:4cd7 with SMTP id 38308e7fff4ca-3afc9e34f53mr30928591fa.2.1796209145476;
        Wed, 02 Dec 2026 02:59:05 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae805215ccsm94406451fa.21.2026.12.02.02.59.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 02:59:05 -0800 (PST)
Message-ID: <7c929a2c-a094-427b-b845-a7fd7c51bbb9@linaro.org>
Date: Wed, 2 Dec 2026 12:59:04 +0200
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
Subject: Re: [PATCH v8 10/23] media: qcom: camss: vfe: Add support for VFE 980
To: sashiko-reviews@lists.linux.dev,
 Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-10-a07210023c55@oss.qualcomm.com>
 <sashiko-outbox-245405@kernel.org>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <sashiko-outbox-245405@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 12:14, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] media: qcom: camss: camss-vfe-980.c duplicates camss-vfe-1080.c
> --
> 
> commit e20213dde33031da1100287d82f158904f28c1da
> Author: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> 
> media: qcom: camss: vfe: Add support for VFE 980
> 
> This commit adds VFE 980 hardware operations and attaches the VFE
> resources for the SM8750 SoC.
> 
>> diff --git a/drivers/media/platform/qcom/camss/camss-vfe-980.c b/drivers/media/platform/qcom/camss/camss-vfe-980.c
>> new file mode 100644
>> index 0000000000000..47f6c18190acf
>> --- /dev/null
>> +++ b/drivers/media/platform/qcom/camss/camss-vfe-980.c
>> @@ -0,0 +1,213 @@
>> +// SPDX-License-Identifier: GPL-2.0
>> +/*
>> + * camss-vfe-980.c
>> + *
>> + * Qualcomm MSM Camera Subsystem - VFE (Video Front End) Module 980
>> + *
>> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>> + */
>> +#include <linux/interrupt.h>
>> +#include <linux/io.h>
>> +#include <linux/iopoll.h>
>> +
>> +#include "camss.h"
>> +#include "camss-vfe.h"
>> +
>> +/* VFE-980 Bus Register Base Addresses */
>> +#define BUS_REG_BASE				(vfe_is_lite(vfe) ? 0x200 : 0x800)
> 
> [Severity: Low]
> Could VFE 980 share drivers/media/platform/qcom/camss/camss-vfe-1080.c
> instead of duplicating it into a new file?
> 
> Every register offset, client index macro, and callback in camss-vfe-980.c
> is identical to camss-vfe-1080.c except for the BUS_REG_BASE addresses
> (0x200 / 0x800 here vs 0x800 / 0x1000 in camss-vfe-1080.c).  Parameterizing
> BUS_REG_BASE on vfe->camss->res->version, the same way camss-vfe-gen3.c
> shares a single implementation across VFE generations, would avoid
> maintaining two copies of the same code.
> 

If so, then this new file shall be removed.

-- 
Best wishes,
Vladimir
