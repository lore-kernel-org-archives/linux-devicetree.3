Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896952;
	b=MJDMeGH2xcmzVzOupPiZmDkFt+UC454tvH6ODtUiT5JAmFT0auUt/jWRbS7Q/utAPWlW
	 EbRTmGaTYmGwfC5tyyZnteamL56inf46uO5yFhZb9v5ekNIKdhyvNiXIVXBx+AHz83BYB
	 fIVGs7yVxvyzF1e4qYR5x8XrMvL7xUPQHJUuttLsKkBoQudfS3YzAUm5Se2YVEndhGJjb
	 6arbQBM2Vx6CHZCWu06OY0Iico6KbRczdh8nsZoJMSmA+Ey3IosdQ/qjkj2tqG0Zy+rAy
	 2Nj62nS3RT6M0/AsuaskrJ3OLmiknx76XgTex004IMQcBzq9SDAlRPGCvcW0XD91AUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896952;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=szawMOtgPtaVupjJpHUQ11uHahe1f5FhB6c9ftBMzmQ=;
	b=pTM2KTPlyHotWgQJEMHIrxyO26eip+jsF5XKAehNKVr+fAGQKIwN3Cks40CNuSq4bR/M
	 XJYQDsPwOsgkqwGdJHc+dqrkK0u2QDOZcLlehcNhH44nHYXqpvhbIYD60OwRPbWlrkwFh
	 fcDor42+6G1rFPi7Cbvuk1iSHWatOjjjBPPZkWASi2CD1/qOOZtd7m8O+aR/QDRlGow0M
	 G3WthGSlKtFoMVdu6sAvFBbvx2ouRP9dYI+K6VMPVP4UVPrqRfmVZQsIVnFYRMQCDVoYO
	 2kKICRc1/6fgYas7N1hIwAW65pYDaZ1u2dUmZPl8MIViENmlQHWje+scHbr6/dWp+kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X9hiABbs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MWbJHa+4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31698606C258
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31698606C258
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X9hiABbs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MWbJHa+4
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6XZJL2749078
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:02:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	szawMOtgPtaVupjJpHUQ11uHahe1f5FhB6c9ftBMzmQ=; b=X9hiABbsWKLaZVb2
	aRMNV1k5diFJR7r1KaOy2W/QgcsO5lRCMkqYDTkcK9geu+nAsFspevltX4DPXFN3
	RZtM5AIRzCNNo5x2RVZodch7YMewJ4emcfTP2Btb6JKoM5JBIbH6EVTC4OQzOb0Y
	J74mxRVh5PT1ffG8uk4Jdoae5MPbk9YKTuPF91xvtzxA8HIXEBh6CKKps3IkKJgy
	PsVAfYivzGmtikbkkm9Ncmo+yqVKJt63kze+pcN+lwqoAUPu0WSj4DPEcI6d7bVM
	sSftKaWCNuKhXBzPEZv5I4u3vvqpSZKUkxT/zlWtz52nm4jNVAOAALuWFrtxNwGm
	7F/k6g==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3bbnc1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:02:13 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41b099809so449853a91.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 02:02:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796896933; x=1797501733; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=szawMOtgPtaVupjJpHUQ11uHahe1f5FhB6c9ftBMzmQ=;
        b=MWbJHa+42YFbMmRRcnJ3P6Rc8YOiy96yEVHVOUc2ikXjNxRdt2wb8M78VHBo5AHRjs
         /kuJ34WvKZpxXUDuAMEd3lzAgERtv+IiBP+f4dnsR6/fYpZ3JyiYUF6xt3beCVT6by2o
         eY7a8+EHcDD2YqCPccQTZd9012q4Rw6029/4eKDDVuL68mejJbmcYDWrrK4VAxw0KPs/
         mirQKi52BNJSoSBSgtjsdLW+AOS65Q7LrEaofZwm+wzOLYLlkdvQi+m9j9PU9kDG0LB3
         Nzp5FuD4qffgmdg1nd9ewedtxLhVfoFIKM4c6+fBY91cNhT/acgDXvRjIb6t5F7GdCXc
         zwNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796896933; x=1797501733;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=szawMOtgPtaVupjJpHUQ11uHahe1f5FhB6c9ftBMzmQ=;
        b=nPGpmDKUn5+MPkNOerCESfgty7a0KCMEe4PVicGw5g+ZQgB/7QYS4go46gHorAUmAy
         +7/+94L9RvMaLjJ9QChgiQZMtaD19wqHQTOfa/xLdrkeadrpckyveEIwTF0s3DUPFoS5
         iokZAxB8fgZmzMQskzlRXLJTCPCDkXNAXbgJbWNt2+wa91jWp9iFGR6CHtNFXc8THP2h
         97zBnirlcf4Q1RCuFAACbuNN2cKJa8muxU/g3D8OqVIW4ppinRisBI3jwApW3Q55nIUk
         UBMjLMEEdzO9BuKLek6u3dr+Oak85FvI2b8LYvF6mBdIqxjCVYUuc3sYHyK/N77Rrwyi
         fTBA==
X-Forwarded-Encrypted: i=1; AL+hErHs4/DycPys2nl7Av3UmADpLmyDTkRuOKE85vywqk06d5HXL8lL0PqMVpVoTNmo5cl9kikzhJZd7R1T@vger.kernel.org
X-Gm-Message-State: AB4q+uGqfPBb8NeCYkihE8hMDux7OQnEQuWe8t/Ne/3rhHBAS5XMl1hu
	8VnC3NNBBhTfcaFDDznqpqiD22ySK6fJa3OoroQU40ibRZcWAKUKF/LS83srcs7rPNmI1k0pfos
	jOlc57yRb49Rzg6DBcfQJtLNFsa4Z8Aksjvim9I6r6XR7u0ewlm8afJ4+KLmkDlcH
X-Gm-Gg: AZFdTZfZctRGyjjo7h7qvotoWyJDll/YhWqW62hn25JRTxd91JhF2rbsfOUzIsxbE6D
	MF0YedCZkZHfwTgyHShxVXC+KR50RaNeLfhPrGWxyu9YqO0j63hrQWR2nct+Xk2PQv9Aoezy+I5
	/iuRCL5rNF0iz2wFN56kW4eNBlpxHFp5LV6atuJpdIvYOfWGCK0LYiTIxfdvzJ4YHEbwGvjFsXZ
	3NsgITIO9yOarfBO5oMduC0gLXTpkNrsbdTzsJ4iIpAGexes3AYnjJGyv/qOMqL/pY6N8xKb14O
	3+4vaAMieO0wGE9vnGOlwc7bi3PE6oDUeOY/w9ILbL5slWstw7n9OLTHXWN5n+uwL9mokeqxHQ5
	CkduUvVacm7sqzlOYg07UU9GAIxe4+BF4qjB0h64YcTvhNU8OAZgwWx++kIaoCvumhhdORAMQk7
	A=
X-Received: by 2002:a17:90b:2d50:b0:3b0:bc3c:3e7 with SMTP id 98e67ed59e1d1-3b86f6ce764mr5641577a91.10.1796896932586;
        Thu, 10 Dec 2026 02:02:12 -0800 (PST)
X-Received: by 2002:a17:90b:2d50:b0:3b0:bc3c:3e7 with SMTP id 98e67ed59e1d1-3b86f6ce764mr5641542a91.10.1796896932137;
        Thu, 10 Dec 2026 02:02:12 -0800 (PST)
Received: from [10.217.217.47] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a8c1017esm684132a91.4.2026.12.10.02.02.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 02:02:11 -0800 (PST)
Message-ID: <a7508b06-ea31-415d-887a-b4320aee1c3e@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:32:04 +0530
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
Subject: Re: [PATCH 1/3] dt-bindings: pwm: qcom: add Shikra PWM controller
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-pwm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261116-pwm_qcom_shikra-v1-0-67ee4553adc5@oss.qualcomm.com>
 <20261116-pwm_qcom_shikra-v1-1-67ee4553adc5@oss.qualcomm.com>
 <20261116-grumpy-pudu-of-reputation-9fb39e@quoll>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261116-grumpy-pudu-of-reputation-9fb39e@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzOSBTYWx0ZWRfX5Rt2m0WSc7b6
 kCoo6cetVg5M427fhcnm/ibFDIgJz3f3f4tYOr9ucKASFrZnO5HYnwDJ+O439UzXEd5RTRDcUNY
 Lo+ASjOQM3kpHl01TCBrwdy15cSX7z8=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b1a78a5 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=hoXzU7p_9dS_LTsaEQkA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: kFUIHW_fIrSxxj6-zhw6gC9vuGhX_6vk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzOSBTYWx0ZWRfX42ovRLPg/vv+
 7s2tbt13d1fmUuP/4/p2uM2EHkBaDkRPQvopmUMJ2WmklWElfNQ2uGxndkhMVdbpf32lBFU++HF
 yq0M4YPrphzJFgsLCbYvQBw7uKr9+CzvtYDwJBJvPJ3wYTaVvu0Lukabu/kOvuQqPXagWC4qZI0
 krggXkOpSFaW9Wipk76Okfj8e3Ub+BPrXAKG1ceIgomHPfGPxYmNRExDD9kS4wwdd+YWfBhMvYV
 f1VfDR/WQC/TwhsI2n7SDE/FLAv+S1sRejcFXU2r1eRAgP81KDrakuEEo6V7QPK4C0hesOjBTjY
 vu6gjgL/udXlyxp4qN+8Ia+wNE2+WfIWjSde8niL7bwVdl8RgwHWM3ySVtVYopxlt8/pPNc16uJ
 xXw4CaTO1EGUfV5Rufj4gYUvaZ9qjyzuQRwiQdpawIGJQ/EbHSIYBnv2QPJ1bZjJsoP6CihniTS
 Heia36muIUx6PdZIqrg==
X-Proofpoint-ORIG-GUID: kFUIHW_fIrSxxj6-zhw6gC9vuGhX_6vk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100039



On 11/16/2026 3:35 PM, Krzysztof Kozlowski wrote:
> On Mon, Nov 16, 2026 at 12:29:48PM +0530, Taniya Das wrote:
>> +patternProperties:
>> +  "^pwm@[0-9a-f]+$":
>> +    type: object
>> +    description: Per-frame PWM channel sub-node.
> 
> I don't get the need for the children. The the parent has pwm-cells, so
> it should be enough.
> 

The child nodes are intended to support a PWM hardware variant where
each frame has its own independent clock input. This structure provides
forward compatibility with that hardware configuration.

>> +
>> +    properties:
>> +      reg:
>> +        maxItems: 1
>> +        description: This frame's own absolute register range.
>> +
>> +      qcom,frame-index:
>> +        $ref: /schemas/types.yaml#/definitions/uint32
>> +        description:
>> +          Hardware frame index within the PWM block. It is the PWM index
>> +          used in the first cell of a consumer PWM specifier and selects
>> +          the corresponding enable bit in PWM_TOPCTL0.
> 
> And this seems to be duplicating the value passed through phandle/pwm-cells.
yes

-- 
Thanks,
Taniya Das

