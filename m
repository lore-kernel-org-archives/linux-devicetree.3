Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504982;
	b=Kft7Fu5QxoG+6w42APqLEtzpXd1AAcLgs3WGF5O4eOEvJLkFjnKk+L4msq+hzu2AfYaF
	 cj+zFT0HJ3I9JADiAVFalNLcKys5NrYD1k+nMlWsT/21+j2Jtd9SX15GISYx7vdV6NGhP
	 CwrdQ1MRtMTMB195eyQPXN6WVSxulbKq92NuTdc2FRtZbmwXUMmfPkPSNB1vx9pMzCDms
	 YRHGtvyhYUke3CiSki28Xfcbu2/ALuHWRtvOZfX8pdiS9JJuobj9VoE0QUbeSBTwjIWIF
	 fWSR5BL5udBWoVcAgf+fZNj8Lwd6WRb9rtT+LRSpC0BmD+PA6j+b3+vwMfvCgwMtjlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504982;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YrnmyXrfjYSC6PS/JqKv0c8CxnEaxdXpfqoqDAGc1rU=;
	b=2kakMCx3vWKId24FO/33OjXWuYOP7hw/yUjoySd1048Qpl6BPFrPnq6gQyLTTfkF9Eji
	 /k8u6+L3jfhXpFuHw5jtXJAmJr32vCMR2vhIe1jdjw+CT6iHJkWwevOw0Fucnz5vbviaC
	 4grR4sEg1vEm8+shsx+wBfOGw6C4yT3aen/d7Ic/bd8n5MGYtDODnzXcLHcBLLmpzaW3u
	 xY/LyeFyZWZb1l+1HAXUGo7Bj9Sj07t0DvNJvhq/zZTS0g/2WBDS5S9t+YQvp8zNazLCx
	 MMnJ6zn1L1wtWAa2hpu/ejlkvWzPo/t4PT9+UlmpG895uGtKDqZBpUNS4UaqNiCY4Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f2PEScOY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FpAn2gy2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92F5D606A32F
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:56:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92F5D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f2PEScOY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FpAn2gy2
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHAp5eY942179
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:56:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YrnmyXrfjYSC6PS/JqKv0c8CxnEaxdXpfqoqDAGc1rU=; b=f2PEScOYJ4cekoeq
	iNPXiPY9EWSyzZ6QDf63apA/4DSlDCZfZxf7FS7QDb7VhYhX46exPrxsalRE6ewm
	ViIj0IZACsN8DrD9VF9gr4mOpQVyYAFm5RyrWx4VvN/ct6F1Y/xwES3KqzZUaDC8
	3bXgbfJLcTMjHWQAffqSXVcY3Tz4JSaF5KrnI8mnYWOHY8zCbST8Stl/HcnkS1sm
	2XFDIcz3E/7pN3Z+jYqeIGyrtjB2+nTHx57N6bRKJS9t1BFtr+ct+s1i36l7vNS0
	REQTsO8Q/7Rnc/qP2o+nGO5/tfQRXW1JNnhhpPaV1TjLM1YJtBzLaiwy2gS9iArb
	WAHimQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn3877-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:56:20 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-947a607ec40so68696585a.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:56:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504980; x=1798109780; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YrnmyXrfjYSC6PS/JqKv0c8CxnEaxdXpfqoqDAGc1rU=;
        b=FpAn2gy2CSPmFIirQUH/MACQu6G9SjqO2ns+D2yKGoBi8OKjdxkL6UQs46+UyPs/r8
         Kl4c/fyXMJs6Cn8ZrYxUwq7pyaeAuuc7Fb2UYI/adCT66G+UJG1jI+0ZtcVUuTDokL2C
         FHjPhJzBR35JznYfKAuAu8Wnc7Vp0pBDoZqcc8YBgLy3ePqfqoBRzGfr/Or65ry2aVO7
         hT+naNDicZIMKSy5RrsZfQzmZ25wzcnpG5lMPFF/k7WhNgMFeDZ2xNPp6fjpxvS2K41U
         QhWSkah5ohzoylSgi4DbbleeHRpp3PnKSeJio4Lv+Dj6bJzwRjH+D5flvpzQIJvFRdk2
         gDOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504980; x=1798109780;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YrnmyXrfjYSC6PS/JqKv0c8CxnEaxdXpfqoqDAGc1rU=;
        b=zLg9Vd654CQvdOLR4YON7pcK4G8MUrT7oamqUKsdH76NBf7aLfQ/ez5cKixd1zYJwI
         0SkKLPEXXauxe+iRMy5yOd0wxVZ7f4IjrTgpMkHCspxZvjbD9gcmgVRzAtgnMDOur6fP
         TNpewuNasN8ADyK7Z0f6drdkrLKi7gKEYxBIh+8ql7794oV5P3JueyYez+0e523rN/R5
         fcz36In9799IAJ6zTJI8puRKFWNHoZxZDEuLHwey0f961KPFUP0aA4348XdSafanRI0h
         HPUWncG8jDqAvCFE/ONEswSxloCvrmeRDiV0K0EprM+BNDt3T/VXwq7mc/cauYvNYPeL
         Sgaw==
X-Forwarded-Encrypted: i=1; AL+hErHIPwKCk321IhgKobbwOIwXFq+C9rg8lkTF3MrP4nRVuUiiCv1K986cYRlnlZdqA5lJm1yukYyovYmb@vger.kernel.org
X-Gm-Message-State: AB4q+uEZDga7tLbIFrCwGYHoTtnlmm5clNwiUFU0QGiue59xHbLYKiXB
	Sj5FXLiBRGgarrW9+GUVooTnZ68524DrWZWq4eiL4ntHXBKcHQZe1vZ52tvo3tVsb2Me7TKgcLq
	NWNWVkymT/st6vOGMRriMK3fQtG2OiniZPhBFuQiAmE1K8aw5C68F+rI1cPDdNHxwmSq56uHp
X-Gm-Gg: AZFdTZenzyxvPXCHbmMdfggzOR5g8Rat0oyILSbugYoqUyo7+vYGt44aJ/FHA5yzgfo
	J0BfJubghdNZzrxj+vZjOwMlwV7D2Hi+8KnheA4VuviIBBgQL0Q20glxmHxOOwWgmRjMuy3tcb+
	JgzCjneJBTvMXfOWats316TMNIXbzDn5Wfg3kH4W/ImFZF7pBqzZBUqsgYehRErBEIJV1ywgI1k
	J844Qzm/x1dBftX+AK3rD2rXu5g1/21N/EDVUfl0HV2HeXtgnwYOA8u6FjTXp5J2qT/p8m/8pXP
	bdojbTfbpVTlgLowr0PtdJvHTWXus1leoaS6RwapsS+BushDYxl8pJ7ourvB7Ex0ZjCUQiEVVIh
	cIZt2NkDBExVP2Yk1cG8M7N/L5yVtDimYH/Cqp9WauYRc+Y141mVKInP1uaLcLgKvgb2x23HSDN
	tSuKNLwwxVFVUesoPkS2jzaSeDhbPGfnBa/kYkFPmZjergL6ZILhVat9iyAVRPUg5PjyfXqx1x
X-Received: by 2002:a05:620a:f02:b0:93b:eb9a:ca47 with SMTP id af79cd13be357-94f11810f22mr217290585a.31.1797504979593;
        Thu, 17 Dec 2026 02:56:19 -0800 (PST)
X-Received: by 2002:a05:620a:f02:b0:93b:eb9a:ca47 with SMTP id af79cd13be357-94f11810f22mr217286185a.31.1797504978799;
        Thu, 17 Dec 2026 02:56:18 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027211bsm1723094e87.7.2026.12.17.02.56.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:56:17 -0800 (PST)
Date: Thu, 17 Dec 2026 12:56:15 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: sophon@radxa.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, David Heidelberg <david@ixit.cz>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, dragon@radxa.com
Subject: Re: [PATCH] arm64: dts: qcom: sc8280xp: add missing Iris IOMMU SID
Message-ID: <n5e33suevpfaw26kexnui2x5jleltdx7c3qyke65m4zvcwcuea@3hwxixoj53xr>
References: <20261030-sc8280xp-iris-iommu-v1-1-1e3fb8562b3d@radxa.com>
 <e1d97fe8-3af1-4429-978e-9f2ce59e87b1@oss.qualcomm.com>
 <A31EF798FBEB36C7+17454013-501a-429a-8918-1087baefd339@radxa.com>
 <8771620c-3ef4-4d8e-8c7b-cfc7681753c4@oss.qualcomm.com>
 <7DF8F9DB83C67399+e67b4453-437b-47f9-af36-6612604a54a1@radxa.com>
 <2473f501-b45f-4199-8afb-824f0a03647a@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <2473f501-b45f-4199-8afb-824f0a03647a@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: Yjlz6JSvTWcXT95dMTSg8z641LvaHgL0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX/eYnfFkWdBml
 kMRJTA8hd+XI3r2rx3nZMJV8CzvrjR5T3G4z5/al66oKMQ6olQCXlBGZ0Fl5sJ7CLcCf/ollv2g
 dd5giEkTbEH8tN1FTqm8SlEBF0HeSCDk2GDHZOwPvaEGke1+AAHGx55h3VpFzBEZnWFWJzHXXWp
 /g2hgjXOnp/9r3gOj3/NO8MMDgECzviiXW8pOjgsuEZReiaMlap4B9Eg102LzxmLpcf/C7vmhee
 XeS8ZnEPr3hrtd2+QgLQNgqbQl9YbYS8unRQ1ufSXiNapuRYNZa3XBeeQRtwi+g1Ouow84eylJc
 rOwX33ggFNXvbDyblkCRu+tN4OSWV3Sxs/76OieIlg+uKKSwoElyXDA62pNJ+5S+5tupzJmTqUZ
 qPgFj6f96R4oaakO1QbRqduqHZk5PyqLlZ0dIQyt2rY8RDC1uRAc0YTkCSQg81skvCYDJLtM/TV
 +tmb6+Ch16EXXDYTmKQ==
X-Proofpoint-GUID: Yjlz6JSvTWcXT95dMTSg8z641LvaHgL0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX6NX3w/hxumwT
 gQQc1Hl3gh1uLhXHIRe+lkRmTXcQAj9iGFxxWDBTvQWH6fXs2ye9wwDyV3jIqvbnwn/1ZcdihiQ
 +lX3dFq/r31TOAdYt/N5T/YicGGHNOs=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23bfd4 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=ksxQWNrZAAAA:8 a=gFoAmCiibiKDjgLcfaUA:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=bTQJ7kPSJx9SKPbeHEYW:22 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

On Thu, Dec 17, 2026 at 11:04:00AM +0100, Konrad Dybcio wrote:
> On 12/10/26 3:40 PM, Xilin Wu wrote:
> > On 11/27/2026 10:21 PM, Konrad Dybcio wrote:
> >> On 11/27/26 9:31 AM, Xilin Wu wrote:
> >>> On 10/30/2026 8:54 PM, Konrad Dybcio wrote:
> >>>> On 10/29/26 5:14 PM, Xilin Wu wrote:
> >>>>> The Iris VPU on SC8280XP can issue memory transactions using stream ID
> >>>>> 0x2a07. With only the 0x2a00 SID described in the IOMMU list, those
> >>>>> transactions are not attached to the Iris IOMMU domain and can trigger a
> >>>>> non-secure SMMU global fault during video decode.
> >>>>>
> >>>>> This was observed while decoding H.264, where the faulting address fell
> >>>>> inside a DPB buffer mapped for the Iris device.
> >>>>>
> >>>>> Add the missing 0x2a07 stream ID so both Iris access paths are mapped by
> >>>>> the SMMU.
> >>>>>
> >>>>> Note that the issue was observed using Gen2 HFI firmware.
> >>>>>
> >>>>> Signed-off-by: Xilin Wu <sophon@radxa.com>
> >>>>> ---
> >>>>
> >>>> Any chance you're running into this?
> >>>>
> >>>> https://lore.kernel.org/linux-arm-msm/20260926-vpu_iommu_iova_handling-v5-0-0322ca5dc10c@oss.qualcomm.com/
> >>>>
> >>>> Konrad
> >>>
> >>> Sorry for the late reply. But I don't think so. That series is about context faults on the non-pixel stream when an IOVA lands below 0x25800000. What I see is an unidentified stream fault for SID 0x2a07, at an IOVA well above that boundary. This is from the TZ log, captured with a minidump:
> >>>
> >>>    SMMU:>> 0x15000000 NonSec Global Fault: NSGFSR=0x80000002, NSGFAR0=0xcfc03000, NSGFSYNR0=0x2, NSGFSYNR1=0x2a072a07, NSCR0=0x280406
> >>>    Fatal Error type: TZBSP_ERR_FATAL_SMMU_FAULT
> >>>
> >>> 0x2a07 is the VPU's non-secure pixel stream, the counterpart of 0x1947 on SM8550. The Gen1 firmware sends all non-secure traffic through 0x2a00, but the Gen2 firmware puts pixel traffic on 0x2a07. No SMR covers that stream today, so TZ resets the SoC.

This should be a part of the commit message.

> >>
> >> 0x2a00 is the video non-protected stream
> >> 0x2a07 is the video non-protected pixel stream
> >>
> >> I believe the subnodes patch will solve your issue too (and also
> >> guard against the iova limitations)
> >>
> > 
> > You are right. I tried it on top of v7: with 0x2a00 in a non-pixel subnode (with the iommu-ranges restriction) and 0x2a07 in a pixel subnode, the Gen2 firmware decodes fine on Dragon Q8B and the SoC no longer resets.
> > 
> > One question before I send it: SC8280XP still has the "qcom,sm8250-venus" fallback, and Venus binds it when Iris is not enabled. Venus does not handle the subnodes, so it would lose its IOMMU. Is it OK to convert SC8280XP now (and drop the flat-list v2), or should it wait until it is moved off Venus, as the v7 cover letter suggests for VPU2x?

Venus can't work with HFI Gen2, so I guess, it doesn't apply here.
However... You can't just bump the iommus or add a subnode, it should
come together with the DT schema change and explanation why it's okay to
perform those changes.

> I think we should do something like
> 
> 0016f9cbcf87 ("media: venus: skip QCM2290 if Iris driver is enabled")

It's already there.

> And given Dmitry's semi-recent advancements in gen1 firmware feature
> parity, I think we may just drop venus support for newer-than-sdm845
> in a cycle or two.

I have this patch ready, but I was a bit reluctant to post it. Maybe I
should, listing the recent iris fixup series as a dependency.

> Perhaps someone with enough tokens would be interested to move that
> needle even further back one day (+David?)

I have SC7180 working with Iris (patches pending, sorry, I'll try to get
them posted soon). SDM845 uses the same IP core, but in a different
configuration: it's a dual-core arch. I'd like to get Glymur landed
first (it's also a dual-core system and it neatly reworks Iris core
parts).

-- 
With best wishes
Dmitry
