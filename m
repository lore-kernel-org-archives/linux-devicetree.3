Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413692;
	b=sQGPkCThchHPya0dg6N/gzyueugILQrkDNQnRM65WdRNjqvjl3W8QiGjl0A/5Go2FsjB
	 GKcGsGXdBu82xf3xtYCGHTKZ046DwUP+rpSEO9FJUP29qNfQAP7+LqlZ9btBi7m41F/pY
	 G5ofJyx5MiZCPqsaSvgPg4XBpMnB4p4NMk+1riACJO0d4M6X3CEbYk5mWEeTG+T39OaTR
	 KJPiN6J50K5pGNuqrCShV5F6ER280xBvyAVcnDK7BAXTHKWzH9CCYX5dad3w0SgkZfTzo
	 z3QkKN2C0I33tqlfM14Xcqfp2rDmvEvnOPlwvbRMgwdblXOPYacMwzUBWpOGJmQexWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413692;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cB71f0vk8Jj2Tng/14ttLWBPOEn+EVB++4b88MhE550=;
	b=DTgygEDsdmcfzoqHy39xdJuHhXLaJiIKE/4WGnZX3kfTW4Hyn3VgI7YgpC084Moef+uj
	 gT/WO8XDgGD/pkm9MsYcmjw2ZPUeBoB3OgxhvHvRZ7/3hakVEgkVfS8xJWgrBAvKOdWDa
	 0Cvbd32E2NIgMeWkPKdntzdLAyQ4CNZBWKm1aZEvfdNQXC9goFtLLEGqgwZe+m7VYMPWO
	 0M8uXHm0T9K75ONZlrLt3rH3a3WLp9g3/H+BX3KYQqZdMh6ujXIQnG0msPFvlB/SL5n1V
	 dM8j9A92m1gDYXdsmTo6hTqyiXw5xwMqzK2wqzTEycbgXdAsZQ7dGV2aEsIOLOUkiEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RgJZKAdP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OlpRMmul;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D65C606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D65C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RgJZKAdP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OlpRMmul
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BAIa972904
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:34:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cB71f0vk8Jj2Tng/14ttLWBPOEn+EVB++4b88MhE550=; b=RgJZKAdPDb4VrXDu
	Z8oGdJ8zU/LA5e21G4XQnPdoUM0JuP87sWdKSZsprK5BZ7iZGCt58qjsvazwutj0
	g5rv0gcKtnIFROKkoDYNhKsmU6zGfSOSTRv+7YXiao/sQHPqobaQ6CUaL6CWNmbP
	03FsLixQLipavhtXvoYKz3RRTZQ/TWKbT7WGTaPKOZfTSeTfsG4ftRTldCFcVRLd
	UW8litt9u4jsecPqUveAaV+k9HYcopBg2y51KA/W1s3CxZOxtx/6jZtuTklLsQjN
	WwcLIubWS91KB1oRQFJms5+BQdqgeI2BuFs8FojtBsp+G6Yk3Gxxq1UlfIECUheq
	13Ijhw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbqvk175-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:34:51 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-536540909e5so3426401cf.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797413691; x=1798018491; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cB71f0vk8Jj2Tng/14ttLWBPOEn+EVB++4b88MhE550=;
        b=OlpRMmuln0M1KSVsQZXAgDERpZ1a+2avSdFdtMCD6v+WddonmO8t431ep25IExyE6A
         FktOGW9SnlHz69Bd+32rGfyMTbCWYDbmcdZhAlvfVpZpnPrdNHf9rdD7ECUViUlhSv61
         G/9q5MkV+iKdt6Ojp+QHwBRp3dzLXxKe7Lh9Zudrc+3fhoWjoVxQo9SlLwGL8NI/u98N
         gRylR/8rjmJ3wit59Lu2EDTZGwS91lbF0R/UmbWWxFsvBOzvIssrKw2l7aKP3MKRWrCZ
         sUNZ2EWjReOkheUgRkj1v5zbyXYMviF2/wtcxYGuaG9s3+57jPaS0D08Tmxjr3F+LZHP
         GWDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413691; x=1798018491;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cB71f0vk8Jj2Tng/14ttLWBPOEn+EVB++4b88MhE550=;
        b=Hj0exTOXvC6ZvTZr0Ybqmi9SM932Sbm9ouhLXVVwUQrLZzXvw3+ucULZ2s3SDKckSt
         Q0F0/dsNjUYYHt4JF94uOreu4NsQo/RHfnLtN86Q9Zen/rSpoYa/sp2n1D6sgTgUiU31
         Rgotup71oC3lfsvQjpM2bvNEE4RD1e0LheBH9g/Oe13i/9UNT49PgRu4XvrWanX8cGRh
         5I+QWSjL2ftV+lsTkPnUyOvVyGGgK4gKoKIBMpUJm4N6NdS2ibU6Ebn1Ebtn41cbV630
         dHyv5fkjQiHqafahlPCoSTcWzHQ597JFsBrJwH3Dk29e2yierYKB38ZAuDlGhBAyUvq1
         jEtA==
X-Forwarded-Encrypted: i=1; AL+hErFltUPh/fHUMnY4MW88ryX+u11zCFNLlnU6t1lu6s52b0f2Y4WpQv8fEXMsLFJZPikWT948vK+XiW9L@vger.kernel.org
X-Gm-Message-State: AB4q+uGFJxLm3Te/9CCe5BKvFqzxC11xVvh8qr/kVah8RVk+QfZiDK/O
	0aLWIeEcxRuwpeuoA4czmK1BPRcjWIQkvHtKUDG4DI8yGxi+PvBMYFtTLJPSCWpTtEi1QQMB+ko
	Puy0FClx1ceqAyb3CX0eiLV5l3XAbJz27lhCn9z6umHPSy/QJ35XJ3BK/GyDqwRfZ
X-Gm-Gg: AZFdTZd1BhGIQY4eUV2oTYy7C5uFFjNiFHeXd20/LD2oeALV07mxeQOoMk41Dail8YB
	hmWoQb5CqIx+WetjT7QiTOKMmBmDEP8x5t/zKlgjtkomMS7j8DPHA4WivX6DZxJLIPSAMHN3N1H
	d1EcZjGJu4B6VXCURo/X9QR7BEcz4Hf/t4+ccnOuyIl88PN1cPHmjbJO7Ai6h87w/fza8bCyzX8
	q+zoGU1jgFfFkUBT4vAUSwAnkA0D/4CWDPAo52EFa6dRjga8aq8ltUu7jTLuIPbA7ICNTx4UnCE
	Oh0ajDcHlKNXWsOEwZhjlR3nJQqsPhbEl8vGRJJXll01KiD+c9/dbRpdtfUhRSoPnvSWFwCXVkM
	zamU1ihdlj6j2GZbnJoxXrTAaTB9myzr8xvCz0Hsrqpj1cqQxwn7o1YcN3bKNUsUDA6kl6v47yx
	outTO5fg==
X-Received: by 2002:a05:622a:1004:b0:560:30fa:e3d2 with SMTP id d75a77b69052e-5603de0bef1mr38509911cf.4.1797413690635;
        Wed, 16 Dec 2026 01:34:50 -0800 (PST)
X-Received: by 2002:a05:622a:1004:b0:560:30fa:e3d2 with SMTP id d75a77b69052e-5603de0bef1mr38509601cf.4.1797413689999;
        Wed, 16 Dec 2026 01:34:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf205sm61121366b.55.2026.12.16.01.34.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:34:49 -0800 (PST)
Message-ID: <1c05e020-d92d-49f8-8796-0e4803c6f05a@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:34:46 +0100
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
Subject: Re: [PATCH v3 10/18] phy: qcom-ipq806x-usb: don't ignore errors
 getting the XO clock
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
 <20261216-msm8974-usb3-v3-10-22f424155c58@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-10-22f424155c58@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX916S4TkF/xXI
 NPZumFGRB5e6pkofLD4GA5doSkCCARHpPVIe8406XQxChAN1QbwF3GBLox0WLC7BJfflncSbtVe
 Ksa0U/Yj0V9xNtpZ5eHMSButHK/6eHg=
X-Authority-Analysis: v=2.4 cv=bb3+w+PB c=1 sm=1 tr=0 ts=6b225b3b cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=uvIoIGs-bcT02u1HiTwA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: MQrhRAWSFxGtqrBmjQPRroisCSdrrk_D
X-Proofpoint-GUID: MQrhRAWSFxGtqrBmjQPRroisCSdrrk_D
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX6Ebx8hMDyx0S
 D0r92mvwC+d4EPSChpzVdCAupKMvWkDmh1RtlAGcIS642fjmZhouO2U6lVAM9IkX1Gn6HkHtMqr
 /dCJo99gD16KEEGL6zTd7RLhNWxCMoYWNvY745mxWu17ee1nvxzhN7N8jOKWy1gcvl2UzCci3fj
 aVTtn27PCRU6pkFe5yMFo4K2VuWdjPtHJORXjpaPw9s//UTOpm/5fSAQ3kJrAyy9V9sXtFdZKDU
 JpnqDemBCXrm3LewDv9ad3TKDw24zMzkoHRS3UOyowEcRsa2+fiT2YM8c6VvzY/m8ZcenyvnaxT
 o78ViHWCy1DxyYae5FAan67Wh7opq8tgwFDb9RlHXYBzl0KjE5y3kI+PKe5vLSYK2PEXtiFWmhC
 SQ62FHo/o6eYMQ7ktEug826BVIuZnanRnohBOpK24z0hWCwimjeTQRXungU6Y+i7fuJ1KWD93CV
 6BUxjJ9RfrTafNU5eJQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 phishscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160037

On 12/16/26 1:26 AM, Dmitry Baryshkov wrote:
> The XO clock is optional, but any error getting it is treated as its
> absence, including -EPROBE_DEFER. If the clock provider probes after
> the PHY, the PHY silently falls back to the configuration without the
> external reference: the HS PHY switches to the core clock, the SS PHY
> stops using the reference from the pads and fails to initialize.
> 
> Use devm_clk_get_optional() and fail the probe on errors.
> 
> Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
