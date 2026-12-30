Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798658999;
	b=DWz0f3+dxYLzrQIlt4AP94pG/O6ghvfBt04wzQ6sGDYS6Xe9DMR2Imn3wZRUQDr+bYlF
	 SciI1lPXTrDjDJ9V77XB8L43jTab4bvEvmxU03vxM7gR3daCpMCC4vVsQZeaZcdjoXRzO
	 SHIJFZFb8Mxl3GhGoDgANuNwvtK51LBPAxPezUhioVEwhS5FoR7A4Oc3RwtATXj2qnW0m
	 rdRvEs8egHfAU4dLDXIJzAtUK0OHnfWr0ydPP3/BfnnDFhEKjZrItB4QyxY5ZOXVlUpRW
	 +c0eOqy56f9Yk4B1yYF7Hh++7dVOkLUKTNjslG0Ntaj7F6larHRu629cOU3k8Vioxiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798658999;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=s1L78ROjVRR70GLnXTz/k317X65f/wgQLlIb76aB/Ck=;
	b=zCcqiOXm5sVOUDVASyW4QMPbYHyHRo7zQJzdW2vueuNwkWTqRwxyXee97NSTm4TuMtrO
	 ELCY7stLKzrI1WSlkfDhzWzx9Kh7uVPo2vtWZmMbrpxWH1piy9pnfHrB3XKxIL6H9XPqP
	 Qsnq8anRMPKqW/w7uXJU8f48+phWc7D6zGb04OQ2sDplFhTZNaY6IgLwYasQyU810polq
	 7Pwum8wiGHyPg20g1E9As8AnslcLgTSjK8dn++O8qNJg3MTxcLdGh/W25NfOFS3BAEh6n
	 HN1HF04Nds5N/H8Uz+0qCAZijahCWDbVEogBMNMHnvmvQ6Ab1LwQKo2W+j0KGxYDFbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pqnabzko;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gNYxNgk6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3380606A684
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 19:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3380606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pqnabzko;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gNYxNgk6
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUIuBPs2824606
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 19:29:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	s1L78ROjVRR70GLnXTz/k317X65f/wgQLlIb76aB/Ck=; b=PqnabzkoISnAQbMQ
	ioVjAV0RKA4Yfsf0EonI40P01vZIZzuRXFQAjUzBLOsO81qPJKqoUnzcYnPZOY71
	x/rmxZKfYtqUeuNppun+ccF69eGj9aNVrXRW4UUOInjpJDkE5eI5+jjlYtVF0fOo
	71TWMt0zrirgCzxa9Fzr2dOn+6+9dzIFxIh2ltVUnoKBMug/WD6YHEPAjJ0cM2lF
	/2vB6XlpwQm6qUXgwDgciuTVBY+jUZOsKdnaTual+/F8JNTVqQovmjI/SXk61Omz
	eYKouf6nfKbX/OZbbq+40biODCFUnjwf2yNoWdcDkMBiNIyOOq1+BksLPGec51OJ
	ZkoRSA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjn8burq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 19:29:58 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso5963118a91.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 11:29:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798658997; x=1799263797; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s1L78ROjVRR70GLnXTz/k317X65f/wgQLlIb76aB/Ck=;
        b=gNYxNgk6mohlCSwe+Bls8paqnZTNeNTnEh7DjAgbeIrtFAf7cemQgw5WLkcjIyeC1n
         ssJg7LCluRbVNb1w/pdf0kikN37hiilZhZCci8Xe9MGUghtV+ya/FmGUIJVwrUiFgaa6
         4maoxkbDSEh5aGo388UzLIFUn5RGxe2z6aFFGLtICmhMuwpIXEybGcDYGXhR3l5pTUFZ
         35f+H3n4nfEXHN5OlJi8p6GCfUfYCGRTbi0lrXaxR0nW6eXznomUlsElLfjaukO9PpJO
         Xx2isRtMmjXQ50Vjp88zMcDDMtDX8J9xPwnCZyct4tgfPiwnLbIAGSRVK66YG0f1i/T7
         XYMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798658997; x=1799263797;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s1L78ROjVRR70GLnXTz/k317X65f/wgQLlIb76aB/Ck=;
        b=UwjhcKlkMjIGfNJgy2TR+fF4rS+WbwDrsPn/DmZFn4naHorUcaAYVr1F6UsEhZslop
         osQk268hMiCZ3n5cIEzkg5+4IcQGI0K6PqzkDhmzeDWVaGWo3HFwK8bVdzEDoFUSHTey
         57mMEEZaNbYG64IhKzO5XdFjN6rw+rpduVgKmw0nzKh3LWJ5Pw3+lSfsoVw16aAuUDTu
         hvOS7UpbuwD5XEOEGLbNVsCauKEHMHJLLRDAFNj9VssZaU4qPzVSNgxLg/DCGPUBST/T
         8uXfKxaQZqw+pEvv/P1d0ngbyQEjm9+Mv45xnXc7JrEyzp8wL4nJBnBkjj+nLoWkL+Am
         joGg==
X-Forwarded-Encrypted: i=1; AL+hErE3mUNlXZxFctukRWzN9Gcjwv2eXcD0sqxH/sDe+QhkUBS+Zkel14w9iGGH5TXUb5/WGyvPPHFgmjfX@vger.kernel.org
X-Gm-Message-State: AB4q+uH8O2/eFA41GEYXXkzA2gn7R3FsCYrzIqi4/pdJqJRubkd4ouOi
	CSkQb5x2diUE1W0b/bvLZ9G0u+e2byLG950i2bGetzSgLlnpNkVqJaUBhJ7cyagrGg5GoIkRNNp
	ZhuEcgmkKy+GxiVWqlcnJpYVUkOeuZ16TFJ4EToQ0anrZzCDQ6EBKmtiOocWh1ZTS
X-Gm-Gg: AZFdTZfNLqLRl8uwDMZ462lxz437/CMGpqM1gCitdlPGync2J/8ovb/945wroItYacw
	caJWEOWgBbZjaqdbO4wxyMe1BA1Jfljmhgl77CEP32sFATcuQmPlhVyVnZYTL2Z2ZGJAsZjUWwv
	D61Rksqw+xEH7VQJigu+IyNoe99mcZkz/8Y63Ni4LTdYShsD3+dwLczz/6bPZ2sahc6Dnzzv2+U
	jn+YPRqM/EiDU8p5TRqBJliIdu07UsrYA9q2GlVOMmMw2nAu4010XkC0KLWwb3UCOM5uIZCVECe
	78ogQqKHYW/EFK4E9SOurGqG2uxpC1k13pEeeus9BE5o2K3zFmaePHZTLYuG4cJgpjJ+tW92XgY
	ee6dBjbkAlc6NC7vZpVToEpgHTAt+3w5w4CAiu6REPL926PeGQ/I2Jmk1bjj3ppR9U8aHaRizXq
	MsYnQnEgwl
X-Received: by 2002:a17:90b:3c46:b0:3bb:bda3:b33 with SMTP id 98e67ed59e1d1-3bbc4060688mr19473835a91.46.1798658997329;
        Wed, 30 Dec 2026 11:29:57 -0800 (PST)
X-Received: by 2002:a17:90b:3c46:b0:3bb:bda3:b33 with SMTP id 98e67ed59e1d1-3bbc4060688mr19473812a91.46.1798658996829;
        Wed, 30 Dec 2026 11:29:56 -0800 (PST)
Received: from [10.204.104.211] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm58093104a91.10.2026.12.30.11.29.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 11:29:56 -0800 (PST)
Message-ID: <7d252fa3-7291-4cee-9634-bedc244f2068@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 00:59:46 +0530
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
Subject: Re: [PATCH v2 3/5] arm64: dts: qcom: nord: Add GPU and GMU nodes
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, Shivam Rawat <shivrawa@qti.qualcomm.com>
References: <20261118-nord-gpu1-v2-0-8d6d9908b7c5@oss.qualcomm.com>
 <20261118-nord-gpu1-v2-3-8d6d9908b7c5@oss.qualcomm.com>
 <cc795db5-76b7-47b7-a2fb-f361c78b5eb5@oss.qualcomm.com>
Content-Language: en-US
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
In-Reply-To: <cc795db5-76b7-47b7-a2fb-f361c78b5eb5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3NSBTYWx0ZWRfX/InWutA3Q2Nu
 KXbcBEkyq86w57i/m+jAKxK43gZLCOjOuskF+o2zEuqWOdl/gV2PnXgjT1bgFDbLgyxV75xncW7
 jl8dEu5EfiTmvyPqrMSVhKmCBHHlIKzPF/Rs1mhkamgrvksjagVI9RxJQvItUsblLFHAHTwyxSr
 AxK0FtQ36R/evg+Re0b+LiMtETuU+CjT6C6p0NWOP7zOUnkofuuJ9Crgi3Gbp97VYBBQcK0l7ge
 q9bYprF0r51nyGT2BXQfLOScIfhUK+SKi13KiiyDwNvjTCdQGBiziCH5DcW6VWW6yyAHXsDtPZF
 qvxa+Ly36bR+pVYyQ55mb7src+gGzm1Vfg9HTedj7/5vMEE+Jz4mOz2PSAFBOtlRGI07NiOx47V
 vUnumQAz91uqNhYeOSd5U161M0b2fdmz5WPfldoidMwYSJ0i5MtJG37ghK0QEy8aW2pzSi+zOqj
 nzfZpcwYnrVxi+pnN7Q==
X-Proofpoint-ORIG-GUID: JxtMZExA-t8iSDLvCeaGLsxu2EYlV-tU
X-Authority-Analysis: v=2.4 cv=Vru2kO2n c=1 sm=1 tr=0 ts=6b355bb6 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=GMqeiC-AThkal4myrkQA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: JxtMZExA-t8iSDLvCeaGLsxu2EYlV-tU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3NSBTYWx0ZWRfX351zT1oNlicX
 D5e/gDRMblb5RdrrLRA6MIpAK1OY/NwcHwauIr/HVJdhUvSZrWXIGpQ3qMsSPyOx2STiS1SpbWG
 otAJRxqtY6EZKD+yVnWdfwjiw2wbrJc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300075



On 12/17/2026 4:43 PM, Konrad Dybcio wrote:
> On 11/18/26 12:00 AM, Akhil P Oommen wrote:
>> From: Shivam Rawat <shivrawa@qti.qualcomm.com>
>>
>> Nord SoC integrates an Adreno 753 GPU as its primary GPU, belonging to
>> the A7xx Gen3 family, along with its Graphics Management Unit (GMU).
>>
>> Add the GPU and GMU nodes together with their OPP tables. The GPU sits
>> behind adreno_smmu_0 and uses the gen71300 zap shader, while the GMU is
>> clocked and powered from GPUCC.
> 
> [...]
> 
> 
>> +&gpu_0 {
>> +	operating-points-v2 = <&gpu_opp_table_0>;
>> +
>> +	interconnects = <&hscnoc MASTER_GFX3D QCOM_ICC_TAG_ALWAYS
>> +			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
>> +	interconnect-names = "gfx-mem";
>> +
>> +	gpu_opp_table_0: opp-table {
>> +		compatible = "operating-points-v2-adreno",
>> +			     "operating-points-v2";
>> +
>> +		opp-468000000 {
>> +			opp-hz = /bits/ 64 <468000000>;
>> +			opp-level = <RPMH_REGULATOR_LEVEL_SVS>;
>> +			opp-peak-kBps = <781250>;
>> +		};
> 
> No speedbins?

Sorry, I missed this question. Yeah. as of now, there are no SKUs.

-Akhil

> 
> Konrad

