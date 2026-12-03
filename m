Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305485;
	b=sHqVg/iijAjvjmbNJlkMDw/WJkjdUjUCRiXe7AmpI73PYTplzfhpKZjTp2KZ1TB+pIpB
	 F7HuyyPbd7KX0/bRYYbBoCxrT3xyPMY4KBEOsEG9saow3HsEt4W6JkoJk3AFd6rvpkcpZ
	 udcNmKCgZGNWpJ6KMaCB2TdkaD1aMMO0uMRAvWtfZUkzyURaSF71rx53cpF5vJBw9Yo18
	 QlpuOQgG4sTcIKxN882iTLL/NAaiZHe3QWCM5tb03jfDKC45nIXa0OUh6gQdKE/CFLApB
	 1iukYhPYBUWvzKjI6UcG6NS+wZfRU2+e64vlTMpGLsa1JjnKgc98c7UUjhXqEZWmfPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305485;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hSAp/31TYmxrX+AROaXiQFdfmQWyd+mB9f0NzOThH+U=;
	b=LJYSEq8fJpUSG8xi3yxZ6MAUcTdOO1YabSwSW4kqYfO2KsVK5MPTCiqwWBn8z1qCU2gN
	 +5NbSfdunXQ8BczDHSTlbQR1JXCOWI3nRuO2PmiOzHBgNhIlg9s0w86J5He2vVYr5zQsk
	 6DaKX3IX9voaNgHu3DDKnxB8e8+jJr8h9hlPIlerm5J3u3q9u6cwfCTmqa5t36RdQBktD
	 9KPXyd68qcAeQBj5Vrem0xBdbZ28RxkpubwpZwsRxwvO5FazxA2RBUqcP8olXLQzDyA6s
	 eLKumITpp4CmdalNpM7Z++ZQXyKvg9Zs68zFz0nA4O32Gd5vnj/k47tRC0kK/oGdyBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="a/5ysrIf";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gg1QQssh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51614606A32F
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 13:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51614606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a/5ysrIf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gg1QQssh
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGQxT3730634
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 13:44:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hSAp/31TYmxrX+AROaXiQFdfmQWyd+mB9f0NzOThH+U=; b=a/5ysrIfu3Xb2y79
	rCmf1H3neVTZ5HqBUpFaO88Of7cKWfAxW3Jop/S+iO2xdVRBfOiWaAGfUby/ET2L
	DHUpHlfMP/mV5+ESeYN+uBY0llcCqSh629ORzi2bnrdpGxOA9F2JVH0asSIz3r6Z
	/oiQK+j58CWG9XdeZds+N8DHd0reEUkHeo8BbS03zba/Z/bj0K0nNXlMr3An6ITQ
	eR5ovUM4oiDdogszT8SOreTetoQzffjCPd9GqbD7n12O+pnLAcBUeB4seV2bjGTf
	HyWlz9TwKuTgvJ8Frs1bZoCkmV4RE9EECk1STJ8dIMRIQFdWpY9cvy5mX6m7igxA
	oBzXJg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y7a4df-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 13:44:44 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5476f5bd009so45198171cf.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 05:44:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796305483; x=1796910283; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hSAp/31TYmxrX+AROaXiQFdfmQWyd+mB9f0NzOThH+U=;
        b=gg1QQsshFKmc1sq/f2VuVMT32j5IwasALLPJNw2uCvdCow/LCgzVzu05/Ivx7yS5Zw
         6cK0cKWG9tUAH34uVsh8d8UoU5veS7BOOBjP9Smx9HiZQv61dC3YXghH6CTZ2Mud3SQI
         ePgbjy1sbQuuyRKI9tV3AJ45koLOUKUJda0b1LZN9VwNU0PuNZIYKXLqtnXxnRygg/9h
         bm6AVv76yzFqKsc3JXWe4fdtp2fkR/4uxskAmy5xY5g41/dp4W6TDpq8X5yF5cceipVO
         osyO4EcIp/zRJOd3EbeQlHSTFCWclzel3sDsDK5bR+wpy7sMRk89VXU52n9PQc6tI6O8
         Z25g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305483; x=1796910283;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hSAp/31TYmxrX+AROaXiQFdfmQWyd+mB9f0NzOThH+U=;
        b=pbGbdZ4+EMQWK5VN637EFbPAmj5Z2qJJ65EGovXlxrMFGoKjdZZsebIfUonrjMhMEn
         +Rr51f/zeaydiytulQkCmfbTk2Cvnm2hTkKn7WoLBjeBXBvJLEvKO7OPASxYAM9GNR0v
         8jRSrIBFFI8+7zIVSLsfdnnhbC1Ure/P+8DGrG9AMETFgOrHut7yKnyHGkz4Fx9WYfaz
         ZgBqoPy6ZQdsVj5z0oy5T0bJBowqATyW5AA4qKygv6ac/13dgiCflbX/GPqeyKOs+NhE
         aMK0EdFPF3jstcxoNxJuATd3UafMOiQetbMUidUZC+JRjxaSvp42DZq8FRhXe5UeZWnQ
         J1sQ==
X-Forwarded-Encrypted: i=1; AL+hErGToKRSXpTnWMWENXFQInFl7C4UC6HqraV35ZEjSWZKPV+qmHOIoY4zxh03XKM29RSuhF0kKPd09z+N@vger.kernel.org
X-Gm-Message-State: APuU4Z99sU+Fh6HfDCqkhJmFjGotfRUinp6gFa+DSdRtVM3JXHLOPyvQ
	rpHZ3f3UTB15v2iJ+hIyxGv11MjagwQ4YafyFkFsTtoe9ek45Sc2/yh0/0M9ZjATmudTTFQhhyy
	vKOLiYSve1n/+K/w+bQMOFAT7OUm5dpk8/htvTfJGfqGpqGKjP23DEs8JzfX/k6pO
X-Gm-Gg: AZFdTZcG4kx3pmO2o3G0Y/2zKU7fefW1pTUF09gRdPBFzIXEkbu2O4aqWJTcPfngnJ0
	+IYkgCFRevNvO8xPOkHwyZnIttk7wAy15lqwn2Mjemg+trIfva/D+8zVyOMC80S8NYP5R97ajr1
	g5+cv3q4IkV784xhFAgGkD4OFx3YAxj7Tzm7oxnzYoenRfWzfatXuhACbNNPR0vRg0VUyHMxN7a
	e/byHbwkTNAEOhXXLB+CNc2UMPg+p351ejNIVvTtGDbHV0zCCCn6MCGF7LjCWxYKRjvuZp1HCVZ
	x+nnndkElJYphoZFf66vaRBJoT2chWUX8MgAS95VnyT3JjeAnBlz1cVUNJBNjPRM3AEpNvFUn2q
	0logXuXUoeC+u2+5yLnqBYeWVJIAX39HcENG83PR+jg9+nWIPJyNl9V1L/6CzMpoD0JfG3w==
X-Received: by 2002:a05:620a:2315:20b0:945:c5b3:6356 with SMTP id af79cd13be357-94a745a82a0mr265449985a.2.1796305483376;
        Thu, 03 Dec 2026 05:44:43 -0800 (PST)
X-Received: by 2002:a05:620a:2315:20b0:945:c5b3:6356 with SMTP id af79cd13be357-94a745a82a0mr265446685a.2.1796305482940;
        Thu, 03 Dec 2026 05:44:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370e8ad0sm17323388a12.18.2026.12.03.05.44.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:44:42 -0800 (PST)
Message-ID: <71c1a404-f66c-45d3-9755-0c6b7faf44a5@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:44:39 +0100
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
Subject: Re: [PATCH 3/6] arm64: dts: qcom: pmi632: Add LCDB regulator node
To: Val Packett <val@packett.cool>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
        Michael McAllister <me@michaelmcallister.org>,
        Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli"
 <gpiccoli@igalia.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, ~postmarketos/upstreaming@lists.sr.ht,
        linux-kernel@vger.kernel.org
References: <20261109221453.658316-1-val@packett.cool>
 <20261109221453.658316-4-val@packett.cool>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261109221453.658316-4-val@packett.cool>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX7SKmUv1EFmsK
 QD2Xejd7gox+Nbu+/4xeauAEHPBfxdwhvkuQ6T/TaPobPbD1ZIH87ht6jSwqa8MSUexUJucA2JZ
 pb0Tzrg/Gz1DIM3RtmVhMYP8tpyAC1l8NCuPZLo0kn/ZFnnh3YB+GmTO95U+cgdvGjnWSE5xy1q
 3b8uhC+f47wqtzFGrfvYgkUEReHAyFxB4bAW2/gJfCLE8bWWYpDBsVYwkNXjywpmBumlyY88lsS
 lk+3/K3Hy0rmOgZ+X/XqQrFKTl9gfcppN1jqT/9DScBf3BX1xFCthkyF+k7Gdbf6lkJD0OGYJ39
 JBDEG57gvw4N0Uah3lfv6rK6Y0GIy471TnFqiDwTuO1a40X7etUhbCvtVDUtZbcBx/oIW6JtjEN
 UMuz+zczLg16N0SKewXdrCQds1yWWBSbBh3gMuSfDn+yHoafiy8i39L5VhY/PXIbzFMr/a5SjMy
 c/5ze9N2Sb25+a6VlcQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX8AHwiKEiCuUx
 b2KBN7HXoaijCxyW1uM4kYBjNd09KBKmxN1qf4+qWFxNQjMWSgBvTsSlTLkw+D19kKDLhkenGev
 BZ5c2cvy3pSCkVanVKecBTY4g9hyChQ=
X-Proofpoint-ORIG-GUID: CVZlVOUy0YRMyOJeL0NlI3HCW4Ba78pF
X-Proofpoint-GUID: CVZlVOUy0YRMyOJeL0NlI3HCW4Ba78pF
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b11724c cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=p79D37Q4YYVdUAewaoMA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030054

On 11/9/26 11:14 PM, Val Packett wrote:
> Describe the LCD bias regulators provided by the PMI632. The ldo/ncp
> nodes are left blank to let the device trees fill in the voltages.
> 
> Signed-off-by: Val Packett <val@packett.cool>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
