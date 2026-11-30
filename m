Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026699;
	b=DAWZClZODqaOn5h0rcGe3R8hoFtI0sFduLoSHwX1XdoyD2MOF9x9gqeptcXbrE6CebW4
	 Ul5zDxrIX07+Fm2D465KAEn8xO+1DCi20NptAxCLxPowczOvqbTooBgUbUaAl6dH9mXWa
	 dAXlK8EjzcyrS1oMrrYaay8DZhwKxtdSwKpccENi21uNZG2FmZh8pTeyoVHpD05ac6pqB
	 m8OOmiUOfDi6yw59+fO1HtYA8e17SmaCz65MnLy+pQJoobdVaZ/ipQY7ZcQbtE1bI/2TB
	 NkBSO7k17RSOKZ9iKzyGJzPmRlr+geh0aNKm/SrGMiXnGtDPqSaueJgjaJwNvr2BZdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026699;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UPW2eNiQvKGl1ch/U8tQOzmjrGqxIVIm6oH/I2M0TUk=;
	b=5Z9ZSkNPqF/lFyc1nA1jbjTc6fIrQjKh1jpKdMuuiW1dxXcHGdisOREbr8p6bA5MS/g8
	 9WfTXtVcZrlpyRUE9bCcqFnDe1FbmnFiybrQHA1gYAVhsNyiK/renE64d+2EKRIUMpD3B
	 CRY8K+WTd3RpZvFU03M+0dy355I3yTY09YYyXPYLHZ6OQ2AkEMO1O4aixUQcea+Oh6L3j
	 gOZEwKX4a/F1lVUJyxwlMe0w4956uvY8tH3TjXCJEq5atuP7S+j41iNVT8O91ma7U9mRs
	 AVRoNsLAFsTdHk+j26qspqO0fp0diiUCdmaAaxvHa/HTAUsDZj69HZtyCeGdF6SHbDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fNi5vLcx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D65DEGlb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED7A606A325
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 08:18:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BED7A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fNi5vLcx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D65DEGlb
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GOph2449070
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 08:18:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UPW2eNiQvKGl1ch/U8tQOzmjrGqxIVIm6oH/I2M0TUk=; b=fNi5vLcxR2FDzzkh
	/r7Qri1jCIau+Bj1/W6biCbJCQ+ZWgQx/5tjG/5NMDWpVKRENt7KT4v27tlT3RZA
	Qmo2MM+6heoUkvScGbSGR3+wSmC7DuCVkvS3TT9JmgTCYpq99amQdJs/3lNDqA/t
	D9hoVon1+lfrsreIq1kqZg/As0pn5F4S9YuUU53302EBvXrF+KytkwlG0w9kQoJo
	ZgmX7VGuE1+WFIF0N4CD1DzzZr5hOjpQ7AX1hcEr5106yzLFTlIGo4kuCFrQCaKl
	0v+ziWMNljX9pA6q9jTM7/jHdJs5SMAnE/j41H6LJA3XpEN+tBtsBtYnDhVNqgMG
	Mr5Yhw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qpgmvc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 08:18:17 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-550b1b21674so22880601cf.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 00:18:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796026697; x=1796631497; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UPW2eNiQvKGl1ch/U8tQOzmjrGqxIVIm6oH/I2M0TUk=;
        b=D65DEGlbNn5fnW8ZKzDRnzFQaZWF6y0kHO2BG77hwOoaxaX6pJm0fOexBT1VjwrHaA
         FN7jt+9z170+WV+oGmb4NrU5M5W+OCaHmUnmYcsNtbhy6Q+TqC+8GY1Hd90FWKuN4P7K
         fuenSBqv8JFZwKkoo/nayzcfB1RxWAzhY9Tq9KpMJaX61fRxSi420Tn5kaoIAwtYIpCo
         YBGR0DqUbtzqAH1gyv3GMMbPS3KxBsvjqgU3tGEnTCsA1pkbJp7/hYydTIUbGskWHF4M
         TmqLP1co1LlYDpjhZ3JdJ6O4zqHtyakU1OMOUf43INJIJp1eHXIIWxNsdfcNeacmNn+k
         ik3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026697; x=1796631497;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UPW2eNiQvKGl1ch/U8tQOzmjrGqxIVIm6oH/I2M0TUk=;
        b=UkgOze3wJSAdCBv8skt0gi6VAgMnPX6+JPNR1sGnuGmsnkvRyzr+lLdIqLHVxm/ag4
         191XaBVKzPAX5dq2OglvOA5DiLl7gWCdzNJHMCmT1Nntz8gZWMgZLOgd312i8Evc8j9Z
         V4Ma+tYD+uwxmXholk+5Ji3f8ZhXiDJv5tfVNcERdRQXNtawlDaTARLYM/TxRVveTETc
         wBzKyAT1LQaEHVSwXzXs6Y4J2Z/4xTjD2wI4+3hy5cNMai/PCrmrgLEDsbJgbFjngOwb
         8cLCorYDinhtLxxMcbXm+LTxrr7qFY6cgEBSw/LQzP7j7aSUwwVxpPOiI7sikEijm8fV
         EeUQ==
X-Forwarded-Encrypted: i=1; AL+hErGJ0lNcky/2X9kfoezgfHEjQwPq3jO+7tWNc2ang5ry8JS9BCG4HmC5VgKAVtRXVLyS/0HadgAxNkiG@vger.kernel.org
X-Gm-Message-State: APuU4Z/Hl+StASrJF7lIY4z3Vcxc9iKwtSl0tp6aGPL0F6kPNWMA+knr
	T6mg5YUrJioMeOmLDv3SWZF1O39PFjecRMxxIs61XWWQw7qTHPam00Hrd9OrEDhH/yaEnq1yqUr
	Ek+sn1hIU5ip2bwux03B1qKJA+YpiKlDr1EZTpb3xOd9iWiCf+mm82yImyjMwUL4Y
X-Gm-Gg: AZFdTZcJz7/xT3wkOwWzJHynLdWCQg5FIV/fgZ2vsW3mhC23R1CiFrBmnUixGaa0AJX
	f3F4nhd1b20Xq9daBqqwBzLbETND9iv730ffFSdPC8dYzYafIAzxpO5YKfWT98bXVd7wuuUEShi
	t30LV3H+y7XUigOaEXApycfjlyKSHzVzJ/jW9rq4YuxLLNy4XU6IHbsGAryEXXJfPmffK5mJcvp
	VxOV8+wtrD3nw+bZByaelY2osy5iE/UMUJs7IHmRU6wg4QjPinjNyX8m1lunrBfnacLFhG5ktW+
	M0QvKlAg57Mb4ojLfCTCt4uBZE3fN4/b2wTDnzxL5uWcqriSQ+F+FdJM4NENYXT4Ra5jb3oRZJ1
	JEcgHGH2bBOWL8hfWM1Q4TA59kxzIk8+5k9r1luk/CLZnrQrdSZqdFOzrFdVIhTaqEE7MLN0=
X-Received: by 2002:a05:620a:6e93:10b0:949:7fd2:6758 with SMTP id af79cd13be357-949ba68c353mr5505916385a.0.1796026697113;
        Mon, 30 Nov 2026 00:18:17 -0800 (PST)
X-Received: by 2002:a05:620a:6e93:10b0:949:7fd2:6758 with SMTP id af79cd13be357-949ba68c353mr5505912685a.0.1796026696620;
        Mon, 30 Nov 2026 00:18:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aeabdcbsm1121585266b.46.2026.11.30.00.18.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:18:15 -0800 (PST)
Message-ID: <a1be0112-fe1e-4b50-9015-9e28916bd104@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:18:14 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: mahua-qcb: Enable UFS
To: Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        nitin.rawat@oss.qualcomm.com
References: <20261129-mahua-qcb-ufs-changes-v1-1-776a9d69ee64@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261129-mahua-qcb-ufs-changes-v1-1-776a9d69ee64@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Es0UNQYEVm3JxdyNhhqHRNyJ3N_125Sk
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d3149 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=JRsHcJSexzy3RAu9QJcA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX90UTrTTJfPaH
 APa5i/ngWz8D/asBZoP5SFpjsaZVguED99NW4ybfiFnTBomg20s+yWELlk0I82/LYzxQZGyoz5P
 +J2Az9xowYNny5YJf17Wqh2mLavDn3c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfXz6Q6YMe9x6nU
 e94H6KY5l2/4jc0eKBhjoDLpE5fsDy4AlgbYkbWrOeETn9M9+md2YOeqi4VYh+2prX+ed9ugSmF
 m1uEjs6ks+dO2Ce/Wxmg+1f30xtmjN9Wh8z6eh4PetHwbevHUQO2Eb01ILyhtlCkPYlxj4IjS4M
 xMfdBH4FkCR16qIClqmQb8hqzUiteGXRB1xhUuaQftrHQC5HQ/w3MUr9EL9MdmyKcq0YGmdQzbq
 t3NbJi34cgHKpDbAuXT0HwVcoKuXtWGBj+mCpo5xunnaH52U2TA6Rn1vO/sTRBUGtsn4gRte0QP
 8KXsN5AxRA/tBJFjJ13bnso14rDlJ3t4DLAh+nRvgJ30BatZ+KdONNo/uSEH0yhbfW3zPt6mzQa
 XoMBlXa49vVjhOOaVbFKOjgaRM/2EfcOv8/cYn9V0kJE00GKkFIyTKCMceQDTGxEL4QJOVy/OYz
 8LODrQOUGeITf/n0kZg==
X-Proofpoint-GUID: Es0UNQYEVm3JxdyNhhqHRNyJ3N_125Sk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300032

On 11/29/26 9:09 AM, Pradeep P V K wrote:
> Enable UFS for mahua-qcb board.
> 
> Signed-off-by: Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>
> ---

Why only on the Mahua QCB specifically?

$ head arch/arm64/boot/dts/qcom/mahua-qcb.dts
// SPDX-License-Identifier: BSD-3-Clause
/*
 * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
 */

/dts-v1/;

#include "mahua.dtsi"
#include "glymur-qcb.dtsi" <----


Konrad
