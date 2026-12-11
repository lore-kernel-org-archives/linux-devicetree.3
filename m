Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001793;
	b=xUQYWynrK9VtaS6H7xXmliFIxXESYyC1VLpHrTdeyakkwl2iWV+tG0xx4mMkhWl6Su6W
	 FkGEwW/u9N9GZmfoPDuplVlvKCQbLpMbCrREDdSMmYN9z/+xUhQynf2IEneXd3+hjsF05
	 y0tK8iJTUho8b6ihXAIG4ZzOeXKkYfliqw/sW3DtPCCFYxmODAmzPEeUCBXYaP46GYhhj
	 UCIrfkfnZtmtW7JlRXUzhN9VXq4scCnrDlDjBfTvHPd2utHRlXIuzYYSBN15DKelnqM7q
	 azkA5hTXlbJGDEOW6vnxGDKg8hW3R/LMLwMAiMdxA3WbD8lMpf/OmlyoNETYxjV/yFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001793;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hGzF8olgRg68yKCVVRiNPLV21y85OZsp1QBpx3+FFDE=;
	b=4u0je1fCsSnIh/9HYKNovgU6ItTQ+Gpx0+VdOaqUJUjhA5HzzCafjEPTsiHv/Qi+CaAV
	 Vqgz/Hr69N5kYr08OqcZfHv4aFAtrY8AlonQy3TXM9UBKXwRD3xRYTJ2lNxO2uDBbBazG
	 OCXvCp4vdLzlie5S00sZfHr1WdNokJzwJNtiYG1lKT/EsB09e00kdwCQYnJJ5r0HW8kic
	 fQ67gsShoQ/iKAEebFSV3E+cPlDd6SIvtl1TjsbCr0zP0UWcLmXKLSHmMb0IdC0we99ir
	 1f5tfGPIhPpAfBx12YtrzI6N1GRlGRNMm+aaNZvpsyZMyPhZBc2Yz4q+lBiR3qz7WYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ILAE8ER2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Nuu/Op6E";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8243A606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8243A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ILAE8ER2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nuu/Op6E
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvM6T026553
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:09:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=hGzF8olgRg6
	8yKCVVRiNPLV21y85OZsp1QBpx3+FFDE=; b=ILAE8ER2wXVmO92Yu/XzXEAcfjZ
	fRpsZ6hUNcYa4dPlUq1H/mFBlUioAshrdizPdvdBQe0GgRCy1k7aNDHEXlAfx57t
	fnzOB9IsBX0AmBdNjYpCrERM8SZURXexT3F8XNTICo/ORVaaahWKoOYgKoqjW8h7
	TBtJYxQs0kTtGwzcxVaZCgXQKBqANpM6BiaoyHuwqbT0WaBp2lEcDu2twDlV2YJ6
	g+nWtV0nu9hSsRjVV8IpJITRvFKQt3DWV6cAIvyszVgbqvzMFpt7JsF0gWHq5cSm
	lj38gg4LT105sK20ouG8khDSHkTKB+QSR37rDALQuG671cfPUL5P5k8Zmxw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xbb0sr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:09:52 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f1426c0ee8so16766775ad.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 07:09:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797001792; x=1797606592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hGzF8olgRg68yKCVVRiNPLV21y85OZsp1QBpx3+FFDE=;
        b=Nuu/Op6EeznFTBHegj7WX6zajTqWcHnQka82iB8TMUqGlYQsTy2d5mLNokVj4vyBVo
         juKOP4fE1Uoqo5YdGeD58slzTsc2R0Dpru0g/v50tt2H+PDapiIAjAg2+4Iac84l+z1s
         NTXAiMvW9i8CYLNWLpa8pCr43x0Etm9wArKGI6lXSTnLoF6p7+0isj4HvAYMEA4Blop1
         BF45Wls32mUoshJptXdka1vsdBNUgw/HnsVMbdH+AjrOZyCDjVmzj/nfNmO45JScc7Al
         arPFf2bcYgQD92ts1JrKwwovbgh4mcT5sySaf8tHQ3hfOEk6l8gsPtvdwvbngi8eVA3b
         MJuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001792; x=1797606592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hGzF8olgRg68yKCVVRiNPLV21y85OZsp1QBpx3+FFDE=;
        b=QNqkMFNlwDbmyI0uobS9M2yDvkbNUNuZ0K8u4poM648pTflBekbrhLkJJGU8oGmMoV
         8ShS8BK8HqO2vfqf/xLcviBmLhx9dSIBgXgEZJg9YqXL5yTNSglItPmmK4PREpXbMQww
         f+njJDlOItc7cmix69HcuPTx7uz76xoi1mRViFn2ewmM20RVL7E2lnjrvhIayC5RVWqk
         TUqVxFN+gs/+RMSqOnLoaz3P/aUXHvCxJF6lYIO0Ga92F7vV10jYIzy0GaEKB2Wtotvp
         0rSQ6maZitUxPj7D69zLqalrhLJjrWCD0CzTs+gg8IsE8eDy693y5pmjAM96HfiyGo3g
         y45A==
X-Forwarded-Encrypted: i=1; AL+hErGlB0YTmEBqCEtO/Dvp3LFBBllAh5N1hfaJe4Ai7LnUzkcgOiMvU+cWREFF/J6qn9RXMFrJ6zg8/QV1@vger.kernel.org
X-Gm-Message-State: AB4q+uFr4SsAmSVbWP1CLmwSrxmUQEQOgG7uHHHQBZIOtHJcafz77I3s
	S17RpKr7lg/gPRvT4U9sImdH4s7dUaFmjjeIsOAFzaZg+0F+5IH9L0boX264vKxKClph60Wnt1I
	P1gUcVDMKZmPvmW/RZhuhqvS4A4SXqZa3jzmbua4I7Bm/wa2a+EZiFMfx0d/Xo13l
X-Gm-Gg: AZFdTZcDy8aDCGSyy2Ip6UAF3499rMOX8WuTBTZ/AqUTPE8vJkPnuR4IybRLe4nSAgj
	NBBL7V7qsg86rr8aiN8UkRQBFWDEo9oLMEvlyK0oCUqHzlVjnYS10ZTQWeTpVO6OQHSGL75hYFi
	Ov+Y8Fe6OO5efZEu3z/PLzUgK9raITWn3e2DH40Rw43BvUEDDCmM47wSGHBOLVcm2qfIVz45FOS
	Es+yDOYYb65WxvNvL+jSXsLm7MWQqFj0gDs2qCdCUTgcWQHO4uTdQ3eMyokNtnzX9nsVRpAr5yh
	qr2hRdL6n232t5tHwzdQjDedhktzYmUFzWgQIJ8LNA3ilNPo9R0WOSCCxtcmKBX0jvb1gLtO1AN
	pRxjw7XPcIQ3IJVajAPzO2FW0Ns8KQMgIh9eG80arzl9CJVPvhMuaIzLchvuVAWUaSjcvUEZxLk
	bXzQ6NPjqlWZu0rLKDevaPoVwKcu+N+rxH/Fv6l7NDy+bBQLvXuWytG0Q=
X-Received: by 2002:a17:90b:548c:b0:3b7:e55b:c4e3 with SMTP id 98e67ed59e1d1-3b8ba6d7c1emr2404680a91.16.1797001791862;
        Fri, 11 Dec 2026 07:09:51 -0800 (PST)
X-Received: by 2002:a17:90b:548c:b0:3b7:e55b:c4e3 with SMTP id 98e67ed59e1d1-3b8ba6d7c1emr2404648a91.16.1797001791356;
        Fri, 11 Dec 2026 07:09:51 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b3edsm4146245a91.7.2026.12.11.07.09.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:09:50 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH] dt-bindings: interrupt-controller: Add Seca PDC compatible
Date: Fri, 11 Dec 2026 20:39:46 +0530
Message-ID: <20261211150946.1265940-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <69d22406d920bb2ca437604092b22648fc14384e.1795517650.git.yadu.mg@oss.qualcomm.com>
References: <69d22406d920bb2ca437604092b22648fc14384e.1795517650.git.yadu.mg@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: W-jObi8rqdGd1qHbblqxPwGnVUOJpSok
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfX+zXZcW/spDK1
 yLYBpRe5dpPxqRS5CUI1pxkIAkYmzgQncqSeVh/7Otox20s+Na9QjCPVbDwoVnw9hESmoldM92a
 oMkMZCa8CKBaKndqUqZ++e/uaH4+Z1HMe0icXmLh5yMnA50vTtqL9yFWPe8rJI7XADCPrvRAAJz
 lHnsub5Ur63oiwcBhpFjX5Z41i3yZrOzUr+XYecB/hJN6Un4X9388EdfWQ9dPwgABKB6HtMBuF0
 nTPYDk86/gg4qj0TEl5owPWRBHPa0J5MxKUfAl+RXKAARmDghvyDGZ0TjDLmz706Y3dVzaxtdgw
 Rtwgr/z7+c00oDEiHKbZDxJtPtBwc2gq/GcfOXRfCxIBF+lVH44H5OfshSOxQWirnhkr0Kt2syv
 /31pYPEMEnrOJjFK4qEQnMa926lpboH8rIrfKoJ15BEgAnZlkJ0JUF6se0OagRnyLFzKH1AcMI6
 8Md6+a0i8xijQgk/lHg==
X-Proofpoint-GUID: W-jObi8rqdGd1qHbblqxPwGnVUOJpSok
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1c1240 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=K6GfXRoauoc9KShRHSgA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfXwEVFeskhPFKD
 KgLbKDRxR/995LqwAtHwYFZV1FDOfISczmtcuZvxEQTHhEody7hfBn27R+4DzDkWyTVMLA76bIx
 cwmlpsTBc7YPLNduZ7lAPUljmFB7T4k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110060

Superseded by v2, please drop this one:
https://lore.kernel.org/r/c0abcd9333f66bc8a61126bf450f808e69354fb3.1796214124.git.yadu.mg@oss.qualcomm.com

Yadu
