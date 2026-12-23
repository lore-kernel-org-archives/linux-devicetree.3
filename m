Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027618;
	b=cfO5lIUfVAQilDieFa9vcQ1nFlrKwvMDvaepOtruPmz54YtLX0LjQJcpTLvUXS4VzmUw
	 lIKtfRf7WEUmVLYz4reQrbxRL9TwVMDknfmEAcvxOUvT+yZI0qu7dMT06slX+KsxR2SPL
	 1buVX5n3Dy0lNIJcqLCH0fotqK0EvnanlqE8JGgAbPsStu+wtvEhkcUkI2q9jWzE/Pu2C
	 +0hDniGiFccjqg+QYXQMHBIK9IE1fbTOvGF0DsT6UUgShWPMtafUkY0WGtymQ6OM+PpLj
	 8mzMVSXYklfKRG6GA8yvAa9n9BC1L3fCmQ9EZVrK3oSanWS4RB5LEnQs8+5MrO/764w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027618;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DE/Kb64zCrrKHNGqnlQ/dBZNocqgw1SwjFM+wbehCPE=;
	b=lem6DosRgKGIhaVxM9qGGICcSCxC6mPvODMvyihDg9IHe2fAiQ5Xgh2aQNZVFRVhlBJk
	 Tlm2zisc31kR0PKmO2UkJZy/eRY2ld+6fEPQOhUbDQEcgAl/L6eqbcG+/+Bm+S/rmLISI
	 kSgMZG34AvhgYQ3p3zUZIPXiaq6PLNH5ekDp94G0uExBjtgt00pC8iZa7NwHqvmtJmYtt
	 1ghl72Qs6xodz8JoOgWJSoWqac3LmpDiPjVH+PIGLpFqmrxOfcbquKV0E8UOy+UX+aQMW
	 Ckw6ZxG/5D9XhG6AiRjKvvj+gvNmfwr8rQRHeVD8HpZxgg1sWQc59cCDp/W4Z49/gKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FXmSt+eW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WmLiAA4i;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38A92606A333
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 12:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38A92606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FXmSt+eW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WmLiAA4i
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNC2x9i1586586
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 12:06:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DE/Kb64zCrrKHNGqnlQ/dBZNocqgw1SwjFM+wbehCPE=; b=FXmSt+eWHR7B9IS0
	oVozOwSzMKCin9dN26ZyCt7XBYc5m3qO939jATjM5DsC7Pr7RFBKQhLqzDSiafN0
	gj5Wj3KmuhQ/oi9OALh/QCszu9zY/u4Rje1ZY/sxAmmV/dewVQmEWJbjJhpm+D1p
	bGFDHBbz5tXxxr4wD0j6F6mTO12YCn9g4cmfKTqJDvQyQBAUTpIUcaJHMq6WQ78E
	nfZ+q3PR1TMeyvwfOIm5Un3vSGc2MaChZ8t8YEa2+mlGbnHLDtgyk5c7ENlrNoM3
	yyRn7Fyi5G8nIa3PwtCcqCayNv5z+5v6bGwdG0sHnPMk8drKZhgfnLouX5hdebEo
	ZNH1og==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr8q1s5wq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 12:06:57 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f75b246980so18115015ad.1
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 04:06:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798027616; x=1798632416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DE/Kb64zCrrKHNGqnlQ/dBZNocqgw1SwjFM+wbehCPE=;
        b=WmLiAA4irNNyT/W1sISfWnvV+2k452/sgYhXibTUz8P2o3k3pORnu2w4xVs3rrBhem
         wwjvFV0sTof2xVbRuLs52TpWziITYznv+DfdX0Yu5jEQ7AAL3+YP/MtVa4ksrEkUInhm
         j0HaYGLPuQ6mVqb1mUs10T4D2WHyTaQYIzyQJUpqIb5uQkpxfrM6BTvhyA1olczRS+11
         r9gvx/W9pWp0Z61bSKAMwAydoeS/gIsv9AvI9STpFaeACXAUPzI1eLuxWxA4emvRVhiV
         7KwXm0vHboV9Enld3AJ8Clud8stT5v8ukSIZbgy3V+Y97iOc79rvC0oPbWRM/xm7MO4A
         P6gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798027616; x=1798632416;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DE/Kb64zCrrKHNGqnlQ/dBZNocqgw1SwjFM+wbehCPE=;
        b=hWcsy/6q32yzpF3xcuXGOCSX0P1vsxwLgDjMn2S67GPlX+cb1NSLs5sydU/5JyK/EC
         +fkfer2e3z7cipvEiSaK7zBQ9eRiHtiWx5p1eAzwpBk1eQ/rypyJ2L9XgbaHfbE9b0Mj
         GDEPRf2kZzhwqr1bbnmjbztwpw6qvDuytl3a1eIUBndd9VSiiOuzq74dlTqsJxH16uh+
         sCdo0D5vOxCKSv1CQhJitOEfHXl3+PSEfDiUaQT7HOvAzh9jQlzneT8cAa+pQ8RJVxGW
         QZtvDHDPf8/5FjLpAEuV5fdbnABvvXDO1SbDsu/SCPqmnSm4MjGPJmI+QOO7V4A4zeT7
         xCsA==
X-Forwarded-Encrypted: i=1; AL+hErFoXbxEuzoKFqxztFxwOt3bCYg198T6WQJm0Xl7BRx4ehQ5x/+NBXrRdcowsScrkVGdEDdASBn6rUbo@vger.kernel.org
X-Gm-Message-State: AB4q+uEcVY661D0jBEAPuyNi9Vrunf+qGv1cwe4qNXnnXZ0bfvkyqXQl
	ZnXZBgyOHEhDmn0nvs1dmEB3qahm7Tx/bXDdhqWQN7yzorrfqNjqRRf/rvUo7d/vL+ui/CD+z6h
	9DYW0bpmxdrJ9HWI4su2cjTZprDeE/2k2C5B+50XJfnTgFTNZSoln5Hgalc9wlgv5
X-Gm-Gg: AZFdTZcB8yZUpRcBF+ZSba/mbvpdVDsZcjMsr0DkBFXd18LH3/0fNSGXqvea1Niwo1v
	LKPftHJvMb1w01TVZHQ5ZvmZtjarEd3lB6w9PeKNJBQjxnJlki1eOhVqanxErRx1bkB2M6b8LpI
	Vf50yPB03m0ahQSoTIEA+WzKWf3B9s8sex2d+7eVYkh2pTsK5oahsrQ1TdPnXyGyTaPGipToM4W
	d5NRoNyWDhLXGDXXkInIgJHq3k0lTmNeBEI4MOYhdC98OPnoq2v/UxqRnqOO7HN3Zp43sqa4a2T
	J32KNIdOjX1Vg26dapQN4ytuY9C3T6WeHS8d8JZXeGrkqIWhrxOJS2m1yyvNB8rvBcqN8vRnojD
	Y83D0q/PqhLH22MfdkWc8nGqfPj6e//CWkpXaBUYrCfs5fLFCBCGAu5xjw+ZoRETuxd396Mmfwm
	uCOzX1YxzDh0kywQ==
X-Received: by 2002:a17:903:41d2:b0:2f4:9110:a41f with SMTP id d9443c01a7336-2f77213c98dmr34831105ad.10.1798027615989;
        Wed, 23 Dec 2026 04:06:55 -0800 (PST)
X-Received: by 2002:a17:903:41d2:b0:2f4:9110:a41f with SMTP id d9443c01a7336-2f77213c98dmr34830895ad.10.1798027615495;
        Wed, 23 Dec 2026 04:06:55 -0800 (PST)
Received: from [192.168.88.8] ([183.82.128.157])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f78464155bsm25113175ad.0.2026.12.23.04.06.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 04:06:55 -0800 (PST)
Message-ID: <b1223772-0513-4614-9ed7-4857151cbd3a@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 17:36:49 +0530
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
Subject: Re: [PATCH 35/36] arm64: dts: qcom: glymur-crd: Enable AV1E video
 encoder
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        vikash.garodia@oss.qualcomm.com, abelvesa@kernel.org,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-36-dipayaan.roy@oss.qualcomm.com>
 <usszm5ljs2ueccstsk3d3r4ojs3gtpwplolvsjbqmajmz6qfff@d3nuefj4azk3>
Content-Language: en-US
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
In-Reply-To: <usszm5ljs2ueccstsk3d3r4ojs3gtpwplolvsjbqmajmz6qfff@d3nuefj4azk3>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: qMrBOqZOKN0fJaiotpVQJMUX--6z_Xpj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0NSBTYWx0ZWRfX4y4hUOxlWwvQ
 oPppCamma8gPiGjm2xBMD7+P2MtoZwanuryP3yVyqbxqBceluYUTBhQ8Ooyz3Q2QgW02Oouh18L
 diGIYCyx2pAkCOS12Ory5F3prFOl038=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0NSBTYWx0ZWRfX2i4a0VT4mstu
 7VKQQUURU8ZDrKri/xLjGdsY99cCbkmnf/EAfiltTIkvHj41/RAvHXZrH+CBS7ioCZbxiW6c7P/
 fsgoljjCRcCV19BRn3oaxbT9OR7cj2dy8tbuyK30JQt7jlnSmLhzrPb/Q+2K7T5C2Im+esf9KfA
 3JX/dQOOByo/Tj5mugXFugk9b2h9KQtdyflLwX3ZKyh6PCi3ay8F+Xma/h7rm+ymHt1IEL+GN+I
 g/1sSAJ9OsU+M+vgf+Jmq28Gynf0c9PKAIqoual7Y35sy014MVMA8WeIrPdoI27zrQrO46Q1SoJ
 CNyEqS7Hy3ixChnfvRGjSBqvNOU9iBCilJNJL4XndLBYSRiiQS0xJC01FJD1I4V+afXjQsLKvHd
 gB1sBbPaiNdAdSgiHQ9WOgnjqGgtNU34jhUjl1fJ9Wr3385GdqPtKMimRtNM12DwFNYDIk+lA27
 z91j557IEqFvD+G9dVg==
X-Authority-Analysis: v=2.4 cv=eZ6o7LEH c=1 sm=1 tr=0 ts=6b2bb961 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=1VSHnFdfnKU9UjGYDkvCTQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=HQ2DRE5cJ9zgE-rZD6QA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: qMrBOqZOKN0fJaiotpVQJMUX--6z_Xpj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230045

On 18-12-2026 00:52, Dmitry Baryshkov wrote:
> On Fri, Dec 18, 2026 at 12:16:23AM +0530, Dipayaan Roy wrote:
>> Enable the AV1E video encoder on the Glymur CRD with the CRD firmware.
>>
>> Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
>> ---
>>  arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 6 ++++++
>>  1 file changed, 6 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
>> index 58158b51fe29..7f15774f05c8 100644
>> --- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
>> @@ -589,6 +589,12 @@ vreg_l4h_e0_1p2: ldo4 {
>>  	};
>>  };
>>  
>> +&av1e {
>> +	firmware-name = "qcom/vpu/qcav1e8480.mbn";
> 
> Looking forward to getting it in linux-firmware.
> 
>> +
>> +	status = "okay";
>> +};
>> +
>>  &i2c9 {
>>  	clock-frequency = <400000>;
>>  
>> -- 
>> 2.43.0
>>
> 

Hi Dmitry,

Thanks for the feedback. I have initiated the internal process to make the AV1E firmware
available in linux-firmware and will keep you updated on the progress.

Regards
Dipayaan Roy

