Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251920;
	b=St2YNjvbQJYml53Ix8RUNmB0cNYCcfjloN08Xg5ZUOsxyAXl4ctwoU5S616FGUo1vJrQ
	 wTdu9MlNRPhO+PEaUysAD3ZbmuMng2wIAMiZOpRVwI+Bl4wob57BEvfg94vvaStwN4Tip
	 njVuNDS2CI+HnduKpetZganrREfqegg/z1ePtv5K9azV7l12HK+UxCrDxpZJAbXLWy5kP
	 euvA9meH+oNRetDE935jFN5ebpQIOlJhNmajJaEZ1cwqT2M1NttGgizxW2IwOLZYR2c6n
	 MYJTVMTwQRax2IIetO7hzvAz1LrX3pKv8d0/vg8W0R4dKcXCL2HkO0VpHV+E5apXrkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251920;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qG4OhIjCcmC5/N5LG2QbredjVOJO+v8oDYG7FEV2p14=;
	b=EF0MQyQ+ypOcCLEGCaDEG1bJhwgvF+ff4zZ1pfWRKXdmDAoIhxFY7IWM5CS9M3T4lFyA
	 +TbIs22P5JvymSVQDfmH3XJBIHSqyQQI44IxBNsV/GQ6GUHSO4TSWgRcQnqD4Re0Zda7p
	 Io/0xJXzbRuWksIinA+okuYjHvLqI6wr5lb9NuDUFp7ujBuq+9ErmTxU/SkZmSMnhAnes
	 RMRSbc+BHOrXuZ+HYe6eVnhqr5KUiqXVZXpW/tKZxqT79wqSYilvTfEmg5Ci9eOzLfSbC
	 McRwJxKM6SMIads3QP7Qa0x5Dri6tpYCYLjDtgNN+p47mnWsz1plIWPdBKDl9NDXqRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XOp5JdQd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bWTyd04Y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE322606A329
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:38:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE322606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XOp5JdQd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bWTyd04Y
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHJwg1079065
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:38:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=qG4OhIjCcmC5/N5LG2Qbredj
	VOJO+v8oDYG7FEV2p14=; b=XOp5JdQd3sQPOUuDtJI0WLWy8lF5G0F9gpvLNUP/
	BRezGCdGLZbZhk7ujoWS5jZkWbMAXAgRzvumtgFFglIfHZzOo2NLuqVbRJLTcpEq
	3ly+q3akJQgfUXEL/z1VePbdMscay5SuK84rqccozMvZs4Hf5T0KEP8eEHX0xHdt
	tiGHZJ45kncfVizrujNGczP6uewqFa+WMmAG4hKT5YMeqRS2bMvTfXkeT5gqdky3
	V+XniceLSMTm+LIp+zsgK9MHzViuMK7dQid5PN4R7OCdxiDYH2wC8eThFilGz4jC
	M1NJkVkK0bt5f1VPE3ZztIvw7qME5hTrArd5LVZ2TNm9Tw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8grac9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:38:38 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5602169ed7bso16734961cf.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 04:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251918; x=1797856718; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qG4OhIjCcmC5/N5LG2QbredjVOJO+v8oDYG7FEV2p14=;
        b=bWTyd04YPc5FiNes6x7pRaqMN3mbey/eyaKILzIecVbCVK121wSo2j7I6EVKGV1vFv
         xnQ70r9dmwyR4mpXXq1NeMrPVwKwu1HgPiNrnxpFi1GrcCNQuALBJ4D7i/PYiXz9ru6Z
         rIlKAP+aTfsInRCJ6NRD8I/VKiGSAbF0DxBdo8/z+SMDoVbxvcl1zODfVqfS7g011wIy
         TmZnaGnURS/2ywymWN/+GBz40p16IvnxC3fY4Cp05+MVIs6HQgajPzdDRqg1GneeTI5T
         xhtD0z1eoYldRGgNvOQxabWDJ2uRRLbzifn8WW2eUiKYzJgawrQiPJjsaS9hb9OZ2g45
         d1sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251918; x=1797856718;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qG4OhIjCcmC5/N5LG2QbredjVOJO+v8oDYG7FEV2p14=;
        b=SmOHIXRy/GoFVCkGXab7VVHWup4KKvELB5wRgih7fywDGi8M5G0+gUTeY1odevQnY1
         Opo+uQNgBd1WeZbHvuEOD6tzE1fKrifTb/tdtEFuFbZEYud3RRXJMA00sl7FJZnoRgrp
         12o5uNrpqMp++rUs8FpCsHNAPdRMgM9gTWbwdRv4LRMv8mLtbRTnhNi0bxaB6MncU2SS
         O7unzN7XndewADb+IlH/kbWv6GaF7yr7GcMWGnV4L90anhGu/LXBXzgx/wl1oxPu4bFw
         0c7Ar31kfyipucuYlBPjwJE+iUhS3rxcFDspd/LCQgWKJ/9aQwUi4O240TAw7lzBt5ZX
         JY6A==
X-Forwarded-Encrypted: i=1; AL+hErH9lPV/gs2XIrN24oq5i3N9v1mtvWy7X9tJ5f5Yf99ndp0Rj9HMKN9B8TPaJ8DuS2sqYKFBfYznapIM@vger.kernel.org
X-Gm-Message-State: APuU4Z9aS7LQdmZStxrP0xd23ACjQ9N1ZGhiDEStxIHot0PlsqkIbxCE
	ZEllR03eiiBG5Dnh1o+9qu7cTitlJKNhvx56tqXkheUMRrnsn2LfU1pqfzinpu5/+vTTwuETRBD
	bQ4p39Qwr9DaIFZqaAY3wTSFAWNB9kSKOy23xMY5KNiQxW4nev6AL2dsXFTA48/wD
X-Gm-Gg: AZFdTZes3kyJqdRhhPqgWmGOMCFM5Z8ZaGTHrW7PacGR/stv3F+ATlziBJ/OM1XlVg4
	Cyp3/F8/LqvwbwCaN9VPjtD5+NVXLRaa5BdM4Ta1TZxAzjkzcXgEfia9vyq6EFR9x24DVnOCE2r
	g6mg88tsWXCe/VX4jJ6VLhE5DDGbRWaOZGGrlz+OvXfOfhZ6bGfILOZEp0o8MaAXSYbMxT1a/MZ
	SayYmgdi+fTK1ZJJ+mbHMnsc4qlnpW68f9Ry8L8knrm6t1ORUhw+m0NzFkKrEakqy3ddXmu8EmR
	8uunR6qwi1PaP6mKaRnbQj4EZZPVCdH6km3U3DG8Uil5t95On2nV80Bo/PjzcR5HXqgd5U1K8sD
	Ihmfa2fc5sQ3Y8/KJdxlgIl4G/8xjanOVYekb07pfkRPFoh52bOeicyF49AjVmkYIHde56v+Y
X-Received: by 2002:ac8:5716:0:b0:560:1f7b:71d5 with SMTP id d75a77b69052e-5601f7b748emr63522221cf.57.1797251917810;
        Mon, 14 Dec 2026 04:38:37 -0800 (PST)
X-Received: by 2002:ac8:5716:0:b0:560:1f7b:71d5 with SMTP id d75a77b69052e-5601f7b748emr63521811cf.57.1797251917217;
        Mon, 14 Dec 2026 04:38:37 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b8631sm169385066b.61.2026.12.14.04.38.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:38:36 -0800 (PST)
Date: Mon, 14 Dec 2026 14:38:34 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 13/14] arm64: dts: qcom: sm8750: Use hex for fastrpc
 compute-cb unit addresses
Message-ID: <igwrabmk2np3wf6ev5cc5wiki43q725fpuz7xgoyrzvoy3s45c@tph5kcpolraa>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-14-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213075441.37369-14-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfXxg7v9EbXfVk1
 27JOkqDcLsN+tBSyLNyXzapKvC1CSIkwMaqvRMI9LLhr+lTvtVbK+fvoK9VHL5YCEO8GDV4hgf8
 CiGYt+T6WttAbuGy6eU6zYxkkU4TkXRhuuX/o3/FUPJz722C6phh8OI2W+3PyWwo9nhy4psLg75
 Rd0rwnGhtbFkfTaPlckI3EcvHC4Lk+MwVaHZtIlm78y5hzVvjnsSRSau4KTOP0hXE1hCgT/c8Bk
 AEJvE+cbP6UFvPhyDlnc2yPSW0BrPSaqB6haIsvLU799yhruZYTr/sYUTsn28yRMOdihfJJHJT9
 MLDmk13PFVGItqRJgarFGCX4ZK5ZpyMnIf+whlTGUsveE99AJ/SxMe/nPMJuRaY5RTKJNqwTyDp
 oG3gd7iXyQUAYAXLVl3owcVKoMNdeGHzEtm7hRlXzoIS2rGRcDpCaGPZtTE+aeSajF2N7X9Z5Uh
 rG27qB8HWRFT43c4xlg==
X-Proofpoint-GUID: VegCAJXL1DNtnYewdLHGrsixBLYkuwGg
X-Proofpoint-ORIG-GUID: VegCAJXL1DNtnYewdLHGrsixBLYkuwGg
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1fe34f cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX+ku2IOwsWQGj
 hJinOQvbA1SA1LI5mpu3Ux3F0ROELYciCK7szLcerg1MQVafIxxTB8hxH9/z4AlVi3SpGqIc36h
 fNE8Lw4GM0uhOcmVqcgalPugrNM0qxM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140050

On 26-12-13 15:54:40, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: 58471055ae76 ("arm64: dts: qcom: sm8750: Add CDSP")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
