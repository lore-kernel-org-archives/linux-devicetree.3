Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728671;
	b=eUuGGwrfCtNtEkryx+bxdLglru/91NYN1H0w8wLWfDr1FoOYAT4ysfcIWg2xYNI/sxXr
	 YFVOrHUyjQimONZ/HbRR6Dx6vo6IOQlwCSHA0wGwHpt0JvtqdKTSF/E7Tp+3ISu06DOoI
	 DiKBNguB/LLuvDTiU67UqjrtH45fd6hJCQmSbIdQeMVTPvnhf18Pb1onUlcsp9gSbsD0P
	 8MOKOMrLlDRF8XcQYwRhySOqYDKy2n14tL6AVrE6KMPd9GhUhFDrnOitdZ15KkWkScEad
	 7DUveyuZcrg+gN97CkGkPZsbeb/7314PxuVjuzlJFvQSXBbDnxxlFginnYXeP9F2LUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728671;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Edv/+5r9SeBqAR4Qcy79WJTM7Pd8aSPFN4QkbDf7rV8=;
	b=UI1zAnh5vkwgmEFRadQwNWx+fFPa+qGio+t8axy4Z+xQYUtc0rX6Bmzkno86y0PM5nbO
	 T+GZVJrV4zua0ONnk51ERglOAGrtNsYAMO0zT3iU48OWRPcy/K6a9SK0Q0FQaLbj1yshg
	 Swp7ZwzkaZX47Sq6eE8lh4u+aiFVlL7UD7mCtzZO1J039BTjm7PTjk0PktEjXlBlEp1yx
	 BFAUxNYWmhMUtjUkT6ND8umKGjOZtv8Fhmk2mLZ6zS2033z1JH3RDcM/ldKqgfCvRcYDZ
	 BdR4ScsDzDO51rS4IU1LLt8Sj0XgHPOS3wipL2dg4v9M84vDp1S0+XSIkLAJK32F7UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EMhdMM9l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SFtBGhzG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF4C606A333
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 11:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DF4C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EMhdMM9l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SFtBGhzG
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8AVm0X1189966
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 11:17:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Edv/+5r9SeBqAR4Qcy79WJTM
	7Pd8aSPFN4QkbDf7rV8=; b=EMhdMM9lwXcGiP20YY9n68X23ykrhTCnwCgA2j0l
	VorfqhtLki/QOAE7ttdyYj/t3EqCOW0PRgtATs9BWDtVBsRcYYGrBLM3ehYvuyBo
	ZnFd8vf3ljC8GmjUuzOaou3hVzUxJqTic2nRgev7SH5Fuzq5xQ7kk7txoSWGo/+Z
	UxAj0WL7Rw9G6dgFDlLTiBwnLY5zdDEZOxhX2qfkOSeWH7HbO+LVGoU6QwLn2Qro
	MbnG6d3+QdDZ/m51nN2Oghcbp+ORZ4R6yszc6+FH55VmdjQ2bOfFtp+VPkn6ofan
	NzlQhHgg9XUpmL4Yg4sYolZ+qcUpveJ5WE/gGUdnvK9/9w==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jebea9aus-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 11:17:49 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99e0b2d9ba4so3735807241.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 03:17:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728669; x=1797333469; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Edv/+5r9SeBqAR4Qcy79WJTM7Pd8aSPFN4QkbDf7rV8=;
        b=SFtBGhzG+mZcq4poEEW2CM85HZpBhAf6guPi8mIp5dZ2anAhre8HkO4qyePXsctePL
         3wnbETMZ6xZ4eIOdyC8hMSTDxFJBICfvzp/L1FpRnXvq4J0MsAV9gsXAH4fV/WswB01k
         d/Fht9v7S+Yjv2nh2zVpUTKPLa+rYmmK9eNy/VXTUzOn8PyLVeP46y8YAx48tzrDROoo
         gRQIXT/e4a3QmX2/nrHHBtFEMlplPQ48sFOHN2W+ZDGcEFnyrN9UcwHw65u94J02Duv4
         Wnki7iDquxiG/Qojzo+T6V15pHfGdgxOxRHRYE/keDY/V6LV47ArIRvFMMjQ8fxdf2Kc
         ucCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728669; x=1797333469;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Edv/+5r9SeBqAR4Qcy79WJTM7Pd8aSPFN4QkbDf7rV8=;
        b=Nh/YT4DI4WTMQnoKfPBpSpSDdAJP/iijhydOCjCCZHAfMd27gigA2tNYouqZSN/mQW
         v/56BP9CmkBkqYxMs7bw5KH0SCOqL3CJq4KFO/Z3YrRNPJ68GrnTihFtJYfmtlEp+hG3
         o7bw1L2aXyZe7GKichdlvfAT9QG5X18xnc+aHYyY0Vu5HYj+Gk8FFWMdV/AirBGLukUC
         7WccO2w4NdOicJqLA5SQUh7gafWxvoDblkXfmb6ZZjyRgr2rnBqpb3CNkZd/ovgN/Igs
         5pxBC+uLsiSbl7K7cLYjcV2LcR0dVHELh3b29o7q8Kv8I/R2MgRi3npi2E8FQNd8kn9P
         ixDw==
X-Forwarded-Encrypted: i=1; AL+hErEtJXyfLDfEW1TpYPoQnr8iRm4M7iT22JUyzg2CxgtF0rqNWT21zVMhfcVT9Z/GSK0Gv6UlHJDyvXgh@vger.kernel.org
X-Gm-Message-State: AB4q+uEr5Vud1rMC2Fb9haZkxKDiiwTZbDvMoq5/B03BYCR+vaJutZWP
	N7OOPiUI0/9ZIrcG1Kx6mKrU0DZ+BQY5ed+BwQZEZOiNo8qaWOL38FLfLa7y6UOf5xgLrxbhldU
	J/7K+9+M0kBmA5kEgCXC+pZJIflMkB8bp4Mko5BxTqRaR7b6k394q0USMOrfx61vr
X-Gm-Gg: AZFdTZdFWpRA26SlCkj2o/j/UWl92xTI2XEud5QkZ5FWuBdtM6Lqseu4/Hc5MMOvIXA
	9nFKIlN1zCXqCkWQQr/78Frv9oJ4xfs21yYnVnKaGd2rribflwOEQCV0x7UM2ONDMiRfEThGj11
	pKGRxpL4P6rrQb7bVKRHoJ++PmxrV/YLkrYIvZeFYkTALKD+ql6V4N5vST9do7I5u7qHNe6B4Jt
	Ho8h+xhKfkFKl2MPLDCCCjw1yOtDvRxqrZJOAUMw6spoYPYlGmTK/ZOS2VFzfsbkmANJS8Ugttr
	6c/5qvh27at/U7FqAAGaKYNBzdRqGS5zQe5cTZxDxYLFtMSDLaclYHu/ovIrPJuMmXSfcDjQYI/
	rvvXMDzgFgRXCLcmH0LlcBDlyNnA2A4m8pX5B8eJvUDYMIpQJDu79uIi/NBt9rA==
X-Received: by 2002:a05:6102:4186:b0:7db:12b3:1ec1 with SMTP id ada2fe7eead31-7db12b328bbmr6664287137.16.1796728668651;
        Tue, 08 Dec 2026 03:17:48 -0800 (PST)
X-Received: by 2002:a05:6102:4186:b0:7db:12b3:1ec1 with SMTP id ada2fe7eead31-7db12b328bbmr6664257137.16.1796728667932;
        Tue, 08 Dec 2026 03:17:47 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dbf82ff3adsm9990508f8f.19.2026.12.08.03.17.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:17:47 -0800 (PST)
Date: Tue, 8 Dec 2026 13:17:46 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 03/10] arm64: dts: qcom: x1e80100: Add camera MCLK
 pinctrl
Message-ID: <soybdx5x56p254ncegkhzun65k3ydgq4q5uipid4jm7joogzhu@fpbpxk3tfz25>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-3-dd77cb623734@oss.qualcomm.com>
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
In-Reply-To: <20261208-hamoa_evk-v4-3-dd77cb623734@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX0Vk5AEN6PIol
 yNfxMNEDBROm8tLBxzQNHZvMNSfRHiFlDZEKCrcKq6bCpn16gM2HgHpyBWHppB1YRmkgZPUvKEy
 2w0wBNhO2h36BitO/wsApUvMrxqWKe+/ofr88z6aZYHrgYUpCpoWymbIzgdRfrMIycp+Z7q3Hxa
 JATGytdPhRoBLocQsGt3nHYpFWaxLVwX9HDuSpQTECctuEit2qsw3qzjesZbttawSPKcyg75QcB
 dDymc4oP21qaoEIFpFs4K7BaJUiO7QJfXcf73COiT5YhnvWDzxAEmglobsLY7BqXpZpIbUlrfI5
 F/XsJ1a1ocZGI+40cWXmHpiaXgvGtWfS1pVY/Uamyvc7xdxhpmsG4Xn13rHi96hkySHLGVqfjIP
 ojdVLBPSQgE6NfebU8oOV/zo7+O0U9+MvZ7b5K2hPkuZJSIScw08UcuynG/YPqLP3nEn+HM8Qw/
 L01LxytV4DOKCiKC52w==
X-Authority-Analysis: v=2.4 cv=UePE26SN c=1 sm=1 tr=0 ts=6b17e75d cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=vtOBsfQC3umbcw4rDaQA:9 a=CjuIK1q_8ugA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX9OQ1W/ydrQq9
 sbegvuJmTK5D0kDNhDGS0GV5sYHV9UsRd22jYOY3VSIvOsogk2eUu2cj5BHX8fwT7mdLvKPKMC3
 QRsEG9HQGwjdSNgyk2GT9/VKu9wV6t8=
X-Proofpoint-ORIG-GUID: ENEOR4H0hNI4PXCaWGwB8ikJu6UaNvi9
X-Proofpoint-GUID: ENEOR4H0hNI4PXCaWGwB8ikJu6UaNvi9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 priorityscore=1501 phishscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

On 26-12-08 18:23:53, Wenmeng Liu wrote:
> Add TLMM pinctrl states for the camera master clock GPIOs so camera
> sensor nodes can select the proper MCLK pin functions.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
