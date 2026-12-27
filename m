Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798348302;
	b=gpcJUZezZ3JoemANvFwIHTkwgEJ3Qf6VlohyoihZEpisnJALkpNCR1GUnjk6pE3Ryg1h
	 e9xPw8xycs7msyoVcJiiZBT+Jwchpe4nAi0IOOxoou0DnLYfBtUp3QrY89ZazaUmEv68X
	 k2pg3HZjDF7jFahRwZg9O3ZASk8HUfpHLm4w3MpbzraYwUqr5gRZ5mP4pzHV9YUgCLmgy
	 OyNY/XAkwrphxEpTJAjpZFksJQh0ZZHa7NYXjP4Dj3PrMC6AcclBENmUdbxKcZk2Zczgf
	 gfbPiHO53zdc9OWK6/h/iVM1u1pArjo/UksUepl7RbOxlBXnMKFLhdCXDFKTDTOsBXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798348302;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eJhVEiy/ynP2+AW+sGPW9sCayrZdoK3Ye6EgbZTiCEU=;
	b=d8zdcE+4jdOVjmqUCPL7OPkFHcM+dtPes9k59+dwLS3tZ89j1vMk1oqTJ6UIsR6VR5LJ
	 0et1E6OL9Zkvs0pQcVyqnQtOHzxN4I91XBG+tCCNB3gNi80hW7qZJhOF/VHJJZ6pkn0y9
	 EgdC3ahNsfMVgRRY8uvS4MlredOuElVSTNPgqZfNcj9JLb0dic5k/YZfjH9b8zgMf0zyV
	 L2c5/Ru0wnIfgCn4tBH8msqcjUPD1jIQqAvnXBqGBH+sJXzBNjgxlS4+x+olU2oVJ1saq
	 yGalgmK5WRYcKDOW/itcIfjjYxcHzOWX+CCky9T8dS6ISI6+gknQ2g3YHLTKJi5yJ2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n9I8xdZ1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Gk/SaVLF";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 210EF606A31F
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 05:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 210EF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n9I8xdZ1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gk/SaVLF
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR4REMC1123078
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 05:11:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=eJhVEiy/ynP2+AW+sGPW9sCa
	yrZdoK3Ye6EgbZTiCEU=; b=n9I8xdZ1gFYARLN5a/4ENOs9Q4+AIuTwHV+7oGbI
	c3tCf6a86pp8vAaR9hS/YonYfSTG3/tRA+JJeSSaKHICQdIVd2Ae3mkUon9bAcLc
	QQSpv+cMVugMuKax58K2nKQ2LM6rE0DXC8G0RZGGFOcheG6nZ58Mza6KKRGT3Cl9
	nsdpOwqx1Rm6DuEsZWLsRSC+bIQmJgPDHvekMontJiI8FRPRVUTxjIfB+yKxkRXM
	99eI2touFNHu7ZcV3zCgNqEBLfEE4v81/QNuFEX/zPlYBfMDJNT+fI4piBomXwCk
	/EVd1DHoVVkn9aPR3h82rgb3e0oC81i5JNrEBL8jCPavIg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5ns1x1y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 05:11:39 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-953c4593a2dso898996385a.0
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 21:11:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798348299; x=1798953099; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eJhVEiy/ynP2+AW+sGPW9sCayrZdoK3Ye6EgbZTiCEU=;
        b=Gk/SaVLFoDXUOBxFWLOywncwSzkwW/zKg05BeSxz4VqNyXWkY/8TWgjs4dy9eqIggY
         UGDt4BwUhyUC+T6ntcDnuCWXSNC1myXirLpYILTxf9UlQ4eIld8/nNI15qg5T0kOs1jX
         +XT3AGAgYywqt1zeKuLBLjypjW2zwcsiUi3mJ7myo/w+2ebCqeRyAEbgBr7jnwcvbaQs
         SzQp2tH30aJ6NKZIwM5sdtlVpjTvOklP1++QfGgVHlwGthtjOiTzXmiXGZs6HPwl2iDq
         XR+1Nt4XNC5B3bFrFL3y/X3LTZtGPKF0/+J6vKPSLVwpZ9je6qd4I1CA6dIb+lMZuSWu
         Gtlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798348299; x=1798953099;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eJhVEiy/ynP2+AW+sGPW9sCayrZdoK3Ye6EgbZTiCEU=;
        b=SxwC1mqfd5zdepbOwP0fKXLfDxLr2W4s/afVlogPJrCBuT34bSLLZMAY57Om2fhIYn
         lKi4eTxErLrsux3XIBgSApJwLY7Kc6diAEKDU7uC6ai0Src4x+Fj5u4jZMdYL8pq/TW/
         RlVdQkSbaFubcZ3YN0us2mpLIsNCyyPAazYKf15z19Hc8icOXFsYlsbHlc3P1LuBJi5k
         s3IdHcHF7goCa4JpQi5HdseefQgUvo78kZ1Eq6CxurY8aycknrLbnK6dZZUTbxFTF+ql
         doLxDi/Y+/euQhsj3sGAqANSNudv9KCE0vqOeRF5GhLjmP6Y6+z5YtYzz8hjVZCPvyXM
         Eclw==
X-Forwarded-Encrypted: i=1; AL+hErGr0syynnQ43893VD2VzUnW3hSsWNCS+xStrTvLlHxEQex78IIjXSH2ocLXfpRb5eX/J84Z5oqiHzw6@vger.kernel.org
X-Gm-Message-State: AB4q+uHgFCP4tZsUnjzZt4HCl0AJmO5FsP2gY4+GbQhcnSr1uucxYfHq
	xRIpZWvcfMlNXgr79MKoGTz5lgIC1Sotr1sQrMg4BTbWGkbDjGM4rh5LTc/PmIZ/Kb/QmIIR6W9
	jl1C3KPR7MDpz6HovLiulYcdqU65gtS7+3/sv1IJqbNrpSZbMWlKH0KnZ/CAzZ0Mr
X-Gm-Gg: AZFdTZfF8f9CuRGTUh3+eo5G8n/ZcwOzRpLiBVSrhsz3wvJ3HMMvE+t0PJAe6/xSU/y
	FY35n+WDuwA9omnPDFw/EJqxRe9SWzCIxMNxrkyM2B1QrqQF0fGUuxfM+8pKkrN7VIML/3X3G2m
	0NeIE04p+a/CKnzwTKlbtr6P+JI/MNGrYC5uzunXKHU8FJZYflxtlD5M4jIkYBOrTEKxaxf/0Km
	XxjjkdscxKZBAMUFMn7wybbI46aghO8rcp+J4bVvIVGp4QTormbi9sd9W/4BZCrzmB5d3mrBP4T
	2oNW2B02x5QCNHQLCtAbYFxAZaSFWG9cSCZO8bNyK86nrfmOh38lthMszf14z0GzOdnWHWAnCAY
	ynePFg9euuwHDW8/zHyjTCzPlc/4QH2XEx4NBRkZTXDT2fDOLVzCQQNApOtEeYfVGBjdonMwpsD
	htcK4beppggL5XkttH8VRUNRkl0qflKpR+6raviySdwJtYK5AFSYh3K0ScyhDlj0+TilM4NJSf
X-Received: by 2002:a05:620a:31aa:b0:954:c91f:cf79 with SMTP id af79cd13be357-9562c5cfb67mr3009967385a.59.1798348299411;
        Sat, 26 Dec 2026 21:11:39 -0800 (PST)
X-Received: by 2002:a05:620a:31aa:b0:954:c91f:cf79 with SMTP id af79cd13be357-9562c5cfb67mr3009964585a.59.1798348298974;
        Sat, 26 Dec 2026 21:11:38 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm56596361fa.7.2026.12.26.21.11.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:11:37 -0800 (PST)
Date: Sun, 27 Dec 2026 07:11:32 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
Subject: Re: [PATCH v2 1/5] iommu/arm-smmu-qcom: Offset the SLPI IOVAs on
 SDM845 and SM8150
Message-ID: <4hqantpgcnjsv6tptwn7vb32mcibtwzrk5mpcbmc66pimpbct6@loeiym25rd6c>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-1-f1c3ef227739@oss.qualcomm.com>
 <a007ff3f-5a34-4a8d-8eb9-d5bb56af3b6c@oss.qualcomm.com>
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
In-Reply-To: <a007ff3f-5a34-4a8d-8eb9-d5bb56af3b6c@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAyMCBTYWx0ZWRfX3vpNsdW4jJE0
 UB8TQTpqzkclt7W5oedUTUhSNm6LtRHG8GF7AzbblgYF9IwvhCLUTmkSUMR1bTkpcDwDyNRjiux
 SIVxVKQewZcN5IcmE0etzJ9pClrSJIo=
X-Authority-Analysis: v=2.4 cv=NIFAaE6g c=1 sm=1 tr=0 ts=6b309e0b cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=TL1GLHH55Wk3j6ugho0A:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: 7JXZL-pE5UZCPMzjSGT_ZJf4KQpFlj5R
X-Proofpoint-ORIG-GUID: 7JXZL-pE5UZCPMzjSGT_ZJf4KQpFlj5R
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAyMCBTYWx0ZWRfX01P+n9YzxUkf
 JKae0AMr0NNtCEo1BsfCPWpVI2ZPQHIkIllhFeh/GLD+8J/IYvFfMueUVrZo8RqmricS0BYjRzi
 jTmmnIhU3wYJvBs+Xk66FCwrOfesz1NobcoCR6WKBAiCF2ezisBcHhLs9k45PIRsWy8Rr7rhBF+
 X1gdDJx+ddloqRojLkG/GVjr4e1uligWoNt86aZzO6KdLddYMmNADJQE52/49S00KNEtT7vFacG
 W3akl+r3qvR9wJ+YhoTMxULLYxNabWnNRDS7hjiUbBOmLrouw+X0NwpVlm9wAjjO6r8eHLVY0X9
 8aoIoB5hV1J0bPVaHwcnfOLUCEn713UXiUVmS9fF9C4UllVa5vJbBZ0m4X9P4ZjZLQV5fNFAS4h
 idWZvneE42C5hf3HSXgfQyrB/5gnZzK8dwO/7p7qjahDC35yywmKkvPIwdCk6/We0S/zlmewMd+
 Nrxw0H9QULs+vQ88Xog==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 phishscore=0 priorityscore=1501
 suspectscore=0 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270020

On Fri, Dec 18, 2026 at 10:04:17AM +0100, Konrad Dybcio wrote:
> On 12/17/26 8:45 PM, Dmitry Baryshkov wrote:
> > On SDM845 and SM8150 the SLPI picks the SMMU stream of a fastrpc session
> > from address bits 32-33, like the other DSPs, but unlike them it doesn't
> > strip those bits from the address it emits. The fastrpc driver maps the
> > session buffers below 4G and hands them to the DSP with the session ID
> > in bits 32 and up, so the SMMU looks them up at an address that has no
> > mapping, and every access from a translated SLPI session faults.
> > 
> > Give the domains of those streams an IOVA offset matching the bits the
> > SLPI leaves in place, and apply it whenever the page tables are used.
> > The DMA API keeps allocating ordinary IOVAs, while the mappings land at
> > the addresses the SLPI actually emits.
> > 
> > SC8180X uses the SM8150 SLPI streams but strips the bits, so it keeps
> > the plain SMMU-500 data.
> > 
> > Fixes: 81729330a70a ("arm64: dts: qcom: sm8150: Add fastrpc nodes")
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> 
> Sashiko has some easy-to-fix comments
> 
> [...]
> 
> > +static u64 qcom_smmu_iova_offset(struct qcom_smmu *qsmmu, struct device *dev)
> 
> qcom_smmu_slpi_iova_offset, or something like that, maybe?

ack

> 
> 
> > +{
> > +	struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(dev);
> > +	u16 sid;
> > +
> > +	if (!qsmmu->data->slpi_sid || !fwspec || !fwspec->num_ids)
> > +		return 0;
> > +
> > +	sid = FIELD_GET(ARM_SMMU_SMR_ID, fwspec->ids[0]);
> > +	if ((sid & ~0x3) != qsmmu->data->slpi_sid)
> > +		return 0;
> 
> This may kaboom if someone wants to boot without Gunyah, the firmware
> SID ends in 0.. one way to fix that would be:

But with SID ending in 0 the shifted address would be equal to the
passed address.

> 
> if (sid > slpi_sid) && (sid & ~0x3 == slpi_sid)
> 
> but that reads like quite some spaghetti..
> 
> Konrad

-- 
With best wishes
Dmitry
