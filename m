Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590122;
	b=j9RRgqfDgY1ZfvTCNFkxUQ3rcgt8/RzEfa8eL4S6BqCRFcuUWbvGYLDBEPXn/RYT8Qx0
	 M5hNcAR2LY7/435/hA4bQHokVpMxChZVWpfflH0Aj5/14lbNII0CU9pMe59QcMcYco1/B
	 2jeVMtlDlkzhBGBb0aUDPnHMGNdrzBZdOIlQJK3jK2vMs5nc1y4v6ZAe2vEnUuM0F3gtc
	 8Qc55dm+Q52e5R0aBrrwFYV06049/192lnwdwoNT5XizG/CcGOOTJvbdXhzFkMNLOjKDG
	 mPVMMRfEGJJFWyQW/HcL0VNGYHxaaEZWmuqW6iygYBbH9CiTcPnsKBe1nlVcgdB0yqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590122;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eRDme8+n62EWKJTBook0B0oUVgMIUeu75SIe+Jpwn8A=;
	b=xQnVq5ami8lvnhIw570MOlkp3fABJxMTjs3PGIG5H86Gz2PLIIRvqPxOCbbjtMnrWRr2
	 Gky/yJI7DFdCLVGP7/LJIJwXTiZ1DfU3oygYmfndsb9DClXfj2Y3xGAQqknz8rSbEOKEi
	 O3+Dm78fb5hYrkCbuM6UfcnWzjiHU1V35z+ieol833k/HVNEU0NDfUnRNfwnsPRca43Sm
	 lrUAhgQpAYDobtu6LfriRlIYgC8EOJCduR/UcUrqHxZlDbBGh6L2VkT9RrUVOzsjVb691
	 o3zbEaDk4uDSIN8rCxJUtPNyvNY2b+Zctd/8/A58fWAy2w7nf0vZQ+SdrziA061oTLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aLTeTLtw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UzV69zoa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BDC5606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BDC5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aLTeTLtw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UzV69zoa
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q4Eu923260
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:35:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eRDme8+n62EWKJTBook0B0oUVgMIUeu75SIe+Jpwn8A=; b=aLTeTLtwn6DqArdq
	jrdcUUj9NOIgF83giQbHfJ/FzkL9GbdTvCE6ibPNqchtfEANo9WyuqxrMMeVotes
	z5LY8NsbZWXynhpp0Qr8Zic8iMfVphwjmJfC7vCpp3FmBk83jhU7n7Phm0LajhgT
	Z7wMwrhRpj2XDyEryNECTKRY5I/QS82wtfz3duXU0K0uxftsqvZareqJtQPCe5KE
	M0WZUra9lklhS9uyVP6hTmemNkBL8jDXCGkT+ZRPgJdsy8R/voFoc35uEMulPOSp
	mFDsgBZWNCkNxbsbaSfXe73UIVUyVbcyi3IG/tloZgp9o3A6WllGnIF6yEcW0Wf5
	8RE40w==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hu5xx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:35:20 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b3ed724ecso53681285a.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:35:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797590120; x=1798194920; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eRDme8+n62EWKJTBook0B0oUVgMIUeu75SIe+Jpwn8A=;
        b=UzV69zoanXGlT7Q2mNJQtyZG/VG/97aYyURBzX0I/VOGVoZPXTIHnbVry/WPZxZFUT
         O5SdXfevV5DtL4grZGJWQzqhOrBB/0S9YvhYdXOrZdtMS4Qkn5gKxgkwKZU1xVxCsBi0
         RKi52e7Ke7dLHyMDDvKc61F1+2V0gpgvR0aZ5GgASEc039xKlj5qG6Nz6O4ql+gfs9YK
         /lQqZMSEKDZKzCn01E3rvqhzElfx2YOCs7OA97ojIWd2pmAJ6Z/bvY48w315jSFo3rdy
         /An2kLA/9aQn660RBeJlR/Z6BiESDWOr7trndCbc/kghBlhXABggqncMH3eopJdN3DA8
         ycmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590120; x=1798194920;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eRDme8+n62EWKJTBook0B0oUVgMIUeu75SIe+Jpwn8A=;
        b=PxBvtfHP0btUTETCezui3pbNuFMOJE3QXaw0MWUk1AICS/p5cuVuR3JTOZX73+FGYf
         lkQ2IdRU4Y05D4HHKrygtzkQy4zfG9Bh5PFcoTPW1fSdLNfWxeFeVwGIcPe9DtB/du4Z
         sX/Uf6dTg1S3pJWLiDojBj+ZX3AVzKFbYlujsotyCTubCBpagh+Qp42plPUHrg/BZnHw
         vQMioARtvZp1jUARQBo6yauXPLgk5sfZk/MOfgw/yuod0txaXQWsLYca1jbrQf6onlYS
         wYh2R8FKIyo0GR/QaadaNqWveEIfdQikr+nrgMQbKjeYsd08i4id/bwXNfpiJjjEoRUH
         dCHA==
X-Forwarded-Encrypted: i=1; AL+hErHr4K2czwinjiA38LBbhd+XzY/oscqqyquOE49xF+c7QdH2x/N447GA5ocbpXljTxiTuELQF03Wr7Ui@vger.kernel.org
X-Gm-Message-State: AB4q+uFveTDvUcHXxyvzNrl69FACIg81T7ToECeArc/Qcn3fp5fqM5RU
	zqI76+shlAXg30DtjZY+70LpZRXbxsmrnu9Hp+Do1OZ1SlzIs8K2syaMDrNdA/Em9D/Y6KmSJVS
	sf9aeTTlNNSGZ/oemEcAxxUpGxvbwujZogpwu+xXL6L86spAH+TOMUGacIIYYsQ4h
X-Gm-Gg: AZFdTZfzwY4b7UtpkO0OallNS0tZ3XMcwjq8f2jXfg0bTVmJr352VhOw5Z7Oud+IBij
	s1gyC/saTHFJkRFTB9/u4+FmI7aX93L/EOEdgJ/aH130rqWTaK5YCxqy0m6Ec6WE9qria1IIEYG
	gSGXSLx9mXhuutpsHkX2JM+cl4FmoKKWg3RaHNGffGE3OAwI26FdDs4h7lj5O/lzYgX6hu9Z5QK
	AtJDVu6+3wm92dke1Y9aIFF3Dhtda1VfjUtjvTMTd0FV4skg/uB5ZnW1uhovFjyAL4x1pFHZk9B
	yZaODa7Pzh5WUf7nqqCEyzpU3mShbaOPZx7Rk0bnq0kVmMbHD8cJuy7JrzUybXQGzkLHPFwROa4
	4RyB9s7YWMVX4bak51N354b3CC4MKUoDxxwgkAxnXmozdL1BqC+5vVHPV5+Zr/MrdXWVnHAhMpv
	lyawKHMQ==
X-Received: by 2002:a05:620a:a705:b0:94a:fdd6:11c0 with SMTP id af79cd13be357-94f139420b8mr811303585a.6.1797590119662;
        Fri, 18 Dec 2026 02:35:19 -0800 (PST)
X-Received: by 2002:a05:620a:a705:b0:94a:fdd6:11c0 with SMTP id af79cd13be357-94f139420b8mr811300285a.6.1797590119179;
        Fri, 18 Dec 2026 02:35:19 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c9b89630bcsm2572090a12.23.2026.12.18.02.35.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:35:17 -0800 (PST)
Message-ID: <63f87068-40e2-4890-8b8b-c42b49955c04@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:35:13 +0100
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
Subject: Re: [PATCH v4 11/17] phy: qcom-ipq806x-usb: add MSM8974 HS PHY
 support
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
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
 <20261218-msm8974-usb3-v4-11-c57330e55b5e@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-msm8974-usb3-v4-11-c57330e55b5e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b250c68 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=I4JqT_JKeNvEc4xLBk8A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: usdBh0XrXiMrfg3ITuYQ4DHfPw8BSX6h
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX2kp4wJ1rHTVM
 0jNP93IQmSEz59AbB756BXv8uCQPduqhhVMsLqKXEKsHU+xipoYiHCg6+mgVIxQiY3HHQyDjKed
 45XFwtINSTEGkd/6+dr2hJfLZgQK2CD8u34Xg+Ph3oacrbwHgmike4c55WeU483XgtGYthPNaMh
 QB/WCsI5wv3sQUD7G8/brvE3JsJdGmTUV5jWgCUCJMtupwanW2fbihN3cW8lOtuHdCs9TK+Dkyg
 qdaCvpBPB12nNQof2EOG04/OigcByZYDqapMa8Pmds7NSiUMqve4pXIaqO2xEgl6P9EC1qXpyP8
 /5kFp12lwyXTELuRMKeTJzlPrkb5kDAqBp3JKqxyaP3pKX/awB2V0jS5RFusQLV/wGe6pxirJGz
 4eGEHXqUJlkXhdED3FjN05aBBikQ/tf+4KYP+tX1of7O7wlQzKsVhp9AP/SkaTyJbeUK2yuz8KW
 APJpL8Z525sMr/+vbWA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX0ab4/FAC/0cg
 cQTVC3ikbY9Dl85SBdfKPCO60e0pevMD56gxfsoeC0fS/YWC/4PF1qsLyfgJEOIFh1FDV57RtiN
 /vVegsC32I1/1IcgbTBM1nir66adIqo=
X-Proofpoint-GUID: usdBh0XrXiMrfg3ITuYQ4DHfPw8BSX6h
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180041

On 12/18/26 7:09 AM, Dmitry Baryshkov wrote:
> The MSM8974 DWC3 wrapper embeds the same generation of QSCRATCH
> controlled Synopsys 28nm HS PHY as IPQ806x, but the driver only knows
> the IPQ806x variants, so on MSM8974 the controller runs on whatever
> PHY state the bootloader left behind.
> 
> Add the qcom,msm8974-usb-phy-hs compatible with its own init sequence,
> following the vendor kernel. Unlike the IPQ806x one, it must not
> overwrite the whole PHY_CTRL register, as the power-on values of the
> reference frequency selection straps have to be preserved. Only enable
> the UTMI clock, release the active-low DP/DM MPM clamp, signal VBUS
> valid towards the link and disable retention, then program the
> SoC-specific PHY tuning parameters.
> 
> The reference of the MSM8974 HS PHY is the CXO, which runs at a fixed
> rate, so set the reference rate only when the platform data specifies
> one.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
