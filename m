Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636668;
	b=NFvTH/cRoBPi5y5MGBk0yeKQLIXz4ueJxuq0ok6Y+X6xNg89eaN39WQRlep4Tl1itF81
	 Fx9sL3SwnwTwPz9Uc42T6jsY9LCJFBf96z6lCA/8jlzXak5uVcUcG4r5KpEWif/3wCGx8
	 tVc7/sEtSwE5SrXAzgNsneDDW6NMSx2dzvXN1tYTqx7yMu9wSpnM6vI5bWuEABAoUYDKR
	 c6+SJ9jPhTvBM/lomi6VthLzGHKVWR9AnG7TREy4QAcjRpmTH1h7hJswjy+faanRr2fme
	 pHOlT9p7mP9+EnFYf7QQis8L5KS19g962wRGCLttLLya7GRtZDJI5mBzbwMQZscSCFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636668;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8POcUgfVlejX8FeCLcGmdXV/VgrAyoah26p3jbXs6Vw=;
	b=OaciU7rgInLmwqlzGdXF0eF2J4YodKXOKvNRtbCxdWKib04Zr8F5p/MXMNo3i400IOY8
	 sRv9IXeo61dOxQuScbyS6rLi7E8rJXithP4dA7w/jAQ1no1/ReYxD2l9XZ1yvghLViBRu
	 OH1z5xUKyPixXUm+T684qe4Fr8jJRulbp/lXawO902OqttfJCJT8yabjtTdNJkIiVsLEl
	 Le0tVbwg7dvOPSTzlXQeVCvYDra//jzVs37HGqJ/Uvt/qEZO2wjcs0TAETGHZa/NDY3lX
	 mwCSE1HuBlYR5TourqWWoDipyMhg/+9KM6QQjPJeS9GGENykulKbKGotOQ2i1O8onxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jckb3NNB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MNSXjYO1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC02B606A332
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC02B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jckb3NNB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MNSXjYO1
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k5vU3655923
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 09:44:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8POcUgfVlejX8FeCLcGmdXV/VgrAyoah26p3jbXs6Vw=; b=jckb3NNBldMEj7Io
	UU0xVKxjzH49Uv2xBBF0kNTumqcXKMQYWA1JTlfveuTaRRzqILdKV7qkqxyGKEH7
	MNhrHVkCS227xdJOdhH9vkQP/RkWioIw/Pfy0fGUJMGmsdniGz9uwB07+jOAB1OC
	WMB5+zcYkueqa90NFxq74/M9ay2RZe61/A7ZBpg0Z3DHBLKf0c9Ofgvlg1wdnKl1
	vM4W4e2a0b7JI5fWs6hqfkvybNXPQ/yRd96RbI21n4s5PSebvJZEZGbsC5cOJ4Du
	0D+lOsW+rlelM75NcNaD6+M8US+5kGZqi+ZOPlQi0C0sRSrFFIlHpP55vax6Qzkc
	Zq4VXw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbmwxxsv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 09:44:26 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5360b8cf8f5so5684351cf.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 01:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796636664; x=1797241464; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8POcUgfVlejX8FeCLcGmdXV/VgrAyoah26p3jbXs6Vw=;
        b=MNSXjYO1dupIfp0/lQ69p8PJTXQc0DKkD44YSFDs6VfW7KlEriZ40hB3S6PqC6TeJ5
         TSUVB36aGJ1NX5ajlesQDB/13Fvw9jY+FwFXSv2IPpEvjH0gHmipxR5C29dLpdmTsf29
         CqF/egOvTRoMtplohFWoBf5uxZtzspMyquvF2lpyRxkAo2c+QHAWXt4g7gVKdj6QocU3
         X+/+xdNzRXKUGVvayXfK1olmxpnHUOzXYNnM9+IDfjwVJMnkBLZ+7Zg4M8oS42E4KykF
         sQ9qC3A4u6BkNwfJLAYXlI/n/xsbn2RVPtmFqAorRzRSIqPQk4Q0u0Pi9gCSJVxRQFuw
         tAvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636664; x=1797241464;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8POcUgfVlejX8FeCLcGmdXV/VgrAyoah26p3jbXs6Vw=;
        b=n615GqvYCr9/vyiHlQAiEyzeZIw8/aIUjmQz/R5M2skogdr2YGIwc/L2ELiznBA9VE
         aR3XHzsb5b8aLtW2+FGmAUFEi7UBgF/gYy1lTC0VrxBAPEdB+4Ze5SFtPdvSW2VRN17a
         7WImF4Md+7Lb1Pdwod1LI5o591x0cYJwdvV/c3J/X6/IMyp4gwTM0EPqJ3YO2UIfXzYV
         A5a4Iy13QtXIwvoYU87VQ7GRQPSmZWAMsXnmy0ILJ/WX0WxAZ/NHCkBWH5y8Jh3aA+Cm
         cnvDO1zGtgCCQQC3t1wdbJx+bqdwuFmTwhUTkIjjzM+fDneyfLrvWJiY4f2pZBb3FmON
         3g+A==
X-Forwarded-Encrypted: i=1; AL+hErGLS7P6HF+V3kN1jsN+mBfy8ODnn7K0mtACw/8+i7nJE3exgVRPrql79StnbaiATWuyQ+6L5pLyFTvF@vger.kernel.org
X-Gm-Message-State: APuU4Z+ajYWWWuJNzG8oeCmtfWjpiMWkyq9RbSWnDCrq/oQZ88uiPU0E
	MwNZ4qnDh3baZU6Otv0W8ermeuT3blTqH/afBRyklvpEJsESqmi0iase/Vu6l4BHXAXojUsZ+5L
	trhB9+71KBV5Px2fIvC31SJkcVEtig4OHLMyqYnyJWglquuBpHTEznKKV4H9ZdSXM
X-Gm-Gg: AZFdTZdKE5eQkDEK4lN4UH681NI5Yc0LNgSo9+y6ww+MjuirQTuARvqeXjxfL36qz2F
	Jmdonhzt6lov1N/qx0Ptpl/XIE/nS5cK8/dF7WhUFCjRVj4Mba4IfmZzkax4fSs4qAFBEh4Ls60
	P2UYYDFIoFZlEivTtuljZlMMq4e6YE0DvJgfzdZIUAR40Atac+hzoBrap6XXCHSo43j6vI4Avjh
	kRpi9FiOBKtTAfkzmxaGHWcyE4aclaIGwrDrH5B6H9YVH9TY9I2QfHlxz/QCznrzq0jCA3GLe+R
	GlYg3ffgxBMPUsfnU5SG28rojtNkgIsdpSSKX0yLvsagFQq1XkuYp5StQSUpVV7kj1d8K4gikWi
	7QduB3rpU5HhNbMxQQ41Q1vmQA6WS+nUW4zdbnIDPFBNAefzFPKdOYjn+cR8o8axrH4YvtA==
X-Received: by 2002:a05:620a:541a:10b0:949:436e:45f1 with SMTP id af79cd13be357-94a8e14639amr1195527185a.0.1796636664526;
        Mon, 07 Dec 2026 01:44:24 -0800 (PST)
X-Received: by 2002:a05:620a:541a:10b0:949:436e:45f1 with SMTP id af79cd13be357-94a8e14639amr1195524485a.0.1796636664050;
        Mon, 07 Dec 2026 01:44:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3821basm411451866b.30.2026.12.07.01.44.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 01:44:23 -0800 (PST)
Message-ID: <eda7ad25-9679-4833-aecf-af7ebb75b04a@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:44:18 +0100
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
Subject: Re: [PATCH v4 2/3] remoteproc: qcom_q6v5_mss: Publish socinfo for
 Pixel modems
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Miro Mraz <mraz.miro@seznam.cz>
Cc: Richard Acayan <mailingradian@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261203-modemsmem-v4-0-49279fa61909@ixit.cz>
 <20261203-modemsmem-v4-2-49279fa61909@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-modemsmem-v4-2-49279fa61909@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: ilYR1d_lWXSY3f4sD6SKHqBkf-Q_G9GX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfX3cglbWooWi5a
 QLGx3bc1zVwOXg0KQLiDbSmGVsBXME5aeyqVr8xNlGYv3X50jlCDj6CyMhISLOjpKd+gqPOabE6
 ja7orgBZLSZk+UmpTbEGL9IwZysWVKc=
X-Authority-Analysis: v=2.4 cv=ToJzFzXh c=1 sm=1 tr=0 ts=6b167ffa cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=5DQ7ndiF4k4S2Tq0LCEA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfX4OBMEI3RbnsE
 35e6egJjAVXKQdy0LwfBVHqxcO2GsZE+ifMwXiZFlgJTWrcP6QAncBiira7NmwEb7tg8RjdFmLw
 OfwMguP0Rc9+4E16nkuiATqBLP9dssznRqOFdNhILv9Y+N4mGLtuICuMv1AyzF6u7TAkQEMkLnt
 XqMFtWVggHL08w32K9oGPMe+9oyqWBpRh4/UYqEMJ2ZmKjbaKRjcMsBQ0DXVROFL6PYbCa6ucVY
 NUeeCEjKjt9xYrT8nQ9j59uwGvDVOBY6FewO7XJNYSbcjeJtIN2/nUmj8BYbyKazEmW83tBSWUv
 VArkDmRhAeYn9GALd5dWXYqEXuZlC5yYjEjZMBcd7kB8WibJMwz9aXAWhnyOeasHymqRvEweXSt
 JBMknThNsS0WAD33WRM3oI+KcB+P657JLCFg9ntCGn0yWB3lQ7MmNme0ZAhtHD0gfVjZWr9zclV
 cCywJH1t1RggCXsw/SQ==
X-Proofpoint-ORIG-GUID: ilYR1d_lWXSY3f4sD6SKHqBkf-Q_G9GX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070028

On 12/3/26 8:53 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The modem firmware on Google Pixel boards (Pixel 3 through Pixel 5a)
> reads the SoC platform type, subtype and revision from the first
> vendor-reserved SMEM item (item 134) when it boots, and refuses to
> come up unless the application processor has filled it in.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
