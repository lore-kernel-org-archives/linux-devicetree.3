Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102540;
	b=LV5cQ6DwEJQePkwecMWU2/J7X0wcSRa1oZn3iqPbupMODK63qUbG8rbD3dcBi2UVkU3o
	 T2mIuy9Z4jo5QXubviidnPxq5tTAyz+RV/DNngm/YC5KMGTvCpsAIvGz9kyCNehB7R6mR
	 p1IdBwHtmzQ+CoMwwvw51GJBXI87smhub+SU7EthbOCzkUoB+G0HVhY5YAeVOr0hGUTEy
	 42tOjuPSEwHy+IsPgVRqEHTgNn25v7RuVhOBWBp1tBy5TDxjy66LaPdoixT46rZ3J5En9
	 hzCk12QLYVk8HxNm/ubHNKigwzF7FPS39n8R3xXwai4a+3uiKIHAul1OiYHfZSzLCmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102540;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=18eTXP+vviufa3bX8s3Lx2TBBFz51XfA3nUD+wRZHaM=;
	b=zT6h+vBhphwihS/NEferb1h2YY5Ua20yEtVV+LR/Ich0+s8591lLuF+lm0F8QZ/Jun2E
	 9/64I6lg3Nrl2E8Sr0vQbLC5G05inJRuzoO9IX2p6+oIhsaQluZ/wz9WLdgtpCgWq9zac
	 /ckKvBMG8XcNzWiucn3JgRwEmlWLzxHCNZbR8NQvd9PiILtIQ9j7RyUXDtpLsl8g1numw
	 VRsnj/5Kd+8JBRYNPMcF9mi9ghOs5VoHW7UIG5S3JuU211yTXIUuOBRntGU/hx2ivHVMk
	 7cj/8/X4frJllOq8v+9JFvSJBksgr4mvrDd2wr93h3Kk4JtZiyo++xOcwVUYboHt9OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KfhOdd9R;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FPL5u9UC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D9B1606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 05:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D9B1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KfhOdd9R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FPL5u9UC
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B157KeE3936030
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 05:22:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	18eTXP+vviufa3bX8s3Lx2TBBFz51XfA3nUD+wRZHaM=; b=KfhOdd9R/0Zv+9KS
	uCfmxwLaFZmIWWg6SPr6HWSVNK6mPhwcsl04HCpOq3rB9kmBbGJLH1AxWbvvFNvW
	zvS5DLKX0JlQh5azuP0rS5DmArLgo4P4slGlbfYQTgWf/2vJ1cREgykZneDl4bxW
	BxXYCaTQfuNR0Z4cT9Vr7LIj3Jscha/J5noJzqlytv/zjytrHWZEl2/dwlBEk0eQ
	EkgwrDlGZ48cucpo3ogJPjLDdHtSi7zC0Xb67bC7q8kwdojxAn8qXywiRjBtXYGe
	M1OKb565FKoN0KpSx0umq9JJnjy7oWREdMTRA/NgcVWr0iAO+NZdZr27+0KkMXO2
	O0D9lg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth01fa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 05:22:19 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b3a74ee77fso7395387a91.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:22:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796102539; x=1796707339; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=18eTXP+vviufa3bX8s3Lx2TBBFz51XfA3nUD+wRZHaM=;
        b=FPL5u9UCXSchvLRhgdZeAUGFFSrQQxqQF2B8XDw4Z5H0w7zeUChyUhutENZ47Gkmih
         d7Ibswry4APyS3EDZAn0zunk3UdMjVRxf64V1uC3cc/xpB46w3p4eOUP4C7B4Pra70/+
         9FpCI7dOeYO5WEm/uT4U8uk52v3FTrFoLE122O3tmTZwkbpwzwpdJb0zTGaLBl/Oqoiu
         BhlQreqcxtrtpa4GOOiwzEI8TUlb0utSl/ZYbp/TLtGFE1Hjmq3FAmG/v0I49Mb4Fnmt
         kjEQioPf6ZDCk/JFwJIyu17/r8myBTbgUwr9OuzVRAgdT73osrWQy3nz4ZmQj3g3s3l4
         jpJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796102539; x=1796707339;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=18eTXP+vviufa3bX8s3Lx2TBBFz51XfA3nUD+wRZHaM=;
        b=Zxmd8ueRQUfobYO0BynBZ5tf1RaxnPYDJxaSdAskrxh2IWut3tcpGOtgFi5GNZPkBj
         6VwGAUvqwMGUvmVDFONBDN66tpPze9UcvfK3Ak4BC3C8HHDJkIQI7a3jk/bm1yUtxSs4
         d2pJI66Zu6kdNJ9vUMDp7QP6T3xlPF8h68KN0xopvHDgXTYMnBhGX2Bc8omf0Y4ZxaXy
         Zb6SJG4u2zR+Sx5JuS4IJ6tnEThcwNOdjFU4gkS7oDGbQcBQfnRZ0wRciU+/QIUbKHgq
         BZJ6T94+Kc+R1aBn5YQoioJw7UGKK0kja1E6Kgm8u/8MYt1UqKFLenbaA8HE3g4RFS2u
         VsDQ==
X-Forwarded-Encrypted: i=1; AL+hErFEQzTFuURBsUpcE33EYb4zgY5E7mHCaAR7UQzmiVXrI+r/FMJ2qvsGz8+Wpm/PPFvfVYGqwmBipiRu@vger.kernel.org
X-Gm-Message-State: APuU4Z9rToDvRimdRx16ggw0PSXz3oiAa5K9YkdTA7mgXYOnpZ55sBcQ
	lwuEkwrxma02bYsLBzZXfGQJieiyvjH+/zvw05LHMn3wvwUKOONvZxpQ+kPMBUF1eNuE0MxeAKp
	oA9rcHyCZlKbAwbOlVM8mfQDVzz9SGwgCJKNEiwjedLYvdhMr7wREdN43UuMYC6BP
X-Gm-Gg: AZFdTZeK5/wNtfWTkGgFkSCyvz6inYx6+qOiKySTe9roCAw5zMs64Ukh6ZUs/6tuTKE
	uAcZuuDfoAX7t5VWXgsWDeUBJTKtlu/MPlI79PFqzt24TPPkYa3tGF5AHUBYn8zvkcMkaWw4q1a
	nxoz63Ug5qm09KSXAgQgSgvt9vdh63EkDfGfd0fAySxqnP/GnOqEmc6lXjEQqsF0YvjAXN36EXy
	+VjRwOp+gF9WCswT0/zSOyAWpGnA6TPZBrrZMueUS9pLNZKtj6vrTb+3YOfW+o2KcsImCh5eOkt
	V+qyHDzc79KyqXTj5lU+wmBh498Cf6Yq+keKiixhOQGm9GPT+G7syZw4BU9a8wSN3UE8Pn3UbVK
	4Onj4WAMiS0iaodrGU4GPKCugduyNmRVpf3jDmiDrsqyDccFhuKiZx/KG8rQhUog00Vy4jz8m8s
	7esNw=
X-Received: by 2002:a17:90b:39a7:b0:3b0:ac2c:1619 with SMTP id 98e67ed59e1d1-3b41c961e33mr34922663a91.39.1796102538930;
        Mon, 30 Nov 2026 21:22:18 -0800 (PST)
X-Received: by 2002:a17:90b:39a7:b0:3b0:ac2c:1619 with SMTP id 98e67ed59e1d1-3b41c961e33mr34922640a91.39.1796102538468;
        Mon, 30 Nov 2026 21:22:18 -0800 (PST)
Received: from [10.92.180.119] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfebdbasm19163855a12.13.2026.11.30.21.22.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 21:22:17 -0800 (PST)
Message-ID: <ae3ce68a-162a-493d-9f08-f2fb49d4d5ff@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:52:11 +0530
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
Subject: Re: [PATCH v4 0/2] Shikra: Fix qce configuration
To: Herbert Xu <herbert@gondor.apana.org.au>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        "David S. Miller"
 <davem@davemloft.net>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
References: <20261120-shikra_qce_fix-v4-0-5249e31394ce@oss.qualcomm.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <20261120-shikra_qce_fix-v4-0-5249e31394ce@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: UrB1c7UjBT165Cbh7wqcd-9bj6krXnLU
X-Proofpoint-GUID: UrB1c7UjBT165Cbh7wqcd-9bj6krXnLU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyMSBTYWx0ZWRfX7N4i+GhXzpIT
 eLhNLpPjTMKnpNkGWgbbGRnrfL4JMkvmtq38ShdlGOB48oN1SehCAC4YigpwVCx8kM6dbevV3Yq
 uSvC9eCv6PpzJhX9dRiFYGv3b32eLoo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyMSBTYWx0ZWRfXwJQsdl0WmGWk
 Q2LvpxFkYgcxoOr5dXZ6yMfDuV0aAc/P+0VKF/qkJX1nIoFN9J6YCAVEs4nBP9v35qQo/LP5uWa
 RGR4XDC0M1jVJp0HumTBcmlJRknMvle2CbS5vjLUlxqA4hxk7UFLdK1FZvkCy0eQ16IPcBbdFQz
 NyUBYeVKX9szQITG+mhD3XN9+6Mr8MCfG8NXhUlayGHlxq2blfTniRqyhY8l7dLgR/jIjmO+C8w
 /qmEFYFDTiYNMXubYBq2CUwKGkKa6CwQ738harTq9tYi76W6Y9/2E4kLAgMaLxIDAA0cvx902Vo
 VTrvYYD8W8IvEWoJ3RcEg7n8gd9bUk9ZaNBQvOUeiS1NIKCb4TwGMVkKfvEM8gyit2gc+hW2E/B
 utRv1O3zRD6BlRAJ+ogThbjhgByPJQH8lY6axEyoma2lz7HL6p56cfTwKW9pzaDOCPVgUdnbIBS
 XHgvL0CQAX+KYhMAJAA==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0e598b cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8 a=w4HqlOmthcTj4KtnZRgA:9 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010021

On 20-11-2026 16:59, Kuldeep Singh wrote:
> Herbert/Bjorn,
> This patch series fixes QCE on Shikra and targetted for v7.4.
> Shikra crypto qce binding was consumed in v7.3 but DTS node got merged
> in v7.4-rc1. It's important to merge this fix in v7.4 to avoid breaking
> backward compatibility.
> This series updates shikra fallback compatible and hence, both patches
> should go from same tree to pass make dtbs_check otherwise patches from
> individual tree will break dtbs_check checker. If dtbs_checker is not
> blocker, then patches can go from individual tree.
> 
> Bjorn, will you be able to pick both?

Hi Bjorn,

Can you please help in picking dt-binding and DT change through your
tree as there's dependency and both are R-b too.
Picking just binding change is making dtbs checker fail[1].

[1]
https://lore.kernel.org/oe-kbuild-all/202409291949.Ryb99sXg-lkp@intel.com/

-- 
Regards
Kuldeep

