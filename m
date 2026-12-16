Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414572;
	b=eoQChNVgUPYhmlSTqj8KKA42vx9/fVv3F3BVGfIUR51tKQnNhazVWqCGO5FRJR1dfCW5
	 0fW4MW5HduQNlLHVjgW279PDnGgxsi7FOWGIpjjofJSB5wdgv/s/PCQFo+716IFSmfVDe
	 mcQZuQnzGsZnGZDMxWt9hN39dcCKtxBy+7d7uz5Kn8+Vqsdba7iFndFl3QIU3EHWR/+ie
	 Py1qdv/hP1ts3a1S9+H/OK8m7BF12ZPxGND9YtJ5lcTHFhfHedWVpqzqM6g4JAlaMG2R8
	 HQhLv3JmS9CeMzpJiJBF8UPxODSS3LfqWv18jPR+zuYF4CxKJeqx4s4Da6o9smGfPjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414572;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RxnWIjyx65599chmxDNC4IjX0fK2KKxZVNX4DVdHqN0=;
	b=h/46YY94lK6HqVxF0Bc0OF4/LV6l1zOLbEeMxVFHlAGAVErXGGuVcNzp4u+fQNiHc3SP
	 Mq4x9wXnz6HL+/k+v0Wg/MWLaa2wpFmDuiwuy/XU+sCfJJVB7Evqmo4SrWqS3tmc1NoA9
	 az2aSjewnOriSspmZByfNeRW5ajshDxS7tGP+zc1yAyCqhUNyuyYhqQo/tMW5/if7UWr4
	 wf/oPsj2XfUuHtOGyEH6grLCURerM0sok5801JjuDGgg1y4aTwHZ5G0Il53iX24U7BBzo
	 bdO7480fjwHTgRbqqcnFiPuIN9nIbyjnohyX1q3OaaxBrjxB35LHNqTlPeqQ9vkMfRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TReiu6zx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UcfGE8VP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A10A2606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:49:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A10A2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TReiu6zx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UcfGE8VP
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG9XGGx2646084
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:49:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RxnWIjyx65599chmxDNC4IjX0fK2KKxZVNX4DVdHqN0=; b=TReiu6zxbwu3HANm
	uJe3gnyIowJiotRUsGpzzCHAq86S0paAe8V1lEvVAEfUTCQ5m3IdYHktfH4TSBps
	KYB/kgmO5ofcMFybLgdHdXIpApNoNd3TtzXGH45wiAbcBm1rrkrfD5ZLPA95fOvN
	kxLWPAChPPuJFBesWlxE7W6yugwT+Cc6s4cx1qdTBsOefQRPtmxY6thg3GGjBNLT
	3BQ/Bw3xW5p2b77dk3cksccLB3IERFoICO1me0y7sH0DieSIlV5tYc9EoCekpdWc
	v2410YtAJ3PR47JxHgecfK/DPXXLreSnKEB7Y3+KBB4WMCON150HV3qfu0vqavHr
	JIcyuA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46g3er-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:49:30 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55eafd730b4so3237961cf.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:49:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797414570; x=1798019370; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RxnWIjyx65599chmxDNC4IjX0fK2KKxZVNX4DVdHqN0=;
        b=UcfGE8VP3s+Bt5TSKcQ6H9wnqOIgLTNc/DHk9RncfvCqg7agY0D7iOIoYVzcTnjJ5i
         vhtocN94bu9k0yoMHX4Jy5tHmfspG6/wx6kU8Mjq0BvcnhSuZmIQxL6a6XmapMs0QRMP
         eQABX8Br4DSuysAjRX4ykOj3D72DzxbJmpf4wjWof+0ZU4I2j9kV7+yWX3bDpig4ELJy
         Bo4GUeu6mDDeFet4a2xsXO3bOSN5cYDyN/m1EhiTfA/cj103LazAxeSrG4PEiv5xagNj
         JoAORktVlfKZcA64SFkGqBiygqxSa9BOCDYujq3EySrgevyC4K013oArErwohhsz4pIB
         PPyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414570; x=1798019370;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RxnWIjyx65599chmxDNC4IjX0fK2KKxZVNX4DVdHqN0=;
        b=NGvA+qNygVRAxm/VV60sRyFBAEOIjMGlPu/1XvoRUOJEtUN0ZZUDQaS8c5yMItBVLl
         zIFd+leoY5cQtihqVC2plWEG8mo7y9l9stmNrso9mo5pIV8TbBDgolsrm6mwIsAifOSE
         KA6B1gnxCRcLpCc3zUhvrdJfojT3I0TssH0spycCTvfM+BDri+I0x8A/HO0rgsugiYJZ
         ISEq6Co5VtUMoLLi2t3fYID1AA0e6LsRB8XkVkHt5PXQK4BrGcY6EGhjbnPJ8ElT4mfQ
         UQSjjpD3WP+6/Shr4jgIjyXTeVVK6usVaOk9qIG/EqEJ1jI5asLS0kPsM9aVpFrxvNvy
         Q8pw==
X-Forwarded-Encrypted: i=1; AL+hErEr1epJq2Bb4s/IC8vjEHMEQuRMwkx4cCnHe5jiXchRCxmMx8/BvZ4JD4UkPqp+AWg3WRl4mwC0GGuO@vger.kernel.org
X-Gm-Message-State: AB4q+uGMXyEQWHvvLA02/979XgZVq1wmj06b2b+PGv4YK7MKtyYBRLxq
	hJN72wAidTAnwkOkuKdfpQB9uf+M1lXvl2Ut0SsnWHaFaUPU1ljl4SN6aKnhXH8nAo9WchyGR7Y
	Zv4y1FpXmNEik8jEZ1XbSXC9fpN2+d2r1wEGCU7EjAiJdJVzbj7PNrhtCN5NA4L4F
X-Gm-Gg: AZFdTZeE1+046thyUuJ7ZFRBAKMaGqsY48iCjOE6AWX7s9mABALKUxFjkfQu2fKBVox
	5MEP+ipGbiMN1H/L+DHFSmFcUtn3PByltyWXtcg+8rfxKexHVfWGSr3VAY+mHMLFMo9c2BGU2F5
	ERPegjkdJzvOkFTmt3llem5mioOLQOdf5UAY4z/cCeCUXyHAcZ1mrs4cOjvVGDHaYjlvlkP28Jp
	V3wfcyVYtt0cLuoDdeJfvLK+WnmBSImpOOsFpGK5gIvLbUfnmmjNdJK4NakjwMFKyhFAKZtUDLd
	LDUIID3kngM6ABI/SJzONwRbf2E+Fi9zO4+JoYkMAbe48Y5mypsiUdl92LoxxdV/JJ3QP1islPf
	RSBIll0Xib3g5xt7UA/4A5veOJmTI6mzz1hBcN2baTn09MznQWyCOeIyWFdQYvAhHOgUXRgvKkB
	TyaaiYlw==
X-Received: by 2002:a05:622a:5c1a:b0:560:370d:1426 with SMTP id d75a77b69052e-5603dd99193mr53548741cf.3.1797414569958;
        Wed, 16 Dec 2026 01:49:29 -0800 (PST)
X-Received: by 2002:a05:622a:5c1a:b0:560:370d:1426 with SMTP id d75a77b69052e-5603dd99193mr53548401cf.3.1797414569506;
        Wed, 16 Dec 2026 01:49:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb4ca1sm62425066b.47.2026.12.16.01.49.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:49:28 -0800 (PST)
Message-ID: <ef475eaf-7ee9-417f-85e9-902aa7f60c3a@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:49:26 +0100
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
Subject: Re: [PATCH 00/12] iommu: qcom_iommu: implement support for instances
 on MSM8974
To: Luca Weiss <luca.weiss@fairphone.com>,
        =?UTF-8?Q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com>
 <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com>
 <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com>
 <DNKLFLCVV31F.12Q4E2JOYZZ07@fairphone.com>
 <DNM1AVCFG9V0.1LQ7HV18BSDOL@fairphone.com>
 <8ca2cf12-82d6-4dd1-a426-f9ec29ae68f6@oss.qualcomm.com>
 <DNM1Y8O2Z2UN.2WPZMZ2YEWZP3@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <DNM1Y8O2Z2UN.2WPZMZ2YEWZP3@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b225eaa cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=gD8edJ-M6nVBg6rRyhQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: f-gPsTVyZgDas0B-h_zJ3YIJV3gcEu4q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfXz9jfY7guexyz
 oERsQYejthVMPBE9iklP2aWEnAnAL+WNKdkXB1WP+7rqfMgK+7qjhsBsS1aRaLnE/3r9TQPg091
 mMVgSA/8RwEDVq390CbKkSraPWm0R7A=
X-Proofpoint-ORIG-GUID: f-gPsTVyZgDas0B-h_zJ3YIJV3gcEu4q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX4aCMjhJixRzk
 U8GmD3cxYzIB1g0qZhx+DSPm+9lG/TBb37oaD5Ipwx07iKmuTxU0CMoOz6KszLCvMVNuZn8a5CU
 hdE79rCZGZbgrunEgxhSPpb95UQjjok75d3JETdbKVkLjcqvanzuISsfgoihpCOLmNzq3zPL9MS
 ZIpFBcwlSFPZz3MTcbhVZvTLrM50spdWR6S5OZmNzPBTANt5G9euU51EzMysoRWNqdlQ3UlLrdg
 Ub5DBImIyvN2fXtDVlQH5tBvMd8EzKbj/33QlDDXLh5bl/jLZx9mXASENowFFjWZyl0khWxcTaZ
 LQ/QgsxeBrtpkYal+RFqrMB8XbLGHcqrCwGuuXtumhwbZRok0r3ZBHavsEmXklMZeK4yVr8wXAh
 MvyMWyLfh47gPkr25tpyTEWY6LEsdQpHUpiYHh3ziQVU2AUIjPC49gegZ5Yoghy1GDOHBXALp1t
 J46g34N6/C04yjWwwkw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160037

On 12/16/26 10:33 AM, Luca Weiss wrote:
> Hi Konrad,
> 
> On Wed Dec 16, 2026 at 10:23 AM CET, Konrad Dybcio wrote:
>> On 12/16/26 10:03 AM, Luca Weiss wrote:
>>> On Mon Dec 14, 2026 at 5:24 PM CET, Luca Weiss wrote:
>>>> On Mon Dec 14, 2026 at 5:16 PM CET, Luca Weiss wrote:
>>>>> On Thu Oct 15, 2026 at 9:59 PM CEST, Michał Szczepaniak wrote:
>>>>>> On 09/08/2026 22:15, Dmitry Baryshkov wrote:
>>>>>>
>>>>>>> Qualcomm MSM8974 platform has five SMMU instances, used by display, GPU,
>>>>>>> Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SMMU v1
>>
>> [...]
>>
>>
>>>>> @Dmitry: I still need to try your suggestion... didn't have much time
>>>>> for this platform lately :(
>>>>
>>>> Quick self-update: tried with this diff that I made a while ago and it
>>>> works much much better! When starting up kmscube there's still a hang
>>>> but after it works.
>>>
>>> So I tried a bit more now, just oxili_gdsc is not enough but ".flags =
>>> ALWAYS_ON," for oxilicx_gdsc (which also keeps oxili_gdsc on since
>>> that's the parent) is what's making it work (with that initial hang, but
>>> still)!
>>>
>>> Dmitry, any clue what a proper fix would be?
>>
>> oxilicx_gdsc powers the MMU. Downstream also takes the gx(/non-cx)
>> gdsc vote on that (also on a4xx, but not on a5xx onwards)
> 
> gpu_iommu already has "power-domains = <&mmcc OXILICX_GDSC>;" in
> Dmitry's patches, so it should already be on when required.
> 
> And oxilicx has set the parent to oxili(gx), so that one should also be
> on then.
> 
> Then I'm thinking about gdsc flags but I don't see any reference in
> downstream to any flag that should be different. I think I've seen
> patches for various SoCs to change PWRSTS_OFF_ON to some other one. Not
> sure...

Can you enable pm tracing? Maybe something silently drops the vote
when it shouldn't be..

Konrad
