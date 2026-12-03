Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308997;
	b=cdpjqbyHTnB/TvvLOISN4AtBPYAy0IJD96+eqgt0RIQ6WTmL7SivWm+31QEcxytbMcwa
	 c+7U+N3R000ynX6LNHRipp73vdfaS8ELyeiBbtMygtUDtQfTDsWvPDt1BcPsCzp7kC2bo
	 3fyO46PtyjjW4UpnBqIoatHvjs0KoxGHAI46UkYeAwWxs58eNn47GQMj4SoxyxxAwC5Zi
	 GrO+wuaZMQeUz1fN59d5es4ufgK1ossXK9zub/MRbSDIAKHRI1bDwU+Ma3TMtV66hkLqf
	 KY5/IKVuZS68XveraJZYyy0yD3VARC27Uyt1a7Ik8u7oTuPHVyifWEwClRe7Kv9+2Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308997;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=go4LKzu7wKhZJRfbhf1YOo/SsqcUfYwTVH2/ZYG+has=;
	b=S3VWCoULx0fEXv8JxguqZJxXy1L6S3WKKVxqUtGXizhnMxxzPgTWFy5u4Z6VIKYiDn99
	 1LTrMPs4LTJPzmyF07inQVn1+XcrddjfmhhYZBYAqkLtQAwnExXbMlLxj470pHgxKDTIh
	 SbPjw2VL4dfxU5iqgACqMCO7PVOUnNXK/BSAz5icANqqrQEYLLC16nyuHk2iTkZ4lU68a
	 E+DmZnxX19VwX36NFTA4iZGup1d5AHNk7uio4TK6sJPicE/D9P5QR1/Cw6t0XkAYuCCbQ
	 aqT9eZVR8SZ/VM09NAcXFlaMPCLoZJ9yM+y8APkpneGuRGffj2ni4Q3nyyl+i6yKBqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gbj35c4Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OvkDc1E7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93CEF606A334
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 14:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93CEF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gbj35c4Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OvkDc1E7
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EYBxv3906292
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 14:43:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=go4LKzu7wKhZJRfbhf1YOo/S
	sqcUfYwTVH2/ZYG+has=; b=gbj35c4YjIfM782MlF5IjWs37vJm/53YVtlKYTNH
	o9sx1A0OKA8ZCqQ2PNwc8sYUBAROdaQ1TNxMN+U5NtjyJed6kYQ1DnhYHGP/mn/5
	1OcrqCJz1ZZzy82fS840NFhC8DpcVX3K6+nCyANM8NVgU1RhKuEcO2s+NYvGxGqz
	+QGVzeVheYl6c0jMytVqR3as0a9278tpWqn+VDrKxkV/iL0K3xHnKkJQ0yOJWPZp
	4ypeZEgPz0T6j1+Ua3dI6nyLpy1BrDI6NQYk8HacKpTareew8z6UaQuuhrvAa36a
	NIW35CCmHDhXtIyX/UlLEwBMM6xVUCIn1+WDNXK0DwXDIQ==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y7ac5m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 14:43:15 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92125ff2d08so187761196d6.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 06:43:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796308995; x=1796913795; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=go4LKzu7wKhZJRfbhf1YOo/SsqcUfYwTVH2/ZYG+has=;
        b=OvkDc1E7Y/LbuSulH4AbdRK2tZKU08t5rgdQ/Yd3uSKF59T8sYE0y1ynvqRhQMubMl
         7GulkMsWNn/w5C52YwoJpFx+Td64PLN1rTEL+SbZMx2HbNU8xKix3bis/EhuTQE8yRzL
         Nq99pnpKyj5gMQX8pqq5NZkhHAbJaTeuspDC1SsaLp3oz9mVshXH14a6eXfWirjybG6j
         7CJ4twcjLSp0/1Y59FKmsnTH+wXlzgaswJGzJ3c7WFhMKrvXzKt/wiEbB/5pNTX7FfcG
         mR9nqXsJ+9CqJq8P1ivdNOx1mX/HhlNdyPgEAgOi/xYKqaU2ivUi31cH1Rr6kyB7iwHK
         pK+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796308995; x=1796913795;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=go4LKzu7wKhZJRfbhf1YOo/SsqcUfYwTVH2/ZYG+has=;
        b=A3DXvKZT2crL3piQSA1WPvuEOl/Z5m7e38VMpTabTRNrJ8IhgX6pgFKhIsX70i7y/h
         YfQTwmjUlOSnRcbPZSRPTprQUxEonc5gqAeWiTykeSFmXbAHzATOte06KX/GN7MVsoTw
         db7ea2+c52ypGIV6SOJMIN2EYZ27XfHzLq2+G37cGXyW+rkeGqVLQnqUqZHnwMEvTnaT
         LHGCpgGvOVG/Rj4dT5BfpNfoB1jrDsJzSG2ZJtefT4lujCdkg6h1tUyPNQte1G9BAlZZ
         OHibb35OHj0gVG+cZJQuucYI1MrihuqZi2bQO4h/h60EJ8iGszyJYKrnf/ZgAxibP9LM
         fE9Q==
X-Forwarded-Encrypted: i=1; AL+hErHJXSmXF3EBPf9Yos9toC8GdDeWa1z3PhUlZk5wA2jYD77B8U1kKr3oNPYx+ygN88pQ7HHm5w47iVax@vger.kernel.org
X-Gm-Message-State: APuU4Z9yTIRkGgy/6Fr8z3MBtqfPWTbIL5cbn0D7V9fcVvYgLUY/GDhU
	jmzJohwW2HQpVjFBsV0VwHBAe/BOR63P8EFfS3doRzrcqba89TOUwfA4w9zpuN+Y1oTYsPVbaqY
	gd/c0Aj1s/bqejpYmJRRvAMZr+xatLAwKK+5FuVO1JuhZWKudp0AAKm75rr6w23Ul
X-Gm-Gg: AZFdTZcuqhwgRiu3TMhjERkQP4PLGgnismZHPasVKLvxq5g2DeJTRXA08yEtlvBB7Lp
	FHtcEksk45wUIpAJ8V8/J1IK8BtFOBLjkbfzBS+5Vm2MUoU58ODFVD1jzkuOVjPKqzWpUc45w+c
	EwP1/luuIdoqhtYLWYWE70Dm/fPnEhk7D7cQ+aV1cu4ek7CH3a4eLYQ/5Iubaks5UB5+57cdi2z
	ggMfCPVmw4cifW2rKMLpvDhk1O+5/YxTPq+DnizgXpPooWJg9aNIEPQC3YPJWXk3wQ52fQQYKYj
	lsCDJcf0yPeg3llmYjTYcTHgOvjv+3vN9wssGU9KVMwvHMTbjpignbOsr8CmkT8oXdWimerxszq
	OSpgLvo2Lk2wpsqf1+ceH/lRxTmHoylwL1gb2iGYsGa5UE+hfr4X/+HOpElaXg90=
X-Received: by 2002:a05:620a:5390:20b0:94a:11fe:4d50 with SMTP id af79cd13be357-94a11fe4dcemr3552748285a.44.1796308994551;
        Thu, 03 Dec 2026 06:43:14 -0800 (PST)
X-Received: by 2002:a05:620a:5390:20b0:94a:11fe:4d50 with SMTP id af79cd13be357-94a11fe4dcemr3552742385a.44.1796308993833;
        Thu, 03 Dec 2026 06:43:13 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.170.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d1bsm86905337f8f.8.2026.12.03.06.43.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:43:13 -0800 (PST)
Date: Thu, 3 Dec 2026 16:43:11 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Tyler Baker <tyler.baker@oss.qualcomm.com>
Subject: Re: [PATCH 2/6] clk: qcom: add the Global Clock Controller driver
 for Seca
Message-ID: <yeldfllsk457f4oy7wpf4ajx27u36qqtyopxkzvvob6cb7cjs3@ngzvlelwragl>
References: <20261127-seca-clocks-v1-0-1781298e658b@oss.qualcomm.com>
 <20261127-seca-clocks-v1-2-1781298e658b@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-seca-clocks-v1-2-1781298e658b@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX7vgkP19N7wfq
 S9wnJkC2eFpmXd7Qf0hPAi0gpqjsmyQCsc+LYxufIorYR5zHtdhnSRUlCLiahcXSli/IK6h9o3K
 eb8CJ/zheNn1jLRf60NXwbZ1xE3T0Sz/C1+TfaZVikIpKEvfHuoLc1yusWS3g1iSHTqY8qzwe6v
 P6ucq1GgMFqLHW7igCRd2jJA0JlNKa5vq41Glx7Lt6OnAEDc4hWbJNmy8vYAUY0e8hVbmB4jz8g
 TybCRvK0KM5Vx81LGZ+CpG0ZjM2krkQIT8fuM7t0CsWE16yQgVH6dBpU+KygESpdflF71p3kM2O
 Q1t1TqQ6iO43ofQKTKGFXnFjclUeYO2QwavnrJr8zlwGqPseE10/XB3Gp39mBerrKQE7K/XsrGl
 qweBCgqCLZXhZ/yvQ2q4CVTlTTRgYqHPkirZo2KKE8ichX0q+nbkxaBWnQ7iKejIKBjxvOHXMsp
 RJY/k07+S9V9fDi2LQQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfXzHzPOvMQsX68
 8L6fxeTf7Vj76FtN8OC4Fz543sjGOsghkhOPuNok4vEiikeLiNUobBw+c+pk2alpcjhXHm9l5Hm
 OhD8e4hc12Ny5AxH2eYyoJbQ+nF88Ps=
X-Proofpoint-ORIG-GUID: elhqo7LP36Mn7_LLhSCKPdqppwIV1uoG
X-Proofpoint-GUID: elhqo7LP36Mn7_LLhSCKPdqppwIV1uoG
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b118003 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=bG8cwxxhOAmPmBb1SQcX1Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=KLbTmeROKpvlb28Wmn0A:9 a=CjuIK1q_8ugA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030057

On 26-11-27 12:41:31, Bartosz Golaszewski wrote:
> Add the driver for the North East and North West modules of the Global
> Clock Controller on the Qualcomm Seca SoC.
> 
> Co-developed-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

LGTM, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
