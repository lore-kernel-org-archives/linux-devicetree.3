Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986778;
	b=i0t550Hvsp/sUyVoCGWtG8h3C1JrHVoghG3MlrZfpQ49rsYadTS0W4YwSJEJ5Ep8B4MN
	 kpsMtWtOgnnMtYR9Oe57Y4XCT+sN9VmaZ/W4C99hX2+/Jd1Nahv/D103lpk38tsQFkHkk
	 eQ1lQxajusdywDPYcoceEGgJ9VyO+l2mJcyVt/pGUZAyTdI+fIVUvm5cxDW3mbVq+E1ZL
	 iPOk4ajMcvPbdZo85UFg/Edc9A04Yp2ZtQrTSE6tbYuunqryok0AuzEKiWzhRLyiroUG5
	 1QsyvZdUA0A8AJe7iydDAx8wlp8ZXfRaKVcN4CNs/t+XDzKkXr5M29AJ+yzkucJ09Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986778;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=e1evTBEu5CcCdAjuAHDICQ1oQOxVraUsviE44Fce6zg=;
	b=rsItj5SVxCo6fP4v/40K+k3bNnoy1zt47V7mO4dhy+9xtTJrRZ/fGz4B/VqE5U7Hy0RM
	 ZzwsF6AakPKrPf/E2OCMVBJzqUCJDtAciYr0KIqtqKAqifhNSag+XUzQSgHENrGapo0Eg
	 FkKSDMBIjmcD/dOKbPtbHt+e3qePovngnUIV2ldNaua5DbzMsp9nqdviHU4MtVmxRvBoh
	 0iqY60TOAykXrl6aBcZpBXSy8BCspQ0O17gyk1WM2vUDg/kkCRl4UX3+n4zLtskjVffyv
	 jR26w4U8Zy7gNvXKhgzQEb4xE0kpGXbqgax+ewrSUisnicTOR6UMHT9g+5Ak2D/6wMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vl9N3jwN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TSiC977t;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A23F3606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A23F3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vl9N3jwN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TSiC977t
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pSWa2956572
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:59:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	e1evTBEu5CcCdAjuAHDICQ1oQOxVraUsviE44Fce6zg=; b=Vl9N3jwNgVWn+Tup
	eK9Vh+fB+X696Y4pFeA5oEdgXTH+pZI6WpKOlJUs3Nzr+wlrggH+/W3PeOFOYP60
	VMv6WRfEVD707ZKRDfrusPzr7+DgQUJmKk8U2ts9ohRw9XglmdKaU2DDaHM3rOAq
	NuEBtAVxiY4XfKUv8UBIhxpFmHsefb7wct+Zwdw/vIgQrRZtI5o3S0/6j1Okb83L
	uzfnS0tF2Gw+lFl8IthGZEdFu9DvOK6IYjw8at1eSn70Q0sYlrvebrKDzKqFkvln
	RQA9n3D+Ne4HrCwsErG6XpdmV97vcf+Ts2J1pedcA1DpiLjq1WM8WBDkuDrbgx1A
	jBS41A==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw2pbg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:59:36 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d2d54356fso2338001cf.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 02:59:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986776; x=1797591576; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e1evTBEu5CcCdAjuAHDICQ1oQOxVraUsviE44Fce6zg=;
        b=TSiC977tji/S1tlrBrmTwtB1wqNuKy3RQ6inwVMaXPMWAcEZYmH/keQ0XPEZSnABsK
         EgFgVOoj4nYq+2/htZMCKn+DoYI/M6q8eWo6oXttgA3RFf5+aQLgHqtXIV+ok8p5b+nm
         ChVyWig9K+gs51uBENF5BSey7Pd0jvcEEbzLTgtkGwIUqlIGjJx6+gAPMzucY9+8p+bB
         VEsgPP0TJ8HCnNVO5lYUfFzEmyflU2ZykGf9XzbQytz2fHJuPCq8S0mBgqv1MKKBriQh
         w7+B8Zn52zxveHSKqmWs2fCEjMk02Mfo6cleDXZLVtPWlv26MW30gH+fb1eJE28tiqO9
         RxtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986776; x=1797591576;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e1evTBEu5CcCdAjuAHDICQ1oQOxVraUsviE44Fce6zg=;
        b=0iA+p6ElgkCuZJVbU25JGZoWa/s6bIuNHJLQceoBj7ofu7hgtl2UkPMeZcYnNVfMKT
         ensD0swJuTE1Gz7BlJFdLg35YCRwn4QKS2V7fB+Sz57HyvGDeeWA4D+1ggif+SoHGcI/
         yWv8HbvxQNnayyLbmY3p5mZV0kHYczabhLhqxP8QHVRibSHvC0/V7aiMShPl3mLgRfct
         jFbLlW/3ZkEG6oOmCe7V33mkpGkefHXjpzyp67Y2vSoBnRzNZPuPY6KYTLotjBdxEErX
         as513Qwgx122pYRyEom5Afz5Vpwf9vmx997OnAIWVrcm6YMl7hUrHnqyIMXlttEghl8X
         +Ruw==
X-Forwarded-Encrypted: i=1; AL+hErGhMXgA7jNNYcDkPkycf1HmjuHwwGOm9VaAa91gGJ8dof6Qz299w2qcMiyKRpciVsWh42BP6wkoKOpe@vger.kernel.org
X-Gm-Message-State: APuU4Z8bdn6InYbcQG1W7GW2zhvuOPPGdlF2pX7KrYMEbVu7bvMEz46I
	JnLnQEwPqoEKu41XQjAGRd+8cw333r1MGLDiToK3DsZypOAmhSwQO0GH3CajEt4OdOszchm8l2m
	Wj8YUMoDfaQocwGiHsZiOHiR0Q/5TL9o5MNE+22NnhCM4lG9LWP2/M2LxjYqtduzp
X-Gm-Gg: AZFdTZfxQsu+RqYuriAGaGKcIyzVrIHUzYcCVYpyEKfanpRw4JkdywN95gV/pQ9tWpb
	lp0lSRyjphBAMAwUi1BtPCd7ydoywCTGb1V/Mj7O7xTilGOiyEbJiXAKWDFsdCu/phRR7fPK1uA
	EUC5vYO6yStsI0mrSAE1016EyAMgYfHOc2MkIWDU0CNwIEv2KOhZNlzQ72ottzbzvgywShrIQCF
	SNvYhS+Wj3nJqU2D8Yi3C/X44oEFnFzLfjJ36ItfXthzxTWPczpE/qrIUlY37077wC40QcYqMYl
	wYbuhiDGSea8/drycp41N9hIWeAzsR1MQo4tDK7gE9qpppNZdIKtNmFYjPGi1kONz/gnUcalj9o
	ipx/nunoJhJp30km5kovZxCOuRCdr8XwAIg19neKtr2JnSdGRy1hxOGu+R3WQ3eJa0V0bEEU=
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr9673381cf.1.1796986775888;
        Fri, 11 Dec 2026 02:59:35 -0800 (PST)
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr9673061cf.1.1796986775288;
        Fri, 11 Dec 2026 02:59:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d094ff44sm70343166b.26.2026.12.11.02.59.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:59:34 -0800 (PST)
Message-ID: <d4f22ef9-5f52-4ecc-a20a-38408895cc59@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:59:32 +0100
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
Subject: Re: [PATCH 3/5] arm64: dts: qcom: sm8550-xiaomi-ishtar: Supply PM8010
 LDO6 from BOB1
To: zhongyuan026@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261209-upstream-ishtar-dts-fixes-v1-0-361388b8e19c@gmail.com>
 <20261209-upstream-ishtar-dts-fixes-v1-3-361388b8e19c@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-upstream-ishtar-dts-fixes-v1-3-361388b8e19c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX6DPaFxbRa4hQ
 AYy1hPlv9zmyVvJ2sE+cdabKPdiQlYny9vyPbjuivRRoP3R5EXSk+6muAYowKN0Sa0lcK7mdHc3
 jsxX3HhyGHe9iMqjk1XFoW2EGXzyIm/TQVP5l/UrP7BL1PbISjr6H1ijl4H0YM8CgG1FbbkgtQ3
 5p+OnIGJu4eTni8oIpgPWHaGvYsRPv6ZEMUFXFTLfyW5S8+Vzj1YyXpCTWwY3vADiEXyHvsk9gE
 6JBG6tS368rsQi2Ttxb+XX5tfKtGWLR2zmBMvbEZqAbM0Q+cHgX6eBsNvEcfFnol9mAdTvgjQWk
 E97OyPINae/SZFjGNXb79uSjlawmSSHG9d8JRa8ilf5ofuJubMk4Ihynq0uab/qqz0+NG3XbY1S
 5NazyutYbswoKShr9ZTjkVm3NcU4+mNM1JLCxdyR5Ih5pOGnR1QwG4IjHN8SDanjDjIDLusVX2J
 9RxBxaPaej1Rz8WEhjA==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bd798 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=YRXPKOlQMCt6I_PfEFYA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: 6d339ecOhJaUGEn8DTwzaNrPWa0Jt5Jy
X-Proofpoint-GUID: 6d339ecOhJaUGEn8DTwzaNrPWa0Jt5Jy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX81gOweuxE52/
 mIsZtE5gWeViVCcaeIdaLuUO6sE1RCohkStxxMOZFYwqrd2mViOw34dy+MUy7DgeKy3jV6y19KD
 IJOYXSX9uRpSTr1EaxM+lP0EVJXPyTw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

On 12/9/26 7:15 PM, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> LDO6 of the PM8010 at "m" is a PLDO that this board runs at 3.2 V, but
> its vdd-l6 input points at vreg_s6g_1p8, a 1.8 V rail that cannot feed
> it. The other SM8550 boards take the input of a PM8010 LDO6 at 3.2 V
> from BOB1 (and of one at 1.8 V from S6G). Do the same.
> 
> Fixes: d8c28a57051b ("arm64: dts: qcom: Add Xiaomi 13 Ultra")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
