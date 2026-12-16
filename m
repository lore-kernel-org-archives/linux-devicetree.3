Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413208;
	b=VE158XLP6QaGoMlcbqUbjV3xpVqBVO82AkmTGdGE9EkHu027NicGlo/JJVmVd4AXCleS
	 FUr8Z3tyMQyz85MjAaXcsoWIyzN3Tq5cafzLwkJ61+0IqBVXkfHCCOsi57l8hlGU0Eg3e
	 M+9z82/SO73sDPzdTk23Qt0xRsndPxRB+5jSY9c8LfOhw8mDXC0vKzgRxB0LjFfzgjxP0
	 JgKiz2RRqvzIJvEt1796th8RNd3n7yxb/amIVFI5ZuDGlgLjkwPIsSAXxGTOI90tcQTcO
	 M2gNfsL+oHHd6iR0k5bck1AYt95OeJn9hEpgWjPPXECgZ7JP5qDS2BMbr5r8MNqxO+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413208;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/Tv8pbgG4o3OuVr7Q1t7p5eQCN13tQ3iZi0q9rFrRaI=;
	b=AxfA5zkS3y6qt0nyrT2NMfI54qwPsCMByRgnseOU1C3YStHUBy+nwT2E0NWlmro50QIZ
	 8LNOpkrya1usmSHiredwz7M8fycizJsR58CgWD0q+0Aj9MkX5P3HSr8s6vFsqMPjcN3VM
	 eWqshx+alvjzYUp20I0qD9bqIvlGlBIfFL79Nb5e8HU+b55UeQsHGMa8440hymaVkm1et
	 lZ/1nalaT5vDBy106Rk7K1wIL2HwBmRMcCabXpJIJqrC7GBXaFw3jx4em2bxU5JhJfz3Z
	 qMozH8i3Yb91S5tPCu/eIXWecdWtmE6tW4UcKxQCKJi7twLs1cqEZ4AYkM5PPtjj1Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="R7/FLzLQ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UbrSe+z3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD563606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:26:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD563606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R7/FLzLQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UbrSe+z3
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BxoH939807
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:26:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/Tv8pbgG4o3OuVr7Q1t7p5eQCN13tQ3iZi0q9rFrRaI=; b=R7/FLzLQaUtmoIKT
	KZ4pExX5j89hoyVo9tjoDvrWWVug/gWDvqnbW8AY3PH2kx75NZwMQbaqOnexnVdS
	rdRdMy1FIxSsJq+RN0AfudWzBO9e7SDkgWG8e99/dr5XiHS9fRNyXF/XSMw0z01Y
	rrh9SkKx2fQEJh8xJ3DjqZt+VA+RRiR7r5DecxGksbzFE/Bi0wfG+4v0n4K+f+/K
	gHgZoWspzWAk3dpdG8O1vSO/xZEk+PciK05EcbIbGiR7RRCk8wA2Fcn4tl0upNHk
	jWL4txLAyvERS3KkbjEIHtFFZfgwDSEtgiWEb1XbgWj1/iN2PhCDrOKHwRGreyxW
	I9r7MQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5avhj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:26:47 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f1f1f2ecfso33457285a.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:26:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797413206; x=1798018006; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Tv8pbgG4o3OuVr7Q1t7p5eQCN13tQ3iZi0q9rFrRaI=;
        b=UbrSe+z38LztdPicax+BW7goatPFNkcM2uw011dyb9HktEbSZCCKv4V8YJZQyVafCK
         IjXoBLhMsoOJ33LsO2zKAhCoPqxyH4TBme+9XLNF47hXYt/EV1/P0Wk2tT00s4snDZRt
         LiD7R1UzyFr/ig+7mDqZxI7OgERlB9qQBK/mJD22UlBsPwQQO8csVw/vO2o9yUz85YPg
         whQYCXeDn7vROO5Lc1U89+kFA5DNcD6ZzeXkIdWFSfgltGZUthulCAMmVoxzZsGXAcoe
         oh0cTRYqjsqB0db1T70pajEfocgJ3kjtBmrvQ8c4a+4TRIXs38olO3eossODBZCpqAkq
         yS5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413206; x=1798018006;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Tv8pbgG4o3OuVr7Q1t7p5eQCN13tQ3iZi0q9rFrRaI=;
        b=zJcj4ePD3g+2NR4VBgf/Y3m2FHbSvBdFpa3RyTLT84Te0t0nWSuD36Qm0f0NhJ2WSL
         y7MxqtG5iWXPuFgdAYyX+sQ3K3TP7PLcBgRqDrprpLooAkR0WfBB3OhGUMYocIpLx+ah
         ZIbAqpft4j+INi9yJoZkUwX0yTw8mt1kdlCSyie3h/B80PkkUcmV22McX4oEvZMwEkMp
         wuXqKmB9aiTGoquvz2V8UZOm3+kMgtc310Eszcs6utsIysJomnnOtl7drldQPoab2bB/
         zp5x5H+DlNxLcNKby0qKtEn5urpD7vkR5REumb/EgLJ8Lvi/fgCPFi515T5vDKKvcs8w
         JLXA==
X-Forwarded-Encrypted: i=1; AL+hErFK+eKHJauivBgu7bZ6aEQ2OWD+ri0ZTOXK84tIlqzOwkHuSA7ct5ddqykWjD6uUfOzHO7zS1y4xi5y@vger.kernel.org
X-Gm-Message-State: AB4q+uHqYO54rN7kcgaAWLjRnsq0emEdJPR0yEuQAGczU111aDK1Pum7
	dSpi7fsGgtpaMMSQ96mqPlJLOfEkK1NqZ/E+u+g3Dz07UVbHn6HORUXvi7Qblp54YybEG0pXTgQ
	sWuO1Sr80LMXCL51amz9dUT+kMqzhASL0FJQtMYYyPpW9tJr75URwiJPuMKKm2o/N1kZ++8bJ
X-Gm-Gg: AZFdTZfbbpO18kts+j+S7zuBqaeIVtZ4MsH+A7ddKtIbGMbwXWUIVEluyAJxuqybOHa
	7GS4As+4uqGchQR6NQjrV5PnxVXmY2qCKsCPbzj+FlMaLS08dtRhxI/+BVM+4GC9u+apPBF39vf
	LmdfZeqp6kTebFELe37IVARQBvAQkINU6RsAeifKcACWrWwt0bCEQhqq/Cypt+1LmRUngScRT5w
	zFo09pWIoBrqSBAU2zY0ijgZhrOmSN/6I4v3GAptc3lphsbkRZd7WFkTcHE2+FLoOMRcS8hHGzy
	e3HFLBwxEAhvmY+Q0Ii3nN7EZIOhJ/H65tIcG4ZJjBvl7GGGLW50144BOCGcum1VW6owWIRLpJH
	05CEYA7I4Prn6TiGt5elgyvXjqghWV8hJhR3r0YW50hsolyMIBjhHxz0nd+uthZzkyoPyEodCSv
	5+YxMraw==
X-Received: by 2002:a05:622a:e45c:10b0:55c:b745:bcc5 with SMTP id d75a77b69052e-5603daa0536mr38275641cf.1.1797413206105;
        Wed, 16 Dec 2026 01:26:46 -0800 (PST)
X-Received: by 2002:a05:622a:e45c:10b0:55c:b745:bcc5 with SMTP id d75a77b69052e-5603daa0536mr38275281cf.1.1797413205562;
        Wed, 16 Dec 2026 01:26:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c9986661cbsm422905a12.5.2026.12.16.01.26.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:26:44 -0800 (PST)
Message-ID: <ebccbeef-078f-4d38-a6d9-f960879dc63f@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:26:41 +0100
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
Subject: Re: [PATCH v3 12/18] ARM: dts: qcom: ipq8064-v2.0: use the documented
 tx-deamp-3_5db name
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
 <20261216-msm8974-usb3-v3-12-22f424155c58@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-12-22f424155c58@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX2TOY3eJWuZvP
 TxUJ4qJWlcMJQ7rvelLNGW1yADYswEqmjcRRqDiof/j+uyfFoJ10kRx1AoQldkQMTarIwfnmMVk
 JfzNXIsXuWy51CG5eAdJUFo0TgEbf2g=
X-Proofpoint-GUID: dV5ZjFzoB9As8nbxccolVrUpIAeq2puB
X-Proofpoint-ORIG-GUID: dV5ZjFzoB9As8nbxccolVrUpIAeq2puB
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b225957 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=vH2SS62IRSTP94nrzucA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX1J401VSb9hGg
 ys+UPptPv7LO1MsVOd9g4JOn5wjQtT49E+9ypNtUc/b+TXVBJ94QpCmY+UuUBCehd9Q09QdaQS5
 bUCFmyfVglk8Ep4LAL/HbfVI+AXVWCqjzRKWUyGw5OEkC9jHP4WBuKvDyWHLSOQugE5XxyLwAKL
 aVRdmzit1Iiru8nHwbbGdePB33aNdc9ABhaYec3gFjA7TOKhupCpJ3TlMv8yjgysu48S9MuK/AR
 HpbNaAnxmwEwwaCiSAg3pjfJB9Hx+JsXUCVCHMpveYxnCC8Q5xAyCl/vLyewK6jaATFbBAu7LoL
 yTjzbsAho5kB0ZDeBttyT4sQ3x6SvWHVUEMesGH+51itSHfrwDp+ZIhfFYFXkBZz2eoR3kDm/QZ
 1E7ZhlSpE0we3gItO2B7E/vXOQPgzd9oCfHQid/pr/tNkKHWZSDSA8NFWkzGUmSj8ewGj5ehMh2
 P4FyR1QZk4Hn4M/TXtg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160037

On 12/16/26 1:26 AM, Dmitry Baryshkov wrote:
> The SS PHY nodes set the transmit de-emphasis override using the
> undocumented qcom,tx-deamp_3_5db spelling, which the binding does not
> allow. The driver now parses the documented qcom,tx-deamp-3_5db name.
> 
> Switch to the documented property name.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
