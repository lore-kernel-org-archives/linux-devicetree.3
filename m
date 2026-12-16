Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436456;
	b=XResPK7iCUVKQfC3DC0vNZkZoEuGu8MpQ8XBNXET7nSE6gUutL3XaN2XuJUtGiSjl7kl
	 RNyG1BMol870+FvhzDm4cpSM/XRPnUcgkMT1JEO8pfDiWSJV06vbBhP6rpayroJHG1ZsK
	 nclaHSVPcALTPPazZjHKukuJEmcHp/TllKue6f/oBPzC7Mr5simjln0XmoiZSDDdEBmad
	 N6iq3qvG8yMtbdO6PWBjM7wxpRczKO4t9fHqqNlmGM42RAenVX/HKRfafqTzvevUQJjJz
	 xLQR83c1FCgz5IU0hjH0oGQ0Ft2EaBvnsIPH8psAzVsDaLKm/EqsNgE8KU6j2jNPGiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436456;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Te4YmnQsOIgjIytoMZ2MUHZfaWWCFa2mcBIeAPGIrPI=;
	b=gBqkb8k2AJl3VJalxP6QPW0UF4BGopivr5IIIXjQpog76V1NJ5mnjy4Ny7AwMqWlI3TO
	 udZvmwY1JJcx58JYntJ5TvUGUTN86hSgIkLqmjZBLURZpm84Ykplk13uwF3BfGHJXw+om
	 x08Q6C1f0RE3iK/ihABCeoNdHifPciRqsrexwHLK2Evbfo2kgTNV8L1M2TADRRU2ca2hH
	 /jozfKbrju3bqRqnpfOB4ZjCPv1h1Bu6keacvkudC0sjxtfEA6KTmTG7hhbFCbdWBxjck
	 SQV6hODagA5uJpZeZ4flG3uYE7jjQv3Vf+pmdTOQKWwwIQZIkfx7wVZGTBUj/vPFbuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QolMJ8t1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KvYznmJx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54C0F606A324
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54C0F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QolMJ8t1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KvYznmJx
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpMSq831879
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:54:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Te4YmnQsOIgjIytoMZ2MUHZfaWWCFa2mcBIeAPGIrPI=; b=QolMJ8t1nCDJ3Dm9
	HPrmL0E68jxsf2cH3DruZev8eU4bBhprIYP7K92ihpiV/m1cAlMhXv920IqXQlVo
	M9zgtl8S7RWAAOR9JvJnWjvjcKiH4EAGjwXsIbeiJxLEsjGfCeKK1xJDlj1Y8wPD
	AxzCBOjMFkS12Scrm4MXKUa0cuhyqnYUm9SRDrJ1wxkACRChwqFqwefaJBj9DYUD
	6D9atsd+y2h9eLEUO/euQu/ktykCisfX/PmRBTF4ONVyggO1wwH+u3ozZEwXP1Wr
	KfIScXJvshld8a9QucwiGTSNixixQHbiniQq37E9w/lWL/AgLokhxaukrOndm8Pq
	NGaf8g==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0hgyv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:54:15 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a18a302385so32615241.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:54:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797436454; x=1798041254; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Te4YmnQsOIgjIytoMZ2MUHZfaWWCFa2mcBIeAPGIrPI=;
        b=KvYznmJxs051OfqF0Lwq1eT1n/NWny3Af7rcsBfNlFtfoQjtx9lQypdI5XN2nanuv2
         vfgMgkzG0xdVJYmPiWfY0dEPakvYk/K/O9H1bhFOvooSxy4UBOVX+FD5wDyj9rzgUrQE
         T086oJ7gbMMuHpSdyVRkOFUtdGMB30SjTKFQ4Cz9KRMzPgW4gwPUXI3NQA06H0LSDSib
         WyHqdsxJuPwjheiHpf80a2S2STGv/n+L/NWq6Wzf5rXFj0lXYUjheYW9XQ4Lusshixu1
         PceHeqtYv7F63M7p1GRYWmz5kyyYT+1hbvv2iuo4LfmykGo1ymN+hWGQFhqE2PHAE7/a
         xN9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436454; x=1798041254;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Te4YmnQsOIgjIytoMZ2MUHZfaWWCFa2mcBIeAPGIrPI=;
        b=tu7tvl/I63hXanFI9dndBq62lY+eGb+IVKitn1W6XpW8XlJRUXMcst26sgk8KJCZDt
         KxaPDBbQ4/H14Y0jC2Js9WO17Mgfstl8KQUfZGL6bv3rE6M7NVHjO1LXHQMjFAod+Sxi
         EwzjuHCVq6fIHWWYI+jyU4ssrh6q8hexWSyEk00oOWRJwonD13CQiTtvct8sGJ8MNz3z
         yuvywWyYOL0CpS1xDdlJpVcXqPa5NfaLDWNMeq53+lmQSmvm+e37RFNJz1B5b1PCPkS2
         QwsFYF+6h3o32awenN77ryaRwQ+XoFiE0v+cjWDgBQRIWXsTGuMoCh4S4iPQlYHavjXr
         LOgg==
X-Forwarded-Encrypted: i=1; AL+hErHOEwFIw9rxjF3rfhMY62SBed/vMqmweoH1gk6hH9/HXKilkdqd9BfzmWk1D+oE15mk0YlBxZoFcQEq@vger.kernel.org
X-Gm-Message-State: AB4q+uG51r9eW1WV+QnHv/0JeEjhj9DvJbl3g0gcj6e76k6WRHHw0b9b
	6lQFl9K8G1mxJbuN6Y7r1sDj9rkqqEVSiktCmcsg95bx1T7tG2ivrkQORfMarZYPqZqhvuDD/9p
	xWFN3hm2Sx0v/lc1ewSuqJz9jWBZXvtpeSXkSxSg9oDkZsnWcPgPwCWP5IclgCGiOa/tGNhmz
X-Gm-Gg: AZFdTZfYNWdZmPXfPOAhDLwESrioi8G6+szv1g9fvZ4wL6q2jQqbIb6FIlBNPO/7DSD
	dSxd09+A+PGKnj6iHVXcOTwfwe1SHzfjNSH0+zSbPs0DhPssWjsU2sM8Jfg6/JMoEgxeaON13Xn
	9A5g5x9w27j/pyzHqwDgwLwIdp79m66OAOI5Cahm8k5BL0po+u1jDwpLJRcM4MBOqbN+L+mpIRL
	TqmdKAV031shGX8489WSMfk1bbBwYGNohlgadJc9LSVZvgLjO9Y1k1kw1R+z6X+ObHMAjtVd4FU
	lIN/1WmKtZlw02MXjtHfX0oilSFMEo7ouafL8DGNa5m/8yTjMFmBOd0a0yyE/wgr0KQD16FIDXT
	DkU26G3CH0H+mZIoEibug5/qJSjNjWt83RBO5B+4CRk6613TfCX3s8T8L53hRRqkdLDLAJsY58N
	CXQyWkqg==
X-Received: by 2002:a05:6102:8544:20b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7dbd01f2046mr1432738137.3.1797436454289;
        Wed, 16 Dec 2026 07:54:14 -0800 (PST)
X-Received: by 2002:a05:6102:8544:20b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7dbd01f2046mr1432716137.3.1797436453696;
        Wed, 16 Dec 2026 07:54:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805651f22sm2038310a12.8.2026.12.16.07.54.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:54:12 -0800 (PST)
Message-ID: <8457878d-c714-467d-9dc8-5874f2161fcf@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:54:10 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: sc8180x: add Iris video codec node
To: robertijtsma@gmail.com, Bryan O'Donoghue <bod@kernel.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261207-qcom-iris-sc8180x-v1-0-cea59ec42c95@gmail.com>
 <20261207-qcom-iris-sc8180x-v1-3-cea59ec42c95@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-qcom-iris-sc8180x-v1-3-cea59ec42c95@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: JrJdiRuWu9pq2MLUKl5TWL6C7lRiekIr
X-Proofpoint-GUID: JrJdiRuWu9pq2MLUKl5TWL6C7lRiekIr
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b22b427 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=3D_ubbPd19lvo0P7JR4A:9
 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MyBTYWx0ZWRfX6o//P9Lrt0zP
 ikRHVdWruSC5ST8TYo3EvyUBWbieVaNXVLuO/fGBqxFxO6GREdQBMF5F1xvJ1wI7JVuco3qxTIk
 0/DGhLXb7qm5YDAmfxB/pQp2xVFc+qg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MyBTYWx0ZWRfX6Cr7Yb66XLxp
 2JzQ/v94KKEitvM/c+LV76+ki87rLM5Xw3jil+TNWoWPPgfl0j733aRZB351mGnzF4xJv9irQKV
 IWnoGthLw4yEeUbE+mHUOJtvzFGICxoxc9Wm7wutn42udO2lUvGA4L1BhF+FHz7cxY2PaVsa3nw
 og+jZJxwbcd7H4tBxwR9ApKVADCD+g3WemthcAhAOfjb3Tx6GkosrGOIa5aTM2pEC9dDJXHcsWx
 6dsxAf6oBoDBvhslwJOAZeBSpfW47peyBh0oCZ+C2GWyujpcMPqAjpqHR9DXzcIQ3urbVoKSs4z
 +MpdQiXYghk1Rjd7HplrMfehiOTb2CCXx1Esh7yxA99HunODPuWpLnX/VpIcQALkStlVVp0vrx6
 OF9nY5ZpZtCCPS9Ftt7tc0ZBRLHhLS3Cx8d/k69tRl6HsreP/oc8e1uFouZFkSdvvY9EGRaDGTU
 4PEvAj6aEmszZsxhtig==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160063

On 12/7/26 7:58 PM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add the Iris 1 (VPU 1.0) video encode/decode accelerator node at
> 0x0aa00000 on SC8180X, wired to videocc, gcc, rpmhpd (MX and MMCX OPP
> table spanning 200..533 MHz), interconnects, and apps_smmu (SIDs 0x2300
> and 0x2340).
> 
> Leave the node disabled by default so board device trees can supply
> their board-specific PIL memory-region and signed firmware-name.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---

Because of some hardware.. specifics.. you'll need to incorporate
the following:

https://lore.kernel.org/linux-arm-msm/20261120-vpu_iommu_iova_handling-v7-0-25a771235a7f@oss.qualcomm.com/

but unfortunately this also means we can't take this patch before
and its dependencies land

Konrad
