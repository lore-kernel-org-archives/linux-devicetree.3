Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348370;
	b=nnCzDffsDMeRRBIbZOy3v5D6EFpJwp6EMCSCTe4pWgegwfO97MPql2jLZQBGeprtACdE
	 aqlSPcN0cSrJsbS5GybBUdv4gO+u84QzVrvsFgRErpvp/4JmN3f13JeQgYAibjZMulBCO
	 h24i9JE8yyKmPMuAR1GamMkWmLpSRG47DT+X+xhSdGSEm3MzLqM4FvZRJrA/fPeksV3oF
	 s6eQlsYpH51L8B+R0zcVjRw3EWyTCd02ah6G9/hDQCVzwzSTDh49mKX2DXfo+MCcGx/cV
	 WwiRkPj8RVLTXae2VzwM+PY/1WoU5WlOWIVnXaGzdkiJ8boLLAqJJ5dKLY7YKoAimBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348370;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=;
	b=3kDP1O8yy+a+IguEk9jLnVgfdNYxiFcGfeA0nEwZlH4rPrCCLAUIE3wecG8xFJEfldoT
	 VwuHl3kbkNIOt2MpkEYTBD7lsFtLrk7+TDGXr6B4JUbh9EXDiaDP/6r1wRSSvDaWN2DOo
	 TNWYagokmNpwfee2qK48ynItuMf6iCmv1HtgXaghOWXbrnmy/5LRsXrOPIlV/Ic0rB52J
	 pJRICKFfSPrkjgLLkp2xzcMFnZ6zNrLjRoCRB3bNPGJl88vGQNUdVaJWxV8iTn0D1462W
	 wGD53YbJwDnX39yia4ZRaiAO3S6fWuH3CZOpTSB73yexm0/fvSEYXFHKuvK1tM75PPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lYuZIYXm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IT2wqEZF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B11606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3B11606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lYuZIYXm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IT2wqEZF
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD25UF2573072
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:26:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=; b=lYuZIYXm9bGTCUL2
	lCTMbMFgPFDfv+rBxtvp5lOsSC8arSgFru2iqa98ZO275Nd+zy093A1aXttenzm0
	EuzhTSBOIMZh0hqrBJIU5ALAirHC2JSXqsQOOWyLCHKStZT6sgHcrZd+962+lgPE
	rgCQVOCpgxgU4zoScQqTh/T2rUnaYrO6ktgL5+3is009Ws1itQUkQZtpEoQCOgrs
	kbj1kFqYr2ZPesVi9Ml3MK8Wq/QHIWZ/vAXK/w8A9uvp094PUW141MG2363u7jcw
	nVI0kJETjDJ2FgPvWWH31yhUIk5yTGrbMaGyn/dwY3wXMcbGBO298A/cL6Vzla2/
	v1KOLQ==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy42mxr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:26:08 +0000 (GMT)
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-864da3bbac9so35883a34.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797348368; x=1797953168; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=;
        b=IT2wqEZFTHGmYmvu/G1GpGlIxlQ6K8xCRuoQdhgO5pQQwFu3kKL7BkOssG5+yt1rZE
         4iTm+TpeIE491Z3MYY6Br3FDFla7WHLYWmsP9cPxUdduLTXahq95NZDwNUlW8OVagC7p
         sNN60fGHc/gmihPf3MmpVlRALbfmvqb8GOQq1HWEWduYM91odpmO36Y3FhOjtQRFef3+
         94pOxOvofaycY0EUCmSx8cvvtlPHPj03R0miaI9mCCKi5+pxVTmeg9uRaUM0ry61MtXK
         rSgUxpqHqqhHthE8UXfBHl8Qs1SsSEwN8JeI3ZpN96BVLnMyomHpiZqgpFmWUmSuNsd2
         eKRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348368; x=1797953168;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=;
        b=c3M1gQBtvqMnLEqTTNT7yr1dvmyiMKlQweEahtU2rCXuioHTL6zBQ5Ua0/+9eMy9hg
         V0sbGle0nosV4igUMLg74YZ12E/xyP6mv8GsvfNZaog8YqmAzsUjBCt/zvZmM19/IqWe
         UX8u3qk2dqhlEDhKxvYRsZKnsGGfWfRJFkCvqIbrm/T9F/55LBpw2G54BjpfXLh4Wliv
         0iqEcVr+Q4UeZyq1SUfiWPRtsLwwsm8D0yNdPXEbU5S0KMX0H7bfBMCz+GK2G/FEkYK5
         fYk3KMtz2witFvivMIxNSduvGcWkBv7klzsIjrDRQhVCIPSiThLYzZgadVGL3p1BN19K
         WzQw==
X-Forwarded-Encrypted: i=1; AL+hErEfvUEv72C+OBUN6L/BjAP8dMLrdqy0heu1EOM9IKOnXTB9AkXVaX4rKNLNz4vpXhgsKU8G3tkDcOVD@vger.kernel.org
X-Gm-Message-State: AB4q+uEJPIXPcI5UCfvrFmOFIG6lNO9pY0TOGf+6Q4KDVtmPRI0MxFvF
	6/53UBLoVHDr1HFA7l2tWr2HLB65xQ3mn20v6I7kYiYjSgH7aU33+JPooDNH4F0kwiC5oCdoReS
	Wnqlya5SL7cyV/5UwyWxUlzKlgA9CCC+QQBzb0yLx1/A3DQgMMkpeUhAOnsgCRYJh
X-Gm-Gg: AZFdTZd4qusBFi6ivL0r4v+EV9BiqKf5F5kVFxWWfoYo9oIqEr5It4/BNx7cTE/zYtK
	3mWzSHbBXQGzy/RIGUOfbOcZHEfuTePropSdpcceGiLuoJNrGledykifcQ6UAwm8/zEuuc2uGgl
	BlGoO0y6GdXBlTc88LGeWGyAlxaCHKQQWXxPVGhD5sBCpdjJOJHRrD4+5aFTOFjNaqeUv6j0Aie
	hrIP+AtRw+99MRoo3KuGvSNDsDIw/8yu4Fleko9NAGYohyyWpZrWBN3Ir716l6BdJVllu5qq20c
	mKPiWYOOUu7kYhNqBtuCF8lzRi4qulUlTYzd4ug8xfOHzWmKYzu+OkZEmF8vBigrRdQ1qakkqDi
	OLXZG1VEsWr3rswz6W8Zb3aa2DoBt/vBTcBRRvK0H8Fv4C97qT5mRG20SePj6cIG2e7hkl/c=
X-Received: by 2002:a05:6830:67c8:b0:805:98ae:2160 with SMTP id 46e09a7af769-8657412ce6fmr3681133a34.2.1797348368041;
        Tue, 15 Dec 2026 07:26:08 -0800 (PST)
X-Received: by 2002:a05:6830:67c8:b0:805:98ae:2160 with SMTP id 46e09a7af769-8657412ce6fmr3681086a34.2.1797348367550;
        Tue, 15 Dec 2026 07:26:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d477fsm72529466b.72.2026.12.15.07.26.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:26:06 -0800 (PST)
Message-ID: <6a648dee-560b-4a37-b45b-8fdb6351f562@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:26:02 +0100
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
Subject: Re: [PATCH v2 13/17] arm64: dts: qcom: hawi: Add GPU cooling
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Haritha S K <haritha.k@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-13-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-13-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b215c10 cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=3W1yRxDTcY_M_aWfLUwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=EXS-LbY8YePsIyqnH6vw:22
X-Proofpoint-ORIG-GUID: zzcgJKfm0h89cYQFy2bjm0QK5udDwsnd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfXy8jWjApQ80ty
 f2XwhO9H3yqkUxE8r+A3sC03Un4cDnZXb0e9ZLMIdKzpG+9WatObYgSjoBD58GnnWPeicYT6Gz8
 kKad7oyMxIXuNenJVwJeD69enchAfnlcoQ3cixPjULSzmf0B7XGg0VvAC5FcuOAFnu611dwuwps
 eLkVbBBMRW4Uv1sbzrJorA53jUEZvmhxeyMj2uggacDfgc6rPH7KDVq1Sk53jYRuLh+QuXiyEK9
 0N1A8LY5kpQrmBXWzgMsdk/+Rl8ao1bImpQ6aTo2j0NcWQ2eG9Cp+M3+DLF0R/Tt7RcBipT7T70
 R5s+2KSgbTo5DFYthlEICkceZM/D4+XWy5MKFinAe+8HARftr+rVf16jMXVtUFXw1tYBSAnRtAO
 8L+uBohjdWtr0Plvtn+sl8HPBIIOraZuOCCFMUXgPg8sGJDgBWWCcnPxSriCWaIYiBkejGVRExf
 10cle2il/51bVP812TA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX5H9M9BOi46jC
 qQhK6X4hkY+VTlBIVuIGRSTLOGwHRaKxvbaH0DOmoteTjdsAECCx4sZGEvO2M7XOOI9vdZophJD
 5KmYAFEt41FfgHHcwc1Wgrnob3hWU5w=
X-Proofpoint-GUID: zzcgJKfm0h89cYQFy2bjm0QK5udDwsnd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150061

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> From: Haritha S K <haritha.k@oss.qualcomm.com>
> 
> Unlike the CPU, the GPU does not throttle its speed
> automatically when it reaches high temperatures.
> 
> Set up GPU cooling by throttling the GPU speed
> when reaching 105°C.
> 
> Introduce a passive polling delay to ensure more than one "passive"
> thermal point is considered when throttling the GPU thermal zones.
> 
> Signed-off-by: Haritha S K <haritha.k@oss.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
