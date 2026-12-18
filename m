Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588382;
	b=gbZRvasQKFEyOBuyNLAuSyMTY2nLcq2LEc+Y49AuOp9MTUft3he90EpgMeOQh+k7fC9y
	 sh8aZdDf9e9WyskyvUXsmQ5bU1dGaWGcV/VGivXLCIgyhmAPFaMwWDID8lH8qBfokRIrt
	 cuuYbSeneUki48ru4VLZfqTucdHijs3dOT5X0UlD4oWrxykZC01QtAxbJihkZfUP9ZxAq
	 M3lvUSYQTL7YE4K6kb55rcxFNT/wp0hYqZO8GtN32ymO0g4Ag/N1ofy9/QGVoG7xoFGYB
	 pObov8QaUMDaxIxrhSQwhXeL5zD1xpv+TpfxZg3NkEBAPDwfLGtCC2SOsX6JzzkMxZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588382;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zfJcdh4Q2cRVBGm4mLrpxxFXTuzcF2FSJb3aCFZ8Lfc=;
	b=uUzq3kdXS+HBHEvYHQhaphmoAQ9DxvJYfa/isOeZVbAH2GtvJ4e//+A5Lv8+4iyitzLN
	 CfJS7v7+Oy4UDyxkNtB2Zv6oS26sTWARh/ldCk7TbSlV3wxOTQZXqtbWG2UdqGZODsFu8
	 DF49na1Bgxus0KTQe9oXrcjaXxUjvEtKGpI2wJXfnpbjvUsbjb24Ln9pRYUqOrNvxNwbZ
	 kBiP72iU+TWfstSATLM6tz+CcFq5NkU3v9ugAW8EQMrSHfqkv0UEeq1swilxhWtETxtXA
	 It6C+MQLJ2bCX55mghxzNRafTpgIwX2Z6gqO7oDmthgye5Z8wBo6qvjTpKwupGpSzTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gk1zfOxg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="W/0E0rQg";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1AB2606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1AB2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gk1zfOxg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W/0E0rQg
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q5kT3189080
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:06:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zfJcdh4Q2cRVBGm4mLrpxxFXTuzcF2FSJb3aCFZ8Lfc=; b=Gk1zfOxgAPj9cRBO
	OfW2R5mIOhQDTxkEH/13rxVAfCZlZKtLPDUeIGc7nUerCeSkSPypqggJqqYTLTFf
	Bru/rLnFFIatkf6yi+Z1tXsbY0x1B1P+yUepOJfVC1n5z5EHYwTTAH9WwNyvPVbx
	q7Hi+o+F/UYmakUIKABinYzVyIACGSow+S9GLA3/x0RTwgiGSwuvdT7oO0qp1KNR
	XYLzVvQ5CBrVe+AT771scYR9yZIXQ4rvGh7vCobhtk1uTLUmVdpc5WaF45MKWUvP
	NG2b5zUOrcMlTFEagwspKPn3HIgIAQjwNSbbh0+iyLA7K+6K7PJPxdePRmIK5WMK
	dOzC/Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm313nv1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:06:20 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b08c7a969so47804785a.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:06:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588380; x=1798193180; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zfJcdh4Q2cRVBGm4mLrpxxFXTuzcF2FSJb3aCFZ8Lfc=;
        b=W/0E0rQg2m96aQOy28JqU9Rs2BWk6ZIUmTxgsYTS/UyVfcOo8katN3ijv9+I9/ZGF+
         AmMJ95J5OQvLUaPr6id7JpGftWXTuPzTLV8Y03Bvy6XfYjDgEm2xaFgXEyHRBYMbn+D+
         YTegC4jTuOyZh9ReRqtBvsPnDrk1v/ywU54aILeiS08vfXdsyylI3z8JMovA3OLODLde
         muylGMeFVZEY3NpMnpuh/vMrpaoMDv5H3dJfB1SibOh7bRvVdkxlqjdag4sHOeqIiC9K
         CLWyH8VVg6qyUkk82A2+saGxP20MbuICg46XzfiKLJxpavwveon35ntuu/eJpLvixXf8
         9Z4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588380; x=1798193180;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zfJcdh4Q2cRVBGm4mLrpxxFXTuzcF2FSJb3aCFZ8Lfc=;
        b=F4YYUn92vBPAjRYP6MCbM+Oio8bnoDBZqZelig6X/2gnavr1a+9J1SMT6pCys3GSfi
         pV2IggIjkVdPnYLpk8yhI88jxo5IcR1AWeNan6Rxbi4UBsg48iZ6/eidC7IFrDQJ+EyX
         LJiesbLA7PqLtGClsRmuyHk8WeCCP3OzpMVKQaO8/oYgPQaEyY/Yh7NJ2OwMTQukuNu/
         47s6mwt6Mjz7mxpJuLBU7NDwImU7UEtJoRB3mZ+XEkMAWTPk92rUI1ibcppAhuIpebgk
         5YX3dM1LIqEvo2mUYQHpquJETgoS0lZ7rSQ2g/S6RKEHsDtnit1oGxGqwn6d5kSL/Luw
         o6Sw==
X-Forwarded-Encrypted: i=1; AL+hErFUxb+u6Zx9mHaPtoXY5wkVq9UfJTEduVGCPFpFkzsCm61aBrwMTWCzQvojk1HToADWGQyWHDJ8kI+8@vger.kernel.org
X-Gm-Message-State: AB4q+uHPRNvSOebm7zXjC/Sx7A7oT7x6JmS2RKvvZrKKJ6n1x5MBha5Q
	CnjBD01mTon/oj63HwKdXSyYx2OoKUUEnqXRjYorU2uEEuRBDVjWqyJ6+Ei4xtqrOxQuLSDvYax
	VD/ATG62Y64F3Tkfr3HORTOHMyslPQ8veFBSxPqdKRdHeO2Y6ZpumSZmCBO7+YaIo
X-Gm-Gg: AZFdTZcxTK4XJppRr6MWWIYdaIQRDTrkPgW3mZhznOVDSdyOvibygt1uTSB6Gy0+IKp
	xWeZ5f3Z9gGDL7oFB6+a/LmZsnxLFsk284fGFJiZ44mhJdgtI3fAv7rDp3RLbmJ2CLy4hoCu0N8
	iLBZvwWFSHNpyJfz13juEeOvhSwCTYgrPbdUqhjlvtoZIPyaNgQ8AlLdYQ92e1EZYqSoVZiBQr7
	1HLLN3xYxfETSb1snKg8ZlVxho5j77liviLwSedcn9DGk6pqkhq7wkihGWr7LREx5Gh52KXbB0P
	6dLoIHvoAhbb4cKWyl4JmtWlSHozBhicIpuoh75YPPe7WuSY7w9PNYpo5F/ezTujl7v2L+q/pg2
	SAVatbfzNb6pllTIDBABe2qz3VF9jaM84GdARtkwffVPhYI0mFqyJZ+P6/AlTh7dO7m47mJ0AqF
	RLeIG+Iw==
X-Received: by 2002:a05:620a:a196:10b0:94e:6396:45 with SMTP id af79cd13be357-94f12f8619cmr781556885a.5.1797588379777;
        Fri, 18 Dec 2026 02:06:19 -0800 (PST)
X-Received: by 2002:a05:620a:a196:10b0:94e:6396:45 with SMTP id af79cd13be357-94f12f8619cmr781553085a.5.1797588379266;
        Fri, 18 Dec 2026 02:06:19 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb4d93sm251622666b.48.2026.12.18.02.06.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:06:18 -0800 (PST)
Message-ID: <5fcefaa9-a2da-4f6b-8121-4db7704099ed@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:06:15 +0100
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
Subject: Re: [PATCH v2 5/5] arm64: dts: qcom: sc8180x-primus: Enable the SLPI
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-5-f1c3ef227739@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-sdm845-slpi-v2-5-f1c3ef227739@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX/urKaaYjHOzh
 beBVtFASiY83nOmyoHmO5EtsbkEhhGgD6qHZEljId/MST8S0DcZ5Ju9MVV4M3tkUyeeYXBdi8Pz
 9UMMHgyL+l6mESnimhTf7bRL8zVPsa0=
X-Proofpoint-GUID: Na_5WDy9etu8IKJ8kcOg2JeoVnb3biww
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b25059c cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=V3JOME3gzvYMhgVGtCQA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX4v1vDo7a+Q7B
 VyqzZiG4YCaEl9Ir7UKEajgYfZO78bWUKSJQPpihL9qJKZogbrZy7Q8uJyERK6oVdXEMpKqXXJT
 90EcwGu4UK3ypWD86k4vwXjFMPcTwwRSLIujm1rLb/ZZr+RGOGLnEgYnvMGVP5Y4/cJtmU6yaEB
 XFw8atcZPbU9+wTso5a9axsihdX3jNfcewW/T73CpRmShxmWeFSKSXPkup27rJ831OPynGgEidq
 EUOJkaPdZ8igZHj85ClZj7DoGoa+v5gV3K2k6WH4oPw5e8+qeTyh1a3lRyFJTQ12lFW3Ls2oShE
 2kMpmMOav007j49FQRkULGHnftagm1w9mRhNs2f1ne5TXamVoBSeGO/DLtb49I+Tttalnc9h8N7
 XJjlaLniw4MhUz4QNb26nMYK+btNZfgbUrQN9OgKv8YYkgwxzigt3Q+v/di5LQiRL0lLgMjI6PI
 n8UXm3T/pNUQPlCWnQg==
X-Proofpoint-ORIG-GUID: Na_5WDy9etu8IKJ8kcOg2JeoVnb3biww
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180040

On 12/17/26 8:45 PM, Dmitry Baryshkov wrote:
> Enable the SLPI on Primus. It needs a memory carveout, but the firmware
> is relocatable and the Windows packages only ask for a 20 MiB region
> with 1 MiB alignment, so place it in the free space after the GPU
> region.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/sc8180x-primus.dts | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
> index 2311c5fb44e4..d6c09e351d4a 100644
> --- a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
> +++ b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
> @@ -162,6 +162,11 @@ gpu_mem: gpu-region@98a00000 {
>  			no-map;
>  		};
>  
> +		slpi_mem: slpi-region@98c00000 {
> +			reg = <0x0 0x98c00000 0x0 0x1400000>;

The reference memory map suggests base=0x9730_0000 size=20MiB

But since you say it's relocatable, can we just make it dynamically
allocated?

Konrad
