Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145441;
	b=hFoT4iao002i4ObjUpG5r+qukd5N3sHJyBq+667aianb91A/hjJ9VdAidWNLqFY3YPKK
	 JLFhePu0093EjmqOiI/YKmM2XAi9RPptcVYi0mJFQwvd1vS8Jy7K4Nd/tiHKdZ574L+Fi
	 NTKcUKzxx3UjedaD/XDOSiRouLWzGNYMuFv/ySsbOQ1rOLYZDj4xK6gOTAuzMcX6vOp05
	 CeBkRISmF0mN37gpAnVhrOQi4F9w+X9S86mbK8P5PTQWCE/u1PJX3js1n3uLnxkwVLxjm
	 YWSe14oXGxrfW2UcQX6rqgTb+1Gx5iPns8s/sjUfwuW0eOxLOSs3Xf93aqvGiRe4EFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145441;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0rZcfyL50H4v5DdgcweW1W9F6VtGmcyODe8jmI0U3KA=;
	b=g5AoGuchBtRgdO4BbYdrgDooP/hX73OUMETDF9b3JiGpqrbc9Awbc6UPDsxzp0pBdTWU
	 KXuABm5LxKCp+06Z48aOv+Mx5zlbh8JXp+juGfy9MGyBNhOnTZD/nNxDW1qYfnM1wpD8d
	 TpwixDkliXRb3nVI9734RYLUV4K0rZdd/6UxucDl6Eq1YoFzPQRFlHKZ7YyjZ0+KxbobX
	 6FQdxj0eL4EowTEsf3GBM+2KAbzZGrzOB70u9GkvYR3Ka3cQ4DdcGRRJL4yitVk8m+lMf
	 LNmOGTkzxyhAELQvxhq4ZEV0sdejaRI02n4zdDjfIo3njRLIdtKnn4XvYGW0ij+9dew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RTC4wW6W;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CbEDq+sH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84C47606A337
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 17:17:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84C47606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RTC4wW6W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CbEDq+sH
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6uBh2101060
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 17:17:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0rZcfyL50H4v5DdgcweW1W9F6VtGmcyODe8jmI0U3KA=; b=RTC4wW6WeaEXkRe2
	kecxInsHLT1QKLScswoawofzA/GDcXw3gf7b6m3Y5Kv3GQ10c2NOV+9HMtJoZtLi
	Xvcy8WnZohdTdEOWvBXNxHdXj2qh8sXr406WWq8QXyvedA7Ji3tXF0+BThKxbjbJ
	18jVDTsrcKOnMrMoWjKm8nsmstZ66sznFT/Twg/T4naOrdVdAZ5wKjoqoPfiPogk
	xv3jLWrSjIaXGC4HwZuMm333GpmmyLfyf2ONJ+UfMyPHul/z6XWj95UlWhfk0IBi
	ItRBb6GovGLbolS58/DemzVgr2esPV/4wCWDFsGNmNzo8BWI47OQDPTzk/AY24yX
	z+adKA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4u3pj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 17:17:19 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b587ffea77so3570407c88.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 09:17:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796145438; x=1796750238; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0rZcfyL50H4v5DdgcweW1W9F6VtGmcyODe8jmI0U3KA=;
        b=CbEDq+sHFfXKttFAK1Z1i7NoITO3bvdFf1sv07b7AJZ81dutKfXgTsB5JJK8YDbHsp
         xu/DSfz8oGNMiFf76MVBba1V500VwR6DLsvFHPP8z68kFmOaNr35DdBWfs3Sf0XhWEPz
         GhQ5p3bn+ufqGRN8dnPXzRxuJb5Sn6j1pH5YFT0/mkJkShJngiSPtKJA1xM+CAj6ywXk
         /TMCg25c9vcM9EZW6NfAmlcIWEB5SF2xA8N7ZSCWxsaA4fXBfa5vMOAtKZpuofHmLpuR
         Btvqg7Jkfp1uppmKtED9kZjtTvioZSULpO1FG5qxH64hVpNuxZCpbvlY/YgaOp+gabI/
         7XPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145438; x=1796750238;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0rZcfyL50H4v5DdgcweW1W9F6VtGmcyODe8jmI0U3KA=;
        b=mzCoXnzvJYAImiQ0TnS9aHASaU6IiGJo8SA58vxVJiR3Y8UwoNpZ0cvtAGqfBLjLY8
         DyKAllQ1SZ8Shh8J70g/s72fIMVvGPo9bXxWFhbEKE887oO5ALTqx0Fx4MnhjFa91tm0
         VL9YeacxCVvQz6UFWc2t1dx3/Ya8IPLhwfUmTrjWhEkCE6jxTKHHuPskTw3yQLNkryEB
         i8NsMZoIyetQKmnGChVq67X6JUJ5f/zliDTFDZSeto59jp4XmvpicmWakaama84Hef6q
         0QYJ4XhDf9IEI8UVH1JEffEN0FwIWmBWIpyXQf0qK4xbzZDFZfxwcKjkqQO+8xMEPIjy
         1Weg==
X-Forwarded-Encrypted: i=1; AL+hErHhxo+h923hRIw1R5ZGvwSsLJzSXpBjyU7TcBlJqJVXnYn7CV4aB76QwG5Bshv/G35TvJNQoUD2eDH0@vger.kernel.org
X-Gm-Message-State: APuU4Z+Qy9S+P6ai5ArccOasde2ZgFgk9Y9RU0GFsFxLL5/fh4LT96cq
	O6pxdiEXJkNDzlCufhoM6nXEvLOQwbq23N2jcP8k+tTFWVk8wy0s/mTiPAlXIzOYBax0wvxSLI4
	8wuh+OZHopjul6sGgM8LFEFTn3KKfR9eTJg4es9AJZ8f2J/IpAhfQHUY3iQ69HrZ/
X-Gm-Gg: AZFdTZd/1snemeSLzFtclUE3U2BMv1gesnmFUYcZK2jFIuQqiosu2Xr+R1/RnQMK+dp
	NEZUMEjzkd6QtXPhgCuTobewlxa1nyrjTovZQWQbWdAaeDO74loZ4F87rhJXfxCfaS/Iak2Ckq8
	ILjXZMvtiWV194iH8r3el6uH50WFg2QEZjpGdHNjEbCNAlVbVSVvsFiclIWfEn4dbUcTFmO/Fao
	r3czIBSE30exhm57VXhSSZ0FPuvAvXKKU/yWZT2aWuNrrgO/+dJrOxTVqt4YFh7Hk1bQmOUxVEE
	r6+dZ1NPZQQqmf6Ew3nUhoopN7OiSQio+q8ctcFZh7wqTTjY/+rvE1eFc8C9KE701arPuLX+yO5
	NGZNS7sk1+RF76SsickDiDWMFerOS9H4EuLSQ1L1KFOXNR3VBSVLq6bhUkLuA4uk6fdMWplZEeZ
	EeTdLDA8gz
X-Received: by 2002:a05:701b:4502:10b0:1b5:747f:95e5 with SMTP id a92af1059eb24-1b5747f9673mr25894649c88.7.1796145438196;
        Tue, 01 Dec 2026 09:17:18 -0800 (PST)
X-Received: by 2002:a05:701b:4502:10b0:1b5:747f:95e5 with SMTP id a92af1059eb24-1b5747f9673mr25894618c88.7.1796145437628;
        Tue, 01 Dec 2026 09:17:17 -0800 (PST)
Received: from [192.168.0.112] ([124.123.195.248])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm135578820c88.14.2026.12.01.09.17.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 09:17:17 -0800 (PST)
Message-ID: <74513207-f095-456b-80be-60be62f6477c@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 22:47:10 +0530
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
Subject: Re: [PATCH v15 2/2] clk: qcom: Add LPASS VA CSR heartbeat pulse clock
To: sarath.ganapathiraju@oss.qualcomm.com, andersson@kernel.org,
        abelvesa@kernel.org, sboyd@kernel.org, bmasney+clk@redhat.com,
        jbrunet+clk@baylibre.com, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, srinivas.kandagatla@oss.qualcomm.com
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261130-master-v15-0-274a1526c9d8@oss.qualcomm.com>
 <20261130-master-v15-2-274a1526c9d8@oss.qualcomm.com>
Content-Language: en-US
From: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
In-Reply-To: <20261130-master-v15-2-274a1526c9d8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OCBTYWx0ZWRfX/cJIHs5mPNmf
 6zEac1oMe5Tg/6CVbORzLdMb+AgiH4aJzbidyOMYPLIf1Rwn5IPkJEpMNBR2WlBYgsfdPGI7iq0
 n4f/lRGoBdDLf8A8Q40K6eFdER8gffNTF9phs8rfXsvncWyYMUMHq9TMKCe00BXkXa+qjWIVBt/
 e48Y4oMTMkYBNI5f2y2+ynf1B4gSXN1IuiWjCm1OPak/3Sa49AhM3x/LTb8/CfV5meKJJPKZCNY
 WnjPbGC+8Mke8zuzQ07AOOeO5yeA7Xmy0y+/ee/ZbojdcQDNuUDondGJUtfhH/2efDmbmFkgSpE
 cAgnHe7GGYiySJXde8mEu+zB+82vPCav8qurlBFl5vqxJgA9VlhbYJ+BOPssPajEDuJeVX/P+iA
 QQsxcSZltXD3NXMx7KuXvH+XLMzhxtUN1vNojPMGGviS3FqrVfsrmfnF0izO1Hqo62MGO82oeTQ
 NKnad7XGmzKHjyPGIzQ==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0f011f cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=qcU+i4YklDz4WcptnmC1vg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=3hkW7dRwJiOPY5t7F6UA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OCBTYWx0ZWRfX6JnqzIKApvMq
 RLIW4QjSKy5tFmRVSyiFM9YmCgVr2yBIDaUlDUdnLrszxGtfpvOGNO9IyPpHNNE0nOiqh4MwjPT
 wunZVfuGtr0JPZ8Zk4rieSpYD0afspw=
X-Proofpoint-GUID: BS_Ox4pqwV3xaKAZYGkaI4FQflaXF6BH
X-Proofpoint-ORIG-GUID: BS_Ox4pqwV3xaKAZYGkaI4FQflaXF6BH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1011
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010068


On 11/30/2026 9:04 PM, Sarath Ganapathiraju via B4 Relay wrote:
> From: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
>
> The HeartBeat Pulse, also known as RateGen Pulse, synchronizes the
> start of DMAs and Codec Interfaces for the audio usecases and can
> serve as a periodic wakeup source for the DSP.
>
> Add the LPASS VA CSR driver that models the rate generator as a clock
> provider so consumers can enable and disable it through the common
> clock framework.
>
> Attach the DT vote clocks to runtime PM and program the rate generator
> counter and delay registers from runtime resume after the votes are
> enabled. This restores the state if the LPASS register context is lost
> across runtime suspend.
>
> Rely on the clock core provider runtime PM handling around clock
> prepare and unprepare to keep the votes active for regmap gate
> accesses. Use the same runtime suspend and resume callbacks for
> system sleep so the vote clocks are enabled before restoring the
> rate generator after suspend. Track the heartbeat gate state in the
> clock callbacks and restore LPASS_RATE_GEN_CTRL on resume when the
> clock was enabled before the LPASS register context was lost.
>
> Signed-off-by: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
> ---


Tested on Hawi/Maili platforms for WCD headset Playback Usecase.

Reviewed-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Tested-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>

Thanks,
Prasad


