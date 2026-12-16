Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435930;
	b=5DA6UMuW8SH4d1LaUj6SQfgr2OE2T36MJdJ5TkIidUg7sR7+tDCgPJeq4gnsPLO+b5Qc
	 MWibusaK25Q3HUHhpPFp9Kcqvu/IRJAgazAGwcZ+56mVLNF9zsWxqq+ON/cTCXdt+MgXB
	 Wk6ykZBs2lNS/kEAs6XMy0KXnmPRbn21mMnYTpEFmthLN5qonwBmsJowM17VTGmHQ5aM/
	 1aa5kL3jChHlOdY8Sa0p/NHdg23uedtjiv5RsHwRzmB2WZdxeXB+lUPb7GTKpS2pLwar1
	 yKcSgfRK8NPEp67276dHvDlpnjgcf8dZpzydRaZzpgvX8yy04BoDfODN/5x0gsMzDPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435930;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=25t+kmGo6XYtltQ0rVmWBh71O1h0dXV/Vj4FeWbPvZA=;
	b=HDhWHKLGWsd9Lvx0LnFMN3u+w554au+5q1ZWR0ny22L8e6HrYtuIf21xZDXTHhZ6spSf
	 PxTL4lzf1M/i3qWkb79dcZWQ4hSui4qLjB8zP8CCN/qPaGCXm6Fb+fkmjRANzVfTsOKIZ
	 O/TnTg8ZkqhY1X4debNHYQZ7L2QPxWNW8slo1S1Y0xydZcXzDj9zwB1Q02c6UW4W4z4QJ
	 cdNYW8ElvFKazweKEDqN5ge7OdL1nu1W1w17DwS76yle7HTTTCvB2b+egogWhsH+pCdBE
	 mHNp4aCfW6/HzKtMoJgYP+92nUjfChLR9vKceUyY/d6NreSPjshNGrHluRIC0QaI9YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ePbfuX0J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZxmkRPHc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA704606A32F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:45:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA704606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ePbfuX0J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZxmkRPHc
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGEHiqO1762006
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:45:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	25t+kmGo6XYtltQ0rVmWBh71O1h0dXV/Vj4FeWbPvZA=; b=ePbfuX0JICemw5o7
	TCyWGSDBgQXcl8KfQW2S9gttLDLFs8P5nfuBDLwvjfeCsDySOCrxFdIonLdZH/8A
	jYK4v/lTk1vzlOKl9kbRutz0SA2i5MWN+UpDmAmUGOfx+dgHqhr33Zilpy/GSsTH
	QN4bkiRJxXA/L/YxDby8DeSsccLK4YuClVFlkSsgX1ddz6a0Gh6pklOPB4XFSZZd
	N19TVDj2iD7bA9gPt+HV1+3cWIejy39lulz+wBfeJsIv1ZZJU4CJhLv6GUD2WOmm
	iVGXeAuyChPtkyDgHZVG18P/pQ5e/4LbrZd5zZz1WWhqHzwYtZ2YH/NF23P6qFwV
	VSKViQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h0axv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:45:29 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5360b8cf8f5so4452701cf.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:45:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797435928; x=1798040728; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=25t+kmGo6XYtltQ0rVmWBh71O1h0dXV/Vj4FeWbPvZA=;
        b=ZxmkRPHc+IGyX4enGVhvG9T4sH1iAJM7WwAynx1qPRR77zmSOuGCpFDBUSCYacojF/
         IZiDLEEnwN4ON9EoflC3488aqlMAWDVVosz1On4PjGIr84N8LzXwdwWndDb+aldY3LHL
         3Mu7ZNNe5JSpNTkbUQDb5rwKqzv37P+enPww7je7iLaaRAo9zaoYvc0crz3oIOdoU2nd
         EpACdqDhL7kmOaq9rEmxUTvW/Gaj5c5piPyL+KSyAmQ9NK3neDOuQchG83EkoUGLzLst
         tkAOsrirnh0QsUFy3V3U2NhB4Vx/xVjEefMIGJoIqGJpmbzpy17hPr8k2RoqRj8fwgyM
         Jf3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435928; x=1798040728;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=25t+kmGo6XYtltQ0rVmWBh71O1h0dXV/Vj4FeWbPvZA=;
        b=VAjXZLZImYjfZKRJSTfOJh1Nc3CmJuwcKL5ZIr9XnSjTm2TUW7XGg3rG8O3yXg+Nz7
         dLi2wnz0QLZ3297TOOIgVfDT4XtJmXAMxkvkDSFgaZXc8+u+/Iw2n9jrn4SCfq2DO3tc
         8s0OcocnDeTYnrznI7STwuRkCbp6XvNL0FsiD831eL2EKCYFTk2b5eJrr9VsqlEQ4QmJ
         nwMofQCa23/nobEHluRqHj/O4RI1ADHyXkkjnBGx83tuo2Og6ovCcvAZvozADulKQi29
         0vKRiM3uvGp94YBAiN+3eMgYZ1UQc4onaeR5DqmSoIMZU/c2rpYP+wWmDJFkmG5Yf/Vn
         Xx8A==
X-Forwarded-Encrypted: i=1; AL+hErHUCt6SM+lVNeUz7Ce4z3Fi24mrVyOxUvT0+Nnv4m4zn2/8szUy/treJLUIHOrS8U83J9KeZIUKvmfS@vger.kernel.org
X-Gm-Message-State: AB4q+uHPR3EGaALihgYYZ6d8yVXZIGxOA9skNw8FFMtyRQcFu5vFulkN
	7lz5TNu63cBt5variOeW+1fgJpiSIkux7KjYtJdKLQ7ix0QERukG0hautSGkTHhD4XEsZhfZYRf
	zn/g+fS0PW7V53/Aw/ltmRTTOR8CN/hKppQOkKth/bTzBkx/5RODWtiocrIC9N+tu
X-Gm-Gg: AZFdTZeihRkjr4dw2rV8fQuftkTfn8iB42GpaLL9R5nQkQAopYhzjB/JJtt6wByyXWX
	EcSWuEc1hXk1uAo6b5Ps0nHHu6yLeGVzeiyIBM3PFlL6DxFF1kSgDQMAsyfPu+ifMxMAOjwDrKl
	OMp1097TVUkBBBc6OiKrRJXddm609PJTknzjx2Lg6eV61i4kCi4Dld8C0HFLKC7Fv/byjEIAWki
	1ieQM/uO8PUQXnqzl5ygJYdnxgNco+feIjrr9KqQZhETOkudioi3rxV3PppNM9n9+fkgFQqRuRq
	sqwl55n1/pEzpCgCnatjtcKDqvEIk+ng/4bonPDKhQVCvj7CSQlUfUEGj5B2rveZR5Fq/Mpao5w
	ylmr/8MgOaoLbvakuvafos+CLmBRvD8iV7zHnQJMQsgIvPzrf6BOdRioHfIRTDLiGPCSCeBQJGM
	bdYKOGSg==
X-Received: by 2002:a05:622a:1004:b0:560:30fa:e3d2 with SMTP id d75a77b69052e-5603de0bef1mr54342481cf.4.1797435927889;
        Wed, 16 Dec 2026 07:45:27 -0800 (PST)
X-Received: by 2002:a05:622a:1004:b0:560:30fa:e3d2 with SMTP id d75a77b69052e-5603de0bef1mr54341621cf.4.1797435927285;
        Wed, 16 Dec 2026 07:45:27 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3da2sm90606766b.66.2026.12.16.07.45.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:45:26 -0800 (PST)
Message-ID: <750678c9-2600-428c-9905-754c5eaad70d@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:45:23 +0100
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
Subject: Re: [PATCH 2/2] remoteproc: qcom: support named secondary GLink edge
To: Anvesh Jain P <anvesh.p@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
References: <20261207-glink_support_secondary_channel-v1-0-81c225fc3dc4@oss.qualcomm.com>
 <20261207-glink_support_secondary_channel-v1-2-81c225fc3dc4@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-glink_support_secondary_channel-v1-2-81c225fc3dc4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MiBTYWx0ZWRfX+gXl7MuDQmmR
 sBOv58WmzwCswMlRRmC37LY+e7QemZT30rv6LyYdcUIrhBtm6eCb7nhZTqtS2toa82Xdqe/IWmj
 SEmpojNBCJyrJWyBFrYyMWBIdBNnK8copcDRFvKM93qJ6XuYJVYesoZBz059ZVlK1Qx6rdPVYzl
 2EjddQfMD5If6gyBMULXQ21xF08ujdCXkCJG2QEFMUzD/n+TztZ3EeS6znMCQ3nVe7l2w90g8s6
 2s4vOwRTyae44bVu2B7agqgioqaUFGJjA5Av8I26dePKgSsV0PPwMxwRbaJ8hbqbksE2jAiSvp+
 Bxw7nMxpyQpmzggJ3THp5RzQ+A1Lx0v3uyvyX+Ks2KM+NC8mLgFHMPgk8pSEg8SdSmtzSqvuKLI
 4fnsjiGCQRe2Hla/iwSxzxwUIUkfyyBNhk1R6wlXA8++ojXDg7Pu8qY6Vm/sY2fHFwxiFZRC4nH
 h09mNHPzO3zTHSq4klw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MiBTYWx0ZWRfX7vB0OYepjiDN
 CRr6QhEGs4PvMiLd12gBPlMLM3mYEtyHvVwapcb58bFFdhd4IBAB4Yc7+BGNWAngu5iiEQZHwjs
 bQhbbpl5qNZPI3QLHtSWVVUvM8VqHT0=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b22b219 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=0lX10UMfl8eVD4Y3y80A:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: QbMyLgiYacisKSF8Jt-CmQdK8zogUECE
X-Proofpoint-GUID: QbMyLgiYacisKSF8Jt-CmQdK8zogUECE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160062

On 12/7/26 11:35 AM, Anvesh Jain P wrote:
> Add a helper that registers a GLink subdevice from a named child node,
> while keeping the existing glink-edge lookup unchanged. This allows a
> remoteproc to register an additional GLink edge alongside the default and
> have both edges follow the normal subdevice lifecycle, including cleanup
> on probe failure and removal.
> 
> Signed-off-by: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
> ---

Sashiko has good feedback (the second comment)

https://sashiko.dev/#/patchset/20261207-glink_support_secondary_channel-v1-0-81c225fc3dc4%40oss.qualcomm.com

Konrad
