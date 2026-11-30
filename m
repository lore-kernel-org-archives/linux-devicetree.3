Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042020;
	b=Hjsk7jmi4qpKx4R3xAe/BGLoEVknqzOtLhCASQjh/ZjInU6jJperTWJj3KtGny5UeE5N
	 geuVTP6zCIkSnghUIS8btNmAOMwfU9FnM2wTjLXnDt8TELhKVj7E/sTs1mCXKSVQlnIIy
	 b6y+Xkst4iqoh3C5f0CIJ7YQpya9NFPp5jKQeayA4Yq3iq1eYkqDUdCgvIEv2L0BMf0q0
	 FBycLnZCNkVHRAoq6/vW7avPNE7OnT/j54OItWR2a6Hjujms9pGT9YlZpy3Ld8/TPp0VH
	 sjiXghx5BpsfS1pfIhRzUEKPBfJvJ5Jd2YSR8/AzvYzyPDuJXbI0pt4ltZYS1FtLjUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042020;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+QXKwXlzqLGvgAQ3lXWWZs0nYjlw2UmgNfpDP4UiFvw=;
	b=TxfrXHOBV4oSg9rDCHUaikM6gYJnz6upqgTcnciVJH9WST5Fsuhej65l4V46VAadOrmE
	 fhEEVxpW47soie0rDdTBUrldgsOeEUb6LpmE9lfn7U3/POTAMJvmEnraqOLeRLMxijPkO
	 SAGFN4Np133DYy4FTJfNBWdR4k2GPsTTXRfsXXtCcLAgkEItuEJDPvsz7Cw4blGi1GAyC
	 W0ZsfKkACG8l2GFE434l4u0wmMWUTIhlxC3FVPm/c1AbAfYP9uHKvS7lPpYvQXSHeoOVr
	 k1oyFz7UvcPdpbn75gq8YoQsj2PsV4khMGECdZDa44A/a4ThOstn/oLZFNKM27SgZrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C447KZQ8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QSO95TBV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 483A8606A325
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 483A8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C447KZQ8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QSO95TBV
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UsIk1721304
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:33:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+QXKwXlzqLGvgAQ3lXWWZs0nYjlw2UmgNfpDP4UiFvw=; b=C447KZQ8v7xe+Asb
	spDp/4Vy67ESUYlrCTKW4oNVCGTaEcqEsz6lGWhYYd557A8DodMo5gBvIY02nARN
	+1xwzx1XuONRyXWlDc++NgXybz4TKa+NyYwYrPSi17ZcVi67mmbi7rDSxW52ypB4
	8rN2j3FnJ7fjEqPndVpUsZ24igPTMKBmdIxmhJRyVgAI8bxLOcOvHD3Y51LNn5qo
	3eSzaNJqB+X2Pzjgjga4KVFI8afu+/ZBYvEvs2KpNdYj9p6dyRdoP0J2tez7CMCP
	mf1tWckaOOs0Ltvqy8OTNiAkqvo1+5DHsA/t2Dk9igExitGUCVhC3Bhttc8Qng7S
	80qdMg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfs68v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:33:39 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f1f1f2ecfso87406585a.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 04:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796042018; x=1796646818; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+QXKwXlzqLGvgAQ3lXWWZs0nYjlw2UmgNfpDP4UiFvw=;
        b=QSO95TBVlI5gc0uKLinq+dKyCnAXayNegjkKQH+4X3YtncuYOO3SgG/JlkBEv+BEE5
         Ev6dbPV3fxF8getw8W8fwLREvUDqi+pvOLZ0wOsR5Waw1VPY8HC1r5XwpGXVgc4N3qvf
         zoVgGD+W2apF7g21lmPL1Vdj0zRjBfP656hE3fOj0kC8QI7YKWNcLcqZeSrkUtdvE9dZ
         kUwVbDpaA/u9wk0Ithb7ZCp1CB8+M+OrEeSuIWpYB1mCJ/3gRE2LsqH+OpDuWZvC8i0I
         ZvbBqZU9SI2OOGo3zZMEeI7ALKMxPjgd4w5aN6NzRxGeZ9KYHv4thjFFIBRsjCWB3j9+
         bxhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042018; x=1796646818;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+QXKwXlzqLGvgAQ3lXWWZs0nYjlw2UmgNfpDP4UiFvw=;
        b=BkfXnQt13T/ftn/Y795m2yNlS9fY6sdmdTd+r/07gTcr++6bHJ3hcWYAHStqxYk4bX
         +z3WIAaHQC6r8Pje5fNVeIDc0S4t2GENQEz55Ky931CvSdeC5zOQH7Nnp1tD44hkbUni
         z0+pvgF2t5bdehCM3bEPfCNuusKAxU+HTK3vPuf2nMme6KCT9rKt5f22RliGZBUM5BDv
         pAgrLBQHcSpNPiupVU6t3ROhiNGEyavkqKC5pOE5RNMpN6q4vy5VssTIKyeMfiGUnk4g
         w4MYOy1AG10mTiZ+gn9oyvFodxxDRzl1qB3a1XFC6NlnO1EDWlmJaEQ8eSgjRcJ5iMfj
         UB4w==
X-Forwarded-Encrypted: i=1; AL+hErEJEvNjLuA08lZigPAJ/sJqCcc+Cv0BeDJNpc+U/sxSaciDM3idoJGHZwVbMmsuPNPZ1GaH/fntbg+G@vger.kernel.org
X-Gm-Message-State: APuU4Z9Y/N8ZVttxrW1P2ieyduu0sDZOTq4DCjw1u02uyVuVhh8fIrZe
	FuXUZA/9PmCZ/B+TrFq6pvJXAzkTLwnNb9/ANtjW6TNa/tzq4LJvmNX88yxWmMUYYaQUQ4txfU0
	vyEWYaeGlsgeB29zi5LwR+09i5qJ1cjVvxQUDUwkklOaSpdRC8kuSJnYYyHetfWm9
X-Gm-Gg: AZFdTZfb/AzrF+wKOlhFGsBoknufRmcxu3+9ZPY5bWDY/hZUxO7NLKPE2V9n27oI/la
	uRork0iekhFJZK7HxutfrWAowe+f819b8HbSz6+2U5tHaqIviimXJHheKBy6Mrt17vu8f4EFrP1
	MZXVA+W7LPOGPtNdTGpesr7TffeRZgQkFy0wMuwwAHkPmLzNk5pq5ZNqWIVHHBobh7i469Dwwrw
	1Rs361ZYFFcyVgcgDkmAizGK2nZL+97D/c+tmeUYiXOqH35Yi1EPMziyK+ZQEFrU/KZBAkXsLDj
	bLm56lPJrGVX5GHUq4CV69RerloPLFL16xr59JcQbjXE1tPeUE+WyqCBuXhfy7qI/mavLneLKBn
	RESdo1JnHIosNjsjhMEZId3LUsZPuOJT/oiVqkGF70qZyNhqs8wn+B0240HcegJ+WXwQPupo=
X-Received: by 2002:a05:620a:8b8b:b0:949:5a32:af48 with SMTP id af79cd13be357-949ba96eaf6mr4818934485a.3.1796042018610;
        Mon, 30 Nov 2026 04:33:38 -0800 (PST)
X-Received: by 2002:a05:620a:8b8b:b0:949:5a32:af48 with SMTP id af79cd13be357-949ba96eaf6mr4818929685a.3.1796042018029;
        Mon, 30 Nov 2026 04:33:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba854bed08sm12296379a12.30.2026.11.30.04.33.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:33:37 -0800 (PST)
Message-ID: <832af89a-f40f-47c0-9d6f-897c311dcec8@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:33:35 +0100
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: maili-mtp: Add WCN7850 Bluetooth
 support
To: Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261125-wlan-bt-v2-0-3ee862fec57a@oss.qualcomm.com>
 <20261125-wlan-bt-v2-2-3ee862fec57a@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125-wlan-bt-v2-2-3ee862fec57a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfX2mDhG7qvvpla
 O0y13n0HGH42L/D9g4YQM9r2cR+kY2UltZMDxr3H6CK/90yzbMqidY92XtfoeF+uvQzvU6Q6Pkk
 JeJg+e2K2N/9qtc1C98ZF57cVdYWWCU=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d6d23 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=iGBEZboIDyvWFR_Lwh8A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: o1MsdvE7qM-ul5bc9hnpY5H7I42yUXyk
X-Proofpoint-GUID: o1MsdvE7qM-ul5bc9hnpY5H7I42yUXyk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfX2TF3+yDY9y5/
 OnSSbVMv/BYn5z0V+buvO580pX2w0rihw1JPDsxr2gakJKJR6zS7+DWQU00n5U8ewyseqbkWK2v
 bFXsrdNn5OGaLfBDzdaXcnhOQB2maergkkgYNNpOKDIep/Zo5XJ9hXhMookZQdCte2UYeYd/doP
 0FfKaFmI9zyc4fExcvpQWMSZ1d3Gxck1VdEQsb1D9y3z/zbo5WCq+zG4GJ04CHQ2EalKIoRbEIx
 BysyiJFQ7z3KdnmQGFyKJOMlFLRPicJ4hM2qodyH4ZkJSqCgf7mbGWFT06Uvok6S/sYDmp3bACJ
 tuEH9ZgPtxlXl+uwOvap5xKclV/JjhPJbBMFdUf4Obo9MIO/vW7ZDXFTViY1rhPeAa3YhFxI4RI
 QfTXrqq/Fs2qw/Z3LjbJnMd3HfkDkW8dSyh4ayxAYqduOal1Z7BX0FgNyLjMwOTxWSFhDTOAT2n
 x+Y3tRpvzWqqAuAqppA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300049

On 11/25/26 11:02 AM, Yijie Yang wrote:
> Enable WCN785x Bluetooth on Maili MTP board.
> 
> Signed-off-by: Yijie Yang <yijie.yang@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/maili-mtp.dts | 35 +++++++++++++++++++++++++++++++++-
>  1 file changed, 34 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/maili-mtp.dts b/arch/arm64/boot/dts/qcom/maili-mtp.dts
> index 09d5ba419015..3beb1c7e9d50 100644
> --- a/arch/arm64/boot/dts/qcom/maili-mtp.dts
> +++ b/arch/arm64/boot/dts/qcom/maili-mtp.dts
> @@ -146,9 +146,10 @@ sdcard_vdd_3p0: sdcard-vdd-3p0 {
>  	wcn7850-pmu {
>  		compatible = "qcom,wcn7850-pmu";
>  
> -		pinctrl-0 = <&wlan_en>, <&sw_ctrl_default>;
> +		pinctrl-0 = <&bt_default>, <&wlan_en>, <&sw_ctrl_default>;
>  		pinctrl-names = "default";
>  
> +		bt-enable-gpios = <&pmh0104_c_e0_gpios 6 GPIO_ACTIVE_HIGH>;
>  		wlan-enable-gpios = <&pmh0104_c_e0_gpios 7 GPIO_ACTIVE_HIGH>;
>  
>  		vdd-supply = <&vreg_s1j_0p8>;
> @@ -178,6 +179,10 @@ vreg_pmu_wlmx_0p85: ldo3 {
>  				regulator-name = "vreg_pmu_wlmx_0p85";
>  			};
>  
> +			vreg_pmu_btcmx_0p85: ldo4 {
> +				regulator-name = "vreg_pmu_btcmx_0p85";
> +			};
> +
>  			vreg_pmu_rfa_0p8: ldo5 {
>  				regulator-name = "vreg_pmu_rfa_0p8";
>  			};
> @@ -872,6 +877,16 @@ led-1 {
>  };
>  
>  &pmh0104_c_e0_gpios {
> +	bt_default: bt-default-state {
> +		pins = "gpio6";
> +		function = "normal";
> +		input-disable;
> +		output-enable;
> +		output-low;

likewise

Konrad
