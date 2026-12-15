Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335890;
	b=qYyjRl/zVa4HCH4ixmNYmQD5NdOaUGKM8VyVT+UK3tZvE0fWqPrKm8gfkINskiGnA/w2
	 eHm9kcTGPMgCv5kEkuz2joCOh9CptCD7UJUJYtTfti4WNUOzjUEcyyVy6hrUatybkUO/H
	 NU87vh1LVArfv7MF2vwj3P7Z50TXP3DNQqt9cvxVk5qgw2itAbzIHI49ngyOlFoWtcuUN
	 eGcGjGSPKHbMUk5wPZLLLmtuYT5JyQGH/YSR/6HlaCU4wu8GaDqVKHeomasV2WeKdCNMI
	 /ERWQ9e9Le5FqqcIhUjm0deTgKRsd13DAxARWBtyoybA3Uu+qeTlkbHl+P1kt/2eOcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335890;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zxMQPxaLN3xRtrROAQdusBD375YsMEoV/6Osbmcvbg0=;
	b=0IkCioOiHdxS1MqXxnsJZGxKuSG/lqReyouFt9DndG2azJbD71VPXSUfmHUdfFHXdUwY
	 ZU1ILquTRAG4zKNx93lb1UtvtHTztbl0/+LB7UxchZM2I6ayN84+OOOcuoc0iu6E8qlOL
	 8NgLo6KD6/hyboOFOiO3kppEM0+ZoTckqByqTUrpUhC+YkocOjE83tjBIM1m3TS5lCuqF
	 JZVKSFj2FwEfYSLa1VKa5KqUUlv7Xauah+8kLejiwBXvCysmKX67rHjBsMeVV8oVoLBdl
	 yVbjq56e837LYlALnWYfdiLz6/uKs0WDVeamlxv76zaJimmvt6SJITfqZNq05LtVwkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZuzikiOW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NFXLqr2y;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BBEC606A338
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BBEC606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZuzikiOW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NFXLqr2y
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7cnDQ3917518
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:58:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zxMQPxaLN3xRtrROAQdusBD3
	75YsMEoV/6Osbmcvbg0=; b=ZuzikiOWEBNNg4gZsWbyDDJ7La9lPljnbye9/S1p
	W1of3V5tgo3ZBn+fE3YRe+FKCc+XcspG6hXlXoqks2hSqrOzalwa8MIVHyYUXsi2
	HJZK/5w77f5HEkZqlYTilC8Ukw4TnrlSKBzADOVmUGyueC/DM7+gnmQTXe0fjYwy
	eBJUpSCAXr16Efww9zE4tl34tEF16o+Uo1eMDyn7SK/IdWzptkCq7wssw6Q373xI
	IiN1UMSJzCErgF1sCqg/ySeewIFbFaboEH9Mu+EAgRogLkOzA3iWOsEieE8UDfI9
	dtYQCTPEXhGl49x1Ydef7kOi1iR8mJnGSTVJLD+OWIhgwA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgs6y9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:58:08 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55e8d663d7aso12551041cf.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 03:58:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797335888; x=1797940688; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zxMQPxaLN3xRtrROAQdusBD375YsMEoV/6Osbmcvbg0=;
        b=NFXLqr2yqakBh9DsdHSePi2V7IRHoOdDUg3+mLN/vpCqzaGRXVttaW68uy4154kGFw
         BH8tJqF42SPcSuprMzfmPv3sl7wMZq0KUnCkcTm6us9KEcupuyJhtz3v+uvjR4FAoZca
         Jk/odq1bxjUi5jr7tr2j0uaJ18lUQXzqG0GcqfSORUM5TrbI+gQnpkUZs9nXvamUtEWz
         E8MGiB1zmLeHChmhMl1n00zfYGRJYJzL/bB5FxKUkVBtI3zPFaUcH+ZI49STqjzqvZNe
         ZN8MtWOvXRqDSopGJJua86r/YfYpDFRkExtsLnQiLVlLYY0DWsBtOR+Cj5no7H0zMuKc
         SrYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335888; x=1797940688;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zxMQPxaLN3xRtrROAQdusBD375YsMEoV/6Osbmcvbg0=;
        b=ZUpb3DENTWeefl4u15FalIetyLL0kjg2Mgq9xzwMHwspvKemFho3/AgSSNTBDE2n1o
         1KpYdxUOIZxMYYIcIG2ZZQPRSYcX4NLuSl/kAVckgMCe60zo7MRjq8ntcoDgXi4rp02u
         R1xheIA5E6xErcLNH2rsON9qGe/3skbgqq9Lm4Qm6jG9NRm7qFdmONkQM986R3pZwIVk
         dygM0Bw9uMY4Lx1Vsdzm4cXEwv24LCDpmPzqXDzzOKFLAEG2xGfQjRtPLo4RhngtPgmY
         p9HzsBySkobpj/vo+AqXis27/0y2D0I2s4t12q6NCvRnGlNgU3rN/KJvOKahkiHalZsu
         +Jcw==
X-Forwarded-Encrypted: i=1; AL+hErGi7wUfMp4Sc4jIzfKDTaeBdZ+zpD8v6po4wrWIb1o1U4YFN9hapxOijrSjtJ1XCNzWy98EcXE74XaV@vger.kernel.org
X-Gm-Message-State: AB4q+uES3M47purUp0/SLCh3X9fIWGozrtm9p3DjiOztmbqmaM+fwmNW
	HUkuQ0NgSxsOGEJj66ofyBIjrnFrtkX60JNuCcqa30KrM4CIU1zRtsFxta65umPmPt7bk5H6M08
	LLyFdtcBr8lbxpbWzzE4QzSke1QNMHmfwY813t51APlKaq5YKsGA2tp1b1kg6xEZx
X-Gm-Gg: AZFdTZcIAsLux6BWfirTqtXvk2+CwSqPWHjnTmE4Lh1URX3m+51TKkNG+MhMMDNDrQa
	n35gI13yW+eyCuoqoiEbivc190aCGnKTvw6BSsTT25+PpvrZxnW8EKao2OGJWbXoyjYgPqLDoF6
	9W9G1pKYHj1DbcerV0bBB+EbxjYLUGHjjQPxL5xGddTN26RBZRDrErl9tubSil3zAlyFbjPafom
	bpxlDU6jrvU5Jr+hbWxSOriE5ii8J9Z0MJftsmq9lnKLXyPf62aObdIfHOCSLe7b0DcDbiosIVi
	rqExkpuqjwS44a3Kg+QLIT6qJlQIiRJWWXpsmPmAhsGdbcJrqaSpH5a3iOT7OFMB7Ua5tfrPuu4
	QKDuXFBfK70/oa0ynECHBEzqKGVTy+t5puVAu2jFUO+1dsXol733TxE6Jg4SUfxD1CGCmuRq4OQ
	==
X-Received: by 2002:a05:622a:c86:b0:530:ea8c:1b6b with SMTP id d75a77b69052e-55eab4d1f0amr159503661cf.3.1797335887670;
        Tue, 15 Dec 2026 03:58:07 -0800 (PST)
X-Received: by 2002:a05:622a:c86:b0:530:ea8c:1b6b with SMTP id d75a77b69052e-55eab4d1f0amr159503061cf.3.1797335887092;
        Tue, 15 Dec 2026 03:58:07 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fe0esm3295644f8f.2.2026.12.15.03.58.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:58:06 -0800 (PST)
Date: Tue, 15 Dec 2026 13:58:03 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: muzafferkadir@mainlining.org
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Krishna Manikandan <quic_mkrishn@quicinc.com>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>,
        David Heidelberg <david@ixit.cz>, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-remoteproc@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v9 8/8] arm64: dts: qcom: generalmobile-shamrock: new
 device
Message-ID: <sl5vcu5qbw5h3vouacwvi7fdcx4eeuz32h63zrmahppyetqokz@6z3htns6eu4a>
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
 <20261201-msm8952-initial-support-v9-8-06eea7c97f69@mainlining.org>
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
In-Reply-To: <20261201-msm8952-initial-support-v9-8-06eea7c97f69@mainlining.org>
X-Proofpoint-GUID: 6ozsqTge3mPxQVABGlRh_JP2B5iNjuYl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfXziVp327Oq6RO
 UmC5X1n1IX9tntbo87GgViS3Pm4Fh2VLQ9Yo7TkYz7QppoYw0i2nmQvtPr82vk0NNQEKOBLTDtF
 o+NvJ+l2mGLd3+RfF1rmtWQw47jO0sY=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b212b50 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=NCdQflJRAAAA:20 a=OuZLqq7tAAAA:8 a=EUspDBNiAAAA:8 a=gPgdecO3v_1KJYKv7AYA:9
 a=CjuIK1q_8ugA:10 a=uxP6HrT_eTzRwkO_Te1X:22 a=AKGiAy9iJ-JzxKVHQNES:22
 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX2rLjttwGDU9q
 RXmxmOb/fjuZGgYBIZ9oT7yxMNNNuh9qhE+pBIYGgvnUcaCK5VcUrInsu6P5R3xhruyqI7Clyal
 nRd0l4VKjI+ZAYuqh2LN/q58b0MbDtNtJ4nJcYG+lBmW/6vZkl1yzCh1SatHo688DB44aSTBB4t
 wzy9cO0luKPIx+vQgkwS0ysQFfxZGQdyirfLbTS1YzQAVuYJRBwn+wTcnSc87DZKulWL8a/XczR
 ziV9lY9fdL/KLoZeI+PWIox761WtG4t5CgRqJkbfo/og2VCGNcTCodj8OfAHyEWdwGLf4PK1DJL
 exX1zeFO16/9HiQefGXHYFb/3Q+ZPytTwFC1eDCsgqnA3DUaLU3bP/DUtZbe5Qu4PxvZlCyZiRL
 FgBqcN2FepuCeOLHAOui218MTOy5hfpmtNFw0kKbS1ddh5oI1UlD8iwCGzgzCAJOWtKueISkd5v
 T5ukp1PmLbkO7Yq2p/A==
X-Proofpoint-ORIG-GUID: 6ozsqTge3mPxQVABGlRh_JP2B5iNjuYl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150047

On 26-12-01 22:43:50, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add General Mobile Shamrock (GM 5 Plus). Shamrock is designed
> similar to L9300. Downstream reference is [1].
> 
> [1] https://github.com/Asderdd/android_kernel_generalmobile_shamrock/blob/cm-14.1/arch/arm/boot/dts/qcom/msm8952-l9300.dtsi
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>

I'd change the Subject line to something like:

arm64: dts: qcom: msm8952: Add General Mobile Shamrock
