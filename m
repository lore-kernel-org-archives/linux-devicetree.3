Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029198;
	b=WkSPiVe9+Ls6rgWb8oADwFhGPK1hNDnkCZaVV8ZDQAmpdX/tualD9YIgkDitmOKRbz5X
	 kV043F8PSlBKr7OCxBw37Is+Gmf9DpR7+r6bGV17nxQwrreYfPn/yLrfiA28B1UOkvsKU
	 82Dv0mluYp8iyu4X/2MtkSppBkukmalYAeo+DNFZRvgND7EBFIPdkfXqQfzq2+9rbmcum
	 TmMo9s4uMlOo/rQ4aJFKu+8xQiiUaAQUTY5DmPDvQ+MLXW1DPGXV0WP51f+Xs2ojK7c/6
	 8tJeSmplew7gDOj+6WUHBCklKh6oJ/kau8tvqlGQ51dXuHNPgyKuJFR2y9Yg6GWr3Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029198;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jzbBLJTF2/FrHqpnMdLYz5gg7G5cSs9VBWRugFskQ3I=;
	b=W1k3qUMOC6bzeNIPixpaw5sjuCSShT/dxiM6wOsjRY0ekUSf0RQsLZW/5+1T15ctK54v
	 lcyzKW9DqBHR/m7LXBQT1c8Hp9n1iWe5zvzKNnsKdz+kk7yf9UC7FnQGDiyOmNfEtMCip
	 qFa9h3BzyEWXIWQQ6YzwZPVb1zWpklP17iWsPaPaQYBiCCelozorpUIAMzBRnmE3oedDg
	 9KqPNjRxTHnNmpX/QzpW6PmTdmvFVHp4PKh1yEGGALt/y2eB850y1to2/+raBDH8UxBf5
	 Bn4MHiaolYJ93BXurB3zMi8jFrl2h4VnGCBXdTs122VehCyOBdsRLcDpNXImfZF2ynw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ENtwppQ+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bGUbrRhf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A0B606A325
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 08:59:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78A0B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ENtwppQ+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bGUbrRhf
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GLGh3992132
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 08:59:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jzbBLJTF2/FrHqpnMdLYz5gg7G5cSs9VBWRugFskQ3I=; b=ENtwppQ+w8KbSaVk
	qpbo3umMrI+w/BKmBPCrwRlSgJemg3Y2wye4+P7YdvjwFl0W2VNOJSSMuZro+BrA
	Qx79E0Sfpq8VI/Qkf5M2GuXJWOT8mBaBy/hYES9ESjDkCgW92W7m1N0BKmX7Sib0
	1bx0NTF3erLQjkVsB8CB0hLHx0JGICbj8k/6FHbE5SRdH2M2sJBMb99NjPCi0/Mp
	5oFOJV1B5cWAVrHaVedhD6zZyO3IrHKktzsVNoZBQ5m1FF5esZ5Slwz6fFC/BUwK
	lkxd/qmnb0zuQ84wrZmponNLZyA0gwBoa7gEXCfW5BOMCkcH0dJom0Iq7bqyMqgG
	+mFhRA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1s8kg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 08:59:56 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-14373747468so9810807c88.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 00:59:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796029195; x=1796633995; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jzbBLJTF2/FrHqpnMdLYz5gg7G5cSs9VBWRugFskQ3I=;
        b=bGUbrRhfAyI7pE2Jbkz8Qh9nZka5Ek5bsVtpny4pQrxaQsXeLgqAlCTNntJZICiii6
         ThEU/PTaDDyP6CAQvA4Qvk3ArZkRSNCjIC4zm75easHDkn2m1YsqksYn5zA7vZU92IvH
         vWqH/MHE6JhmRDC1A9egVEAPlyvz/2xiVZ6CBturh2VDIwUnMdPFUH01Mr1/Tmah37nO
         n560G0kgypa3xGQW2v1T0nHjXan6jLPHUGYR0s8Xynq0L60YgyPuj2jbrBoX6sRxxQUw
         0lbFU/PmN5iJxkTbOdSEluw617fvzhgt1FW2ViDHBvxNAKRBSWq1iLU5onQS0AooKhSy
         IItQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029195; x=1796633995;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jzbBLJTF2/FrHqpnMdLYz5gg7G5cSs9VBWRugFskQ3I=;
        b=AO+3ICYweCJbHA3z67v5RZo6aR1IHuaqaMILBNzAzg9O+XMYNC7sDVYELoSruhfsIW
         hpiE3SC0b4cf38SAzeSj+anJp/d023S9Eir5XJ2AmO3cmFGdbtyaN14SqnUWBpwx3zyA
         I5VfAdHRZkoRqqR49nzR6UrMatpVXC1/Kg3QlrneCjHCLVYhr6WvDuBT3p1evSuYiksd
         2yFJqGzVgt6SIoc03QR8FWSbF+K+6KLpUawH5gDEQbbFnYm9X+Iv79MIuPmfuGcOdvus
         TIiDOSv/LwOlHsueZUMvLB4EnvJ5rNYpKZIVJmOol682PaX7M9QH+KnizUD75vKdG2FY
         1/OQ==
X-Forwarded-Encrypted: i=1; AL+hErGkC3CaesjdXVFnJHvkVpuDUV2U/+yhlahkG8VJVcF/FLHYQrSBliX6v7jIA8MDUCl2zOTWyb+APBb5@vger.kernel.org
X-Gm-Message-State: APuU4Z98VwZoGsc5ArIbyWweNfc6Qzk5ZGsCFplBLEb+4KcWCP4UbHv4
	eZZacHZwRg8NPBanpdcptp/h+tzi0ToeKWdCjVc1dg75bCpKwAdvCh9wsQYWFz1XHxKHotOrL3E
	JxytT8vC4uE4rRkLwVX/uK3h7+OWqgbbzy0rMACQyVOx0OXO1uAsdc0NGbVYPFq5N
X-Gm-Gg: AZFdTZejGAcP9tzvcQxBhEmQ6XnVHRFzMcpBu9bNm9mY1Ix3X8d8sV1Ksa91xLTiPRD
	52ml+XIwP7UZqrRUasrNqPNcaM9t/+ifGm/RYlcg1Li4v/YlmrcE92Znph5YBYNk5VSlPHyOMql
	yrWvzZkUGEJUNPRNWAEuC5DGIDGaurHzTmy2c4RlJoYldYA8UnU0ErZ1dDWwC8mlPlRbyG0Ywh+
	gXsGndu6mdXp4w0Yl1sUsSRzo/Eg46fh7ciYFfYe3aX5/FO5r/yRtBmuIePXxCXTWdsLbEBs3jg
	oIBtDvgYj+3D/gIIQFcPW/ZmnJcWDePwtP0arJ704AH+iYjfw9Ji0PLSM/u0qdQL25klrFQ6cqI
	SnbG6IMDYVAgAGpnOTK/mlPfskYpfAhHJkoncleupnU22fDkeShzA7AwQhu86kZhHL35PSXtu14
	uqJ7U=
X-Received: by 2002:a05:701b:204f:10b0:1b3:a05f:892d with SMTP id a92af1059eb24-1b556903388mr31611129c88.40.1796029195347;
        Mon, 30 Nov 2026 00:59:55 -0800 (PST)
X-Received: by 2002:a05:701b:204f:10b0:1b3:a05f:892d with SMTP id a92af1059eb24-1b556903388mr31611108c88.40.1796029194890;
        Mon, 30 Nov 2026 00:59:54 -0800 (PST)
Received: from [10.217.198.242] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm71084366c88.4.2026.11.30.00.59.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:59:54 -0800 (PST)
Message-ID: <25559f87-6523-418d-8eae-a268f9f59dfe@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:29:46 +0530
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
Subject: Re: [PATCH v4 2/2] arm64: dts: qcom: shikra: Add CPU idle states
To: Sneh Mankad <sneh.mankad@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Shawn Guo <shawn.guo@linaro.org>, Marc Zyngier <maz@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>,
        Anna-Maria Behnsen <anna-maria@linutronix.de>,
        Frederic Weisbecker <frederic@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261118-b4-shikra_lpm_addition-v4-0-46ee87e22576@oss.qualcomm.com>
 <20261118-b4-shikra_lpm_addition-v4-2-46ee87e22576@oss.qualcomm.com>
Content-Language: en-US
From: Maulik Shah <maulik.shah@oss.qualcomm.com>
In-Reply-To: <20261118-b4-shikra_lpm_addition-v4-2-46ee87e22576@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d3b0c cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=Xy0OMOTbuvyND8trdNEA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-ORIG-GUID: NBZOpY68xyF4BoGRsY5D0QO0Ns_h0n5M
X-Proofpoint-GUID: NBZOpY68xyF4BoGRsY5D0QO0Ns_h0n5M
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX4fy/kQgkcUfV
 MSmhZlc6BgHy81wL4SHM+akkyHXalyjEt1eKuY5BsPyDONfYlYXCHW91D2sDv6hy2wuRMkAIWz9
 bho47fVT/rozqJUhNyKACiX7UdInkaDCRE8TBpB0TSQUGU001XjydNVWpBW4KkMM/aSrwnF2BPF
 57zvFMYT2HIPc5FB8ttlLYhdACaZ+p5n4NL6YQYK+AkMFD8y2be5Kyt5wVsbVHOiI6gBPmpSno9
 F41f0/1MOCTIJ6R26O8qNoABlKREo9+FkVHDqh5TQ5NmZ6IbxWdIH0+TtQhcZ8XTOeUrRqiiRMm
 l30DPO4rrYz38GkNH5wfnmODS177/bRfQOCtUohIyAGnvu3TIYkblvZmpYHookkIj/TP+e4ye93
 qshUsdwwszGLrmT1761yGomQxrjRrAwDYCyw4hoDeg/uqOU/7jG+r77IIGwpFZzulZ4KZ0h+PBy
 +o1zUKhcCP2u7quPfwA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX+HiMmFdrVoeX
 kt1Y8fwgDvJg4s4c1tqng1/tD7h/SZNXzHp8yHTYV2s1HU6B0HHnfcWNHXbwgtQScQXdMUlhkgJ
 Ca1W6of0RPOjblJjAxMsXfBgtRoy90I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300035



On 18-11-2026 11:36, Sneh Mankad wrote:
> Add idle states for the CPUs as well as the whole cluster. This enables
> deeper-than-WFI cpuidle.
>
> Remove #power-domain-cells from MPM device so that the driver follows the
> cpu_pm notifications path to handle RPM notification. This avoids other
> probe dependencies that arise due to MPM being a power domain provider.

Reviewed-by: Maulik Shah <maulik.shah@oss.qualcomm.com>

Thanks,
Maulik
