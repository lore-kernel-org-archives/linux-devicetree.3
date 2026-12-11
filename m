Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998075;
	b=QnNWjobjb2uhNBhelXgbpFYhjNMgkKp/8NnFV9026oTk1W7OD3mAS6S1qYRWeAGd4u+c
	 AqRvSgIytQvqy6D9wBYmhVsAN2qfy2SHQ/Xtfa7tt0cOlmclXtn9gfyVDZQiMkqFT5IOk
	 RNWNi91emm+mY1I7Z6fCnUmZLXRgmtOHz7JaN5mVP5xdzJBQZySOkW/918wI5eFg3yvm+
	 8CERi/DU/q0YjZpnwT0adWIMvi5M3np6zFtoGrWWLreU/pDoZmYd8h0AO6Mx+Rjz3/Ji+
	 jIwTTjbQoe/XBq7vrzQya4Co260QC7FxRTRU+2AqzMlz5jxPsSlKq8eLqg8eAAU81Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998075;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KjWAgIrnpr/qJNy8zncQNDFf3gPFD0EeQfBUnabiGrE=;
	b=WRkotYN3r7i0QUHH7HrPq5rIIkWZX1lJrJAvLI1iX8M3yfGi8AMeJtDaIDB4SwxDEms1
	 bX1/X54xg7sFRHfnN2hnfLEta45LfnxFrT+vOQIW+/U+v6JDsBy8lGgWeVK9qKXH2019U
	 ATj8mhCYSKnjsx08O4Ojp55asrDETXDcPDLsJWNR4iKl8RC/8HZZvsjY5iLJtPiWC79vT
	 Mi+Kv/JjKGVJrjOH28SOyAX4LtpXnnHFtC5lt81MS333bcrcHsTwxptm4nw+rPPAhXIYt
	 4sV/jqHOjuLDK6wo/ha9qJ3rasldh1IBH58oFMENTpXWWjmf0UGbbJOAeHYJM7Y8nYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iwPzOWkG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="DpBaM/ZN";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 386B6606A329
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 386B6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iwPzOWkG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DpBaM/ZN
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8ppgL904673
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:07:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KjWAgIrnpr/qJNy8zncQNDFf3gPFD0EeQfBUnabiGrE=; b=iwPzOWkGZ1/uRUCg
	FGJ/Dmu8DBkRx6JeoafrkTA1bIuMmlmBlkTRqZp/YmjRub0Zm83/1TY4JlYpYz6u
	Z19VJ+LqjV5ofTTlpqrTZSo5x8ovY6+EHmUrGqMLpTebXI1D0+7nxxiEvGAWj/D8
	EnrJyHa77RsEPClF4khpMYQJ/9Bp49DJdw6Tbs9zZgWCJ24cQg9GITZelLfp/Wz6
	pFr+RlQysVPxS+G0Ilp2i/Bbo5CNnB3PTC4YonyCWxv+1yLihOu9wkO2LDxSmi4B
	3fqO+3FYeeShAa5JbXCtIytL3poDkOBrtWNsrKtCH0eWZNGvTENx7zVJisFPcr+W
	BYPdbg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpapp4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:07:53 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-536540909e5so2809691cf.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998073; x=1797602873; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KjWAgIrnpr/qJNy8zncQNDFf3gPFD0EeQfBUnabiGrE=;
        b=DpBaM/ZNIWrtWqQVbcnFviw8rxdN+pZAYQVDqU0tvTFZZb240AuZuWvVOQEFSjzfQP
         bmAF9aZPVSvppBd09fpwUbk+0RQYROkGvhaXjrhgNPHyOdNFSipcgWZpg/xWGP10umxy
         aAcJvwW3KozyQ22kkNxxHxBZc4teKvkLi3zvsav4yZMCsLLNbjvMtVk2mEpAyqLgEfd/
         WvGIqGJJv2hPd7GQmZqoGeaJnSBwMc13t6rwT458AmYPjSQUrPSxVprU56zNsOxzB64D
         cQdBKEAWuA+vGsDkBTF4PczcYZazgahRFwVYiP0Baulg4xuApzg5unkvA+5aJUbo6zr3
         9C1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998073; x=1797602873;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KjWAgIrnpr/qJNy8zncQNDFf3gPFD0EeQfBUnabiGrE=;
        b=meXQvofq/eS1ZGzLVS30hrNzn5/SnygtZr5pCX6FX+zO5A5MGODlrcQ6fFbw+jiZjN
         oHxgHH/AcP7/NacCylY3QiFbX0QxL643kpdOZ8xhtd/65zLNisWvJCxz/gNwrfuucSI/
         qIH80nuUryd0ohfBUhl9E1rVl+Wp95oXfBKBiSFaF6teYaAUX5KgMTpGUEZIwautS6m/
         8LIZ7ON4Nm3Ha+UYrp92S2rZx55Of8Nq52IZeYkU5hsNYTkqYNZHR0f02o8kFgFB9Xm1
         7uaREX7T2NjpKYxT52TYpstVaARKJ88s5Fe5KTE8BB1Vf4/LMGeyacXKeX6voHrCO21T
         X1yw==
X-Gm-Message-State: APuU4Z+gJay1opS22xlR5OzBX/kevZ8OuljlUYFtwLgPSw0gj6SQYen6
	L9gETWX4CfF2uF/3B75P6ARsoPdr4zJ4060Gc7i49kMgNeZzKbvDPjG353vJT9x1QRqsCfD8MUu
	IeUy5XW7DR6EbmNrkzKS2bbIJ3ZBX/QbbeThkN1o7d3vsNb3PaFyfntQxQn6zqs/t
X-Gm-Gg: AZFdTZdRcrvPKN6piuKCOPybqX/UhvHacfXcQFBpFeYSwzT5wYbPMHiD5uBeYy8zWbq
	WCER3aqJqat7m/aGLvzBLiP++V3WryyQ2YjrjA8tE68lvveaiXlJCQV73/v2dLp0t77d4wNUAx2
	LS/c/fdNLJAoWnaQJ/bmBRjALkttOKPoi+JSoewfz9/Eu+oLLKDvMx6oXde5gcnzNRgK3BNlrtn
	uCjYcJ/xGe5GwhEA6Q5Ow5wkkNM9FVBpMk+6PbfBWA93AF7keYnKCSRbwO4IgB9J0QNQgKNwDsm
	h2EBHAUSR6VAlArJOW+hA+pA605KARVMJUZAqrzwlcAl2dn0GDtEYW74KtzVgIvNDPKFMKrFo9S
	4ddc35pvnJvQxglf1vOwksZ1+TCoz9NeugvmxpIafrpfn5bG9uambflzZFDV9bwav4IODwWg=
X-Received: by 2002:ac8:5316:0:b0:55c:395c:610 with SMTP id d75a77b69052e-55e990f592amr43983711cf.4.1796998073168;
        Fri, 11 Dec 2026 06:07:53 -0800 (PST)
X-Received: by 2002:ac8:5316:0:b0:55c:395c:610 with SMTP id d75a77b69052e-55e990f592amr43983201cf.4.1796998072523;
        Fri, 11 Dec 2026 06:07:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950148sm87333966b.29.2026.12.11.06.07.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:07:51 -0800 (PST)
Message-ID: <d7ed41fc-44d6-4cac-958d-5a6e2bf0ca0d@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:07:48 +0100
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
Subject: Re: [PATCH v2 10/10] arm64: dts: qcom: sm8250-lg-timelm: add QCA6390
 Bluetooth
To: Abdur Rofik <rofikcoga@gmail.com>, linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, phone-devel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, linux-input@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Torokhov <dmitry.torokhov@gmail.com>,
        Ivon Argel <ivonargel13@gmail.com>
References: <20261118120714.31505-1-rofikcoga@gmail.com>
 <20261118120714.31505-11-rofikcoga@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118120714.31505-11-rofikcoga@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX+xVXYA9QSgcn
 xrnQEMaWz//Z0Sls4CM+exXcPQ+Z6rBv4VwCashtKZ/j6H9GRMw5FgJJ3bQBE+XIeKB7Nr9OKzD
 dgMM/yhVz87TbVnw9ZOJvUyT9fOh3qo=
X-Proofpoint-GUID: pEvNTx6fdpA4f5II-qtaVRPR2QwYSuj-
X-Proofpoint-ORIG-GUID: pEvNTx6fdpA4f5II-qtaVRPR2QwYSuj-
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1c03b9 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=YoArrGrVizIdNv8bYUsA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfXwu3pAXxxlIG8
 dvcK7sSnnGvwYjiHUfTx7LVVvCA7kQ2GmDfyJylnAoo1HXkIcXMyafbsCj5w8L0t+XNiIgiP2Q+
 CbtGQLgkKWpzUiGzSaLzBByDn5FNiEiLutGnEaiHkHTlCoXexw8F6kxWZI2sOpSm9bJXYP6CyqX
 xXVGytHbq6JQvXbcZjS9cQUtnriUtlRVgrp7j2fooxLqn/C3DkRsWgOSZ2fDRKk66sEc2wrqc9s
 0xb5oXHlyWswy4y+2bo/zNLJT2d2ImQBS7AyyGPDQYlPlQNZPWHj4ioLQX11O+bVOaiskiMtMpM
 99ynziZBZcJk2xfmk32AvU1HA/EGSIjZWX18MAg57qgylRh7cu2bnvGzT1My7fclIEayw7TDdFl
 cUaAu6tiUq9smDhLyeZqdqz1CfpIQ9QseDvBJcY6pKMdIXgbMRk7Lev5FgyPKU3O/IKtsAo8QTX
 50pC1wya0YKCU2C4AUQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

On 11/18/26 1:07 PM, Abdur Rofik wrote:
> Describe the QCA6390 power sequencer with properly voltaged supplies
> and enable Bluetooth HCI on GENI UART6.
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts | 92 +++++++++++++++++++
>  1 file changed, 92 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts b/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> index 12ca5ea921fff..3356099696a5e 100644
> --- a/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> +++ b/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> @@ -67,6 +67,67 @@ key-assistant {
>  		};
>  	};
>  
> +	qca6390-pmu {
> +		compatible = "qcom,qca6390-pmu";
> +
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&bt_en_state>, <&wlan_en_state>;

Please match the property order of the pmu in glymur-crd.dtsi

Konrad
