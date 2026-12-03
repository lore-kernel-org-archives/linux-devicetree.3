Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304351;
	b=lrFP9Yp+B86kAsVDNPww43two3UxbcwMIcl2IivUFgrv+OeNTGPcV1pRcvavHCNYD27s
	 WAAr2gCYl81LK71zi8HcYEvDVn4RhJnX6VhBdQFvaFwELBb3Bz7ZDg4uPoElrCs49Lcu9
	 LRrlXu71ForTbSeWP/87cuovjbxUAHZqLPawbMkBxdR7jGHRcGCS/uftcNeEkQsDik+b3
	 7FO3eVfclMeH2R8759onFTH2LdJlRb+kMT8ACf29DPdyBWM3Rg+j6FU5yJxwuhjo9F3o7
	 YqzVX4toDoobeJqtgNVW3/UlbHrbB1kvSssMD4SPtZe0UvwLQn3x/YFVNkEks4mecqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304351;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0EOiP6u1UQ1/RD5MV24BTiK3hh5o1t4MKDHM7rhpI8M=;
	b=5hKe1DuNIRGbUkcRAAlY/8KlEoRox54BwULXOVBKDLwuYjxIVtowWuuaJWam2lPYzKpO
	 DQ7htzE/iUGpDxomTaS0lwHQKGVpbpEFCdMuxuGRWCp0WhvujMc7PluJGBNI77MtyXuO9
	 GoEM9qaNVM2ueJnNyG/dDm66jHP1SIVqrhjGq0ecfdg2TbZ0phjnN5hhB3aEmegH60U77
	 gG2/7YIk+czvktmhAomhUv1tl3YlE02E/PkQ2JYlEVtNByzjkNnafqzr6sSzfkrsd2UHD
	 3jON+ZWf2Wt4sHVaG9l/j9jc33YZ7UtQgugY7CcquofLpYE7iOf9XDLZzn1nJIMqzXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jcrgov12;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d1NSpjxo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA2D7606A33B
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 13:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA2D7606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jcrgov12;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d1NSpjxo
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGYRf3485621
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 13:25:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0EOiP6u1UQ1/RD5MV24BTiK3hh5o1t4MKDHM7rhpI8M=; b=Jcrgov12fZ4A9tcu
	vrG/M8V3asP3cmUc7Fi4ZdG0PSuF7Jb39ZACIZnZB+zI7/leQPU6bmgbxneUtBco
	QvAuWfHlt7uejkblTwjV3kbn74dWYD8pOBfV5VJAgyrmXFrIlHybQKcGN8NIBzoh
	KSBh7beIx3G1HfRZa20AD4vTMXSGu6vdp5n9mlqUKme6klx983ztADkcDUixnJMB
	7Ju5JDK7tluIdpIZGukFwwZuPyaw8NvIb1sRPmEXcUXB5AsvnTLMBTtzlnLrqrN+
	W/h5x8lxnC1HzxiJxlir2H0nhVTiWWyKitFiTrrrUKQ/woZYgAgNg+fwRac+2aEH
	jKAYOA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g41n5h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 13:25:49 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f2c0e6653so1449998285a.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 05:25:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304349; x=1796909149; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0EOiP6u1UQ1/RD5MV24BTiK3hh5o1t4MKDHM7rhpI8M=;
        b=d1NSpjxolhNJSY5HVd7KgHyVwyaemKv3rENxaoqU2NLyojmCoZdpJw2NiiftZzOLfY
         hSC1TmMr7lQyZRTgMQclXdbw5IhecBaGly2Ce6SW51BFiEsOG5fSK/qkLi6kIiHcQqju
         6tmNys8dIa0ccN4CbqvWMT/OixAagW21WHHRAMu3/8dcado+CQ5eP0HSYv01EFNm0kI6
         TDoAJ2R06zorF8TdXE8Qk+9a+bdeH8CmHHs1Gaxyal9LNxbxNIaPcakZK0bNnC56ZGmZ
         veFMLUSJTW0S9+f2wvOQBYQrhUwxE1QTa7AQ+dKcbO3afFAbpk8jyIjF2lU3AnNVNUT+
         ui0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304349; x=1796909149;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0EOiP6u1UQ1/RD5MV24BTiK3hh5o1t4MKDHM7rhpI8M=;
        b=e3tXTCJ5nMNNFnIjvdyHLdwGW5pT7paLzJqBcfPq1flTvoN3yZFdEWQwNIQRg6ITXj
         Et0ZRWT6n07Q2NdJb5AyBSdtnuWtI7XYhq2ieqeJzpyDLGkgx38/7IWYx9qFBtpjX5i/
         UhYoZvpRLnnxhfXg+dKbkkaZIUa0z78pX7llZuXUdoi/x8rgziYP6iYHnbYcAccL6m/R
         Ua1CmrbSjRkeDTV6EoF9Ork+7sEiDB3bwEyGqmlaxHFN0PZAEqEYHpyR7hcoY1ypTrjQ
         eVR8eC2e4Q150TpfHnMKA3x7YYWf3hndIEabrVho8RvS+YX4aaBbeefT67l3TdqznOp3
         NOYw==
X-Gm-Message-State: APuU4Z+8zm4n1ZlkMCEUa89/RL5HQHV/LAoViaG8X2/M/1xmQ0BEgdwY
	2RI/2VearWhvcoRPwJNqcKqQ7fBfGxHGAKxPfN3sa0zIFHUHX2a3EXfcMuHyGdkbZ3w+fExJGMn
	D6tIs1B1iZev2JK7GbTbddC+9JgrIfcI0EEhH4hLvpC1DSIlLqSKhDccrp1tNJD7Y
X-Gm-Gg: AZFdTZcTzspqEIRFCoJAS2+tH7Sm2SFFooRpWP2RVglZbwB2dIo/kAbcDdAysyl33jv
	MtPuvYdEz7gudnM/FakMXfujQ+/z7yua4cBuxj+wkteYn5lRipPQe7L7MaDA9x9VEcbW8Orm3wm
	/L46gM+iUy2kXcDsVhDgb6Pgvv+tIxurgm1qtmExJmiIiUNAjeWLUdxYd35bdRkEpWofQYkf88T
	dpFqaExTTQ0XPDkfWC+zpMl8ZNFj26RbvXkOliAgfgwN+Rrir4xchNLhTz6j4waESqUVd+FcPhg
	mtKuiDeekEo9Sa95GABMT05ocs/x1NdRTw8hsQE/C9F46dYlFzNjVztiOsusdc4vUarB8myu1EP
	O8BW2PUTfExezwefDdM/EAYWptnqWz8WvfTl5tFDn0QGnm7O0Msj/5QuKQccgxQdc1ZRl5Ix/5e
	n/
X-Received: by 2002:a05:620a:700e:b0:93b:db80:e0cf with SMTP id af79cd13be357-949bab5101emr7603558085a.60.1796304348749;
        Thu, 03 Dec 2026 05:25:48 -0800 (PST)
X-Received: by 2002:a05:620a:700e:b0:93b:db80:e0cf with SMTP id af79cd13be357-949bab5101emr7603551985a.60.1796304348037;
        Thu, 03 Dec 2026 05:25:48 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb905f1489sm825160515e9.0.2026.12.03.05.25.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:25:47 -0800 (PST)
Message-ID: <dfd8612d-fb96-4f8f-9d62-a35a97f72b84@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:25:46 +0000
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
Subject: Re: [PATCH v2 1/7] arm64: dts: qcom: glymur: add LPASS macros and
 RX/TX SoundWire
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org,
        conor+dt@kernel.org
References: <20261127155520.358909-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261127155520.358909-2-srinivas.kandagatla@oss.qualcomm.com>
 <sashiko-outbox-237869@kernel.org>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-237869@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b116ddd cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=MEsHMnc-0Csdqs2Sx3AA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX4IKfqUJq0vlW
 jOP36MYixUeN+GO7zeZyvJ8z13nEKNOweZlrmQ/hP0PwpN6EGB+rgap/9P161zemgZbKcGpZyxc
 3m92Lia1gWYA8dogNGnbxQryKr4WJXVuyYRk/69u/FXQr8rdkGfng3/ZO9o5BvEYHHO1zx/2uLg
 On4hGiuF8QUJaA9aI41jFWXecIyFHxTwR1mftN44gqqLnrEdLyqR08nSAltzLsn363jJxajwZtD
 FDTcKmGuRCRlxtKkoYKX+JEXqw04Y3fW+uHyQPPEg5YV664pNf8HwoopwJP18PYmh0ZY8Il9Ntl
 tAl5I6J+TQST4AdkNHBVNQVaXdehhWHUtwoWsPwfF5LoUrQzD5hIQDVQ0eaei3Ybh9gvszI0yBs
 0WpJoAajGUkfaHYuV1pVWK9W4X86OOOuVzS++LAc6MEH+8wcxuGg2K+JkOjgZqPVk+XkJ5wAO7R
 r91Aew12a0opU7/X3rg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX5X+ZkZmUaFwa
 vbm2UHv8Z08BERyKnx9qF70ymad8eHG5SxYqg/rH4MTUKcZtADcDE/WSFXMI91WDLPtUdENtOC5
 zbokwo0KcWHB5tYjmp7C7sitskYahww=
X-Proofpoint-GUID: wU2eK6X5M41IeoIT_626b0UJQ5gqGQXW
X-Proofpoint-ORIG-GUID: wU2eK6X5M41IeoIT_626b0UJQ5gqGQXW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030053

On 11/27/26 4:20 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] arm64: dts: qcom: glymur: unmatched lpasscc compatibles defer
>   swr1 and swr2

https://lore.kernel.org/all/179626972540.564856.9724686092948959567.b4-ty@b4/
already applied
> - [High] arm64: dts: qcom: glymur: lpass_rxmacro fails probe due to
>   unhandled codec version 2.9
this is false positive
> - [Low] arm64: dts: qcom: glymur: undocumented lpass-rx-macro and
>   lpass-tx-macro compatibles
https://lore.kernel.org/all/179571303906.142532.12603531757351486618.b4-ty@b4/
already applied.

--srini

> --
> 
> commit 8d403c82a4073e4e3d1e793a05a1ce2568c6a1a7
> Author: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> 
> arm64: dts: qcom: glymur: add LPASS macros and RX/TX SoundWire
> 
> This commit adds the LPASS RX/TX macro codecs, the LPASS audio and reset
> clock controllers, and the swr1 and swr2 SoundWire controller nodes to
> glymur.dtsi.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
>> index 165dfa11f17f5..9cb7506656fba 100644
>> --- a/arch/arm64/boot/dts/qcom/glymur.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
>> @@ -4669,6 +4669,66 @@ q6prmcc: clock-controller {
>>  			};
>>  		};
>>  
>> +		lpass_rxmacro: codec@6a70000 {
>> +			compatible = "qcom,glymur-lpass-rx-macro", "qcom,sm8550-lpass-rx-macro";
>> +			reg = <0 0x06a70000 0 0x1000>;
>> +			clocks = <&q6prmcc LPASS_CLK_ID_RX_CORE_TX_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
>> +				 <&q6prmcc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
>> +				 <&q6prmcc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
>> +				 <&lpass_vamacro>;
>> +			clock-names = "mclk",
>> +				      "macro",
>> +				      "dcodec",
>> +				      "fsgen";
>> +
>> +			#clock-cells = <0>;
>> +			clock-output-names = "mclk";
>> +			#sound-dai-cells = <1>;
>> +		};
> 
> [Severity: High]
> Will lpass_rxmacro fail to probe with -EINVAL on Glymur?
> 
> When lpass_vamacro probes first as the fsgen clock provider,
> va_macro_set_lpass_codec_version() sets the global LPASS codec version to
> LPASS_CODEC_VERSION_2_9.  Unlike the VA and WSA macro drivers,
> rx_macro_probe() in sound/soc/codecs/lpass-rx-macro.c does not handle
> LPASS_CODEC_VERSION_2_9 in its switch (rx->codec_version) statement and
> falls into the default branch, returning -EINVAL before registering the
> lpass_rxmacro DAI or the iface clock needed by swr1.
> 
>> +
>> +		swr1: soundwire@6a80000 {
>> +			compatible = "qcom,soundwire-v3.1.0";
>> +			reg = <0 0x06a80000 0 0x10000>;
>> +			clocks = <&lpass_rxmacro>;
>> +			clock-names = "iface";
>> +			interrupts = <GIC_SPI 155 IRQ_TYPE_LEVEL_HIGH>;
>> +			label = "RX";
>> +
>> +			pinctrl-0 = <&rx_swr_active>;
>> +			pinctrl-names = "default";
>> +
>> +			resets = <&lpass_audiocc 0>;
>> +			reset-names = "swr_audio_cgcr";
>> +
>> +			#address-cells = <2>;
>> +			#size-cells = <0>;
>> +			status = "disabled";
>> +		};
>> +
>> +		lpass_txmacro: codec@6a90000 {
>> +			compatible = "qcom,glymur-lpass-tx-macro", "qcom,sm8550-lpass-tx-macro";
> 
> [Severity: Low]
> Are "qcom,glymur-lpass-rx-macro" and "qcom,glymur-lpass-tx-macro"
> documented in the Devicetree bindings?  Neither compatible appears in
> Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml or
> Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml, which
> will cause dtbs_check warnings.
> 
> [ ... ]
> 
>> +		lpass_audiocc: clock-controller@6a94000 {
>> +			compatible = "qcom,glymur-lpassaudiocc";
>> +			reg = <0 0x06a94000 0 0x1000>;
>> +			#clock-cells = <1>;
>> +			#reset-cells = <1>;
>> +		};
> 
> [ ... ]
> 
>> @@ -4772,6 +4832,37 @@ lpass_lpicx_noc: interconnect@7420000 {
>>  			#interconnect-cells = <2>;
>>  		};
>>  
>> +		swr2: soundwire@7630000 {
>> +			compatible = "qcom,soundwire-v3.1.0";
>> +			reg = <0 0x07630000 0 0x10000>;
>> +			interrupts = <GIC_SPI 761 IRQ_TYPE_LEVEL_HIGH>;
>> +			clocks = <&lpass_txmacro>;
>> +			clock-names = "iface";
>> +			label = "TX";
>> +
>> +			resets = <&lpasscc 0>;
>> +			reset-names = "swr_audio_cgcr";
> 
> [ ... ]
> 
>> @@ -4787,6 +4878,13 @@ lpass_vamacro: codec@7660000 {
>>  			#sound-dai-cells = <1>;
>>  		};
>>  
>> +		lpasscc: clock-controller@7680000 {
>> +			compatible = "qcom,glymur-lpasscc";
>> +			reg = <0 0x07680000 0 0x10000>;
>> +			#clock-cells = <1>;
>> +			#reset-cells = <1>;
>> +		};
> 
> [Severity: High]
> Should lpass_audiocc and lpasscc include "qcom,sc8280xp-lpassaudiocc" and
> "qcom,sc8280xp-lpasscc" fallback compatibles (and be documented in
> Documentation/devicetree/bindings/clock/qcom,sc8280xp-lpasscc.yaml)?
> 
> No driver matches "qcom,glymur-lpassaudiocc" or "qcom,glymur-lpasscc"
> (drivers/clk/qcom/lpasscc-sc8280xp.c only matches the sc8280xp compatibles).
> When a board enables swr1 and swr2, qcom_swrm_probe() requests the
> "swr_audio_cgcr" reset from lpass_audiocc and lpasscc, and
> __fwnode_reset_control_get() will return -EPROBE_DEFER indefinitely because
> neither reset provider ever binds.
> 

