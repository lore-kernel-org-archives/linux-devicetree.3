Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260213;
	b=tMDfHcYqt7usnwLXPPN+MQlt7V3XdWHOg/5wFdAzlFK9cBKs9IGL6zxcYi7f1JIPQPLN
	 Kbwe+BZVYnh2fYCd7hz/Io3pzOAk6nCnAfy7/oYTdXMopnWkilo3Hx+mfKrOnRXpI7qmX
	 qz7gKOO0hf6Ky8hFs85Zv4klQ/NX94C4S4+lYi+9NsRzBlIh5HWz5TCDJdT2lrwcKAszG
	 IxIr/47NA6pqNgjKLhsFSP8iBxNpdukiSU+4k11aX4pHF9JCPbiMJ2kCe+71M3vdZNzlw
	 IgnufiYIO++MUM9BNnibmR2CZIptiTfXH8Uq/nufE0CuYIqOqg8xza8Z9gJxtqR+lHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260213;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zBw2RgSM2AulYRyuOE8gyvFDmPMvEIPe+22CSFszCKM=;
	b=cdzLpjicvRehgtGGeEj3LbFRvEt144wmRPDY627ltT09HrLgcGSaaBC/ona5ORWays/h
	 dAkjJkGw/r5tmfaAAY3UrBX84ShdSD7Zu25HsKJD5VstGbeIPQ48uKUGwM1IQcvJS/XkK
	 IkGNN2t2r1u9UNU2o7fZepogja5OmHiDM4OpOaVfbGmHxHKSd94p3Q/xqNyDtss2RtmGw
	 WhCxsSHNDqc53f5GFjxnAbCmCDaj1RbUOEG3+8xFg2ACCaZ75jsoGbTAOWhPiJcDGdXsU
	 8bZOFJ2CUH28EXSTHQ3bjgz0Ik4H8slDpeK7MUsDjo6jsDXLcpEQhgJzAvREM3hzZGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mSu2Tyex;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gyMIfbxU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B68EA606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:56:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B68EA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mSu2Tyex;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gyMIfbxU
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk9jw3114182
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:56:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zBw2RgSM2AulYRyuOE8gyvFDmPMvEIPe+22CSFszCKM=; b=mSu2TyexJ8SY1uo7
	X/JKbJ2MJuklLfNzA4gzv8xEShtUlUJx6KXP/iqZTtoexi+dyyshRjh0b2fStSRs
	gKptdNrY5ZuNPHm+Ord7sgoDeTNPYQ+bf6BPrHKz6LPrsqeZFmq7/+lVQJI60f9t
	bvtRiyOxPaGLAU/qVkIDhJ+Az8FHCPJTtWUIZnoNICfyHU6c4cXZWXVaJLx0b93f
	sN7DGdVkv3RwwaUCEWxdTgWYP6EvPFzc9ziA8zyok0GvG2s7EwxIR6zBsDdpxbR8
	P3+nEilnnq27qp27eKGD2ISNTfW8+/gTc0O+mT3ggFCuBVyfOZKOrVtJMQoHtuEg
	HEfNcA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjgtfgeve-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:56:51 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b089a78f6so51484085a.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:56:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260211; x=1797865011; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zBw2RgSM2AulYRyuOE8gyvFDmPMvEIPe+22CSFszCKM=;
        b=gyMIfbxU+usG/hqpHq63wvXAcJVDaibBWju6QO9arNpwhHJ3jWZNY4LQbDwrAn/snd
         CuDwj6rzCR9PSd0EMKghWPzCCbdp9V25GYkeTvP8hMIYLg8aqjDkoJLK9kJ0JlKnFgCd
         EgNmtiYcUDPo+K24Wz/vZ3FV463ysczCdU2LT+9G9glolqvurJdhncvkxItbh6wMNSwV
         0LlZbbrZPx5WR8l0lrVFLvZcb9KdOEhstQkNVr+g996vvlg8bfw0NYg0KePntvfbcmuN
         6//kCrY4SSbXqBfCjJ2jWaXF0Ep1Je6hWyTTfWYSGtB5NfWFgeOJgigIOl1jRLMDffra
         BYcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260211; x=1797865011;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zBw2RgSM2AulYRyuOE8gyvFDmPMvEIPe+22CSFszCKM=;
        b=SQtGf8xBEVyE1vbYZeMEKany84MiFGSevcs56zLjwSOc0/pxNFHwe80+UEJtUZfDCM
         ZTxiZiaErRL+PGYnZG1Lef7+PGyQzY+Bdhb0AExBTAyNf53gVqp7SW3J1N5qGvdjO5pE
         nJ315aQb+HkzgDtRDfWEegCo7ILBqy7tP2mD1O+ImHhGaNXECIMICWAqfvZBNTwUT4N+
         rO7/iJb1IrJYCVa4h2vfisAuSUtW5miNAA9j9VK/DI619y7JGHLyDoaqQ2qvagDOQ3VX
         GtD+0pcWX04e3St0KtLK5FvaeUfDbHT0FNlheO4nKIAW+EACJOvt9TbA4T2vFJobv8mu
         Gtqg==
X-Forwarded-Encrypted: i=1; AL+hErHxICyZs6cKG092yXdA58YTLlWKgIc/MCOtV4NQH6H1dtyZ1cpozy2LQ5vl+BPq6ToRSHYapyc6lQhe@vger.kernel.org
X-Gm-Message-State: APuU4Z/XleNAq2rKmWbs4s3sAdGbF3bNRbtNUOPzPk+Et1HM+Mx1Ec3Y
	7ii1YERpQDcZSqp08Pt8CEToebM8nJhi87vUzFTkUs7TpJV0/QJlltjoOWCHz3msvEmo+hmYrp+
	Gb29/1VDl4QbWD7X3QZY+capTLnCuLwTwET/RPU9KNeTdSBoMRpkgV4ZyTzEAHc7m
X-Gm-Gg: AZFdTZf8cGTPS9k+mVWwjm6MN4THhVoG6pvE8hn7iDriSXvSluKAzc1urnRpuu93LKM
	6MQ5jQwfwuppW1LJ/vOBsTc2JLw5qEsxsYva0/pBUrqSa0HNzLdYfp9T+gPlr1c4LkvnXlFh6Mi
	4qGzBUaOVHS8vwADsSr0gtFZ5Kd9CxeqFhdpxOJCVkm6lUjkpXsc0UscK5mmfvpGvCas74ngn0A
	xb4nQJf6Pp5qUfZ/e40jFUppTl7JW6qSAzv0J2XGJ2mrg/wf024ZXmp6KdGkb5sGXK//rng3grf
	i8Omu8SWzEZvue5/sAerV9IQoX4IHRTgaW5xwvAxCsvPbNcgrLXAGMVUAeoxQ6RmkZdZ7aUpxZL
	7tQsKYsBLl7Lm0TVpIxYmzb7bSZTIhbVzYNYTQ2vNgEE5vzSZ+va+B1UHQxFENU/wycH8670=
X-Received: by 2002:a05:620a:a7cb:20b0:94c:a84c:63d9 with SMTP id af79cd13be357-94ca84c6496mr69780385a.6.1797260210842;
        Mon, 14 Dec 2026 06:56:50 -0800 (PST)
X-Received: by 2002:a05:620a:a7cb:20b0:94c:a84c:63d9 with SMTP id af79cd13be357-94ca84c6496mr69773385a.6.1797260210229;
        Mon, 14 Dec 2026 06:56:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c407a2dbf0sm2220975a12.0.2026.12.14.06.56.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 06:56:49 -0800 (PST)
Message-ID: <ecd8d2c4-22f7-4fd0-99f2-5c23828de508@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:56:45 +0100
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
Subject: Re: [PATCH 1/3] drm/msm/adreno: a8xx: Extend GPU speedbin table of
 Mahua
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jie Zhang <jie.zhang@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
References: <20261214-kalambo-gpu-v1-0-9a526e4d34fc@oss.qualcomm.com>
 <20261214-kalambo-gpu-v1-1-9a526e4d34fc@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-kalambo-gpu-v1-1-9a526e4d34fc@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 5BXLno_l3SG9X0SSuz485Hn-VgBbBOfH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX5XSnCB0LWHG3
 IXVu1/Yht66XLrLtmaxdAG4O2FgtBh6h/ZgID6jIHAhKcKJpuq9R8VQZQdhaOcCAZy3U8LS2vnw
 WHkFZ2RdTC12YDoM3/JqUDGDpBm9S/fufAPuXnO2OykgeRhttepQ9qwGeXqRx0gY6gs+d4yel3+
 8ND97WIAZyK1m/RfCt1FZVwvwNil3AzAkzBmjKz2Daz4crFcRBgm9aCM4l+hpbCDc8ZOXqD2Vkl
 iDIv+xZj6Z1bwCKPTt/xRqC+3GF8GIqn1FIZ6o07+2BDmMQ6nuqbnYjpsAhN0MPgi4gSOe2gOzG
 +kJYmxPIEXyqyvNl9HLzkkgq2Ii9RaIONc6HFNNE13g/xNI9img+/adM8RlWUnaFFm3ymhDmHQ9
 zNPW6N/TFRWwEJLne1YHz7p2MKWSmFeu6sqUqCIQ7C/J2diWxUHVsdze3uDu8wlEAEV4AuFDM+3
 Ot+HgP+n6ef7f9AGmmg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX8sFnXH1nKDIm
 pfHrswD0LQKRkeu40Iy2AOuWzPW5yp2bwUHtmEqFJpooC2dsbB3T/1aAR/JcsAPyiETxJrl4ZoF
 xcaADNVUrxjOgcEgYl1XiSPGnt+V8Eg=
X-Authority-Analysis: v=2.4 cv=e+GT2qp/ c=1 sm=1 tr=0 ts=6b2003b3 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=QDjCMyA0A8yHJihhU1wA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: 5BXLno_l3SG9X0SSuz485Hn-VgBbBOfH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059

On 12/14/26 3:37 PM, Akhil P Oommen wrote:
> From: Jie Zhang <jie.zhang@oss.qualcomm.com>
> 
> Add missing speed bin entries (indices 4-8) to the a8xx GPU catalog
> to cover the complete set of supported SKU variants of Mahua/X2-85 GPU.
> 
> Signed-off-by: Jie Zhang <jie.zhang@oss.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
