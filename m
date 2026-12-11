Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981984;
	b=LT7vQwt22DkVdAnjMl8W56gZhTtxgH6uGTD35butFXHOXB+JqxGSgeD9VxjBQlDmGriF
	 AzAXjod/VMRwCd9/Qz9nt27UnG4D08jOT+cTZpeSwGa+/FVxh931PH5ywGhYr2WpvoCw2
	 E6+EYqt7qE8HfA/ZQMFxM8WIhjRIHurGbKN8qP1i3cH5LTqPPlCZICupjxRs7iwk5MD92
	 GhXDRfKYJlXSKy1KyjpMVBsHjSpHk1UHkkjIkatZtogJkpgJXaads706eKiWW2EGY0D1z
	 krTCiOv6+kKglfJQ0CJmXFVO9iqB6VDWo3NIZ7nHRgIMO0ltZ38pLhdn+CEJYFSd5iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981984;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1PZ1Z3n06YW+lUmBDQxzKJ6pz1wO8LcG1MZqfnMgAL8=;
	b=L2EV700z9rR3K8os7RvUsQMMvh0rgBilNL93ZYqxesSX2WWCjpHZuW/Avegdy4H8YpzD
	 TwO1MIDzL/LXvtJ2lcsV4BIwW+cV6DYwtAt6hSIw9ytd8UzIopv0MaMKn56YVWHz/OOTO
	 i5T+vN0OvhuSkSX8RNEIhB8PL4UMTAHVdEWJeUlg1hOQz0XMoeZO/Eup5+kL8H2AxVBr+
	 deR3XaUBfHS7nZuDC5H6CciV5ShF+1rG3OHdZfZKSGaKZV10WWNqhkOs3TJl5IkD4ztcu
	 c8/xyy5IsQlKwpT81D+6b1xi18clOWeKhPWRa3gk2m7jyhvPvNBmRSFvNIaI0K3C44A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DUb7oxn8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kU2T7FOO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 098B0606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:39:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 098B0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DUb7oxn8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kU2T7FOO
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pRMt3405958
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:39:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1PZ1Z3n06YW+lUmBDQxzKJ6pz1wO8LcG1MZqfnMgAL8=; b=DUb7oxn8V9OSxrBl
	vEXmDhtoXNzASFb9YmhjFXgjalckIjGexDGp50nfvPFQDmlTb+2Nee85DvA2K3sx
	YFrQg2ORsajTOfFWTrpPJ8HvvOMpFymTPpyCC7BIaLaaRxy22xVjMAqOlCmL8yPQ
	7m3VAru8bDkjwRJebeVv2BDDSbG3XxqIzdGug/4L368RU9F6faHWhFB6MZ4vahvc
	pcK4hGjJmzAcZ4Z42OIr9pTdqCKL9svasfLCrf4qWJlFu4NIEsv5yxshu0+KfmQ5
	qmI12G9z65s64UMhKsHZYdHRELQsHT+piwCZ6K9DB6qIMPs1DzVD2MsbezCyUkfp
	dVohNQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xb9xku-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:39:43 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94964828890so17875885a.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 01:39:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796981982; x=1797586782; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1PZ1Z3n06YW+lUmBDQxzKJ6pz1wO8LcG1MZqfnMgAL8=;
        b=kU2T7FOOFiX3trD4dLv9YhQ4WDo9efplol2gi0BDeIQbcMOQHiC0zqyS6+z83WirgC
         rlVs1A/Ilbi2VQ6b752P9Wz30q0My+BzHIcg4DiJ99HJbEa182JVXXK33DhB+/z7ttgr
         vqnnKsufiGeAR7a2keV5kTIXg2bVjgvtxXIZS2XXSY7r2/qrB+G74QW1PGCxbyTOLuSn
         NtHXkjHXjxCo9TqY6K/K2UsMsUDBo++O5dbpGZm44z3CshzXWWS3Z6EJusOVrqMDseBx
         a7O8BzmkNAEjPAWz8R4RFFcMrRldzHZuMf2kD0dXH75qQei9NiOHG4wIhpKvIeSHQNyU
         InEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981982; x=1797586782;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1PZ1Z3n06YW+lUmBDQxzKJ6pz1wO8LcG1MZqfnMgAL8=;
        b=UB3jGwIrgCClAPTBPIGl1xZaybL6Zohgqo6oL/3qKntNkWWnLKtxVMmLb2UA5tu4T0
         5g5PFnRBIHZJtaC29X5ogKgeg+gLg4GwdfLn19YoQZCIPoUQaIjM1PWDH/hqSVV6/dS1
         FlbYXLiOtRfIiUtBHVPhdm2i4JqqXpvhTer1hPr4t0/1CEOLAHGUnvq0hMYha4izeNMl
         8+2tCmYLXPs/AftXZQo3GPHPddpdqvBDW+o810skAK1BXRxT4QbIPDxuobgqRtyQcJrN
         X9x8J8iGUIi+OaR297bX9KYFOs6Iwd5HTxL/o/yFEsp6Dm3UR9BFPLykizonno2Z9Ub4
         srtg==
X-Forwarded-Encrypted: i=1; AL+hErHliDzVvuM9DgTPokks7otnbSTEkzmN1MEXEf4Ocu0/85ANQmaZ8FeWYchUfiBFm9wzQlQ6K9a3FtDM@vger.kernel.org
X-Gm-Message-State: APuU4Z9DsWBHqLt066EzlG6lW/v4dJBvev1mfpfnj7jtDLwhbxT1fXDV
	gaAxLYv1ChSnymTvnbcC1qjVIqoh8Mbcg/85MspBOGFQ2guQT91DFp9bLKPQO5PFyfUSlut+QNT
	FVE9k9gRZlQA8qT8Spw86wV0Ursnl23atA3zol5nw2OZlV/LLnCdpKWXvlq/jcdl/O52pFWfU
X-Gm-Gg: AZFdTZdTG1NlLgLZ06GwM5GSD4UlV22MYmsMb7Iyi8x5CmNwXzUz1Y3Aq3NTNSWTnyd
	W5wrzUZz9Yd/a84Fp/HHixXpE0I49bvXBiYlcCMYaRZL3U1YSep60Igszj0n8aJBBN0dYyP8R68
	reQqtrVqCb5vfiQbHp53Qo8IaYrePZD2qa2Ja9X4pyKESXzcqctehHALR+rYDC8BEEZxg1a/3i1
	7+WoQju80Sg43j/RmmedHtjxTc7MTqViyd9KSV+c2DmcCG9W/bKiOgoxVkqMqzrvAF0G2SHlygt
	cCbW2Ayq0fzeovxGIqFB3rPtz/Lux9manzSOICmlh1GirCrEIfZsIk/KDzii60Qd3nOwJZMMrND
	o/ApoRJvVtGhXAP+7/uHA9d2dKX/8HdRsb3fSruf0vw/q77b3vbY+oRyeoktLN40dMgrgNFA=
X-Received: by 2002:a05:620a:3992:b0:949:821d:98 with SMTP id af79cd13be357-94ae6de007bmr275552985a.4.1796981982264;
        Fri, 11 Dec 2026 01:39:42 -0800 (PST)
X-Received: by 2002:a05:620a:3992:b0:949:821d:98 with SMTP id af79cd13be357-94ae6de007bmr275549985a.4.1796981981767;
        Fri, 11 Dec 2026 01:39:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d094f9bcsm61336766b.13.2026.12.11.01.39.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:39:41 -0800 (PST)
Message-ID: <c12afc63-f3ca-49d5-af9a-1002904512f9@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:39:38 +0100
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
Subject: Re: [PATCH 2/2] phy: qcom: qusb2: Add charger detection support
To: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261111-shikra-qusb2-charger-det-v1-0-5a9d919c66b5@oss.qualcomm.com>
 <20261111-shikra-qusb2-charger-det-v1-2-5a9d919c66b5@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261111-shikra-qusb2-charger-det-v1-2-5a9d919c66b5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Qqi9DDvnCXajgZ6Y3YW1DrC2NU5_LRDs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzOCBTYWx0ZWRfX5MWHBV6+54sH
 NapEyXtiHq8yQvfXkuGEjIwVXh9orqUwRPSaud7sVNRHYjXp60Hv5Ulj7HRKy5OGUJdBXA/dORR
 nzgbgPVghar37DMe++7gGVrMQ/tpnGVgpfZ+htzkh7ePsxAbiV+STO3SRjuS/kvUzL9X0S4BOf1
 06CzohrbYRwUwXTBUufKQ/41jkaOn8il9kswEEIY9W/LjrCAb6NiIfkHWJPSbgXi0iQhkbf5FxB
 yb5ttKcVzC6pNJLGcWm00tACjF5Oou1CtAuZBZWPMflgeEyf6Jp7DNXh2BI+CrJQSet9J6KJmhd
 dO36Q7u5q9EDFY1pb8IdBld616tOQBhAhHPT2ovNbs2xgsVRG5dzXe2edmggy0qQLC8eVx8WD+6
 ko/HU4tJMY2sevB1C486gREqMb2jwkUryZ8ANFpPeXWmh2JQsOkPltofmBkJFmrmqUgI/uhw1Wv
 YyJzNLpoFW4JYsNeicA==
X-Proofpoint-GUID: Qqi9DDvnCXajgZ6Y3YW1DrC2NU5_LRDs
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1bc4df cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=YkjW1BJgwhKH7OCeRfUA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzOCBTYWx0ZWRfX0xnWTRfDfCPC
 O+jX8Bcxwy+hFURsdvfRXrL5yl2xNbu9aefu3+Syo9MiZpFJWBBzeHMPuotUIm8SdX8snJy4uLu
 aqumzstTnR9yEpftpTrxIao8B8nJ+Nc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110038

On 11/11/26 6:31 PM, Krishna Kurapati wrote:
> QUSB2 Phy is capable of performing BC.1.2 Charger detection by controlling
> the dp/dm lines. On platforms where the PMIC isn't capable of performing
> charger detection, the responsibility is delegated to the phy.
> 
> On Shikra CQM/CQS platforms, the PM4125 relies on QUSB2 Phy to perform
> charger detection. As part of this, the following changes are being done:

[...]

> +static int qusb_phy_notify_charger(struct qusb2_phy *qphy,
> +					enum power_supply_usb_type charger_type)
> +{
> +	union power_supply_propval pval = {0};
> +
> +	if (!qphy->usb_psy) {
> +		qphy->usb_psy = power_supply_get_by_name("pm4125-charger");

Huge "no", this must be conveyed through DT by a phandle reference

Konrad
