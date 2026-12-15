Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359761;
	b=sfaVfL/HE0Eje64QiRbmWlayfWErhLi/IGeofiinq5+BIM7FpB8JHarP7rKretIHDGGS
	 hs29d3DJjdFSwj3VGr4+J5IO0OY68ZbMPRWHKBIvAg+pDdTK+naAllULqLd3+9CHh5S56
	 G6jl8bLYVzmrX38ZUWg37nCfu79tgR8xaeiDoXW8w4jIvuozp3ITf0SyYMdAg/5Ydu8j3
	 ayodN6ctJ8h7iR07RZVOt75Al0cE1hTudvkYIChWX2936+2wewkGFyl1RMX44JYvULaNr
	 44+TCPxjoFRWqu1UYr3+0jFtaV8T2kY1xQV1szut/zLwCkRg0DsSrT/PTJbcb4iC4Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359761;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MYz/SbZwzlPQrsPnckLXYZzXEXeY1x6xtQNhZ5KAWLk=;
	b=h3SCRwTt/UDqNwa8OXHb3tWtm7z6JuEGfDzfXjGwhv4vMh9OxE46IfOOM4qRoqrfl7ow
	 eh9lQzv2nBpgvOTF7pTDLcPgcGIvmSsmS/MctLQkVX9H6qRqFP1CIBl+/NDTZ+QPxNNEQ
	 QQDmdenh9p5IDEsBUY3MLm4BCPP/QFv0ta7fzwuq5LN7br/hWm45PBsFR71/uDkMjNHH5
	 Nr2Af6e6g4CCQLBpbla7ySYdMd1YqlJ+BOw7cerrvmBna5wbLIMOyFHkyNura5VlUqno7
	 iLweOsMt/BCG/vpYRCRKXkm13YgW8cRbp/wa0vSXsAMAiLkXs/zHXfwfR4Azpu4xVWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QktTJfuF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YkRQFji9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F4B606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7F4B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QktTJfuF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YkRQFji9
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwh6r1006796
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:35:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MYz/SbZwzlPQrsPnckLXYZzXEXeY1x6xtQNhZ5KAWLk=; b=QktTJfuFkE0AHW9S
	xpwJk0bKVQriI+3SsX/wZNvZUn24RhdqtRWQ6Uwo3y78ukXkeXjkfeNGDXQP/s6P
	/nu5ZMMKRAEl6M6onvzvNiI+gYCYHywixf8RN/+n1PNZGTyvqf73XiDhRVupuW7p
	kXP6/1tHUUq7NGB+1nYIs1/2tZsg4rAM3i+rjYD9/vr5m9qnd4ESB3WWFT/1wkvI
	atgOTkFl/e/BRw92t/0XK1EqaLjvA/n38dPSRi8DVL8jSFHe+EbeeS5thBbDj38D
	wODcf41gRrkOiSJBs3n4+Snvn/ZVUMgoPVKMYqvpBIYrK2YHLc+vD5BkyznU0587
	omO4NA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgtwf5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:35:59 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99077a0be0bso224944241.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:35:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797359759; x=1797964559; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MYz/SbZwzlPQrsPnckLXYZzXEXeY1x6xtQNhZ5KAWLk=;
        b=YkRQFji9iKTtOA09AbWwWoz4HyWfLOGdMXdqTdDAaEbNKYvrjWCFNuVzCpUKd3AdQb
         n1FhH0SS8vo8J+zXDPjcq1V4UVp2luxnIvrsuNzJyugWALeXrT2Gu/bShVBs/UaZVzcv
         znvcT9kL0kE/hTMjHhdZfHgKHiKazVSrc4oXNkr/97rNk6J7OZ0NYmwNPkQUVw7XWgiC
         FhhQO96aqXEIDlH+iquQEjXXy9Dro+Sc712dDSFy9LpuRcpYHk8grQcnwUjboZv8J2In
         fHN4T/vbJpm8lFrbTSrKARBqzsKyoB+JWCr1oXki1QLr8OqVjxGQqqEBOst3I8oNQatX
         AyZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359759; x=1797964559;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MYz/SbZwzlPQrsPnckLXYZzXEXeY1x6xtQNhZ5KAWLk=;
        b=U6hka9rZ7LhYHZx0k/Z3CtxcKQbwSpzWSQVvYu2qKviWsegZ74IRXkmOMbvXCLFFma
         0LYwYCTdbp0a8c0Z6k1s9bwVb/tC25yYIcWTI+svj029LdOO9TvVQn4KoAovNpDNHv+H
         qDguwW44HtjYCsrqzySQW8HYxKu9oZ8MnRvxHZLXkeBV3zFybCbzpvAbrhXKdZXDMCg2
         kw30u9Y1JOP62atj5QbNNimJ21w5CDP8BGF9cysWk14PISHc7yxhZO1kWcphKfpLX1kh
         pB4uNBba7+rR1doiQoGhO0iObwNeAM0H3UWDDBcCOB7N4JJxLP4b/e09ekzr+v6JxKqb
         Sl1A==
X-Forwarded-Encrypted: i=1; AL+hErGnQADDj1Y8/d5alalnWlayIPgDzwEszHw2RELFxHsv11MeZfhFwwIKegT6vmt75VLmDnAa6ZMH9/Gm@vger.kernel.org
X-Gm-Message-State: AB4q+uFdwdVAEwIsoBEhlM5iGX651fh2XfIOP8G3vdsLLYsG+SQqSduo
	b6KwBEsAChU67jqd87EET2TFArFqF94Q3Gv609BRE0/Ufn6SbsGCu1RRYpU/OnR3lD42ns2Kzsu
	HrwNpKo08bs6HOEHgTqRjXu5pxUaZY6qOnaHChFl22aCSxexcVRECmvK4YmzBBgco
X-Gm-Gg: AZFdTZfrLceI5fY63zWM+q+Nmh/avVFmyrE+jvqFt+QTdWQYvzxHQzYkbl3WPNWE45k
	cZ/mGRewiHzwJ39UisMRCKF+1gtoF+5NIIv9RW0MRM56cCiA/OrIzdkBiNa7Lgg/uqWD3em2cw3
	KbReoJLb4x5EHo87tVOKffrwM5/SHAZ2ibp3ZwcKGLL4OFzmYbUZCaH6fg1OtvOPLR35cluvppT
	I1X/imJ1JtXM4VwNEf9cY40vTllzX3ZwwbI47FrKXrPWKk6UElYu1Pef081PyvhbinSJbBgKq5M
	pPlMwzTh4mY2o2pXlgJV5ZXmOWK3iMzZT6I3AzcSiomYHJcv33gZsUVl6rGoNZv2e9QZO1qingV
	XCjHs+Jdo1M6QSdmnYCXohPTgvL2VtGjj4Urkhxo7T/7H/Ifbhtap/Mzm4Y9vLO1OXG+P+OjgIg
	==
X-Received: by 2002:a05:6102:4bc8:b0:7cc:118e:7bfe with SMTP id ada2fe7eead31-7dbd021cd8emr307134137.19.1797359758704;
        Tue, 15 Dec 2026 10:35:58 -0800 (PST)
X-Received: by 2002:a05:6102:4bc8:b0:7cc:118e:7bfe with SMTP id ada2fe7eead31-7dbd021cd8emr307109137.19.1797359758005;
        Tue, 15 Dec 2026 10:35:58 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b994ad4sm173975f8f.12.2026.12.15.10.35.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:35:57 -0800 (PST)
Date: Tue, 15 Dec 2026 20:35:55 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Haritha S K <haritha.k@oss.qualcomm.com>
Subject: Re: [PATCH v2 16/17] arm64: dts: qcom: maili: Add GPU cooling
Message-ID: <5e6dgs4tdhd5d2f6aaoletawdknwqadxpmvrwsrs23aw5osuuf@eol3j3kew6ky>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-16-25da554ab8bb@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261215-hawi-gpu-v2-16-25da554ab8bb@oss.qualcomm.com>
X-Proofpoint-GUID: p1QjTTlVraHkohrRcPA8IN2jBMcfS44E
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX0fCp9f6np8xf
 hMZPsukn+4tBcoBCaxbwtThh386k3xKGh4WnROvZsnEtIDfb1IPpBuHZX7R4hT1dqh/5fhvS1Ti
 BX5V8XckFirVXJ16ouaM1okZiI1wZoY=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b21888f cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=3W1yRxDTcY_M_aWfLUwA:9 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX1qXtFsizhFQx
 R92rb3Q7nzDP3mD76ZwF4y9SlwuW7306+7SJRWApvJwZ0WzbLSko7mYZOdZ6+DhIjdzm07lGJqb
 /hed8XAFq/xu42Hil9N8R00BG/aE9TVm5VDj6w0Zyt8WDQfdfAdvT1vS6568m3ogpYNs4xfD5yt
 fCWlNA1KcqRrrjnpa3d097/pYrb+U0wmZiafuO/K4gPzgIRSqMnsPI70E9qXdhuipT4TECc1ym8
 qr10OrIVo5KWw2NYBHTqkQMN7E/IanmaM3ziE3psV/ydXAFgVJbaHmphpH1p8mWkCR0VuPJqLMb
 paJXreS8mUUm45cGbPvp27v9z8V3hDtLfUCYtFQHtHf5V2z81fxcVheNekafLBERQN8uxn0SDKp
 MbcG8ZyA6VHZoue4bxoOx9x1SE0Y4y1clFFW//FgyA9nQ5hC1lkMlOynlTMSCs99XS0i2vdlZI2
 kmxY3gBvkpmP9ClJJ9w==
X-Proofpoint-ORIG-GUID: p1QjTTlVraHkohrRcPA8IN2jBMcfS44E
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150074

On 26-12-15 19:00:41, Akhil P Oommen wrote:
> From: Haritha S K <haritha.k@oss.qualcomm.com>
> 
> Unlike the CPU, the GPU does not throttle its speed
> automatically when it reaches high temperatures.
> 
> Set up GPU cooling by throttling the GPU speed
> when reaching 105°C.
> 
> Introduce a passive polling delay to ensure more than one "passive"
> thermal point is considered when throttling the GPU thermal zones.
> 
> Signed-off-by: Haritha S K <haritha.k@oss.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
