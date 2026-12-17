Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506546;
	b=nGBJpt1iAQFcEXJAPv7Q+DqAE4xx62PC65SR5OSm2L9WwaF7zSSQb7t18BDbh1wGWZ3k
	 dah4pJ0AQwRZzCtwTBK0Ed2uUlJ1roJEYEwFi52q3QFgnswvj6za6NEka2c9QNam9zbIR
	 9U/ApGvw1mlL6FUFVH38au7+zthRLHAZbNChs2eUZuuNwi6k5rV3+THgTekaHC7djCmRi
	 ZFKCtcIYlLs7fsH3+BAIjuuB0ayOeBbkzTlA+0xF7DDhGRY75O/09e574LbDsGu2jqCHN
	 2arqwTTS97slc7Z708H18iuKBrW8RTsxKUPrs5GGrHBKQUamlSuhe4STR2t7vTUDyJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506546;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2hALhI/AyvXEelheZ1H3/gDfwOuZBVUCsXytISqdOao=;
	b=SjzBCH47uEkv/aJPlX0C0vk3OMBm5W/yT+2otXE/plCZd4Za5ZhU8x+hMKUNvSAR0L/1
	 QrR5TqSO4GWBOhU2hBoG8LhQSAQ3P5s2fx4ubyDeb0knyIqCNoeABgcCRMxyqrVcObBqu
	 FLseSx8j3NBMyFLY5NL4RsA8Hl4ZhQdFwCanzjkYkkXIy9XVFClAAPmFOc8kKmSs/QLfS
	 LI0pTEw1fJt1Fe/9oM6Z+u39+PtG/LkGQmFHzMF2nAN4RlCHDXhKhSGTvrKS610oZTqdd
	 fMGNKZGHikMTD3T4OkClRsJ3VybV0FcXF00mPntLJP4hLaGrrtzHSIXxuPx8DAo2fmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mibku5CT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T4t0DOMt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF69606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:22:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FF69606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mibku5CT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T4t0DOMt
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBB4W52339620
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:22:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2hALhI/AyvXEelheZ1H3/gDfwOuZBVUCsXytISqdOao=; b=mibku5CTFu+odyGE
	9LDXK2DeA9NHQam26/hpgThYTxB9z+eTOkLULO9mB2J8Fa9YIyT4FEF52m9d2xvt
	eupJaXaCu6C6iNuj5rJ7gbBehuGSysUSBpLMAiCgsxKssSCLS3xeyAvpJrnxmd9F
	bpO0SK0cTX6nvMGjhpBjpuAPFxoKLkCwp7oP6+64rauNUAGsiZpazXFxnfqP3hCt
	i2jlQrqGWg7WYKzFUV3zB3Rk2zNLsVRzpgLcAaEq/Weoon3Wt8CfmeGIKTyoe2gZ
	yPPWo7lVjS8xbMIP/X5BFn/5fBLZ9YN/fVaNeK9gWzK00F9mFTHR5pfwxnoXd7VP
	AKML9g==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cjbtf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:22:24 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55ece5baa1eso1455651cf.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:22:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797506544; x=1798111344; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2hALhI/AyvXEelheZ1H3/gDfwOuZBVUCsXytISqdOao=;
        b=T4t0DOMtdG2Fa2rsUUWLXT9K5ZhHnh1+cE7v/aN5Nvo1v8FIFflZo0GjT3qV+xJXN0
         UQJfy18mcREWjTHyfgHV03fqwaOdFHkaSULg5NHmkZAePOdRj5ISEkILIpzoozfDfoy0
         wQIM/pSlDiArlcPO93WjnDjByaaSzQjRtccRXdvvPkK6j88lqq3/wQt3BbThcJ2aqqZg
         qU7Ron/zs0ApQBY8Cqz2HxDlZVwbNYQEXGW8zC6rZzgFIdAyqER6ZGqvR7nuLySRARKY
         lia450M0n+1Ezz85mAsbK7QYav3co6MpnMPZxtpQF8YCq32lHdDAZtsTUrwdpO8IdqQF
         4Wcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506544; x=1798111344;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2hALhI/AyvXEelheZ1H3/gDfwOuZBVUCsXytISqdOao=;
        b=P9vTkYXS2onaWIOi9znkfbM5+ZL44OtnlP2bCfP+LVMIguFHLVGBz8EmzGfbkb6aJv
         wEpreH3gBVHAec7Iu5DEc4dU7UU6FxKPtejeTIYoxMufGWdRnSxqg5lQQk8Itj+2wNuQ
         4FPawadp3y4hJLrqT9xKqVhuQFL5fQ4t/m5hsj7ZV0Ee+410R7Cs4VilidwnLuPvqorw
         LQSBfjgfm5cJQaajqu6DScfIEKtr8sZUWR75tChxn8w9aWqB5/x3UeTA1e4XWuXt85gl
         n1V0VnW6mUq6UxyIzYI0umynYSFaBggB9GXhJl23vH7GvFF2R/ssn9GmLAq5iygKbUt0
         l8Zg==
X-Forwarded-Encrypted: i=1; AL+hErHKpx2n4o7tFoqZVfGTsgolTS08+9Soa9aKDK7/yyrezuUp+myYe6mpoG3/MkMQgmLucd/WGdTGatxx@vger.kernel.org
X-Gm-Message-State: AB4q+uHq2vCNZkSKBo6CgETyEkUXr+J/LhMgDxP0b9Zeqal+XlqQPL09
	vFuS33wxDKToD9/aUjjgYrx3sOTMLf18z6AuMTbjUoMeSAaS5QJwYfASOzJZ12w5vK9Dx0yXCRK
	xvCamysdU0ZrWJb80DNuJPX1w9ERJoG5yflQ3YJm70I43EqdZUsx7+g9KY734TyQl
X-Gm-Gg: AZFdTZevZr0t2ZBM6RYNrvNdkml6DhC1N2OPazfpHGKRKYnghVeGOHIBlbQhDn8v7ZE
	dwRM67OnBS0rOoY5pSm51DZnxaSVf+D7foNSOsO4sBrpD0eyOCNJgFIvluRVbvTPSL3ip/4D4tp
	jCwXWncgkVo6cO8ylEZfcZBkxliMoY2mF2diUirEvJb0EZsLYS8YiKnF8ZXPRN9whWbbxfJZF6X
	aK7X2121urpkd/Hc44A1o2vmnh4Ydg38GGG5p4vcSzj0TepYvPuxad3jbZr5qQu1WBlsE2V8ZsW
	FnPMRfAgpVoWoQCKHqsBRp35liRvE7+b/uqM+95vPZWkb8Yhhrch7rCmRIlmreepifWbhYElI/9
	G2LS8SbUh49GI2mkEmIQV2cA7lclTCiBgszi66cDvwLAb/Nf/iWQuj9gHvSht2fBTojYYjjMVBv
	gn/YDCPA==
X-Received: by 2002:ac8:650d:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-56050a4a54fmr23235471cf.3.1797506543710;
        Thu, 17 Dec 2026 03:22:23 -0800 (PST)
X-Received: by 2002:ac8:650d:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-56050a4a54fmr23234991cf.3.1797506543181;
        Thu, 17 Dec 2026 03:22:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8fa90f3d4sm2102913a12.1.2026.12.17.03.22.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:22:22 -0800 (PST)
Message-ID: <2ab3a3d4-1b2b-4db4-9879-46141f2bd6de@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:22:20 +0100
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
Subject: Re: [PATCH v2 4/6] interconnect: qcom: add MSM8998 interconnect
 provider
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vladimir Kanishchev <grenudi@gmail.com>
References: <20261217-msm8998-icc-v2-0-b1179274bd6c@oss.qualcomm.com>
 <20261217-msm8998-icc-v2-4-b1179274bd6c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-msm8998-icc-v2-4-b1179274bd6c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NSBTYWx0ZWRfXwzcarj6j9luh
 whXCckIZ4ZPe2W/hpt2JPHw6Npvw2fczmodycSmNkmXkTrHF32yAlLwSiyQIYmkXnIYFfiYqmXT
 wYR/9OHAPbF+SPDygcLq6P+bHyZ+D70=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NSBTYWx0ZWRfX21S31hIGFfX7
 a8Vg+9pjbf6Kc8gs+LX6OPD4GBAXwzu9jUTwZHWr6TIeFSujVgPLH1Nh2PsmoM9heg8jBXssGMe
 dwGkvx53lJeU4r+0G7eBc6nIh7k1Ceczx7YLq4vI8162h72R1VxvnD9fGql20aX2eqW2INwXlT3
 Uc2igIEJ20oPwOgUnE9pF4gvzLrnbmNj7egU38oVmy0e8Y6ATRHKXTWOvqoclhQbFUaPIrnvnne
 Eru95FZht0PTK0bFG1dilFFqvWQrvoFnkfy9BGH+YKR8f/KiX0GzFIez6naBcXG8IHV/TMUp0wI
 p6jtRl9ww7+gz0X0HZHzvyc8lxZ/5xQm8AQYW/b2yZHS/yyQYkguHUZ06MsV+4YSSTD68SyjYGB
 rky4P9Bm4PkV5jiQQVWnDvgXmtTG+G8YeYZsm49wl5ASf3vX/1ktOksX/hiUwGzuQy1opBjVaUr
 Wze5eXKAXQjacgnoPDg==
X-Proofpoint-ORIG-GUID: eTrsAy455twU7_U22GeV6roqXpbRXfGX
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23c5f0 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=KKAkSRfTAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=to9PWu2TfOAR31G0D60A:9
 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: eTrsAy455twU7_U22GeV6roqXpbRXfGX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170045

On 12/17/26 4:13 AM, Dmitry Baryshkov wrote:
> From: Konrad Dybcio <konrad.dybcio@linaro.org>
> 
> Add the complete MSM8998 SMD RPM interconnect topology, including all NoC
> providers, global graph IDs, local onecell binding IDs, QoS configuration,
> and RPM clock resources.
> 
> Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
> [db: add the vendor bandwidth coefficients and the CPU route to PCIe]
> Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
[...]

> +static struct qcom_icc_node mas_crypto = {
> +	.name = "master_crypto_c0",
> +	.id = MSM8998_MASTER_CRYPTO_C0,
> +	.buswidth = 650,

LLM points out that this is highly unlikely.. although downstream
insists this is the case..

Konrad
