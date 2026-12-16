Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420303;
	b=txTUIwFyVDQ0PPGDGJfSfZreDnnFWDptBHo+elPRv9NkbgmWz7L0z8Y4hhvMmZtk9AmT
	 OCQ3R6kf81EBK7ZIg0Q8Nx7H8DIaXRn6QAUT5kY2RYklvs6lz5d4sibefmvJifHuZ14AW
	 VR/RRWG5TKu51PgSwo1y3DANAPDSEtlstHKhp182t234cc8AMtkGPdKewHG4wFr3R+H+g
	 YmSQg9cZvROBWmlUPdmPhiGKEYAvfdKiyOFoufzmOCzFdCrviUhxgt/CtVoDcGF/iOcwr
	 ZIPV2UqKHuRiN54PA2iOuNrHj+BhMJMX3ZirpDUqDFo/JfMsuoG9ZAfxmYBCNRqo3lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420303;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kVGUMxom/N9IxGhADeqve2D3qiOQthY/s6br+cqwGW0=;
	b=jfuM+/610uUI5YPkCAspqVvJXjgxquSm2cn/UBF7mWXPNCc2IUv3hQou+qJ09sUKwToP
	 nLa1LzpbwDlukkYvfi+llBIilhbgltrzosT0juTnaGfHxgDvlZ40+z+/cUrrDcwq7fZBU
	 M0N13S+7t4+IfMfZJ1Lg1y8j3DFvZ9OpzDq0aJisvT3JSIDl9gbIkVyNu9uK730MFf55c
	 kVxLAQJO6yu0OfAQ+PRnNOXmBZpC5Kmx20mRLYOmgCSDCbKnyzwpdfVSoa8xL7lMVmflH
	 +0DW+/PBrNs+EoS2cMlR7FrcACKgHoSZYqo+bF7MpYr4t5HYOJEHwtn6JKOA3kiBcPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="fR0RSi/R";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MeuWM3gs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3EAA606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3EAA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fR0RSi/R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MeuWM3gs
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGB01RH019702
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:25:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=kVGUMxom/N9IxGhADeqve2D3
	qiOQthY/s6br+cqwGW0=; b=fR0RSi/RUIB+omktOQkRUxNRU5Q8e81lBJsXt06J
	JuxRMXkhvSnl1q57A5+SWFNy3AS/KuP8+8rjePnvnwQEwP/dmI90qtcDQHcf6RXz
	775BEZq2wViSjEL7LtwnfV4k/PTVHI5uPjmKh4b1uaQHswfmrV/CfacRfviwAMAK
	wDH1KgQP2DatM7BFPm9UDzzRFgZAWebGy0rUHkoMTIyV7ESW4fCbmIDZQWRP1Apz
	rk+kph8PjnEsYgZdkcshqQYwaa8b6GF9Fio362C9MASmKkLzaNdMZaYBxBxu/5rc
	yeq/USdP1tP+jpZ8LnnZgZf5J/XkFgIGLJFWeKEbJOxqTA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsr3s1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:25:02 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55eaf4e4f92so3149011cf.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:25:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797420301; x=1798025101; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kVGUMxom/N9IxGhADeqve2D3qiOQthY/s6br+cqwGW0=;
        b=MeuWM3gsG7FM769D43W5kQpiKRhWRnjFpV7+3kMQ/k+HKY2+B7/Z+Mm8uSR+eebMYe
         9sxjVfoHYN4f3uNu+iZOQ9URZEWThO0DHnhwEyZ82usclto9xt96Aws3O1KE0IEBz11J
         SVKueMEkiHw0QPauyzE/G9Jn+8uJg3Qip7WnKipKk14k8zohBXOINaE0iezym+zzwLSL
         LjYrf7XjvNpQas/Q0rBtyzxyZ/AAh0bzHVyBlnhDUO8omi4BTb8CuQTzI8hRlbI3Wdt3
         fyR6Reg9jy/LSVhopL0cazGY55ecB1zyzv0CmGuBdiNSrOk406IfVpi3LY3fg9Yi6XZJ
         XFqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420301; x=1798025101;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kVGUMxom/N9IxGhADeqve2D3qiOQthY/s6br+cqwGW0=;
        b=b7iXPNoBSUnmZwltn/WGYWhzM5/Z6Wp9l+n1d5QqVIPDoFRiqUrgR6xXrxwZj8YN/D
         l0uUPTyhQ1yHpBQrMzdWKmqVo0GXg2iw2NxVX5knuAXWRW541EwKoWDUQuywPi6XDuUe
         KsiQQlW20sT48teObPNzCbmQZzlQ3iGs/4mHf28Rs9E6BcvMQPlH5J6d9vtqZdcAcKU3
         v3zKv53fqYLh8yL1uhplepjSdVL4PH4R/5JIA7Hxj0ah9gbHsgWm9oyWx/Yf0woO3CxD
         zqY4jdcGGTwewF4KiZlAe6l3v1oRQwiD3Ww6YwltT/eq2NZKBd4HL9spQE58LCqCUcw3
         FPgQ==
X-Forwarded-Encrypted: i=1; AL+hErHDn6xZffSW0Ft0dr2vWh8ylOvCOB8fPVqDt5izmKX5mguJSSVhb1Ma8qSpLM7jg1CqUJUmI3XgxCr5@vger.kernel.org
X-Gm-Message-State: AB4q+uGrV1XG/mJfZ0hSDLFH+e/r0tDNojdG5PYsY9O9u4wXOqVZefG8
	M5X5G71sFFvI1g5g2B4KVk9s6TKl/F1QUxCRfiRAkxV4G+yhoie0yJrNcaRdjc00blZqqPMqBud
	ZSeVoILApNdHvIometaz2lAAZlwdOQsfLY6vIFN64HWGiiTLL4L0h0G6hdrNiNwxK
X-Gm-Gg: AZFdTZfTv2GqEKmB95UB24zNN+sG9ZJzU7WUsbtCdA63ltRtCiHc+y4js93kHzx8i+T
	hvLBGcRkqFYTG49O2rU84H6uvRHqVgkErJC2H+Oxl4U2ZZBYjH8c64/bN/HE0weQSH6axOOiZRe
	0txo5j4gZAzay0Jc3hik3OwFfSrud2HsmVNlmP6N9QJke4/KsvTI/OIKY1mPxbJX7CjcaLa+HcP
	EDckrrauJ7vnj0IWdEYMZAAg4zyMLYNzmZS7Iv43Fs7aQoh0Yia/MDRysXFLj7xeHZmoXSrPe/z
	v5oM6rMBFZCDoTQ12GuJaHaom+hmYuqW5FNNVpeZp9N41K7HoimbEsahm1aTaYzOvUP0/2kWYAj
	+28D7TzusYDKtRXT6z8biXlY9IvzHl7WXtP4I/93zC7PLTPTtwN4Q4hECmYC4TgPauFV1txnyqf
	6ZCKQphDzcrl9xDYR6nthXevnde3sgjovvCcPISB+EmAM27VR7xHwJg7mc9bqxQ1oWxvQFniLc
X-Received: by 2002:a05:622a:17cb:b0:535:70b4:3f83 with SMTP id d75a77b69052e-5603dd1d417mr35828931cf.73.1797420300619;
        Wed, 16 Dec 2026 03:25:00 -0800 (PST)
X-Received: by 2002:a05:622a:17cb:b0:535:70b4:3f83 with SMTP id d75a77b69052e-5603dd1d417mr35828511cf.73.1797420299936;
        Wed, 16 Dec 2026 03:24:59 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9df374c7esm5795991fa.38.2026.12.16.03.24.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:24:58 -0800 (PST)
Date: Wed, 16 Dec 2026 13:24:55 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>, linux-arm-msm@vger.kernel.org,
        iommu@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 06/12] iommu: qcom_iommu: support non-TZ-managed instances
Message-ID: <zxkhd3uytuswubndlqs6racplzss42ri22schi43moeyhi5y74@mlgaoepn54sl>
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com>
 <20260809-msm8974-iommu-upstream-v1-6-87f5cd492560@oss.qualcomm.com>
 <08bc7c0c-4e15-4e76-8ed0-34dbee36a6ce@oss.qualcomm.com>
 <a2fy6smhao73nr4od6wo443622ym5exlj6qp4nb6wdfzgx7nkb@35a3nyftkhur>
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
In-Reply-To: <a2fy6smhao73nr4od6wo443622ym5exlj6qp4nb6wdfzgx7nkb@35a3nyftkhur>
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b22750e cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=WnQ_bxl267RmYzO9YWkA:9
 a=CjuIK1q_8ugA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: kvCQvvKzxCrcxatQ48OTPpD4KVM5jzeL
X-Proofpoint-ORIG-GUID: kvCQvvKzxCrcxatQ48OTPpD4KVM5jzeL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX9pbusEpdwrbj
 UgL8O6xIdQfijLJ+bfbAtXaFNUkxIcdEQH/VKzJ/qy+S/xnC1CmWG42IVDxVph6voY+EiSwLw1l
 pMBsk5xtx1nwQ0wNxiWfUGffHQabguH6pIADD/Y4R9JhYjN0sFGM4mWhkEdeb3K576NA2aqG0+4
 wCPI5dPoQ8aPmkaXRMU3Zm0HLY2Aa4+57niryCFXWIYWbCQAmuDQGEv6zZ3lJzb5kDArA17B+m5
 /ZFiMvBkFCiz2dryr5/BpMUDOG4n9klGX2kmJKUcBxY3Bs0iffBD4Pbhm5swAGLLxp6Uyrz9DXo
 WjPoEXwnLVvm7QOMdKE0UrogVfa4+cePviAMVOMAlLtg2GHX42aoIPPGHVBQ0vdZkDVunaublxi
 PEzn5g0xSUiWzEDUdHr03HecPV6LZYLPcSQACfc83zJIViimzhc3kHALO1nw9hU4S5fd3xmUO7i
 Q+3d1vUKsC6xv/oZNGA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX47RBQpITg1rp
 6okkChDz9VK93f/ZP8LzfApGcbnR/vhLOjGo4E7tS8VMUXuZyZFDi0SrKA0rAWpu2VjZHxrpnq6
 V0jWj6TeCaublg0FQrKj4YTHtg4nkxE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045

On Tue, Sep 08, 2026 at 04:27:52PM +0300, Dmitry Baryshkov wrote:
> On Mon, Aug 17, 2026 at 01:40:43PM +0200, Konrad Dybcio wrote:
> > On 8/9/26 10:15 PM, Dmitry Baryshkov wrote:
> > > The GPU on MSM8974 has never been usable upstream because its IOMMU
> > > cannot be driven: unlike the MSM8916-style instances this driver
> > > supports, where the secure world owns the SMMU global register space
> > > and the OS programs just the context banks after a restore_sec_cfg SCM
> > > call, the MSM8974 GPU IOMMU is not managed by TZ at all. Nobody sets
> > > up its stream mapping, so attaching a domain leaves every transaction
> > > unmatched and the GPU faults on its first memory access. Verified on
> > > the APQ8074 dragonboard: restore_sec_cfg is only accepted for the
> > > secured instances, while the GPU instance exposes its ID registers to
> > > the OS (IDR0 0x78034404 / IDR1 0x10000003).
> > > 
> > > Add a non-secure programming mode, derived from the downstream
> > > msm_iommu-v1.c driver. When qcom,iommu-secure-id is absent, reset and
> > > program the global space at runtime resume instead of calling into TZ:
> > > clear sACR/sCR2 and the global fault state, invalidate the TLB and all
> > > SMRs, install the per-instance stream mapping (SMR/S2CR/CBAR, with the
> > > downstream MEMATTR/NSCFG/VMID/IRPTNDX values) and enable the SMMU with
> > > fault reporting enabled and stalling disabled (sCR0.STALLD, matching
> > > the downstream terminate model). The stream ID map is per-instance
> > > configuration data since it is not discoverable from the hardware; the
> > > SMR index allocation keeps ASID == context bank index, which this
> > > hardware requires (downstream msm-3.10 commit 4d92ea10aac3 ("iommu:
> > > msm: Use CB index as ASID")). Also set CB_ACTLR to redirect cacheable
> > > requests to the L2 slave port, as the downstream driver does for every
> > > context on this IP generation - on MSM8916 TZ owns CB_ACTLR, so the
> > > driver never needed to touch it before.
> > 
> > At this point, would it make more sense to retrofit this atop
> > arm-smmu-qcom.c given all of the differences vs 8916?
> 
> I'll take a look.

I gave it a try. The GPU SMMU works with the arm-smmu driver. The only
concern is the VFE IOMMU, which can be either OS-managed or TZ-managed
depending on the firmware. But, I guess, if we ever get to that point,
we can let the board select the "hardware" compat string.

-- 
With best wishes
Dmitry
