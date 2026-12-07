Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640187;
	b=Lj7qbo+t/jE8To+69gT1Ahvsc+NbUGflkdXlag0AjVWIyNTbYd/oE/h8/GZbabYl9vTV
	 Kevlwbgz8PPdvGfqzQeLn+lE3drJPNFguMer4jjrpTOZ5UX+v60DQ7ZnsPP354y+Vsvhx
	 HtzBhthrjilJ9ruHXrGbyR/JGHtBOAatJ9o065+vObJHmGjznOb4prFGcwQpm+0sH+/3Q
	 yDwwMA4/EnVP6ndszbc+ZhCceHiAN/BSSH09z3cPeq4BuSk8qJev/XG5CRDJer2L3l6eI
	 C8O+4m/+3Gqca9auoqBVkMqyH35M0urK67kdW5fEEOMBgdj53RwOPectNunz9mAnZ4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640187;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aQ3y3H4Z+g1iP6oYt76XTUnkQnj8bbYqoezdEdUFquM=;
	b=rcEGrKtjAsJnV1rjgiYWtJYE0zmliOEcyMW5AYt+KOTpNk105L6eNn86g0m+D7auCXnA
	 qNp1brZIk3EGDyCUxQNK18WniT6cBQp4FEfR4R/qtXb3NmuBevx+R2Qcnc2BKpLznjo5a
	 883AsWkK9qcpYt7VXH/j76Nq6tyhfuVzkg0fJNZiiMqnuHmEE1cdPpsSXQuQSqkm3c7KC
	 7wDuYkqZESNGGuLXcS1BvqY68MSfldu5IGAY04TRNPjNrhFbIogqe4s4Cgh1gipq4XOpe
	 balCkE3mNhGg0JPfiwX4nUdrTQ61AdyvG3xFg9ykV4cnJWqF0lGfLfsNFfyBWLg0akg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="KHj6S/fd";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ffKbn/0G";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 993E3606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 10:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 993E3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KHj6S/fd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ffKbn/0G
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APvI43779381
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 10:43:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aQ3y3H4Z+g1iP6oYt76XTUnkQnj8bbYqoezdEdUFquM=; b=KHj6S/fdDfMsAHjw
	COdjbi4ocJX0kucIyDSEJiI3Oayf8cV1/v5iFreRA82RvtMso+hXvCe+wTG49tQ2
	vDxAtL2Dbe4gWDa+uni0eqRe/cynUXcHgQlq+HqFMl237uuDQW35yNO2+D4YoIRB
	a66mfbGgefxL/i1UARk4W5tuUEhrbtu266YrJ5q2Ad2Wxrz9TMCV2I7pvEYv7g6Y
	skn6FtFw08jYsOBzJ46KZZ77aPwEj/Lvx7Pf6gn6EG4Hwj59om0cn2HN1saAgLMS
	osdLo0rV537BMShYNsHRuf6l1t4EsmXQrqjcjtjUP6hv/fUpb3kWUhTfpOANrbCI
	nzYfxw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4y5g6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:43:05 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso5863701cf.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 02:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796640185; x=1797244985; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aQ3y3H4Z+g1iP6oYt76XTUnkQnj8bbYqoezdEdUFquM=;
        b=ffKbn/0GsOSQ/1JESGK9WeTxl19zw5k7PLL8+7fcLknVLRCtMfzaV2TMYqBWkffg6r
         95NRECYNXQMZcj2Fw5XxhqsQNnh4itfW2NEYOwwjSkRf9Wo2zgipekhcxFJx2bXrML1h
         cXB1s63QBnPLYo7hi1YIlLO7C07+5VVjqM6C7kvuDbBRvy3FMhhPLLW2d13+fK1v4+M8
         eyVbq1j9AyWYae7J9JcXIp9PXCEXhDP661a2LBmBi0zFICbplDuCVCg3ccT/Kjo2u/JW
         eh7iPywJEo2AOz++iyxLcI1jMldqH1hiqtjIEH21RI4M5Pwdm5fnqJGphmQAkGN79jXZ
         J7Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640185; x=1797244985;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aQ3y3H4Z+g1iP6oYt76XTUnkQnj8bbYqoezdEdUFquM=;
        b=YD+Kvqutoh1F5V24smabczJPvJ0Gg2MsUi3T72Eyv4dAyVrx5exj9qzB4R+aq2VLxS
         rvogog7BRj/zDYDt/u7rmrC3i7TX48H09fhMXnVKNJ+bW0EUur+n7wwciNl6WN/nkwpT
         LNBBOyNnmkBoFDtM2dM2wZ5Wmabsa6ainJ4wArjw9+GfbHzwB9E3VsdeFFq+SkhBhkzX
         f38YnFFhp1WaVyfDd8PuvfkUcfIrdRvPU3ioWqEuPEMmxI+d3BQsrQ+ylyQBmMudLiGx
         aZv29B53OD5n5CHNDGcrqJ8MhtlEf+XHc4EVQVqjubmAjRs52w9Iss03dhwUZufyVIlS
         ZY6w==
X-Forwarded-Encrypted: i=1; AL+hErGLnpnSolplTvSdfa2fvOC1XFbei/DKHfDRPlYuWuQXPc2y99Yh0dbTB+c2O/MndR2ONtQt7i2hozZQ@vger.kernel.org
X-Gm-Message-State: APuU4Z9I1QZCIV7OmEidbJG1XXvrUxJlKMJrmzToQFDi7bzn+lA2DYbP
	LLSZFmO1VR2SbkCmVX3PDMJMEe4QQtJGEOSJjA5XtSGLAys8WX8FaZ9nhixJAUe/8YeM69mvTI/
	SbZbWakjv8PZBcigcKAosZzzaYsxF8I774wJbleZDQVu1n2pud26uGXQMIQwKGH/F
X-Gm-Gg: AZFdTZecCqnQqxvKMy6oZ+jn7w5h/KKGzxdG6x+UPrCi8lKPEea/rscrVbCTRodRg/3
	73WQw2ckXSEhdxl2EzU3yQCRuuhlLD0b3SblaL5m0wYgSwHxhjfRO/EecOf3CVXypAnS/M2d6Us
	JVxuDZQZEdKWXNgiriQn7YK7EhvM49chERYNpQvHXXgQw5BnOeFrrPnooaqUjr1vQ0s2+po806I
	fRsPAKvFZRNPKTtX+09gPVmXzqVpmPs7+da2OIAfaHeJL2tJ+jiYmu0iGr5o8n85J3V39Uc9uMr
	u87ArOgH5NAWw4aRqlxvWBVSYdgIpPe3XNPx4jPKlivWjysBnvAW8OCQwfyH06Dza1MxuZHbBtp
	Qx6320DLOMnRQCMSLrSjUcmbQY3ziwT7ATGRaLObsjls9GUrhmbNEBIIHcuV9EZ/fV2vcEw==
X-Received: by 2002:ac8:67d1:0:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-55e45ebae5bmr110747651cf.0.1796640184887;
        Mon, 07 Dec 2026 02:43:04 -0800 (PST)
X-Received: by 2002:ac8:67d1:0:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-55e45ebae5bmr110747421cf.0.1796640184392;
        Mon, 07 Dec 2026 02:43:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55157e3a1csm208494166b.4.2026.12.07.02.43.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:43:03 -0800 (PST)
Message-ID: <0ef2f152-076e-41cf-98eb-7c705e2a23e6@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:43:02 +0100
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
Subject: Re: [PATCH v2 4/4] arm64: dts: qcom: eliza: Add interconnects to
 camcc
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
 <20261203-camcc-fix-v2-4-9c7616480ce9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-camcc-fix-v2-4-9c7616480ce9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: DIpkg1K-gtCoECjfRJsMNAtWd2VYu3Yh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfXz+NjLsjl8D+9
 5ACucgjJ8f5WJixg0LSs9osrdFZ4xCtnYT7IiwFzwjuz6ifQKVg5Iqz/vNlWrf5FOP/4pID193U
 SxDznjqDKbvIEoWkoJYvJvAZaatZ7KM=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b168db9 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=e_6ESMNieJVN7PYDpIEA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: DIpkg1K-gtCoECjfRJsMNAtWd2VYu3Yh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX28l6Rh9GnuNs
 TdDlLQD+scXpF6FPGxTCa2DSHsco97vAPNgIJUJBDuzr+kduN10xpZN9pRgJy/fg1V/MRB5+s1d
 jYwDbI8/em65ZSzXQjxZVXBFJZ2YJxRSBmN+mq583374hFC2GFervONIzBV0F/FWrHnO4UE8ULu
 Jd/Wy81o2c0soZYW1ZbZaABP2SEbTZAyTkCGrM3AWZkPLWYYLF/TMwmDMyBRDj7Dx41mZ9zan87
 abnnf/MtHozslq6fHWV16Faui3sZMLLQGUU+J7lPsocCk7WMAeqVoUZ0Li8/R+Uuf3doD2CsQtX
 84omN4MMMSwKZ4D5f1gdZLmFc5CBJmMXnX/1KQtqhHlpC46+oTe7kbrovsO0gzp2KKV1c+TVmVO
 PxagdYwR9Io9nJLSiYA0bnZxhYB2z+e7pSYpERAAPs41Px+v2uneuUL/cXVx51bbabEkjhTw5M8
 ywTC68uRauln4HoefOQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070032

On 12/3/26 10:03 AM, Wenmeng Liu wrote:
> Add the interconnect path for the camera clock controller, which is
> needed to keep MMNOC voted for while the TITAN_TOP GDSC is on.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
