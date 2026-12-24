Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121064;
	b=aiY3/5WB5PWFgyOQ1zBoan+fDm/7nxKKj2hGqxg+HGAG1PNa0kPTKZKC/5IPGNZe3wgl
	 e/zw2p6bF5MxIWk1l/aU32xBIUhg+iSqvAc0hBJ0y1XsXWKVBAhCeAWYi65olRpp+iL+b
	 vz47whqHMOk/ZBOrcLz5rh4u0daA77+Cf+k9+JhxH/BgIM0h+9jQ2THslSnn/1aMhTgzZ
	 r6084fGTYKxLu4m36x8xHVg2nii9r0UY4ViFAN9N1+w0UkUaU6qg+xBke+28Ld3M4mE5n
	 /VEptRqjori2TBomo8IQmLp6HvmolqW2JQFOe4NAQyfffrIoP4FE3n/sLCmMWOOB/OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121064;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=meCVLg4idNIIrhfF7VJ2zwuFwsDILSHgXnrHuNLW2X8=;
	b=XgNHzIwpfao/qlPTbt8QvxF2xEw2f0gUqXjDBggQbJSn4N4iwJ73/9Wwx1pAbC7Y2254
	 8jd8tIgbmdV6ocw7gsg1C4bdnxaG7Cfsr6l73NI13k2FN9+QGiVdcHfkzAFsOqObRRVMd
	 A4FducLPcNsLtt6npsk8qMaWr68QTslWgujQOKXSE793eZXbZ69ckaZE6bxblVGdZ43fA
	 ptW3s5IHcdiEapQ/J1SeOihJhmuieaLlOPm8EixSidtBYWxWShk5+duCIgroZin0wEztX
	 pe5JB7EufSEFGzbv8JZX6BHlNR2C2qV2ACaEYY4yiQdY3bWULAhX85M+ZYn9j/jNeqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f+uzo4v6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hcUMRUp0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1335D606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 14:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1335D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f+uzo4v6;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hcUMRUp0
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3aS1182170
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 14:04:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=meCVLg4idNIIrhfF7VJ2zwuF
	wsDILSHgXnrHuNLW2X8=; b=f+uzo4v6+l1yy0NwIjv+OA/6iCvn4H7R87/F43EF
	nntw9ebUgcZY2JFaY+dAhMv8J0P7cEQHyK9YtTepNLlE5MGZCX1XjtHmXVycShal
	PnvYPUaH+h1IkkhbR48OhxSCVMHwzIxMv8+sAs+rNJ7v4Y81+lFrRCpoosgM+EL6
	yHHlsRqI0+tOUFuCapYZffZThBSEVigegOIaHvaBiPHjsHy+X2a0Di2dWIt7WVfI
	9Hy5jE3w843S/BMs9/sCG6JixoqPPdUr8bFCJ61O9QmzfesajUOMNmWZdy2iZnSD
	pZJYr3AlY6/IzAEgVSUyhWFsIwL4b7CHkO2Cye6Z/LyeiA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrcc0vmq6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 14:04:23 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7dd8eebeaacso437183137.1
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 06:04:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798121062; x=1798725862; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=meCVLg4idNIIrhfF7VJ2zwuFwsDILSHgXnrHuNLW2X8=;
        b=hcUMRUp0domYF8bpx2E4EWLf14ZHKPFWI+LCbXyiqbpBDtQuOKtlGE56fM2SnT1p7V
         hGrDlFU8HSVcWmwPTb+TIO49UDZpufMeFV4AdvRZ/kSt93Ra+osL2IA7f3PSVkrO4J1H
         BtKe2XdQfU1O7rDwW+SJ+K6/U/6yyMws81HXsIhVm2C8IMLZ7dpQDdqsJ7i4T2IprD3Q
         9wkbUyll4ooqVCzOvC2FrkZuoxrLLYbUHwruDYeMyJUF6ZQCtBfLLMICCaWojo4XUPFF
         tjK6n4TVKyOiHX1kHeTyToX6dhdgWQnKfC/CCnkIlbDc0k25e4nSHp8AuWqMrGL+Hx+A
         /VoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121062; x=1798725862;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=meCVLg4idNIIrhfF7VJ2zwuFwsDILSHgXnrHuNLW2X8=;
        b=BGLvcyL1/CIB8UwSLoOW4eeec4sFzBEMbTx2Ve47lVLt3lKcfe7nHk3Rp6BkLdpVjV
         JfzxBOC+D32Bb5NeMBcd+Z8iC1DIySjF1xqQB09iiNves54fbaP6MWjq8gGuseUyDWfY
         4HJfNgDNF2HPIVZLqcCuIjvc21p7W3pPqY66f1gOurDFjaa+k2YSY8DzwFVqLAtF7X2L
         93r2MEOb1Qf2aZ0PIgf6QwdAtMSJ8VkHmcmr2ZiRTh1mIBIi7Nse/pyS7nsQG4Y+v4GV
         5a3OsMHyKG/RRHdVxD16WvPWvMmAXBf1E6yTQhphmse1SQ6z9BrD7Q4LUL0VOt27xoAj
         5Ttw==
X-Forwarded-Encrypted: i=1; AL+hErGyiaEc5uyhGrmYTJd35v/pW+xtc7BYE/voPRjFDxH0oZhZxDHye3yV2zEambXZPLJt1VDy7wuccQ5i@vger.kernel.org
X-Gm-Message-State: AB4q+uFH6WrkmG4j2qS/ZeeY/XNZQ3XGCEeKSkzXsQQiUzmj/D/h1Pi4
	mocJGeCHfo9gKs3iKj1LPeWFBluxoH61qHRar3wv+CZpYIs2xg2DEh+C4L/S6kARkB2gKgFUqET
	8WUlRRUt1QB4B4TuSgAwKqpPrx1X2RWyVLRC2OZABvareJP6YE8/MO2enpD4uocId
X-Gm-Gg: AZFdTZd5Toiv5uh/qSzfov3Ez73XXAPa4WyZFnh4Ts3s+oJ1wHxs682G3yf8MN+Bv7e
	xE3ZroeYsJ88xQleT/sKGy1v6V9gNLs6IOAz6WAIpl1SSaKvC4RB75q/Fq8E/8WIECNIXqNKPfP
	ZB/xeRqzO3mfpliBSJSxBdoeotBcKYKnF1VNEfUcR3rw5Ro4iiuekl/c2lAZDYVgao5OPIOxaFd
	bxDGXGVev1WRZLvVCL63/FyYrxZr3dcrqPqIgk8O+dtKirwEKWhTm/E5MjVw76cOmGUCU0vkrfY
	sJaI+Q7lh90Rfj1XeecNqn5UHawtPDR3sVLoVwnHjNO/TJBC5OIPxZ/NdCou4ybkUxznL/4fjy7
	z5ek7EAOCHblixRmQXs4yNUauFH6IOp+vVq/g/IBLqJUFob6CXbcTao0DI4jY52dChDExd9AV4m
	Qv
X-Received: by 2002:a05:6102:5091:b0:7d8:f6f7:2052 with SMTP id ada2fe7eead31-7ddbffe76camr2579449137.25.1798121061995;
        Thu, 24 Dec 2026 06:04:21 -0800 (PST)
X-Received: by 2002:a05:6102:5091:b0:7d8:f6f7:2052 with SMTP id ada2fe7eead31-7ddbffe76camr2579371137.25.1798121061308;
        Thu, 24 Dec 2026 06:04:21 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.162.247])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm616855e9.9.2026.12.24.06.04.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:04:20 -0800 (PST)
Date: Thu, 24 Dec 2026 16:04:18 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Tyler Baker <tyler.baker@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: eliza: fix apps SMMU interrupts
Message-ID: <g7fczjfv4leii2hgjxowzcwomq7mr36r66wsu2xdcqhrz5xsr2@tsm6hnloh6sc>
References: <20261222-eliza-smmu-irq-v1-1-6c1617480de7@oss.qualcomm.com>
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
In-Reply-To: <20261222-eliza-smmu-irq-v1-1-6c1617480de7@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1NSBTYWx0ZWRfXxxc1OwOrAZJJ
 gPuiwQKjJaMnlb+2NyYdqzOhzOgUx5KHGJnO1Ur2vTtrm1vfJXa6De5blteOGQWgjncceuyt9oV
 k+pKSO8OKC7GpjIBgjSC/yJAm6kwfSnHUodCjP8PWijaULxcEpuIJQBIguL6m6pP19pa5tspdDA
 Ss4X+qzKO7tsw0Za4pVK0yFUHqTcQ5FgqyUUILIL9kqSRgHAe/yrNcAEwdofjJQe3dYFqeDjxnK
 btikUO81x9zVWbLgcUES3RYtCK9O8ufhNF1fQ3SGRqujSiVoVbUZwza23FLVJ0dBe8eU3nPjK7N
 VRqqDilEF2G/Itt8JdeeGx/ZvY1dsOGC5arufwAsBplbLvjpOuGgcobdUZNYMXPRtSOMHF0zD6K
 KLEt9uiKsKijolmxTuy40CeaPhzETRl7EvIJ3Tpo6qdq1RDmbHWf+ywjYJp2FyR3n5Be+MHI/jP
 PHuiDoTuV8s9Y2/onPg==
X-Proofpoint-ORIG-GUID: 1QA_38hJnJIWlznISeG-Ka9K10q2SwCN
X-Proofpoint-GUID: 1QA_38hJnJIWlznISeG-Ka9K10q2SwCN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1NSBTYWx0ZWRfX4lzr5237OeEs
 mcm2btdWBIiv2IMsw+uNafa5JgoyUG98qW7YETMkEb0PJ/XPnFVfRWLja0GtB22lOokh7ManbwR
 XUXrOWo1aUiDLojLWbVEdWMkSkB18fo=
X-Authority-Analysis: v=2.4 cv=B9QsQ+tM c=1 sm=1 tr=0 ts=6b2d2667 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=ZFNCnz8jk7iTrHZo+Seg/g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=G-l6lAKQWVnVqYAMZEUA:9 a=CjuIK1q_8ugA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 bulkscore=0 adultscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240055

On 26-12-22 13:02:33, Tyler Baker wrote:
> Context banks 84 and 88 to 95 list the interrupt one above the one they
> raise, so a fault in any of them is never reported. Linux hands out the
> banks from the bottom and rarely gets that far, which hid it.
> 
> Use the right ones, the same as on SM8550 and SM8650.
> 
> Fixes: af20af39fc09 ("arm64: dts: qcom: Introduce Eliza Soc base dtsi")
> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>

Thanks for fixing this.

LGTM, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
