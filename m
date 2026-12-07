Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646993;
	b=C4upc5zV3FC6nKVaVsEYIQR7lIa11QOpRCUNQE52sY6rCf1Zumhb8S3JqEWtIkmwqYa2
	 CGU25pE5jHPBEMd6uu+kL/J16uqGEZ8qpcWfPPTjj9ujpYOPKPBhAlQCcDQ9QOUyNTbGf
	 S/wDzqm4DE1OUnZBtoxY3oAluNzRH0DSNBfiF84sf8v14yHxH+KOih4dYmMK8PQprcHzF
	 jLx9fYFuJsUGJYebPi8A5zjwtd8HBFZfQeE+Zw0YrDZfHWrwi9ZBljOxLFDRcQ3wwlP7e
	 03ABk96LkM4iFRY9YhasFPN1Zpl5IzrRRWEizot0Q6Wu1Wi4LPTPwj1TppBBWZFjqCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646993;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=N1eKZPsjKmva+gNGQQfynJFyimSagPipYV+HwuZthzY=;
	b=O2Coz0GOCRxv/4l0zc/JJq7WPBjDGRwQO5Ixerj45RxNcpqJXkypsV/a6Iqt7YoDCgWf
	 es5q7S7M/QCJ+dvHLCJ1K9q2TVCdxjT+RvkwulQOzSvTcb0YJ//5MrxQJOlNKkvj5OW7D
	 EeafDqxRBtiU4YLMBClHOhrty+Qu7cE+CBzEOWjLopc8Cy8FYhKqEmuctB/NVQlWyAyGf
	 8y46HUjPaHYCbK7/dX+4yprtCl+9LvlNdFPmDj8lREHPxMd8mdMXSy73KPaHuhFtZLFsU
	 mzlJ1nKP3fGzg9klOoGxjZiJEZ6D6bx7qidBjarGGtl3eReTLPGsYj22gT9vkYmkirg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dNcIfPfm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irAA9+GE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32DF3606A322
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 12:36:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32DF3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dNcIfPfm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irAA9+GE
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APrdE069544
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 12:36:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	N1eKZPsjKmva+gNGQQfynJFyimSagPipYV+HwuZthzY=; b=dNcIfPfmPanSGh5c
	If0eY0Y99/8OBGqTD13dZyhRn6P6NHzHrUZHRwxMUY1kjxMzBVr5VDnhLabDef0I
	LaqqE5+P0/zZrB33AjU0ghpQQbqjTVnjDeFwl5a/IJHFz91GhhJTeRrbcg5cDGXg
	ysLKnZxvcruYCeeqJ12wmdpBlKHA/zRbacPp3ecLoVHW/xXArJSBjbHhneBgFyIA
	X/l8QZsf/UoFrqlXIDaM/cW1eawkxhZLXE5c3YoMlEiVy2uwYXvPP91U2BYnvggc
	Ubgr+dOQ0BigX9oOwawN4SIOc0tUsU7mfaA0dPri2Qw2+gi6krmHrPTcrncyOSeR
	6bguwQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8gtqu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 12:36:31 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d2d54356fso7308421cf.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 04:36:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796646990; x=1797251790; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N1eKZPsjKmva+gNGQQfynJFyimSagPipYV+HwuZthzY=;
        b=irAA9+GEhGpq3TweHdnrwUp7LihZJ9L8lHX3/qOBM0hLP6i5KHowiPTKnxyASIycbx
         rNFfanimH5CunOfjk/1cEeGCQTZstCXoN58tHsGC5Gi6DB+0OEHGPGMsYckugPY2A9pF
         uF+qxaDZizJg3H94/Rtns9tCkYCKBKq3/Wqp59FMGXFY8ZIZjrxhYKisatRerqKS/lGM
         t5xhLICpBHS7p7f/XLVFLvhI6cuyGdx1WOKNMCSRmEZN38jbPV0TOQN7vy+E4TlL+uge
         fXk1J8uMekTRsK8prReeozKkvKYi5/fXtvrKyTfcDCLHOWnWReDzPxgGhgrbpGp2riRB
         wcOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646990; x=1797251790;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N1eKZPsjKmva+gNGQQfynJFyimSagPipYV+HwuZthzY=;
        b=Rn4uNeKzFiUVe21W7M7KCg08WOFatUMs5N9yv7Y0VrdMPjUrmvuReXNujpaLu6vbko
         ziNaUt8zVZJl2V67C297ekkZebdc9fZgfHXBrhYoFDmeYxtaTR/T6Ru1gUjRMam6DWDl
         4Jw1W+6yXhs7b/lTnjHIHOPv8XpUL2S/wVOi9FVWtTsD2+PwvTBJhtcX/QwHyeJmsWCh
         fMzS9F2Y1lppfwTJOYntHrlSKVprX4aVcF1LYzTmPb2H4E6dt6KWjBJ3FJ7DOzW0otrX
         eT3FdhJe36QMNy+mmLGEEHns67gBw0f2DVFhGUdizUlG3HFoOYeyuvSzb4mT292bxVfQ
         NIEQ==
X-Forwarded-Encrypted: i=1; AL+hErEThsBN8IbXyA9YaqTqj35V+KdItmBxaMxEYdnhbDuDfgSdbCsPWVQUXUCqa+wzTKLk+ViQa2eu7UVL@vger.kernel.org
X-Gm-Message-State: APuU4Z/DZBP1rK8tNAJrsXkH/95iL4TKXFtp3KkglFupj1rM0aG+3tEC
	BZpNoPSwTwMIxI3WsTnaN9Cxy1gjpYJxgRkFHjvcWmc5plwxFwSNuqMwIZPADEKhQxdijlstvLV
	CJfyN6UW+1ZULRc2FYwqJaSr/j/n25g+TX+onWOtWmtZTEHpoa8iQPjEKZxnI9CaI
X-Gm-Gg: AZFdTZcoCCHFsNfBiYyz6WWzQUH/iaWiLhhv8+tjDzOy7BHWJDD78UTAMtjQgCooHwd
	a+9Ehig0X1HUHOP+SFqzKTSBGBefOQqstlx8t6CChVpMbdUcbhHwObekKKGPYPgQh7K/naR3L5S
	nKnadp220K2fE2nc62zguKr9Cb9Ph01TD5mbNbvcTy/izlkAxXtZjuPfEqmNXWF1w+EMG7RqMRK
	Wl7ymMDsjUmfZi1GN9aGQoXWUDPWwBZa7NVKl1dDTGrG4bQRKf8n83hvcUw6pmTWaVRw1R9mF4f
	+INGSgTqq2GmR1VYv6TrXRJov3blzwlwhWE7Kgp4fUfTG6vK2tLQjt0tROce6Kms1Ozdm4l62Hk
	Xxv+ZmlX8YvDdFi4i/bzq52Jv0oE5CuroYnKbUzI5vnYSEw/1q4sfDC9SUYu+kR7WGzLEiw==
X-Received: by 2002:a05:622a:a8d3:10b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e4b39da7emr84259021cf.3.1796646990359;
        Mon, 07 Dec 2026 04:36:30 -0800 (PST)
X-Received: by 2002:a05:622a:a8d3:10b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e4b39da7emr84258681cf.3.1796646989888;
        Mon, 07 Dec 2026 04:36:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa35a4sm2926043e87.69.2026.12.07.04.36.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:36:27 -0800 (PST)
Message-ID: <caff243a-7d4b-48fa-9d72-9505697ff148@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:36:25 +0100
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
Subject: Re: [PATCH RFC v4 2/2] arm64: dts: qcom: nord: add CoreSight debug
 nodes
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jie Gan <jie.gan@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261130141919.105669-1-shengchao.guo@oss.qualcomm.com>
 <20261130141919.105669-3-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130141919.105669-3-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX1+5nMIuuCWZo
 1VlhhXRj9umkVg2dEals9dOVbIi7wmHFVBUSr8OJKLygtJm2v2zVIBUX/+Jn7F/0w71E5whRkJs
 om82uVXohb2gBlqCGD72++BZdR4JvNw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX+J1pHkjj6jla
 a8SXR5nzw3d1Gliox55nVoP4Zm1p9gX0Bl0Pi7oIEo6vcvgsXZ3JmtyKbBn0X5ayDao5SQ2+x6H
 xFI+oqyRxZ8DdK1YZjBsc9/X9XkVK2LNj408QR+WwbXHOE1FyOpiZl0NN35SRaZmOEnh5S2Sxlr
 HPN4yvU76UKX8gKH8O4yOnsTX+NijZLPeVFz7Z9vXjqK9924yEe8381pYZlyP1VRLLyUHtb7zM3
 S4LjaMVexTZvmxAoSgLVX+uGBwwc1m4S5SDB4dqrAHHND2uXvT4DwZhZJjN70LumiiIyxFhFNfQ
 v1Ec1w71ru2fGPAP5Zb2GOJqtPeNI9d2qsxqNK2AZfc9VEF+VvQZNtiUMSgIE/oCnun7xLvVmVx
 iCuVABFt47o4ccHD8Y7aGHT3aiX0Yhha3qP5fWqWQjsiNWzm6HDX0PFFsh1CUmcTmsE64mn3+Hd
 8RWF3WGZyJZ0AtvbZxQ==
X-Proofpoint-GUID: o-bPRZsYaQZualXF2UBtvKUjeemz4Zms
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b16a84f cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=lVO4ji1Jc26qvnnn42QA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: o-bPRZsYaQZualXF2UBtvKUjeemz4Zms
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070040

On 11/30/26 3:19 PM, Shawn Guo wrote:
> From: Jie Gan <jie.gan@oss.qualcomm.com>
> 
> Add the CoreSight trace topology for the Qualcomm Nord SoC: CTCU, STM,
> TPDM/TPDA sources and aggregators, funnels, replicators, TMC ETR/ETF
> sinks, TNoC/ITNoC nodes and per-subsystem CTIs. This wires up trace
> sources for SOCCP, BCV/IMH/DPM, GCC, QM, DL_NOC, the CDSP NSP0-3
> clusters, DLMM, EVA, MDSS0/1, LPASS and the AOSS SWAO priority TPDMs,
> plus the DDR0-3 channel and LLCC TPDMs, all funneled through the
> tn_ag aggregator into the main CoreSight funnel and out to the AOSS
> sink.
> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
