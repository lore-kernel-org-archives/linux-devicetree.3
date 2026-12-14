Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252663;
	b=cPMjJCO2Lm1pDvwnTTiXm3pd5dXgn+IxZ+hYN7S0CCST3gbD+qDX2b3altDCdkl4uZ91
	 JbJlzLlDqZz0NL/6ifJz7j9NHHsjQifRS0OE8B4hzmVaROh7fKOiIMF1OFKRfaAzIAOqy
	 cBIPYsPL+Bi9/GvTLlDoUPQfbG+EDwAHinH11HQFFUstNZBlrknHC9IV4ckkpJfSkbuYk
	 0vSGWtDquUh5IbZEwsMUztHYGxO78AGRJvuLB8DekQL7M/n93464MX0X8WZ8iU7sUNzFU
	 4mXFRtxI1TXtC6+GdDwHoWjngFhUfsqXgF8mkMg976AOcT0JdLQQKU/3kPbx98vFZ9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252663;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lEmPKY4Ai0ZIGU43Gz4A5cAv0LZLR32G/28MfZg5hbY=;
	b=x+MLssdCQAxLkrrgFB4Rh7g04Qr7SOB3rh26jpWeV6wWU4GPIHcJAyVaWN7kxSLAKBrJ
	 +PHOiLUL35Qk9Zp26Na/PbWR1/S8Q8wfWIkF8J4IpAN+T8luKgUP4Mw7fh98OXrydMo3F
	 qzfW5yNmR+f4wjiU5v6+xkhanW/e0U6+nQZZRoGVAXCeIZFQKc9uQLKAxpkvFCcs02rTg
	 VOi8jMAhnSohrp45Jtn73wwoqcYT5FhtNOMrrNIUTqnlyp8kwaEkRRvMRhLN5Izu91q++
	 52mqYonkg7EE4k+FG8oACIZ/x3Su5DmUCYmPGcGKvHkY/3y0AimQKsG9vgCf4iuaOLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R6UWayha;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WklWMXgV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F868606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F868606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R6UWayha;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WklWMXgV
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHPZ81995204
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:51:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lEmPKY4Ai0ZIGU43Gz4A5cAv0LZLR32G/28MfZg5hbY=; b=R6UWayha+zoEFmZ1
	g0NFrR2Z3cGc5zMwryiQ8NE/12n9snMK7lK3E9SmNzMhqX6yBBZbNcG1aphkr1BM
	TKZZC4weBelVKfi87TFcPetn7l4TyqSDjtZ2aFLsiLB1QbPFVpz6uAJ08dpR2WUZ
	WtYZibEQv7uyraCZUft/L19XAjhMh7QRjSUs0/x3YTSzV5fpE4jONDs/+1nFJCSd
	31nFam3+JjP9QnMovJacMoom21kbDpN8BuTaQzw2eHba7zeU0+B//P56q97y9NOU
	mqGqx3SsO2wi9wnRaReS9xs4zuhnXpVdEqe3MN4rMbMfFXRXcKQfZAXhFptpWy/U
	XD2duw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw11v2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:51:02 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5363763b556so54933451cf.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 04:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797252661; x=1797857461; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lEmPKY4Ai0ZIGU43Gz4A5cAv0LZLR32G/28MfZg5hbY=;
        b=WklWMXgVvk6BVfZSMJObezZ5H0E4AyC7qx6V0DTsncTNHMvpOdp28MeaOvutddX3v9
         No5wOgUPE1fnowsaCUlN489DJ59omeN641q9y0YyYbR64YNlwdsgYhnqWXGN/vWwOwTv
         4ouWwQAA3AIOvrHqopN6HY/xTSHycyGnKCTEWpXT+RqQSF8HP5JH/nnq7s2RPNanUZd7
         6SeAeEqJZRFm2+wJSiq9t1xG8cxpo+2ULgXMGWLpGw9FWOhkBblS9pc1Sh55KMB46yd9
         sEqLL1uoM684a1UnbDrovlCLUCrDdxSDxL90guw++cTWZRER1AxTHjyWAdCpQJDr9O2u
         5ZTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252661; x=1797857461;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lEmPKY4Ai0ZIGU43Gz4A5cAv0LZLR32G/28MfZg5hbY=;
        b=HP/zZBtrLEQSxyCxugsHLslWTojv5Hc3C7mRiYnT7CgOwtGACXNRhW0fqoGLkYw55A
         q0+96GVqbD7kkgOXZsUX245YninLSvI/Th6ZdeTcCIoWpFAb6PFbbP8uYlSXmzArKz2E
         4W74TJAI0lyqIHsbhMGx3THd1fKcM7bqYUQSVlSLTiKfYXTrp1ClS6q65FV2D3pOL4Y9
         va+2IECtSndoN5fMJ2Jaahb4dHTt/tJzEnGF0YsQIC3vL787aqWx8+UzF3Nk2zl5AuE2
         RHGBasfJ0SblrF+UQdi6H3LbXGuXzLBicSh9nFUQ4LFtCtjXUwdAwDkJ1EDWCmX/JzWC
         wQsw==
X-Forwarded-Encrypted: i=1; AL+hErGx8wFn+EJ2VZziv27hgq+WjUwhJg89Rne+k8Z/orQJs6huk42Uxrygl04ZF6WWm/tia4rqDQrg/hnP@vger.kernel.org
X-Gm-Message-State: APuU4Z8qKO3gdY4Vcv+W0erZJJhrQ7NpwGr9Q7zyhCd6hB+GU3FpU7Jz
	Qfkm5JULu/pyRdLMGK5OzTasXPld/HtmbXpeb9779geEwU6kgVtbhvm8cmc3yecaXpnDoBXpJbX
	x8eLCjuu5VyXYv3L4xFlqCDL3ITMr4K664Yx5iqPpv3Q08YC++BcI/Cxm9LHCWWcK
X-Gm-Gg: AZFdTZfYBw4RBXTxTlz3FAPJQhf6j5GroTIndQohSakQZ7kczEQKdnvO9sTvydAQfOn
	E5vrX6npej+2ojBNz8kb6nvSG4ouKMSQqb9km1joV/yrhZXU1wfD7b9jmbZ+qkVJFxrzNnbgxys
	p8yQc/WPHdG5n31u2siBabRL3OpC6ETROEAgqfJD+ZwvYrgRast72UApkfQBCqAsq9Im+vtefCw
	dj1tYi7ALwTsDF7bDD+0nzCRuEFj2uDBJ/60cCSYb7DENtIa612FWSa6aY5A+ediZ5THmpIua/1
	b2WNIxenFyJ6cBTpiaW3eG/JkFiTrWzoJjyC23fOvkDS6SfqNJfRJ9eOHGQQsoIIukL9faBKzjN
	bgNUDXK/v2XXyqtu+eIjuYprPxysaTIgBRHQoTeQaPgI1PtJ1eKDkTTfRK35YL0r3HHkOEgaT
X-Received: by 2002:ac8:6549:0:b0:535:84e7:59c9 with SMTP id d75a77b69052e-55eab407379mr115708451cf.0.1797252660808;
        Mon, 14 Dec 2026 04:51:00 -0800 (PST)
X-Received: by 2002:ac8:6549:0:b0:535:84e7:59c9 with SMTP id d75a77b69052e-55eab407379mr115707951cf.0.1797252660236;
        Mon, 14 Dec 2026 04:51:00 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc393c6576sm86495005e9.0.2026.12.14.04.50.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:50:59 -0800 (PST)
Date: Mon, 14 Dec 2026 14:50:57 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v5 0/3] Add Qualcomm SPEL powercap driver
Message-ID: <ob3igj6zwau4ktbae5sdmxb5b4rx73bdhbafevaeovfd5vs6tc@e7npn6muwroh>
References: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
X-Proofpoint-GUID: 7WAFH-IsmBAP7RINpQd7T_z4_v4aN_Md
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fe636 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ZRyPzsjdNf8icVi3EJYA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: 7WAFH-IsmBAP7RINpQd7T_z4_v4aN_Md
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX22ndsPWbBPwi
 dA+j9MzkOpZkWZvaPnACBBJ7xn4Ggqo7TQqfql5VxINHeOBTIPKmGFVZ0uybQvydHBwhYL4yYTJ
 rggk1Uns4apVbaxM4mUznDWjiuxUYhDipXQNS+IvVIs2dj6uG1k3pZEwLLsflti/RfJLUEK8w4b
 Jg83+3mCLE/odVnFf8bJciIzQQch94l2pxz5XsxoQ7rGxG7V32FxuOLPx/iOxPqYgmAPoK52AiS
 SXg9fQl3uo2aGC7VHkipS272aW1ho7v0bXnABZRFhnz9sWxlYNq9yv8XioTu0xAEka6AQALLgcr
 FOH5G6oDtPSXrJDqfw362Pm52yKYjYVLZbzzhCc1yT/smtaptHuRp0iqkpBdOBlfF2AMmD+4IOh
 bs3CR5Bbj9nujdxFN4U55daF+rTMlU0eRpleOIDHtreG9XnPmDNB4RA/5yEMmniPGdIuqIYZaEk
 z+A38F8b5qN+Q+l/dqw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfXxnbI0jFczBdq
 SQYUGU8WPK1gY0RNE+lj9LCUssxdJHdw9d/im6OhCaJR9FHRKHrZz74wlkE7xdzRhR8xMY/imGd
 OFXtTGl3BPyryKXi7fm/IQwYF4mtdmU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140051

On 26-12-11 19:48:46, Manaf Meethalavalappu Pallikunhi wrote:
> This patch series introduces support for Qualcomm's SPEL (SoC Power
> and Electrical Limits) hardware, which provides power monitoring and
> limiting capabilities for various power domains in Qualcomm SoCs.
> 
> The SPEL hardware enables:
> - Real-time energy consumption monitoring across multiple power domains
> - Hardware-enforced power limits with configurable time windows
> - Support for up to 4 power limits (PL1-PL4) per domain
> - Hierarchical power domain organization (SYS -> SOC -> subsystems)
> 
> The driver integrates with the Linux powercap framework, exposing SPEL
> capabilities through standard sysfs interfaces. This allows userspace
> applications and thermal management daemons to monitor energy consumption
> and configure power limits for optimal power/performance balance.
> 
> This series is based on top of the powercap hierarchy patchset [1], which
> is already part of linux-next.
> 
> [1] https://lore.kernel.org/all/cover.1793666444.git.daniel.lezcano@oss.qualcomm.com
> 
> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>

Tested on Lenovo ThinkPad T14s Gen 7 (X2 Elite, Mahua, 22A8S0070W), v7.4-rc6 based, SPEL as
module. All 13 zones register and read fine; cl2/nsp/mdm/dgpu read 0 as expected on Mahua.

Same wlan observation as Troels/Daniel, idle, Wi-Fi associated @5.5 GHz (10x 1 s averages):

┌──────┬───────┬─────────┐
│      │ AC    │ battery │
├──────┼───────┼─────────┤
│ sys  │ 9.7 W │ 6.7 W   │
├──────┼───────┼─────────┤
│ soc  │ 2.2 W │ 1.4 W   │
├──────┼───────┼─────────┤
│ wlan │ 5.0 W │ 3.4 W   │
└──────┴───────┴─────────┘

On battery, qcom-battmgr power_now reports 5.8–6.1 W for the whole laptop (display included),
which is less than SPEL's sys alone, so the wlan (and sys) energy looks overestimated rather
than real WCN785x consumption.

Also: max_energy_range_uj reads -1 on all zones, and reading wlan's constraint_0_power_limit_uw
returns -ENODATA.

Tested-by: Abel Vesa abel.vesa@oss.qualcomm.com # ThinkPad T14s Gen 7
