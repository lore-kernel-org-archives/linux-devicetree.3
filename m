Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643956;
	b=cULwsocTLbqVbAj77rZ4mfuSEr89oNyGzxcQhePl7nX+6flP70MiCF9C40LSlOqasyH5
	 VGcXRfBWQGiNa27aH+agbRVug0A8gOWikJmF7TS0FRo0zXJvCZJyvgmEvNuBen3zpS69t
	 8RDT3ydqnW2WIUfEqB6Q4jXw12wbwZDRsNsiS2cSiD0liYRCAv8wJNopDzqJJ6oW3avyM
	 IANICd03+dq1anrvdipi7GX1Zv6e4ZtrjTXNEpzrTuG38V0jj2hHliYLy+/H/14WIRk2D
	 SNV1WmAmdeqYXrKWg3v+kZuXZkFfkF2AOrREqLm8O13JxgOr8dIi7CUHvzSDq4ZYPTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643956;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ma/Lu/oSAlHHEi1IDG61bflZP8Gyatf9b1HwLdWKi1c=;
	b=4F3h3d1GvkbVwt1JRIz2A/uJh65eSU9wUJ++8gkcb4gi0w+HDNHZ1qxJFDsQ974FLHsI
	 fku51iQe9ojw/aSJpQB8GYmUSZUXDnqo7lR62qVPZZXf7IeogsmWHKjCGJ2ue/fQQJ5W4
	 6ckaH4E+rU6IMzsqA5/r3jwRUExFooF6PXgahNK0XXUwysxGW/1ywMbcMoewj74ZUZOGJ
	 0YkWTJuG/StJF1F1MMtf3S3q40yeDFh/n2B3EZFDIHsN34BjBOmD0sbGHi4FhfzxT5BrM
	 Dm6iGLaHDqVNEEDkHCRpX5nGhUTUdMEJIUcElVhaI6+XjhQmw3NYreHQK2UfDDght+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=agunZ8AP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PZ5uXIfQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8798B606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 11:45:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8798B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=agunZ8AP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PZ5uXIfQ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7B7tMx3530212
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 11:45:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ma/Lu/oSAlHHEi1IDG61bflZP8Gyatf9b1HwLdWKi1c=; b=agunZ8APlWQEEKAE
	CXxO6ub/tzNlfHbih8+QnUlKxNgOMZFWPq185VuA69vW4EDMr2IWiQ2Spx2Tl3f/
	20NLQfe3DzUk+ywR26ab/MWaNTZtnJdI7XQcnPUKqiJs/9i/Rvc8U3rRbAE8ZzAq
	N2ID/0RxsoD+c1CADfvDaBDv7QobIgeAgXXwPltG27g/cKbMPqJ4K/Gt+9ZlPiZ3
	DagBKBdGkw3O+xYp1syDj+yfpxdCFZ6aQ07SwFu2meLwmccdiqyBDpiIqbPyRMJ4
	7as2yJQuBlxj7mJTMZiGYl9Z0COuRCtfJdFjEQLPiBbExcpix0Rb4hwpgv98UImK
	TUCGzA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdunh04rb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 11:45:54 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-550b1b21674so5266341cf.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 03:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796643954; x=1797248754; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ma/Lu/oSAlHHEi1IDG61bflZP8Gyatf9b1HwLdWKi1c=;
        b=PZ5uXIfQRVZpFT6vew+9tQe7k6xkY8TFttA8Bx6tjzDwg3/rVt57EPioPzmTidEbb0
         INmnW3pk5U1gkFHD9EN+0ZLz94vGm54Chymxc/uDrXuRNSpDvuRykcg+wKyxMxcS59rk
         RVln8AYftHMThl4mPyVwn3q9izM7ceGpCQJKhlmN8wbz6wq5lLOhbZ50M+Elaj7G1Pqq
         vfVvoWkzxDMx/ZyECd6TNELdbjsANUZrPDivocFPYf/k0WznBNz96HkubFacELpuTwKy
         Dvy5Eq8u8vwL+mkkFOhrgMD569IZ3olxSWBo8Wmb189JhHCbZPj2E5RbKLVTzCQwIRrS
         gKsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643954; x=1797248754;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ma/Lu/oSAlHHEi1IDG61bflZP8Gyatf9b1HwLdWKi1c=;
        b=PNtq/xRcuJHkGW9bGJivMi1FKhvaLEAnp78CO9JONwUhQbmbjEixhEa9Tm1Xh5Q3uT
         iRHSkp51bk1+0YFslT7LpaTZTsHi+WGIWDL5b9DOEBjOw3cc99S90drWdOOSmw+oUjFC
         UhMosbUXhC/3zeivBw5wpLLJgCd4b97JSnxQRDMwhKcSRejcntoF5nDFGrCiGxpUlcHA
         harKqQ/A1b9PdMyzn8qzZwChsgjP5+DM/Ot9R35KYg4d3WTzDqCiiqLbEm+atavnHDQQ
         YVbuUnBMTpEBXhExSTvMJ3gp40B5lE8FQ/N5OyjWOYXH2C6bpRYdp0wLzE7a7c12g1lk
         gu3w==
X-Forwarded-Encrypted: i=1; AL+hErGmWvQ/b645IYHlePvJS2kSmPOGfchK4LUAu/GHEA8cYZE0bFAVFIa2mYR/yOYSosoR+Ix1PNQgXknb@vger.kernel.org
X-Gm-Message-State: APuU4Z/X01Yj1TNPfIxziZHneIAaFQuwmiCNwsPKb20xqwGhDXszT3tW
	wWhZ/Xk58Gm2u+ZwwDJLwUAfFF5PutPE0gjpxz2thR0Zlnl3cUWHPltlpmgnESHMxuo67M703C8
	v343pQIcSVRHAQt+urYKM8oKMl2vahne9JMcCm7JUEa3h9ZvbQ8+Xk6TF07oPQHbi
X-Gm-Gg: AZFdTZfXYlxwY9Hy9DjwEW7h/1g1cwV/Zd7ljk4lmM9gS5rpfNLlXYBMb9bP2IwC3RZ
	JWTsmRTGMjbdttVxR5+am0n/6AMsUbyVer0VRxMNva5ZNfZxLR/jxenHcw06HHuBPl6LqPwnDIC
	JH5160z5/ILBh73hBxqg8GGNVzS2iH8QgvorYb1wPwtB+wlrm7cq2hKcQN5fYUvopeJ9nLLXV20
	PFzM6JjxHcbok1mxmKxBD9JYKapOp28zPatRRpktYEabgjXWLyW276lSF+QfiG45onhTcJlhEd5
	wdtHW99QrNI1AOQMlMPYj5bkciANNb/6V7JlyxcwTKVvG43yd0Xk4hHE9gglKKmIZO9AAWtEuP4
	do+ly653OlgUg7jd2W2Rd1sg5SH5jn7oHDTuY3f61XsjwvfNFmsCfALAfOWCRiiNdXdYz/w==
X-Received: by 2002:ac8:6891:0:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e460abd90mr115266411cf.3.1796643953864;
        Mon, 07 Dec 2026 03:45:53 -0800 (PST)
X-Received: by 2002:ac8:6891:0:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e460abd90mr115266091cf.3.1796643953372;
        Mon, 07 Dec 2026 03:45:53 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3ffe0dsm415297366b.51.2026.12.07.03.45.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 03:45:52 -0800 (PST)
Message-ID: <5c732d8e-04a1-4127-9e34-1ed2a48e4ac7@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 12:45:50 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: sc8180x: add SLIMbus controller and
 BAM DMA nodes
To: robertijtsma@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-sound@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>
References: <20261207-sc8180x-audio-dts-v1-0-cfdf058c6e54@gmail.com>
 <20261207-sc8180x-audio-dts-v1-1-cfdf058c6e54@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-sc8180x-audio-dts-v1-1-cfdf058c6e54@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: _wZh0CH7pTpwbHXDq-8iXlw1QCyLdQcV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfX8I1YapPHlr0u
 G2Kgwmc2HALhfKP0HdUtaEFvFhU+NpPRjGjSbU0d52LaSTT7lTOpEp6GcplYeOh19TtYR8NtKGU
 jXcF6heQ0BDF8t1qKS4MgHXk1rgWpKo=
X-Authority-Analysis: v=2.4 cv=QeTzLcbv c=1 sm=1 tr=0 ts=6b169c72 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=pGLkceISAAAA:8 a=MCS1H97H-hn3gISNR_sA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfX54cvIRDQMr7Y
 McdextGpVCrh9jdqmqwWiOb/xs6RDwQYY1Am9oeJYGkeZ6M4CCxwkXR12SUtlKr1y4vEXaazqSl
 ucnRz0nUISDxIw/WhL8zsu0ppTAHi77vmd10efFZVIfqDaZx6hrWt9Y1lAka2XiEn8yZoaQy4s4
 ww2Tr88Xdb6nhjDHxXQk7HRPSdYbzkQv6vug+1Fdyn6lkODQqUyCOjYCBaWOQFVgZ9SLpu8a3K3
 JTY/p00C/sWphy1GNx37tzeCaf1VwwGmHdvR3hWtV877BcJeOiXUZcrqvMHV86zNAP3+d99aiG4
 8BwGKTelR6APFB90Exi1ztO+cWHEXUQKie0BOTeri80+jZv747pHtNRwnbjob9BdtXzKutm+eef
 y28KhR7JBQWT6TKesYg8h0XhDsvDac2Cpyiv2bwAfIofkp+CjSZeItS1Q0BxiHz3rfZVbZhaeKt
 OhrVTng9eFgzI6jCNRQ==
X-Proofpoint-ORIG-GUID: _wZh0CH7pTpwbHXDq-8iXlw1QCyLdQcV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070036

On 12/7/26 9:27 AM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add the LPASS SLIMbus NGD v2.1.0 controller (slim at 0x171c0000) and its
> companion remotely controlled BAM DMA controller (slimbam at 0x17184000)
> to sc8180x.dtsi, disabled by default for board-level opt-in.
> 
> On SC8180X boards such as the Microsoft Surface Pro X, SLIMbus connects
> the WCD934x audio codec (and downstream SoundWire WSA881x speaker
> amplifiers) to the ADSP.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/sc8180x.dtsi | 25 +++++++++++++++++++++++++
>  1 file changed, 25 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> index a85e3211958d..aa991b026f08 100644
> --- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> @@ -3730,6 +3730,31 @@ apps_smmu: iommu@15000000 {
>  			dma-coherent;
>  		};
>  
> +		slimbam: dma-controller@17184000 {
> +			compatible = "qcom,bam-v1.7.4", "qcom,bam-v1.7.0";
> +			reg = <0x0 0x17184000 0x0 0x2c000>;
> +			interrupts = <GIC_SPI 164 IRQ_TYPE_LEVEL_HIGH>;
> +			#dma-cells = <1>;
> +			qcom,controlled-remotely;
> +			num-channels = <31>;

Please read back base+0x1008 at runtime (BAM_NUM_PIPES)

If it reads back as nonzero, we can drop this property I think

Konrad
