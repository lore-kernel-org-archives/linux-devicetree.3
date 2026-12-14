Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242342;
	b=gB7Hrt0Y8IJ0lr7MpkS9D6zpitVgB3rxpQbgZRXoWwpjCcSzC33Odqq5kgUjfzRCM7eD
	 Qsdm99AfOEzR4oU6Bk+sGNGIU6w3YWsaEYMmsogYxARByoCS9LCZR44rvE9tfYcZeqr8I
	 BhW9gUUovhXvsa1MuMfx7Iczy+CRnEpYE/JkAGfx2x/QZHS1liM2fwpTSvt7jo0nPPfpH
	 WkNvLGft9y74Wt/7BwCq21fp00FGgpSrAbY55DGDeEm0q+4f3IifsfyJALJWjH0YN/4gL
	 Z5oelTrCPHXxitc2iAsCZzowk4ZzPOqb0zqK+mUahTkUy3oLuHK9hmQ/jk8DNLJPQQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242342;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xRm1apselSj+mbCULi9a3L/ZU5BSqwY/bMEK+ooTnf4=;
	b=OJmWlPobcVbJa2IsfYfE6Pi1HYGor3Hk/gzHoKuQbcV7WDdF5O6JeqEotgbA+nN2/QnV
	 WiFtZftaA9KynbUAk8q5X72Fxth0hD5pts6aL0JJS7ch+RyXMxRyILzKL1A0t7gGcjWzN
	 BssjXkO4YpajkcvQruSZwRgVc5Zc3fSk6qO4QNIRUB4WD58CdnlG/5LY4Z9Lp+aQ90HLf
	 P1ao39Vl9Nr1WXMOvh1iqtx9e4XBtzuB9nNVEiNNg7jhcok3Zm0oqjE5wVLUHoL+11Ebd
	 NBOATlyG8+teMCE7uwU2lNsc6whSOhE2ismP2bJx73mGIowac+SQ9Uau7ed/W9MHA8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LBALFhhn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BIwckOns;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1DE3606A329
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1DE3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LBALFhhn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BIwckOns
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE9uqMM1404614
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:59:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xRm1apselSj+mbCULi9a3L/ZU5BSqwY/bMEK+ooTnf4=; b=LBALFhhn2e3DjVkL
	2rov/8rtC2J4Zecm40crAsNKY7Uut+8QixggKOpddua1l1SjbwzunuZ8jXq099KG
	g8awKTvBaI68dE9yP2DuQMd3woaHvlyGOfMQgoo67gJjUVpGEpmACmoJ7+uO5GDf
	vFHjj82hYYc9Yk86uU+HkWkrYP63DrBWbvxAeFIma2DtmRMQhgc5iLv3XzhkTIOg
	gZyv87hE8u6jW0cMuhb0tg2kkNmBcyzYODQWVUlXyTV1tmrwG1J466tbPcqP2vhs
	gjVluehICA+Zu1CpyS3m64leaYauyTODsZYXFPvw/z/WMrUcB+Ylt91I3HJjRRuJ
	Q2wABg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje98808w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:59:00 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso9703421cf.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 01:59:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797242339; x=1797847139; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xRm1apselSj+mbCULi9a3L/ZU5BSqwY/bMEK+ooTnf4=;
        b=BIwckOnswpr4asgAEyf/RbZ2v+aryZkbVIptkn83lbAB33ccHZsrQyCfTghYY+CVAO
         4wdTd8x/EnHcGb9XMfl5qT1NM1oFhOvHl0TGGSUOLdf2JmueRmPulzaMyuicZtEDJ2EF
         5Yrzr2+Tp7MHWuAvZkd3DI0tx5jPjF7qhr52Zn2znb0/BTDVRC0jGqqLlCTfKtMJYoEE
         qwDeplEVG45wGiddkotEPKmnE8ffsAiOImRLTzMFJbUnjJB3JLC0MKgV63VGhOqq8iZc
         GEoK4RQA1QZ30g88jjPfnrh/e+Li+wkrTBqZe06QAiNETA+LzSlUiuyG69IwQKr1fCWd
         Vl0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242339; x=1797847139;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xRm1apselSj+mbCULi9a3L/ZU5BSqwY/bMEK+ooTnf4=;
        b=FaLwJnM8IaBfdU8ONPONkecJFIaD+vn7R/PrHWHvkJfMAMLWFb67dcqP09yD/5Ma77
         woAsCGNiNxtel9OqJzIw3L1WlNhJEa1gXkVDwbjM5I3+9rM7+xY9c490xKQOf0mHzJPE
         Vgk6xIsxZsPHriVGvfe6kxaGYKrrlMEGV2Znq2jaHFN4yUDU2yL8ASSox3WpdpBPXIk3
         XWZjMypQnHPe8bZOq2LYQIL1u6vTmmOB02cP99H+i5sBYgDoI0091iNh2c+dSrJwsuFg
         2G+UHZ/ZMFKw8igFtOD73JedfxXiZGPvQGaKI020O6g20ThhEOYczKZw2LXPNnIJlik8
         jcRg==
X-Forwarded-Encrypted: i=1; AL+hErFR156M2krESmeP+OFpImaWr+DWnLTZwNja1naAgR8U1IKM+fvRlWCJP7Zhdyp3XrjN3HdKEyd5Dac9@vger.kernel.org
X-Gm-Message-State: APuU4Z+Y6mbW3dEdcAm4J3aDle8hq+1R90RBPpiwTumHRYzSppHulAlH
	Qn7B8muBKtgaWN4PqIC71a6fhGiA5A+n5vJcdJFuOSaKCyGC+RIP4GnQEazZs0j0VgeRCB6z4bh
	zB1xfVTj4CjBQRWQb2+b+0y4SfrdgPqkTygm54mvFF0xbDgSV8EwBnXXemXTFariz
X-Gm-Gg: AZFdTZdhq3hsYlodNYRot9U6qPztiqcJ2Yus66BJE30xvuRL2ChijNMysgo7W5LZ5LL
	Pz6pkYC3o62WZscTKgtWkaHNzDqwY01jIoY7z+BXZ5ps4MS8lfUx1dQfy2U2WA8wMojk2+SsqYu
	6RGp4zTVCyfS73BHVJn91GiUr39P3VizdjnR8hQ6D9TkSh4lkLY97/j7QLgBvvKjGM9+n53DOlB
	l8IUaUYtqeIo6CBrQMWvsZl+iq60YtfXFcpPQ648eMUBzpnSQVO26GgGW1PhxE5HmtUYj8Z8P0K
	ZKXkRMNIoFbmORjOTpgLeP9ZTMnG3TtqPk4bFyGpugRw2EyB49jhX44apnv+KxZ3KNf3AX99qJ6
	uVBhhB8skPdfZWPK7dm8KJN6HnWa+9VyVqEr1TTiOyAFMVgkYC/QqTI/OTWi2jJ8nsECvZKM=
X-Received: by 2002:a05:622a:aa8c:10b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55ea6aa3ce4mr125524531cf.2.1797242339169;
        Mon, 14 Dec 2026 01:58:59 -0800 (PST)
X-Received: by 2002:a05:622a:aa8c:10b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55ea6aa3ce4mr125524231cf.2.1797242338572;
        Mon, 14 Dec 2026 01:58:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560178b06fsm158505666b.16.2026.12.14.01.58.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:58:57 -0800 (PST)
Message-ID: <0b56497b-64d6-44bb-a739-9939ee75f8e7@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:58:56 +0100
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
Subject: Re: [PATCH 0/2] interconnect: qcom: Add Camano interconnect provider
 driver
To: Aditya Choudhury <mail@inferno0230.in>, Georgi Djakov
 <djakov@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214-camano-icc-v1-0-c033a3a011a0@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-camano-icc-v1-0-c033a3a011a0@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b1fbde4 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=e-Z8dJKQpeDxRt6LrD4A:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: uv056Oo3sOpQVSvSJnCKbWhpQ0U3zWmR
X-Proofpoint-ORIG-GUID: uv056Oo3sOpQVSvSJnCKbWhpQ0U3zWmR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfX27+s0hP7bt3K
 CIpfjjeEfOCoRxTySzPB7rxxE6eiUt1vSOZJRQ07fhM1jemRGemd6Clbk1aIZoydprCsdgAswH6
 zGjm5pjdeREaEKNle775+5yoGBD9L6HqVtEiCB4uH+lEnx6mamDIvZBP+EDPflEl8JgIJnAEAsD
 bMFGyUi3iSmlRkMJTSo0HCl8yrLdDrQmqPyDhd8fO4ZcOAqIc7ZfhJfbJVrUnEis3YPhvxTXFT3
 uUBGO7wX4NQzBuX7T5W4aLevWJ7eIwWHBMdjOwXv/GNf/Qnh2PidKTuMkFFMpEI4dYjaMpGZCLA
 QVRvqX5wXMOb6W9U51+fFrk8YW0+ENAUJacUm98UVbGDvdErDs11/AIZDElSaFhhvxO9l5/2RWO
 35tTK/ZLTNEwH5UZwiYmsu52OdwjPS+BjqJPjXUngm+bC4X56oLfeF2nq+5kFGB2xwZfZClASj/
 Weexav+jHXvlhAOFAKA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfX2VGffwKjYakN
 eTpLFV0QEcH5GFQkYNqlvfronH6VHknbvYEqHqfEmOjgaaXxnKeqkhOZhmjvoK2qtpklgexUhB9
 nE4tYSNpR8Yc9+uhOvCXW8V2l0/4CQg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140039

On 12/14/26 8:46 AM, Aditya Choudhury wrote:
> Add the RPMh Network-On-Chip interconnect binding and provider driver for
> the Qualcomm Camano SoC (e.g. SM7550).
> 
> The binding example uses the GCC header from the Camano clock series.
> 
> Tested on the OnePlus Nord CE 4.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
> Aditya Choudhury (2):
>       dt-bindings: interconnect: document the RPMh Network-On-Chip Interconnect in Qualcomm Camano SoC
>       interconnect: qcom: Add Camano interconnect provider driver
> 
>  .../bindings/interconnect/qcom,camano-rpmh.yaml    |  136 ++
>  drivers/interconnect/qcom/Kconfig                  |   11 +
>  drivers/interconnect/qcom/Makefile                 |    2 +
>  drivers/interconnect/qcom/camano.c                 | 1860 ++++++++++++++++++++
>  .../dt-bindings/interconnect/qcom,camano-rpmh.h    |  143 ++
>  5 files changed, 2152 insertions(+)
> ---
> base-commit: 0caf783ff13f7742f816097f9beab830026a5983
> change-id: 20261214-camano-icc-917a4835fde4
> prerequisite-message-id: <20261214-camano-clk-v1-0-46819cc1f5fb@inferno0230.in>
> prerequisite-patch-id: 6b773a8c720213a48612200afca8e92bc2a54f45
> prerequisite-patch-id: e269bd21662f9796ef2d3efb5e2ddd69fc9e4d8a
> prerequisite-patch-id: 99651a92d22fbaa9a913a30bbba04ffb05634467
> prerequisite-patch-id: e5ec8e65ea24ad699acd4908fee857694d78dfd7
> prerequisite-patch-id: 93c14a6e995fd728c4c2cf7538ff815981fd7d89

None of these are required for this series to be applied, claiming
fake dependencies will delay the process

Konrad
