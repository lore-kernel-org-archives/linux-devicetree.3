Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845636;
	b=LMGKWIvdJi/+e2J9JWjjfy6HtaiGPoWd9gZfR29coR1HL8FIAWTvK70VcJv9ODCYaBo9
	 30nOG638LkxyDq5FGxkxUnAsS97Quy0TMM5ySZjzmYK3UPf0j6JZVcS4UYvHY3JsRfB8l
	 s4nOft6WeuDxh2DK6DUg148YkwNFgyvSNfjMiq4yakB6CEstTSbPAMWrVfr7LxVvUP8GQ
	 i5tkARw+7g2g9cCU1LghMRXE2wNwXQAl1VeyU1047fTypsW/hqx903ESQzK6GesP6BLSE
	 5DVWIwY11s6Q3FXQmq5JAow8W9roAxTEK3X2+KR054xtlJ3HjxwoVFyUCtRJBmzNBtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845636;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=t44xtbgDR3DvwZheyL0FPgpuRuw+fB2cGqp3e/MarBI=;
	b=ZwQwMM9sjWRIHKKCl4PT/HI3Hz2QmnfWANLoH7xPT15DpXTDsWlvW95KeickXmqT+lMZ
	 IlPzKOO+sZKjASWoX5iPO0GDyhCnjbO01KQ8DR/i/WxPI9IP8TjGWIp92RiXpb83/0QjP
	 7VHjwfF9IOVysWzYtu8LViojVQEEtFnWxVj0lx9z1rAbu8vzscpSX0QhJ/U/hJhJ2Pc9A
	 brUO24eMFkqQrCMq0g0GDWmEImLiusZmzbHvRNgQSQaaN027ionzPph3wrjotVHskdbKO
	 JS9oQcz2FAiCYJWr4je8Q0KAIYy1lqQ+iMwv70Ytmjl84K84feiABi0WVKeay6dtmgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ws3USWkK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hKTMO6PM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C84AE606A332
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C84AE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ws3USWkK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hKTMO6PM
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pn9l530713
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:33:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	t44xtbgDR3DvwZheyL0FPgpuRuw+fB2cGqp3e/MarBI=; b=Ws3USWkK76tcPsl+
	bbPKzyPr2pZERLykr9APTMVKkp/Gv0Nc6//HzGVIzltHcF5c/P/BaYwD3hySTLeh
	vMene0nanCAX1OTrzp3S8+84qjRHOPSP8YgJbFNK8MhhzbFLsXVTVWacKFthPjKI
	BbOnZ8TfRN7HdHpaNVxPjl6evaHnRCx2MEzLnMKoukoLJPIq5uWRfF1cq1+bbg2I
	0TD2f43xhzykxNAuJ+y+gH/Y4F/r1qPL4CiNbqrO1mjNVchAbcex/sD0WnQBqY7/
	IXXCr6rFOuNlOYYkt9PFSa6BygllIWUvT7WnhKoagf5WJXjlHxPsBC8OIwN/UW0Y
	bpmYWQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rgk69-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:33:54 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-923f587d5a2so7253476d6.3
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 01:33:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797845634; x=1798450434; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t44xtbgDR3DvwZheyL0FPgpuRuw+fB2cGqp3e/MarBI=;
        b=hKTMO6PMay9jNtXskQTCJl5z0D4B1cuh2L2etO0muEnsS7Gx7TFtXjzhfLXr6u5l2x
         kSMtu7CHtQj0scwX5XWm8lgl+eAKooNPQER0KA35fDhKCAMz+f9xiqpZ3VXf0FtEecwZ
         qq3ZgM5Kd8swcWnaR/ad2vhRYSrBsFkq2DsxajcP8PFR2k9YDcLnR+2U3oaVZf39hsW0
         1Ft9gmzwKh+gMAmwfRPQW1+bUMWOiAlg6RZl2+wXI722pAN5ypMq+tr/bLRLGgSeyqAB
         vdK9YX9HLvnWAzU55DDXUa+IIj9KoHqRwRHHP1r53LZz1z6uoxu8SB3le77IJfQlYMx8
         BZVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845634; x=1798450434;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t44xtbgDR3DvwZheyL0FPgpuRuw+fB2cGqp3e/MarBI=;
        b=odT7/RMdmn/1kwSMiljMAi5A2ElhaVMRkKyqjzqXkMpQa+IejQGVtBW1XIBTHWrl7v
         3KYKz5uFNsTICcmw/8gVYtVgq/0gk1WuJ6xFNdnOCRXdTOfJ++8X4gGs7U7KP2cGVj8v
         T7Cb5nT40+I8RaEAaYxVIIx86w+gvh7HE9MnLumcX/iG9zJKJ7qL8iKnZe0J5DyYYg14
         4BRM/cJOkWORvBRza+kkkNuDH8AVJ0cjzpVnGheTo9HTcuzTFkeNEVzvaDQsUUt7h6ZK
         XPMtXQvIgknYpwVq5LQKieKFF4Ab8pXXeCWUAouQllbnfzvzFwprf2ObM0DTvEIZGgHm
         0FHA==
X-Forwarded-Encrypted: i=1; AL+hErELr/S88zju36NZbyrv2HjgxlJdDvbxnPa8yuX42YfJd60Uldemt3c8gOWgNh+eHlH535EEbKxiOAg5@vger.kernel.org
X-Gm-Message-State: AB4q+uHalMUTPhTcAvFQOgUvnOfZ9TkEA+TEkHS+h2gBZH+TiXPEB7Kp
	FuMCDcQydio2h6bN2bzZGy6SNzMg8iRXShoIHIyDsg7P+g/FlD6Q9Jv/I1f08pqFS1HPW+64nnV
	z+idz1QIrPRrxYIZvFqJwuxhFbZIdsPw2JHJ3Pcgo4yRw/6yEdAoApCNOWSuHMNpx
X-Gm-Gg: AZFdTZdO9cDgNrmV+oo5I3CvoiM1HMC4WFmAOSoJ1afBz1267yeUc0u8HBlHgOG/UDB
	v4hTp9pGzSfsQLkmdADTOptRbG47p5DlORMbAqZnXRXUNexvMFh+ET7ePrO5s26q6Cwe1sv8xjc
	VesaS/5hU/hPxOqdedSweyzlIVxR7hs0Bf0ZI5/SazIHnvz4LjlxD1KrOHc7HIqii47tQW8NiNw
	wfyPTNbpxA/WxUnAtilSsuqM5/CwsUxbrkK8My3PGr3kDR1NC8pgqhVgxXSyQFVw3I97mrX7XDF
	J5P/34cdM9yu5QWJNdmEOifHRzKwiieE6UQpHaX1YTCologr3HJpFY66rvOm9jtW+P4XzV2qTjh
	QbUZ9owEk4V6sex8XP+p2J75vCIXdO+MHhuKtZ+fntemuzadpIAzcca/8/P28eSdPyjzfYsByZZ
	LbEhe+jw==
X-Received: by 2002:a05:622a:578a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5606a3cb5e3mr148717211cf.0.1797845633831;
        Mon, 21 Dec 2026 01:33:53 -0800 (PST)
X-Received: by 2002:a05:622a:578a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5606a3cb5e3mr148716991cf.0.1797845633346;
        Mon, 21 Dec 2026 01:33:53 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f292csm164280266b.31.2026.12.21.01.33.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:33:52 -0800 (PST)
Message-ID: <add3f537-0bd8-43a5-965b-5db8f9f7e1d5@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:33:49 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: sdm845-oneplus-fajita: Add the
 battery's design energy
To: emcp@enser.io, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Rinat Muhamedgaliev <rinat.muhamedgaliev@gmail.com>,
        Hex Lindqvist <hex@freenixos.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261221-b4-fajita-battery-energy-v2-1-1bc32074e754@enser.io>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261221-b4-fajita-battery-energy-v2-1-1bc32074e754@enser.io>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX8bz/R94E4SX/
 iQRnyAq3Omeum2qgFIczLaJ63jq211VYE39bjx2YaTy09roVtBmXDtL0AuLmHu8uj3MsJzaNSz+
 xYP9Osotuo2VCumgHp85zBAOU2QMxm7QtSTmXDPrEmY4bntW95qOkQDm/0wYWPWoLwGpPBziPPv
 IM1YF05WP85IzIUtijSEgODqu5cvtLwzEKhtzi+GL3dVV0Blgbox2PcOlzgVZOtua+0ltRYT5g8
 23QXkbe076AYLo6Z1Pw73vZ2mLz7yqauIvX+qZIMc1knYEMC/5er1bKY/MZqxWBmHg9t5usvQn4
 iaR7a8EoB4IrUNMWQpNpExnX5GzHIBgXQo7Wyp5uQ9WgvJaaeHZi5KvIkY3T5SiJO4OYPYN27YH
 Ldz66f/6mnzigqy9HQH6VJkkUWgLSZirFbDq7p0XnUdTeYXAM4vDgpVNN/w8yJmSUS/T9OUpLbb
 TpeddlTYhCEataMM1EQ==
X-Proofpoint-GUID: eD3D_WdGv8CqDYZdp0F6u_Zuj-Xpupvg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX7R8X2JYQg6+W
 KN6ru3iwht7WaYIos47WEKeQwlzviEG01Xg33/IpLzvlj64IDLWmw+vpgpC6m122/mj3PSyiPUe
 R9t6H9EOh94LU08We8+HcCpAucEaM3Y=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b28f282 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=-g6TWQbGfQ0PwCr2dYoA:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: eD3D_WdGv8CqDYZdp0F6u_Zuj-Xpupvg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On 12/21/26 8:49 AM, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson <emcp@enser.io>
> 
> The fajita battery node has charge-full-design-microamp-hours but no
> energy-full-design-microwatt-hours. bq27xxx programs the design
> capacity and design energy into the bq27411 data memory only when both
> are given, so it programs neither and warns at every probe:
> 
>   bq27xxx-battery 10-0055: missing battery:energy-full-design-microwatt-hours
> 
> Add the design energy: the node's 3700 mAh at the BLP685 pack's rated
> 3.85 V is 14245 mWh (the pack label gives 14.24 Wh typical).
> 
> Tested on a OnePlus 6T with a bq27411 gauge (DeviceType 0x0421): the
> first boot with this change, on a 6.18-based kernel, logs "update
> design-energy to 14245" and no warning; later boots, including
> v7.4-rc3, log "design-energy has 14245", and energy_full_design reads
> 14245000.
> 
> The code and this changelog were prepared with the help of an AI coding
> assistant. The submitter has reviewed both and takes responsibility for
> them.

The last two paragraphs very much belong under the --- line, so that
they aren't kept in the git log

Konrad
