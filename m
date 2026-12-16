Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797420502;
	b=zmEuz/m41fTuqgJzOUwaeW5yP/zM/mPWD+Oi4F3or0GKhXnkrJjn3ye9K+JSvMiXy0JL
	 yn6Y5Vpshqj5q8JyW561bZa+qE0AdUD7YZOC3ukcCMeb9g+MynvBI/C/tyqdjWzylQEs/
	 N0UiB8n8EdTa9aiWQbddDdFL09Ylyy1Ku+BvYBrym6ORcFPenOly70w/VLjBr26vGcIRl
	 IXk9Ogp9gsv9qdHvd8hr61VQAuEmD6NmPpPLoAdxYb/kpwsqz+lGRwmOS8lQwVOavkuHI
	 WHGl7hjdTj40oSLuR42E2Bw++3wma+fOfg1X08/YkwQK7egSCLULkp5+Oc+RDTCv2sg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420502;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zUwYZNxvGPXe26r/iGW6gP7bYoCBQAzNSLJKSp2Mrgo=;
	b=Usv9I+LdQmzDMQp+zP8yNTsXeBYOd3oONWTAKN2qc85XribS0Zy1nz4uniZxzoAO5FNi
	 s5fBEZcWVy86tOG60xdlTybqxDslm2Z/38aMDkikoYhNFchaajUJr1Ur2buTaM/H012SK
	 y7EgXj5g2ji6RxY6Y3SHwx+s9SFKN6jDbh6YHWmnsaMO8ZjxGgxhyh4zyY9g5Z93BQRmH
	 L79E6uK9np93BQp9R7CoyG3NWw1MGC5ytEtIFe7JU+fZIUFrg/6wmGXc2SbsFuQqjRaVz
	 NSaHboX0X765MDqsr8cAV1ytYan2gd4hdiWBPBuOZH89ycI6MkLG+YH3u3Zomyi2KHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DWFRtfmx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WYaxC8Qk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 059E1606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 059E1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DWFRtfmx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WYaxC8Qk
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG9XQ0l2646407
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:28:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zUwYZNxvGPXe26r/iGW6gP7b
	YoCBQAzNSLJKSp2Mrgo=; b=DWFRtfmxwznkdseic+3OCy9puvNFaX4WhtcBOgHC
	TxEigF2Ca/IC88HDt09uGRGFUr68LTGeY98Cnlx6mU1f8YAJMAWbvJPK8GttPNRI
	7McM4hAaHCI+HM9Z1q1umL/XBXXE4jwl7tPM2lCJ6y7c8rHJG65HlAUZJvuNO0iS
	23yyLC2JNrerxdG28lQ0x2L4srrzV4Aoq57YTio/GlOD7Efnn5bVd33RE3K5JRPW
	0Xya0EObs6ayG7UCcRI4dCqR7waKC154FD4XedDsdRGedQKDWVIf0Qa79fDdcAMs
	ihLALpYzjxu9YoYkVzdGQTOirYPgw0Je0qalF2QnyDOS1Q==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46gmd7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:28:21 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b5e3b5daffso2069649b3a.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:28:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797420500; cv=none;
        d=google.com; s=arc-20260327;
        b=asXzS9vEeS9bPQsQp59ThGETHtay65W6PujdMdGsb8Fu2Or6w2gtAfcwslUGp3LRtw
         GoUjIgLIj/EwHgKEIFi1TckHhT9VkaW4zqJ245jidh7dmX+/uqHBlyEca9RG6mVywHT/
         A64njhC6h/SMkm3+bNWu+rEPqevshbpnAHP3I153rH4J044+FcHQ4iJus3VNG/Kh6I1d
         +8jy+brCdH63i1U/IOJ3/DRSem4SCuI0LFq08f1wcDMbYPZqTs1Ac6beVl6mTf5kTdJC
         DF4RlwTo0Mjx9ZcB02IisuL5OiTBz4xmPWHGa3YCdfTawjmKkuEhogXw2jJLUWiannpa
         J1CA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zUwYZNxvGPXe26r/iGW6gP7bYoCBQAzNSLJKSp2Mrgo=;
        fh=YouInzoVrs8AyNpE+LhngVG5Ll0MLYaHmHstWMaT0KI=;
        b=o29qaOLOwP90sWdPOWvN8VGTaKyxUh8fwrh1aFrSzvFm/uP+CylOMHWrD5W3+23JZp
         LoZuEHq4abFakKKn1O7GezvVk0PZv1zIVQea0ry7LdhqyH7Rt/lom9CfCjO20xBa/D9l
         lcUgIhu9ovIZdErOr9mu1tp645/rTCQuMHAt8VK36pYq4oDAmoLdEn6tDv7QOExz4IEH
         teiecshuW5ZfMOQoXkHdHzLZcz1Le4vd7V7kXyPk7Vfy7o3tpdOYIlOv+2DXYhbXVOna
         QBnFI7X3s62CrdXD5qwc8vy6J1WYAqQBH4ca1351+txoPrGmf6njVF4oXMRBaI9XRV2Z
         3vVQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797420500; x=1798025300; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zUwYZNxvGPXe26r/iGW6gP7bYoCBQAzNSLJKSp2Mrgo=;
        b=WYaxC8Qkn6L8Pho7yBArcOVfyyPXqDeqNqY2rPjC9rHSZ/gy2p/PMLgafqEiG2oLXZ
         ENp8P6xy/zDuDYIN3IQMxFIU0LYgRnqeg0u6PJd0fKaeCqNBlzfhOCDzMeDJZj6yubup
         MA2qLV90ASWDsrzc9hGbLsbt9tcnJIV7AFgGlh5P3mvaOqdRWtQ5thTPuwqonm/9S5Iy
         CcwXBzVj3ORWeJjmdOsTKI0EC4LpMTTdXX/Lt+de+IRHbMM8ptCqeYK22kTBFC5pt+0c
         JUn0N5Ns1i6KfGJxQaNv1+IzWKDQ5K05wVZCGyJ5AXoFad4fEXvwmSfCDBsYbvvkuFIJ
         JysQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420500; x=1798025300;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zUwYZNxvGPXe26r/iGW6gP7bYoCBQAzNSLJKSp2Mrgo=;
        b=kHtstqJD2md2t1EVMnQdUvZzcFcPeDAEbgSJWiLr+fbPChA48zo9+HED4+oFQoLxyW
         ggg7XvX6r/sOr8E0UVpa7R5vr+tN+GZu2Bp2y5Z5XAjAAYtGgdK9S2Lqo3bwzU8lDbaI
         Q+p6AhHuPezJ+WQ25TX11akoLbUzV0QQpW0mCK8zUymvwZ7MVAQ+6ctq7BEFrshRKZbg
         VwW9B2TxIppaBPcPMoE7UPndBR6kxmxUK+ltznamKFgRGgczwkpq4krYPWS35P13SIX5
         w8rV16WvDhYVL8Z3CIW5LHKJH17v3bS53Hl6wZgvM/F+UrrMQjas1TBAcSsq9LUVS7bY
         f5Jg==
X-Forwarded-Encrypted: i=1; AL+hErFU5i+s3QLXdim/sKrbhOp51En7t9V+AQkWkckKsHPQbIIkUWXnBSMSFVzoAh0IW5q2NWMOGnu+pwTT@vger.kernel.org
X-Gm-Message-State: AB4q+uEdPuuFwp5mIUDKxlCeJF37ZDjOXBGlEg7vihScKqnMyV4aPKPE
	OKMubaY77lLRsgZwLOtkUfr/4U6+gOEmJbNsK67crNAfK/ZpMuJpOcrHJd36/Z+ScYX0kThaq48
	fr6WsTfmLfom1QGYDzMLqodqCkUXaxXfVKpTn5fvtxpHeSOqRdllAN3mqQnqe8OZcsMgbXceqmr
	EumU1CiLWYDaZzVJq89IapvTWKjGiFlzmPdVdgL0A=
X-Gm-Gg: AZFdTZensfFmLoIf/l0jJxQOWPE1/1Heay59rZ/DobUnKL7zhBt3/KM1T0DfUo32l1H
	lkYgTc+33v5YtRAjl0ixZqTzC1/sUio4t3wmPrBoAxfKytRGiRCTJ9g2bsPfBYrJk4tmW9LDIvb
	RPoTlHzL/2/jHGcCxc23FrRB8hzIP21SNGb4/df7GKwpPk9bYpkogQqZo+q4N8CylSanpidaiTk
	rsVtS7ycg==
X-Received: by 2002:a17:902:f545:b0:2e9:cb4:b345 with SMTP id d9443c01a7336-2f5212bd83bmr24269955ad.55.1797420500023;
        Wed, 16 Dec 2026 03:28:20 -0800 (PST)
X-Received: by 2002:a17:902:f545:b0:2e9:cb4:b345 with SMTP id
 d9443c01a7336-2f5212bd83bmr24269425ad.55.1797420499440; Wed, 16 Dec 2026
 03:28:19 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com>
 <20260809-msm8974-iommu-upstream-v1-6-87f5cd492560@oss.qualcomm.com>
 <08bc7c0c-4e15-4e76-8ed0-34dbee36a6ce@oss.qualcomm.com> <a2fy6smhao73nr4od6wo443622ym5exlj6qp4nb6wdfzgx7nkb@35a3nyftkhur>
 <zxkhd3uytuswubndlqs6racplzss42ri22schi43moeyhi5y74@mlgaoepn54sl> <38d22867-839e-4f51-969b-9a208d0dcc63@oss.qualcomm.com>
In-Reply-To: <38d22867-839e-4f51-969b-9a208d0dcc63@oss.qualcomm.com>
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:28:07 +0200
X-Gm-Features: Aa3M54ogYn3a35TRI-vE6F6Zsw7pjWwlj0g6YR82fJqWYnirTXD5IdzKk21lv6A
Message-ID: <CAO9ioeV9V1h=Lb0=C+5aHa2w8ZzuLvX8z66Qjg=-aJxS2N6qRQ@mail.gmail.com>
Subject: Re: [PATCH 06/12] iommu: qcom_iommu: support non-TZ-managed instances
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
Content-Type: text/plain; charset="UTF-8"
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b2275d5 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8 a=0zv2oiG6yNYiaeWpi80A:9
 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: 3BzcOrZ39zEAFPGkvvRP_0OiTsHg5kI6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfXz/PDtuJje2CC
 HhxHHkqfATMaJtOqMiAt4Flu99mZ+2D/uNlcIZ7D5vhxVSZvq+636r6WvW+rT44mqVm8Em+idlG
 d94IkVQN20DtCWJEv25VPfein5fNZkk=
X-Proofpoint-ORIG-GUID: 3BzcOrZ39zEAFPGkvvRP_0OiTsHg5kI6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfXxveqxiBNeqBe
 bgslD5hxijMhG13wzY1Wbn+Lm1IYPLQ8uKm7iLfwjqf1gWmQRg1S9Sc6lf80yIgtHVOZ37AclaV
 EkfHSiwP+7ImLlS//x1Hkb7mifbwwfosNx7MelqASVlMKGueMrms5GtpGrjzZoxboeA9q2qi650
 7PPGGKI5tObIr6qV6s6p3lucA+WlvgepDA1idKbWU4JVTOOYD5h0mHBF5y3nknpGZk/qGIuAlDP
 mLzW6Ura0AcP55kVFsZiw1VxCi3PH0zdq8LKYySxN2ll7utSR67MrYt8QpP4vlxD4aXQxhn6Mqh
 gGgjsZN2PIYiFIg/Z22kimGCWMUpm4hnV4Wnze5f8AIKB3tCGdZDMPTyeLBEtdqBtP4iBciQJfS
 ZCy5FiYqEA4ZVLtmRORX0TxHXtOZ1OBar3SWDlEsHyStgACSZm3fhUp4ns0PnP0BzFDO/EBufoE
 tQEymOb++RfR2kY3UrA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160045

On Wed, 16 Dec 2026 at 13:26, Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 12/16/26 12:24 PM, Dmitry Baryshkov wrote:
> > On Tue, Sep 08, 2026 at 04:27:52PM +0300, Dmitry Baryshkov wrote:
> >> On Mon, Aug 17, 2026 at 01:40:43PM +0200, Konrad Dybcio wrote:
> >>> On 8/9/26 10:15 PM, Dmitry Baryshkov wrote:
> >>>> The GPU on MSM8974 has never been usable upstream because its IOMMU
> >>>> cannot be driven: unlike the MSM8916-style instances this driver
> >>>> supports, where the secure world owns the SMMU global register space
> >>>> and the OS programs just the context banks after a restore_sec_cfg SCM
> >>>> call, the MSM8974 GPU IOMMU is not managed by TZ at all. Nobody sets
> >>>> up its stream mapping, so attaching a domain leaves every transaction
> >>>> unmatched and the GPU faults on its first memory access. Verified on
> >>>> the APQ8074 dragonboard: restore_sec_cfg is only accepted for the
> >>>> secured instances, while the GPU instance exposes its ID registers to
> >>>> the OS (IDR0 0x78034404 / IDR1 0x10000003).
> >>>>
> >>>> Add a non-secure programming mode, derived from the downstream
> >>>> msm_iommu-v1.c driver. When qcom,iommu-secure-id is absent, reset and
> >>>> program the global space at runtime resume instead of calling into TZ:
> >>>> clear sACR/sCR2 and the global fault state, invalidate the TLB and all
> >>>> SMRs, install the per-instance stream mapping (SMR/S2CR/CBAR, with the
> >>>> downstream MEMATTR/NSCFG/VMID/IRPTNDX values) and enable the SMMU with
> >>>> fault reporting enabled and stalling disabled (sCR0.STALLD, matching
> >>>> the downstream terminate model). The stream ID map is per-instance
> >>>> configuration data since it is not discoverable from the hardware; the
> >>>> SMR index allocation keeps ASID == context bank index, which this
> >>>> hardware requires (downstream msm-3.10 commit 4d92ea10aac3 ("iommu:
> >>>> msm: Use CB index as ASID")). Also set CB_ACTLR to redirect cacheable
> >>>> requests to the L2 slave port, as the downstream driver does for every
> >>>> context on this IP generation - on MSM8916 TZ owns CB_ACTLR, so the
> >>>> driver never needed to touch it before.
> >>>
> >>> At this point, would it make more sense to retrofit this atop
> >>> arm-smmu-qcom.c given all of the differences vs 8916?
> >>
> >> I'll take a look.
> >
> > I gave it a try. The GPU SMMU works with the arm-smmu driver. The only
> > concern is the VFE IOMMU, which can be either OS-managed or TZ-managed
> > depending on the firmware. But, I guess, if we ever get to that point,
> > we can let the board select the "hardware" compat string.
>
> Can you share some more details on the "either" point? Does that
> depends on the SoC? Or maybe on revision?


+               if (qcom_scm_get_feat_version(QCOM_SCM_FEAT_SEC_CAMERA,
+                                             &version))
+                       version = 0;
+
+               /* Old TZ does not manage this instance despite the sec-id */
+               if (version < QCOM_IOMMU_SEC_CAMERA_MIN_VER)
+                       qcom_iommu->non_secure = true;


-- 
With best wishes
Dmitry
