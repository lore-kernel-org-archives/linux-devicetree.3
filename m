Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796886464;
	b=etkV2xYEDSVJgTtjXyCGi3dWhSM1QX4ARyhOaNYnYwg3ljXIhfRVi9ApBc5DU78ol6xF
	 vvn80o1/GYUt6n7pUzYaLYbD9ZiHzO/i80ZkYsQPDqkse4rLwBYUHqHsz3du4yv0CCM8B
	 xBdI35GQudqzioGNv/cJ3paTR9jo7+bTejEPUUescHEK4I7L9OKsbNT7/xYmnri5Evzmj
	 EWtKt9DJygPotBQ8H+NyGHfB33+GYozmxyvtXaESua46oYedvJBxfFVvw3KBG8iYfhAEu
	 Nsga2a/MYWpiUt98RUalYYBoxOEeixjAljXlzocQ6hr9/VC5fqv9oAIbg9yFJh27EFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886464;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KiOiuvefPN0bSpk2CC9oGXuA6ZcC5K25mrm93ptzp/Y=;
	b=dHyjckI/J3H7jhc3QyKQGaZAqDkVxXwMK3kSJWMIs7jNOJ4cZRUEJGMyy2munquTOYl8
	 xcpK4F+VWAJPV0kNt8DH9u2mkKDqzHx3Qwckbad4T246ds/J2ygqDKcNh4vMjdhDgmo0C
	 hxaxjkw9Sfx0OPLO6XF6+Pj6+iCL4qUH5n8aLkleFbCRyAAs6bOShM5jWTh1K0rwHIKka
	 pqG20EVml0579hrNl8afxGz0Fp5f3Ru/WiE+MaGmzbaud1RyRkGNVCfXJxDfw8nFv5gMD
	 ZkCHw69uRPFEJnhUwaBNyQE5zqfXfLYhGY4Mv9T52kJXLZdUJkwqDhZMp4ZLheZb/MA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bypXSflU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E2eUKMIV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00002606A325
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:07:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00002606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bypXSflU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E2eUKMIV
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA2vNqt008907
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:07:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KiOiuvefPN0bSpk2CC9oGXuA6ZcC5K25mrm93ptzp/Y=; b=bypXSflUcPzG8674
	/sWCc9+FwJv/rJcd6e9ibeAYyDq5VwssmdBNV/IFfJ1+3nhYOFPfieWxyAocqzJD
	OC4crfyGREiDchLyj6+xLXh8RAqv3ZQZb8uYXVih+csr9IDijc24Q1Duy316S+Y7
	oyqzV4S+dT5QcD6Y+8tMOuyQjYSn/EAjjTMgwiOCAbB5cT0LKwE43P9YOnsmBYPc
	Lbz8A/H4tjHoXGYN8t0wsvBIPVuR2pgZRckRjhT9cSt/JotfFeCoAwTXzriKFKfk
	lyWSCsESYlRdK54wgEdXxUEmg3tAmxLDIfpTXt8dMBjSLbOQILaHqjrtQ/BhEj1Y
	3S4DoA==
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg02b36-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:07:42 +0000 (GMT)
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-847e2926d94so3639225a34.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 23:07:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796886462; cv=none;
        d=google.com; s=arc-20260327;
        b=SIJ/iuO+QpYTvzFXenK9VC3xnwfKI6/VDJE5p0Y17pMfopTAOzHzC4mhqhxatxLwtq
         xcs0PoxnKBbpZHJuRmPhBMUFnAKuH+ODAJBP6VkCS1gDDq+rTZtQytHP0XgqnYc+tfpz
         jQZr6UJnOmrqv4bL9uyD+ObQm4RY8S1eHDgOuT2aNcsAQy5rSgaHM+STTbpCx3ux+1LM
         S14SJa3S/pBSrAg5WjYWiMSBKVzy1VtaL9V03dlukwJgBm23wb0DkoZELIXy9chyr8rI
         slUFH/T/LJ/FFiZlFCNo/YzNSQ1AnE0RigxQSdzHPHpFQD/15VI1rzpl0bOhiII5tLto
         jzkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KiOiuvefPN0bSpk2CC9oGXuA6ZcC5K25mrm93ptzp/Y=;
        fh=7ZXLrMOWmyk90WxqFHXl6lJ9lBVkEHpu8nIPyu+vfdk=;
        b=BF1cEbQUQANHlC4a5nVECw2gbm1HwoInPBJPBN8D5lxG3ysQiStoAXMWcD3vQXmwLg
         EMNc+KMbtACvpPuW9xxq3O5cTYCJYWcbcSL3W9P4XJamfEXIHUIlSzIIN+gFLOTMMghu
         FuFMJsNGcGt9+gAnTQnQpgu1905DmKpUjDqEoy9pWJtoLhBqVd70xqw/YqPar7wXM4kG
         Bazy1W7sx0CEhxIylYDBiFOnSQvtshtyuB+NglWquP9+DYGqGRRSENFTAxofQ8XXx3KF
         8hYjllPMcTF1cbeOFZK12d+ULbtLDvkh75HN1rKXT7llKt4MCBtym3T2nxYCa+Yac5aA
         Ty4A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796886462; x=1797491262; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KiOiuvefPN0bSpk2CC9oGXuA6ZcC5K25mrm93ptzp/Y=;
        b=E2eUKMIVZU/3JjqVDY69Kyx7+1Nw3xxhSmZ+hyB4k6pDzI6uIq12b5wadGkiyEDrjr
         g3Z4ZUlhlF4jXrUytVdkPw/xcmJ9ekSk+lXZ7KvLshiQVDAOiISvOvipcsO/KgzlCurg
         L39iLZaZKCO6/LpHiOGZk6o1J3/EYpWyKMCy3nJMPGld8Cprm6jOntzVq582ReamjS7P
         vRJ5jMkb0NtpAUlaUW57kjttZEu82HsJzO8P031l3GS2CvqOXEn99I1bhOFSk3KzA+Kt
         GLE3ORGiCxuEz8EEtF31hoPfQXfUjPzYCKRBzp9Td3/RmZ12GStCA87aJu0a/BeDZVdl
         5OjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796886462; x=1797491262;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KiOiuvefPN0bSpk2CC9oGXuA6ZcC5K25mrm93ptzp/Y=;
        b=ic6t3bbXrj+FV0yfIDVgWm7FuSvw8HiHgOBfSmdATzeUrC8XiUr4rAYAykAOBpHqWv
         gD3mTy/vR8odMKQ1R+fcUOlLXJxIwHuhrf4AE9uIVZcozl0TVt6GkkzdpgXhUPe1E5GA
         fZY8BTm6vRc5U2aVT+4P7ST7GizQS4rFsClE4Ob03uRbSH5syd99NTajPRyXimFVZNYC
         37yefzVAw8UnYoX2kaH3M/1CA8afAx2mB7jmy1LsBh/TKy1Xv5h9/c6zTktkkhfon8LT
         Xbbuv86R8R33EzDwGH8nfkYaXj5Kd71PTT+w4BVlsN40p7SeUxGpqgrPq1flhhXBm1xF
         mszw==
X-Forwarded-Encrypted: i=1; AL+hErHyB4wQ8gOjcrTAHjt6/GUD0lqXA9rpN8lWcIZxzhrhZJCqAMRWGRDdXdYAwD1sRriXkq2FZudkdbPN@vger.kernel.org
X-Gm-Message-State: AB4q+uFr3EAhp/3phzRJwFlCsANtaSOGIUxnyyQV5gUrt80Qjw6pcZi9
	W077aCs+XI/Qdp/alQb6BrPU0N+5iUjTrh0msK59Uc6hVS2flcS1PEHdMB5D5Sc0x60vSeOTy1V
	DNgvT+S20z3n8dHEX8pNU88l34BdOy54Xju9bE8RsgURMSSYqVd0o5FVb+BfFVnsq9G5I/CNQnL
	eEE+kYL25w0bF8aKU1PGTqRFxS9VyJDh+4jLZsOBs=
X-Gm-Gg: AZFdTZdv9YfgqrDxJ9PnGCUwev7w894Bi122V/4hWt8NxOyIHOXRIeBpuakAIn+PL2l
	7MpiooAXeJItrN252C9C04mAZQULJO7s1Stz5c7QNflJDGWNZBQiqy2NrtHHk6PWlTiaRSsbLfC
	EMWn7QAglMikSNuAZiROvUVCw9c3yzMP+jMklYspvKoHmo6W0Am4Z0Xwm5+w==
X-Received: by 2002:a05:6808:e85:b0:57f:870e:fb06 with SMTP id 5614622812f47-57f93eeb326mr4282734b6e.68.1796886461659;
        Wed, 09 Dec 2026 23:07:41 -0800 (PST)
X-Received: by 2002:a05:6808:e85:b0:57f:870e:fb06 with SMTP id
 5614622812f47-57f93eeb326mr4282708b6e.68.1796886461102; Wed, 09 Dec 2026
 23:07:41 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-nord-pcie-fw-dt-v3-0-b77d42b85550@oss.qualcomm.com>
 <20261208-nord-pcie-fw-dt-v3-1-b77d42b85550@oss.qualcomm.com>
 <20261209-didactic-eager-coot-ae6f5f@quoll> <CAMyL0qMRJX1-QOakf_4rO_=jo90hwZd0gOkgKuQLtEoPwacOvg@mail.gmail.com>
 <30e849fc-ddc2-42b6-9566-59d31cf2ce30@kernel.org> <CAMyL0qN5B5wq1JRAjUj4xxUiUphM8Wsw+Z480J0n7Qf46VDdSw@mail.gmail.com>
 <caa2b47f-3425-4f34-85a8-b6ed436ddede@kernel.org>
In-Reply-To: <caa2b47f-3425-4f34-85a8-b6ed436ddede@kernel.org>
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:37:29 +0530
X-Gm-Features: Aa3M54rN_tvd9ffss1s0gClyyTJCsbsTX31ZIku9ItEPbm3tAznPXg73x-romEs
Message-ID: <CAMyL0qNErN=gX3O3r6zsz-v56ZKyLnVAkhTCZBcpw=X0eeyugQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] dt-bindings: PCI: qcom,pcie-sa8255p: Document Nord
 firmware-managed PCIe
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-pci@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Rama Krishna <rama.krishna@oss.qualcomm.com>,
        Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
        Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: 3XfwgyH-774d-9D8ipWNQ5Gakzj9dUhC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyOCBTYWx0ZWRfXzthX2uHZHHZf
 XqzxP5FiIKXuONDtoiXuqhBPtmGpF2yjs09MerKNSpf9wwdTlAXLRduSZMeRJbl4l2hhexjFFx6
 9zNKpnCW8Kv/1Poeq1mpJF+xRcWc/pGgG8iu9LMXzQOwjseaOejLNs2pd2RvENKphAv+7DfQNi8
 xBsec8jWMmxtDLX2SIDVta5sLBnfH4fzS3EU90hZQm910/HRoNQzXz+GHZz98p5oWwpD8JAHDah
 d5ioRPPGyf+E0trLw7NJHIaehvpiD7nLULvwA7j9K+FNAbcmTRcqFIqqdaLkR+N2cMOMgDxA6yu
 93WFPpaTvQ8Vzw5sJhgxdn6ETcllY5bMTsmRhUxGDan1YCInwmBw7pnOh/3j+ES4RZdXnVcsBZ6
 PHEGF+d3LCSUUd+jochy9rHnsdXMZ2xd/ndsSBkpAoupT9rsHwVkqcgJQ/3rGl74mj/kmx9K0QA
 AGwQz0C2ixL/D+JPL5g==
X-Proofpoint-ORIG-GUID: 3XfwgyH-774d-9D8ipWNQ5Gakzj9dUhC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyOCBTYWx0ZWRfX/quVLzgj/H+f
 qsSrAeLujJ+ETBfaIesFJMR08q1a/5Gs2BK9IWg0h/1rFN4HeyoSuCJCmDFF+wBsSoMeYaKn6xd
 KUxMXt0Ha2LmedI3L6H4xUsKbmcp3sU=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b1a4fbe cx=c_pps
 a=z9lCQkyTxNhZyzAvolXo/A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8 a=MAacyYRLYmf30GDTfg4A:9
 a=QEXdDO2ut3YA:10 a=EyFUmsFV_t8cxB2kMr4A:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100028

On Thu, Dec 10, 2026 at 12:03=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.o=
rg> wrote:
>
> On 10/12/2026 06:41, Mrinmay Sarkar wrote:
> > On Wed, Dec 9, 2026 at 7:24=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel=
.org> wrote:
> >>
> >> On 09/12/2026 12:09, Mrinmay Sarkar wrote:
> >>> On Wed, Dec 9, 2026 at 1:58=E2=80=AFPM Krzysztof Kozlowski <krzk@kern=
el.org> wrote:
> >>>>> diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255=
p.yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> >>>>> index 1f2d098b8638..349099e300da 100644
> >>>>> --- a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> >>>>> +++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> >>>>> @@ -16,7 +16,12 @@ description:
> >>>>>
> >>>>>  properties:
> >>>>>    compatible:
> >>>>> -    const: qcom,pcie-sa8255p
> >>>>> +    oneOf:
> >>>>> +      - const: qcom,pcie-sa8255p
> >>>>> +      - items:
> >>>>> +          - enum:
> >>>>> +              - qcom,nord-pcie-fw
> >>>>> +          - const: qcom,pcie-sa8255p
> >>>>
> >>>> So how is PCIe called on Nord withut firmware managed?
> >>>>
> >>>> Best regards,
> >>>> Krzysztof
> >>>
> >>> Thanks Krzysztof for the review.
> >>>
> >>> Nord has separate non firmware-managed and firmware-managed PCIe
> >>> implementations. The non firmware-managed controller is identified
> >>> by qcom,nord-pcie, whereas the firmware-managed controller is
> >>> identified by qcom,nord-pcie-fw.
> >>
> >> Hm, are you sure you did not invent a new naming now?
> >>
> >> Best regards,
> >> Krzysztof
> >
> > Thanks Krzysztof.
> > qcom,nord-pcie is the existing compatible for the non firmware-managed
> > PCIe controller.
> > This patch introduces qcom,nord-pcie-fw for the firmware-managed implem=
entation.
>
> You are not solving any comments by repeating what you already said.
>
> Best regards,
> Krzysztof

The intention of adding qcom,nord-pcie-fw is to distinguish the
firmware-managed Nord PCIe implementation from the existing
qcom,nord-pcie implementation. Although it is compatible with
the SA8255P PCIe controller, it represents a distinct variant
and therefore has its own compatible string, with qcom,pcie-sa8255p
retained as the fallback compatible.

Please let me know if this addresses your concern, or if I have
misunderstood your comment.

Thanks,
Mrinmay
