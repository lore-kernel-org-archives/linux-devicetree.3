Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899944;
	b=f+wFaW8e6O1UxvXUi6QUTlM7PiyA1sLCLgYz9If5XKelXxX1qQgfJGBDtO4YPcN5CgEr
	 j0TXriUwxdcoMEM41wtSAoz50zwC1Hvq86fAx+M9eqqnRze4MVQQ9LjQBBtewtntyfn9f
	 QCyG+G5y16YaVN/cBppIAkQZQ2P1x1YADeDKSzE4/GJnqPdB7/E3v4kdKkxXJBeRMvDpK
	 jde1uPEqmHtVTGUL/OspMiMDKV6xC+IIR4QhkaQnuPMkhkALGSy/XtaFBWXdBNDWGavlN
	 PCW2+PgiPnvw9doyewrOetMqcsYXn+GGRDhNGUqVcWTmChWRI4fy4ALHMPTUiK/uf9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899944;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UPssCOxJdfy71bqaDc9PN26L8fPRM77+yFCs8kdsCO8=;
	b=uO1W4zyxWyDaskqgIV9Uk7IoVxpRFuztqrCa4suo4ULhY5/wFOUbYwPiwdGH1RebZLGJ
	 Bg1Na/udMFx3SMutl9rWFLIQI1WKTyGq+UvjeYhsC3SP5bLnBytGz6whaJuM+e2K5oEbA
	 cAGTfAJSest1t75aZJjVspGqABq0Hm3j6ANzHo81uQYWPHNMYU4kFbEAp5TioFs3FMokN
	 2XzqQio1b9f2V62lLe6nb8+/9+ME33Wc6yWg7a2zk2JZeGPI6cRTu7zFC3E9QCdC0GSpT
	 e3z4/7GqnGl8zgbVTjVBwDKrBEaCSW/+Tvng7dxjDNHkSUETcCn283yWgKVFmDSIlhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NK4qVz0F;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CO0JyxAs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13188606A329
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:52:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13188606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NK4qVz0F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CO0JyxAs
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7OC8S3749394
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:52:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=UPssCOxJdfy71bqaDc9PN26L
	8fPRM77+yFCs8kdsCO8=; b=NK4qVz0FE2sF8InzIUxAV3Ox9CvnOS2hJ0hjKBBg
	d8/QR+0nmTZCtNoyKE8KPUnKuMmsE2gayasNeyaL2bZEP5J6VHVgftbt+HE9eFm6
	0YEtXA3+rlVBIogZx/aPseQ5y8ERRD3gyB8UnXFPuiEf0MqfF2PphLGpxoUDOETc
	GMJxjxCbMJG7Q8Y/yl2VH3zj3lVV0HcBRLz/1c3REWRg8tbNZs5TVSwA3RFYMA3h
	jk2HPSeauMPtHcd5NeYLJWwv7CwL7rO3VMR5Pf3B5xgP1/eGHP+rrbIRVk1bHZjN
	r5qTf1NYR9ScTMnNb6JIW4R0IHERP2VyP4Q8T36pzlEqKQ==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnpgsbq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:52:22 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc10da5ad4so430532137.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 02:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796899941; x=1797504741; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UPssCOxJdfy71bqaDc9PN26L8fPRM77+yFCs8kdsCO8=;
        b=CO0JyxAsp7DjxKNyfGFO9cNan2y2quwLLiPBRm2XcLzZb3pmPA58G39NtVDnT1EaWs
         v2KJco6rww2aBqbDNM6j4QMag6vf4XuG08eQvXRqImP0frdfXUqGqPhHLaTEeAbZeo9C
         TZNCKF/8CUEgWPfO+MHJfcIbkmb4yMcyg1y2h2H7FxXBs0+Y7RGiBIEu38cF+iezy5pR
         w4XuH+VMUUjmUMSHHKidYkyh3osMySVVZHMwAlT/GWHjpUv6PKjYizUTjoN6JHxiq3D2
         4QQpGvTLl/bUQmGRIDOBNJBMILlih++z+kF7RllW9IpOCTBDANhAEMxALb/4HenqjSuD
         omjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899941; x=1797504741;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UPssCOxJdfy71bqaDc9PN26L8fPRM77+yFCs8kdsCO8=;
        b=sJtzmnrrnF/ctgV3U5SvuBCkAk2BBQdTL10wl0yEaRyJP6Ox8ZOvvmAmSl8ZA93WOG
         nuGDF7tg8X7L2t77RFgtev+ZpN6pFe0Tz/KWe9G7LY52a89PIGTffhXHZA/GWnJpNvKl
         MBJ0khyvTNdePb517ldotOlRTgYkK1Xy6xZBnvEqXroOYjfInxNxEQuU7vrN+tuox86X
         rIY3TK91C5gy8Bd9rZP6DPMcWUkTjALotzUWgyYM1PsTd/htVOZGfapaVH96i+Dh5H4P
         VtzMxvV/VqOfFUgITy1Yupa2lSNxaROVfkCJwbYR43BDnpc7EdKk4Nrgdr/1OlKEpcy8
         JRCQ==
X-Forwarded-Encrypted: i=1; AL+hErHHNtKEF5wzBD/lqLRpEs8qUyo56LH3rY2vXhk9yqH1MGCmCBFUywi0sm2WYn02OgF5opjUYjoRxG+w@vger.kernel.org
X-Gm-Message-State: AB4q+uFstzs60Yv64ruSBvcxXEarZ4n8NavhgvouoDfqW19ECZiNskci
	olf5cpohfYBb77K5Yja19BF3ZpQPa41r6iYTpNi4hG9FJBrldkk1aHD4dQi5TmH4Uy/FzwKqrC6
	HscSKyuneMeNt22n7lwAvuIhT3Tqzbjn7F4XmaB1nhQ+B/l/sxYQw6U41eJ/M7gIT
X-Gm-Gg: AZFdTZdEGzYAQjWF16SjQSQ84kUwnLdy1uLEjqnrQjWD05rcml7zdR+V2HwpsdZGFa/
	dYFSqQCJj477kFL0r7bjHGzL0TlNia107hvKbaR0KoaGfy2AL9oroJ3qmL2mfIDYsOzCDi6dXGM
	O9M6wAE4+hLA7N0/qO74jmsCwnBWYpW0rPH2UYH99XX8xVLm+zhOyh6iGHitmmmToCc1VSDkkD3
	4b3idgFg7uAsGEDZmo7Ca4QkdRiudRWSxHNzG0FxPdaDI8WlWU+ykzXW93DIRX8es4G69BLzERQ
	y4rRR4xR5QI7Px7lVEDGMQpzWTOwiID85uvlb6qILoojbiuEr3dTYsR5mTGtCrRXI2jjoyEP+lV
	7dxAMU9wRSZWPsMiJxshRJbsGCQRZG5I4eCCO+1Yz2T2R4unM3Inm0Wy+AoV0fw==
X-Received: by 2002:a05:6102:54a1:b0:7db:320c:8f28 with SMTP id ada2fe7eead31-7db48f9a634mr2965752137.28.1796899941007;
        Thu, 10 Dec 2026 02:52:21 -0800 (PST)
X-Received: by 2002:a05:6102:54a1:b0:7db:320c:8f28 with SMTP id ada2fe7eead31-7db48f9a634mr2965734137.28.1796899940212;
        Thu, 10 Dec 2026 02:52:20 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298ad849sm12221631f8f.49.2026.12.10.02.52.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:52:19 -0800 (PST)
Date: Thu, 10 Dec 2026 12:52:17 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/2] clk: qcom: add SM8650 LPASS core & audio clock
 controllers
Message-ID: <clcwvgjbve4kotgo4zh4tu7g26f5bbt7dvacgffmol36bewm7e@i7zmrsdbayki>
References: <20261210-topic-sm8650-el2-clks-v4-0-6f67aecea077@linaro.org>
 <20261210-topic-sm8650-el2-clks-v4-2-6f67aecea077@linaro.org>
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
In-Reply-To: <20261210-topic-sm8650-el2-clks-v4-2-6f67aecea077@linaro.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfXxN0ZJ00sVSH3
 gnvrDuRlpkgOzPfV/rQG3FBvGxN479vgf/QY74wNTWMmDAaMdOWq3A7CIhH8EMbeiE9Frublizk
 sEFRcacbeILbZ/PSVhKPwXuxgcbvG5pwmPPbv4jzI0thxBnJCUp0H52D05ieal9BaLPJkNT2i8P
 k5qplugZ7ARTkfThj0uw//8UwQjHGv/sYFcWqoCqKP8r/QgkIK3YcGqnk08QToweFQCrMa7bHsD
 heQOxef11hxi0pWO7HSsX0K5bJR3bh+i/Flu/UxJOIu9x4m+y6U4KGyfRu+Y5qPIUoXadxeJqXq
 po17eguHdKEf0xVu+JTQMY0LC15JphHnqu7s+3FHdmTEvEnmzhx64IapBc0MI40KDuXSvaHbblu
 8UpPoW3QrLmBcNUQ3eOZCBWMNmyPa4bRwaaEzr9gQY0LJ/DNcr1ocYBIksEBT72uiQKex3InrWv
 lAaMfXHivIiyBV+U6ZQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX41febvgMg/0q
 4srTFafof9XULUnwbevXaOESot6vnWNZp/C7y2xRroSvEwP3GuOaxlFVj2c9n6KqAdlHzuluV1F
 2EhEsnnOUoWtXXP73PShkK2yQPEF9K8=
X-Proofpoint-ORIG-GUID: VlVSisUu2-RnnEMXD-LNB9bIhl7w1-y-
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1a8466 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=KKAkSRfTAAAA:8 a=6e8CI8tqYYPCjrt00wwA:9 a=CjuIK1q_8ugA:10
 a=-aSRE8QhW-JAV6biHavz:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: VlVSisUu2-RnnEMXD-LNB9bIhl7w1-y-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100043

On 26-12-10 09:58:46, Neil Armstrong wrote:
> Without the ADSP firmware, the LPASS clocks (MI2S bit clocks, codec
> macro MCLKs, LPM memory clocks...) must be controlled by Linux.
> 
> Add drivers for the SM8650 LPASS HM, core, audio and AON clock
> controllers, the HM, audio and AON controllers. With the audio
> and AON keeping their iface clock enabled while in use.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>

[...]

> diff --git a/drivers/clk/qcom/lpassaudiocc-sm8650.c b/drivers/clk/qcom/lpassaudiocc-sm8650.c
> new file mode 100644
> index 000000000000..935e2779a7b7
> --- /dev/null
> +++ b/drivers/clk/qcom/lpassaudiocc-sm8650.c
> @@ -0,0 +1,769 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) 2021, The Linux Foundation. All rights reserved.
> + * Copyright (c) 2025, Qualcomm Innovation Center, Inc. All rights reserved.

New files, so please use "Copyright (c) Qualcomm Technologies, Inc.
and/or its subsidiaries." (or drop it if this is not derived from
Qualcomm code). Same in lpasscorecc-sm8650.c.

> + */
> +
> +#include <linux/clk.h>
> +#include <linux/clk-provider.h>
> +#include <linux/err.h>
> +#include <linux/kernel.h>
> +#include <linux/module.h>
> +#include <linux/of.h>
> +#include <linux/platform_device.h>
> +#include <linux/pm_clock.h>
> +#include <linux/pm_runtime.h>
> +#include <linux/regmap.h>
> +
> +#include <dt-bindings/clock/qcom,lpassaudiocc-sm8650.h>
> +
> +#include "clk-branch.h"
> +#include "clk-rcg.h"
> +#include "clk-regmap.h"
> +#include "clk-regmap-divider.h"
> +#include "clk-regmap-mux.h"
> +#include "common.h"
> +#include "gdsc.h"
> +#include "reset.h"

kernel.h, of.h, clk-regmap-mux.h and reset.h are not needed.

[...]

> +static const struct dev_pm_ops lpass_audio_cc_sm8650_pm_ops = {
> +	RUNTIME_PM_OPS(pm_clk_suspend, pm_clk_resume, NULL)
> +};

Also used by the AON driver, so maybe lpass_cc_sm8650_pm_ops.

[...]

> +static int __init lpass_audio_cc_sm8650_init(void)
> +{
> +	int ret;
> +
> +	ret = platform_driver_register(&lpass_aon_cc_sm8650_driver);
> +	if (ret)
> +		return ret;
> +
> +	ret = platform_driver_register(&lpass_audio_cc_sm8650_driver);
> +	if (ret)
> +		platform_driver_unregister(&lpass_aon_cc_sm8650_driver);
> +
> +	return ret;
> +}
> +subsys_initcall(lpass_audio_cc_sm8650_init);

platform_register_drivers()/platform_unregister_drivers() and
module_init() would be simpler. subsys_initcall() doesn't buy anything
for a driver that defaults to m.

