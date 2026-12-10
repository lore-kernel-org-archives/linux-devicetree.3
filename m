Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916285;
	b=lO+Po5NRoyl5E9lXvne5++Xu/S6iXf7uJpgaDEGFJl4L0HJ2snWYCSiWZ7qW6FeVMhnB
	 GM+1as9jiUY7mqbeY0JHxvQx8n7SAWUor0axgHOxXOQ9lRojzH6NlfUb9Dd8iDPR2Ui/K
	 iWip07y8MrS7MG1//6F9Y8/zmvLhGvjqMRE2TBKIyKf+tCT1RdiCtCrRb89+zpQdWoMLC
	 Zmoyw33TJnaABoo7DpMeCmPTgWnUMrR5Cd5t25stt1Qudad1KtiQR//D5HgJHbHKHA6OP
	 PxOcXZxDYELkCBGuiVvjMYewYXtTnAaaCRpV3+a1E3GVDSce6R3oHyafbmb2hF4NKHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916285;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9Mr/9mzmxbzgAmLlIMMRIEuUOxLiGo+afN04CgRFUAA=;
	b=v5OKzPWMmtLfSjKpQu8Vj89wXV90tna9NNowYkVNfUeBFAsY47P1HqC/U9cfFSwOX1Rp
	 RCGyHfcVCSVwbfE2F35ykksI99hOedqZEuvweJJ2dTciwk/ROvEBIzN3jgOMiszsup9eU
	 6t7aI4prXdy0EVvGlPbaxRuMkE3LAtq1X+YgR6XZiLjatxWrEoPuXlD8fvSmLnOhMhb/V
	 N6E3j785WgZK7h7VQMWlMw/rvTMq9vs2XkJte84C0rGZZf1Kz0So2igc5QvBftZianu1j
	 fgU/9ouIRjH/lKgEAHVBDYeoOXXnCGWMrMGgcVtwGFEZKbapoFRwB/hrwBZSlssxMaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lFRDFxw5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=URgEkE32;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF41B606A32E
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF41B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lFRDFxw5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=URgEkE32
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADCGM43177826
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:24:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9Mr/9mzmxbzgAmLlIMMRIEuUOxLiGo+afN04CgRFUAA=; b=lFRDFxw55UMBJd82
	c2/lj/+j+3NpSYLjdYllrnbHyICSiWW7AxgtNuldN4Eqx7u0plGiyqP78yPMx0IH
	9nz5Vu3xbR6dOtjUY2pZGH3GaZp//gCxTxM31dkV7hzpayihCxdRkmWD0wEnyHm5
	RA7yU9GFfPheeSw6NNAy5aSsf6haFwV+wZke8qNc2v4rM/UB5mX4iMiIhRcTbNo2
	lXOci/h+/StHrlpg4y5pnTWoMXX50VssKKrTjHxScuzCxk2xvOOy2fJwMjWc1rhl
	OTD3KzcbSus+eDDDd0AXPPOQwqB2CGAtg9RDDkIGaIt6dJLnIMxLq3LYiWYy/Fx2
	EtbJGw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8hu12-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:24:43 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-550b1b21674so3615551cf.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:24:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916283; x=1797521083; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Mr/9mzmxbzgAmLlIMMRIEuUOxLiGo+afN04CgRFUAA=;
        b=URgEkE32G2qzJUHNChSvGt8t6DJdeiWxG+O/ggSW/mNRFie4GJ5cPkA/gmW/i5e5/U
         mzLFz+ACwTfc8LsWNo2+PzgGQVT+WSB6fVMXySlZ7WHkyFwxywjVK4rg2/wNJ9y7P1EX
         uiFaY2lNsNbem37XXidzRlrF+LnRrLuNvLzyrk3T9eJSWfi+5CeFEDq2KZBuVsT98KWT
         FPefYIneC2mTpYrhNDCZPZj0pZF3jXLsRfiax0W83g4H0VmuxB18l/0QgJGk2sY4wY1Z
         PBvAQSisZArNSp8Y7X8fphQpcvi2B8DkKRn+44YsbelJCyeps5q4x3hHpoOs0oaRw8+3
         EaPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916283; x=1797521083;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Mr/9mzmxbzgAmLlIMMRIEuUOxLiGo+afN04CgRFUAA=;
        b=F0Ga/gvRLMB9E56THv+UQ2JLDtqEC519cZNtIsvmGdnZC14zYo8q4u5FXUiA+ozlDG
         xcBg9V1nHKosRcXkuLDSqbuGC97+LklywC04EkElSCPnVx4dmveJL9SQjH+eSkToVJUn
         AAvGMcxAr17CNfmdcyBg+wV5lD5SI3OivBIphPH05eva9khKm4DYUkucDRrUo68yAtJd
         MLJW4F3VMEFMIdDu/YYK+SEPpO17UtZTyYMUUkyfyNESEstAed/Tw2iV/2P1mcVlQ9hT
         oIDdaCpEPFi6njmWsGOKnPhWwtcZZlfbzy6FiYAAjYhJYXdJIC7VgAUF01MTYFAy1fdc
         QQdw==
X-Forwarded-Encrypted: i=1; AL+hErGbfIlcilnHdr/hqlLy50kcryqqtrBJul70PsBlqlRAVDh8fZF0aJCVGqhghhaa0Wasa1T3KAMoVaAH@vger.kernel.org
X-Gm-Message-State: APuU4Z/HwBayQnmzyt/oiCzOkbFwZpoGeQ4BIJ+GZvx7KllvrbOA3W3f
	g9h+Ak2pizVU++QZaQT+1IJi9XCx57pyuq9i1mLydBTk/cOXTzOjopjmwL47qInCDphLNwFuH5O
	afIu/ZnvIUwpP5lY7GXsc0zpk6E+mOBB8UxxF2qGmuhbqrAnxFaXAd33IByzVIu1b
X-Gm-Gg: AZFdTZe22e5cKw+oEh65Bxe+ZIG1rD1UYjd3I8i3uo8R2kH1bMxXKKpIcnUOQDZQyUf
	UGOWH906RjaExh/fHJd4QgFy0li52yhiX0HG327GQjeS4s67R5HyquvnMcgbHjGgXoy9iYaa8+A
	Or6gwCPnoAOzSQbeZRPtQUxb9JjZbDmcpDcXWNKnWfVQY7ArqTPBNt3TPMY9vplar0G3rGcDGnq
	AsB/oSjeUnha4XgCIxeJyv2sFM9X+FuSZkEpt853wlb+F2ZTfhwagmUP1CS+PPNH/LoQnznO3m3
	fNSy7cSbj1Sk2DpprbdO/VqC3JPFVPlElLvkIBE789lLiuXpZh+zfOP2ESMgiYAdfCDxcJlkPUO
	83YkdnAZOKOe2io8ixf6axbLCb5nDY/fy05TrePkMOqQprJdnPuV3w8/bfm0GNeGr3kqaKUk=
X-Received: by 2002:ac8:66cc:0:b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55e852dc427mr79362881cf.5.1796916282925;
        Thu, 10 Dec 2026 07:24:42 -0800 (PST)
X-Received: by 2002:ac8:66cc:0:b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55e852dc427mr79362461cf.5.1796916282380;
        Thu, 10 Dec 2026 07:24:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597984cbfsm204983766b.1.2026.12.10.07.24.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:24:41 -0800 (PST)
Message-ID: <18909118-1843-445c-946b-b510e94320eb@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:24:39 +0100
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
Subject: Re: [PATCH v3 1/7] arm64: dts: qcom: sc7180: set GSI loader
 explicitly
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-remoteproc@vger.kernel.org
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-1-1362e367ffa3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-1-1362e367ffa3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1ac43b cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=SYtM5f66DbuRs4mlsX4A:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: Sy9M5OsJUqn-5Bpl3OI-7D_fiVMGZR3i
X-Proofpoint-ORIG-GUID: Sy9M5OsJUqn-5Bpl3OI-7D_fiVMGZR3i
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX3ABdLezP2AIP
 qFqfZZMTVIR9tMXEKrCcJRNVIqIsh8xC7LGuhmFiIUfjKCJvN/41LG4hqLDxE/gT1zyFEtB/3nH
 5Vb2NGV1uUGMFtDFF/zG2S3qMnn0BPgEJTi/1rKn9X6GeuaW/e9ODvDoATJwXZcZDCgdNVtHKRH
 afDVHohEY4pCX+TQAAYRT8SE6tM6GiennauDu59XcbjUsUQxSeppG7XvOFnO09Df49nFZwxkqf2
 y5x4hVSkVTPTOi7HD/VmbX28NGEL/UxToYj7f1eGHh1XukF+9h1qyUuMJ5Z6Bcu15fj17xwLLGI
 /v9Npjgzl/XT8fojPy5h8JK7O1O+hoaitIkbnfGozrjmI6Ut7MV5H9kB6/Gs6MOv4tmuYQ+Oic7
 ulsJTp8oDG3KdL5K0XPKgBawMnr+aaJkkMcuMTa8cO7hTms5xWhS495rHSDmp9Leus0hBNmlvUh
 hH3VIlQAFFyYxSr9Vbg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfXwwwjpie7C7ju
 AqsY6veCo1nlCZn2/B+01BpFAKUvQA3eeBp0mT0ooqrmokY+3H+SYFXfxHR/xOqeWrjcovufVSF
 vGRWpnvE0AtOy5uyXCNJRaOGT7JKG1E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061

On 12/9/26 11:07 PM, Erikas Bitovtas wrote:
> Set GSI loading method explicitly in SC7180 as per the modern binding
> and set the memory region for IPA. Unset the memory region in SKUs where
> IPA is not used.
> 
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
