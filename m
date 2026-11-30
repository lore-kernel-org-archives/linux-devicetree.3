Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030601;
	b=SNzV/mvuti0Fen1x7j1PoIuKDmeCOQZ6D4Z+PZMB/FSb/1IIuXlkdFx/FcEP0O+eic9i
	 yxKPjHtWN74OMIxyzPkU1Wn6c9gwxV+YL/ewy7hHOxPJkGv+c1viq59B+3n6RQTQb15aQ
	 oWs7IOUbEU9k87BPxQ1wjT3SZlFEDLcn/gtCIheYiVxIcCcEeYoRyZSMw91cw0COdvcyM
	 eHTls+RDZptvafwTgdIOtJKs6ddd/rJFftovunxSqBsts6qNGO0DWaKkcN3O+BHY0MlsA
	 hsWWlVsHOYCRIEXaUbOjyUfvOF+hTxnKGZ3E2WQK/96x0ghaYOMTI1mt0cUCm38PAvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030601;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lvN4LftRH7xXiSNRc8ZKR1lvjIhuBBC/qlVVGCki3m0=;
	b=je1K/OCcvFxOL/FSBcslHdvHR4QTCuiasAotygmjcbzlavHe/NnMyewzHBb9IqUc8Pb0
	 9O7bbLqMxnXmOkWX5H2ftio1WjBNqrLnOOb8j9ges91CdZJ6FVJ0czY5rbEtkCm6qx/MB
	 OtIL5hPOQ2UCip2UDkmCMvaBd3Gd7k15YqVdY+igzwomujIRGgH82EM1Iip+BzwY/ZzJF
	 1XwcV7RS66pE+PZ8nO3IV/quPTHbnl1St+cnHlTYW7JX9zQyzT+M0YwoZZNiToJzsETYw
	 pjJLRoGI+m4+ByqRum3VSuyX1n/N+IkiV2idD0hBjAEbFgLekKZF3orv7N91i9ZxOIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KTFJgfGN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=InnfSOde;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96046606A332
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:23:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96046606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KTFJgfGN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=InnfSOde
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU7DeAD265122
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:23:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lvN4LftRH7xXiSNRc8ZKR1lvjIhuBBC/qlVVGCki3m0=; b=KTFJgfGNlTSIJEZI
	XqkLogaGCDDmZpfFQVxHlsdU36vuHGMexxWeBJR31X0zhUp/JUKgqDd1lD6GNb7T
	jp2nmgIOKvlFg4xgWRUVBpVndV5AG4F3LKSRjGTR5700Sul9r3JApllHMJN/D01Z
	gRyBMwoUC5Sx8NU+NRq2YPI1O402qfKcwf7i9phChYZQFEaA7TbVtXWgtpmMEsH1
	xCD9yUd129Aym/dtnz0Uul1iuc432aZvKHbP4UrWo54Vtz9VuCyXKONOefJutfqE
	4uoZHYsTodS8d5z1KSFLLbxErPiQR89WCyazQV1yhXTaFXB5Zcpn1n83QMhxlUmH
	cDtD9g==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrgh11-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:23:19 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f03a137f6aso87663395ad.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:23:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796030599; x=1796635399; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lvN4LftRH7xXiSNRc8ZKR1lvjIhuBBC/qlVVGCki3m0=;
        b=InnfSOdeMhAe3x6EtWvvGeWG01MHfakISDyuvM8it0cJs5BJFCs8vHRdRkXBrkcWQd
         00a/eQiKKVwpd2CjQa9hEYir1JoJy+DxVUJ2X9plsQ042snUn6ppl8lrVyJvKh/+aPag
         TKTS0bURlGkkyjjoPLvRkUopIM/eGjF9c6wPLhBs9XaThV4M5b73UG1mkxAJEaBvpY0P
         rJMviBJ31fR3THLMMS3oSLV34reapEULPMoRMEEnEDjE+9DlJIlzfm+DQOlZqcZLZnJF
         n2h41UVWCHanN2dXdVU2tMTh443Ja9hb1ApM7VokrshFnwmVUKIwIZLGiak0N1y8Sfzd
         RI5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796030599; x=1796635399;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lvN4LftRH7xXiSNRc8ZKR1lvjIhuBBC/qlVVGCki3m0=;
        b=vVvVvpIJXK2cUPQlXDSdfqmgkBjSSBpQTJHvXBHxb2N74TcmN0xpEun2LEhishVDgL
         JS1LXyCqMceXgTUCME/ZfAm+Qw6J+XgD5xhWbdzEM30rEqso/plBLKTFTGiG1k/U+5Yx
         NXBKe5bawuD+d+2x/Y/aCR2c42Yf+q7Ji/PSMuVlVFPC1qSQKJGycmgWiEmxGuoQ0p5l
         SJidkJ1CDjPWJhunm7BQbIo9QPVv+MQp3kdCtp0MS2VAuU8R4B7CJJNu400Qp+7DiLZO
         TluHS3TB1+P6bKZvytsqsZKP/GXa29l9KGDDQRg6TgBLjcuz5sRYU1sQR15EuW26iIAN
         FKhg==
X-Forwarded-Encrypted: i=1; AL+hErFD5+hNMdadFM+EpaoZ433h+2u3zIH/VKY7mZsCqD61O7knrseYgjbTf8+9mc+TET9Hdl9/xvk9Fq1G@vger.kernel.org
X-Gm-Message-State: APuU4Z8MdjCv7JfS7MXSvy8XQWYw/Pi46FMKzXLgEysoyccE+fdrRmhz
	uPJkEGEKEg2Xk0+F5VXAqnHOb2cuixKOaSFMh8P6+uvylJfEozybsKLGpT67WvgnVxnqUrIDRye
	362+BuSRp/HV0ghm43mUervHUO0zduB8BZ1MX2AuZLh5c9VDdJ7Y7JkeSLly6iYLu
X-Gm-Gg: AZFdTZfgG5NlYJzyb12l+PrrtF37yyMRGzC2OqSPkCC/qI9Md0WnxIzRyIGZt1n8eh1
	x/NgXibuPDMnXr7sGaiLAc2trk+a5Kg0wXo4i74mBimQul2uOkINuiesYMBAgdz0DfVR3C3RiWH
	YbtCp7IaCNf9QjhoSFGQo9zD/l6FJELwTfdwXPCd0w/5S/iOYHF7KpF2rKwSWsMTaOS9LFZcbRd
	GkBLMJJ4VxzrlsRyotZV5wMvWb+be8bLEpP3OAX96912mGoMDc9iCvyKw0nOFmUfwyO2c7TkcM6
	i8EXbsmRxUBLHZfEQ2i8OOIbBCc83rR4c4k7C8XzX/kWGlS+6OxFzClT8qTjeZfrCOFYCMRybct
	WPjiOZmr+vH8DoQ8av5rnkJkZXsoGKmBv9rfuIpBle+BJv3QCpqcI0wzjr06msue9HF6e5pgEDT
	T77jCIPjLnJrng
X-Received: by 2002:a05:6a20:734f:b0:3fb:3355:e440 with SMTP id adf61e73a8af0-4014ea47a6cmr35400495637.74.1796030599212;
        Mon, 30 Nov 2026 01:23:19 -0800 (PST)
X-Received: by 2002:a05:6a20:734f:b0:3fb:3355:e440 with SMTP id adf61e73a8af0-4014ea47a6cmr35400477637.74.1796030598813;
        Mon, 30 Nov 2026 01:23:18 -0800 (PST)
Received: from [10.218.41.37] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ca64ec4b9esm15130696b3a.24.2026.11.30.01.23.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:23:18 -0800 (PST)
Message-ID: <d7848c38-3171-454e-8604-3118b2dbfcb4@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:53:13 +0530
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
Subject: Re: [PATCH] arm64: dts: qcom: mahua-qcb: Enable UFS
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        nitin.rawat@oss.qualcomm.com
References: <20261129-mahua-qcb-ufs-changes-v1-1-776a9d69ee64@oss.qualcomm.com>
 <a1be0112-fe1e-4b50-9015-9e28916bd104@oss.qualcomm.com>
Content-Language: en-US
From: Pradeep Pragallapati <pradeep.pragallapati@oss.qualcomm.com>
In-Reply-To: <a1be0112-fe1e-4b50-9015-9e28916bd104@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNyBTYWx0ZWRfX8ih34VN+L9+N
 2QEh2E+trdki2r3nPvhtIf4zNZQ9oTWbf83hijxDqAXfF4IaWKm6unalL2tceiygw9ZF4XOC2wh
 Ld2XLTwYGQb9cl9KWwvbUWG9+pg2NIjBtOyGEcKAa3UtWh27GXJEMsit955o0HVqhE+KjuDnuxl
 uA410Nr9heR3Rq6gKO4nWeyP4skL5Ompm7oTAbpbYmXLHZlGe9Xlq2LUgrnzAmcD9W+nOPRqCTY
 nApQsSTtGY0ksS4KQxB8GQqbD3LjL6RTT8kYUqhUhN1tHjOjA1b2sf47uaerhV6ZJJbLCLSudLr
 YY1ntUoOH0+yQx8suK+nazM7Y63AIrcyvhzl98WiF89etoEt3akBGSPgbIhznmFKrRmYKFNAyBy
 6cl5SYQ6N/iK8sl6xc53dE9M7aoqM5+7CSzaydO9uXRmDZc5GgcRlpDckCefZg+18kHtTx2ni6g
 nLzJVCRhMC3BeitZ9aQ==
X-Proofpoint-ORIG-GUID: dWCNWgSAbiST6TRD4XMmsZ_UQ5NgY8vP
X-Proofpoint-GUID: dWCNWgSAbiST6TRD4XMmsZ_UQ5NgY8vP
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d4087 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=865HhE4TUoykTj7WXiMA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNyBTYWx0ZWRfXySiUDQIYyNFS
 A0D8u1mghVTjlk/IC1r7Az7pflxp/MPrZM0C/XiPFIilWmz4B7gBoI86a2Jbge+Zq1iOBxL2cKl
 4g6T5jrVP/Ws1K6e2dPuK3HV8FjbC1w=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300037



On 11/30/2026 1:48 PM, Konrad Dybcio wrote:
> On 11/29/26 9:09 AM, Pradeep P V K wrote:
>> Enable UFS for mahua-qcb board.
>>
>> Signed-off-by: Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>
>> ---
> 
> Why only on the Mahua QCB specifically?
> 
Initially, the Glymur QCB UFS changes were submitted and merged in glymur-qcb.dts. I didn't want to disturb the existing changes, so I made these changes here.
Since the changes are identical and applicable to both, I will move them to glymur-qcb.dtsi in the next patchset.

> $ head arch/arm64/boot/dts/qcom/mahua-qcb.dts
> // SPDX-License-Identifier: BSD-3-Clause
> /*
>  * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>  */
> 
> /dts-v1/;
> 
> #include "mahua.dtsi"
> #include "glymur-qcb.dtsi" <----
> 
> 
> Konrad

