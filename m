Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090432;
	b=IvLlv/QyhosJFgL7AtqJ5K1z+fGUpd8nNlsYwWgZ0zwh7K06BW8Ictu+M5r+w1lRK+RE
	 0UexqovGQfXhbDMnhtcvJZvN4lbzl6s4Qw+zl4q8/eD66peO02GWfAHTKLbxTdTwXzBEm
	 lTbDVKFihy7j4xFGRZPauXHOsl8zfo7F/DqUUIPubffwxWnlRaEK14Ig7K6gUyib0u1qA
	 aLHNgraq7zvhqsHvObxThlvA3naCVNZNOYcw9JN+wjuHdQLRnJW5li70kLMIwxMOFWYQ/
	 fteL7Kqf9Q54ad6jLjMZApR82JEKbl/vGOtJAoRqN87/K0j0Cpqxa0c7a9GEq16hfpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090432;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v0aE1m1RIg/nNsnLrGLejYFGLrkA8NYI2MjbeaugSCY=;
	b=NNFINH4Dswlc7VneMcQkdPoFIvrciYy4xuldfj/kKbW+BE7T93TgCN4AbgX3X1YONOoN
	 3vYZ68HPOGNHmDc/J0MU8EhhzU5juMPxDtU2K0QWs2MJixJ/lykTl311tKmIFiyKY8NHm
	 CjzfYxJoSt4q6vGEaBNEQerkAFSEUT+7vUxFl1ILZ8RKoSJDzEUIPdFsJJFU7xEM19D5O
	 H+GPjoKcp3pBHoLicshgKIbM/nqAwinyg5sIyRzZ9Y9c10TXC4O3KXNHquXINKqSJSCGa
	 NS28xSEt1ko/ncngIS9tLLL1ybeYAh1H39sjUQSVdlxKYU8K3kg+7HyVwW/zAJCiUaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NHamAQbh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hNmNToE0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36379606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 02:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36379606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NHamAQbh;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hNmNToE0
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B10XAqm1007927
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 02:00:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v0aE1m1RIg/nNsnLrGLejYFGLrkA8NYI2MjbeaugSCY=; b=NHamAQbh/5iYRXuA
	3Xeur20826POQz4z+o/z5kKoZ0myNhIzN9UMP2j0vCqYXr4r4OFQghUfxfZ9JLh3
	AmH/B+SnRG+0dR7sdtcDuHhe2GN20u/cwNLeT2F78SuoLu88CTze4i6l9x+U7MC8
	IkSHEsGiUpj+3AFqNt/FMwN+n+bgGar+79M3Qctv5B3fqylC2TLDKOUL0ZdqLF/8
	66gdWKl2p+n18Fq14ck+6SVn/FcQebYM7eTx/UbAdEsKn/qn9QbziWQe2HQfYYvJ
	YXSQn4N0pVYlo8F6QKbgz1vjltOnQkNNnoSTae+VjPUwgyRHhNDGwr8Wi3czPqXS
	OzPc+Q==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xykap1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 02:00:31 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b60129a46eso2817462b3a.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 18:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796090431; x=1796695231; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v0aE1m1RIg/nNsnLrGLejYFGLrkA8NYI2MjbeaugSCY=;
        b=hNmNToE0jq8TbNYrcyJY6XT65OU5zJIyL1qwHGaFVpkQwxIz4OF6o9/sisLjLLtq+P
         EuAT3y6H70KkXMTONhyvewbdPZZz/rBdwy9lkq3BvIvdMrK8xqyuypFVgxRwgZpw86BA
         7nS4ucbi8069fZ07Ohb+TcNXtBIUWlEWdaR5l5jTtZ6FUxBMPkzdp3zkGeln2Mi20geb
         1PZC4aVhQBXgaOjVr/Pu4TK1i05zJxMEGXcmZ9j/lh6Ylp6cIjpBLv3ODVAbnbm1gdH2
         Eh32VFESfheemhzNEm9DUHfqu23ki+gEVU1U4dZM50FNqrI4qkSY9ho9GMv/srmEVbO2
         8wpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090431; x=1796695231;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v0aE1m1RIg/nNsnLrGLejYFGLrkA8NYI2MjbeaugSCY=;
        b=lxP0bSgUP30cHMBkkDz+aogpLrFq1jocHvH/dG5qQQLBGNKckoWOOUbrR6jvQ82ecb
         +cV/IOS9UDbGv15whVQviUwK8GhvUgrSxYVTmiYWQxHDuNsaNl3LJfzwu468Z4Tf2sHl
         4jL2hFJBM8WKPIJILku/S2C9tofg4khaJgvnaGSqGBky98sdVxzaTOeWkZ9o5h0lLcdw
         29jnweulJbCBm1N2LjRuWkFNNtFYVOmoJ8TlK2BOw6wu4hjO22xHtbtCtnG5LP6KVAT3
         lFuEeGEygyj/PYZdOonBb4MbAXNN+GQGjpFmbjTWfYCpAvDnilZf/1DLVhT2OR38B89M
         Xwgg==
X-Forwarded-Encrypted: i=1; AL+hErE5nEj5w9st3i9vwR8I0w9eTP70lprHqISzuyAkZZ8en+iDRJt+K9eFzASsqG5T3UclcDtPGv6MzXia@vger.kernel.org
X-Gm-Message-State: APuU4Z8GvmHxUSfOVyZANFDpnMJCiHADWvYvLnbHb/Gpk25N+kSNznSH
	AWj2QtXwdSac46LjQ4iJvX5DlLMONVAbLYf364ySu0JvkKAj4FVyXL8Jl+gITIjk2rqnNAjrvp3
	4oP9z4ZGpp0JZ9X1/e8XXufFMAS1qbRYcBPH0ZXIeWH3VDum5zYY2AGx7GAfb4eob
X-Gm-Gg: AZFdTZcU+V+UEWRLp7COgvyYU2BnejozQoXjZsXA5kCSUurn95NsMzZ3Q4E/gdbXfT0
	geGuDjQpAZJyq4bsikx6GSOkGxhKjCDAjGhcAYJhxmsZbPyDRg4xOCxSfnOiKUPbdzQe161ZSd0
	1h8nz2P1cSvRyub7nkQtLltctV6Dpo1foZ46/qd3GxIU5yQXUdOURk3h71RNwTpq21G/RjhIGFM
	K2i2R5pUip2woohjsYEcZ9j7YpxaE2eaW8kCqDE3VLpZcEDN5NfVYEtKT3z6IBOKil7sUOHo/Pc
	pB6hducIhBYgQ9EA1YQZCsnXofiJB5R7WBOoecHghIk0ac7p/tc/fJ14YeQAnRGsI+fg+6584HA
	Ds9FEtBrCmGbrCufKsLjDaWEX0/4lBDn9hM66NNp0kZLSuYQGjjHj8+2DP8R+8srBFa8NVogIKU
	D8CLh/kzANIUqfO2OCi0tQhGM5dXV+IyeOMK+k32cB
X-Received: by 2002:a05:6a00:4299:b0:881:4b67:ffd with SMTP id d2e1a72fcca58-8c87bfa7f89mr35374730b3a.26.1796090430500;
        Mon, 30 Nov 2026 18:00:30 -0800 (PST)
X-Received: by 2002:a05:6a00:4299:b0:881:4b67:ffd with SMTP id d2e1a72fcca58-8c87bfa7f89mr35374670b3a.26.1796090429955;
        Mon, 30 Nov 2026 18:00:29 -0800 (PST)
Received: from [10.133.33.221] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c8707792e8sm19169081b3a.7.2026.11.30.18.00.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 18:00:29 -0800 (PST)
Message-ID: <bfd7899e-b975-4010-90b5-6035fb96178a@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:00:25 +0800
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
Subject: Re: [PATCH v2 1/2] arm64: dts: qcom: maili-mtp: Add WCN7850 WLAN
 support
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261125-wlan-bt-v2-0-3ee862fec57a@oss.qualcomm.com>
 <20261125-wlan-bt-v2-1-3ee862fec57a@oss.qualcomm.com>
 <8ed56fbb-525d-4948-84cc-cde5196871da@oss.qualcomm.com>
Content-Language: en-US
From: Yijie Yang <yijie.yang@oss.qualcomm.com>
In-Reply-To: <8ed56fbb-525d-4948-84cc-cde5196871da@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwNyBTYWx0ZWRfX6Rb5YwHfxqln
 bR/qsHMQGJDaxWaEflSegLveTFUXVpAKKHCN+oNZkcbO8ppo8d7TZFbLuQ1P+RdzdzVlVfpQg/q
 nmSEIxvWUpRC0JrKs/HkrKLkZWbwC0tTVveCr+TCMijf/35iDDi0PctQcYxVz5I1dO+t8BzyQF2
 Jw6guZzQKeBSyqI/SearilyAPSVlYmjGSqoJoTCSe8GVJ4zKDZWoTCtPBg/uzk/2P5fYQEoKJNF
 Ee+CW3W618CkZrKVorQHQhstfqP/oWeUTs9dSF3OsYJRPVlFew3cUDeJb/OrdOi0Zrt2ew6K9R8
 cKOju7dS0ydhNI/oohdtvqz+qMp/aZAzyafjwhdpNymg8JIqmCuAWR6f3jtzctP0CEYDrrE7IQG
 PJENQ0qVaZ2W4csvTmFTdPzbt6AcfRPOAmo/H/hNq+2REHFykulBa4Ld7M4Wrr80O964w3BW7RU
 jl7Vcp9SI50wWOEddjg==
X-Proofpoint-ORIG-GUID: UdwmC8iCT-oAEKHCaYD-a0Z4p9lrzcXQ
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0e2a3f cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=n7kn6OGyA54o-psXFsIA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwNyBTYWx0ZWRfX9JNrA3YZXTEc
 a3D8Afik5U1wq6oCbSTb9bGhz66OUWoHVuYJ4l+XeM0h1pI8NBQw9Qi5PZ/lKXjaYdOiT5KQXne
 IcQrep/453i6Nk03ZGXni/FAaKAYvlM=
X-Proofpoint-GUID: UdwmC8iCT-oAEKHCaYD-a0Z4p9lrzcXQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010007



On 11/30/2026 8:33 PM, Konrad Dybcio wrote:
> On 11/25/26 11:02 AM, Yijie Yang wrote:
>> Enable WCN785x Wi-Fi on Maili MTP board.
>>
>> Signed-off-by: Yijie Yang <yijie.yang@oss.qualcomm.com>
>> ---
> 
> [...]
> 
> 
>> +	wlan_en: wlan-en-state {
>> +		pins = "gpio7";
>> +		function = "normal";
>> +		input-disable;
>> +		output-enable;
>> +		output-low;
> 
> Drop output-low, the driver already sets the output state
Sure.
> 
> Konrad

-- 
Best Regards,
Yijie

