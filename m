Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718712;
	b=IxuMjZfBzvAneAgxmNbKJq65iX1O+1vpgw6xfcmw/KX3mw6FNjeabyduBE7T66X2ev4F
	 X0tO6FIiVfJxVq5wBcSKrbDMGHtDXjNYEbUBuwV0HX970kXl+OP3XEN62A33+r4qDdxmy
	 bcH8hFraawD4qqeCK0xoe3sMHC/iX2vW7jcX6TG9WducwQQOp9Qn6AitL0m4+zFo+7KU7
	 C9+zQMghd8w7Dq+AxxNRk5Bt/P3/VJprCbh16QxjdxG8zOQroBmPZqLbxhBqUqNXDE0tN
	 vtxLfaTaeKVAesl7bjpGAq9AgaD+bThT2axzcM3V55Bk0sSMcmHlJ8BPv43yMEFp/xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718712;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=U8VrnEJdMszywmtjTEAlw8bAbxBTxJDCX36qnGcMIAU=;
	b=0YmWTo8Genxsho2Svryi5mxAoZVK3x27zySlYMbZICNG1luPlz1EynAsgjHZnvaWStnF
	 HbE9SsStm5DTrZ1obRF5NJRFuN2mbrWiQ74C2RdII5cvKEZizq0q+7hdwo0Bo2wITdkRx
	 KJKa0lh+TJ4IrM2GXC6FNVqH8bUtfPeTfwxshiwVOXNupygsZtJmk5v0pQWj+bc3eetMf
	 iIjMFBrH3b22cxd+N49dn6ABDVpABPFYn8Vtb1tsCKAMHnLvN+WPz8YSOZpm25eRJ0AJ1
	 FjQaOZ4u3WzRsaChfHRYWoB7n8fQsZanZ8iZrxaTcMwJ1gL7lcwCWhK/NJz+VFXa2Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IdNNK6m4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=higVeHVl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 463E6606A699
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 08:31:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 463E6606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IdNNK6m4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=higVeHVl
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87op1s2448564
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 08:31:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U8VrnEJdMszywmtjTEAlw8bAbxBTxJDCX36qnGcMIAU=; b=IdNNK6m4yXH9CF1D
	viX5VV+CKqM0Alxkcj9/gFU749WpWoQvqH6j8nyGixJYeM/CHxoSvM492ldF4U7m
	Yth3c37pO076Q4QRfG8DHHk2yfxrvyQAsVDY6ZMMqtbfzLgrcNcXfc5bT9HMXOtX
	sjEQ7mt9rkw/WOILps2VRt6AkgdrDqmnXmIepVyti59/HrsYlEOlJ8d8AmJ6PVxc
	EQMkRdfgPVtoAtNJ86zyFIsP17upqyt39ZBSQKL+RYu+EZnPMWX5zd0pFXSHOBsn
	2Yi5fS59Br3xRs2iICHIhnUydtFzg28cZjiQTmT4bWqnyq3MpIc7X3TNkUEjuuo5
	dCdkWQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedv685j9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 08:31:51 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso723867a91.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 00:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796718711; x=1797323511; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U8VrnEJdMszywmtjTEAlw8bAbxBTxJDCX36qnGcMIAU=;
        b=higVeHVltslJi+B6hFSkvpczxesCuqObURwWY4PphqHNFT5Lz5rhyStFDi7F15/poI
         f1crdlxrNH8q4ZR7HHaSGSIyAWYOeDWruca5RMao3Qus84PZlQFcSayonsjoxZoqA4/m
         6rDFvxdivw2rn5kgAXYbGtfF6HrfO/pR9EKtLVUFVQWAhV6bq6+O0K1FYiRaf3bRTD90
         vFTy426Kq7yhyZDfb99s2gz5RYG2aHME17E6kiWPXJBzRtvns9xP/bG8y60Jz3+2iiIP
         Ktz9Or2+i/HrC2YauUo3J8ya3kdntvbbHE38CYJXRnMym6JMcP2MYPCgUlcKyeanXZda
         9JLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796718711; x=1797323511;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U8VrnEJdMszywmtjTEAlw8bAbxBTxJDCX36qnGcMIAU=;
        b=BpkPHFvTeIREOWoUy8r4pwFHaGlbxmV7mp59qtqyvais2NteB7OolhhO9fntgzxUUr
         BE+B4PYMR1URp66FkzTifDdGMH4Z4xuAAw8p4rIJ14vlnFhGfaIUKMK0jfAVCz3m6A8C
         Jhc9jy6EaXLJyWJtp4FfCaOOvRZPErw0nMwXvxu8fqM69lmYdF6kYaLdaWnHKy0LScHF
         8tGSGk0fhz6rYOFhLmvTZiQ5/Wi/4QCqj4+pV2+PmR2Msh3stqDtRBWy2aQt1EYtkWNA
         kxR8XgbSVcTY7NTU+36KyOoHUK7eAprdJ+BIHd1cx/9jU+7/XnbMyNc5BYbyRcEAXCSy
         ExPg==
X-Forwarded-Encrypted: i=1; AL+hErElpSHuYbwl+kaYVh/69bLGPUoEOmcsd2oVYOcSlwCU4tpNWCtZIElb0PERcd4lQWFwCU0S6o37b+Dc@vger.kernel.org
X-Gm-Message-State: AB4q+uG+wsqvhoepY2u1dd/p2hKVAwj1BbaFtNcq3BBvIiGrDoPg3JD5
	Qlc97bH+vmFisLRAVcbIYlYztk2H//G7BNrGDGfRrnLCtQdy7rObmRS/TR5Gq42iTpUBB7jdUHz
	u8qNlgEOH1koaoNpeZASjShpzhgcrrDJ/xayKUGya+4V5/EtMIgpdY7hYxb9awN1o
X-Gm-Gg: AZFdTZfnXX9H7GfP6GgzCUjmkJaMYb+Ab7rwlXI3blQzUjtuJwCc2c+a7Eym5qHjgqz
	F/TDucb0wDz+UVhnUPnCkI9ti8X6V84btE30ul9CoiDdd63O+VL6ik1NqpX8G8qM1OK8/FJNuNr
	wvWRaqxCK65J3SXqZhft3dZRIb4Cz2PfOEkcdHPrUlGQPSru3v9HKbpqWAwOfEql4KCbZS5kf2n
	ZCCkdPYcD2C9uCxHBcHFPVu1uS6bcjza3PpIDR1CN8dTTKGyHbR2Ar0x2AL3fvgJZrEkVizg7Ek
	R4aywhzLMktaT5udxCi21GDMoPadjoTjEm3nL7ZGlgURq7rog9UgVLpiJRMoVbmiPZuYQSMxQ9r
	08VfHgev8+rvq7CtymcDhpnD1b4j/XBxvTRh9/lSlGm8Bs/xO0L+1pNVyODn11csIPwPr
X-Received: by 2002:a17:90b:248f:b0:3b7:e5f4:2321 with SMTP id 98e67ed59e1d1-3b7e5f4241amr4145113a91.19.1796718710699;
        Tue, 08 Dec 2026 00:31:50 -0800 (PST)
X-Received: by 2002:a17:90b:248f:b0:3b7:e5f4:2321 with SMTP id 98e67ed59e1d1-3b7e5f4241amr4145097a91.19.1796718710133;
        Tue, 08 Dec 2026 00:31:50 -0800 (PST)
Received: from [10.64.68.243] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdf4e21sm3055114a91.17.2026.12.08.00.31.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 00:31:49 -0800 (PST)
Message-ID: <bbf03ee0-356c-472b-b439-7f3a472a0f04@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 16:31:44 +0800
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
Subject: Re: [PATCH v3 0/4] Add ETM devices for multiple QCOM platforms
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261127-add-etm-devices-for-multiple-qcom-platforms-v3-0-0037736dfbc1@qti.qualcomm.com>
Content-Language: en-US
From: Jie Gan <jie.gan@oss.qualcomm.com>
In-Reply-To: <20261127-add-etm-devices-for-multiple-qcom-platforms-v3-0-0037736dfbc1@qti.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: eS5sUMX-EvwbyqZxzpkbtviJsfrU8BYK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfX/OK3EHLNpRZw
 xyZn4BntstMB7+E3sAWwRZN4WypsRbKhpCL4qTlqWG1/noyC3OmoD4MlVbGI3XIX+jodkASEYHB
 CML6I/5gcG7KGNN3QNrruVZ3Go5O/hc=
X-Authority-Analysis: v=2.4 cv=afP0Dhot c=1 sm=1 tr=0 ts=6b17c077 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=feMje1RGGvs939tdko8A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfX/3xJ5Wh+rcws
 w87xkUtlrfiOTfNsGnaTeAa96NAGkzSsNjw12+VOSMhR510mSZ9TsKZ64YCACi34sEeoo6aswe1
 D1SwcOTVaJXsKJCLC18mzmLNMUOWKP30wifXlbd6WxSYrfQu27C4YaE2KexN2e6XN/gM4JGc/NA
 ekWPb7cxqEPKX+0qYpe1U9xV5gkXXuNu2hWkaGZ+6WjKmje6oM8tAHx+HVTEgUrzGus6TyoSMa9
 R/TajOhqq/e2SJxAhCxi5wQjn53PhKJXx0DXrVF6fQ5pnUX7fsjzMG3RXeRy1PZLWkZbP/jXOH2
 /c7v6Q2WvbgZeVz8ryx9Pf/ecOS6nmhRx2bYC8RtZlC7R/TTo6JbpPBpBMsRJXa2chlwmdu66dG
 pQ9V5Xsjy926HOzjnrQaCM1M9dfSX5qBZJYl+lneIphaY1omQXusSN3jyteUNBcX0BOPNsVXpdJ
 5idk+6/s/xHHKPZYaYw==
X-Proofpoint-GUID: eS5sUMX-EvwbyqZxzpkbtviJsfrU8BYK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 clxscore=1015 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080029



On 11/27/2026 12:37 PM, Jie Gan wrote:
> This series adds CoreSight nodes for the APSS debug block on multiple
> QCOM platform, covering ETM, replicator, funnel and TMC ETF devices,
> to enable ETM trace on the CPU cores.
> 
> The replicator, funnel and TMC ETF nodes in this block sit on the CPU
> cluster power rail rather than on a dedicated always-on rail, so they
> need a power-domains property pointing at the corresponding CPU cluster
> genpd. Exercising this property correctly depends on one related fix
> that is in flight:
> 
> - coresight: handle runtime PM resume failures
>    https://lore.kernel.org/all/20261116-b4-coresight-runtime-pm-failures-v2-1-cc437170e24e@qti.qualcomm.com/
>    Without this fix, CoreSight ignores runtime PM resume errors and
>    continues to access registers on an unpowered device, which is
>    exactly what can happen while a CPU PM domain is being woken up.

The dependency patch already applied on linux-next git.

Thanks,
Jie


> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
> ---
> Changes in v3:
> - glymur: fix the order of the node funnel@12080000
> - Link to v2: https://lore.kernel.org/r/20261127-add-etm-devices-for-multiple-qcom-platforms-v2-0-42d47474a67a@qti.qualcomm.com
> 
> Changes in v2:
> - Rebased on next-20261126.
> - kaanapali: use cluster0_pd/cluster1_pd following the cluster power
>    domain split (Konrad).
> - kaanapali: drop the planned qcom,skip-power-up for ETE nodes; the ETE
>    binding does not allow it and the driver already skips the power-up
>    check for system-register based trace units.
> - purwa/mahua: delete the whole APSS funnel port@2 rather than only its
>    endpoint, avoiding an empty port node.
> - glymur: also delete the cluster0 ETM/CoreSight nodes on Kalambo, which
>    is derived from Mahua without the first CPU cluster.
> - Link to v1: https://lore.kernel.org/r/20260922-add-etm-devices-for-multiple-qcom-platforms-v1-0-c2a8c3225a2e@oss.qualcomm.com
> 
> ---
> Jie Gan (4):
>        arm64: dts: qcom: hamoa: Add CoreSight nodes for APSS debug block
>        arm64: dts: qcom: sm8750: Add CoreSight nodes for APSS debug block
>        arm64: dts: qcom: kaanapali: Add CoreSight nodes for APSS debug block
>        arm64: dts: qcom: glymur: Add CoreSight nodes for APSS debug block
> 
>   arch/arm64/boot/dts/qcom/glymur.dtsi    | 1184 +++++++++++++++++++++++++++++++
>   arch/arm64/boot/dts/qcom/hamoa.dtsi     |  884 +++++++++++++++++++++++
>   arch/arm64/boot/dts/qcom/kaanapali.dtsi |  567 +++++++++++++++
>   arch/arm64/boot/dts/qcom/kalambo.dtsi   |   16 +
>   arch/arm64/boot/dts/qcom/mahua.dtsi     |   16 +
>   arch/arm64/boot/dts/qcom/purwa.dtsi     |   12 +
>   arch/arm64/boot/dts/qcom/sm8750.dtsi    |  599 ++++++++++++++++
>   7 files changed, 3278 insertions(+)
> ---
> base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
> change-id: 20260922-add-etm-devices-for-multiple-qcom-platforms-c165b1c4480f
> 
> Best regards,

