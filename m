Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884170;
	b=2Hgc9QJ5U3k4rDjPNa2Dwazn8vOAexrhq2iwGLJAJYZIqEykBe9TfGyJCCXNHTsd97l3
	 X4REAqCCUh+anEPYHLfWJ5ZDEwSsvHJFllNdB2Cii1nN9EP2HggAAjxAsybfrvXXUdeJG
	 UsHAi+x95rlx0Ek0ClLQPtopxFYNy5jSTuxNQoi4MTZBKtreZAodJWSnNRFg9akOCms5K
	 39YN/1+3JCVUvC8gd90ypPgB90rhRPiUKnT58nEQkwaN5AiVIc/zbEHSlAGT8t1i1tGqd
	 Yx1BM1/jI6EniD9//gk2o/1uAzVJ70UVC8YH8l5vszSraaEscFmvK6B7gJ+p5SO/+qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884170;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eFI0UbJKR/isQdX7LRBZk0QqcFxAtbd+sFxVPTbqKgk=;
	b=SVr2TNl8c6LXK3dmRHKkWT24A3PbPpROLAdWqlTtDQ6HfGR0AGZV7AxKY94himSAxJHT
	 5h+t0rug+WtrJdqxsHaM9IkohKSYBll+3fmfvQMgWMEWMG9YtEcqisolRYGR57Rth3aVg
	 q8ZNgPCcI6EBs8onYLSHJC7D5OtWB/CQdfV6TTKx80PTdzn0YSThw7ljXeS+cy1UvW+rb
	 8o1eIEd3ScLCgp6jT+Z8rgcXupWJWK8LNVQISRTpSscXs2R2fQxdBE/nfot3YKZpxw/gi
	 YuH6gKzZetmw5VepC27YG/pFiFopbRT9I7KzHpl16Y+1MdYRHhZYNC/6HsjR7+xDAuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b2V56qye;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KCiExdv+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B9E606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8B9E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b2V56qye;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KCiExdv+
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9NaUju2749157
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:29:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=eFI0UbJKR/isQdX7LRBZk0Qq
	cFxAtbd+sFxVPTbqKgk=; b=b2V56qyeebkAncLivnKpANiVdL/I9EuwrMSPyy3J
	cZDMn4Nd+Gv1gltpycxUDrY7Tmimycm0x38GDmkQAMJaunxPu/7TLNGS7Xu8+hwZ
	PFq1o9q9kCpHmisi7DSX4rYkU+neladivk5gQqBXPEU4k4pIaHM7/zYxpqI+erVO
	Qw6h1rS1WjZ5UCLhsT7GrnFt4wO6V/4k2OoVB8gwqCfoRgn9MKHrsEx5YDgmSh3d
	cBOssDwoPhyJRlwV33Ol2Fqz6TNzS0GH96MfqmV6CXS18kL/XqB3GTvnO7EFtBLW
	rH6tgD6bXzhh4et3MzhB5byoEUH2Gr38vtI/laoVfSBF4A==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3baufp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:29:29 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cde02b50dd6so472060a12.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 22:29:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796884168; x=1797488968; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eFI0UbJKR/isQdX7LRBZk0QqcFxAtbd+sFxVPTbqKgk=;
        b=KCiExdv+JIyaj05/pFYqSGXuhEK7FMCa15jXVleD42m5E/sN0AkSSodU3jsrnYWxTn
         OjuSUjOlWHcrjn2EENE2XUGM5ha1RkQkejO2v+twPIuSohUJw8SlpmFlXUMyo75UKsiK
         3o92u6P2VS+FK4Y9P4UgGWXq3wCt1x3N/dh1Bu1AIXR0D6jy9rs/umbVWoZaGz2eonR0
         F4fzgR/ofpwmk9xHgfw61YIyq36j+ZF05X7SdpqUSO+iz8d4e8x22Com7Ww/SxhCBTfd
         Z4Iii5HDa9P42CRsY915GjU4+ZIv7jnuiMsbn1kYpPdKpvyRy8Kdx8qH0CTZHzE9MKpx
         KyQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796884168; x=1797488968;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eFI0UbJKR/isQdX7LRBZk0QqcFxAtbd+sFxVPTbqKgk=;
        b=wRjXt9RaxgkpCiw95ZeOrEQOjQr/kHkPe1Zh//wQnhsOdtgUWYcccObmBf6eTj8X6F
         Riu5NY4/NTW2qqb+WfgIvFKZWug7/5KmGpftY57qXqhbkDHyjKtFnsohjnZcFi0/ABSK
         OvQMkpFn1a8jxU1wNxQO+EAXx4OHgJT7e9QslmTmP4rTiIVH7RDr2rl4BudR4YIGLUvX
         o7O2LJ0wANOpPdRTZoh9wNI0wfx5ICczVkvjgpTTWuu58+3WadIvmf8+EY9yw5kC/H5O
         2seBBySMhJ7q/pH+1hR5bUzz4tAOaszEkNYVbIF1dNEDnxlLeW0qT96sjW0StLXoRiic
         6//Q==
X-Forwarded-Encrypted: i=1; AL+hErF3M0ofQ8GQX4AvrcEgwRJ3kRn9H743/REJZJBW7Vkc/TgjfoAyNRZdokSdmiduJodifhO641T+eDP2@vger.kernel.org
X-Gm-Message-State: APuU4Z/EI17eWfRj5/XO/rANJCFR7HpL8zeNPtQwzMiiYyjyN5IaAgOM
	AAz0VfQaDHWvxULqts7fczEcHzrIRJV5f8FM79ujCKt+qe65tJ+nlM7yLXdgZeEILiQ+yWcT0dF
	sONuPvzu55xB/15ixnB2Ms+JuO0FGjLzmcc11i78qOymvqnM21nVY2zwiVCVdX2Ob
X-Gm-Gg: AZFdTZcUVZW4Fv2c2GaxC3v9cBrd4xNg3Z2pHtF0bZ1T9JsWkIoJtf+n3B/nTWP+8s/
	0vBuo1U5MKtjmZ8pMSQbNcYWhoocRuBuiyX5gVmquylEsBL3k9AnrxQA7peEn2eK77QiK8/BHPo
	tFMiKblaQL3Hmm29mgD21PEpG/S482Ocp4o41pdSAWCRZSBxRZuta1NqFTlzjzgtiHpzWXlFX9e
	RQ3cFpgqqyhAhGe7eeMjz45T8gn7cTTqnMecVfZeSsygjb0nIMd4Mw461lkzdRCHAY0+o0NkAxk
	eElwGEApV6g670jp0YIRebg6yk+8ej2xsFuEGUBJY2dMEnjVi4LqpprlinsWPnXwUZNkrOxj7bK
	uxxei22uLMEeazsNIhn1UrJKNcEnLsUh2MTzXfs4h0U2gWe9rOaYMhv4pys1jeccXfEADxpo4nC
	dcMWYc1y6F6iFUbUA=
X-Received: by 2002:a05:6a21:4d89:b0:3e2:91f1:387d with SMTP id adf61e73a8af0-41dae6b2f47mr1298746637.19.1796884168480;
        Wed, 09 Dec 2026 22:29:28 -0800 (PST)
X-Received: by 2002:a05:6a21:4d89:b0:3e2:91f1:387d with SMTP id adf61e73a8af0-41dae6b2f47mr1298724637.19.1796884168028;
        Wed, 09 Dec 2026 22:29:28 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1746e81c0sm2810056a12.6.2026.12.09.22.29.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:29:27 -0800 (PST)
Date: Thu, 10 Dec 2026 14:29:21 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-remoteproc@vger.kernel.org,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v2 1/2] arm64: dts: qcom: nord: Add EL2 overlay for
 remoteproc SMMU mappings
Message-ID: <axpGwaUF08fGOtHN@QCOM-aGQu4IUr3Y>
References: <20261203-nord_soccp_el2_dt_change-v2-0-93a7dfcae3e0@oss.qualcomm.com>
 <20261203-nord_soccp_el2_dt_change-v2-1-93a7dfcae3e0@oss.qualcomm.com>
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
In-Reply-To: <20261203-nord_soccp_el2_dt_change-v2-1-93a7dfcae3e0@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyNSBTYWx0ZWRfX3fB696tXEui5
 dJ2hJfNlF3vWxarsEg+pfvg68lZeMugG0ga2sdftWjhRv7sPFbObMMJZdV9zWs9/aVl4C7F/XC1
 uhGtP6ddBNox7I+zd7vKvaSya5pC/XE=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b1a46c9 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=Rtikj8gkjaPrLKLVVY4A:9 a=CjuIK1q_8ugA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: 9ms2IvVf7KwDIeinLmy2IIwb-3_570gS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyNSBTYWx0ZWRfX8aWgE3pKg14R
 QHNmEx6ARWMWGhRK9VMvyK+kW76U8Ec+eQpinIANYTGDfV0huX3/HPekBZopoQvkh8E7enldfCs
 ctr8SSMgd9xYD/BTph+2K6P3m+ozJgLIoNnMQu48032S8phFjVOQR/VbW0LjNR47dCsBs1sW6ZM
 BasexA58Xc5ZrMJK3rD1lJCHDsuwJ7OQz5/JifXJvxI0K7v8c38olWXZ6ShC74X0DXFr5/nCh9O
 j1K4OEl4vBscj9f8A75kh3PMKPF5KUXpea3bXov5HRd1d6KBR1xxjRUiQpSB66iueNvs40TWgLM
 ZD7iAxGaReuz7KJsCvJWpEIwHs7NTLKnK/liId9esoZXAJ57JJj5CCypJachyNtG8uUPCw4bt2Y
 pKpowDFSHnGv9GUf/zNZalMh7wuPEMS3LiwOkAhWPCXskPysZM/My9bRkDjQ0fUYtiCM1NeTT+K
 Vyl49gK/Ucm9e/AGFxw==
X-Proofpoint-ORIG-GUID: 9ms2IvVf7KwDIeinLmy2IIwb-3_570gS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100025

On Thu, Dec 03, 2026 at 08:23:24PM +0530, Anurag Pateriya wrote:
> Nord boards currently boot Linux under a hypervisor that manages the
> IOMMU streams of the remote processor firmware. When Linux boots
> directly at EL2 without the hypervisor, it owns the SMMU and must
> describe the remoteproc firmware streams itself.
> 
> Add nord-embedded-el2.dtso carrying the iommus of the ADSP, CDSPs

I can understand that el2.dtso will be used by "embedded" boards only.
But from the essence of DT describing hardware, I'm not sure we need
to have "embedded" in naming of EL2 overlay which just adds iommu
description for remoteprocs defined in nord.dtsi.

I suggest we simply name it nord-el2.dtso to stay sync with other SoCs,
including Lemans which has gearvm vs. embedded variant but also names
EL2 overlay as lemans-el2.dtso.

Shawn

> and SoCCP, and apply it to nord-ride-embedded and nord-rrd to build
> the -el2.dtb variants.
> 
> The base DTBs are unchanged, so the existing hypervisor boot flow
> is unaffected.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/Makefile               |  8 +++++++
>  arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso | 32 +++++++++++++++++++++++++
>  2 files changed, 40 insertions(+)

