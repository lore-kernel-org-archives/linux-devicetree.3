Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305174;
	b=irTbUV5PhcJCrYqlf6tzWF5g0IShxQhftpqM7cQKVOk3AdNl9xGa6LM7LuRHGGbw80Pn
	 K1oZ4BkptUMQ3/mY1VFnHTYT+9aBYcFyfQXjNapxK9dAf3xFwQyyOA3Tc3MurD9wTsj3R
	 ktVIHJ4dcTfG5TAO3k+g1ve2cqTfcM7eVw6l6WSLDi3Rj1vmmeiCjYUoZcRO3/hj9O2Jy
	 ShrqHo3iW1ND6CJuJCDwuxeAiNBZJtcAyPLsYQnxNc8amfw67cxt9+k/gNmQykRGxoZ0U
	 Hg6aQ7sw/qqlVqmpqR2Z/GtOQuMItY2qsWKnjOHYwbxUp/UEz9eNgJESY1S0AFUv6dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305174;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4WvkPYSKzG8UxYyXJ2Z+ezHu3RF9f2Uj1pQmhLVGMSc=;
	b=a5EqwYanrhNZ30xRIlWBEZnn3yV7AOibZ1YUkGnW8uAbNjuB3RYH5Lm78vJ6vGQxxsd+
	 EY+NB92Wq8Bh8v6fKEsANbFg3LflaIsJ0aeN7CBl6u3OFdH0YWZYgkJwjXboDg3XmDowE
	 PFu7uL11R9KYd73aTtNAQMT/z9v5YNm22dwookOZA4t5X0bXvbmhY+NN8fcUo2N10QHM5
	 pwQ2U80p+3u0e7Uq4Pn9yB1UBkfQpMezUZ7Wa8rtmvRpZ/M6IUTxJcqV/yUCFnOlM0QBq
	 3GWV6NnmfMJcF1lDv65WbwP9E/jygcUNmcZs1pj5QhMPVUsQOtpKfdzH+e+aICnLbgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HxbcmId7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HWRs8AoV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DAC9606A33A
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 13:39:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DAC9606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HxbcmId7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HWRs8AoV
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGCIM605073
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 13:39:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4WvkPYSKzG8UxYyXJ2Z+ezHu3RF9f2Uj1pQmhLVGMSc=; b=HxbcmId7q46ViPyi
	clCy+Hd7Ducwlc+sHKg17RZbyxBYksw9VH+mPiWjOE8aAIXuRJgFudMzWLVmx9Mx
	zU3gxY3wttrQbGSM6ZJxWnTq+3lfMrTghN8a8+DVyqAZegHrCIWdNcBaJVSP3QT5
	N7khV8lKBdm5SYI+jS9OHvpkiaOWi4Km1S7zxTV3qWt+AJ9wcLhsuXKQnNlWSHpS
	dEzpfxs+aOW82asrGUYJ6iJupZFwuDAH8jp3yXGbnhUiiU6E7Krq/XBMvorkh3Fg
	Iq0gtlPcjE8SG5SzPRaRbZUGe+ori1RyJyQ31lEFPTscmlhPaXE1b4QtIyjVG5sd
	D8MlcQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6cnru8n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 13:39:32 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55cbd8c22b1so23752511cf.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 05:39:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796305172; x=1796909972; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4WvkPYSKzG8UxYyXJ2Z+ezHu3RF9f2Uj1pQmhLVGMSc=;
        b=HWRs8AoVH8MimCQwD5xTX/jGRUuH37ZYjdUdPpxXHZYOvgIEcvEBd3U53Dl5yEBxYc
         UeKR/lk9oWTiXOJMB3yfWJN4zLSX3xHMjQSbFbz/MtERy+81lxOnTPkDR5KwpW96XBA7
         b5O/AF/UPgIoA+zCCUHnVvh4aB5wEQhHkBdtWRRt7mcLrtvPxTIzUDmqNuS3QYYDCC8c
         bzeuAr5rMQqksrdY9hbgsnaIvciEDohfd2qfaQbBCHxeoblBpLh015wlbmrqkgXXldT0
         A916sAYFh7lqHYSn2vCkg62R4CwbloxGQOK+r+BVsYxZU3aTTdiPhJwGEmwTV05/1s20
         4eag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305172; x=1796909972;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4WvkPYSKzG8UxYyXJ2Z+ezHu3RF9f2Uj1pQmhLVGMSc=;
        b=xtlxX0vssWBCuCgTpHa7aIW/KoJ2uQm/Kx1tSine6PoDiJsLu6+FztSF/b/MShVMZJ
         RT/WwGN/P1WpkNg/zw8pfFfCNOCEitQBd4l8hCAf0qo/3iAHVQElXb563KYnEyMITP5J
         6Os8P4RuGQw7eQn4z3v7Afn6DSawVqYPc56QCbNuHbzoDPixsC596VOxtWlF7tSgkp0f
         ME1rGVzGOeGM0S1EL22kZ0DkRcB8zN3K6mbYEe8eCzvnuepRjavjfrff3ruoapvP+mOb
         rtzTH2uKJwnVy1b2loCJ3GbK14/mnjvuJXUivrJ0rIXEMEOh8UH5j131CiF40SeHz0gD
         Pf7A==
X-Forwarded-Encrypted: i=1; AL+hErHO6QZG+O/NEbvLZVsSnSBJn0xOxZMOE0BsbIZU/MPj4ARFqArOb6ehitZUpIRBHgwtx7SKUt/pQ+It@vger.kernel.org
X-Gm-Message-State: APuU4Z8/cYne8JpmuWHevrN7Vb5vLl9bk03aWQJi/x1AOXUEIVSc4L0/
	bXElCQz/WCaFP3a6YgNJx7g4Xmt78vOJyJFQfRXo8Ldg/yc2ieID7mzBsUCR1GTkAmAil+zpBG8
	L0T43UTF7a/M/s7U8dBdwXz3BenunMAOOJCLDWFIyA5uQBw2b/93ukaqnnGKBQTVh
X-Gm-Gg: AZFdTZcY0cIvCGR3fuGD8kF42TnbGvX/Np9fBD4HoNROMZNTJcRg6AsMDtC8F6lfJfe
	6KQsg4QfXvQpmRRKEpIBn6a3lVD3/8pDX1qZK1LgOjtEWO9tPPAOsL4i1K8YXK4NfdGZZTdzaBt
	NKY0FbgUTtJiiWJkC2oLKQnOVXhTV8Y7I9Z6kVZlSE4CuHN49JRlO62GoAdIWCpCMJd2mm49pXi
	o5vkv3wmjdu+nf9fP/nuqQJUnZhdW/LTljoVtKQ9B1TJXjTC4hJ0s2EXKlBAVHlYIj3JgkA9Wn1
	xpaVPcb96yXaemIqo28yEIO8Ax5SuFT93SA2stPMsPQLYpP/rOKi3GzPMt5+WtReNvjOzTUABu2
	832H6B6kbfLzGQz0QbQh8ZECt2voVDdOObx3RyZvNlbcu2pg5EFj0XWLwqlWuSdRu99NMZg==
X-Received: by 2002:ac8:4912:0:b0:535:f9db:3b86 with SMTP id d75a77b69052e-55e2ab0c37dmr25472561cf.3.1796305171679;
        Thu, 03 Dec 2026 05:39:31 -0800 (PST)
X-Received: by 2002:ac8:4912:0:b0:535:f9db:3b86 with SMTP id d75a77b69052e-55e2ab0c37dmr25471821cf.3.1796305171001;
        Thu, 03 Dec 2026 05:39:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc5396sm1446122666b.58.2026.12.03.05.39.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:39:30 -0800 (PST)
Message-ID: <b0d40ce2-bf56-4c4a-8880-77371054bbdd@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:39:27 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: nord: Add EL2 overlay for remoteproc
 SMMU mappings
To: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
References: <20261113-nord_soccp_el2_dt_change-v1-1-2a7aa55d97dd@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261113-nord_soccp_el2_dt_change-v1-1-2a7aa55d97dd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: N77dn3KUOoRfmzROBlXfTgRGiDI_3XJ2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfXzGM7Gh677MGd
 MqopELNQbOtNtxDSIkicmbb74ET1QIGHDZYJ3dIntWiQnhWXn/vu6XBAGzLy3VMpD/BFZlECiyU
 mPB/+aJXwNDjeMVIpTy/bqHpJ7Mb74I=
X-Authority-Analysis: v=2.4 cv=drBOmFg4 c=1 sm=1 tr=0 ts=6b117114 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=7Noqv42ESsYJqCCnGdYA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX5UgVj7NntiAU
 8SLUNxDNakgGa7y63VsYnO/6Nfc5MBC6uy3ugzdHzXooeSUT+Sjqq/gWaRsCeSAEpmm9DgoQiBu
 BRnmjluNThx/2oKkeZlnKGJgu5Ej41trloxHo1F56B+sb92RacAsdpl+GepCpKv1rxn9/54eax4
 fvEIFemrw0bSVhwzCtlOI+DaCKZM5jDJG2UZiR5Xpn2o2rmJ1z8m9wubzeM7s3EPVptIvWlS8bd
 yKWdvzRWFZ3NXO3atXCxLLawC9ex049HKJnxjlaHuOY7ucrs9UXVrOMSinfTaGiIop5yean9xbb
 fqaNLqB37KmhoxlnhHIf7vUXgNLLPhOIPIMx1kYPGqiCQNft/gHvNiVop2K57AWxYDIpxgvC3XQ
 7ND9axYuhISnUtTA5OOT0wquIoy41SKYGumxQvdlJxI3zAFUcYvmn6zEfx520rLOOo57PxrcczZ
 j9wV9z8KEO9FQ30dJmg==
X-Proofpoint-GUID: N77dn3KUOoRfmzROBlXfTgRGiDI_3XJ2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030054

On 11/13/26 1:54 PM, Anurag Pateriya wrote:
> Nord boards currently boot Linux under a hypervisor that manages the
> IOMMU streams of the remote processor firmware. When Linux boots
> directly at EL2 without the hypervisor, it owns the SMMU and must
> describe the remoteproc firmware streams itself.
> 
> This path adds nord-embedded-el2.dtso overlay carrying the iommus
> of the ADSP, CDSPs and SoCCP, and apply it to nord-ride-embedded
> and nord-rrd to build the -el2.dtb variants.
> 
> The base DTBs are unchanged, so the existing hypervisor boot flow
> is unaffected.
> 
> Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
